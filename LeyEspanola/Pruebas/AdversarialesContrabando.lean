import LeyEspanola.OtrosTributos.Contrabando

/-!
# Pruebas adversariales de la Ley Orgánica 12/1995, de represión del contrabando

Casos límite y trampas jurídicas sobre `LeyEspanola/OtrosTributos/Contrabando.lean`. Cada
comprobación se escribe contra el texto consolidado (`fuentes/es/BOE-A-1995-26836.md`), no contra
los `example` del módulo probado: se busca la frontera exacta de los tres umbrales del artículo 2
—150.000, 50.000 y 15.000 euros—, la supresión del umbral por la organización del artículo 2.3.a,
el cierre definitivo del artículo 12.2.b y el reparto de la clausura y de la suspensión del
artículo 3.3.b, y la prescripción del artículo 15.

Criterio de las fronteras: los tres umbrales se enuncian con «igual o superior» —el del apartado 1
y el del apartado 2 en la cabecera de cada apartado («siempre que el valor ... sea igual o superior a
150.000 euros», «... a 50.000 euros») y el de las labores de tabaco en la letra b) del apartado 3—,
de modo que el umbral queda **dentro** del tipo: 150.000 € son delito y 149.999,99 € no; 50.000 €
son delito en las clases del apartado 2 y 49.999,99 € no; 15.000 € son delito en el tabaco y
14.999,99 € no. Las comprobaciones van al céntimo: `euros 150000 - 1` es 149.999,99 €.

Lo que las pruebas obligan a que sea cierto, y que conviene tener a la vista al leer el módulo:

1. **Los tres umbrales se aplican por clase y no por valor.** 150.000 € de bienes de lícito
   comercio y de mercancías sujetas a medidas de política comercial; 50.000 € de las nueve clases
   del apartado 2; 15.000 € de las labores de tabaco. Un precursor de drogas es mercancía del
   apartado 2 (50.000 €) y una sustancia química tóxica es del apartado 3.a (sin umbral): la pareja
   `Clase.SinUmbral`/`Clase.EnSupuesto22` tiene que separarlas.
2. **La organización criminal suprime el umbral; la que no lo es, no.** Con la lectura adoptada
   (`laOrganizacionEsLaDelCodigoPenal := true`) una sociedad que importa 100.000 € de mercancía de
   lícito comercio con sus propios camiones no comete delito; por medio de una organización del
   artículo 570 bis del Código Penal, sí, y con cualquier valor, incluso cero. La marca
   `organizacionCriminal` sin `porOrganizacion` no basta: el precepto exige que el contrabando «se
   realice a través de» la organización.
3. **El cierre definitivo del artículo 12.2.b es la regla más estrecha de la ley:** exige labores de
   tabaco, que la infracción sea muy grave y dos resoluciones firmes por delito o por infracción muy
   grave dentro de los cinco años anteriores. Un antecedente grave y firme gradúa la multa
   (art. 12bis.1.a) y no cuenta para cerrar; dos leves tampoco; uno de seis años tampoco.
4. **El tabaco lleva clausura y el resto del apartado 2, suspensión.** El artículo 3.3.b fija
   duración (seis meses a dos años) solo para la suspensión del apartado 2: la clausura del
   apartado 3 se impone sin plazo en el texto y el módulo la deja sin duración.
5. **La prescripción es de cuatro años para las dos cosas**, con un día de diferencia: la infracción
   se cuenta desde el día de la comisión (art. 15.1) y la sanción desde el siguiente a la firmeza
   (art. 15.2), que es la única asimetría que el texto marca.

Lo que el módulo probado deja al llamante y estas pruebas fijan con una composición:

* `penaPersonaJuridica` supone que concurre el delito, como dice su docstring: devuelve clausura
  para las labores de tabaco aunque el valor sea cero, que no es delito. La comprobación
  `la_pena_de_la_persona_juridica_no_comprueba_el_delito` fija esa consecuencia.
* El artículo 3.3.b solo añade medida accesoria en los supuestos de los apartados 2 y 3 del
  artículo 2: una persona jurídica que importa 200.000 € de bienes de lícito comercio responde con
  multa y prohibición de subvenciones, y no con cierre ni suspensión. No es un defecto del modelo,
  pero es el resultado que un lector no espera.
* `cierreDefinitivoPorValor` compone la graduación del artículo 11.2 con el cierre del 12.2.b, que
  el módulo deja separadas: 6.000 € de labores de tabaco son infracción grave y no permiten el
  cierre definitivo, y 6.001 € son muy graves y sí.
* `CierreDefinitivoConDosOcasiones` añade el requisito que el modelo no puede expresar: el artículo
  12.2.b exige «en, al menos, dos ocasiones, en virtud de sentencias o resoluciones administrativas
  firmes» y `Antecedente` no tiene identidad, de modo que `HayReiteracionParaElCierre a a` es
  cierto con una sola resolución. Las pruebas lo demuestran
  (`una_sola_resolucion_basta_para_el_modelo`) y usan la composición para exigir dos referencias
  distintas.

Dudas que el módulo resuelve por su cuenta y que estas pruebas dejan a la vista:

* [LOC 2.3.a] enumera «sustancias químicas tóxicas y sus precursores»; el módulo no tiene una clase
  para los precursores de esas sustancias, solo para los de drogas (art. 1.15, apartado 2.c.3), que
  llevan el umbral de 50.000 €. Clasificar un precursor de sustancia tóxica como
  `.sustanciasQuimicas` (sin umbral) es lo que se sigue de su artículo 1.16; clasificarlo como
  `.precursoresDrogas` le daría un umbral que el texto no le pone.
* [LOC 2.4] acumula el valor de «una pluralidad de acciones» sin decir qué pasa si la pluralidad
  mezcla bienes de los apartados 1 y 2, que tienen umbrales distintos: `EsDelitoAcumulado` recibe
  la clase como parámetro y el modelo aplica el umbral de una sola clase. Las pruebas muestran que
  la misma lista de bienes da delito con las dos clases que se prueban.

Cobertura: 202 comprobaciones `example ... := by decide` y 32 teoremas en ocho bloques, más cinco
definiciones de apoyo —los tres antecedentes con nombre (`muyGraveOPorDelito`, `graveFirme` y
`muyGraveNoFirme`) y las dos composiciones del cierre definitivo— y la estructura `Resolucion` con
su conversión a `Antecedente`, que solo existen para poder exigir dos ocasiones distintas.
-/

