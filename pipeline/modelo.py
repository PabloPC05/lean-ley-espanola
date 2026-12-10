"""Espejo en Python de `LeyEspanola.Territorial.FichaDeduccion` y traducción de fichas JSON.

El espejo solo sirve para elegir casos y para los tests ciegos: la verdad es el Lean. Cada caso que
el pipeline escribe en Lean se comprueba con `decide`, así que si el espejo y el Lean divergen la
compilación falla.
"""
from __future__ import annotations

from dataclasses import dataclass, field
from fractions import Fraction


def cent(euros_: float | int | None) -> int | None:
    if euros_ is None:
        return None
    c = Fraction(str(euros_)) * 100
    if c.denominator != 1:
        raise ValueError(f"importe con fracción de céntimo: {euros_}")
    return int(c)


def pb(pct: float | int | None) -> int | None:
    if pct is None:
        return None
    v = Fraction(str(pct)) * 100
    if v.denominator != 1:
        raise ValueError(f"porcentaje con fracción de punto básico: {pct}")
    return int(v)


def aplicar_pb(base: int, p: int) -> int:
    return base * p // 10000


def limitar(x: int, m: int | None) -> int:
    return x if m is None else min(x, m)


@dataclass
class Situacion:
    gasto: int = 0
    unidades: int = 1
    conjunta: bool = False
    baseImponible: int = 0
    requisitos: bool = True
    compartida: bool = False
    cuotaIntegraAutonomica: int = 0
    tipoMedioPB: int = 0


@dataclass
class Ficha:
    """Ficha ya traducida a céntimos y puntos básicos."""
    tipo: str
    porcentajePB: int | None = None
    baseMaxima: int | None = None
    topeIndividual: int | None = None
    topeConjunto: int | None = None
    topePorUnidad: int | None = None
    porUnidad: int | None = None
    tope: int | None = None
    tramos: list[tuple[int | None, bool, int | None]] = field(default_factory=list)
    topeCuota: int | None = None
    limInd: int | None = None
    limConj: int | None = None
    incluye: bool = True
    siSupera: int | None = None
    desde: int | None = None
    desdeIncluido: bool = True
    prorratea: bool = False

    def bruta(self, s: Situacion) -> int:
        if self.tipo == "porcentual":
            tope_decl = (self.topeConjunto if (s.conjunta and self.topeConjunto is not None)
                         else self.topeIndividual)
            if self.topePorUnidad is None:
                t = tope_decl
            elif tope_decl is None:
                t = self.topePorUnidad * s.unidades
            else:
                t = min(self.topePorUnidad * s.unidades, tope_decl)
            v = aplicar_pb(limitar(s.gasto, self.baseMaxima), self.porcentajePB)
            return v if t is None else min(v, t)
        if self.tipo == "fija":
            return limitar(self.porUnidad * s.unidades, self.tope)
        if self.tipo == "escala":
            base_ded = limitar(s.gasto, self.baseMaxima)
            p = None
            for hasta, incl, pct in self.tramos:
                if hasta is None or (s.baseImponible <= hasta if incl else s.baseImponible < hasta):
                    p = pct
                    break
            v = 0 if p is None else aplicar_pb(base_ded, p)
            return limitar(v, self.tope)
        if self.tipo == "tipo_medio":
            return limitar(aplicar_pb(s.gasto, s.tipoMedioPB), self.tope)
        raise ValueError(self.tipo)

    def cumple(self, s: Situacion) -> bool:
        u = self.limConj if (s.conjunta and self.limConj is not None) else self.limInd
        if u is None:
            return True
        return s.baseImponible <= u if self.incluye else s.baseImponible < u

    def alcanza(self, s: Situacion) -> bool:
        if self.desde is None:
            return True
        return self.desde <= s.baseImponible if self.desdeIncluido else self.desde < s.baseImponible

    def importe(self, s: Situacion) -> int:
        if not s.requisitos or not self.alcanza(s):
            return 0
        con_tope = limitar(self.bruta(s), None if self.topeCuota is None
                           else aplicar_pb(s.cuotaIntegraAutonomica, self.topeCuota))
        if self.cumple(s):
            antes = con_tope
        elif self.siSupera is not None:
            antes = aplicar_pb(con_tope, self.siSupera)
        else:
            antes = 0
        return antes // 2 if (self.prorratea and s.compartida) else antes


def incrementado(c: int | None, inc: float | None) -> int | None:
    if c is None or inc is None:
        return c
    v = Fraction(c) * (100 + Fraction(str(inc))) / 100
    if v.denominator != 1:
        raise ValueError(f"umbral incrementado con fracción de céntimo: {c} + {inc} %")
    return int(v)


