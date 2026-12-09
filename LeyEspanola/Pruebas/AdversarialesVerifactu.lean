import LeyEspanola.OtrosTributos.ReglamentoVerifactu

/-!
# Pruebas adversariales del Reglamento de los sistemas informáticos de facturación (Veri*factu)

Casos límite, trampas jurídicas y propiedades de seguridad sobre
`LeyEspanola/OtrosTributos/ReglamentoVerifactu.lean` (Real Decreto 1007/2023, de 5 de diciembre,
`BOE-A-2023-24840`, texto consolidado a 25/11/2026). Cada comprobación se escribe contra el texto
oficial y no contra los `example` del módulo probado: se busca la frontera exacta —el obligado al
que solo el Suministro Inmediato deja fuera, el territorio foral que no es Canarias ni Ceuta, la
configuración de la aplicación de la Agencia que no la hace perder la condición de sistema
verificable— y la propiedad que debe valer para todo dato (toda cadena válida arranca sin huella
anterior, el enlace no se hereda, cualquier aumento del importe rompe la huella, la modalidad decide
a la vez la firma, la copia y la presunción).

Los bloques siguen el encargo:

1. Instrumentos de prueba: remisiones a las que se quita un solo adverbio y registros de la serie.
2. Art. 3.3: la exclusión por llevar los libros registro del art. 62.6 del Reglamento del IVA, es
   decir, por el Suministro Inmediato de Información.
3. Art. 1.3: la exclusión de los territorios forales del concierto y el convenio, y la frontera con
   Canarias, Ceuta y Melilla, que sí están dentro.
4. Arts. 8.2.b, 10.1.ñ, 11.2.e y 12: el encadenamiento por la huella del registro anterior, con lo
   que la cadena detecta y con lo que no.
5. Arts. 12 y 16.3: la firma electrónica, que no sustituye a la huella y solo se exige al sistema no
   verificable.
6. Arts. 15 y 16.1: la remisión voluntaria de dos adverbios frente al estándar de ocho del sistema
   verificable.
7. Art. 16.4: la aplicación informática de la Agencia Estatal de Administración Tributaria como
   sistema verificable «a todos sus efectos», remita o no y acredite o no el cumplimiento.
8. Arts. 14.2 y 16.2: la copia de los registros conservados, que solo se pide al sistema no
   verificable, y la presunción de cumplimiento por diseño, que solo alcanza al verificable.
9. Cierre: la modalidad, y solo ella, decide las tres consecuencias a la vez.

Criterio de las fronteras: el reglamento separa dos cosas que se confunden con facilidad, la
**sujeción** y la **aplicación**. El art. 3.1 somete por clases y el 3.2 por ser productor o
comercializador; el art. 3.3 y el art. 4 excluyen operaciones y sujetos; el art. 1.3, párrafo
segundo, limita la aplicación a quien tiene el domicilio fiscal en territorio común. El modelo suma
todas esas condiciones en `Aplicable`, de modo que basta una para dejar la operación fuera, y las
pruebas se escriben para que cada una de ellas, por separado y sin las demás, sea la que decide. Lo
mismo con la modalidad: el art. 16.4 no pide condición alguna, así que se comprueba que ninguna
configuración de la aplicación de la Agencia la saca de la modalidad verificable, y que el sistema
propio, en cambio, cae en el no verificable en cuanto le falta uno de los ocho adverbios del
art. 16.1 o deja de remitir todos los registros.

Composición del encadenamiento: el módulo probado separa tres comprobaciones —que cada registro
lleve la huella de sus datos (`huellasCoherentes`), que cada uno guarde la del anterior
(`enlacesValidos`) y que el primero no tenga anterior (`arrancaSinAnterior`)— y las junta en
`cadenaValida`. Las pruebas de esta parte atacan cada pieza por separado, porque el interés está en
lo que cada una detecta y en lo que ninguna detecta: se comprueba, por ejemplo, que
`Enlazado registro1 registro2SinRecalcular` se cumple aunque el segundo registro tenga el importe
cambiado, porque el enlace solo mira la huella guardada y no los datos.

Lo que el módulo probado no declara y estas pruebas no pueden comprobar:

* [RVF 8.2.b] La cadena vacía es válida en el modelo (`CadenaValida []`), porque las tres
  comprobaciones son vacuamente ciertas sobre la lista vacía. El texto no habla de un sistema sin
  registros: no hay nada que incumplir, pero tampoco nada que cumpla, y el módulo no lo distingue.
* [RVF 12] `CumpleArt12` mira que el registro lleve huella y firma, no que la huella corresponda a
  sus datos: esa segunda comprobación es `HuellaCoherente`, que vive aparte. Un registro con la
  huella de otro satisface el art. 12 en el modelo y solo lo detecta la cadena.
* [RVF 11.2] La huella no incorpora la marca de anulación ni los demás campos del registro de
  anulación, de modo que un alta y su anulación con los mismos cuatro datos tendrían la misma huella.
  En el sistema real los distingue el tipo de registro, que la [RD DF3.d] lleva al formato.
* [RVF 1.3] [RVF 3.2] El modelo no resuelve si el párrafo segundo del art. 1.3 excluye también a
  los productores y comercializadores del art. 3.2 con domicilio foral: `SujetoAlReglamento` no mira
  el domicilio y `Aplicable` sí, y de ahí que un productor foral esté sujeto y a la vez no se le
  aplique el reglamento en el modelo.