namespace LeyEspanola.Pruebas.AdversarialesContrabando

open LeyEspanola.OtrosTributos (Centimos PuntosBasicos aplicarPuntosBasicos euros)
open LeyEspanola.OtrosTributos.Contrabando

/-! ## Definiciones de apoyo -/

/-- Antecedente firme por delito de contrabando o por infracción administrativa muy grave, de
`anios` años antes de la comisión: el único que el art. 12.2.b admite para el cierre definitivo. -/
def muyGraveOPorDelito (anios : Nat) : Antecedente :=
  { firme := true, anios := anios, esMuyGraveOPorDelito := true }

/-- Antecedente firme por una infracción grave o leve: grada la multa (art. 12bis.1.a), porque el
precepto admite «cualquier infracción administrativa de contrabando», y no cuenta para el cierre
definitivo (art. 12.2.b). -/
def graveFirme (anios : Nat) : Antecedente := { firme := true, anios := anios }

/-- Antecedente muy grave que todavía no es firme: no gradúa ni cuenta para el cierre. -/
def muyGraveNoFirme (anios : Nat) : Antecedente :=
  { firme := false, anios := anios, esMuyGraveOPorDelito := true }

/-- [LOC 12.2.b] El cierre definitivo aplicado al valor del bien, tomando la clase de infracción que
el art. 11.2 hace corresponder a ese valor: la composición que el módulo probado deja al llamante,
porque `CierreDefinitivo` recibe la clase de infracción ya calculada. -/
def cierreDefinitivoPorValor (valor : Centimos) (primero segundo : Antecedente) : Prop :=
  CierreDefinitivo (mercancia .laboresTabaco valor)
    (claseInfraccion (mercancia .laboresTabaco valor)) primero segundo

instance (valor : Centimos) (primero segundo : Antecedente) :
    Decidable (cierreDefinitivoPorValor valor primero segundo) :=
  inferInstanceAs
    (Decidable (CierreDefinitivo (mercancia .laboresTabaco valor)
      (claseInfraccion (mercancia .laboresTabaco valor)) primero segundo))

/-- Resolución sancionadora con su referencia, para poder exigir que las dos ocasiones del art.
12.2.b sean resoluciones distintas y no la misma contada dos veces. -/
structure Resolucion where
  referencia : Nat
  firme : Bool := true
  anios : Nat := 0
  esMuyGraveOPorDelito : Bool := true
  deriving BEq, DecidableEq, Repr

/-- Paso de la resolución al antecedente que el módulo probado maneja. -/
def Resolucion.aAntecedente (r : Resolucion) : Antecedente :=
  { firme := r.firme, anios := r.anios, esMuyGraveOPorDelito := r.esMuyGraveOPorDelito }

/-- [LOC 12.2.b] El cierre definitivo exige dos ocasiones distintas —«en, al menos, dos ocasiones,
en virtud de sentencias o resoluciones administrativas firmes»—, requisito que `Antecedente` no
puede expresar porque no tiene identidad. -/
def CierreDefinitivoConDosOcasiones (m : Mercancia) (cl : ClaseInfraccion)
    (primera segunda : Resolucion) : Prop :=
  primera.referencia ≠ segunda.referencia ∧
    CierreDefinitivo m cl primera.aAntecedente segunda.aAntecedente

instance (m : Mercancia) (cl : ClaseInfraccion) (primera segunda : Resolucion) :
    Decidable (CierreDefinitivoConDosOcasiones m cl primera segunda) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-! ## Bloque 1. Artículos 2.1, 2.2 y 2.3.b: los umbrales de 150.000, 50.000 y 15.000 euros -/

/-- [LOC 2] Los tres umbrales son los que el texto escribe: 150.000, 50.000 y 15.000 euros, y están
ordenados de mayor a menor. -/
theorem los_tres_umbrales_son_los_de_la_ley :
    umbralGeneral = euros 150000 ∧ umbralSupuesto22 = euros 50000 ∧
      umbralTabaco = euros 15000 := by decide

/-- [LOC 2] El umbral del tabaco es la décima parte del general (15.000 frente a 150.000), que es lo
que explica que la misma cantidad de labores y de mercancía corriente no se castigue igual. -/
theorem el_umbral_del_tabaco_es_la_decima_parte_del_general :
    10 * umbralTabaco = umbralGeneral := by decide

/-- [LOC 2.2] El umbral de los bienes del apartado 2 es la tercera parte del general (50.000 frente a
150.000). -/
theorem el_umbral_del_apartado_dos_es_la_tercera_parte_del_general :
    3 * umbralSupuesto22 = umbralGeneral := by decide

example : umbralGeneral = euros 150000 := by decide
example : umbralSupuesto22 = euros 50000 := by decide
example : umbralTabaco = euros 15000 := by decide
example : EsDelito (mercancia .licitoComercio (euros 150000)) := by decide
example : ¬ EsDelito (mercancia .licitoComercio (euros 150000 - 1)) := by decide
example : ¬ EsDelito (mercancia .licitoComercio 14999999) := by decide
example : EsDelito (mercancia .generoEstancado (euros 50000)) := by decide
example : ¬ EsDelito (mercancia .generoEstancado (euros 50000 - 1)) := by decide
example : EsDelito (mercancia .faunaFlora (euros 50000)) := by decide
example : ¬ EsDelito (mercancia .faunaFlora (euros 50000 - 1)) := by decide
example : EsDelito (mercancia .materialDefensa (euros 50000)) := by decide
example : ¬ EsDelito (mercancia .materialDefensa (euros 50000 - 1)) := by decide
example : ¬ EsDelito (mercancia .laboresTabaco (euros 15000 - 1)) := by decide
example : EsDelito (mercancia .laboresTabaco (euros 15000)) := by decide
example : ¬ EsDelito (mercancia .generoEstancado (euros 20000)) := by decide
example : EsDelito (mercancia .politicaComercial (euros 150000)) := by decide
example : ¬ EsDelito (mercancia .politicaComercial (euros 150000 - 1)) := by decide
example : umbralDelito (mercancia .politicaComercial 0) = umbralGeneral := by decide
example : umbralDelito (mercancia .precursoresDrogas 0) = umbralSupuesto22 := by decide
example : umbralDelito (mercancia .laboresTabaco 0) = umbralTabaco := by decide
example : umbralDelito (mercancia .licitoComercio 0) = umbralGeneral := by decide
example : 10 * umbralTabaco = umbralGeneral := by decide
example : 3 * umbralSupuesto22 = umbralGeneral := by decide

