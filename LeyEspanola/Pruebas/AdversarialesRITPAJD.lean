import LeyEspanola.ITPAJD.ReglamentoITPAJD

/-!
# Pruebas adversariales del Reglamento del ITP y AJD (RD 828/1995)

Casos límite, trampas jurídicas y propiedades de seguridad sobre
`LeyEspanola/ITPAJD/ReglamentoITPAJD.lean`. Cada caso se escribe contra el texto oficial del BOE
(`BOE-A-1995-15071`, consolidado), no contra los `example` del módulo probado: se busca la frontera
exacta —el céntimo que separa «exceda» de «no exceda», el año de duración en que la concesión deja de
estar en el suelo del 10 por 100, la prórroga que no añade base— y la propiedad que debe valer para
todo dato.

Los importes van en céntimos de euro (`euros n` = `n * 100`, `eurosC n c` = `n * 100 + c`) y los
tipos en puntos básicos (`6 % = 600`, `4 % = 400`, `0,50 % = 50`), como en `LeyEspanola.ITPAJD.Tipos`.

Criterio de las fronteras: el Reglamento dice «exceda del 50 por 100», «sin que el máximo pueda
exceder», «no excede en más del 10 por 100», «más de cien adquisiciones», «importe que no supere
1.000 euros», «transcurridos cinco años». El límite entra en el efecto donde el texto dice «no supere»,
«no exceda de» o «superior en un 20 por 100» (sin «más de»), y queda fuera donde dice «exceda»,
«superior a» o «más de». Cada caso lleva en el comentario la lectura que aplica.

Cobertura: 202 comprobaciones `example ... := by decide` y 37 teoremas de regresión en seis bloques y
un séptimo que reúne las fronteras:

1. El umbral del 50 por 100 del exceso: el art. 11.2 medido sobre el exceso y no sobre el título, con
   el 150 por 100 como borde, la salvedad del Impuesto sobre el Patrimonio, los preceptos exceptuados
   del Código Civil y la bifurcación sobre si el valor del título es el comprobado o el declarado; y
   la exclusión del art. 32.3, que sólo alcanza a los excesos declarados.
2. La incompatibilidad de TPO, OS, AJD e IVA: el par prohibido del art. 1.2, la regla del art. 1.3 de
   que la compatibilidad es la regla y la incompatibilidad la excepción, la cuota gradual del art. 72,
   la no sujeción por IVA del art. 31.2 con sus dos excepciones, el reparto IVA/transmisiones del
   art. 33, las primeras copias de préstamo del art. 74 y el art. 12.3.
3. Las concesiones: los actos equiparados del art. 15, el 4 por 100 del art. 10.3 frente al tipo de la
   transmisión de los derechos del concesionario, la cascada de valoración del art. 43 y el 2 por 100
   por año con suelo del 10 por 100 y techo del valor de los activos.
4. Los arrendamientos: los seis años del art. 48 cuando la duración no consta, el mínimo de tres años
   de las fincas urbanas con prórroga forzosa, la prórroga forzosa que no queda sujeta frente a la
   convencional del art. 10.2, y la escala supletoria del art. 12.1 de la LITPAJD.
5. La disolución de comunidades de bienes: el art. 61.1 para la comunidad gravada en su constitución,
   el art. 61.2 para la comunidad empresarial que reparte en proporción a las cuotas, y el art. 60 en
   la adquisición proindiviso.
6. Los plazos: los treinta días hábiles del art. 102.1 con el inicio en la firmeza de los documentos
   judiciales, la inactividad de seis meses, la autoliquidación mensual del art. 102 bis, la tasación
   pericial contradictoria con sus dos límites y la caducidad de la nota marginal del art. 122.4.
7. Las fronteras: los bordes de los seis bloques reunidos en tres teoremas, para que una corrección
   futura no desplace una frontera sin que salte una prueba.

Observaciones sobre el módulo probado, que no se corrigen aquí porque no se edita el módulo bajo
prueba:

* El docstring de «Simplificaciones» dice «los 2.000.000 de pesetas del art. 121.4.ª se toman como
  120.202,42 €, es decir 12.020.242 céntimos». La cifra en euros y el importe en céntimos son los
  correctos —2.000.000 de pesetas serían 12.020,24 €—, pero el precepto dice 20.000.000 de pesetas,
  que es lo que da 120.202,42 €. El error está en el número de pesetas del comentario, no en
  `limiteEnCentimosDeLaDiferenciaConLaTasacionDelInteresado`, y las pruebas del bloque 6 se escriben
  contra el importe que aplica el modelo.
* El art. 121.4.ª dice que la tasación de la Administración «no excede en más del 10 por 100 **y** no
  es superior en 20.000.000 de pesetas»: el modelo lo lee como conjunción (`&&`) y así se prueba. La
  lectura alternativa —dos límites alternativos, de modo que basta no superar uno— no está en el
  texto y no se comprueba aquí.
-/

namespace LeyEspanola.Pruebas.AdversarialesRITPAJD

open LeyEspanola.ITPAJD
open LeyEspanola.ITPAJD.Reglamento

/-! ## 1. El umbral del 50 por 100 del exceso (arts. 11.1.B, 11.2 y 32.3) -/

-- Art. 11.2: «exceda del 50 por 100 del valor que les correspondería en virtud de su título». El 150
-- por 100 del título es el borde: igualarlo todavía no es excederlo.
example : SuperaElCincuentaPorCienDelTitulo (euros 150000) (euros 100000) = false := by decide
example : SuperaElCincuentaPorCienDelTitulo (eurosC 150000 1) (euros 100000) = true := by decide
example : SuperaElCincuentaPorCienDelTitulo (eurosC 149999 99) (euros 100000) = false := by decide
example : SuperaElCincuentaPorCienDelTitulo (euros 160000) (euros 100000) = true := by decide

-- El heredero que recibe exactamente lo que le corresponde por su título no paga nada por este
-- concepto, por grande que sea la herencia.
example : SuperaElCincuentaPorCienDelTitulo (euros 100000) (euros 100000) = false := by decide
example : SuperaElCincuentaPorCienDelTitulo (euros 5000000) (euros 5000000) = false := by decide
example : SuperaElCincuentaPorCienDelTitulo (euros 50000) (euros 100000) = false := by decide

-- Título cero: cualquier cosa adjudicada excede del 50 por 100 de nada.
example : SuperaElCincuentaPorCienDelTitulo 1 0 = true := by decide
example : SuperaElCincuentaPorCienDelTitulo 0 0 = false := by decide

-- El borde del 150 por 100 no depende de la cuantía: se sostiene igual en importes de millones.
example : SuperaElCincuentaPorCienDelTitulo (euros 3000000) (euros 2000000) = false := by decide
example : SuperaElCincuentaPorCienDelTitulo (eurosC 3000000 1) (euros 2000000) = true := by decide

/-- El umbral del art. 11.2 es el 150 por 100 del título: si lo adjudicado no pasa de esa cifra, el
exceso no se liquida. Se enuncia en la forma «dos veces lo adjudicado no pasa de tres veces el título»
para que valga con céntimos impares y sin divisiones. -/
theorem el_umbral_es_el_ciento_cincuenta_por_cien (v t : Centimos) (h : v * 2 ≤ t * 3) :
    SuperaElCincuentaPorCienDelTitulo v t = false := by
  unfold SuperaElCincuentaPorCienDelTitulo
  refine decide_eq_false ?_
  have h1 : v * 2 * 50 ≤ t * 3 * 50 := Nat.mul_le_mul_right 50 h
  have e1 : v * 2 * 50 = v * 100 := by rw [Nat.mul_assoc]
  have e2 : t * 3 * 50 = t * 150 := by rw [Nat.mul_assoc]
  have h2 : v * 100 ≤ t * 150 := by rw [← e1, ← e2]; exact h1
  intro hlt
  exact Nat.not_lt.mpr h2 hlt

/-- Adjudicar exactamente el 150 por 100 del título no es excederlo: el exceso del 50 por 100 exacto
no se liquida, ni siquiera cuando el título no es divisible por dos y la cifra queda truncada. -/
theorem el_ciento_cincuenta_por_cien_exacto_no_es_exceso_liquidable (t : Centimos) :
    SuperaElCincuentaPorCienDelTitulo (t * 3 / 2) t = false := by
  apply el_umbral_es_el_ciento_cincuenta_por_cien
  exact Nat.div_mul_le_self (t * 3) 2