* [RVF 16.4] [RVF 16.5] La aplicación de la Agencia es verificable por definición y, sin embargo, no
  puede optar por VERI*FACTU en el modelo, porque `OptaPorVerifactu` exige la remisión del art. 16.1
  y `EsVerificable` exige que el sistema sea el del art. 7.a). El texto no dice que la aplicación
  opte: la opción la ejerce el obligado, y el modelo lo refleja sin declararlo.
* [RVF 16.5] La garantía de duración mínima se modela como el año natural del primer envío y nada
  más (`AnioGarantizadoPorLaOpcion`), porque los «plazos y forma de renunciar» se remiten a la
  [RD DF3.j], que el real decreto no dicta.

Cobertura: 146 comprobaciones `example ... := by decide` y 28 teoremas en nueve bloques, más diez
definiciones de apoyo —las ocho remisiones a las que se quita un solo adverbio, el registro huérfano
y el quinto registro de la serie—.
-/

namespace LeyEspanola.Pruebas.AdversarialesVerifactu

open LeyEspanola
open LeyEspanola.OtrosTributos
open LeyEspanola.OtrosTributos.ReglamentoVerifactu

/-! ## Instrumentos de prueba -/

/-- Remisión que cumple los ocho adverbios del art. 8.1 y del art. 16.1 menos «continuada»: sirve
para medir qué aporta cada adverbio al estándar del sistema verificable frente al del art. 15. -/
def remisionSinContinuada : Remision := { remisionPlena with continuada := false }

/-- Remisión a la que le falta el adverbio «segura», que sí exige también el art. 15. -/
def remisionSinSegura : Remision := { remisionPlena with segura := false }

/-- Remisión a la que le falta el adverbio «correcta». -/
def remisionSinCorrecta : Remision := { remisionPlena with correcta := false }

/-- Remisión a la que le falta el adverbio «integra». -/
def remisionSinIntegra : Remision := { remisionPlena with integra := false }

/-- Remisión a la que le falta el adverbio «automática», que sí exige también el art. 15. -/
def remisionSinAutomatica : Remision := { remisionPlena with automatica := false }

/-- Remisión a la que le falta el adverbio «consecutiva». -/
def remisionSinConsecutiva : Remision := { remisionPlena with consecutiva := false }

/-- Remisión a la que le falta el adverbio «instantánea». -/
def remisionSinInstantanea : Remision := { remisionPlena with instantanea := false }

/-- Remisión a la que le falta el adverbio «fehaciente». -/
def remisionSinFehaciente : Remision := { remisionPlena with fehaciente := false }

/-- Registro que arranca con un enlace inventado: lleva por anterior una huella que no es la de
ningún registro de la serie de prueba, de modo que no puede ser el primero de una cadena. -/
def registroHuerfano : Registro := alta 7 200 (euros 700) (some 1)

/-- Quinto registro de la serie, encadenado con el de anulación de la segunda factura: la cadena
sigue después de anular. -/
def registro4 : Registro := alta 5 104 (euros 500) (some registroAnulacion.huella)

-- Los ocho instrumentos quitan un solo adverbio cada uno: si quitaran más, las comparaciones del
-- bloque 6 no medirían lo que dicen medir.
example : remisionSinContinuada.continuada = false := by decide
example : remisionSinContinuada.segura = true := by decide
example : remisionSinFehaciente.fehaciente = false := by decide
example : remisionSinFehaciente.automatica = true := by decide

/-! ## La exclusión del Suministro Inmediato de Información (art. 3.3) -/

/-- [RVF 3.3] El reglamento no se aplica a los contribuyentes que lleven los libros registro «en los
términos establecidos en el apartado 6 del artículo 62 del Reglamento del Impuesto sobre el Valor
Añadido»: quien está en el Suministro Inmediato de Información queda fuera de VERI*FACTU. -/
example : ExcluidoPorSuministroInmediato { suministroInmediato := true } := by decide

/-- [RVF 3.3] El obligado que no lleva esos libros registro no está excluido por este título. -/
example : ¬ ExcluidoPorSuministroInmediato ({ suministroInmediato := false } : Obligado) := by decide

/-- [RVF 3.3] Con el Suministro Inmediato activado el reglamento no es aplicable, aunque todo lo
demás del ámbito subjetivo y del objetivo concurra. -/
example : ¬ Aplicable { suministroInmediato := true } {} := by decide

/-- [RVF 3.3] El caso de control: el mismo obligado, sin el Suministro Inmediato, está dentro. -/
example : Aplicable { suministroInmediato := false } {} := by decide

/-- [RVF 3.3] [RVF 4.1] Las dos exclusiones se acumulan: la operación de la disposición adicional
tercera del Reglamento de facturación está fuera también por el art. 4.1, y el resultado no cambia. -/
example : ¬ Aplicable { suministroInmediato := true } { deAdicionalTerceraOSextaROF := true } := by
  decide

/-- [RVF 3.3] [RVF 3.1.a] La entidad parcialmente exenta que lleva el Suministro Inmediato queda
fuera por el art. 3.3, no por el 3.1: la operación sí genera renta sujeta y no exenta. -/
example : ¬ Aplicable { suministroInmediato := true, clase31 := .sociedadISParcial } {} := by decide

/-- [RVF 3.3] [RVF 1.3] El Suministro Inmediato y el domicilio foral son exclusiones distintas y
ninguna absorbe a la otra: con las dos, el reglamento tampoco se aplica. -/
example : ¬ Aplicable { suministroInmediato := true, domicilio := .navarra } {} := by decide

/-- [RVF 3.3] [RVF 3.1.b] El profesional del IRPF con el Suministro Inmediato queda fuera por el
art. 3.3, aunque desarrolle actividades económicas y esté en el ámbito del art. 3.1.b. -/
example : ¬ Aplicable { suministroInmediato := true, clase31 := .personaFisica } {} := by decide

