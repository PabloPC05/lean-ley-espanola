"""Espejo en Python de `LeyEspanola.Territorial.FichaDeduccion` y traducción de fichas JSON.

El espejo solo sirve para elegir casos y para los tests ciegos: la verdad es el Lean. Cada caso que
el pipeline escribe en Lean se comprueba con `decide`, así que si el espejo y el Lean divergen la
compilación falla.
"""
from __future__ import annotations

from dataclasses import dataclass, field
from fractions import Fraction

SCHEMA_VERSION = "1.1.0"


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
    cotitulares: int = 1
    cuotaIntegraAutonomica: int = 0
    tipoMedioPB: int = 0
    edad: int = 40
    gradoDiscapacidad: int = 0
    hijos: int = 0
    habitantesMunicipio: int = 100000
    familiaNumerosa: bool = False
    familiaNumerosaEspecial: bool = False
    monoparental: bool = False


# dato JSON → campo de Situacion / constructor Lean
DATOS = {
    "edad": "edad", "grado_discapacidad": "gradoDiscapacidad", "hijos": "hijos",
    "habitantes_municipio": "habitantesMunicipio", "familia_numerosa": "familiaNumerosa",
    "familia_numerosa_especial": "familiaNumerosaEspecial", "monoparental": "monoparental",
}
BANDERAS = {"familia_numerosa", "familia_numerosa_especial", "monoparental"}
COMPARACIONES = {"menor_que": "menorQue", "hasta": "hasta", "desde": "desde",
                 "mayor_que": "mayorQue"}


@dataclass
class Condicion:
    dato: str          # clave JSON
    comparacion: str   # clave JSON
    valor: int

    def cumple(self, s: "Situacion") -> bool:
        v = int(getattr(s, DATOS[self.dato]))
        return {"menor_que": v < self.valor, "hasta": v <= self.valor,
                "desde": self.valor <= v, "mayor_que": self.valor < v}[self.comparacion]

    def valor_que(self, cumple: bool) -> int:
        """Un valor del dato en el borde: el primero que cumple o el primero que no."""
        c, v = self.comparacion, self.valor
        if c == "menor_que":
            return v - 1 if cumple else v
        if c == "hasta":
            return v if cumple else v + 1
        if c == "desde":
            return v if cumple else v - 1
        return v + 1 if cumple else v

    def aplicar(self, s: "Situacion", cumple: bool) -> None:
        val = max(self.valor_que(cumple), 0)
        campo = DATOS[self.dato]
        setattr(s, campo, bool(val) if self.dato in BANDERAS else val)


@dataclass
class Ficha:
    """Ficha ya traducida a céntimos y puntos básicos."""
    tipo: str
    porcentajePB: int | None = None
    baseMaxima: int | None = None
    topeIndividual: int | None = None
    topeConjunto: int | None = None
    topePorUnidad: int | None = None
    importeBase: int | None = None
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
    condiciones: list[list[Condicion]] = field(default_factory=list)
    incrementos: list[tuple[list[Condicion], int]] = field(default_factory=list)
    incLimite: list[tuple[list[Condicion], int]] = field(default_factory=list)
    baseMaxPorUnidad: int | None = None
    reparto: int = 1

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
            return limitar((self.importeBase or 0) + self.porUnidad * s.unidades, self.tope)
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
        for si, p in self.incLimite:
            if any(c.cumple(s) for c in si):
                u = aplicar_pb(u, p)
                break
        return s.baseImponible <= u if self.incluye else s.baseImponible < u

    def alcanza(self, s: Situacion) -> bool:
        if self.desde is None:
            return True
        return self.desde <= s.baseImponible if self.desdeIncluido else self.desde < s.baseImponible

    def cumple_condiciones(self, s: Situacion) -> bool:
        return all(any(c.cumple(s) for c in g) for g in self.condiciones)

    def con_incrementos(self, s: Situacion) -> int:
        if self.baseMaxPorUnidad is not None:
            s = Situacion(**{**vars(s), "gasto": min(s.gasto, self.baseMaxPorUnidad * s.unidades)})
        acc = self.bruta(s)
        for si, p in self.incrementos:
            if any(c.cumple(s) for c in si):
                acc = aplicar_pb(acc, p)
        return acc

    def tiene_derecho(self, s: Situacion) -> bool:
        return (s.requisitos and self.cumple_condiciones(s) and self.alcanza(s)
                and (self.cumple(s) or self.siSupera is not None))

    def importe(self, s: Situacion) -> int:
        if not s.requisitos or not self.cumple_condiciones(s) or not self.alcanza(s):
            return 0
        con_tope = limitar(self.con_incrementos(s), None if self.topeCuota is None
                           else aplicar_pb(s.cuotaIntegraAutonomica, self.topeCuota))
        if self.cumple(s):
            antes = con_tope
        elif self.siSupera is not None:
            antes = aplicar_pb(con_tope, self.siSupera)
        else:
            antes = 0
        if self.prorratea:
            if s.cotitulares > 1:
                v = antes // s.cotitulares
            elif s.compartida:
                v = antes // 2
            else:
                v = antes
        else:
            v = antes
        return v // self.reparto if self.reparto else 0