/-- [LOC 2] El umbral de una mercancía depende de su clase y de la organización, no de su valor: es
lo que permite que la frontera del delito y la graduación por valor del art. 11.2 no se confundan. -/
theorem el_umbral_no_depende_del_valor (clase : Clase) (v w : Centimos) (c : Criterios) :
    umbralDelito (mercancia clase v) c = umbralDelito (mercancia clase w) c := rfl

/-- [LOC 2.1], [LOC 2.2] y [LOC 2.3.b] El umbral es inclusivo para cualquiera de las clases y
cualquiera de las lecturas: con el valor exacto del umbral el hecho ya es delito («igual o
superior»). -/
theorem el_umbral_se_alcanza_con_el_valor_exacto (clase : Clase) (c : Criterios) :
    EsDelito (mercancia clase (umbralDelito (mercancia clase 0) c)) c := by
  unfold EsDelito
  have h : umbralDelito (mercancia clase (umbralDelito (mercancia clase 0) c)) c
      = umbralDelito (mercancia clase 0) c := rfl
  rw [h]
  exact Nat.le_refl _

/-- [LOC 2] Un céntimo por debajo del umbral de su clase no hay delito, sea cual sea la clase: la
frontera no deja hueco entre la infracción y el delito. -/
theorem por_debajo_del_umbral_de_su_clase_no_hay_delito (clase : Clase) (c : Criterios)
    (h : 0 < umbralDelito (mercancia clase 0) c) :
    ¬ EsDelito (mercancia clase (umbralDelito (mercancia clase 0) c - 1)) c := by
  unfold EsDelito
  have hval : umbralDelito (mercancia clase (umbralDelito (mercancia clase 0) c - 1)) c
      = umbralDelito (mercancia clase 0) c := rfl
  rw [hval]
  exact Nat.not_le_of_gt (Nat.sub_lt h (by decide))

/-! ## Bloque 2. Artículo 2.3.a: la organización criminal y las clases sin umbral -/

/-- [LOC 2.3.a] La organización criminal suprime el umbral: el delito existe «con independencia del
valor de los bienes», también con cero euros, sea cual sea la clase y la lectura adoptada. -/
theorem la_organizacion_criminal_suprime_el_umbral (clase : Clase) (valor : Centimos)
    (c : Criterios) : EsDelito (conOrganizacion clase valor true) c := by
  have h : SinUmbralPorOrganizacion (conOrganizacion clase valor true) c = true := by
    unfold SinUmbralPorOrganizacion conOrganizacion
    simp
  unfold EsDelito umbralDelito
  rw [h]
  simp

/-- [LOC 2.3.a] La organización que no es de las del artículo 570 bis del Código Penal no toca el
umbral con la lectura adoptada: el hecho se juzga como si no hubiera organización. -/
theorem la_organizacion_no_criminal_no_suprime_el_umbral (clase : Clase) (valor : Centimos) :
    umbralDelito (conOrganizacion clase valor false) = umbralDelito (mercancia clase valor) := rfl

example : EsDelito (conOrganizacion .licitoComercio 0 true) := by decide
example : EsDelito (conOrganizacion .licitoComercio 0 true) umbralGeneralParaTodos := by decide
example : EsDelito (conOrganizacion .licitoComercio (euros 100000) true) := by decide
example : ¬ EsDelito (conOrganizacion .licitoComercio (euros 100000) false) := by decide
example : EsDelito (conOrganizacion .licitoComercio (euros 100000) false) organizacionAmplia := by
  decide
example : ¬ EsDelito (conOrganizacion .licitoComercio (euros 150000 - 1) false) := by decide
example : EsDelito (conOrganizacion .licitoComercio (euros 150000) false) := by decide
example : ¬ EsDelito (conOrganizacion .politicaComercial (euros 149999) false) := by decide
example : ¬ EsDelito ({ clase := .licitoComercio, valor := 0, organizacionCriminal := true }) := by
  decide
example : ¬ EsDelito (conOrganizacion .laboresTabaco 0 false) := by decide
example : EsDelito (conOrganizacion .laboresTabaco 0 true) := by decide
example : EsDelito (mercancia .drogas 0) := by decide
example : EsDelito (mercancia .tenenciaDelictiva 1) := by decide
example : EsDelito (mercancia .sustanciasQuimicas 1) := by decide
example : EsDelito (mercancia .agentesBiologicos 0) := by decide
example : EsDelito (mercancia .explosivos 0) := by decide
example : umbralDelito (mercancia .armas 0) = 0 := by decide
example : ¬ EsDelito (mercancia .precursoresDrogas 1) := by decide
example : EsDelito (mercancia .precursoresDrogas (euros 50000)) := by decide
example : Clase.SinUmbral .precursoresDrogas = false := by decide
example : Clase.EnSupuesto22 .precursoresDrogas = true := by decide
example : Clase.SinUmbral .sustanciasQuimicas = true := by decide
example : Clase.EnSupuesto22 .sustanciasQuimicas = false := by decide
example : Clase.SinUmbral .laboresTabaco = false := by decide
example : Clase.EnSupuesto22 .laboresTabaco = true := by decide
example : EnSupuesto23 (mercancia .laboresTabaco 0) := by decide
example : EnSupuesto23 (mercancia .licitoComercio 0) = false := by decide

/-! ## Bloque 3. Artículo 2.4: la acumulación de acciones -/

/-- [LOC 2.4] La acumulación hace delito lo que por separado no llega al umbral: tres partidas de
5.000 € de labores de tabaco son 15.000 € y ninguna de ellas, aislada, es delito. -/
theorem la_acumulacion_salva_el_umbral_del_tabaco :
    ¬ EsDelito (mercancia .laboresTabaco (euros 5000)) ∧
      EsDelitoAcumulado .laboresTabaco
        [mercancia .laboresTabaco (euros 5000), mercancia .laboresTabaco (euros 5000),
         mercancia .laboresTabaco (euros 5000)] := by decide

example : EsDelitoAcumulado .laboresTabaco
    [mercancia .laboresTabaco (euros 5000), mercancia .laboresTabaco (euros 5000),
     mercancia .laboresTabaco (euros 5000)] := by decide