/-- [RVF 3.3] [RVF 3.1.d] La entidad en atribución de rentas que no lleva el Suministro Inmediato
está dentro: la exclusión del art. 3.3 no alcanza a quien no lleva esos libros registro. -/
example : Aplicable { suministroInmediato := false, clase31 := .atribucionDeRentas } {} := by decide

/-- [RVF 3.3] [RVF 3.2] El productor que además lleva el Suministro Inmediato no queda alcanzado por
`Aplicable`: la sujeción del art. 3.2 se comprueba aparte, en `SujetoComoProductor`. -/
example : ¬ Aplicable { suministroInmediato := true, esProductor := true } {} := by decide

/-- [RVF 3.3] La exclusión del art. 3.3 no mira ni la clase del obligado del art. 3.1 ni el
territorio del art. 1.3: alcanza a cualquiera que lleve los libros registro del art. 62.6 del
Reglamento del IVA. -/
theorem el_suministro_inmediato_excluye_en_toda_clase_y_territorio (c : ClaseObligado)
    (t : Territorio) (op : Operacion) :
    ¬ Aplicable { clase31 := c, suministroInmediato := true, domicilio := t } op := by
  simp [Aplicable, ExcluidoPorSuministroInmediato]

/-- [RVF 3.3] Dos obligados que solo difieren en el Suministro Inmediato: el que no lo lleva está
dentro del reglamento y el que lo lleva, fuera, sin que cambie nada más. Es la frontera del art. 3.3
en una sola frase, y por eso el precepto es el que decide y no otro. -/
theorem el_suministro_inmediato_es_la_unica_diferencia :
    Aplicable { suministroInmediato := false } {} ∧
      ¬ Aplicable { suministroInmediato := true } {} := by
  decide

/-! ## La exclusión de los territorios forales (art. 1.3) -/

-- [RVF 1.3] El reglamento se aplica a quien tiene el domicilio fiscal en territorio común.
example : AplicableEn .comun := by decide
example : AplicableEn .canarias := by decide
example : AplicableEn .ceutaMelilla := by decide

-- [RVF 1.3] Y no a quien lo tiene en los territorios históricos del concierto y el convenio.
example : ¬ AplicableEn .paisVasco := by decide
example : ¬ AplicableEn .navarra := by decide

-- [RVF 1.3] Solo el País Vasco y Navarra son forales a estos efectos.
example : Territorio.Foral .paisVasco = true := by decide
example : Territorio.Foral .navarra = true := by decide
example : Territorio.Foral .comun = false := by decide
example : Territorio.Foral .canarias = false := by decide
example : Territorio.Foral .ceutaMelilla = false := by decide

-- [RVF 1.3], párrafo tercero: las referencias al IVA se leen como IGIC en Canarias y como IPSI en
-- Ceuta y Melilla, que no son territorios forales.
example : impuestoIndirectoDe .canarias = .igic := by decide
example : impuestoIndirectoDe .ceutaMelilla = .ipsi := by decide
example : impuestoIndirectoDe .comun = .iva := by decide

-- El domicilio foral deja la operación fuera del reglamento.
example : ¬ Aplicable { domicilio := .paisVasco } {} := by decide
example : ¬ Aplicable { domicilio := .navarra } {} := by decide

-- Canarias, Ceuta y Melilla están dentro: sus especialidades no son concierto ni convenio.
example : Aplicable { domicilio := .canarias } {} := by decide
example : Aplicable { domicilio := .ceutaMelilla } {} := by decide

/-- [RVF 1.3] [RVF 3.3] Las dos exclusiones territoriales y la del Suministro Inmediato conviven sin
absorberse: con el domicilio foral y el Suministro Inmediato la operación también queda fuera. -/
example : ¬ Aplicable { domicilio := .navarra, suministroInmediato := true } {} := by decide

/-- [RVF 1.3] El reglamento solo cede ante el concierto y el convenio: si un territorio no es
territorio común es el País Vasco o Navarra, y no Canarias, Ceuta o Melilla, que tienen
especialidades pero no régimen foral. -/
theorem solo_cede_ante_el_concierto_y_el_convenio (t : Territorio) (h : ¬ AplicableEn t) :
    t = .paisVasco ∨ t = .navarra := by
  cases t <;> simp_all [AplicableEn, Territorio.EsTerritorioComun]

/-- [RVF 1.3] La exclusión territorial no depende del impuesto indirecto que se aplique: todo
territorio que lea el IVA como otro impuesto —IGIC o IPSI— está dentro del reglamento, porque las
especialidades de Canarias, Ceuta y Melilla no son un régimen foral. -/
theorem las_especialidades_del_igic_y_el_ipsi_no_excluyen (t : Territorio)
    (h : impuestoIndirectoDe t ≠ .iva) : AplicableEn t := by
  cases t <;> simp_all [impuestoIndirectoDe, AplicableEn, Territorio.EsTerritorioComun]

/-- [RVF 1.3] [RVF 3.2] El productor con domicilio foral sigue sujeto por el art. 3.2 y, a la vez,
el reglamento no le es de aplicación por el párrafo segundo del art. 1.3: una cosa es la sujeción y
otra el ámbito de aplicación, y el modelo las separa en `SujetoAlReglamento` y `Aplicable`. -/
theorem el_productor_foral_esta_sujeto_pero_no_se_le_aplica (op : Operacion) :
    SujetoAlReglamento { domicilio := .navarra, esProductor := true } ∧
      ¬ Aplicable { domicilio := .navarra, esProductor := true } op := by
  refine ⟨by decide, ?_⟩
  simp [Aplicable, AplicableEn, Territorio.EsTerritorioComun]