def incrementado(c: int | None, inc: float | None) -> int | None:
    if c is None or inc is None:
        return c
    v = Fraction(c) * (100 + Fraction(str(inc))) / 100
    if v.denominator != 1:
        raise ValueError(f"umbral incrementado con fracción de céntimo: {c} + {inc} %")
    return int(v)


def condicion_de_json(c: dict) -> Condicion:
    dato = c["dato"]
    if dato not in DATOS:
        raise ValueError(f"dato desconocido {dato!r}")
    if dato in BANDERAS:
        return Condicion(dato, "desde", 1)
    comp = c.get("comparacion")
    if comp not in COMPARACIONES:
        raise ValueError(f"comparación desconocida {comp!r}")
    v = Fraction(str(c["valor"]))
    if v.denominator != 1:
        raise ValueError(f"valor no entero en una condición: {c['valor']}")
    return Condicion(dato, comp, int(v))


def de_json(d: dict) -> Ficha:
    c = d["cuantia"]
    if c.get("tipo") not in ("porcentual", "fija", "escala", "tipo_medio"):
        raise ValueError(f"tipo de cuantía desconocido {c.get('tipo')!r}")
    lr = d.get("limite_renta") or {}
    inc = lr.get("incremento_porcentaje")
    return Ficha(
        tipo=c["tipo"],
        porcentajePB=pb(c.get("porcentaje")),
        baseMaxima=cent(c.get("base_maxima")),
        topeIndividual=cent(c.get("tope_individual")),
        topeConjunto=cent(c.get("tope_conjunta")),
        topePorUnidad=cent(c.get("tope_por_unidad")),
        importeBase=cent(c.get("importe_base")),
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
        condiciones=[[condicion_de_json(c) for c in g] for g in d.get("condiciones") or [] if g],
        incrementos=[([condicion_de_json(c) for c in i.get("si") or []],
                      pb(100 + Fraction(str(i["aumento_porcentaje"]))))
                     for i in d.get("incrementos") or []],
        baseMaxPorUnidad=cent(d.get("base_maxima_por_unidad")),
        reparto=int(d.get("reparto_ejercicios") or 1),
        incLimite=[([condicion_de_json(c) for c in i.get("si") or []],
                    pb(100 + Fraction(str(i["aumento_porcentaje"]))))
                   for i in lr.get("incrementos") or []],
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
        if f.importeBase:
            cuantia = (f".fijaConBase ({lean_cent_val(f.importeBase)}) "
                       f"({lean_cent_val(f.porUnidad)}) {paren(lean_cent(f.tope))}")
        else:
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
    if f.incLimite:
        lim.append("incrementos := [" + ", ".join(
            "{ si := [" + ", ".join(lean_condicion(c) for c in si) + f"], porcentajePB := {p} }}"
            for si, p in f.incLimite) + "]")
    if f.desde is not None:
        lim.append(f"desde := {lean_cent(f.desde)}")
        if not f.desdeIncluido:
            lim.append("desdeIncluido := false")
    if lim:
        partes.append("limite := { " + ", ".join(lim) + " }")
    if f.prorratea:
        partes.append("seProrratea := true")
    if f.baseMaxPorUnidad is not None:
        partes.append(f"baseMaximaPorUnidad := {lean_cent(f.baseMaxPorUnidad)}")
    if f.reparto != 1:
        partes.append(f"repartoEnEjercicios := {f.reparto}")
    if f.condiciones:
        partes.append("condiciones := [" + ",\n      ".join(
            "[" + ", ".join(lean_condicion(c) for c in g) + "]" for g in f.condiciones) + "]")
    if f.incrementos:
        partes.append("incrementos := [" + ",\n      ".join(
            "{ si := [" + ", ".join(lean_condicion(c) for c in si) + f"], porcentajePB := {p} }}"
            for si, p in f.incrementos) + "]")
    return "{ " + "\n    ".join(partes) + " }"


def paren(x: str) -> str:
    return x if x == "none" else f"({x})"


def lean_condicion(c: Condicion) -> str:
    dato = DATOS[c.dato]
    return (f"{{ dato := .{dato}, comparacion := .{COMPARACIONES[c.comparacion]}, "
            f"valor := {c.valor} }}")


def lean_situacion(s: Situacion) -> str:
    d = Situacion()
    campos = []
    for k in ("edad", "gradoDiscapacidad", "hijos", "habitantesMunicipio"):
        v = getattr(s, k)
        if v != getattr(d, k):
            campos.append(f"{k} := {v}")
    for k in ("familiaNumerosa", "familiaNumerosaEspecial", "monoparental"):
        v = getattr(s, k)
        if v != getattr(d, k):
            campos.append(f"{k} := {'true' if v else 'false'}")
    for k in ("gasto", "baseImponible", "cuotaIntegraAutonomica"):
        v = getattr(s, k)
        if v != getattr(d, k):
            campos.append(f"{k} := {lean_cent_val(v)}")
    for k in ("unidades", "tipoMedioPB", "cotitulares"):
        v = getattr(s, k)
        if v != getattr(d, k):
            campos.append(f"{k} := {v}")
    for k in ("conjunta", "requisitos", "compartida"):
        v = getattr(s, k)
        if v != getattr(d, k):
            campos.append(f"{k} := {'true' if v else 'false'}")
    return "{ " + ", ".join(campos) + " }" if campos else "{}"