example : ¬ EsDelitoAcumulado .laboresTabaco
    [mercancia .laboresTabaco (euros 5000), mercancia .laboresTabaco (euros 4999),
     mercancia .laboresTabaco (euros 5000)] := by decide
example : EsDelitoAcumulado .licitoComercio
    [mercancia .licitoComercio (euros 100000), mercancia .licitoComercio (euros 50000)] := by decide
example : ¬ EsDelitoAcumulado .licitoComercio
    [mercancia .licitoComercio (euros 100000), mercancia .licitoComercio (euros 49999)] := by
  decide
example : ¬ EsDelitoAcumulado .licitoComercio [] := by decide
example : valorAcumulado
    [mercancia .licitoComercio (euros 100000), mercancia .generoEstancado (euros 60000)] =
      euros 160000 := by decide
example : EsDelitoAcumulado .licitoComercio
    [mercancia .licitoComercio (euros 100000), mercancia .generoEstancado (euros 60000)] := by
  decide
example : EsDelitoAcumulado .generoEstancado
    [mercancia .licitoComercio (euros 100000), mercancia .generoEstancado (euros 60000)] := by
  decide

/-! ## Bloque 4. Artículo 11.2: la graduación por valor frente al umbral del delito -/

/-- [LOC 11.2] y [LOC 2.1] El tramo muy grave de la escala general termina justo donde empieza el
delito: 149.999,99 € son infracción muy grave y 150.000 € ya no admiten sanción administrativa. -/
theorem el_tramo_muy_grave_termina_donde_empieza_el_delito :
    claseInfraccion (mercancia .licitoComercio (umbralGeneral - 1)) = .muyGrave ∧
      EsDelito (mercancia .licitoComercio umbralGeneral) ∧
        ¬ EsInfraccionAdministrativa (mercancia .licitoComercio umbralGeneral) := by decide

/-- [LOC 11.2] El límite superior del tramo grave entra en el tramo («entre los importes, ambos
incluidos») y un céntimo más ya es muy grave. -/
theorem el_limite_del_tramo_grave_es_inclusivo :
    claseInfraccion (mercancia .licitoComercio tramoGeneralGrave) = .grave ∧
      claseInfraccion (mercancia .licitoComercio (tramoGeneralGrave + 1)) = .muyGrave := by decide

/-- [LOC 11.2] El techo del tramo grave de las labores de tabaco coincide con el límite que cierra el
tramo leve del resto de bienes del apartado 2 —6.000 euros, «inferior a 6.000» para los leves y
«de 1.000 a 6.000» para los graves del tabaco— y el techo de estos queda por debajo del general. -/
theorem los_limites_de_las_tres_escalas :
    tramoTabacoGrave = tramo22Leve ∧ tramo22Grave < tramoGeneralLeve := by decide

example : claseInfraccion (mercancia .licitoComercio (euros 37500 - 1)) = .leve := by decide
example : claseInfraccion (mercancia .licitoComercio (euros 37500)) = .grave := by decide
example : claseInfraccion (mercancia .licitoComercio (euros 112500)) = .grave := by decide
example : claseInfraccion (mercancia .licitoComercio (euros 112500 + 1)) = .muyGrave := by decide
example : claseInfraccion (mercancia .licitoComercio (umbralGeneral - 1)) = .muyGrave := by decide
example : EsInfraccionAdministrativa (mercancia .licitoComercio (umbralGeneral - 1)) := by decide
example : ¬ EsInfraccionAdministrativa (mercancia .licitoComercio umbralGeneral) := by decide
example : ¬ EsInfraccionAdministrativa (mercancia .drogas 0) := by decide
example : claseInfraccion (mercancia .laboresTabaco (euros 1000 - 1)) = .leve := by decide
example : claseInfraccion (mercancia .laboresTabaco (euros 1000)) = .grave := by decide
example : claseInfraccion (mercancia .laboresTabaco (euros 6000)) = .grave := by decide
example : claseInfraccion (mercancia .laboresTabaco (euros 6001)) = .muyGrave := by decide
example : claseInfraccion (mercancia .dobleUso (euros 6000)) = .grave := by decide
example : claseInfraccion (mercancia .dobleUso (euros 6001)) = .grave := by decide
example : claseInfraccion (mercancia .dobleUso (euros 18001)) = .muyGrave := by decide
example : claseInfraccion (mercancia .politicaComercial (euros 18001)) = .leve := by decide
example : ¬ EsDelito (mercancia .laboresTabaco (euros 14999)) := by decide
example : EsInfraccionAdministrativa (mercancia .laboresTabaco (euros 14999)) := by decide
example : claseInfraccion (mercancia .laboresTabaco (euros 14999)) = .muyGrave := by decide
example : limitesDeGraduacion .laboresTabaco = (tramoTabacoLeve, tramoTabacoGrave) := by decide
example : limitesDeGraduacion .politicaComercial = (tramoGeneralLeve, tramoGeneralGrave) := by
  decide
example : limitesDeGraduacion .dobleUso = (tramo22Leve, tramo22Grave) := by decide

/-! ## Bloque 5. Artículo 12.2.b: el cierre definitivo y la reiteración -/

/-- [LOC 12.2.b] El cierre definitivo exige que los dos antecedentes estén dentro de los cinco años
anteriores a la comisión: uno de seis años no cuenta aunque sea muy grave y firme. -/
theorem el_cierre_definitivo_exige_el_plazo_de_cinco_anios (m : Mercancia)
    (cl : ClaseInfraccion) (primero segundo : Antecedente)
    (h : CierreDefinitivo m cl primero segundo) :
    primero.anios ≤ 5 ∧ segundo.anios ≤ 5 := ⟨h.2.2.1.1.2, h.2.2.2.1.2⟩

/-- [LOC 12bis.1.a] El antecedente que cuenta para el cierre cuenta también para graduar la multa: la
exigencia del art. 12.2.b es más estrecha que la de la reiteración, no distinta. -/
theorem lo_que_cuenta_para_el_cierre_gradua_la_multa (a : Antecedente)
    (h : CuentaParaElCierre a) : EsReiteracion a := h.1

/-- [LOC 12bis.1.a] frente a [LOC 12.2.b] La misma resolución sirve para graduar y no para cerrar: un
solo antecedente grave y firme de un año atrás es reiteración y no habilita el cierre definitivo. -/
theorem la_reiteracion_para_graduar_admite_lo_que_el_cierre_rechaza :
    EsReiteracion (graveFirme 1) ∧ ¬ CuentaParaElCierre (graveFirme 1) := by decide