/-! ## El encadenamiento por la huella del registro anterior (arts. 8.2.b, 10.1.ñ, 11.2.e y 12) -/

-- [RVF 12] La huella de la primera factura de la serie, para fijar que la mezcla no es la trivial.
example : registro1.huella = 154988608819 := by decide
example : registro2.huella = 5029821298639968864 := by decide
example : registro3.huella = 163232000922819487776764427 := by decide
example : registroAnulacion.huella = 163232000922819023202182055 := by decide

-- [RVF 10.1.ñ] Cada registro guarda la huella del inmediatamente anterior.
example : registro2.anterior = some registro1.huella := by decide
example : registro3.anterior = some registro2.huella := by decide
example : ¬ Enlazado registro1 registro3 := by decide
example : ¬ Enlazado registro2 registro1 := by decide
example : ¬ Enlazado registro1 registro1 := by decide
example : Enlazado registro1 registro2 := by decide
example : Enlazado registro2 registro3 := by decide

-- [RVF 11.2.e] El registro de anulación también se encadena con el inmediatamente anterior.
example : Enlazado registro2 registroAnulacion := by decide
example : ¬ ProcedeAnulacion registro1 := by decide
example : ProcedeAnulacion registroAnulacion := by decide

-- [RVF 8.2.b] La cadena válida de la serie, con el alta de cada factura y con su anulación.
example : CadenaValida [] := by decide
example : CadenaValida [registro1] := by decide
example : CadenaValida [registro1, registro2] := by decide
example : CadenaValida [registro1, registro2, registro3] := by decide
example : CadenaValida [registro1, registro2, registroAnulacion] := by decide
example : CadenaValida [registro1, registro2, registroAnulacion, registro4] := by decide

-- [RVF 8.2.b] Ningún registro que no sea el primero puede arrancar la cadena.
example : ¬ CadenaValida [registro2] := by decide
example : ¬ CadenaValida [registro2, registro3] := by decide
example : ¬ CadenaValida [registro4] := by decide
example : ¬ CadenaValida [registroHuerfano] := by decide
example : ¬ Enlazado registro1 registroHuerfano := by decide
example : ¬ CadenaValida [registro1, registroHuerfano] := by decide

-- [RVF 8.2.b] Reordenar o duplicar registros rompe el encadenamiento.
example : ¬ CadenaValida [registro3, registro2, registro1] := by decide
example : ¬ CadenaValida [registro1, registro1] := by decide
example : ¬ CadenaValida [registro1, registro2, registro2] := by decide

-- [RVF 8.2.b] Suprimir el alta de una factura y dejar su anulación rompe la cadena: la anulación
-- enlaza con el alta suprimida, no con el registro anterior conservado.
example : ¬ CadenaValida [registro1, registro3] := by decide
example : ¬ CadenaValida [registro1, registro2, registro3, registroAnulacion] := by decide
example : ¬ CadenaValida [registro1, registro2, registroAnulacion, registro3] := by decide

-- [RVF 8.2.a] Cambiar un importe sin recalcular la huella del propio registro rompe su coherencia.
example : ¬ HuellaCoherente registro2SinRecalcular := by decide
example : ¬ CadenaValida [registro1, registro2SinRecalcular, registro3] := by decide

-- [RVF 8.2.a] Y cambiarlo recalculando la huella rompe el enlace del registro siguiente.
example : ¬ CadenaValida [registro1Alterado, registro2] := by decide

/-- [RVF 10.1.ñ] El enlace mira solo la huella guardada del anterior, no sus datos: un registro
cuyo importe se ha cambiado sigue enlazando con el siguiente mientras no se le toque la huella. Por
eso la cadena necesita además la coherencia de la huella, y por eso `Enlazado` es una comprobación
local que por sí sola no detecta la alteración del contenido. -/
example : Enlazado registro1 registro2SinRecalcular := by decide

/-- [RVF 8.2.a] [RVF 8.3] Límite del modelo, ya anotado en el módulo probado: rehacer el último
registro con su huella nueva no rompe la cadena, porque no hay ningún registro posterior cuyo enlace
se rompa. Lo que lo detecta es el registro de eventos y la remisión ya efectuada, que el modelo no
encadena. -/
example : CadenaValida [registro1, registro2, registro3Alterado] := by decide

/-- [RVF 8.2.a] [RVF 8.3] El otro límite: suprimir un registro interior y re-encadenar el siguiente
con la huella del anterior conservado valida la cadena, porque el enlace es local y la secuencia
resultante es coherente consigo misma. -/
example : CadenaValida [registro1, registro3Reencadenado] := by decide

/-- [RVF 8.2.b] [RVF 10.1.ñ] Toda cadena válida de al menos un registro empieza en un registro sin
anterior: la propiedad global de la cadena incluye la local del arranque, y por eso la cadena no
puede empezar en mitad de la serie. -/
theorem toda_cadena_valida_empieza_sin_anterior (r : Registro) (t : List Registro)
    (h : CadenaValida (r :: t)) : r.anterior = none := by
  have h' := h
  simp only [CadenaValida, cadenaValida, arrancaSinAnterior] at h'
  rw [Bool.and_eq_true, Bool.and_eq_true] at h'
  simpa using h'.2

/-- [RVF 8.2.b] Un solo registro que ya lleva huella anterior no forma cadena: no arranca, y la
comprobación del arranque es la que lo descarta. -/
theorem un_solo_registro_con_anterior_no_es_cadena (r : Registro) (x : Huella)
    (h : r.anterior = some x) : ¬ CadenaValida [r] := by
  simp [CadenaValida, cadenaValida, arrancaSinAnterior, h]