def de_json(d: dict) -> Ficha:
    c = d["cuantia"]
    lr = d.get("limite_renta") or {}
    inc = lr.get("incremento_porcentaje")
    return Ficha(
        tipo=c["tipo"],
        porcentajePB=pb(c.get("porcentaje")),
        baseMaxima=cent(c.get("base_maxima")),
        topeIndividual=cent(c.get("tope_individual")),
        topeConjunto=cent(c.get("tope_conjunta")),
        topePorUnidad=cent(c.get("tope_por_unidad")),
        porUnidad=cent(c.get("por_unidad")),
        tope=cent(c.get("tope")),
        tramos=[(cent(t.get("hasta")), bool(t.get("incluye_umbral")), pb(t.get("porcentaje")))
                for t in c.get("tramos") or []],
        topeCuota=pb(c.get("tope_cuota_porcentaje")),
        limInd=incrementado(cent(lr.get("individual")), inc),
        limConj=incrementado(cent(lr.get("conjunta")), inc),
        incluye=bool(lr.get("incluye_umbral", True)),
        siSupera=pb(lr.get("porcentaje_si_supera")),
        desde=cent(lr.get("desde")),
        desdeIncluido=bool(lr.get("desde_incluido", True)),
        prorratea=bool(d.get("se_prorratea")),
    )


# ------------------------------------------------------------------ Lean

def lean_cent(c: int | None) -> str:
    if c is None:
        return "none"
    return f"some ({lean_cent_val(c)})"


def lean_cent_val(c: int) -> str:
    e, r = divmod(c, 100)
    return f"euros {e}" if r == 0 else f"eurosConCentimos {e} {r}"


def lean_ficha(f: Ficha) -> str:
    if f.tipo == "porcentual":
        campos = [f"porcentajePB := {f.porcentajePB}"]
        for nombre, v in (("baseMaxima", f.baseMaxima), ("topeIndividual", f.topeIndividual),
                          ("topeConjunto", f.topeConjunto), ("topePorUnidad", f.topePorUnidad)):
            if v is not None:
                campos.append(f"{nombre} := {lean_cent(v)}")
        cuantia = ".porcentual { " + ", ".join(campos) + " }"
    elif f.tipo == "fija":
        cuantia = f".fija ({lean_cent_val(f.porUnidad)}) {paren(lean_cent(f.tope))}"
    elif f.tipo == "escala":
        tramos = ", ".join(
            "{ " + ", ".join(x for x in (
                f"hasta := {lean_cent(h)}" if h is not None else "",
                "incluyeElUmbral := true" if incl else "",
                f"porcentajePB := some {p}" if p is not None else "") if x) + " }"
            for h, incl, p in f.tramos)
        cuantia = (f".escala [{tramos}] {paren(lean_cent(f.baseMaxima))} "
                   f"{paren(lean_cent(f.tope))}")
    elif f.tipo == "tipo_medio":
        cuantia = f".tipoMedio {paren(lean_cent(f.tope))}"
    else:
        raise ValueError(f.tipo)
    partes = [f"cuantia := {cuantia}"]
    if f.topeCuota is not None:
        partes.append(f"topeCuota := some {f.topeCuota}")
    lim = []
    if f.limInd is not None:
        lim.append(f"individual := {lean_cent(f.limInd)}")
    if f.limConj is not None:
        lim.append(f"conjunta := {lean_cent(f.limConj)}")
    if lim and not f.incluye:
        lim.append("incluyeElUmbral := false")
    if f.siSupera is not None:
        lim.append(f"porcentajeSiSupera := some {f.siSupera}")
    if f.desde is not None:
        lim.append(f"desde := {lean_cent(f.desde)}")
        if not f.desdeIncluido:
            lim.append("desdeIncluido := false")
    if lim:
        partes.append("limite := { " + ", ".join(lim) + " }")
    if f.prorratea:
        partes.append("seProrratea := true")
    return "{ " + "\n    ".join(partes) + " }"


def paren(x: str) -> str:
    return x if x == "none" else f"({x})"


def lean_situacion(s: Situacion) -> str:
    d = Situacion()
    campos = []
    for k in ("gasto", "baseImponible", "cuotaIntegraAutonomica"):
        v = getattr(s, k)
        if v != getattr(d, k):
            campos.append(f"{k} := {lean_cent_val(v)}")
    for k in ("unidades", "tipoMedioPB"):
        v = getattr(s, k)
        if v != getattr(d, k):
            campos.append(f"{k} := {v}")
    for k in ("conjunta", "requisitos", "compartida"):
        v = getattr(s, k)
        if v != getattr(d, k):
            campos.append(f"{k} := {'true' if v else 'false'}")
    return "{ " + ", ".join(campos) + " }" if campos else "{}"