/-- [LOC 11.2] y [LOC 12.2.b] El cierre definitivo no cabe en el tramo grave del tabaco: con 6.000 €
la infracción es grave y con 6.001 € muy grave, de modo que un euro decide si se puede cerrar el
establecimiento para siempre. -/
theorem el_cierre_definitivo_no_cabe_en_el_tramo_grave_del_tabaco :
    ¬ cierreDefinitivoPorValor (euros 6000) (muyGraveOPorDelito 1) (muyGraveOPorDelito 4) ∧
      cierreDefinitivoPorValor (euros 6001) (muyGraveOPorDelito 1) (muyGraveOPorDelito 4) := by
  decide

/-- [LOC 12.2.b] El modelo no puede distinguir una resolución de sí misma: pasando dos veces el
mismo antecedente el cierre definitivo se cumple, aunque el texto exija dos ocasiones. La
composición con referencias lo rechaza. -/
theorem una_sola_resolucion_basta_para_el_modelo (m : Mercancia) (cl : ClaseInfraccion)
    (r : Resolucion) : ¬ CierreDefinitivoConDosOcasiones m cl r r := by
  intro hcon
  exact hcon.1 rfl

/- La trampa, en el modelo probado: el mismo antecedente contado dos veces basta. -/
example : HayReiteracionParaElCierre (muyGraveOPorDelito 1) (muyGraveOPorDelito 1) := by decide

/-- [LOC 12.2.b] El cierre definitivo con dos ocasiones exige dos resoluciones distintas. -/
theorem el_cierre_definitivo_exige_dos_resoluciones_distintas (m : Mercancia)
    (cl : ClaseInfraccion) (primera segunda : Resolucion)
    (h : CierreDefinitivoConDosOcasiones m cl primera segunda) :
    primera.referencia ≠ segunda.referencia := h.1

example : CierreDefinitivo (mercancia .laboresTabaco 0) .muyGrave
    (muyGraveOPorDelito 0) (muyGraveOPorDelito 5) := by decide
example : ¬ CierreDefinitivo (mercancia .laboresTabaco 0) .muyGrave
    (muyGraveOPorDelito 0) (muyGraveOPorDelito 6) := by decide
example : ¬ CierreDefinitivo (mercancia .laboresTabaco 0) .muyGrave
    (graveFirme 1) (graveFirme 2) := by decide
example : ¬ CierreDefinitivo (mercancia .laboresTabaco 0) .muyGrave
    (muyGraveOPorDelito 1) (graveFirme 2) := by decide
example : ¬ CierreDefinitivo (mercancia .laboresTabaco 0) .muyGrave
    (muyGraveNoFirme 1) (muyGraveOPorDelito 2) := by decide
example : ¬ CierreDefinitivo (mercancia .laboresTabaco 0) .grave
    (muyGraveOPorDelito 1) (muyGraveOPorDelito 2) := by decide
example : ¬ CierreDefinitivo (mercancia .dobleUso 0) .muyGrave
    (muyGraveOPorDelito 1) (muyGraveOPorDelito 2) := by decide
example : ¬ CierreDefinitivo (mercancia .generoProhibido 0) .muyGrave
    (muyGraveOPorDelito 1) (muyGraveOPorDelito 2) := by decide
example : cierreDefinitivoPorValor (euros 6001) (muyGraveOPorDelito 1) (muyGraveOPorDelito 4) := by
  decide
example : ¬ cierreDefinitivoPorValor (euros 6000) (muyGraveOPorDelito 1) (muyGraveOPorDelito 4) := by
  decide
example : ¬ cierreDefinitivoPorValor (euros 20000) (muyGraveOPorDelito 1) (muyGraveOPorDelito 6) := by
  decide
example : EsReiteracion (graveFirme 5) := by decide
example : ¬ EsReiteracion (graveFirme 6) := by decide
example : ¬ CuentaParaElCierre (graveFirme 1) := by decide
example : CuentaParaElCierre (muyGraveOPorDelito 5) := by decide
example : ¬ CuentaParaElCierre (muyGraveOPorDelito 6) := by decide
example : ¬ CuentaParaElCierre (muyGraveNoFirme 1) := by decide
example : CierreDefinitivoConDosOcasiones (mercancia .laboresTabaco 0) .muyGrave
    { referencia := 1 } { referencia := 2 } := by decide
example : ¬ CierreDefinitivoConDosOcasiones (mercancia .laboresTabaco 0) .muyGrave
    { referencia := 1 } { referencia := 1 } := by decide
example : ¬ CierreDefinitivoConDosOcasiones (mercancia .laboresTabaco 0) .muyGrave
    { referencia := 1, anios := 6 } { referencia := 2 } := by decide
example : ¬ CierreDefinitivoConDosOcasiones (mercancia .laboresTabaco 0) .muyGrave
    { referencia := 1, esMuyGraveOPorDelito := false } { referencia := 2 } := by decide
example : ¬ CierreDefinitivoConDosOcasiones (mercancia .laboresTabaco 0) .grave
    { referencia := 1 } { referencia := 2 } := by decide
example : ¬ CierreDefinitivoConDosOcasiones (mercancia .generoProhibido 0) .muyGrave
    { referencia := 1 } { referencia := 2 } := by decide
example : CierreObligatorio (mercancia .laboresTabaco 0) := by decide
example : ¬ CierreObligatorio (mercancia .dobleUso 0) := by decide
example : rangoCierre (mercancia .laboresTabaco 0) .grave = some rangoTabacoGrave := by decide
example : rangoCierre (mercancia .generoProhibido 0) .leve = none := by decide
example : rangoCierre (mercancia .licitoComercio 0) .muyGrave = none := by decide
example : rangoCierre (mercancia .generoProhibido 0) .muyGrave = some rango22MuyGrave := by decide
example : ¬ rangoTabacoGrave.Contiene Calendario.naturales { meses := 6 } := by decide
example : rangoTabacoGrave.Contiene Calendario.naturales { meses := 12 } := by decide
example : ¬ rango22MuyGrave.Contiene Calendario.naturales { meses := 6 } := by decide