/-- [RVF 10.1.ñ] El enlace es local y no se hereda: si la huella del primero y la del segundo
difieren, el tercero no puede enlazar con los dos a la vez. -/
theorem el_enlace_no_es_transitivo (a b c : Registro) (h : a.huella ≠ b.huella)
    (hbc : Enlazado b c) : ¬ Enlazado a c := by
  intro hac
  simp only [Enlazado] at hbc hac
  rw [hac] at hbc
  exact h (Option.some.inj hbc)

/-- [RVF 10.1.ñ] El enlace solo depende de la huella del anterior: dos registros con la misma huella
son intercambiables como predecesores, aunque sus datos no se parezcan en nada. -/
theorem el_enlace_solo_mira_la_huella (a b c : Registro) (h : a.huella = b.huella) :
    Enlazado a c ↔ Enlazado b c := by
  simp only [Enlazado, h]

/-- [RVF 12] La huella del registro es la de sus datos más la del anterior, y nada más: cambiar solo
el enlace cambia la huella, que es lo que impide re-encadenar un registro sin recalcularlo. -/
theorem la_huella_lleva_la_del_anterior (r : Registro) (k : Huella) :
    huellaEsperada { r with anterior := some k } =
      huellaEsperada { r with anterior := none } + k * 32452843 := by
  obtain ⟨numero, serie, dia, importe, anterior, huella, anula⟩ := r
  simp only [huellaEsperada]
  rw [Nat.add_zero]

/-- [RVF 12] La huella crece estrictamente con el importe: un registro y el mismo con un céntimo más
no pueden llevar la misma huella, por pequeño que sea el cambio. -/
theorem la_huella_crece_con_el_importe (r : Registro) (d : Centimos) (hd : 0 < d) :
    huellaEsperada r < huellaEsperada { r with importe := r.importe + d } := by
  simp only [huellaEsperada]
  refine Nat.add_lt_add_right (Nat.add_lt_add_left ?_ _) _
  rw [Nat.add_mul]
  exact Nat.lt_add_of_pos_right (Nat.mul_pos hd (by decide))

/-- [RVF 8.2.a] Cualquier aumento del importe de un registro rompe la coherencia de su huella
mientras no se recalcule: el importe pesa en la mezcla y la huella queda por debajo de la que
correspondería a los datos. -/
theorem subir_el_importe_rompe_la_coherencia (r : Registro) (d : Centimos) (hd : 0 < d)
    (h : HuellaCoherente r) : ¬ HuellaCoherente { r with importe := r.importe + d } := by
  intro hc
  simp only [HuellaCoherente] at h hc
  have heq : huellaEsperada r = huellaEsperada { r with importe := r.importe + d } := by
    rw [← h, ← hc]
  exact Nat.ne_of_lt (la_huella_crece_con_el_importe r d hd) heq

/-- [RVF 11.2] Marcar el registro como anulación no altera su huella: la anulación es un registro
propio y la distingue su contenido, no una marca sobre el registro de alta. -/
theorem el_anulado_conserva_la_huella (r : Registro) : (r.anulado).huella = r.huella := by
  simp [Registro.anulado]

-- [RVF 11.2] Consecuencia de lo anterior: marcar el alta como anulación no la saca de la cadena.
example : (registro1.anulado).huella = registro1.huella := by decide
example : (registro1.anulado).anulaAltaErronea = true := by decide

/-! ## La firma electrónica (arts. 12 y 16.3) -/

-- [RVF 16.3] La firma electrónica solo se exige al sistema que no es verificable.
example : ExigeFirmaElectronica .verificable = false := by decide
example : ExigeFirmaElectronica .noVerificable = true := by decide

-- [RVF 12] Al verificable le basta la huella, firme o no.
example : CumpleArt12 ⟨true, false⟩ .verificable := by decide
example : CumpleArt12 ⟨true, true⟩ .verificable := by decide

-- [RVF 12] [RVF 16.3] Al no verificable le hacen falta las dos cosas.
example : CumpleArt12 ⟨true, true⟩ .noVerificable := by decide
example : ¬ CumpleArt12 ⟨true, false⟩ .noVerificable := by decide

-- [RVF 12] La firma no sustituye a la huella, ni en el verificable ni en el no verificable.
example : ¬ CumpleArt12 ⟨false, true⟩ .verificable := by decide
example : ¬ CumpleArt12 ⟨false, true⟩ .noVerificable := by decide
example : ¬ CumpleArt12 ⟨false, false⟩ .verificable := by decide
example : ¬ CumpleArt12 ⟨false, false⟩ .noVerificable := by decide

/-- [RVF 12] Sin huella no hay registro que cumpla el art. 12 en ninguna modalidad: la firma
electrónica no es un sustituto de la huella, es una carga añadida para el sistema no verificable. -/
theorem la_huella_es_indispensable (f : Firma) (m : Modalidad) (h : f.huella = false) :
    ¬ CumpleArt12 f m := by
  simp [CumpleArt12, h]

/-- [RVF 16.3] La dispensa de firmar es exactamente la modalidad verificable: no hay ninguna otra
configuración que libre al registro de la firma electrónica. -/
theorem solo_el_no_verificable_exige_firma (m : Modalidad) :
    ExigeFirmaElectronica m = false ↔ m = .verificable := by
  cases m <;> decide

/-- [RVF 12] [RVF 16.3] Para el sistema no verificable, el art. 12 exige la huella y la firma a la
vez: la equivalencia deja claro que ninguna de las dos sobra. -/
theorem el_no_verificable_exige_las_dos_cosas (f : Firma) :
    CumpleArt12 f .noVerificable ↔ f.huella = true ∧ f.firmaElectronica = true := by
  simp [CumpleArt12, ExigeFirmaElectronica]