/-- El umbral se mide sobre el exceso y no sobre el título: adjudicar un céntimo más de lo que
corresponde por el título no se liquida, porque el exceso de un céntimo no llega a la mitad del
título. Si se midiera sobre el título, cualquier adjudicación superior lo superaría. -/
theorem un_centimo_mas_que_el_titulo_no_supera_el_umbral (t : Centimos) (h : 2 ≤ t) :
    SuperaElCincuentaPorCienDelTitulo (t + 1) t = false := by
  apply el_umbral_es_el_ciento_cincuenta_por_cien
  have h1 : (t + 1) * 2 = t * 2 + 2 := by rw [Nat.add_mul]
  have h2 : t * 3 = t * 2 + t := by
    rw [show (3 : Nat) = 2 + 1 from rfl, Nat.mul_add, Nat.mul_one]
  rw [h1, h2]
  exact Nat.add_le_add_left h (t * 2)

/-- El umbral crece con lo adjudicado: si el exceso de una adjudicación ya se liquida, el de otra
mayor también. -/
theorem el_umbral_crece_con_lo_adjudicado (v v' t : Centimos) (h : v ≤ v')
    (hs : SuperaElCincuentaPorCienDelTitulo v t = true) :
    SuperaElCincuentaPorCienDelTitulo v' t = true := by
  unfold SuperaElCincuentaPorCienDelTitulo TransmisionesYActosJuridicos.SuperaElCincuentaPorCienDelTitulo
    at hs ⊢
  rw [decide_eq_true_eq] at hs ⊢
  exact Nat.lt_of_lt_of_le hs (Nat.mul_le_mul_right 100 h)

/-- El umbral baja al subir el título: el mismo valor adjudicado puede liquidarse frente a un título
pequeño y no liquidarse frente a uno mayor. -/
theorem el_umbral_baja_al_subir_el_titulo (v t t' : Centimos) (h : t' ≤ t)
    (hs : SuperaElCincuentaPorCienDelTitulo v t = true) :
    SuperaElCincuentaPorCienDelTitulo v t' = true := by
  unfold SuperaElCincuentaPorCienDelTitulo TransmisionesYActosJuridicos.SuperaElCincuentaPorCienDelTitulo
    at hs ⊢
  rw [decide_eq_true_eq] at hs ⊢
  exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_right 150 h) hs

-- Art. 11.2: el mismo umbral del 150 por 100, aplicado al exceso comprobado en la sucesión.
example : ExcesoComprobadoEnSucesionLiquidable {}
    { valorAdjudicado := euros 160000, valorDelTituloComprobado := euros 100000,
      valorDelTituloDeclarado := euros 100000 } = true := by decide
example : ExcesoComprobadoEnSucesionLiquidable {}
    { valorAdjudicado := euros 150000, valorDelTituloComprobado := euros 100000,
      valorDelTituloDeclarado := euros 100000 } = false := by decide
example : ExcesoComprobadoEnSucesionLiquidable {}
    { valorAdjudicado := eurosC 150000 1, valorDelTituloComprobado := euros 100000,
      valorDelTituloDeclarado := euros 100000 } = true := by decide

-- Art. 11.2, segunda parte: «salvo en el supuesto de que los valores declarados sean iguales o
-- superiores a los que resultarían de la aplicación de las reglas del Impuesto sobre el Patrimonio».
example : ExcesoComprobadoEnSucesionLiquidable {}
    { valorAdjudicado := euros 500000, valorDelTituloComprobado := euros 100000,
      valorDelTituloDeclarado := euros 100000,
      losValoresDeclaradosAlcanzanLosDelPatrimonio := true } = false := by decide

-- Art. 11.1.B: los preceptos del Código Civil y del Derecho Foral excluyen el exceso, declarado o
-- comprobado, por alto que sea.
example : ExcesoComprobadoEnSucesionLiquidable {}
    { valorAdjudicado := euros 500000, valorDelTituloComprobado := euros 100000,
      valorDelTituloDeclarado := euros 100000,
      preceptoDelCodigoCivilQueLoExceptua := .articulo821 } = false := by decide
example : ExcesoComprobadoEnSucesionLiquidable {}
    { valorAdjudicado := euros 500000, valorDelTituloComprobado := euros 100000,
      valorDelTituloDeclarado := euros 100000,
      preceptoDelCodigoCivilQueLoExceptua := .derechoForalDelMismoFundamento } = false := by decide
example : ExcesoDeclaradoLiquidable {} = true := by decide
example : ExcesoDeclaradoLiquidable { preceptoDelCodigoCivilQueLoExceptua := .articulo829 } =
    false := by decide

-- Art. 32.3: la exclusión alcanza al exceso declarado que es consecuencia necesaria de adjudicar la
-- vivienda habitual en la disolución del matrimonio o el cambio de régimen económico.
example : ExcesoDeclaradoLiquidable
    { disolucionDelMatrimonioOCambioDeRegimen := true
      consecuenciaNecesariaDeLaAdjudicacionDeLaViviendaHabitual := true } = false := by decide
example : ExcesoDeclaradoLiquidable
    { disolucionDelMatrimonioOCambioDeRegimen := true
      consecuenciaNecesariaDeLaAdjudicacionDeLaViviendaHabitual := false } = true := by decide
example : ExcesoDeclaradoLiquidable
    { consecuenciaNecesariaDeLaAdjudicacionDeLaViviendaHabitual := true } = true := by decide

-- Art. 32.3 frente al 11.2: el exceso comprobado en la sucesión no se salva por ser la vivienda
-- habitual del matrimonio disuelto, porque el 32.3 habla de excesos declarados.
example : ExcesoComprobadoEnSucesionLiquidable {}
    { valorAdjudicado := euros 200000, valorDelTituloComprobado := euros 100000,
      valorDelTituloDeclarado := euros 100000,
      disolucionDelMatrimonioOCambioDeRegimen := true
      consecuenciaNecesariaDeLaAdjudicacionDeLaViviendaHabitual := true } = true := by decide

-- La bifurcación sobre el valor del título: con 1.450.000 € adjudicados y un título comprobado de
-- 1.000.000 €, el exceso no llega a la mitad del título comprobado y sí a la del declarado (900.000 €).
example : ExcesoComprobadoEnSucesionLiquidable {}
    { valorAdjudicado := euros 1450000, valorDelTituloComprobado := euros 1000000,
      valorDelTituloDeclarado := euros 900000 } = false := by decide
example : ExcesoComprobadoEnSucesionLiquidable
    { elValorDelTituloEnElExcesoDeAdjudicacionSeTomaComprobado := false }
    { valorAdjudicado := euros 1450000, valorDelTituloComprobado := euros 1000000,
      valorDelTituloDeclarado := euros 900000 } = true := by decide

/-- La salvedad del Impuesto sobre el Patrimonio no admite excepciones: cuando los valores declarados
alcanzan los de ese impuesto, ningún exceso comprobado se liquida, sea cual sea su cuantía. -/
theorem los_valores_del_patrimonio_excluyen_cualquier_exceso_comprobado
    (c : TransmisionesYActosJuridicos.Criterios) (v t d : Centimos) :
    ExcesoComprobadoEnSucesionLiquidable c
        { valorAdjudicado := v, valorDelTituloComprobado := t, valorDelTituloDeclarado := d
          losValoresDeclaradosAlcanzanLosDelPatrimonio := true } = false := by
  unfold ExcesoComprobadoEnSucesionLiquidable
  rfl