/-- [LOC 12.2.b] Las tres horquillas del tabaco están encadenadas al día: el cierre de la infracción
grave empieza el día siguiente al último de la leve y el de la muy grave el siguiente al último de la
grave, sin solaparse ni dejar hueco. -/
theorem las_horquillas_del_tabaco_estan_encadenadas_al_dia :
    rangoTabacoLeve.inferior.aDias Calendario.naturales = 7 ∧
      rangoTabacoLeve.superior.aDias Calendario.naturales + 1
        = rangoTabacoGrave.inferior.aDias Calendario.naturales ∧
        rangoTabacoGrave.superior.aDias Calendario.naturales + 1
          = rangoTabacoMuyGrave.inferior.aDias Calendario.naturales := by decide

/-! ## Bloque 6. Artículo 3.3.b: la clausura del tabaco y la suspensión del apartado 2 -/

/-- [LOC 3.3.b] La clausura del apartado 3 no tiene duración en el texto —el precepto solo fija «un
plazo de entre seis meses y dos años» para la suspensión del apartado 2—, y el modelo no la
inventa: la deja como `none` para las labores de tabaco. -/
theorem la_clausura_del_tabaco_no_tiene_duracion_fijada (valor : Centimos) (c : Criterios) :
    (penaPersonaJuridica (mercancia .laboresTabaco valor) c).medidaAccesoria
        = some .clausuraDeLosLocales ∧
      (penaPersonaJuridica (mercancia .laboresTabaco valor) c).duracionAccesoria = none := by
  have h : EnSupuesto23 (mercancia .laboresTabaco valor) c = true := by
    unfold EnSupuesto23 SinUmbralPorOrganizacion mercancia Clase.SinUmbral
    rfl
  unfold penaPersonaJuridica
  simp [h]

/-- [LOC 3.3.b] Las labores de tabaco llevan clausura y el resto del apartado 2 suspensión de
actividades, con la duración que el texto fija solo para la segunda. -/
theorem el_tabaco_cierra_y_el_apartado_dos_suspende :
    (penaPersonaJuridica (mercancia .laboresTabaco (euros 16000))).medidaAccesoria
        = some .clausuraDeLosLocales ∧
      (penaPersonaJuridica (mercancia .laboresTabaco (euros 16000))).duracionAccesoria = none ∧
        (penaPersonaJuridica (mercancia .dobleUso (euros 60000))).medidaAccesoria
          = some .suspensionDeLaActividad ∧
          (penaPersonaJuridica (mercancia .dobleUso (euros 60000))).duracionAccesoria
            = some duracionSuspensionDeLaPersonaJuridica := by decide

/-- [LOC 3.3.b] Una persona jurídica que importa 200.000 € de bienes de lícito comercio no sufre
clausura ni suspensión: el precepto solo las añade en los supuestos de los apartados 2 y 3 del
artículo 2. -/
theorem el_licito_comercio_no_lleva_medida_accesoria (valor : Centimos) (c : Criterios) :
    (penaPersonaJuridica (mercancia .licitoComercio valor) c).medidaAccesoria = none := by
  have h : EnSupuesto23 (mercancia .licitoComercio valor) c = false := by
    unfold EnSupuesto23 SinUmbralPorOrganizacion mercancia Clase.SinUmbral
    rfl
  unfold penaPersonaJuridica
  rw [h]
  simp [mercancia, Clase.EnSupuesto22]

/-- [LOC 2.3.a] y [LOC 3.3.b] La clausura del apartado 3 desplaza a la suspensión del apartado 2 en
un bien del apartado 2 cuando el contrabando se hace por medio de una organización criminal. -/
theorem la_organizacion_desplaza_la_suspension_por_la_clausura :
    (penaPersonaJuridica (conOrganizacion .generoProhibido 0 true)).medidaAccesoria
        = some .clausuraDeLosLocales ∧
      (penaPersonaJuridica (conOrganizacion .generoProhibido 0 false)).medidaAccesoria
        = some .suspensionDeLaActividad := by decide

/-- [LOC 3.3] `penaPersonaJuridica` supone que concurre el delito, como dice su docstring: devuelve
clausura para las labores de tabaco aunque el valor sea cero, que no es delito. El llamante ha de
comprobar antes `EsDelito`. -/
theorem la_pena_de_la_persona_juridica_no_comprueba_el_delito :
    ¬ EsDelito (mercancia .laboresTabaco 0) ∧
      (penaPersonaJuridica (mercancia .laboresTabaco 0)).medidaAccesoria
        = some .clausuraDeLosLocales := by decide

example : (penaPersonaJuridica (mercancia .laboresTabaco (euros 15000))).medidaAccesoria
    = some .clausuraDeLosLocales := by decide
example : (penaPersonaJuridica (mercancia .laboresTabaco 0)).medidaAccesoria
    = some .clausuraDeLosLocales := by decide
example : (penaPersonaJuridica (mercancia .laboresTabaco 0)).duracionAccesoria = none := by decide
example : (penaPersonaJuridica (mercancia .laboresTabaco 0) umbralGeneralParaTodos).medidaAccesoria
    = some .clausuraDeLosLocales := by decide
example : (penaPersonaJuridica (mercancia .laboresTabaco 0) organizacionAmplia).medidaAccesoria
    = some .clausuraDeLosLocales := by decide
example : (penaPersonaJuridica (mercancia .dobleUso (euros 60000))).medidaAccesoria
    = some .suspensionDeLaActividad := by decide
example : (penaPersonaJuridica (mercancia .dobleUso (euros 60000))).duracionAccesoria
    = some duracionSuspensionDeLaPersonaJuridica := by decide
example : (penaPersonaJuridica (mercancia .licitoComercio (euros 200000))).medidaAccesoria
    = none := by decide
example : (penaPersonaJuridica (mercancia .politicaComercial (euros 200000))).medidaAccesoria
    = none := by decide
example : (penaPersonaJuridica (conOrganizacion .generoProhibido 0 true)).medidaAccesoria
    = some .clausuraDeLosLocales := by decide
example : (penaPersonaJuridica (conOrganizacion .generoProhibido 0 false)).medidaAccesoria
    = some .suspensionDeLaActividad := by decide
example : (penaPersonaJuridica (mercancia .drogas 0)).medidaAccesoria
    = some .clausuraDeLosLocales := by decide
example : (penaPersonaJuridica (mercancia .laboresTabaco 0)).multa
    = { minimo := pb 200, maximo := pb 400 } := by decide