/-! ## El estándar del art. 15 frente al del art. 16.1 -/

-- [RVF 15] La remisión voluntaria del art. 15 pide remitir todos los registros, de forma automática
-- y segura, y solo alcanza a los sistemas del art. 7.a).
example : RemisionDelArt15 .propio true remisionPlena := by decide
example : RemisionDelArt15 .propio true remisionAutomaticaYSegura := by decide
example : ¬ RemisionDelArt15 .aplicacionDeLaAdministracion true remisionPlena := by decide

-- [RVF 15] La remisión parcial no es la del art. 15, que es «de todos los registros».
example : ¬ RemisionDelArt15 .propio false remisionPlena := by decide

-- [RVF 15] Ni lo es la que no es automática o no es segura: los dos adverbios son los del precepto.
example : ¬ RemisionDelArt15 .propio true ({} : Remision) := by decide
example : ¬ RemisionDelArt15 .propio true { segura := true } := by decide
example : ¬ RemisionDelArt15 .propio true { automatica := true } := by decide
example : ¬ RemisionDelArt15 .propio true remisionSinAutomatica := by decide
example : ¬ RemisionDelArt15 .propio true remisionSinSegura := by decide

-- [RVF 15] Lo que el art. 15 sí cumple, para medir la frontera con el art. 16.1.
example : remisionAutomaticaYSegura.AutomaticaYSegura := by decide
example : ¬ remisionAutomaticaYSegura.Completa := by decide

-- [RVF 16.1] El sistema verificable exige además cumplir el reglamento y remitir todos los
-- registros, con los ocho adverbios.
example : EsVerificable .propio true true remisionPlena := by decide
example : ¬ EsVerificable .propio true true remisionAutomaticaYSegura := by decide
example : ¬ EsVerificable .propio false true remisionPlena := by decide
example : ¬ EsVerificable .propio true false remisionPlena := by decide

-- [RVF 16.1] El art. 16.1 no alcanza a la aplicación del art. 7.b), que lo es por el art. 16.4.
example : ¬ EsVerificable .aplicacionDeLaAdministracion true true remisionPlena := by decide

-- [RVF 15] [RVF 16.1] Cada uno de los seis adverbios que solo exige el art. 16.1 sostiene por sí
-- solo la diferencia de estándar: quitarlo deja la remisión en el art. 15 y la saca del 16.1.
example : RemisionDelArt15 .propio true remisionSinContinuada := by decide
example : ¬ EsVerificable .propio true true remisionSinContinuada := by decide
example : RemisionDelArt15 .propio true remisionSinCorrecta := by decide
example : ¬ EsVerificable .propio true true remisionSinCorrecta := by decide
example : RemisionDelArt15 .propio true remisionSinIntegra := by decide
example : ¬ EsVerificable .propio true true remisionSinIntegra := by decide
example : RemisionDelArt15 .propio true remisionSinConsecutiva := by decide
example : ¬ EsVerificable .propio true true remisionSinConsecutiva := by decide
example : RemisionDelArt15 .propio true remisionSinInstantanea := by decide
example : ¬ EsVerificable .propio true true remisionSinInstantanea := by decide
example : RemisionDelArt15 .propio true remisionSinFehaciente := by decide
example : ¬ EsVerificable .propio true true remisionSinFehaciente := by decide

/-- [RVF 15] [RVF 16.1] La forma completa del art. 8.1 y del art. 16.1 incluye la del art. 15: quien
cumple el estándar de ocho adverbios remite de forma automática y segura, que es lo que el art. 15
pide. -/
theorem la_forma_completa_del_art_8_1_satisface_la_del_art_15 (r : Remision) (h : r.Completa) :
    r.AutomaticaYSegura := ⟨h.2.2.2.2.1, h.2.1⟩

/-- [RVF 15] [RVF 16.1] La inclusión es estricta: hay remisiones que cumplen el art. 15 y no el
art. 16.1, de modo que los dos preceptos no dicen lo mismo y confundirlos dejaría fuera del sistema
verificable a un sistema que solo remite de forma automática y segura. -/
theorem la_forma_del_art_15_es_mas_debil :
    ∃ (o : OpcionSistema) (b : Bool) (r : Remision),
      RemisionDelArt15 o b r ∧ ¬ EsVerificable o true b r := by
  refine ⟨.propio, true, remisionAutomaticaYSegura, by decide, by decide⟩

/-- [RVF 15] El art. 15 es «la remisión voluntaria de todos los registros»: la que deja alguno fuera
no se ampara en él, por bien que la haga un sistema del art. 7.a). -/
theorem el_art_15_exige_remitir_todos_los_registros (o : OpcionSistema) (b : Bool) (r : Remision)
    (h : RemisionDelArt15 o b r) : b = true := h.2.1

/-- [RVF 15] [RVF 16.1] Los seis adverbios que separan los dos estándares, con la forma del art. 15
ya cumplida: la remisión es completa justo cuando cumple los seis. -/
theorem los_seis_adverbios_que_solo_exige_el_art_16_1 (r : Remision) (h : r.AutomaticaYSegura) :
    r.Completa ↔
      r.continuada = true ∧ r.correcta = true ∧ r.integra = true ∧ r.consecutiva = true ∧
        r.instantanea = true ∧ r.fehaciente = true := by
  unfold Remision.Completa
  obtain ⟨ha, hs⟩ := h
  rw [hs, ha]
  simp