/-- La bifurcación sobre el valor del título decide el resultado: con el título comprobado hay exceso
liquidable y con el declarado no, sobre los mismos hechos. -/
theorem el_criterio_del_valor_del_titulo_decide_el_exceso_comprobado (e : ExcesoDeAdjudicacion)
    (hp : e.preceptoDelCodigoCivilQueLoExceptua = .ninguno)
    (hn : e.losValoresDeclaradosAlcanzanLosDelPatrimonio = false)
    (hu : e.valorDelTituloComprobado * 150 < e.valorAdjudicado * 100)
    (hu' : e.valorAdjudicado * 100 ≤ e.valorDelTituloDeclarado * 150) :
    ExcesoComprobadoEnSucesionLiquidable {} e = true ∧
      ExcesoComprobadoEnSucesionLiquidable
        { elValorDelTituloEnElExcesoDeAdjudicacionSeTomaComprobado := false } e = false := by
  have hcomp : TransmisionesYActosJuridicos.ValorDelTituloEnElExceso {}
      e.valorDelTituloComprobado e.valorDelTituloDeclarado = e.valorDelTituloComprobado := rfl
  have hdecl : TransmisionesYActosJuridicos.ValorDelTituloEnElExceso
      { elValorDelTituloEnElExcesoDeAdjudicacionSeTomaComprobado := false }
      e.valorDelTituloComprobado e.valorDelTituloDeclarado = e.valorDelTituloDeclarado := rfl
  have hs : SuperaElCincuentaPorCienDelTitulo e.valorAdjudicado e.valorDelTituloComprobado = true := by
    unfold SuperaElCincuentaPorCienDelTitulo TransmisionesYActosJuridicos.SuperaElCincuentaPorCienDelTitulo
    exact decide_eq_true hu
  have hn' : SuperaElCincuentaPorCienDelTitulo e.valorAdjudicado e.valorDelTituloDeclarado = false := by
    unfold SuperaElCincuentaPorCienDelTitulo TransmisionesYActosJuridicos.SuperaElCincuentaPorCienDelTitulo
    exact decide_eq_false (Nat.not_lt.mpr hu')
  refine ⟨?_, ?_⟩
  · unfold ExcesoComprobadoEnSucesionLiquidable
    rw [hp, hn, hcomp, hs]
    rfl
  · unfold ExcesoComprobadoEnSucesionLiquidable
    rw [hp, hn, hdecl, hn']
    rfl

/-! ## 2. Incompatibilidad de TPO, OS, AJD e IVA (arts. 1, 31, 33, 72, 73 y 74) -/

-- Art. 1.2: un mismo acto no se liquida a la vez por transmisiones patrimoniales onerosas y por
-- operaciones societarias.
example : NoDobleLiquidacion true true = false := by decide
example : NoDobleLiquidacion true false = true := by decide
example : NoDobleLiquidacion false true = true := by decide
example : NoDobleLiquidacion false false = true := by decide

-- Art. 1.3: la compatibilidad es la regla y la incompatibilidad la excepción, que necesita norma
-- expresa.
example : ElSoporteEsIncompatible { elActoSeLiquidaPorTpoOOs := true } = false := by decide
example : ElSoporteEsIncompatible { unaNormaExpresaDeclaraLaIncompatibilidad := true } = false :=
  by decide
example : ElSoporteEsIncompatible
    { elActoSeLiquidaPorTpoOOs := true
      unaNormaExpresaDeclaraLaIncompatibilidad := true } = true := by decide

-- Art. 72: las cuatro condiciones de la cuota gradual del 0,50 por 100 y sus dos exclusiones.
example : SujetaALaCuotaGradual {} = true := by decide
example : SujetaALaCuotaGradual { objetoCantidadOCosaValuable := false } = false := by decide
example : SujetaALaCuotaGradual { inscribibleEnRegistro := false } = false := by decide
example : SujetaALaCuotaGradual { sujetoASucesionesYDonaciones := true } = false := by decide
example : SujetaALaCuotaGradual { sujetoATpoOOs := true } = false := by decide

-- Arts. 72 y 73: la condición resolutoria de una transmisión empresarial que no tributa por
-- transmisiones onerosas sí soporta la cuota gradual, y no la soporta si no es inscribible.
example : SujetaLaCondicionResolutoriaALaCuotaGradual { sujetoATpoOOs := true } = true := by decide
example : SujetaLaCondicionResolutoriaALaCuotaGradual
    { sujetoATpoOOs := true, inscribibleEnRegistro := false } = false := by decide

-- Art. 31.2: la no sujeción por IVA y sus dos excepciones (inmueble exento y patrimonio empresarial
-- no sujeto).
example : SujetaPorTpo {} = false := by decide
example : SujetaPorTpo { consignadoExpresamente := true } = true := by decide
example : SujetaPorTpo
    { consignadoExpresamente := true
      operacion := { transmitenteEmpresarioOProfesional := true } } = false := by decide
example : SujetaPorTpo
    { consignadoExpresamente := true
      operacion := { sujetaAlIVA := true } } = false := by decide
example : SujetaPorTpo
    { consignadoExpresamente := true
      operacion := { inmueble := true, entregaOArrendamientoDeInmueble := true
                     exentaEnIVA := true } } = true := by decide
example : SujetaPorTpo
    { consignadoExpresamente := true
      operacion := { inmueble := true, derechoDeUsoYDisfruteSobreInmueble := true
                     exentaEnIVA := true } } = true := by decide
example : SujetaPorTpo
    { consignadoExpresamente := true
      operacion := { exentaEnIVA := true } } = false := by decide
example : SujetaPorTpo
    { consignadoExpresamente := true
      operacion := { sujetaAlIVA := true, inmueble := true
                     entregaOArrendamientoDeInmueble := true
                     exentaEnIVA := true, renunciaALaExencion := true } } = false := by decide
example : SujetaPorTpo
    { consignadoExpresamente := true
      operacion := { inmueble := true, entregaOArrendamientoDeInmueble := true
                     patrimonioEmpresarialNoSujetoAlIVA := true } } = true := by decide

/-- La sujeción por transmisiones patrimoniales onerosas y la no sujeción por IVA son incompatibles:
todo acto que el art. 31.1 sujeta queda fuera del art. 31.2. -/
theorem la_sujecion_por_tpo_excluye_la_no_sujecion_por_iva (h : HechoImponibleTPO)
    (hs : SujetaPorTpo h = true) :
    TransmisionesYActosJuridicos.NoSujetaPorIVA h.operacion = false := by
  unfold SujetaPorTpo at hs
  cases hb : TransmisionesYActosJuridicos.NoSujetaPorIVA h.operacion <;> simp [hb] at hs ⊢

/-- La tipicidad es condición necesaria de la sujeción: ningún acto que no esté consignado
expresamente en el texto refundido o en el Reglamento se liquida por transmisiones patrimoniales
onerosas, por mucho que no haya IVA que lo desplace. -/
theorem sin_tipicidad_no_hay_liquidacion_por_tpo (h : HechoImponibleTPO)
    (hc : h.consignadoExpresamente = false) : SujetaPorTpo h = false := by
  unfold SujetaPorTpo
  rw [hc]
  rfl

-- Art. 33.1: la transmisión empresarial de inmueble tributa por IVA o por transmisiones onerosas,
-- nunca por las dos, y la renuncia a la exención basta para llevarla al IVA.
example : SeLiquidaPorIVA {} = false := by decide
example : SeLiquidaPorTpoLaTransmision {} = true := by decide
example : SeLiquidaPorIVA { sujetaYNoExentaAlIVA := true } = true := by decide
example : SeLiquidaPorTpoLaTransmision { sujetaYNoExentaAlIVA := true } = false := by decide
example : SeLiquidaPorIVA { seRenunciaALaExencionDelIVA := true } = true := by decide
example : SeLiquidaPorTpoLaTransmision { seRenunciaALaExencionDelIVA := true } = false := by decide

-- Arts. 33.2 y 33.3: autoliquidar por transmisiones onerosas lo que debía liquidarse por IVA no
-- exime de las obligaciones por IVA y da derecho a la devolución.
example : SubsisteLaObligacionPorIVA { sujetaYNoExentaAlIVA := true } = false := by decide
example : SubsisteLaObligacionPorIVA
    { sujetaYNoExentaAlIVA := true, seAutoliquidoPorTpo := true } = true := by decide
example : ProcedeLaDevolucionDeLosIngresosIndebidos { seAutoliquidoPorTpo := true } = false :=
  by decide
example : ProcedeLaDevolucionDeLosIngresosIndebidos
    { seRenunciaALaExencionDelIVA := true, seAutoliquidoPorTpo := true } = true := by decide
example : ProcedeLaDevolucionDelIVARepercutidoIndebidamente
    { seRepercutioElIVAIndebidamente := true } = true := by decide
example : ProcedeLaDevolucionDelIVARepercutidoIndebidamente
    { sujetaYNoExentaAlIVA := true, seRepercutioElIVAIndebidamente := true } = false := by decide

/-- El IVA y las transmisiones patrimoniales onerosas se reparten la transmisión empresarial de
inmueble: una misma transmisión no se liquida por los dos tributos. -/
theorem la_transmision_empresarial_o_tributa_por_iva_o_por_tpo
    (t : TransmisionEmpresarialDeInmueble) :
    SeLiquidaPorIVA t = true ↔ SeLiquidaPorTpoLaTransmision t = false := by
  unfold SeLiquidaPorTpoLaTransmision
  generalize hb : SeLiquidaPorIVA t = b
  cases b <;> simp

/-- Si el sujeto pasivo autoliquidó por transmisiones onerosas una transmisión que debía liquidarse
por IVA, sigue obligado por IVA y puede pedir la devolución de lo ingresado. -/
theorem la_autoliquidacion_por_tpo_no_exime_ni_cierra_la_devolucion
    (t : TransmisionEmpresarialDeInmueble) (ha : t.seAutoliquidoPorTpo = true)
    (hi : SeLiquidaPorIVA t = true) :
    SubsisteLaObligacionPorIVA t = true ∧ ProcedeLaDevolucionDeLosIngresosIndebidos t = true := by
  unfold SubsisteLaObligacionPorIVA ProcedeLaDevolucionDeLosIngresosIndebidos
  rw [ha, hi]
  exact ⟨rfl, rfl⟩

-- Art. 74: la primera copia de un préstamo sujeto a transmisiones onerosas no soporta la cuota
-- gradual, y la de un préstamo sujeto al IVA sí, pero sólo si es inscribible.
example : SujetaLaPrimeraCopiaDeUnPrestamo .sujetoATpo true = false := by decide
example : SujetaLaPrimeraCopiaDeUnPrestamo .sujetoATpo false = false := by decide
example : SujetaLaPrimeraCopiaDeUnPrestamo .sujetoAlIVA true = true := by decide
example : SujetaLaPrimeraCopiaDeUnPrestamo .sujetoAlIVA false = false := by decide

-- Art. 12.3: exenta la transmisión en el IVA, la condición resolutoria sólo tributa por transmisiones
-- onerosas si el gravamen depende de la naturaleza del constituyente.
example : SujetaLaCondicionResolutoriaPorTpo true true = true := by decide
example : SujetaLaCondicionResolutoriaPorTpo true false = false := by decide
example : SujetaLaCondicionResolutoriaPorTpo false true = false := by decide
example : SujetaLaCondicionResolutoriaPorTpo false false = false := by decide

-- Art. 4.2: el gravamen del soporte añade un derecho a los de las convenciones y no uno por convención.
example : DerechosDelDocumento 1 false true = 2 := by decide
example : DerechosDelDocumento 1 false false = 1 := by decide
example : DerechosDelDocumento 4 false true = 5 := by decide
example : DerechosDelDocumento 4 true true = 2 := by decide

/-- La cuota gradual del art. 72 es incompatible con las dos modalidades que el art. 1.1 numera antes:
ni con transmisiones patrimoniales onerosas ni con operaciones societarias se acumula. -/
theorem la_cuota_gradual_no_se_acumula_a_tpo_ni_a_os (p : PrimeraCopia)
    (h : p.sujetoATpoOOs = true) : SujetaALaCuotaGradual p = false := by
  unfold SujetaALaCuotaGradual
  rw [h]
  simp

/-- La cuota gradual tampoco se acumula a la modalidad de sucesiones y donaciones, que no es del
impuesto pero sí incompatible por la letra del art. 72. -/
theorem la_cuota_gradual_no_se_acumula_a_sucesiones (p : PrimeraCopia)
    (h : p.sujetoASucesionesYDonaciones = true) : SujetaALaCuotaGradual p = false := by
  unfold SujetaALaCuotaGradual
  rw [h]
  simp

/-- Art. 1.3: el soporte sólo cede ante una norma expresa, y la única que el modelo registra es la del
art. 72, que exige a la vez el acto liquidado por las otras modalidades y la norma que lo declara. -/
theorem el_soporte_solo_cede_ante_norma_expresa (s : Soporte) :
    ElSoporteEsIncompatible s = true ↔
      s.elActoSeLiquidaPorTpoOOs = true ∧ s.unaNormaExpresaDeclaraLaIncompatibilidad = true := by
  cases h1 : s.elActoSeLiquidaPorTpoOOs <;>
    cases h2 : s.unaNormaExpresaDeclaraLaIncompatibilidad <;>
      simp [ElSoporteEsIncompatible, h1, h2]

/-! ## 3. Concesiones administrativas (arts. 10, 15 y 43) -/

-- Art. 15: sin desplazamiento patrimonial en favor de particulares no hay concesión ni acto
-- equiparado, y el desplazamiento por sí solo tampoco basta.
example : EquiparadoAConcesionAdministrativa {} = false := by decide
example : EquiparadoAConcesionAdministrativa
    { otorgaFacultadesDeGestionDeServiciosPublicos := true } = false := by decide
example : EquiparadoAConcesionAdministrativa
    { atribuyeUsoPrivativoOAprovechamientoEspecialDeBienesPublicos := true } = false := by decide
example : EquiparadoAConcesionAdministrativa
    { originaDesplazamientoPatrimonialEnFavorDeParticulares := true } = false := by decide
example : EquiparadoAConcesionAdministrativa
    { otorgaFacultadesDeGestionDeServiciosPublicos := true
      originaDesplazamientoPatrimonialEnFavorDeParticulares := true } = true := by decide
example : EquiparadoAConcesionAdministrativa
    { atribuyeUsoPrivativoOAprovechamientoEspecialDeBienesPublicos := true
      originaDesplazamientoPatrimonialEnFavorDeParticulares := true } = true := by decide

-- Art. 43.2.a): 2 por 100 por cada año de duración, con el mínimo del 10 por 100. El suelo se alcanza
-- a los cinco años y el techo del 100 por 100 a los cincuenta.
example : PorcentajeDeLaConcesionPorLosActivos 0 = 1000 := by decide
example : PorcentajeDeLaConcesionPorLosActivos 2 = 1000 := by decide
example : PorcentajeDeLaConcesionPorLosActivos 4 = 1000 := by decide
example : PorcentajeDeLaConcesionPorLosActivos 5 = 1000 := by decide
example : PorcentajeDeLaConcesionPorLosActivos 6 = 1200 := by decide
example : PorcentajeDeLaConcesionPorLosActivos 10 = 2000 := by decide
example : PorcentajeDeLaConcesionPorLosActivos 49 = 9800 := by decide
example : PorcentajeDeLaConcesionPorLosActivos 50 = 10000 := by decide
example : PorcentajeDeLaConcesionPorLosActivos 100 = 10000 := by decide

-- Art. 43.2.a): la base por los activos, con el suelo del 10 por 100 y sin exceder de su valor.
example : BaseDeLaConcesionPorLosActivos (euros 1000000) 3 = euros 100000 := by decide
example : BaseDeLaConcesionPorLosActivos (euros 1000000) 6 = euros 120000 := by decide
example : BaseDeLaConcesionPorLosActivos (euros 1000000) 10 = euros 200000 := by decide
example : BaseDeLaConcesionPorLosActivos (euros 1000000) 50 = euros 1000000 := by decide
example : BaseDeLaConcesionPorLosActivos (euros 1000000) 200 = euros 1000000 := by decide

-- Unos activos de 5 € dan una base de 50 céntimos: el 10 por 100 se aplica sobre cualquier valor, por
-- pequeño que sea.
example : BaseDeLaConcesionPorLosActivos 500 1 = 50 := by decide

-- Art. 43.1: la cascada del canon, el Fondo de Reversión, los activos, el valor señalado por la
-- Administración y el declarado.
example : BaseImponibleDeLaConcesion {}
    { cantidadTotalSenialadaPorLaAdministracion := some (euros 100000) } = euros 100000 := by decide
example : BaseImponibleDeLaConcesion {}
    { cantidadTotalSenialadaPorLaAdministracion := some (euros 100000)
      valorDeLosActivosFijosAfectos := some (euros 5000000), aniosDeDuracion := 50 } =
      euros 100000 := by decide
example : BaseImponibleDeLaConcesion {}
    { cantidadTotalSenialadaPorLaAdministracion := some (euros 100000)
      obligacionDeRevertirBienesALaAdministracion := true
      valorDelFondoDeReversion := euros 20000 } = euros 120000 := by decide
example : BaseImponibleDeLaConcesion { lasReglasDelApartado1Del43SeAcumulan := false }
    { cantidadTotalSenialadaPorLaAdministracion := some (euros 100000)
      obligacionDeRevertirBienesALaAdministracion := true
      valorDelFondoDeReversion := euros 20000 } = euros 100000 := by decide
example : BaseImponibleDeLaConcesion {}
    { obligacionDeRevertirBienesALaAdministracion := true
      valorDelFondoDeReversion := euros 20000
      valorDeLosActivosFijosAfectos := some (euros 1000000), aniosDeDuracion := 10 } =
      euros 20000 := by decide
example : BaseImponibleDeLaConcesion {}
    { valorDeLosActivosFijosAfectos := some (euros 1000000), aniosDeDuracion := 10 } =
      euros 200000 := by decide
example : BaseImponibleDeLaConcesion {}
    { valorSenialadoPorLaAdministracionPublica := some (euros 50000)
      valorDeclaradoPorLosInteresados := euros 30000 } = euros 50000 := by decide
example : BaseImponibleDeLaConcesion {} { valorDeclaradoPorLosInteresados := euros 30000 } =
    euros 30000 := by decide
example : BaseImponibleDeLaConcesion {} {} = 0 := by decide

-- Art. 10.3: la constitución tributa en todo caso al 4 por 100 y la transmisión de los derechos del
-- concesionario al tipo de su naturaleza.
example : TipoDeLaConstitucionDeLaConcesion = 400 := by decide
example : TipoDeLaTransmisionDeLosDerechosDelConcesionario true = 600 := by decide
example : TipoDeLaTransmisionDeLosDerechosDelConcesionario false = 400 := by decide
example : aplicarPuntosBasicos
    (BaseImponibleDeLaConcesion {}
      { valorDeLosActivosFijosAfectos := some (euros 1000000), aniosDeDuracion := 10 })
    TipoDeLaConstitucionDeLaConcesion = euros 8000 := by decide

-- Art. 10.2: la ampliación del contenido de un derecho se liquida sobre el incremento patrimonial y no
-- sobre el derecho entero, de modo que ampliar en 2.000 € un derecho de 50.000 € no paga como una
-- transmisión de 52.000 €.
example : aplicarPuntosBasicos (BaseDeLaAmpliacionDeUnDerecho (euros 2000)) 600 = euros 120 :=
  by decide
example : aplicarPuntosBasicos (BaseDeLaAmpliacionDeUnDerecho (euros 2000)) 600 <
    aplicarPuntosBasicos (euros 2000 + euros 50000) 600 := by decide

/-- Las concesiones de hasta cinco años pagan todas el suelo del 10 por 100: el 2 por 100 por año no
se nota hasta el sexto, porque 2, 4, 6 y 8 por 100 quedan por debajo del mínimo. -/
theorem el_diez_por_cien_es_el_suelo_de_la_concesion_corta (n : Nat) (h : n ≤ 5) :
    PorcentajeDeLaConcesionPorLosActivos n = 1000 := by
  unfold PorcentajeDeLaConcesionPorLosActivos
  refine TransmisionesYActosJuridicos.maxCentimos_eq_left ?_
  refine Nat.le_trans (minCentimos_le_der 10000 (200 * n)) ?_
  have h200 : 200 * n ≤ 1000 := by
    have := Nat.mul_le_mul_left 200 h
    simpa using this
  exact h200

/-- A los cincuenta años el porcentaje llega al 100 por 100 y la base de la concesión es el valor
entero de los activos afectos: el «sin que el máximo pueda exceder del valor de los activos» deja de
ser un techo para convertirse en la cifra que se grava. -/
theorem a_los_cincuenta_anios_se_grava_el_valor_entero_de_los_activos (v : Centimos) (n : Nat)
    (h : 50 ≤ n) : BaseDeLaConcesionPorLosActivos v n = v := by
  have h200 : 10000 ≤ 200 * n := by
    have := Nat.mul_le_mul_left 200 h
    simpa using this
  have hporc : PorcentajeDeLaConcesionPorLosActivos n = 10000 := by
    unfold PorcentajeDeLaConcesionPorLosActivos
    have hmin : minCentimos 10000 (200 * n) = 10000 := by
      unfold minCentimos
      simp [h200]
    rw [hmin]
    exact TransmisionesYActosJuridicos.maxCentimos_eq_left (by decide : 1000 ≤ 10000)
  unfold BaseDeLaConcesionPorLosActivos
  rw [hporc]
  unfold minCentimos aplicarPuntosBasicos
  rw [Nat.mul_div_cancel _ (by decide : 0 < 10000)]
  simp

/-- La constitución de la concesión se liquida siempre al tipo del 4 por 100 del art. 10.3, sea cual
sea la naturaleza de los bienes: sobre la misma base nunca paga lo que pagaría la transmisión de un
inmueble al 6 por 100. -/
theorem la_concesion_sobre_inmuebles_no_paga_el_tipo_de_los_inmuebles (b : Centimos) :
    aplicarPuntosBasicos b TipoDeLaConstitucionDeLaConcesion ≤ aplicarPuntosBasicos b 600 := by
  unfold aplicarPuntosBasicos TipoDeLaConstitucionDeLaConcesion
  exact Nat.div_le_div_right (Nat.mul_le_mul_left b (by decide))

/-- El Fondo de Reversión no se suma al canon si se lee el art. 43.1 como aplicación de una sola de
sus reglas: el canon desplaza al Fondo aunque el concesionario esté obligado a revertir. -/
theorem el_fondo_de_reversion_no_se_suma_sin_el_criterio (k : ConcesionAdministrativa) (q : Centimos)
    (hc : k.cantidadTotalSenialadaPorLaAdministracion = some q) :
    BaseImponibleDeLaConcesion { lasReglasDelApartado1Del43SeAcumulan := false } k = q := by
  unfold BaseImponibleDeLaConcesion
  rw [hc]
  cases hr : k.obligacionDeRevertirBienesALaAdministracion <;> simp

/-- El valor declarado por los interesados es la última regla del art. 43.2: sólo rige cuando no hay
canon, ni Fondo de Reversión, ni activos afectos, ni valor señalado por la Administración. -/
theorem el_valor_declarado_es_la_ultima_regla_de_la_concesion
    (c : Criterios) (d : Centimos) :
    BaseImponibleDeLaConcesion c { valorDeclaradoPorLosInteresados := d } = d := by
  unfold BaseImponibleDeLaConcesion
  rfl

/-! ## 4. Arrendamientos (arts. 10.2, 14 y 48) -/

-- Art. 48: seis años cuando la duración no consta y un mínimo de tres en las fincas urbanas sujetas
-- a prórroga forzosa.
example : AniosQueSeComputan {} = 6 := by decide
example : AniosQueSeComputan { duracionPactadaEnAnios := some 5 } = 5 := by decide
example : AniosQueSeComputan { duracionPactadaEnAnios := some 1 } = 1 := by decide
example : AniosQueSeComputan
    { duracionPactadaEnAnios := some 1, fincaUrbanaSujetaAProrrogaForzosa := true } = 3 := by decide
example : AniosQueSeComputan
    { duracionPactadaEnAnios := some 2, fincaUrbanaSujetaAProrrogaForzosa := true } = 3 := by decide
example : AniosQueSeComputan
    { duracionPactadaEnAnios := some 3, fincaUrbanaSujetaAProrrogaForzosa := true } = 3 := by decide
example : AniosQueSeComputan
    { duracionPactadaEnAnios := some 4, fincaUrbanaSujetaAProrrogaForzosa := true } = 4 := by decide
example : AniosQueSeComputan { fincaUrbanaSujetaAProrrogaForzosa := true } = 6 := by decide
example : AniosQueSeComputan
    { duracionPactadaEnAnios := some 0, fincaUrbanaSujetaAProrrogaForzosa := true } = 3 := by decide
example : AniosQueSeComputan { duracionPactadaEnAnios := some 30 } = 30 := by decide

-- Art. 48: la base es la renta por todo el período computable, y la prórroga forzosa no añade nada.
example : BaseDelArrendamientoReglamento {}
    { rentaAnual := euros 12000, duracionPactadaEnAnios := some 5 } = euros 60000 := by decide
example : BaseDelArrendamientoReglamento {} { rentaAnual := euros 12000 } = euros 72000 := by decide
example : BaseDelArrendamientoReglamento {}
    { rentaAnual := euros 12000, duracionPactadaEnAnios := some 1
      fincaUrbanaSujetaAProrrogaForzosa := true } = euros 36000 := by decide
example : BaseDelArrendamientoReglamento {}
    { rentaAnual := euros 12000, duracionPactadaEnAnios := some 5
      prorrogaQueSeProduce := .forzosa } = euros 60000 := by decide
example : BaseDelArrendamientoReglamento {}
    { rentaAnual := euros 12000, duracionPactadaEnAnios := some 5
      prorrogaQueSeProduce := .forzosa, aniosDeLaProrrogaConvencional := 5 } = euros 60000 :=
  by decide

-- Art. 10.2 y 48, párrafo segundo: la prórroga convencional se liquida por el incremento patrimonial
-- del período prorrogado —2 años de 12.000 € son 24.000 €— y no por el contrato entero; los dos
-- últimos casos aplican la lectura alternativa, que vuelve a liquidar el contrato con la prórroga.
example : BaseDeLaProrrogaConvencional {}
    { rentaAnual := euros 12000, aniosDeLaProrrogaConvencional := 2 } = euros 24000 := by decide
example : BaseDelArrendamientoReglamento {}
    { rentaAnual := euros 12000, duracionPactadaEnAnios := some 5
      prorrogaQueSeProduce := .convencional, aniosDeLaProrrogaConvencional := 2 } =
      euros 84000 := by decide
example : BaseDelArrendamientoReglamento
    { laProrrogaConvencionalSeLiquidaSoloPorElPeriodoProrrogado := false }
    { rentaAnual := euros 12000, duracionPactadaEnAnios := some 5
      prorrogaQueSeProduce := .convencional, aniosDeLaProrrogaConvencional := 2 } =
      euros 144000 := by decide
example : BaseDeLaProrrogaConvencional
    { laProrrogaConvencionalSeLiquidaSoloPorElPeriodoProrrogado := false }
    { rentaAnual := euros 12000, duracionPactadaEnAnios := some 5
      aniosDeLaProrrogaConvencional := 2 } = euros 84000 := by decide

-- Art. 48 y 52 derogado: la cuota se rige por la escala supletoria del art. 12.1 de la LITPAJD.
example : CuotaDelArrendamiento {}
    (BaseDelArrendamientoReglamento {} { rentaAnual := euros 1000 }) = 3077 := by decide
example : CuotaDelArrendamiento {}
    (BaseDelArrendamientoReglamento {}
      { rentaAnual := euros 1000, duracionPactadaEnAnios := some 10 }) = 4000 := by decide

/-- La prórroga forzosa no queda sujeta: el arrendamiento que la produce tributa exactamente como si
no se hubiera producido, sin que importe cuántos años de prórroga convencional se hubieran pactado. -/
theorem la_prorroga_forzosa_no_anade_ni_quita_base (c : Criterios) (a : Arrendamiento) :
    BaseDelArrendamientoReglamento c { a with prorrogaQueSeProduce := .forzosa } =
      a.rentaAnual * AniosQueSeComputan a := by
  unfold BaseDelArrendamientoReglamento
  rfl

/-- La prórroga convencional nunca rebaja la base: siempre añade la del período prorrogado, sea cual
sea la lectura del art. 48. -/
theorem la_prorroga_convencional_nunca_rebaja_la_base (c : Criterios) (a : Arrendamiento) :
    a.rentaAnual * AniosQueSeComputan a ≤ BaseDelArrendamientoReglamento c a := by
  unfold BaseDelArrendamientoReglamento
  split <;> simp <;> exact Nat.le_add_right ..

/-- Cuando la duración no consta se liquidan seis anualidades completas, sin perjuicio de las
liquidaciones adicionales del art. 48. -/
theorem el_arrendamiento_sin_duracion_cuesta_seis_anualidades (c : Criterios) (renta : Centimos) :
    BaseDelArrendamientoReglamento c { rentaAnual := renta } = renta * 6 := by
  unfold BaseDelArrendamientoReglamento AniosQueSeComputan
  rfl

/-- En los arrendamientos que no son de finca urbana con prórroga forzosa, el plazo más largo nunca
paga menos: la base crece con los años pactados. -/
theorem el_arrendamiento_mas_largo_nunca_paga_menos (renta : Centimos) (n m : Nat) (h : n ≤ m) :
    BaseDelArrendamientoReglamento {}
        { rentaAnual := renta, duracionPactadaEnAnios := some n } ≤
      BaseDelArrendamientoReglamento {}
        { rentaAnual := renta, duracionPactadaEnAnios := some m } := by
  have hn : AniosQueSeComputan { rentaAnual := renta, duracionPactadaEnAnios := some n } = n := rfl
  have hm : AniosQueSeComputan { rentaAnual := renta, duracionPactadaEnAnios := some m } = m := rfl
  unfold BaseDelArrendamientoReglamento
  rw [hn, hm]
  simp only [Nat.add_zero]
  exact Nat.mul_le_mul_left renta h

/-! ## 5. Disolución de comunidades de bienes (arts. 60 y 61) -/

-- Art. 61.2: la comunidad que no fue gravada en su constitución y reparte en proporción a las cuotas
-- no tributa por el impuesto, y la actividad empresarial no añade gravamen con la lectura adoptada.
example : ConceptoDeLaDisolucion {} {} = none := by decide
example : ConceptoDeLaDisolucion {} { realizoActividadesEmpresariales := false } = none := by decide
example : ConceptoDeLaDisolucion {} { realizoActividadesEmpresariales := true } = none := by decide
example : ConceptoDeLaDisolucion
    { laActividadEmpresarialNoImpideLaDisolucionSinExceso := false }
    { realizoActividadesEmpresariales := true } = some .transmisionesPatrimonialesOnerosas :=
  by decide

-- Art. 61.1: la comunidad gravada en su constitución se disuelve como una sociedad, y eso prevalece
-- sobre la proporción y sobre la actividad empresarial.
example : ConceptoDeLaDisolucion {} { laComunidadResultoGravadaEnSuConstitucion := true } =
    some .operacionesSocietarias := by decide
example : ConceptoDeLaDisolucion {}
    { laComunidadResultoGravadaEnSuConstitucion := true
      realizoActividadesEmpresariales := true
      lasAdjudicacionesGuardanLaDebidaProporcionConLasCuotas := false } =
    some .operacionesSocietarias := by decide
example : ConceptoDeLaDisolucion {}
    { laComunidadResultoGravadaEnSuConstitucion := true
      lasAdjudicacionesGuardanLaDebidaProporcionConLasCuotas := false
      valorDeLoAdjudicadoACadaComunero := euros 100000 } = some .operacionesSocietarias :=
  by decide

-- Art. 61.2: sin proporción, el exceso tributa por transmisiones patrimoniales onerosas, haya o no
-- actividad empresarial y con las dos lecturas del criterio.
example : ConceptoDeLaDisolucion {}
    { lasAdjudicacionesGuardanLaDebidaProporcionConLasCuotas := false } =
    some .transmisionesPatrimonialesOnerosas := by decide
example : ConceptoDeLaDisolucion { laActividadEmpresarialNoImpideLaDisolucionSinExceso := false }
    { lasAdjudicacionesGuardanLaDebidaProporcionConLasCuotas := false
      realizoActividadesEmpresariales := true } = some .transmisionesPatrimonialesOnerosas :=
  by decide

-- Art. 60.1: la adquisición proindiviso con finalidad empresarial añade la operación societaria a la
-- transmisión patrimonial onerosa; sin esa finalidad sólo hay transmisión.
example : LiquidacionesDeLaAdquisicionProindiviso false = [.transmisionesPatrimonialesOnerosas] :=
  by decide
example : LiquidacionesDeLaAdquisicionProindiviso true =
    [.transmisionesPatrimonialesOnerosas, .operacionesSocietarias] := by decide
example : LiquidacionesDeLaVentaDeParticipacionesDeBuque false =
    [.transmisionesPatrimonialesOnerosas] := by decide
example : LiquidacionesDeLaVentaDeParticipacionesDeBuque true =
    [.transmisionesPatrimonialesOnerosas, .operacionesSocietarias] := by decide

/-- La disolución que guarda la proporción con las cuotas nunca se liquida por transmisiones
patrimoniales onerosas cuando la comunidad no fue gravada en su constitución, se lea como se lea el
art. 61.2. -/
theorem la_disolucion_proporcionada_no_tributa_por_tpo (c : Criterios)
    (d : DisolucionDeCondominio) (hc : c.laActividadEmpresarialNoImpideLaDisolucionSinExceso = true)
    (hg : d.laComunidadResultoGravadaEnSuConstitucion = false)
    (hp : d.lasAdjudicacionesGuardanLaDebidaProporcionConLasCuotas = true) :
    ConceptoDeLaDisolucion c d ≠ some .transmisionesPatrimonialesOnerosas := by
  unfold ConceptoDeLaDisolucion
  rw [hc, hg, hp]
  intro h
  cases h

/-- La comunidad que no guarda la proporción tributa por transmisiones patrimoniales onerosas pase lo
que pase: ni la ausencia de actividad empresarial ni la lectura del criterio la salvan. -/
theorem la_comunidad_que_no_guarda_la_proporcion_tributa_siempre (c : Criterios)
    (d : DisolucionDeCondominio) (hg : d.laComunidadResultoGravadaEnSuConstitucion = false)
    (hp : d.lasAdjudicacionesGuardanLaDebidaProporcionConLasCuotas = false) :
    ConceptoDeLaDisolucion c d = some .transmisionesPatrimonialesOnerosas := by
  unfold ConceptoDeLaDisolucion
  rw [hg, hp]
  rfl

/-- La comunidad gravada en su constitución se liquida como disolución de sociedades y nunca por
transmisiones patrimoniales onerosas, aunque después reparta en exceso y haya explotado los bienes. -/
theorem la_comunidad_gravada_nunca_tributa_por_tpo (c : Criterios) (d : DisolucionDeCondominio)
    (h : d.laComunidadResultoGravadaEnSuConstitucion = true) :
    ConceptoDeLaDisolucion c d ≠ some .transmisionesPatrimonialesOnerosas := by
  unfold ConceptoDeLaDisolucion
  rw [h]
  intro hh
  cases hh

/-- La lectura alternativa del art. 61.2 grava la comunidad empresarial que reparte en proporción; la
adoptada no. Es la única diferencia entre las dos lecturas del precepto. -/
theorem el_criterio_del_61_2_decide_la_comunidad_empresarial_proporcionada
    (d : DisolucionDeCondominio) (hg : d.laComunidadResultoGravadaEnSuConstitucion = false)
    (he : d.realizoActividadesEmpresariales = true)
    (hp : d.lasAdjudicacionesGuardanLaDebidaProporcionConLasCuotas = true) :
    ConceptoDeLaDisolucion {} d = none ∧
      ConceptoDeLaDisolucion { laActividadEmpresarialNoImpideLaDisolucionSinExceso := false } d =
        some .transmisionesPatrimonialesOnerosas := by
  refine ⟨?_, ?_⟩
  · unfold ConceptoDeLaDisolucion
    rw [hg, he, hp]
    rfl
  · unfold ConceptoDeLaDisolucion
    rw [hg, he, hp]
    rfl

/-- La finalidad empresarial de la adquisición proindiviso añade la operación societaria sin quitar la
transmisión patrimonial onerosa, y sin ella la operación societaria no aparece. -/
theorem la_finalidad_empresarial_anade_la_operacion_societaria :
    ModalidadOS ∈ LiquidacionesDeLaAdquisicionProindiviso true ∧
      ModalidadOS ∉ LiquidacionesDeLaAdquisicionProindiviso false ∧
      ModalidadTPO ∈ LiquidacionesDeLaAdquisicionProindiviso true := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

/-! ## 6. Plazos (arts. 102, 102 bis, 120, 121 y 122) -/

-- Art. 102.1: treinta días hábiles desde que se causa el acto. Con la convención de cómputo del
-- módulo el día del acto no cuenta, de modo que la ventana de presentación es la de los treinta días
-- siguientes y presentar el mismo día queda fuera de ella.
example : plazoDePresentacionEnDiasHabiles = 30 := by decide
example : DentroDelPlazoDePresentacion Calendario.naturales .notarialOPrivado 0 0 1 := by decide
example : DentroDelPlazoDePresentacion Calendario.naturales .notarialOPrivado 0 0 30 := by decide
example : ¬ DentroDelPlazoDePresentacion Calendario.naturales .notarialOPrivado 0 0 31 := by decide
example : ¬ DentroDelPlazoDePresentacion Calendario.naturales .notarialOPrivado 0 0 0 := by decide

-- Con fines de semana (día 0 = lunes), a partir del viernes 4 el trigésimo día hábil es el viernes 46:
-- los sábados y domingos no consumen días hábiles, y el sábado 47 y el domingo 48, inhábiles y
-- posteriores al vencimiento, ya quedan fuera (`Calendario.DentroDeHabiles`, Ley 39/2015, art. 30.5).
example : DentroDelPlazoDePresentacion Calendario.conFinesDeSemana .notarialOPrivado 4 4 46 :=
  by decide
example : ¬ DentroDelPlazoDePresentacion Calendario.conFinesDeSemana .notarialOPrivado 4 4 47 :=
  by decide
example : ¬ DentroDelPlazoDePresentacion Calendario.conFinesDeSemana .notarialOPrivado 4 4 48 :=
  by decide
example : ¬ DentroDelPlazoDePresentacion Calendario.conFinesDeSemana .notarialOPrivado 4 4 49 :=
  by decide

-- Art. 102.1, párrafo segundo: en los documentos judiciales el acto se entiende causado en la firmeza
-- de la resolución, de modo que lo que en el documento privado está fuera de plazo aquí está dentro.
example : InicioDelPlazo .judicial 0 10 = 10 := by decide
example : InicioDelPlazo .notarialOPrivado 0 10 = 0 := by decide
example : DentroDelPlazoDePresentacion Calendario.naturales .judicial 0 10 40 := by decide
example : ¬ DentroDelPlazoDePresentacion Calendario.naturales .judicial 0 10 41 := by decide
example : ¬ DentroDelPlazoDePresentacion Calendario.naturales .notarialOPrivado 0 10 40 := by decide

-- Art. 102.2 y 102.5: el litigio no interrumpe el plazo de presentación, permite suspender la
-- autoliquidación, y la suspensión interrumpe la prescripción de la acción de la Administración.
example : SeInterrumpeElPlazoDePresentacion { demandaInterpuesta := true } = false := by decide
example : PuedeSuspenderseLaAutoliquidacion { demandaInterpuesta := true } = true := by decide
example : PuedeSuspenderseLaAutoliquidacion {} = false := by decide
example : SeInterrumpeLaPrescripcion { demandaInterpuesta := true } = true := by decide
example : SeInterrumpeLaPrescripcion {} = false := by decide

-- Art. 102.4: seis meses de inactividad, y no cinco, habilitan a la Administración.
example : LaAdministracionPuedeExigirLaAutoliquidacion { mesesSinInstarLaContinuacion := 5 } = false :=
  by decide
example : LaAdministracionPuedeExigirLaAutoliquidacion { mesesSinInstarLaContinuacion := 6 } = true :=
  by decide
example : LaAdministracionPuedeExigirLaAutoliquidacion { mesesSinInstarLaContinuacion := 7 } = true :=
  by decide
example : LaAdministracionPuedeExigirLaAutoliquidacion {} = false := by decide

-- Art. 102 bis: más de cien adquisiciones mensuales e importe individual que no supere 1.000 euros.
example : AdmiteAutoliquidacionMensual 101 (euros 1000) = true := by decide
example : AdmiteAutoliquidacionMensual 101 (eurosC 1000 1) = false := by decide
example : AdmiteAutoliquidacionMensual 100 (euros 500) = false := by decide
example : AdmiteAutoliquidacionMensual 0 0 = false := by decide
example : plazoDel102bisEnDiasHabiles = 30 := by decide

-- Art. 120: la tasación pericial contradictoria sólo procede contra un valor comprobado superior al
-- declarado, y el céntimo de diferencia ya la abre.
example : ProcedeLaTasacionPericialContradictoria (euros 100000) (euros 100000) = false := by decide
example : ProcedeLaTasacionPericialContradictoria (euros 100000) (eurosC 100000 1) = true := by decide
example : ProcedeLaTasacionPericialContradictoria (euros 120000) (euros 100000) = false := by decide
example : diasParaSolicitarlaTasacionLosTransmitentes = 15 := by decide
example : diasParaLaHojaDeAprecio = 15 := by decide

-- Art. 121.4.ª: el 10 por 100 exacto sirve y un céntimo más no.
example : SirveLaTasacionDelInteresado (euros 110000) (euros 100000) = true := by decide
example : SirveLaTasacionDelInteresado (eurosC 110000 1) (euros 100000) = false := by decide
example : SirveLaTasacionDelInteresado (euros 92000) (euros 100000) = true := by decide

-- Art. 121.4.ª, el segundo límite: sobre una tasación del interesado de 2.000.000 €, 120.202,42 € de
-- más todavía sirven y un céntimo más ya no.
example : SirveLaTasacionDelInteresado (eurosC 2120202 42) (euros 2000000) = true := by decide
example : SirveLaTasacionDelInteresado (eurosC 2120202 43) (euros 2000000) = false := by decide

-- Art. 121.6.ª: la tasación pericial nunca hace bajar la base del valor declarado.
example : BaseTrasLaTasacionPericial (euros 90000) (euros 100000) = euros 100000 := by decide
example : BaseTrasLaTasacionPericial (euros 120000) (euros 100000) = euros 120000 := by decide
example : BaseSiSirveLaTasacionDelInteresado (euros 95000) (euros 100000) = euros 100000 := by decide
example : BaseSiSirveLaTasacionDelInteresado (euros 120000) (euros 100000) = euros 120000 := by decide

-- Art. 121.8.ª: el 20 por 100 exacto ya traslada los gastos al sujeto pasivo, porque el precepto dice
-- «superior en un 20 por 100» y no «superior en más de un 20 por 100».
example : PagaLosGastosDeLaPericiaElSujetoPasivo (euros 120) (euros 100) = true := by decide
example : PagaLosGastosDeLaPericiaElSujetoPasivo (eurosC 119 99) (euros 100) = false := by decide
example : AbonaLosGastosLaAdministracion (eurosC 99 99) (euros 100) = true := by decide
example : AbonaLosGastosLaAdministracion (euros 100) (euros 100) = false := by decide
example : LaFranjaDelVeintePorCienNoTieneRegla (euros 100) (euros 100) = true := by decide
example : LaFranjaDelVeintePorCienNoTieneRegla (eurosC 119 99) (euros 100) = true := by decide
example : LaFranjaDelVeintePorCienNoTieneRegla (euros 120) (euros 100) = false := by decide
example : LaFranjaDelVeintePorCienNoTieneRegla (eurosC 99 99) (euros 100) = false := by decide

-- Art. 91: la comprobación nunca rebaja la base y sólo surte efecto en el Impuesto sobre el Patrimonio
-- cuando supera el valor que resulta de sus reglas.
example : BaseTrasLaComprobacion (euros 100000) (euros 120000) = euros 120000 := by decide
example : BaseTrasLaComprobacion (euros 120000) (euros 100000) = euros 120000 := by decide
example : SurteEfectoEnElImpuestoSobreElPatrimonio (euros 120000) (euros 100000) = true := by decide
example : SurteEfectoEnElImpuestoSobreElPatrimonio (euros 100000) (euros 100000) = false := by decide

-- Art. 122.4: la nota marginal de afección caduca a los cinco años.
example : LaNotaMarginalSigueVigente 0 = true := by decide
example : LaNotaMarginalSigueVigente 4 = true := by decide
example : LaNotaMarginalSigueVigente 5 = false := by decide
example : LaNotaMarginalSigueVigente 100 = false := by decide
example : SeJustificaLaSituacionFiscal true false false = true := by decide
example : SeJustificaLaSituacionFiscal false true false = true := by decide
example : SeJustificaLaSituacionFiscal false false false = false := by decide

/-- En los documentos judiciales la fecha del acto no interviene: dos resoluciones dictadas en fechas
distintas y firmes el mismo día abren el mismo plazo. -/
theorem el_documento_judicial_no_cuenta_desde_el_acto (cal : Calendario) (a a' f p : Dia) :
    DentroDelPlazoDePresentacion cal .judicial a f p ↔
      DentroDelPlazoDePresentacion cal .judicial a' f p := by
  unfold DentroDelPlazoDePresentacion InicioDelPlazo
  rfl

/-- En los documentos notariales y privados no interviene la firmeza: lo que cuenta es la fecha del
acto, de modo que dos documentos otorgados el mismo día comparten plazo aunque se firme distinto. -/
theorem el_documento_privado_no_cuenta_desde_la_firmeza (cal : Calendario) (a f f' p : Dia) :
    DentroDelPlazoDePresentacion cal .notarialOPrivado a f p ↔
      DentroDelPlazoDePresentacion cal .notarialOPrivado a f' p := by
  unfold DentroDelPlazoDePresentacion InicioDelPlazo
  rfl

/-- Los seis meses de inactividad del art. 102.4 son un mínimo: alcanzados, la Administración puede
exigir la autoliquidación en cualquier momento posterior. -/
theorem la_inactividad_de_seis_meses_habilita_a_la_administracion (l : Litigio)
    (h : 6 ≤ l.mesesSinInstarLaContinuacion) :
    LaAdministracionPuedeExigirLaAutoliquidacion l = true := by
  unfold LaAdministracionPuedeExigirLaAutoliquidacion
    mesesDeInactividadQuePermitenExigirLaAutoliquidacion
  exact decide_eq_true h

/-- El litigio no detiene el plazo de presentación, pero la suspensión de la autoliquidación que
permite interrumpe la prescripción de la acción de la Administración. -/
theorem el_litigio_suspende_la_liquidacion_y_la_prescripcion (l : Litigio)
    (h : l.demandaInterpuesta = true) :
    SeInterrumpeElPlazoDePresentacion l = false ∧ SeInterrumpeLaPrescripcion l = true := by
  refine ⟨rfl, ?_⟩
  unfold SeInterrumpeLaPrescripcion PuedeSuspenderseLaAutoliquidacion
  exact h

/-- La autoliquidación mensual del art. 102 bis exige a la vez más de cien adquisiciones y que ninguna
supere 1.000 euros: cumplir una sola de las dos condiciones no basta. -/
theorem la_autoliquidacion_mensual_exige_las_dos_condiciones (n : Nat) (i : Centimos) :
    AdmiteAutoliquidacionMensual n i = true ↔ 100 < n ∧ i ≤ euros 1000 := by
  unfold AdmiteAutoliquidacionMensual
    adquisicionesMensualesQuePermitenAutoliquidarPorMesCompleto
    importeMaximoPorAdquisicionParaAutoliquidarPorMesCompleto
  rw [Bool.and_eq_true, decide_eq_true_eq, decide_eq_true_eq]

/-- Bajar la tasación del perito de la Administración nunca perjudica al interesado: si su tasación
servía, sigue sirviendo con una cifra menor. -/
theorem bajar_la_tasacion_de_la_administracion_nunca_perjudica (a a' i : Centimos) (h : a' ≤ a)
    (hs : SirveLaTasacionDelInteresado a i = true) : SirveLaTasacionDelInteresado a' i = true := by
  have h1 : decide (a * 10000 ≤ i * 11000) = true ∧
      decide (a ≤ i + limiteEnCentimosDeLaDiferenciaConLaTasacionDelInteresado) = true := by
    simpa [SirveLaTasacionDelInteresado] using hs
  obtain ⟨hp, hc⟩ := h1
  have hp' : a * 10000 ≤ i * 11000 := of_decide_eq_true hp
  have hc' : a ≤ i + limiteEnCentimosDeLaDiferenciaConLaTasacionDelInteresado :=
    of_decide_eq_true hc
  unfold SirveLaTasacionDelInteresado
  rw [Bool.and_eq_true]
  constructor
  · exact decide_eq_true (Nat.le_trans (Nat.mul_le_mul_right 10000 h) hp')
  · exact decide_eq_true (Nat.le_trans h hc')

/-! ## 7. Fronteras -/

/-- Las tres fronteras del exceso de adjudicación: el 150 por 100 exacto no se liquida, un céntimo más
sí, y un céntimo más que el título tampoco. -/
theorem fronteras_del_exceso :
    SuperaElCincuentaPorCienDelTitulo (euros 150000) (euros 100000) = false ∧
      SuperaElCincuentaPorCienDelTitulo (eurosC 150000 1) (euros 100000) = true ∧
      SuperaElCincuentaPorCienDelTitulo (eurosC 100000 1) (euros 100000) = false := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

/-- Las cuatro fronteras de la concesión: cinco años siguen en el suelo del 10 por 100, seis ya no,
cuarenta y nueve quedan dos puntos por debajo del techo y cincuenta lo alcanzan. -/
theorem fronteras_de_la_concesion :
    PorcentajeDeLaConcesionPorLosActivos 5 = 1000 ∧
      PorcentajeDeLaConcesionPorLosActivos 6 = 1200 ∧
      PorcentajeDeLaConcesionPorLosActivos 49 = 9800 ∧
      PorcentajeDeLaConcesionPorLosActivos 50 = 10000 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide

/-- Las cinco fronteras de los plazos, con el calendario de días naturales: treinta días sí y treinta
y uno no; cien adquisiciones mensuales no bastan y 101 sí, con 1.000 euros por adquisición y no un
céntimo más. -/
theorem fronteras_de_los_plazos :
    DentroDelPlazoDePresentacion Calendario.naturales .notarialOPrivado 0 0 30 ∧
      ¬ DentroDelPlazoDePresentacion Calendario.naturales .notarialOPrivado 0 0 31 ∧
      AdmiteAutoliquidacionMensual 100 (euros 1000) = false ∧
      AdmiteAutoliquidacionMensual 101 (euros 1000) = true ∧
      AdmiteAutoliquidacionMensual 101 (eurosC 1000 1) = false := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> decide

end LeyEspanola.Pruebas.AdversarialesRITPAJD