example : (penaPersonaJuridica (mercancia .laboresTabaco 0)).prohibicionMinimaAnios = 1 := by decide
example : (penaPersonaJuridica (mercancia .laboresTabaco 0)).prohibicionMaximaAnios = 3 := by decide
example : duracionSuspensionDeLaPersonaJuridica.Contiene Calendario.naturales { meses := 6 } := by
  decide
example : duracionSuspensionDeLaPersonaJuridica.Contiene Calendario.naturales { meses := 24 } := by
  decide
example : ¬ duracionSuspensionDeLaPersonaJuridica.Contiene Calendario.naturales
    { meses := 24, dias := 1 } := by decide
example : ¬ duracionSuspensionDeLaPersonaJuridica.Contiene Calendario.naturales { dias := 179 } := by
  decide

/-! ## Bloque 7. Artículo 15: la prescripción -/

/-- [LOC 15] Los dos plazos son de cuatro años, es decir, de cuarenta y ocho meses. -/
theorem los_dos_plazos_son_de_cuarenta_y_ocho_meses :
    mesesPrescripcionDeLaInfraccion = 48 ∧ mesesPrescripcionDeLaSancion = 48 := by decide

/-- [LOC 15.1] frente a [LOC 15.2] La infracción prescribe un día antes que la sanción cuando las dos
fechas de partida coinciden, porque la sanción se cuenta desde el día siguiente a la firmeza: en el
día 1.441 la infracción ya ha prescrito y la sanción no. -/
theorem la_infraccion_prescribe_un_dia_antes_que_la_sancion (d : Nat) :
    PrescritaLaInfraccion Calendario.naturales d (d + 1441) ∧
      ¬ PrescritaLaSancion Calendario.naturales d (d + 1441) := by
  unfold PrescritaLaInfraccion PrescritaLaSancion inicioDelComputo
    mesesPrescripcionDeLaInfraccion mesesPrescripcionDeLaSancion mesesDelPlazo
    plazoPrescripcionDeLaInfraccion plazoPrescripcionDeLaSancion Plazo.anios
  simp only [Calendario.naturales]
  simp

/-- [LOC 15.2] La sanción prescribe a los cuatro años de la firmeza: el día 1.441 después de ella
todavía no, y el 1.442 sí. -/
theorem la_sancion_prescribe_a_los_cuatro_anios_de_la_firmeza (f : Nat) :
    ¬ PrescritaLaSancion Calendario.naturales f (f + 1441) ∧
      PrescritaLaSancion Calendario.naturales f (f + 1442) := by
  unfold PrescritaLaSancion mesesPrescripcionDeLaSancion mesesDelPlazo
    plazoPrescripcionDeLaSancion Plazo.anios
  simp only [Calendario.naturales]
  simp

/-- [LOC 15.1] La lectura del cómputo desplaza el vencimiento exactamente un día: si el día de la
comisión no abre el cómputo, la infracción sigue viva el 1.441 y prescribe el 1.442. -/
theorem el_criterio_del_computo_desplaza_el_vencimiento_un_dia (d : Nat) :
    ¬ PrescritaLaInfraccion Calendario.naturales d (d + 1441) computoDesdeElDiaSiguiente ∧
      PrescritaLaInfraccion Calendario.naturales d (d + 1442) computoDesdeElDiaSiguiente := by
  unfold PrescritaLaInfraccion inicioDelComputo mesesPrescripcionDeLaInfraccion mesesDelPlazo
    plazoPrescripcionDeLaInfraccion Plazo.anios
  simp only [computoDesdeElDiaSiguiente, Calendario.naturales]
  simp

example : mesesPrescripcionDeLaInfraccion = 48 := by decide
example : mesesPrescripcionDeLaSancion = 48 := by decide
example : ¬ PrescritaLaInfraccion Calendario.naturales 0 1440 := by decide
example : PrescritaLaInfraccion Calendario.naturales 0 1441 := by decide
example : ¬ PrescritaLaInfraccion Calendario.naturales 0 1441 computoDesdeElDiaSiguiente := by
  decide
example : PrescritaLaInfraccion Calendario.naturales 0 1442 computoDesdeElDiaSiguiente := by decide
example : ¬ PrescritaLaSancion Calendario.naturales 0 1441 := by decide
example : PrescritaLaSancion Calendario.naturales 0 1442 := by decide
example : ¬ PrescritaLaSancion Calendario.naturales 365 1806 := by decide
example : PrescritaLaSancion Calendario.naturales 365 1807 := by decide
example : inicioDelComputo 0 = 0 := by decide
example : inicioDelComputo 0 computoDesdeElDiaSiguiente = 1 := by decide
example : ¬ PrescritaLaInfraccion Calendario.naturales 1441 1441 := by decide
example : ¬ PrescritaLaInfraccion Calendario.naturales 100 1540 := by decide
example : PrescritaLaInfraccion Calendario.naturales 100 1541 := by decide
example : vencimientoTrasSuspension Calendario.naturales 0 100 300 = 1640 := by decide

/-! ## Bloque 8. Sanciones, comiso, prohibición de género y disposiciones -/

/-- [LOC 12.1] y [LOC 12.2.a] La multa proporcional crece con el valor del bien y nunca salta: el
importe mínimo de su escala no se pierde al subir el valor (no hay efecto de escalón). -/
theorem la_multa_crece_con_el_valor (clase : Clase) (porcentaje : PuntosBasicos)
    {v w : Centimos} (h : v ≤ w) :
    multa (mercancia clase v) porcentaje ≤ multa (mercancia clase w) porcentaje := by
  unfold multa
  exact maxImporte_monotona
    (by
      unfold aplicarPuntosBasicos
      exact Nat.div_le_div_right (Nat.mul_le_mul_right porcentaje h))
    (Nat.le_refl _)

/-- [LOC 12.1] y [LOC 12.2.a] La multa tiene tres importes mínimos y no más: 500 euros en la escala
general, 1.000 en la de los bienes del artículo 2.2 y 2.000 para las labores de tabaco. -/
theorem el_minimo_de_la_multa_solo_toma_tres_valores (clase : Clase) :
    importeMinimoDeLaMulta clase = euros 500 ∨ importeMinimoDeLaMulta clase = euros 1000 ∨
      importeMinimoDeLaMulta clase = euros 2000 := by
  cases clase <;> decide