/-- [RVF 16.5] Optar por VERI*FACTU exige el estándar del art. 16.1 completo: la opción no se
constituye con la remisión del art. 15, que es justo la que no llega a sistema verificable. -/
theorem optar_exige_el_estandar_del_art_16_1 (o : OpcionSistema) (b c : Bool) (r : Remision)
    (h : OptaPorVerifactu o b c r) : EsVerificable o c true r := h.2

/-! ## La aplicación informática de la Agencia es verificable por definición (art. 16.4) -/

-- [RVF 16.4] La aplicación del art. 7.b) es sistema verificable por definición, y el sistema propio
-- no goza de esa consideración: para él la modalidad se gana con el art. 16.1.
example : EsVerificablePorDefinicion .aplicacionDeLaAdministracion = true := by decide
example : EsVerificablePorDefinicion .propio = false := by decide

-- [RVF 16.4] «A todos sus efectos»: la aplicación es verificable sin remitir nada, sin cumplir el
-- reglamento y sin los ocho adverbios.
example : modalidadDe .aplicacionDeLaAdministracion false false remisionNula = .verificable := by
  decide
example : modalidadDe .aplicacionDeLaAdministracion false false ({} : Remision) = .verificable := by
  decide
example : modalidadDe .aplicacionDeLaAdministracion true false remisionNula = .verificable := by
  decide
example : modalidadDe .aplicacionDeLaAdministracion false true remisionAutomaticaYSegura =
    .verificable := by decide
example : modalidadDe .aplicacionDeLaAdministracion true true remisionPlena = .verificable := by
  decide

-- [RVF 16.1] El sistema propio, en cambio, solo es verificable con el estándar completo.
example : modalidadDe .propio true true remisionPlena = .verificable := by decide
example : modalidadDe .propio true false remisionPlena = .noVerificable := by decide
example : modalidadDe .propio false true remisionPlena = .noVerificable := by decide
example : modalidadDe .propio true true remisionAutomaticaYSegura = .noVerificable := by decide
example : modalidadDe .propio false false remisionNula = .noVerificable := by decide

-- [RVF 16.1] [RVF 16.4] La aplicación de la Agencia no cumple el art. 16.1 y aun así es verificable:
-- son dos caminos distintos al mismo resultado y el modelo los separa.
example : ¬ EsVerificable .aplicacionDeLaAdministracion true true remisionPlena := by decide

-- [RVF 16.4] Las tres consecuencias operativas de la modalidad, con la aplicación de la Agencia y
-- sin que haya remitido ni acreditado nada: no firma, no se le pide la copia y se le presume el
-- cumplimiento por diseño.
example : ExigeFirmaElectronica
    (modalidadDe .aplicacionDeLaAdministracion false false remisionNula) = false := by decide
example : AplicaCopiaDelArt14_2
    (modalidadDe .aplicacionDeLaAdministracion false false remisionNula) = false := by decide
example : SePresumeConformePorDiseno
    (modalidadDe .aplicacionDeLaAdministracion false false remisionNula) = true := by decide

-- [RVF 16.4] [RVF 16.3] Y le basta la huella: sin firma electrónica cumple el art. 12.
example : CumpleArt12 ⟨true, false⟩
    (modalidadDe .aplicacionDeLaAdministracion false false remisionNula) := by decide

-- [RVF 16.4] Pero la huella no se la dispensa nadie: sin huella incumple, aunque sea verificable.
example : ¬ CumpleArt12 ⟨false, false⟩
    (modalidadDe .aplicacionDeLaAdministracion false false remisionNula) := by decide

/-- [RVF 16.4] Ninguna configuración saca a la aplicación de la Agencia de la modalidad verificable:
ni el incumplimiento del reglamento, ni la falta de remisión, ni una remisión que no cumpla los ocho
adverbios. Es lo que significa «a todos sus efectos». -/
theorem ninguna_configuracion_hace_no_verificable_a_la_aplicacion (c b : Bool) (r : Remision) :
    modalidadDe .aplicacionDeLaAdministracion c b r ≠ .noVerificable := by
  rw [la_aplicacion_de_la_administracion_es_siempre_verificable]
  decide

/-- [RVF 16.4] La aplicación de la Agencia ni siquiera distingue configuraciones: dos estados
cualesquiera del sistema dan la misma modalidad, de modo que la comprobación del art. 16.1 no tiene
nada que decidir en ella. -/
theorem la_aplicacion_no_distingue_ninguna_configuracion (c1 c2 b1 b2 : Bool) (r1 r2 : Remision) :
    modalidadDe .aplicacionDeLaAdministracion c1 b1 r1 =
      modalidadDe .aplicacionDeLaAdministracion c2 b2 r2 := by
  rw [la_aplicacion_de_la_administracion_es_siempre_verificable,
    la_aplicacion_de_la_administracion_es_siempre_verificable]

/-- [RVF 16.4] [RVF 16.5] Fricción entre los dos apartados: la aplicación de la Agencia es
verificable por definición y, sin embargo, no puede optar por VERI*FACTU, porque la opción se ejerce
con la remisión del art. 16.1, que el art. 16.4 no le exige y el modelo no le atribuye. La opción la
adopta el obligado, y el de la aplicación del art. 7.b) no remite. -/
theorem la_aplicacion_de_la_administracion_no_opta_por_verifactu (b c : Bool) (r : Remision) :
    ¬ OptaPorVerifactu .aplicacionDeLaAdministracion b c r := by
  simp [OptaPorVerifactu, EsVerificable]