/-- [LOC 5.1.c] El medio de transporte de un tercero sin participación se decomisa y solo se salva si
el juez estima desproporcionada la pena accesoria: hacen falta las dos cosas, porque el medio del
propio responsable se decomisa aunque la accesoria sea desproporcionada. -/
theorem el_medio_de_transporte_solo_se_salva_si_es_de_un_tercero_y_desproporcionado :
    ProcedeElComiso { bien := .mediosDeTransporte, terceroSinParticipacion := true } ∧
      ¬ ProcedeElComiso
        { bien := .mediosDeTransporte, terceroSinParticipacion := true,
          desproporcionado := true } ∧
        ProcedeElComiso { bien := .mediosDeTransporte, desproporcionado := true } := by decide

example : multa (mercancia .licitoComercio (euros 1000)) (pb 100) = euros 1000 := by decide
example : multa (mercancia .licitoComercio 1) (pb 100) = euros 500 := by decide
example : multa (mercancia .dobleUso 1) (pb 200) = euros 1000 := by decide
example : multa (mercancia .laboresTabaco 1) (pb 200) = euros 2000 := by decide
example : importeMinimoDeLaMulta .politicaComercial = euros 500 := by decide
example : importeMinimoDeLaMulta .dobleUso = euros 1000 := by decide
example : importeMinimoDeLaMulta .laboresTabaco = euros 2000 := by decide
example : porcentajes .laboresTabaco .muyGrave = { minimo := pb 450, maximo := pb 600 } := by decide
example : porcentajes .politicaComercial .muyGrave = { minimo := pb 250, maximo := pb 350 } := by
  decide
example : porcentajes .dobleUso .leve = { minimo := pb 200, maximo := pb 225 } := by decide
example : multaPorResistencia .coacciones true = none := by decide
example : multaPorResistencia .coacciones false = some (euros 5000) := by decide
example : multaPorResistencia .noFacilitarDocumentacion true = some (euros 1000) := by decide
example : multaPorResistencia .roturaDePrecintoDeCierre false = none := by decide
example : multaPorQuebrantamiento (euros 2500) = euros 5000 := by decide
example : periodoAdicionalDeCierre { meses := 12 } true = { meses := 24 } := by decide
example : periodoAdicionalDeCierre { meses := 12 } false = { meses := 12 } := by decide
example : ProcedeElComiso { bien := .mediosDeTransporte, terceroSinParticipacion := true } := by
  decide
example : ¬ ProcedeElComiso
    { bien := .mediosDeTransporte, terceroSinParticipacion := true, desproporcionado := true } := by
  decide
example : ProcedeElComiso { bien := .mediosDeTransporte, desproporcionado := true } := by decide
example : ProcedeElComiso { bien := .mercancia, terceroSinParticipacion := true, desproporcionado := true } := by
  decide
example : ¬ ProcedeElComiso { licitoComercio := true, terceroDeBuenaFe := true } := by decide
example : ProcedeElComiso { licitoComercio := false, terceroDeBuenaFe := true } := by decide
example : ¬ ExcluidoPorTerceroDeBuenaFe { licitoComercio := false, terceroDeBuenaFe := true } := by
  decide
example : adjudicatario .precursoresDrogas = .mesaDeCoordinacionDeAdjudicaciones := by decide
example : adjudicatario .tenenciaDelictiva = .agenciaTributaria := by decide
example : Genero.prohibidoPara { actividadesProhibidas := [.importar], prohibicionVigente := true }
    .importar = true := by decide
example : Genero.prohibidoPara { actividadesProhibidas := [.importar], prohibicionVigente := true }
    .exportar = false := by decide
example : Genero.prohibidoPara { actividadesProhibidas := [.importar], prohibicionVigente := false }
    .importar = false := by decide
example : reglaDeValoracion (mercancia .laboresTabaco 0) true = .precioMaximoDeVentaAlPublico := by
  decide
example : reglaDeValoracion (mercancia .faunaFlora 0) false = .precioOficialOMedioDeMercado := by
  decide
example : reglaDeValoracion (mercancia .politicaComercial 0) true = .precioMedioDeclaradoEnAduanas :=
  by decide
example : RecabaInformes (mercancia .laboresTabaco 0) := by decide
example : ¬ RecabaInformes (mercancia .drogas 0) := by decide
example : SeEliminanLosDatos 90 false := by decide
example : ¬ SeEliminanLosDatos 91 false := by decide
example : SeEliminanLosDatos 400 true := by decide
example : LiquidacionEnPlazo Calendario.naturales 100 1180 := by decide
example : ¬ LiquidacionEnPlazo Calendario.naturales 100 1181 := by decide
example : EsLeyOrdinaria .tituloII := by decide
example : ¬ EsLeyOrdinaria .articulo3 := by decide
example : entradaEnVigor 0 = 1 := by decide
example : mitadDeLaPena .importarSinPresentar (mercancia .politicaComercial 0) = penaBase.mitadInferior
  := by decide
example : mitadDeLaPena .levanteIlicito (mercancia .politicaComercial 0) = penaBase.mitadSuperior := by
  decide
example : nivelPena true true = .indeterminado := by decide
example : gradosDeLaConspiracion true = 2 := by decide
example : ¬ EsConspiracionPunible .drogas := by decide
example : EsConspiracionPunible .dobleUso := by decide
example : ¬ ImpideLaSancionAdministrativa (estadoDelProcedimiento true false true) := by decide
example : ImpideLaSancionAdministrativa (estadoDelProcedimiento true true true) := by decide
example : fechaDeLaValoracion none 90 = 90 := by decide
example : ¬ DestinoAlConsumoPresunto true true true := by decide
example : criteriosDeGraduacion.length = 6 := by decide
example : ¬ ComisoPorValorEquivalente (euros 1000) (euros 999) := by decide

/-- [LOC 3.1] La letra a) del artículo 2.1 no mira la clase del bien: importar sin presentar en
aduana mercancías sujetas a medidas de política comercial va a la mitad inferior, y solo la letra e)
tiene la excepción de los productos de la letra d). -/
theorem la_letra_a_no_mira_la_clase_del_bien (valor : Centimos) :
    mitadDeLaPena .importarSinPresentar (mercancia .politicaComercial valor)
        = penaBase.mitadInferior ∧
      mitadDeLaPena .levanteIlicito (mercancia .politicaComercial valor)
        = penaBase.mitadSuperior := by
  constructor <;> simp [mitadDeLaPena, MitadInferior, mercancia]

end LeyEspanola.Pruebas.AdversarialesContrabando