/-- [RVF 15] [RVF 16.4] La aplicación de la Agencia tampoco tiene la remisión voluntaria del art. 15:
no es un sistema del art. 7.a) y, siendo verificable por definición, no necesita acogerse a nada. -/
example : ¬ RemisionDelArt15 .aplicacionDeLaAdministracion true remisionPlena := by decide

/-! ## La copia del art. 14.2 y la presunción del art. 16.2 -/

-- [RVF 16.2] La copia de los registros conservados se pide al sistema no verificable y no al
-- verificable, al que se presume el cumplimiento por diseño.
example : AplicaCopiaDelArt14_2 .verificable = false := by decide
example : AplicaCopiaDelArt14_2 .noVerificable = true := by decide

-- [RVF 16.2] La presunción de cumplimiento por diseño, en el mismo reparto.
example : SePresumeConformePorDiseno .verificable = true := by decide
example : SePresumeConformePorDiseno .noVerificable = false := by decide

/-- [RVF 14.2] La facultad de requerir la copia no desaparece: el art. 14.2 la atribuye a la
Administración en todo caso y el art. 16.2 solo dice que no se pide a los sistemas verificables. Lo
que cambia es el deber, no la facultad, y el modelo las guarda en sitios distintos. -/
theorem la_copia_se_pide_solo_al_no_verificable :
    AplicaCopiaDelArt14_2 .noVerificable = true ∧ AplicaCopiaDelArt14_2 .verificable = false ∧
      facultadesDeVerificacion.contains .requerirCopiaDeLoConservado = true := by
  decide

-- [RVF 14.1] [RVF 14.2] [RVF 14.3] Las cinco facultades de verificación del art. 14.
example : facultadesDeVerificacion.length = 5 := by decide
example : facultadesDeVerificacion.contains .requerirCopiaDeLoConservado = true := by decide
example : facultadesDeVerificacion.contains .requerirInformacionAProductores = true := by decide

/-- [RVF 16.2] La copia del art. 14.2 es exactamente el complemento de la presunción del art. 16.2:
se pide justo cuando no hay presunción de diseño, sin tercera posibilidad. -/
theorem la_copia_es_el_complemento_de_la_presuncion (m : Modalidad) :
    AplicaCopiaDelArt14_2 m = !SePresumeConformePorDiseno m := by
  cases m <;> decide

/-- [RVF 14.2] [RVF 16.2] La facultad de pedir la copia está en la lista del art. 14 en las dos
modalidades: lo que la modalidad decide es si se pide, no si se puede pedir. -/
theorem la_facultad_de_pedir_copia_no_depende_de_la_modalidad (m : Modalidad) :
    facultadesDeVerificacion.contains .requerirCopiaDeLoConservado = true ∧
      (AplicaCopiaDelArt14_2 m = false ↔ SePresumeConformePorDiseno m = true) := by
  cases m <;> decide

-- [RVF 16.2] El sistema propio que no remite todo cae en el no verificable y vuelve a estar en el
-- régimen de la copia, con la presunción perdida y la firma exigida.
example : AplicaCopiaDelArt14_2 (modalidadDe .propio true false remisionNula) = true := by decide
example : SePresumeConformePorDiseno (modalidadDe .propio true false remisionNula) = false := by
  decide
example : ExigeFirmaElectronica (modalidadDe .propio true false remisionNula) = true := by decide

-- [RVF 16.2] Y el que remite todo está en el régimen contrario.
example : AplicaCopiaDelArt14_2 (modalidadDe .propio true true remisionPlena) = false := by decide
example : SePresumeConformePorDiseno (modalidadDe .propio true true remisionPlena) = true := by decide
example : ExigeFirmaElectronica (modalidadDe .propio true true remisionPlena) = false := by decide

/-! ## Cierre: la modalidad decide las tres consecuencias a la vez -/

/-- [RVF 16.2] [RVF 16.3] La modalidad, y solo ella, fija a la vez la firma electrónica, la copia del
art. 14.2 y la presunción de cumplimiento por diseño: las tres son la misma pregunta con dos
respuestas, de modo que un sistema no puede estar en el régimen de la firma y en el de la presunción
al mismo tiempo. -/
theorem la_modalidad_decide_firma_copia_y_presuncion (m : Modalidad) :
    ExigeFirmaElectronica m = !SePresumeConformePorDiseno m ∧
      AplicaCopiaDelArt14_2 m = !SePresumeConformePorDiseno m := by
  cases m <;> decide

-- [RVF 16.3] [RVF 16.4] El cierre del caso extremo: la aplicación de la Agencia no firma ni entrega
-- copia aunque no haya remitido nunca, y el sistema propio que no remite todo firma y entrega copia
-- aunque cumpla el reglamento de cabo a rabo.
example : ExigeFirmaElectronica
    (modalidadDe .aplicacionDeLaAdministracion false false remisionNula) = false ∧
      AplicaCopiaDelArt14_2
        (modalidadDe .aplicacionDeLaAdministracion false false remisionNula) = false := by decide
example : ExigeFirmaElectronica (modalidadDe .propio true false remisionPlena) = true ∧
    AplicaCopiaDelArt14_2 (modalidadDe .propio true false remisionPlena) = true := by decide

-- [RVF 12] [RVF 16.3] Y con la dispensa, el registro de la aplicación de la Agencia cumple el
-- art. 12 con la sola huella, mientras que el mismo registro en el sistema propio no.
example : CumpleArt12 ⟨true, false⟩
    (modalidadDe .aplicacionDeLaAdministracion false false remisionNula) := by decide
example : ¬ CumpleArt12 ⟨true, false⟩ (modalidadDe .propio true false remisionPlena) := by decide

end LeyEspanola.Pruebas.AdversarialesVerifactu
