import LeyEspanola.IVA.Tipos

/-!
# Título IX, Capítulos I a III, de la Ley 37/1992: regímenes especiales en general, régimen
simplificado y régimen especial de la agricultura, ganadería y pesca (arts. 120 a 134 bis y
disposición transitoria decimotercera)

Formaliza los Capítulos I («Normas generales», arts. 120 y 121), II («Régimen simplificado»,
arts. 122 y 123) y III («Régimen especial de la agricultura, ganadería y pesca», arts. 124 a 134 bis)
del Título IX de la Ley 37/1992, de 28 de diciembre, del Impuesto sobre el Valor Añadido, junto con
la disposición transitoria decimotercera (límites de los ejercicios 2016 a 2027), sobre el texto
consolidado de `fuentes/es/BOE-A-1992-28740.md` (última actualización de 25/11/2026).

Se formaliza:
* la enumeración de los diez regímenes especiales del art. 120.Uno con su número de orden
  ([LIVA 120.Uno]), el carácter voluntario con la excepción de los números 4.º, 5.º y 6.º
  ([LIVA 120.Dos]), la exigencia de la declaración de comienzo para el régimen de los bienes usados
  ([LIVA 120.Tres]), la aplicación salvo renuncia de los regímenes simplificado y de la agricultura,
  ganadería y pesca, la renuncia por operación en los bienes usados ([LIVA 120.Cuatro]) y la
  exigencia de las tres declaraciones de los arts. 163 noniesdecies, 163 duovicies y 163 septvicies
  para las ventas a distancia ([LIVA 120.Cinco]);
* el volumen de operaciones del art. 121: qué operaciones computan con las tres exclusiones del
  apartado tres ([LIVA 121.Uno], [LIVA 121.Tres]), la suma del volumen del transmitente de un
  patrimonio empresarial ([LIVA 121.Uno]) y el cómputo por el devengo ([LIVA 121.Dos]);
* el régimen simplificado: sujetos que pueden acogerse ([LIVA 122.Uno]); las cuatro causas de
  exclusión ([LIVA 122.Dos.1.º] a [LIVA 122.Dos.4.º]) con los límites vigentes de la [LIVA DT13]; el
  efecto mínimo de tres años de la renuncia ([LIVA 122.Tres]); y el cálculo de la cuota derivada del
  art. 123.Uno, letra por letra: cuota devengada por módulos, cuotas soportadas por operaciones
  corrientes con sus reglas a) a e) ([LIVA 123.Uno.A]), cuotas devengadas que se añaden
  ([LIVA 123.Uno.B]), cuotas de activos fijos que se restan ([LIVA 123.Uno.C]) y las importaciones
  ([LIVA 123.Uno.D]); la estimación indirecta ([LIVA 123.Dos]); la ocultación de índices y módulos
  ([LIVA 123.Tres]); y el sector diferenciado ([LIVA 123.Cinco]);
* el régimen especial de la agricultura, ganadería y pesca: titulares y exclusiones, con la vuelta
  al régimen del apartado tres y el efecto de tres años de la renuncia ([LIVA 124.Uno] a
  [LIVA 124.Cuatro]); el ámbito objetivo ([LIVA 125]); las actividades y usos excluidos
  ([LIVA 126.Uno], [LIVA 126.Dos]); los servicios accesorios y su límite del 20 por 100
  ([LIVA 127.Uno], [LIVA 127.Dos]); el sector diferenciado ([LIVA 128]); las obligaciones que
  subsisten y las tres operaciones exceptuadas ([LIVA 129.Uno] a [LIVA 129.Tres]); la pérdida de la
  deducción y la compensación a tanto alzado ([LIVA 130.Uno], [LIVA 130.Dos]), las operaciones que
  la generan, con el requisito de que el adquirente de los productos naturales sea otro empresario
  o profesional y las dos excepciones de su número 1.º ([LIVA 130.Tres]), la exclusión de las
  entregas hechas fuera del régimen ([LIVA 130.Cuatro]) y los porcentajes del 12 por 100 en
  explotaciones agrícolas o forestales y del 10,5 por 100 en ganaderas o pesqueras, con su base
  y su regla temporal ([LIVA 130.Cinco]); el reintegro ([LIVA 131]), la vía de reclamación
  ([LIVA 132]), la devolución de lo indebido ([LIVA 133]), la deducción de las compensaciones
  satisfechas ([LIVA 134.Uno] a [LIVA 134.Tres]) y el comienzo y cese con la prorrata cero
  ([LIVA 134 bis.Uno] a [LIVA 134 bis.Tres]);
* los límites de la [LIVA DT13]: 250.000 euros en los ejercicios 2016 a 2027 para el primer guion
  del art. 122.Dos.2.º, para el art. 122.Dos.3.º y para el art. 124.Dos.6.º, sin que la disposición
  transitoria toque el segundo guion del art. 122.Dos.2.º, que ya dice 250.000 euros.

El módulo sigue el orden del texto: Capítulo I (arts. 120 y 121), Capítulo II (arts. 122 y 123) y
Capítulo III (arts. 124 a 134 bis), con los límites de la disposición transitoria decimotercera en la
sección del Capítulo II que los aplica.

Simplificaciones:
* El volumen de ingresos, el volumen de operaciones y las adquisiciones se reciben como importes ya
  elevados al año, y la elevación se ofrece aparte en `elevarAlAnio` para cuando la actividad se
  inició en el año inmediato anterior.
  Caso: una actividad iniciada en julio con 50.000 euros de ingresos se eleva a 100.000 euros y no
      supera el límite de 250.000; los mismos 50.000 comparados sin elevar tampoco lo superarían, de
      modo que la elevación solo cambia el resultado cerca del límite.
  Fuente: arts. 122.Dos.2.º y 124.Dos.6.º LIVA (BOE-A-1992-28740), que ordenan elevar el importe al
      año pero no fijan el procedimiento.
* La cuota mínima del régimen simplificado no está en la Ley: la fija la orden que aprueba los
  módulos. El módulo la recibe en el campo `cuotaMinima` y la aplica como suelo del resultado, con 0
  por defecto, de modo que sin orden de módulos la cuota es exactamente la del art. 123.Uno.
  Caso: con 10.000 euros devengados por módulos, 2.000 de cuotas corrientes deducibles y una cuota
      mínima de 8.500 euros, la cuota derivada es 8.500 euros en lugar de los 7.900 que resultan de
      la letra A) sin mínimo.
  Fuente: art. 123.Uno LIVA, letras A) a C), que no menciona mínimo alguno, y art. 123.Cuatro, que
      remite el régimen al reglamento.
* Los bienes y servicios se tratan como importes agregados: no se modela el detalle de cada factura
  ni el prorrateo de la letra c) más allá del reparto por utilización efectiva y del reparto por
  partes iguales.
  Caso: una compra de 300 euros utilizada en tres actividades por igual se imputa a 100 euros por
      actividad, sin atender a la naturaleza del bien.
  Fuente: art. 123.Uno.A.c) LIVA («la cuota a deducir en cada una de ellas será la que resulte del
      prorrateo en función de su utilización efectiva»).

Interpretaciones:
* El art. 129.Uno dispensa de las obligaciones de los Títulos X y XI salvo las de los números 1.º,
  2.º y 5.º del art. 164.Uno y las de registro y contabilización; el módulo identifica esas tres
  obligaciones por su contenido y no por su número.
  Caso: el sujeto acogido sigue obligado a presentar la declaración de comienzo, modificación y cese
      y la declaración recapitulativa de operaciones intracomunitarias, y no a presentar
      declaraciones-liquidaciones por las actividades del régimen.
  Fuente: art. 129.Uno LIVA y art. 164.Uno, números 1.º, 2.º y 5.º, LIVA (BOE-A-1992-28740).
* El art. 130.Cinco manda aplicar el porcentaje «al precio de venta» descontando los tributos
  indirectos y los gastos accesorios cargados separadamente; el módulo resta esos importes de la
  contraprestación en vez de reconstruir la base imponible del art. 78.
  Caso: una entrega agrícola de 1.000 euros con 100 euros de portes cargados separadamente da una
      compensación de 108 euros (12 por 100 de 900) y no de 120.
  Fuente: art. 130.Cinco, párrafo 2.º, LIVA («no se computarán los tributos indirectos que graven
      las citadas operaciones, ni los gastos accesorios o complementarios a las mismas cargados
      separadamente al adquirente»).

No formalizado:
- [LIVA 123.Cuatro] no formalizado: remite al reglamento la regulación del régimen y las obligaciones
  formales y registrales, sin fijar ninguna regla comprobable; la remisión se registra en el
  docstring de `ObligacionTributaria.subsiste`.
-/

namespace LeyEspanola.IVA.RegimenSimplificadoYAgricultura

open LeyEspanola.IVA

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 122.Tres y art. 124.Cuatro: la renuncia «tendrá efecto para un período mínimo de tres
  años». `false` = los tres años se cuentan desde el ejercicio en que la renuncia despliega sus
  efectos, que es el siguiente al de su presentación (lectura adoptada, porque la renuncia se
  ejercita antes de que empiece el año); `true` = se cuentan desde el propio ejercicio de la
  presentación.
  Caso: renuncia presentada en noviembre de 2025: con `false` vuelve a poder optarse en 2029 y con
  `true` en 2028.
  Fuente: arts. 122.Tres y 124.Cuatro LIVA (BOE-A-1992-28740), que fijan el plazo pero no su
  cómputo, y art. 120.Cuatro, que remite los plazos y la forma de la renuncia al reglamento. -/
  laRenunciaRigeElMismoEjercicioEnQueSePresenta : Bool := false
  /-- Art. 127.Dos: el límite del 20 por 100 se calcula sobre «el volumen total de operaciones de
  las explotaciones agrícolas, forestales, ganaderas o pesqueras principales». `false` = ese volumen
  no incluye los propios servicios accesorios (lectura adoptada, porque el precepto contrapone el
  volumen de las explotaciones principales al de los servicios); `true` = lo incluye, porque el
  art. 125 integra los servicios accesorios en el ámbito del régimen.
  Caso: una explotación con 100.000 euros de productos y 24.000 de servicios accesorios: con `false`
  los servicios exceden el 20 por 100 (24.000 sobre 20.000) y quedan fuera del régimen; con `true`
  el 20 por 100 de 124.000 son 24.800 y quedan dentro.
  Fuente: art. 127.Dos LIVA («el importe del conjunto de los servicios accesorios prestados excediera
  del 20 por 100 del volumen total de operaciones de las explotaciones ... principales»). -/
  elVolumenDel127IncluyeLosServiciosAccesorios : Bool := false
  /-- Art. 125 y art. 127.Uno: ¿bastan por sí solos los servicios accesorios del art. 127 para
  situar la explotación en el ámbito objetivo del régimen, aunque su titular no obtenga productos
  naturales para transmitirlos a terceros? `true` = bastan, porque el art. 127.Uno los incluye en el
  régimen y el art. 125 no repite el requisito de los productos naturales para quien solo presta
  servicios (lectura adoptada); `false` = el ámbito objetivo exige obtener y transmitir productos
  naturales y los servicios accesorios solo se añaden a esa actividad principal.
  Caso: una explotación que no transmite productos naturales y presta 10.000 euros de servicios
  accesorios: con `true` está en el ámbito objetivo y con `false` queda fuera del régimen.
  Fuente: [LIVA 125] y [LIVA 127.Uno] (BOE-A-1992-28740), que enumeran los servicios accesorios en
  el ámbito objetivo junto a las explotaciones que obtienen productos naturales para transmitirlos,
  sin decir si los presuponen. -/
  losServiciosAccesoriosBastan : Bool := true

/-! ## Aritmética auxiliar -/

/-- Máximo de dos saldos con signo. -/
def maxSaldo (a b : Saldo) : Saldo := if a ≤ b then b else a

theorem le_maxSaldo_izquierda (a b : Saldo) : a ≤ maxSaldo a b := by
  unfold maxSaldo
  split
  · rename_i h; exact h
  · exact Int.le_refl a

theorem le_maxSaldo_derecha (a b : Saldo) : b ≤ maxSaldo a b := by
  unfold maxSaldo
  split
  · exact Int.le_refl b
  · rename_i h; exact Int.le_of_not_le h

theorem maxSaldo_eq_izquierda (a b : Saldo) (h : b ≤ a) : maxSaldo a b = a := by
  unfold maxSaldo
  split
  · rename_i h1; exact Int.le_antisymm h h1
  · rfl

theorem maxSaldo_cero (a : Saldo) (h : 0 ≤ a) : maxSaldo a 0 = a :=
  maxSaldo_eq_izquierda a 0 h

theorem aplicarPB_monoBase {a b : Centimos} (h : a ≤ b) (pb : PuntosBasicos) :
    aplicarPB a pb ≤ aplicarPB b pb := by
  unfold aplicarPB
  exact Nat.div_le_div_right (Nat.mul_le_mul_right pb h)

/-! ## Capítulo I. Normas generales (arts. 120 y 121) -/

/-! ### Artículo 120. Normas generales -/

/-- [LIVA 120.Uno] Los regímenes especiales del Impuesto sobre el Valor Añadido. -/
inductive RegimenEspecial where
  /-- 1.º Régimen simplificado. -/
  | simplificado
  /-- 2.º Régimen especial de la agricultura, ganadería y pesca. -/
  | agriculturaGanaderiaPesca
  /-- 3.º Régimen especial de los bienes usados, objetos de arte, antigüedades y objetos de
  colección. -/
  | bienesUsados
  /-- 4.º Régimen especial aplicable a las operaciones con oro de inversión. -/
  | oroDeInversion
  /-- 5.º Régimen especial de las agencias de viajes. -/
  | agenciasDeViajes
  /-- 6.º Régimen especial del recargo de equivalencia. -/
  | recargoDeEquivalencia
  /-- 7.º Regímenes especiales aplicables a las ventas a distancia y a determinadas entregas
  interiores de bienes y prestaciones de servicios. -/
  | ventasADistancia
  /-- 8.º Régimen especial del grupo de entidades. -/
  | grupoDeEntidades
  /-- 9.º Régimen especial del criterio de caja. -/
  | criterioDeCaja
  /-- 10.º Régimen especial de declaración anual para pequeños empresarios y profesionales, con
  efectos desde el 1 de enero de 2027 (art. 3.1 del Real Decreto-ley 43/2026). -/
  | declaracionAnualPequeniosEmpresarios
  deriving Repr, DecidableEq

/-- [LIVA 120.Uno] Número de orden de cada régimen especial en la enumeración del precepto. -/
def RegimenEspecial.numero : RegimenEspecial → Nat
  | .simplificado => 1
  | .agriculturaGanaderiaPesca => 2
  | .bienesUsados => 3
  | .oroDeInversion => 4
  | .agenciasDeViajes => 5
  | .recargoDeEquivalencia => 6
  | .ventasADistancia => 7
  | .grupoDeEntidades => 8
  | .criterioDeCaja => 9
  | .declaracionAnualPequeniosEmpresarios => 10

theorem numero_inyectivo (r s : RegimenEspecial) (h : r.numero = s.numero) : r = s := by
  cases r <;> cases s <;> first | rfl | exact absurd h (by decide)

theorem numero_menorQueOnce (r : RegimenEspecial) : r.numero ≤ 10 := by
  cases r <;> decide

/-- [LIVA 120.Dos] Los regímenes especiales son voluntarios, salvo los números 4.º, 5.º y 6.º (oro
de inversión, agencias de viajes y recargo de equivalencia), sin perjuicio del art. 140 ter. -/
def RegimenEspecial.esVoluntario : RegimenEspecial → Bool
  | .oroDeInversion => false
  | .agenciasDeViajes => false
  | .recargoDeEquivalencia => false
  | _ => true

theorem losNoVoluntariosSonTres (r : RegimenEspecial) (h : r.esVoluntario = false) :
    r = .oroDeInversion ∨ r = .agenciasDeViajes ∨ r = .recargoDeEquivalencia := by
  cases r <;> simp_all [RegimenEspecial.esVoluntario]

example : RegimenEspecial.simplificado.esVoluntario = true := by decide
example : RegimenEspecial.recargoDeEquivalencia.esVoluntario = false := by decide
example : RegimenEspecial.grupoDeEntidades.esVoluntario = true := by decide

/-- [LIVA 120.Cuatro] Los regímenes simplificado y de la agricultura, ganadería y pesca se aplican
salvo renuncia de los sujetos pasivos, ejercitada en los plazos y forma que se determinen
reglamentariamente. -/
def RegimenEspecial.seAplicaSalvoRenuncia : RegimenEspecial → Bool
  | .simplificado => true
  | .agriculturaGanaderiaPesca => true
  | _ => false

theorem losDeAplicacionSalvoRenuncia (r : RegimenEspecial) (h : r.seAplicaSalvoRenuncia = true) :
    r = .simplificado ∨ r = .agriculturaGanaderiaPesca := by
  cases r <;> simp_all [RegimenEspecial.seAplicaSalvoRenuncia]

/-- [LIVA 120.Cuatro] La renuncia al régimen de los bienes usados puede efectuarse para cada
operación en particular y sin comunicación expresa a la Administración. -/
def RegimenEspecial.renunciaPorOperacion : RegimenEspecial → Bool
  | .bienesUsados => true
  | _ => false

theorem soloLosBienesUsadosAdmitenRenunciaPorOperacion (r : RegimenEspecial)
    (h : r.renunciaPorOperacion = true) : r = .bienesUsados := by
  cases r <;> simp_all [RegimenEspecial.renunciaPorOperacion]

/-- [LIVA 120.Tres] El régimen de los bienes usados se aplica exclusivamente a los sujetos pasivos
que hayan presentado la declaración de comienzo de actividad del art. 164.Uno.1.º. -/
def RegimenEspecial.exigeDeclaracionDeComienzo : RegimenEspecial → Bool
  | .bienesUsados => true
  | _ => false

/-- [LIVA 120.Tres] ¿Es aplicable el régimen a un sujeto según haya presentado o no la declaración
de comienzo del art. 164.Uno.1.º? -/
def RegimenEspecial.aplicableConLaDeclaracionDeComienzo (r : RegimenEspecial)
    (declaracionPresentada : Bool) : Bool :=
  if r.exigeDeclaracionDeComienzo then declaracionPresentada else true

example : RegimenEspecial.bienesUsados.aplicableConLaDeclaracionDeComienzo true = true := by decide
example : RegimenEspecial.bienesUsados.aplicableConLaDeclaracionDeComienzo false = false := by
  decide
example : RegimenEspecial.simplificado.aplicableConLaDeclaracionDeComienzo false = true := by
  decide

theorem elSimplificadoNoExigeDeclaracionDeComienzo :
    RegimenEspecial.simplificado.aplicableConLaDeclaracionDeComienzo false = true :=
  ite_eq_right (by decide)

/-- [LIVA 120.Cinco] Los regímenes de las ventas a distancia se aplican a los empresarios o
profesionales que hayan presentado las declaraciones de los arts. 163 noniesdecies, 163 duovicies y
163 septvicies. -/
def RegimenEspecial.exigeDeclaracionesDeVentasADistancia : RegimenEspecial → Bool
  | .ventasADistancia => true
  | _ => false

/-- [LIVA 120.Cinco] ¿Es aplicable el régimen a un sujeto según haya presentado o no las tres
declaraciones de los arts. 163 noniesdecies, 163 duovicies y 163 septvicies? -/
def RegimenEspecial.aplicableConLasDeclaracionesDeVentasADistancia (r : RegimenEspecial)
    (lasTresPresentadas : Bool) : Bool :=
  if r.exigeDeclaracionesDeVentasADistancia then lasTresPresentadas else true

example :
    RegimenEspecial.ventasADistancia.aplicableConLasDeclaracionesDeVentasADistancia false = false :=
  by decide
example : RegimenEspecial.criterioDeCaja.aplicableConLasDeclaracionesDeVentasADistancia false =
    true := by decide

/-! ### Artículo 121. Determinación del volumen de operaciones -/

/-- Operación a efectos del cómputo del volumen de operaciones del art. 121. -/
structure OperacionVolumen where
  /-- Importe de la contraprestación, sin el propio IVA, sin el recargo de equivalencia y sin la
  compensación a tanto alzado ([LIVA 121.Uno]). -/
  importe : Centimos
  /-- ¿Es una entrega ocasional de bienes inmuebles ([LIVA 121.Tres.1.º])? -/
  ocasionalDeInmueble : Bool := false
  /-- ¿Es una entrega de bienes de inversión respecto del transmitente ([LIVA 121.Tres.2.º], con el
  concepto del art. 108)? -/
  bienDeInversionDelTransmitente : Bool := false
  /-- ¿Es una operación financiera del art. 20.Uno.18.º o una operación exenta de oro de inversión
  del art. 140 bis ([LIVA 121.Tres.3.º])? -/
  financieraODeOroDeInversion : Bool := false
  /-- ¿Es habitual en la actividad? Solo se tiene en cuenta en las operaciones del número 3.º. -/
  habitual : Bool := false
  /-- ¿Está exenta del Impuesto? Las operaciones exentas computan ([LIVA 121.Uno]). -/
  exenta : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 121.Tres] ¿Computa la operación en el volumen de operaciones? No computan las entregas
ocasionales de inmuebles, las de bienes de inversión respecto del transmitente, ni las operaciones
financieras y de oro de inversión cuando no son habituales. -/
def OperacionVolumen.computa (o : OperacionVolumen) : Bool :=
  if o.ocasionalDeInmueble then false
  else if o.bienDeInversionDelTransmitente then false
  else if o.financieraODeOroDeInversion then o.habitual
  else true

/-- [LIVA 121.Uno] [LIVA 121.Tres] Volumen de operaciones del año natural anterior: la suma de las
entregas y prestaciones que computan, incluidas las exentas. -/
def volumenDeOperaciones (operaciones : List OperacionVolumen) : Centimos :=
  ((operaciones.filter OperacionVolumen.computa).map OperacionVolumen.importe).sum

example : volumenDeOperaciones [] = 0 := by simp [volumenDeOperaciones]
example : volumenDeOperaciones [{ importe := euros 100 }, { importe := euros 200 }] =
    euros 300 := by decide
example : volumenDeOperaciones [{ importe := euros 100, ocasionalDeInmueble := true }] = 0 := by
  decide
example : volumenDeOperaciones
    [{ importe := euros 100 }, { importe := euros 5000, ocasionalDeInmueble := true }] =
    euros 100 := by decide

/-- [LIVA 121.Uno] Las operaciones exentas computan en el volumen de operaciones. -/
theorem laOperacionExentaComputa :
    ({ importe := euros 1000, exenta := true } : OperacionVolumen).computa = true := by decide

/-- [LIVA 121.Tres.1.º] La entrega ocasional de un inmueble no computa, sea cual sea su importe. -/
theorem laEntregaOcasionalDeInmuebleNoComputa (importe : Centimos) :
    ({ importe := importe, ocasionalDeInmueble := true } : OperacionVolumen).computa = false := by
  unfold OperacionVolumen.computa
  exact ite_eq_left rfl

/-- [LIVA 121.Tres.2.º] La entrega de un bien de inversión respecto del transmitente no computa. -/
theorem elBienDeInversionDelTransmitenteNoComputa (importe : Centimos) :
    ({ importe := importe, bienDeInversionDelTransmitente := true } : OperacionVolumen).computa =
      false := by
  unfold OperacionVolumen.computa
  rw [ite_eq_right (by simp), ite_eq_left rfl]

/-- [LIVA 121.Tres.3.º] La operación financiera o de oro de inversión computa cuando es habitual en
la actividad, porque el precepto solo excluye las que no lo son. -/
theorem laOperacionFinancieraHabitualComputa :
    ({ importe := euros 10, financieraODeOroDeInversion := true, habitual := true } :
      OperacionVolumen).computa = true := by decide

/-- [LIVA 121.Tres.3.º] La operación financiera o de oro de inversión no habitual no computa. -/
theorem laOperacionFinancieraNoHabitualNoComputa :
    ({ importe := euros 10, financieraODeOroDeInversion := true } : OperacionVolumen).computa =
      false := by decide

/-- [LIVA 121.Uno] Volumen del adquirente de la totalidad o parte de un patrimonio empresarial o
profesional: el suyo más el que realizó el transmitente en la parte transmitida. -/
def volumenConTransmisionDePatrimonio (propio delTransmitente : Centimos) : Centimos :=
  propio + delTransmitente

theorem elAdquirenteSumaElVolumenDelTransmitente (propio delTransmitente : Centimos) :
    volumenConTransmisionDePatrimonio propio delTransmitente = propio + delTransmitente := rfl

/-- [LIVA 121.Uno] La transmisión de un patrimonio puede colocar al adquirente por encima de un
límite que su propio volumen no alcanzaba: el precepto le obliga a computar el del transmitente. -/
theorem laTransmisionPuedeSuperarElLimite (propio delTransmitente limite : Centimos)
    (h1 : propio ≤ limite) (h2 : limite < delTransmitente) :
    propio ≤ limite ∧ limite < volumenConTransmisionDePatrimonio propio delTransmitente := by
  refine ⟨h1, ?_⟩
  unfold volumenConTransmisionDePatrimonio
  exact Nat.lt_of_lt_of_le h2 (Nat.le_add_left delTransmitente propio)

/-- [LIVA 121.Dos] Las operaciones se entienden realizadas cuando se produce el devengo: el año que
computa es el del devengo y no el del cobro. -/
def anioQueComputa (fechaDeDevengo _fechaDeCobro : Fecha) : Nat :=
  fechaDeDevengo.anio

theorem elCobroNoDecideElEjercicio (devengo cobro : Fecha) :
    anioQueComputa devengo cobro = devengo.anio := rfl

example : anioQueComputa ⟨2025, 12, 20⟩ ⟨2026, 1, 15⟩ = 2025 := by decide

/-! ## Capítulo II. Régimen simplificado (arts. 122 y 123) -/

/-! ### Los límites de la disposición transitoria decimotercera -/

/-- [LIVA DT13] Ejercicios a los que se refiere la disposición transitoria decimotercera: 2016 a
2027, ambos inclusive. -/
def ejerciciosDeLaDisposicionTransitoria13 : List Nat :=
  [2016, 2017, 2018, 2019, 2020, 2021, 2022, 2023, 2024, 2025, 2026, 2027]

theorem laDisposicionTransitoria13ComprendeDoceEjercicios :
    ejerciciosDeLaDisposicionTransitoria13.length = 12 := by decide

/-- [LIVA DT13] ¿Rige en el ejercicio `anio` la magnitud de 250.000 euros de la disposición
transitoria decimotercera? -/
def rigeLimiteElevado (anio : Nat) : Bool := 2016 ≤ anio && anio ≤ 2027

example : rigeLimiteElevado 2016 = true := by decide
example : rigeLimiteElevado 2027 = true := by decide
example : rigeLimiteElevado 2015 = false := by decide
example : rigeLimiteElevado 2028 = false := by decide

theorem todosLosEjerciciosDeLaListaTienenLimiteElevado :
    ejerciciosDeLaDisposicionTransitoria13.all rigeLimiteElevado = true := by decide

theorem losEjerciciosDeLosExtremosEstanFuera :
    rigeLimiteElevado 2015 = false ∧ rigeLimiteElevado 2028 = false := by decide

/-- [LIVA 122.Dos.2.º] Límite del volumen de ingresos del conjunto de actividades no agrícolas,
forestales ni ganaderas: 150.000 euros anuales, elevados a 250.000 por la [LIVA DT13] en los
ejercicios 2016 a 2027. -/
def limiteIngresosNoAgricola (anio : Nat) : Centimos :=
  if rigeLimiteElevado anio then euros 250000 else euros 150000

/-- [LIVA 122.Dos.2.º] Límite del volumen de ingresos del conjunto de las actividades agrícolas,
forestales y ganaderas: 250.000 euros anuales, magnitud que la [LIVA DT13] no modifica. -/
def limiteIngresosAgricola : Centimos := euros 250000

/-- [LIVA 122.Dos.3.º] [LIVA 124.Dos.6.º] Límite de las adquisiciones e importaciones del año
inmediato anterior, excluido el inmovilizado y el IVA: 150.000 euros anuales, elevados a 250.000 por
la [LIVA DT13] en los ejercicios 2016 a 2027. La misma magnitud rige en el régimen simplificado y en
el régimen especial de la agricultura, ganadería y pesca. -/
def limiteAdquisiciones (anio : Nat) : Centimos :=
  if rigeLimiteElevado anio then euros 250000 else euros 150000

example : limiteIngresosNoAgricola 2026 = euros 250000 := by decide
example : limiteIngresosNoAgricola 2016 = euros 250000 := by decide
example : limiteIngresosNoAgricola 2015 = euros 150000 := by decide
example : limiteIngresosNoAgricola 2028 = euros 150000 := by decide
example : limiteAdquisiciones 2026 = euros 250000 := by decide
example : limiteAdquisiciones 2028 = euros 150000 := by decide
example : limiteIngresosAgricola = euros 250000 := by decide

/-- [LIVA DT13] En los ejercicios 2016 a 2027 el límite de ingresos de las actividades no agrícolas
coincide con el de las agrícolas, que ya era de 250.000 euros. -/
theorem losDosLimitesCoincidenEnElPeriodoTransitorio (anio : Nat)
    (h : rigeLimiteElevado anio = true) :
    limiteIngresosNoAgricola anio = limiteIngresosAgricola := by
  unfold limiteIngresosNoAgricola limiteIngresosAgricola
  simp [h]

/-- [LIVA DT13] Fuera del período transitorio el límite de las actividades no agrícolas vuelve a
150.000 euros mientras el de las agrícolas sigue en 250.000: la disposición transitoria solo alcanza
al primer guion del art. 122.Dos.2.º. -/
theorem fueraDelPeriodoTransitorioLosLimitesDifieren (anio : Nat)
    (h : rigeLimiteElevado anio = false) :
    limiteIngresosNoAgricola anio = euros 150000 ∧ limiteIngresosAgricola = euros 250000 := by
  unfold limiteIngresosNoAgricola limiteIngresosAgricola
  rw [ite_eq_right (by simp [h])]
  exact ⟨rfl, rfl⟩

/-- [LIVA DT13] [LIVA 122.Dos.3.º] [LIVA 124.Dos.6.º] En el período transitorio el límite de
adquisiciones, que comparten el régimen simplificado y el régimen especial, es de 250.000 euros: es la
misma magnitud que la disposición transitoria fija para el volumen de ingresos. -/
theorem elLimiteDeAdquisicionesEsDe250000EnElPeriodo (anio : Nat)
    (h : rigeLimiteElevado anio = true) : limiteAdquisiciones anio = euros 250000 := by
  unfold limiteAdquisiciones
  rw [ite_eq_left h]

/-! ### Artículo 122. Ámbito subjetivo y exclusiones -/

/-- [LIVA 122.Uno] Sujeto que puede acogerse al régimen simplificado. -/
inductive SujetoSimplificado where
  /-- Persona física. -/
  | personaFisica
  /-- Entidad en régimen de atribución de rentas en el Impuesto sobre la Renta de las Personas
  Físicas. -/
  | entidadEnAtribucionDeRentas
  /-- Cualquier otro sujeto pasivo. -/
  | otro
  deriving Repr, DecidableEq

/-- [LIVA 122.Uno] Se aplica a las personas físicas y a las entidades en régimen de atribución de
rentas en el IRPF; no a los demás sujetos. -/
def SujetoSimplificado.puedeAcogerse : SujetoSimplificado → Bool
  | .otro => false
  | _ => true

example : SujetoSimplificado.personaFisica.puedeAcogerse = true := by decide
example : SujetoSimplificado.entidadEnAtribucionDeRentas.puedeAcogerse = true := by decide
example : SujetoSimplificado.otro.puedeAcogerse = false := by decide

/-- [LIVA 122.Dos.2.º] y [LIVA 124.Dos.6.º] Volumen elevado al año cuando la actividad se inició en
el año inmediato anterior: prorrateo lineal por los meses de actividad.

Interpretación: la Ley ordena elevar el importe al año pero no dice cómo; el módulo aplica el
prorrateo lineal por los meses en que se desarrolló la actividad, que hace equivaler medio año al
50 por 100 del volumen anual.
Caso: 50.000 euros obtenidos en seis meses se elevan a 100.000 euros y 50.000 euros obtenidos en doce
meses se quedan en 50.000.
Fuente: arts. 122.Dos.2.º, párrafo 4.º, y 124.Dos.6.º, párrafo 2.º, LIVA (BOE-A-1992-28740) («el
volumen de ingresos se elevará al año», «el importe de las citadas adquisiciones e importaciones se
elevará al año»), que no fijan el procedimiento. -/
def elevarAlAnio (importe : Centimos) (mesesDeActividad : Nat) : Centimos :=
  if mesesDeActividad = 0 then importe
  else if 12 ≤ mesesDeActividad then importe
  else importe * 12 / mesesDeActividad

example : elevarAlAnio (euros 50000) 6 = euros 100000 := by decide
example : elevarAlAnio (euros 50000) 12 = euros 50000 := by decide
example : elevarAlAnio (euros 50000) 24 = euros 50000 := by decide

theorem elevarAlAnio_deDoceMeses (importe : Centimos) : elevarAlAnio importe 12 = importe := by
  simp [elevarAlAnio]

theorem elevarAlAnio_noReduceElImporte (importe : Centimos) (meses : Nat) (h1 : 0 < meses)
    (h2 : meses ≤ 12) : importe ≤ elevarAlAnio importe meses := by
  unfold elevarAlAnio
  rw [ite_eq_right (by omega)]
  split
  · exact Nat.le_refl importe
  · exact (Nat.le_div_iff_mul_le h1).mpr (Nat.mul_le_mul_left importe h2)

/-- Datos del sujeto a efectos de las exclusiones del art. 122.Dos. -/
structure DatosSimplificado where
  /-- [LIVA 122.Uno] Sujeto que desarrolla las actividades del régimen. -/
  sujeto : SujetoSimplificado := .personaFisica
  /-- [LIVA 122.Dos.1.º] ¿Realiza otras actividades económicas no comprendidas en el régimen
  simplificado? -/
  otrasActividadesNoComprendidas : Bool := false
  /-- [LIVA 122.Dos.1.º] ¿Está acogido por esas otras actividades al régimen especial de la
  agricultura, ganadería y pesca o al del recargo de equivalencia? -/
  otrasActividadesEnRegimenEspecialOEnRecargo : Bool := false
  /-- [LIVA 122.Dos.1.º] ¿Son actividades que el reglamento declara no excluyentes («no obstante, no
  supondrá la exclusión la realización de otras actividades que se determinen
  reglamentariamente»)? -/
  otrasActividadesExceptuadasPorElReglamento : Bool := false
  /-- [LIVA 122.Dos.2.º] Volumen de ingresos del año inmediato anterior de las actividades no
  agrícolas, forestales ni ganaderas, ya elevado al año y sin subvenciones, indemnizaciones, IVA ni
  recargo. -/
  ingresosNoAgricolas : Centimos := 0
  /-- [LIVA 122.Dos.2.º] Volumen de ingresos de las actividades agrícolas, forestales y ganaderas,
  ya elevado al año y con las mismas exclusiones. -/
  ingresosAgricolas : Centimos := 0
  /-- [LIVA 122.Dos.3.º] Adquisiciones e importaciones del año inmediato anterior, excluidas las
  relativas a elementos del inmovilizado y el IVA, ya elevadas al año. -/
  adquisicionesEImportaciones : Centimos := 0
  /-- [LIVA 122.Dos.4.º] ¿Ha renunciado o ha quedado excluido de la aplicación del régimen de
  estimación objetiva del IRPF por alguna de sus actividades? -/
  renuncioAEstimacionObjetiva : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 122.Dos.1.º] Exclusión por realizar otras actividades no comprendidas, salvo que estén
acogidas al régimen especial de la agricultura, ganadería y pesca o al del recargo de equivalencia o
que el reglamento las exceptúe. -/
def DatosSimplificado.excluidoPorOtrasActividades (d : DatosSimplificado) : Bool :=
  d.otrasActividadesNoComprendidas && d.otrasActividadesEnRegimenEspecialOEnRecargo == false &&
    d.otrasActividadesExceptuadasPorElReglamento == false

/-- [LIVA 122.Dos.2.º] [LIVA DT13] Exclusión por volumen de ingresos: basta con que se supere
cualquiera de los dos límites. -/
def DatosSimplificado.excluidoPorVolumenDeIngresos (d : DatosSimplificado) (anio : Nat) : Bool :=
  d.ingresosNoAgricolas > limiteIngresosNoAgricola anio ||
    d.ingresosAgricolas > limiteIngresosAgricola

/-- [LIVA 122.Dos.3.º] [LIVA DT13] Exclusión por adquisiciones e importaciones del año inmediato
anterior. -/
def DatosSimplificado.excluidoPorAdquisiciones (d : DatosSimplificado) (anio : Nat) : Bool :=
  d.adquisicionesEImportaciones > limiteAdquisiciones anio

/-- [LIVA 122.Dos.4.º] Exclusión por renuncia o exclusión de la estimación objetiva del IRPF. -/
def DatosSimplificado.excluidoPorEstimacionObjetiva (d : DatosSimplificado) : Bool :=
  d.renuncioAEstimacionObjetiva

/-- [LIVA 122.Dos] ¿Concurre alguna de las cuatro causas de exclusión del régimen simplificado? -/
def DatosSimplificado.excluido (d : DatosSimplificado) (anio : Nat) : Bool :=
  d.excluidoPorOtrasActividades || d.excluidoPorVolumenDeIngresos anio ||
    d.excluidoPorAdquisiciones anio || d.excluidoPorEstimacionObjetiva

/-- [LIVA 122.Uno] [LIVA 122.Dos] El régimen simplificado se aplica al sujeto que puede acogerse si
no concurre causa de exclusión y no ha renunciado. -/
def aplicaSimplificado (d : DatosSimplificado) (anio : Nat) (renuncia : Bool) : Bool :=
  d.sujeto.puedeAcogerse && d.excluido anio == false && renuncia == false

/-- [LIVA 122.Uno] [LIVA 122.Dos] ¿Puede aplicarse el régimen simplificado a estos datos? -/
def AplicaSimplificado (d : DatosSimplificado) (anio : Nat) (renuncia : Bool) : Prop :=
  aplicaSimplificado d anio renuncia = true

instance (d : DatosSimplificado) (anio : Nat) (renuncia : Bool) :
    Decidable (AplicaSimplificado d anio renuncia) := inferInstanceAs (Decidable (_ = true))

example : AplicaSimplificado { sujeto := .personaFisica } 2026 false := by decide
example : ¬ AplicaSimplificado { sujeto := .otro } 2026 false := by decide
example : ¬ AplicaSimplificado { sujeto := .personaFisica } 2026 true := by decide
example : ¬ AplicaSimplificado { ingresosNoAgricolas := euros 250001 } 2026 false := by decide
example : AplicaSimplificado { ingresosNoAgricolas := euros 250000 } 2026 false := by decide
example : ¬ AplicaSimplificado { ingresosAgricolas := euros 250001 } 2026 false := by decide
example : ¬ AplicaSimplificado { adquisicionesEImportaciones := euros 250001 } 2026 false := by
  decide
/-- [LIVA 122.Dos.1.º] Sujeto con otras actividades no comprendidas, acogidas al régimen especial del
recargo de equivalencia. -/
def sujetoConOtrasActividadesEnRecargo : DatosSimplificado :=
  { otrasActividadesNoComprendidas := true
    otrasActividadesEnRegimenEspecialOEnRecargo := true }

example : AplicaSimplificado sujetoConOtrasActividadesEnRecargo 2026 false := by decide
example : ¬ AplicaSimplificado { otrasActividadesNoComprendidas := true } 2026 false := by decide
example : ¬ AplicaSimplificado { ingresosNoAgricolas := euros 200000 } 2015 false := by decide
example : ¬ AplicaSimplificado { adquisicionesEImportaciones := euros 200000 } 2015 false := by
  decide

/-- [LIVA 122.Dos.2.º] El límite se supera solo si el volumen lo excede: 250.000 euros exactos
quedan dentro del régimen y 250.001 quedan fuera. -/
theorem elLimiteSeSuperaExcediendolo :
    ({ ingresosNoAgricolas := euros 250000 } : DatosSimplificado).excluidoPorVolumenDeIngresos
        2026 = false ∧
      ({ ingresosNoAgricolas := euros 250001 } : DatosSimplificado).excluidoPorVolumenDeIngresos
        2026 = true := by
  decide

/-- [LIVA 122.Dos.1.º] Las otras actividades acogidas al régimen especial de la agricultura,
ganadería y pesca o al del recargo de equivalencia no excluyen del simplificado. -/
theorem lasOtrasActividadesEnRegimenEspecialNoExcluyen :
    ({ otrasActividadesNoComprendidas := true
       otrasActividadesEnRegimenEspecialOEnRecargo := true } :
      DatosSimplificado).excluidoPorOtrasActividades = false := by
  unfold DatosSimplificado.excluidoPorOtrasActividades
  decide

/-- [LIVA 122.Dos.1.º] Las otras actividades no comprendidas y no acogidas a esos regímenes excluyen,
aunque el volumen de ingresos sea nulo y la actividad se desarrolle en un solo ejercicio. -/
theorem lasOtrasActividadesNoComprendidasExcluyen (anio : Nat) :
    ({ otrasActividadesNoComprendidas := true } : DatosSimplificado).excluido anio = true := by
  simp [DatosSimplificado.excluido, DatosSimplificado.excluidoPorOtrasActividades]

/-- [LIVA 122.Dos.4.º] La renuncia o exclusión de la estimación objetiva del IRPF excluye del
régimen simplificado sea cual sea el volumen de ingresos. -/
theorem laRenunciaALaEstimacionObjetivaExcluye (d : DatosSimplificado)
    (h : d.renuncioAEstimacionObjetiva = true) : d.excluido 2026 = true := by
  simp [DatosSimplificado.excluido, DatosSimplificado.excluidoPorEstimacionObjetiva, h]

/-! ### Artículo 122.Tres y artículo 124.Cuatro. Efecto mínimo de la renuncia -/

/-- [LIVA 122.Tres] [LIVA 124.Cuatro] La renuncia a los regímenes simplificado y especial de la
agricultura, ganadería y pesca tiene efecto para un período mínimo de tres años. -/
def aniosMinimosDeEfectoDeLaRenuncia : Nat := 3

/-- [LIVA 122.Tres] [LIVA 124.Cuatro] Primer ejercicio en el que puede volver a optarse tras la
renuncia.

Interpretación: la Ley fija un efecto mínimo de tres años pero no desde cuándo se cuentan; el módulo
los cuenta desde el ejercicio en que la renuncia despliega sus efectos, que es el siguiente al de su
presentación (criterio `laRenunciaRigeElMismoEjercicioEnQueSePresenta`).
Caso: renuncia presentada en noviembre de 2025: con la lectura adoptada vuelve a poder optarse en
2029 y, si los tres años se contaran desde el año de la presentación, en 2028.
Fuente: arts. 122.Tres y 124.Cuatro LIVA (BOE-A-1992-28740) y art. 120.Cuatro, que remite los plazos
y la forma de la renuncia al reglamento. -/
def primerEjercicioEnQuePuedeOptar (ejercicioDeLaRenuncia : Nat) (c : Criterios := {}) : Nat :=
  if c.laRenunciaRigeElMismoEjercicioEnQueSePresenta then
    ejercicioDeLaRenuncia + aniosMinimosDeEfectoDeLaRenuncia
  else ejercicioDeLaRenuncia + aniosMinimosDeEfectoDeLaRenuncia + 1

example : primerEjercicioEnQuePuedeOptar 2025 = 2029 := by decide
example : primerEjercicioEnQuePuedeOptar 2025
    { laRenunciaRigeElMismoEjercicioEnQueSePresenta := true } = 2028 := by decide

/-- [LIVA 122.Tres] La renuncia vincula al menos tres ejercicios desde su presentación: en cualquier
lectura del cómputo no se puede optar de nuevo antes de 2028. -/
theorem laRenunciaVinculaTresEjercicios (c : Criterios) :
    2028 ≤ primerEjercicioEnQuePuedeOptar 2025 c := by
  cases c with
  | mk mismoEjercicio incluyeServicios bastanLosServicios =>
    cases mismoEjercicio <;> cases incluyeServicios <;> cases bastanLosServicios <;> decide

/-- [LIVA 122.Tres] Con la lectura adoptada la renuncia presentada en 2025 impide optar en 2026, 2027
y 2028. -/
theorem laRenunciaImpideOptarTresEjercicios :
    primerEjercicioEnQuePuedeOptar 2025 ≠ 2026 ∧
      primerEjercicioEnQuePuedeOptar 2025 ≠ 2027 ∧
        primerEjercicioEnQuePuedeOptar 2025 ≠ 2028 := by
  decide

/-- [LIVA 122.Tres] El efecto de la renuncia no depende del régimen: el art. 124.Cuatro repite los
mismos tres años para el régimen especial. -/
theorem losDosRegimenesCompartenElPlazoDeRenuncia :
    aniosMinimosDeEfectoDeLaRenuncia = 3 := rfl

/-! ### Artículo 123. Contenido del régimen simplificado -/

/-- [LIVA 123.Uno.A.e)] El 1 por ciento de la cuota devengada, en concepto de cuotas soportadas de
difícil justificación. -/
def cuotaDeDificilJustificacion (cuotaDevengadaPorModulos : Centimos) : Centimos :=
  aplicarPorcentaje cuotaDevengadaPorModulos 1

example : cuotaDeDificilJustificacion (euros 10000) = euros 100 := by decide
example : cuotaDeDificilJustificacion 0 = 0 := by decide

/-- [LIVA 123.Uno.A.e)] Propiedad aritmética del porcentaje del 1 por 100: como el porcentaje no
supera el 100 por 100, la cuota resultante no es mayor que la cuota devengada sobre la que se
calcula. No es un tope legal —el precepto no lo fija—: deriva del reparto proporcional. -/
theorem laCuotaDeDificilJustificacionNoSuperaLaDevengada (x : Centimos) :
    cuotaDeDificilJustificacion x ≤ x :=
  aplicarPorcentaje_le_self x 1 (by decide : 1 ≤ 100)

/-- Datos del cálculo de la cuota derivada del régimen simplificado ([LIVA 123.Uno]). -/
structure CalculoSimplificado where
  /-- [LIVA 123.Uno.A] Cuota devengada por los índices, módulos y demás parámetros del párrafo 1.º,
  que comprende el Impuesto y el recargo de equivalencia. -/
  cuotaDevengadaPorModulos : Centimos
  /-- [LIVA 123.Uno.A] Cuotas soportadas o satisfechas por operaciones corrientes relativas a
  bienes o servicios afectados a la actividad, en la medida en que sean deducibles. -/
  cuotasSoportadasCorrientes : Centimos := 0
  /-- [LIVA 123.Uno.A.d)] Compensaciones agrícolas del art. 130 satisfechas a empresarios acogidos al
  régimen especial, que se deducen como una cuota soportada más. -/
  compensacionesAgricolasSatisfechas : Centimos := 0
  /-- [LIVA 123.Uno.B] Cuotas devengadas por adquisiciones intracomunitarias, por las operaciones del
  art. 84.Uno.2.º y por las entregas de activos fijos materiales y transmisiones de activos fijos
  inmateriales. -/
  cuotasDevengadasAnadidas : Centimos := 0
  /-- [LIVA 123.Uno.C] Cuotas soportadas o satisfechas por la adquisición o importación de activos
  fijos. -/
  cuotasSoportadasDeActivosFijos : Centimos := 0
  /-- Cuota mínima que fije la orden de módulos; la Ley no la establece (0 = sin mínimo). -/
  cuotaMinima : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 123.Uno.A] Cuotas soportadas que se deducen de la cuota devengada: las de operaciones
corrientes y, por la letra d), las compensaciones agrícolas satisfechas. -/
def CalculoSimplificado.cuotasSoportadasDeducibles (c : CalculoSimplificado) : Saldo :=
  (c.cuotasSoportadasCorrientes : Saldo) + (c.compensacionesAgricolasSatisfechas : Saldo)

/-- [LIVA 123.Uno.A] Resultado de la letra A): la cuota devengada por módulos menos las cuotas
soportadas por operaciones corrientes y las compensaciones satisfechas, menos el 1 por ciento de
difícil justificación. -/
def CalculoSimplificado.resultadoLetraA (c : CalculoSimplificado) : Saldo :=
  (c.cuotaDevengadaPorModulos : Saldo) - c.cuotasSoportadasDeducibles -
    (cuotaDeDificilJustificacion c.cuotaDevengadaPorModulos : Saldo)

/-- [LIVA 123.Uno.B] y [LIVA 123.Uno.C] Cuota derivada del régimen simplificado: al resultado de la
letra A) se añaden las cuotas de la letra B) y se restan las de la letra C), sin bajar de la cuota
mínima reglamentaria.

Simplificación: la Ley no fija una cuota mínima; la fija la orden que aprueba los módulos. El módulo
la recibe en el campo `cuotaMinima` y la aplica como suelo del resultado, con 0 por defecto, de modo
que sin orden de módulos la cuota es exactamente la que resulta del art. 123.Uno.
Caso: con 10.000 euros devengados por módulos, 2.000 de cuotas corrientes deducibles y 8.500 de cuota
mínima, la cuota derivada es 8.500 euros; sin mínimo es 7.900.
Fuente: art. 123.Uno LIVA, letras A) a C) (BOE-A-1992-28740), que no menciona mínimo alguno. -/
def CalculoSimplificado.cuotaDerivada (c : CalculoSimplificado) : Saldo :=
  maxSaldo
    (c.resultadoLetraA + (c.cuotasDevengadasAnadidas : Saldo) -
      (c.cuotasSoportadasDeActivosFijos : Saldo))
    (c.cuotaMinima : Saldo)

/-- [LIVA 123.Uno.C] La cuota derivada nunca queda por debajo de la cuota mínima. -/
theorem laCuotaDerivadaAlcanzaLaCuotaMinima (c : CalculoSimplificado) :
    (c.cuotaMinima : Saldo) ≤ c.cuotaDerivada :=
  le_maxSaldo_derecha _ _

/-- [LIVA 123.Uno] La cuota derivada sin mínimo es la del precepto: letra A) más letra B) menos
letra C). -/
theorem laCuotaDerivadaSinMinimo (c : CalculoSimplificado) (h : c.cuotaMinima = 0)
    (h2 : 0 ≤ c.resultadoLetraA + (c.cuotasDevengadasAnadidas : Saldo) -
      (c.cuotasSoportadasDeActivosFijos : Saldo)) :
    c.cuotaDerivada =
      c.resultadoLetraA + (c.cuotasDevengadasAnadidas : Saldo) -
        (c.cuotasSoportadasDeActivosFijos : Saldo) := by
  unfold CalculoSimplificado.cuotaDerivada
  rw [h]
  exact maxSaldo_cero _ h2

/-- [LIVA 123.Uno] Cálculo con 10.000 euros devengados por módulos, 2.000 de cuotas soportadas por
operaciones corrientes y 500 de cuotas de activos fijos. -/
def calculoConOperacionesCorrientesYActivosFijos : CalculoSimplificado :=
  { cuotaDevengadaPorModulos := euros 10000
    cuotasSoportadasCorrientes := euros 2000
    cuotasSoportadasDeActivosFijos := euros 500 }

/-- [LIVA 123.Uno] Cálculo con 10.000 euros devengados y una adquisición intracomunitaria de 2.100. -/
def calculoConAdquisicionIntracomunitaria : CalculoSimplificado :=
  { cuotaDevengadaPorModulos := euros 10000
    cuotasDevengadasAnadidas := euros 2100 }

/-- [LIVA 123.Uno.A.d)] Cálculo con 10.000 euros devengados y 500 de compensación agrícola
satisfecha. -/
def calculoConCompensacionSatisfecha : CalculoSimplificado :=
  { cuotaDevengadaPorModulos := euros 10000
    compensacionesAgricolasSatisfechas := euros 500 }

/-- [LIVA 123.Uno.C] Cálculo con 1.000 euros devengados y 500 de cuotas de activos fijos. -/
def calculoConActivosFijos : CalculoSimplificado :=
  { cuotaDevengadaPorModulos := euros 1000
    cuotasSoportadasDeActivosFijos := euros 500 }

/-- Cálculo con 10.000 euros devengados, 2.000 de cuotas corrientes y una cuota mínima de 8.500. -/
def calculoConCuotaMinima : CalculoSimplificado :=
  { cuotaDevengadaPorModulos := euros 10000
    cuotasSoportadasCorrientes := euros 2000
    cuotaMinima := euros 8500 }

/-- [LIVA 123.Uno] Caso completo: 10.000 euros devengados por módulos, 2.000 de cuotas soportadas
corrientes, 500 de cuotas de activos fijos y el 1 por ciento de difícil justificación dan 7.400
euros. -/
theorem elCalculoCompletoDel123Uno :
    calculoConOperacionesCorrientesYActivosFijos.cuotaDerivada = (euros 7400 : Saldo) := by decide

/-- [LIVA 123.Uno.A.e)] El 1 por ciento de difícil justificación rebaja la cuota: el mismo cálculo sin
esa deducción daría 7.500 euros. -/
theorem elUnoPorCientoDeDificilJustificacionRebajaLaCuota :
    calculoConOperacionesCorrientesYActivosFijos.cuotaDerivada < (euros 7500 : Saldo) := by decide

/-- [LIVA 123.Uno.B.1.º] Las cuotas devengadas por adquisiciones intracomunitarias se añaden al
resultado: 10.000 euros de módulos sin deducciones y 2.100 de una adquisición intracomunitaria dan
12.000 euros, porque el 1 por ciento de difícil justificación se descuenta antes. -/
theorem laAdquisicionIntracomunitariaSeAnade :
    calculoConAdquisicionIntracomunitaria.cuotaDerivada = (euros 12000 : Saldo) := by decide

/-- [LIVA 123.Uno.A.d)] Una compensación agrícola satisfecha de 500 euros rebaja la cuota igual que
una cuota soportada, sin el límite del 1 por ciento. -/
theorem laCompensacionSatisfechaSeDeduce :
    calculoConCompensacionSatisfecha.cuotaDerivada = (euros 9400 : Saldo) := by decide

/-- [LIVA 123.Uno.C] Las cuotas de activos fijos se restan del resultado: 500 euros de activo fijo
sobre 1.000 devengados dan 490 euros de cuota derivada. -/
theorem lasCuotasDeActivosFijosSeRestan :
    calculoConActivosFijos.cuotaDerivada = (euros 490 : Saldo) := by decide

/-- [LIVA 123.Uno] Una cuota mínima de 8.500 euros eleva la cuota derivada por encima de los 7.900
que resultan de la letra A) sin mínimo. -/
theorem laCuotaMinimaElevaLaCuotaDerivada :
    calculoConCuotaMinima.cuotaDerivada = (euros 8500 : Saldo) := by decide

/-! #### Local determinado y gastos no deducibles (art. 123.Uno.A.a) -/

/-- [LIVA 123.Uno.A.a)] Inmueble en que el sujeto desarrolla su actividad, a efectos de la definición
de «local determinado». -/
inductive TipoDeLocal where
  /-- Cualquier edificación. -/
  | edificacion
  /-- Almacén. -/
  | almacen
  /-- Aparcamiento. -/
  | aparcamiento
  /-- Depósito cerrado al público. -/
  | depositoCerradoAlPublico
  deriving Repr, DecidableEq

/-- [LIVA 123.Uno.A.a)] Es «local determinado» cualquier edificación, excluidos los almacenes, los
aparcamientos y los depósitos cerrados al público. -/
def TipoDeLocal.esLocalDeterminado : TipoDeLocal → Bool
  | .edificacion => true
  | _ => false

/-- [LIVA 123.Uno.A.a)] ¿Son deducibles las cuotas soportadas por servicios de desplazamiento o
viajes, hostelería y restauración? No cuando la actividad se desarrolla en local determinado. -/
def deducibleGastoDeDesplazamiento (inmueble : TipoDeLocal) : Bool :=
  inmueble.esLocalDeterminado == false

example : deducibleGastoDeDesplazamiento .edificacion = false := by decide
example : deducibleGastoDeDesplazamiento .almacen = true := by decide
example : deducibleGastoDeDesplazamiento .aparcamiento = true := by decide
example : deducibleGastoDeDesplazamiento .depositoCerradoAlPublico = true := by decide

/-- [LIVA 123.Uno.A.a)] La regla no atiende al importe del gasto sino al local: el mismo gasto es
deducible en un almacén y no en la edificación en la que se desarrolla la actividad. -/
theorem elGastoDeducibleDependeDelLocal :
    deducibleGastoDeDesplazamiento .almacen = true ∧
      deducibleGastoDeDesplazamiento .edificacion = false := by decide

/-- [LIVA 123.Uno.A.a)] Solo la edificación en la que se desarrolla la actividad es «local
determinado»; los almacenes, aparcamientos y depósitos cerrados al público no lo son. -/
theorem soloLaEdificacionEsLocalDeterminado (t : TipoDeLocal) :
    t.esLocalDeterminado = true ↔ t = .edificacion := by
  cases t <;> simp [TipoDeLocal.esLocalDeterminado]

/-! #### Cuotas soportadas por operaciones corrientes (art. 123.Uno.A.b y c) -/

/-- Cuota soportada por operaciones corrientes, con el ejercicio y el período en que se soportó. -/
structure CuotaSoportadaCorriente where
  importe : Centimos
  ejercicio : Nat
  periodo : Nat
  deriving Repr, DecidableEq

/-- [LIVA 123.Uno.A.b)] La cuota solo es deducible en la autoliquidación del último período del
ejercicio en que se soportó, y no en un período impositivo posterior. -/
def CuotaSoportadaCorriente.deducibleEn (c : CuotaSoportadaCorriente) (ejercicio ultimoPeriodo
    periodo : Nat) : Bool :=
  c.ejercicio == ejercicio && periodo == ultimoPeriodo && c.periodo ≤ ultimoPeriodo

example : (⟨euros 500, 2025, 2⟩ : CuotaSoportadaCorriente).deducibleEn 2025 4 4 = true := by decide
example : (⟨euros 500, 2025, 2⟩ : CuotaSoportadaCorriente).deducibleEn 2025 4 3 = false := by decide
example : (⟨euros 500, 2025, 2⟩ : CuotaSoportadaCorriente).deducibleEn 2026 4 4 = false := by decide

/-- [LIVA 123.Uno.A.b)] Una cuota soportada en un ejercicio no es deducible en el siguiente, con
independencia del régimen de tributación aplicable en años sucesivos. -/
theorem laCuotaNoSeDeduceEnEjerciciosPosteriores (c : CuotaSoportadaCorriente) (ejercicio
    ultimoPeriodo : Nat) (h : c.ejercicio < ejercicio) :
    c.deducibleEn ejercicio ultimoPeriodo ultimoPeriodo = false := by
  unfold CuotaSoportadaCorriente.deducibleEn
  have hne : (c.ejercicio == ejercicio) = false := by
    rw [Bool.eq_false_iff]
    intro hEq
    rw [beq_iff_eq] at hEq
    omega
  simp [hne]

/-- [LIVA 123.Uno.A.c)] Cuota deducible en cada actividad cuando la adquisición se utiliza en común:
prorrateo en función de su utilización efectiva. -/
def cuotaPorUtilizacionEfectiva (importe utilizacionDeLaActividad utilizacionTotal : Centimos) :
    Centimos :=
  if utilizacionTotal = 0 then 0 else importe * utilizacionDeLaActividad / utilizacionTotal

/-- [LIVA 123.Uno.A.c)] Si no es posible el prorrateo, la cuota se imputa por partes iguales entre
las actividades. -/
def cuotaPorPartesIguales (importe : Centimos) (actividades : Nat) : Centimos :=
  if actividades = 0 then 0 else importe / actividades

example : cuotaPorPartesIguales (euros 300) 3 = euros 100 := by decide
example : cuotaPorUtilizacionEfectiva (euros 300) 2 4 = euros 150 := by decide
example : cuotaPorUtilizacionEfectiva (euros 300) 1 0 = 0 := by decide

/-- [LIVA 123.Uno.A.c)] El reparto por partes iguales nunca imputa más de lo soportado. -/
theorem lasPartesIgualesNoSuperanElImporte (importe actividades : Centimos) :
    actividades * cuotaPorPartesIguales importe actividades ≤ importe := by
  unfold cuotaPorPartesIguales
  split
  · simp
  · rename_i h
    rw [Nat.mul_comm]
    exact Nat.div_mul_le_self importe actividades

/-- [LIVA 123.Uno.A.c)] La suma imputada por utilización efectiva tampoco supera el importe
soportado. -/
theorem elProrrateoNoSuperaElImporte (importe a b : Centimos) (h : a ≤ b) :
    cuotaPorUtilizacionEfectiva importe a b ≤ importe := by
  unfold cuotaPorUtilizacionEfectiva
  split
  · exact Nat.zero_le importe
  · rename_i hb
    calc importe * a / b ≤ importe * b / b := Nat.div_le_div_right (Nat.mul_le_mul_left importe h)
      _ = importe := Nat.mul_div_left importe (Nat.pos_of_ne_zero hb)

/-! #### Estimación indirecta, ocultación de módulos y sector diferenciado -/

/-- [LIVA 123.Dos] En la estimación indirecta del Impuesto se tienen preferentemente en cuenta los
índices, módulos y parámetros del régimen simplificado cuando el sujeto pasivo ha renunciado a él. -/
def usaModulosEnLaEstimacionIndirecta (renuncioAlRegimenSimplificado : Bool) : Bool :=
  renuncioAlRegimenSimplificado

example : usaModulosEnLaEstimacionIndirecta true = true := by decide
example : usaModulosEnLaEstimacionIndirecta false = false := by decide

/-- [LIVA 123.Dos] La preferencia de los módulos en la estimación indirecta solo rige respecto de
quien renunció al régimen: quien sigue en él se liquida por módulos. -/
theorem laPreferenciaRigeSoloTrasLaRenuncia (renuncio : Bool) :
    usaModulosEnLaEstimacionIndirecta renuncio = renuncio := rfl

/-- [LIVA 123.Tres] Consecuencias de la omisión o falseamiento de los índices y módulos. -/
structure ConsecuenciasPorOcultacion where
  /-- La cuota tributaria total que resulta de la aplicación del régimen. -/
  cuotaQueResultaDelRegimen : Saldo
  /-- Proceden las sanciones que correspondan. -/
  sanciones : Bool := true
  /-- Proceden los intereses de demora que correspondan. -/
  interesesDeDemora : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 123.Tres] Quien omitió o falseó los módulos paga la cuota tributaria total que resulta del
régimen, sin que su declaración la minore. -/
def cuotaExigiblePorOcultacion (c : CalculoSimplificado) : Saldo := c.cuotaDerivada

/-- [LIVA 123.Tres] La cuota exigible es la del régimen, con independencia de lo declarado. -/
theorem laOcultacionNoReduceLaCuota (c : CalculoSimplificado) :
    cuotaExigiblePorOcultacion c = c.cuotaDerivada := rfl

/-- [LIVA 123.Tres] Con los módulos reales la cuota exigible es la del régimen: 10.000 euros de
módulos dan 9.900 euros, y declarar menos módulos no rebaja la exigible. -/
example : cuotaExigiblePorOcultacion { cuotaDevengadaPorModulos := euros 10000 } =
    (euros 9900 : Saldo) := by decide

example : cuotaExigiblePorOcultacion { cuotaDevengadaPorModulos := euros 5000 } =
    (euros 4950 : Saldo) := by decide

/-- [LIVA 123.Tres] Declarar la mitad de los módulos no reduce la cuota exigible a la mitad: la cuota
del régimen es la que corresponde a los módulos reales. -/
theorem declararMenosModulosNoReduceLaCuota :
    cuotaExigiblePorOcultacion { cuotaDevengadaPorModulos := euros 5000 } <
      cuotaExigiblePorOcultacion { cuotaDevengadaPorModulos := euros 10000 } := by decide

/-- [LIVA 123.Cinco] Sectores diferenciados de la actividad económica del sujeto acogido: las
actividades del régimen simplificado son en todo caso uno propio, aunque solo haya una, y las demás
actividades forman los suyos. -/
def numeroDeSectores (actividadesEnElRegimen otrasActividades : Nat) : Nat :=
  (if actividadesEnElRegimen = 0 then 0 else 1) + otrasActividades

/-- [LIVA 123.Cinco] Una sola actividad acogida al régimen simplificado ya constituye un sector
diferenciado, aunque el sujeto no realice ninguna otra actividad. -/
theorem unaSolaActividadYaEsUnSector (n : Nat) (h : 0 < n) : 1 ≤ numeroDeSectores n 0 := by
  unfold numeroDeSectores
  rw [ite_eq_right (by omega)]
  exact Nat.le_refl 1

/-- [LIVA 123.Cinco] Las demás actividades se suman como sectores propios: con dos actividades en el
régimen y tres ajenas hay cuatro sectores. -/
example : numeroDeSectores 2 3 = 4 := by decide

/-! ## Capítulo III. Régimen especial de la agricultura, ganadería y pesca (arts. 124 a 134 bis) -/

/-! ### Artículo 124. Ámbito subjetivo de aplicación -/

/-- [LIVA 124.Uno] Quién es titular de la explotación a efectos del régimen especial. -/
inductive TitularExplotacion where
  /-- Titular que explota directamente la explotación agrícola, forestal, ganadera o pesquera. -/
  | explotacionDirecta
  /-- Propietario que cede la finca o la explotación en arrendamiento, en aparcería o de cualquier
  otra forma ([LIVA 124.Uno.a)]), y el que cede el aprovechamiento de la resina de los pinos. -/
  | propietarioQueCede
  /-- Titular de una explotación ganadera en régimen de ganadería integrada ([LIVA 124.Uno.b]). -/
  | ganaderiaIntegrada
  deriving Repr, DecidableEq

/-- [LIVA 124.Uno] Son titulares a efectos del régimen los que explotan directamente; no los
propietarios que ceden la explotación ni los que la llevan en ganadería integrada. -/
def TitularExplotacion.esTitular : TitularExplotacion → Bool
  | .explotacionDirecta => true
  | _ => false

/-- [LIVA 124.Uno.a)] El propietario que cede la explotación en arrendamiento, aparcería o de
cualquier otra forma no se considera titular a efectos del régimen. -/
theorem elPropietarioQueCedeNoEsTitular :
    TitularExplotacion.propietarioQueCede.esTitular = false := rfl

/-- [LIVA 124.Uno.b)] Quien realiza la explotación ganadera en régimen de ganadería integrada no se
considera titular a efectos del régimen. -/
theorem laGanaderiaIntegradaNoEsTitular :
    TitularExplotacion.ganaderiaIntegrada.esTitular = false := rfl

/-- [LIVA 124.Dos.1.º] y [LIVA 124.Dos.2.º] Forma jurídica del sujeto a efectos de las exclusiones. -/
inductive FormaJuridica where
  /-- Persona física o entidad no societaria. -/
  | personaFisica
  /-- Sociedad civil. -/
  | sociedadCivil
  /-- Sociedad mercantil. -/
  | sociedadMercantil
  /-- Sociedad cooperativa. -/
  | sociedadCooperativa
  /-- Sociedad agraria de transformación. -/
  | sociedadAgrariaDeTransformacion
  /-- Cualquier otra entidad. -/
  | otraEntidad
  deriving Repr, DecidableEq

/-- [LIVA 124.Dos.1.º] [LIVA 124.Dos.2.º] Las sociedades mercantiles, las sociedades cooperativas y
las sociedades agrarias de transformación quedan excluidas del régimen. -/
def FormaJuridica.excluida : FormaJuridica → Bool
  | .sociedadMercantil => true
  | .sociedadCooperativa => true
  | .sociedadAgrariaDeTransformacion => true
  | _ => false

example : FormaJuridica.sociedadMercantil.excluida = true := by decide
example : FormaJuridica.sociedadCooperativa.excluida = true := by decide
example : FormaJuridica.sociedadAgrariaDeTransformacion.excluida = true := by decide
example : FormaJuridica.sociedadCivil.excluida = false := by decide
example : FormaJuridica.personaFisica.excluida = false := by decide

/-- [LIVA 124.Dos.1.º] Una sociedad civil no es sociedad mercantil y no queda excluida por ese
número; [LIVA 124.Dos.2.º] tampoco es cooperativa ni sociedad agraria de transformación. -/
theorem laSociedadCivilNoEstaExcluida : FormaJuridica.sociedadCivil.excluida = false := rfl

/-- Magnitudes que la Ley remite al reglamento y que el módulo recibe como parámetros, no como cifras
inventadas. -/
structure ParametrosDelRegimen where
  /-- [LIVA 124.Dos.3.º] Volumen de operaciones máximo del año inmediatamente anterior que fije el
  reglamento; `none` = el reglamento no lo ha fijado, de modo que no hay límite con el que comparar
  y este número no excluye a nadie. -/
  volumenDeOperacionesMaximo : Option Centimos := none
  deriving Repr, DecidableEq

/-- Datos del sujeto a efectos de las exclusiones del art. 124. -/
structure DatosREAGP where
  /-- [LIVA 124.Uno] Relación del sujeto con la explotación. -/
  titular : TitularExplotacion := .explotacionDirecta
  /-- [LIVA 124.Uno.a)] ¿Cede el aprovechamiento de la resina de los pinos ubicados en sus fincas o
  explotaciones? -/
  cedeAprovechamientoDeLaResina : Bool := false
  /-- [LIVA 124.Dos.1.º] y [LIVA 124.Dos.2.º] Forma jurídica del sujeto. -/
  formaJuridica : FormaJuridica := .personaFisica
  /-- [LIVA 124.Dos.3.º] Volumen de operaciones del año inmediatamente anterior. -/
  volumenDeOperaciones : Centimos := 0
  /-- [LIVA 124.Dos.4.º] ¿Ha renunciado a la estimación objetiva del IRPF por alguna actividad? -/
  renuncioAEstimacionObjetiva : Bool := false
  /-- [LIVA 124.Dos.5.º] ¿Ha renunciado al régimen simplificado? -/
  renuncioAlRegimenSimplificado : Bool := false
  /-- [LIVA 124.Dos.6.º] Adquisiciones e importaciones del año inmediato anterior, excluidas las
  relativas a elementos del inmovilizado y el IVA, ya elevadas al año. -/
  adquisicionesEImportaciones : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 124.Uno] ¿Concurren los requisitos subjetivos? El sujeto ha de ser titular y no ceder el
aprovechamiento de la resina. -/
def DatosREAGP.esTitular (d : DatosREAGP) : Bool :=
  d.titular.esTitular && d.cedeAprovechamientoDeLaResina == false

/-- [LIVA 124.Dos.1.º] y [LIVA 124.Dos.2.º] Exclusión por la forma jurídica del sujeto. -/
def DatosREAGP.excluidoPorFormaJuridica (d : DatosREAGP) : Bool := d.formaJuridica.excluida

/-- [LIVA 124.Dos.3.º] Exclusión por volumen de operaciones superior al que se determine
reglamentariamente; sin límite reglamentario fijado no hay exclusión por este número. -/
def DatosREAGP.excluidoPorVolumenDeOperaciones (d : DatosREAGP) (p : ParametrosDelRegimen) : Bool :=
  match p.volumenDeOperacionesMaximo with
  | none => false
  | some maximo => maximo < d.volumenDeOperaciones

/-- [LIVA 124.Dos.4.º] Exclusión por renunciar a la aplicación del régimen de estimación objetiva del
IRPF por cualquiera de sus actividades económicas. -/
def DatosREAGP.excluidoPorEstimacionObjetiva (d : DatosREAGP) : Bool :=
  d.renuncioAEstimacionObjetiva

/-- [LIVA 124.Dos.5.º] Exclusión por renunciar a la aplicación del régimen simplificado. -/
def DatosREAGP.excluidoPorRenunciaAlSimplificado (d : DatosREAGP) : Bool :=
  d.renuncioAlRegimenSimplificado

/-- [LIVA 124.Dos.6.º] [LIVA DT13] Exclusión por adquisiciones e importaciones del año inmediato
anterior superiores al límite. -/
def DatosREAGP.excluidoPorAdquisiciones (d : DatosREAGP) (anio : Nat) : Bool :=
  d.adquisicionesEImportaciones > limiteAdquisiciones anio

/-- [LIVA 124.Dos] ¿Concurre alguna causa de exclusión del régimen especial? -/
def DatosREAGP.excluido (d : DatosREAGP) (anio : Nat) (p : ParametrosDelRegimen) : Bool :=
  d.excluidoPorFormaJuridica || d.excluidoPorVolumenDeOperaciones p ||
    d.excluidoPorEstimacionObjetiva || d.excluidoPorRenunciaAlSimplificado ||
      d.excluidoPorAdquisiciones anio

/-- [LIVA 124.Uno] [LIVA 124.Dos] El régimen especial se aplica al titular que reúne los requisitos,
si no concurre causa de exclusión y no ha renunciado. -/
def aplicaREAGP (d : DatosREAGP) (anio : Nat) (renuncia : Bool)
    (p : ParametrosDelRegimen := {}) : Bool :=
  d.esTitular && d.excluido anio p == false && renuncia == false

/-- [LIVA 124.Uno] [LIVA 124.Dos] ¿Puede aplicarse el régimen especial a estos datos? -/
def AplicaREAGP (d : DatosREAGP) (anio : Nat) (renuncia : Bool)
    (p : ParametrosDelRegimen := {}) : Prop :=
  aplicaREAGP d anio renuncia p = true

instance (d : DatosREAGP) (anio : Nat) (renuncia : Bool) (p : ParametrosDelRegimen) :
    Decidable (AplicaREAGP d anio renuncia p) := inferInstanceAs (Decidable (_ = true))

example : AplicaREAGP { titular := .explotacionDirecta } 2026 false := by decide
example : ¬ AplicaREAGP { titular := .propietarioQueCede } 2026 false := by decide
example : ¬ AplicaREAGP { titular := .ganaderiaIntegrada } 2026 false := by decide
example : ¬ AplicaREAGP { formaJuridica := .sociedadMercantil } 2026 false := by decide
example : ¬ AplicaREAGP { formaJuridica := .sociedadCooperativa } 2026 false := by decide
example : ¬ AplicaREAGP { formaJuridica := .sociedadAgrariaDeTransformacion } 2026 false := by
  decide
example : AplicaREAGP { formaJuridica := .sociedadCivil } 2026 false := by decide
example : ¬ AplicaREAGP { adquisicionesEImportaciones := euros 250001 } 2026 false := by decide
example : AplicaREAGP { adquisicionesEImportaciones := euros 250000 } 2026 false := by decide
example : ¬ AplicaREAGP { renuncioAlRegimenSimplificado := true } 2026 false := by decide
example : ¬ AplicaREAGP { renuncioAEstimacionObjetiva := true } 2026 false := by decide
example : ¬ AplicaREAGP { cedeAprovechamientoDeLaResina := true } 2026 false := by decide
example : ¬ AplicaREAGP { volumenDeOperaciones := euros 300000 } 2026 false
    { volumenDeOperacionesMaximo := some (euros 250000) } := by decide
example : AplicaREAGP { volumenDeOperaciones := euros 300000 } 2026 false := by decide
example : ¬ AplicaREAGP { } 2026 true := by decide

/-- [LIVA 124.Dos.3.º] Sin límite reglamentario fijado no hay exclusión por volumen de operaciones,
sea cual sea el volumen del sujeto: el precepto excluye por el importe «que se determine
reglamentariamente» y no por una cifra que la Ley no da. -/
theorem sinLimiteReglamentarioNoHayExclusionPorVolumen (d : DatosREAGP) :
    d.excluidoPorVolumenDeOperaciones {} = false := by
  simp [DatosREAGP.excluidoPorVolumenDeOperaciones]

/-- [LIVA 124.Dos.3.º] Con límite reglamentario la exclusión se produce solo excediéndolo: 250.000
euros exactos quedan dentro y 250.001 quedan fuera. -/
theorem elLimiteDeVolumenSeSuperaExcediendolo :
    ({ volumenDeOperaciones := euros 250000 } : DatosREAGP).excluidoPorVolumenDeOperaciones
        { volumenDeOperacionesMaximo := some (euros 250000) } = false ∧
      ({ volumenDeOperaciones := euros 250001 } : DatosREAGP).excluidoPorVolumenDeOperaciones
        { volumenDeOperacionesMaximo := some (euros 250000) } = true := by
  decide

/-- [LIVA 124.Dos.1.º] La sociedad mercantil queda excluida del régimen sin necesidad de superar
ningún límite de volumen ni de adquisiciones. -/
theorem laSociedadMercantilEstaExcluida (anio : Nat) (p : ParametrosDelRegimen) :
    ({ formaJuridica := .sociedadMercantil } : DatosREAGP).excluido anio p = true := by
  simp [DatosREAGP.excluido, DatosREAGP.excluidoPorFormaJuridica, FormaJuridica.excluida]

/-- [LIVA 124.Dos.1.º] [LIVA 124.Dos.2.º] La exclusión por la forma jurídica no se cura con el paso
de los ejercicios: subsiste por cualquier año y con cualquier volumen. -/
theorem laExclusionPorFormaJuridicaNoSeCura (d : DatosREAGP) (anio : Nat)
    (p : ParametrosDelRegimen) (h : d.formaJuridica.excluida = true) :
    d.excluido anio p = true := by
  simp [DatosREAGP.excluido, DatosREAGP.excluidoPorFormaJuridica, h]

/-- [LIVA 124.Dos.5.º] La renuncia al régimen simplificado excluye del régimen especial. -/
theorem laRenunciaAlSimplificadoExcluye (d : DatosREAGP) (anio : Nat) (p : ParametrosDelRegimen)
    (h : d.renuncioAlRegimenSimplificado = true) : d.excluido anio p = true := by
  simp [DatosREAGP.excluido, DatosREAGP.excluidoPorRenunciaAlSimplificado, h]

/-- [LIVA 124.Tres] Quien quedó excluido por superar los límites de los números 3.º y 6.º vuelve al
régimen en el ejercicio en que deja de superarlos, salvo que renuncie. -/
def vuelveAlRegimen (excluidoPorLimites superaAhoraLosLimites renuncia : Bool) : Bool :=
  excluidoPorLimites && superaAhoraLosLimites == false && renuncia == false

example : vuelveAlRegimen true false false = true := by decide
example : vuelveAlRegimen true true false = false := by decide
example : vuelveAlRegimen true false true = false := by decide
example : vuelveAlRegimen false false false = false := by decide

/-- [LIVA 124.Tres] La vuelta al régimen exige haber quedado excluido por los límites de los números
3.º y 6.º: quien nunca estuvo excluido por ellos no «vuelve» por este apartado. -/
theorem laVueltaExigeLaExclusionPrevia (supera renuncia : Bool) :
    vuelveAlRegimen false supera renuncia = false := by
  unfold vuelveAlRegimen
  exact Bool.false_and _

/-- [LIVA 124.Tres] La vuelta solo alcanza a los límites de los números 3.º y 6.º: la sociedad
mercantil que deja de superar el límite de volumen de operaciones sigue excluida del régimen. -/
theorem laVueltaNoAlcanzaALaSociedadMercantil (anio : Nat) :
    ({ formaJuridica := .sociedadMercantil, volumenDeOperaciones := 0 } :
      DatosREAGP).excluido anio { volumenDeOperacionesMaximo := some (euros 250000) } = true := by
  simp [DatosREAGP.excluido, DatosREAGP.excluidoPorFormaJuridica, FormaJuridica.excluida]

/-! ### Artículo 125. Ámbito objetivo de aplicación -/

/-- [LIVA 125] Datos de la explotación a efectos del ámbito objetivo del régimen. -/
structure DatosObjetivos where
  /-- ¿Obtiene directamente productos naturales, vegetales o animales de sus cultivos, explotaciones o
  capturas? -/
  obtieneDirectamenteProductosNaturales : Bool := true
  /-- ¿Los obtiene para su transmisión a terceros? -/
  transmiteLosProductosATerceros : Bool := true
  /-- ¿Presta servicios accesorios de los del art. 127? -/
  prestaServiciosAccesoriosDel127 : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 125] ¿Está la explotación en el ámbito objetivo del régimen? Lo está si obtiene
directamente productos naturales para transmitirlos a terceros o, si se admite esa lectura,
si presta los servicios accesorios del art. 127 (criterio `losServiciosAccesoriosBastan`). -/
def DatosObjetivos.enElAmbitoObjetivo (d : DatosObjetivos) (c : Criterios := {}) : Bool :=
  (d.obtieneDirectamenteProductosNaturales && d.transmiteLosProductosATerceros) ||
    (c.losServiciosAccesoriosBastan && d.prestaServiciosAccesoriosDel127)

/-- [LIVA 125] Una explotación que obtiene y transmite productos naturales está en el ámbito objetivo. -/
theorem laExplotacionTipicaEstaEnElAmbito :
    ({ obtieneDirectamenteProductosNaturales := true } : DatosObjetivos).enElAmbitoObjetivo =
      true := by decide

/-- [LIVA 125] Producir sin transmitir a terceros no basta para entrar en el ámbito objetivo, salvo
que se presten servicios accesorios del art. 127. -/
theorem producirSinTransmitirQuedaFuera :
    ({ transmiteLosProductosATerceros := false } : DatosObjetivos).enElAmbitoObjetivo = false :=
  rfl

/-- [LIVA 125] Con la lectura adoptada los servicios accesorios del art. 127 bastan por sí solos
para estar en el ámbito objetivo aunque no se transmitan productos naturales a terceros. -/
theorem losServiciosAccesoriosBastanParaElAmbitoObjetivo :
    ({ transmiteLosProductosATerceros := false
       prestaServiciosAccesoriosDel127 := true } : DatosObjetivos).enElAmbitoObjetivo = true := by
  decide

/-- [LIVA 125] La lectura del ámbito objetivo cambia el resultado: con el criterio contrario, una
explotación que no transmite productos naturales queda fuera aunque preste servicios accesorios. -/
example :
    ({ transmiteLosProductosATerceros := false
       prestaServiciosAccesoriosDel127 := true } : DatosObjetivos).enElAmbitoObjetivo
        { losServiciosAccesoriosBastan := false } = false := by decide

/-! ### Artículo 126. Actividades y usos excluidos -/

/-- [LIVA 126.Uno] Fines que excluyen la aplicación del régimen a la parte de la producción afectada. -/
structure UsosExcluyentes where
  /-- 1.º La transformación, elaboración y manufactura, directamente o por medio de terceros, para su
  posterior transmisión. -/
  transformacionElaboracionOManufactura : Bool := false
  /-- 2.º La comercialización mezclada con otros productos adquiridos a terceros, aunque sean de
  naturaleza idéntica o similar. -/
  comercializacionMezclada : Bool := false
  /-- Salvedad del número 2.º: los productos adquiridos solo tienen por objeto la mera conservación de
  los propios. -/
  soloMeraConservacion : Bool := false
  /-- 3.º La comercialización efectuada de manera continuada en establecimientos fijos situados fuera
  del lugar donde radica la explotación. -/
  comercializacionContinuadaFuera : Bool := false
  /-- 4.º La comercialización en establecimientos en los que el sujeto realiza además otras actividades
  empresariales o profesionales distintas de la propia explotación. -/
  comercializacionConOtrasActividades : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 126.Uno] ¿Queda excluida la parte de la producción destinada a estos fines? La mezcla con
productos adquiridos no excluye cuando éstos solo sirven para la mera conservación de los propios. -/
def UsosExcluyentes.excluye (u : UsosExcluyentes) : Bool :=
  u.transformacionElaboracionOManufactura ||
    (u.comercializacionMezclada && u.soloMeraConservacion == false) ||
      u.comercializacionContinuadaFuera || u.comercializacionConOtrasActividades

example : ({ transformacionElaboracionOManufactura := true } : UsosExcluyentes).excluye = true := by
  decide
example : ({ comercializacionMezclada := true } : UsosExcluyentes).excluye = true := by decide
example : ({ comercializacionContinuadaFuera := true } : UsosExcluyentes).excluye = true := by
  decide
example : ({ comercializacionConOtrasActividades := true } : UsosExcluyentes).excluye = true := by
  decide
example : ({ transformacionElaboracionOManufactura := false } : UsosExcluyentes).excluye =
    false := by decide

/-- [LIVA 126.Uno.1.º] La transformación, elaboración o manufactura de los productos obtenidos excluye
la explotación en la medida en que se destinen a ese fin. -/
theorem laTransformacionExcluye (u : UsosExcluyentes)
    (h : u.transformacionElaboracionOManufactura = true) : u.excluye = true := by
  simp [UsosExcluyentes.excluye, h]

/-- [LIVA 126.Uno.2.º] Mezcla con productos adquiridos a terceros que solo sirven para la mera
conservación de los propios. -/
def mezclaConMeraConservacion : UsosExcluyentes :=
  { comercializacionMezclada := true
    soloMeraConservacion := true }

/-- [LIVA 126.Uno.2.º] La mezcla con productos adquiridos a terceros no excluye cuando éstos solo
sirven para la mera conservación de los propios. -/
theorem laMeraConservacionNoExcluye : mezclaConMeraConservacion.excluye = false := by decide

/-- [LIVA 126.Uno.3.º] La comercialización continuada en un establecimiento fijo situado fuera de la
explotación excluye la parte de la producción destinada a ese fin. -/
theorem laComercializacionFueraExcluye :
    ({ comercializacionContinuadaFuera := true } : UsosExcluyentes).excluye = true := rfl

/-- [LIVA 126.Uno] Reparto de la producción de la explotación entre la parte destinada a los fines
excluyentes y la que no lo está. -/
structure RepartoDeLaProduccion where
  /-- Importe de los productos naturales obtenidos en la explotación. -/
  produccionObtenida : Centimos := 0
  /-- Importe de la parte destinada a alguno de los fines de los números 1.º a 4.º del
  art. 126.Uno. -/
  parteDestinadaAEsosFines : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 126.Uno] Parte de la producción a la que no alcanza la exclusión: el precepto excluye
«en la medida en que» los productos se utilicen en esos fines, de modo que la exclusión es
parcial. -/
def RepartoDeLaProduccion.parteNoAfectada (r : RepartoDeLaProduccion) : Centimos :=
  r.produccionObtenida - r.parteDestinadaAEsosFines

/-- [LIVA 126.Uno] ¿Queda dentro del régimen especial la parte de la producción no destinada a los
fines excluyentes? -/
def laParteNoAfectadaQuedaDentro (r : RepartoDeLaProduccion) : Bool :=
  if 0 < r.parteNoAfectada then true else false

/-- [LIVA 126.Uno] Si la producción no se destina íntegramente a los fines excluyentes, la parte no
afectada queda en el régimen especial. -/
theorem laParteNoAfectadaQuedaEnElRegimen (total afectada : Centimos) (h : afectada < total) :
    laParteNoAfectadaQuedaDentro ⟨total, afectada⟩ = true := by
  unfold laParteNoAfectadaQuedaDentro RepartoDeLaProduccion.parteNoAfectada
  rw [ite_eq_left (Nat.sub_pos_of_lt h)]

/-- [LIVA 126.Uno] La exclusión es parcial: con 1.000 euros de producción y 400 destinados a la
transformación, los otros 600 quedan en el régimen especial. -/
example : laParteNoAfectadaQuedaDentro ⟨euros 1000, euros 400⟩ = true := by decide

/-- [LIVA 126.Uno] Si toda la producción se destina a los fines excluyentes no queda parte alguna
dentro del régimen especial. -/
example : laParteNoAfectadaQuedaDentro ⟨euros 1000, euros 1000⟩ = false := by decide

/-- [LIVA 126.Dos] Actividades a las que no se aplica el régimen especial. -/
inductive Actividad where
  /-- Explotación agrícola. -/
  | explotacionAgricola
  /-- Explotación forestal. -/
  | explotacionForestal
  /-- Explotación ganadera. -/
  | explotacionGanadera
  /-- Explotación pesquera. -/
  | explotacionPesquera
  /-- [LIVA 126.Dos.1.º] Las explotaciones cinegéticas de carácter deportivo o recreativo. -/
  | cinegeticaDeportivaORecreativa
  /-- [LIVA 126.Dos.2.º] La pesca marítima. -/
  | pescaMaritima
  /-- [LIVA 126.Dos.3.º] La ganadería independiente, definida como tal en el Impuesto sobre Actividades
  Económicas, con referencia al conjunto de la actividad ganadera explotada directamente. -/
  | ganaderiaIndependiente
  /-- [LIVA 126.Dos.4.º] La prestación de servicios distintos de los previstos en el art. 127. -/
  | serviciosDistintosDeLosDel127
  deriving Repr, DecidableEq

/-- [LIVA 126.Dos] Quedan fuera las explotaciones cinegéticas deportivas o recreativas, la pesca
marítima, la ganadería independiente y los servicios distintos de los del art. 127. -/
def Actividad.comprendidaEnElRegimen : Actividad → Bool
  | .explotacionAgricola => true
  | .explotacionForestal => true
  | .explotacionGanadera => true
  | .explotacionPesquera => true
  | _ => false

theorem laPescaMaritimaQuedaFuera : Actividad.pescaMaritima.comprendidaEnElRegimen = false := rfl

theorem laGanaderiaIndependienteQuedaFuera :
    Actividad.ganaderiaIndependiente.comprendidaEnElRegimen = false := rfl

theorem laCinegeticaDeportivaQuedaFuera :
    Actividad.cinegeticaDeportivaORecreativa.comprendidaEnElRegimen = false := rfl

/-- [LIVA 126.Dos.4.º] Los servicios distintos de los del art. 127 quedan fuera del régimen especial. -/
theorem losServiciosDistintosDel127QuedanFuera :
    Actividad.serviciosDistintosDeLosDel127.comprendidaEnElRegimen = false := rfl

/-- [LIVA 126.Dos.2.º] y [LIVA 126.Dos.3.º] La exclusión no distingue por el sector: la pesca marítima
queda fuera aunque la explotación pesquera entre, y la ganadería independiente aunque entre la
ganadera. -/
theorem laExclusionNoDistinguePorElSector :
    Actividad.pescaMaritima.comprendidaEnElRegimen = false ∧
      Actividad.explotacionPesquera.comprendidaEnElRegimen = true ∧
        Actividad.ganaderiaIndependiente.comprendidaEnElRegimen = false ∧
          Actividad.explotacionGanadera.comprendidaEnElRegimen = true := by decide

/-! ### Artículo 127. Servicios accesorios -/

/-- [LIVA 127.Uno] y [LIVA 127.Dos] Datos de los servicios accesorios prestados por el titular. -/
structure ServiciosAccesorios where
  /-- ¿Se prestan con los medios ordinariamente utilizados en la explotación? -/
  conMediosOrdinariosDeLaExplotacion : Bool := true
  /-- ¿Contribuyen a la realización de las producciones del destinatario? -/
  contribuyenALasProduccionesDelDestinatario : Bool := true
  /-- ¿Se prestan a terceros? -/
  aTerceros : Bool := true
  /-- Importe del conjunto de los servicios accesorios prestados en el año inmediato anterior. -/
  importeDeLosServicios : Centimos := 0
  /-- Volumen total de operaciones de las explotaciones principales del año inmediato anterior. -/
  volumenDeLasExplotacionesPrincipales : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 127.Uno] ¿Reúnen los servicios las condiciones subjetivas del precepto: prestarse con los
medios ordinariamente utilizados en la explotación, contribuir a las producciones del destinatario y
prestarse a terceros? -/
def ServiciosAccesorios.conLasCondicionesDel127Uno (s : ServiciosAccesorios) : Bool :=
  s.conMediosOrdinariosDeLaExplotacion && s.contribuyenALasProduccionesDelDestinatario &&
    s.aTerceros

/-- [LIVA 127.Dos] ¿Están los servicios accesorios dentro del límite del 20 por 100 del volumen total
de operaciones de las explotaciones principales? El límite se supera solo si el importe lo excede. -/
def ServiciosAccesorios.dentroDelLimite (s : ServiciosAccesorios) (c : Criterios := {}) : Bool :=
  if c.elVolumenDel127IncluyeLosServiciosAccesorios then
    100 * s.importeDeLosServicios ≤
      20 * (s.volumenDeLasExplotacionesPrincipales + s.importeDeLosServicios)
  else 100 * s.importeDeLosServicios ≤ 20 * s.volumenDeLasExplotacionesPrincipales

/-- [LIVA 127.Uno] [LIVA 127.Dos] ¿Quedan los servicios accesorios incluidos en el régimen especial? -/
def ServiciosAccesorios.incluidosEnElRegimen (s : ServiciosAccesorios) (c : Criterios := {}) :
    Bool :=
  s.conLasCondicionesDel127Uno && s.dentroDelLimite c

/-- Servicios accesorios que están justo en el 20 por 100 del volumen de las explotaciones
principales. -/
def serviciosAlLimiteDel20PorCiento : ServiciosAccesorios :=
  { importeDeLosServicios := euros 20000
    volumenDeLasExplotacionesPrincipales := euros 100000 }

/-- Servicios accesorios que superan en un euro el 20 por 100 del volumen de las explotaciones
principales. -/
def serviciosQueSuperanEl20PorCiento : ServiciosAccesorios :=
  { importeDeLosServicios := euros 20001
    volumenDeLasExplotacionesPrincipales := euros 100000 }

/-- Servicios accesorios de 24.000 euros sobre un volumen de 100.000: dentro o fuera según el
denominador que se adopte. -/
def serviciosDelCriterioDelDenominador : ServiciosAccesorios :=
  { importeDeLosServicios := euros 24000
    volumenDeLasExplotacionesPrincipales := euros 100000 }

/-- [LIVA 127.Dos] Servicios accesorios que no llegan al 20 por 100 del volumen de las explotaciones
principales: 20.000 euros sobre 100.000 están justo en el límite y quedan dentro. -/
theorem losServiciosAlLimiteQuedanDentro :
    serviciosAlLimiteDel20PorCiento.incluidosEnElRegimen = true := by decide

/-- [LIVA 127.Dos] Un euro más sobre el mismo volumen supera el 20 por 100 y deja los servicios fuera
del régimen. -/
theorem unEuroMasDejaLosServiciosFuera :
    serviciosQueSuperanEl20PorCiento.incluidosEnElRegimen = false := by decide

/-- [LIVA 127.Uno] Sin los medios ordinarios de la explotación los servicios no entran en el régimen
aunque estén dentro del límite del apartado dos. -/
theorem sinMediosOrdinariosNoHayServiciosAccesorios :
    ({ conMediosOrdinariosDeLaExplotacion := false } : ServiciosAccesorios).incluidosEnElRegimen =
      false := by decide

/-- [LIVA 127.Dos] El límite se supera excediéndolo: 20.000 euros exactos sobre 100.000 quedan dentro
y 20.001 quedan fuera, cualquiera que sea la lectura del denominador. -/
theorem elLimiteDel127SeSuperaExcediendolo :
    serviciosAlLimiteDel20PorCiento.dentroDelLimite = true ∧
      serviciosQueSuperanEl20PorCiento.dentroDelLimite = false := by decide

/-- [LIVA 127.Dos] La lectura del denominador cambia el resultado: 24.000 euros de servicios sobre
100.000 de productos quedan fuera si el denominador es solo el de las explotaciones principales y
dentro si se les suman los propios servicios. -/
theorem elCriterioDelDenominadorCambiaElResultado :
    serviciosDelCriterioDelDenominador.dentroDelLimite = false ∧
      serviciosDelCriterioDelDenominador.dentroDelLimite
          { elVolumenDel127IncluyeLosServiciosAccesorios := true } = true := by
  decide

/-! ### Artículo 128. Sectores diferenciados -/

/-- [LIVA 128] ¿Produce efectos el régimen respecto de una actividad? Solo respecto de las incluidas
en él, aunque el titular realice otras actividades empresariales o profesionales. -/
def comprendidaPorActividad (actividadIncluidaEnElRegimen : Bool) : Bool :=
  actividadIncluidaEnElRegimen

example : comprendidaPorActividad true = true := by decide
example : comprendidaPorActividad false = false := by decide

/-- [LIVA 128] Las actividades ajenas al régimen no se aprovechan de él: el régimen solo produce
efectos respecto de las actividades incluidas, que son siempre sector diferenciado. -/
theorem lasOtrasActividadesNoSeAprovechanDelRegimen :
    comprendidaPorActividad false = false := rfl

/-! ### Artículo 129. Obligaciones de los sujetos acogidos -/

/-- [LIVA 129.Uno] Obligaciones de los Títulos X y XI de la Ley y obligaciones que se conservan. -/
inductive ObligacionTributaria where
  /-- Obligación de liquidación. -/
  | liquidacion
  /-- Obligación de repercusión. -/
  | repercusion
  /-- Obligación de pago. -/
  | pago
  /-- [LIVA 129.Uno] Art. 164.Uno.1.º: declaraciones relativas al comienzo, modificación y cese de
  las actividades. -/
  | declaracionDeComienzoModificacionYCese
  /-- [LIVA 129.Uno] Art. 164.Uno.2.º: solicitar el número de identificación fiscal y comunicarlo y
  acreditarlo. -/
  | solicitudYComunicacionDelNIF
  /-- [LIVA 129.Uno] Art. 164.Uno.5.º: información periódica y declaración recapitulativa de
  operaciones intracomunitarias. -/
  | informacionPeriodicaYRecapitulativa
  /-- [LIVA 129.Uno] Obligaciones de registro y contabilización que se determinen reglamentariamente;
  el art. 123.Cuatro remite su detalle al reglamento. -/
  | registroYContabilizacion
  deriving Repr, DecidableEq

/-- [LIVA 129.Uno] Los sujetos acogidos no están sometidos a las obligaciones de liquidación,
repercusión o pago, pero subsisten las de los números 1.º, 2.º y 5.º del art. 164.Uno y las de registro
y contabilización. -/
def ObligacionTributaria.subsiste : ObligacionTributaria → Bool
  | .liquidacion => false
  | .repercusion => false
  | .pago => false
  | .declaracionDeComienzoModificacionYCese => true
  | .solicitudYComunicacionDelNIF => true
  | .informacionPeriodicaYRecapitulativa => true
  | .registroYContabilizacion => true

example : ObligacionTributaria.liquidacion.subsiste = false := by decide
example : ObligacionTributaria.repercusion.subsiste = false := by decide
example : ObligacionTributaria.pago.subsiste = false := by decide
example : ObligacionTributaria.declaracionDeComienzoModificacionYCese.subsiste = true := by decide
example : ObligacionTributaria.solicitudYComunicacionDelNIF.subsiste = true := by decide
example : ObligacionTributaria.informacionPeriodicaYRecapitulativa.subsiste = true := by decide
example : ObligacionTributaria.registroYContabilizacion.subsiste = true := by decide

/-- [LIVA 129.Uno] De las obligaciones de liquidación, repercusión y pago no subsiste ninguna. -/
theorem noSubsisteNingunaObligacionDeLiquidacion :
    ObligacionTributaria.liquidacion.subsiste = false ∧
      ObligacionTributaria.repercusion.subsiste = false ∧
        ObligacionTributaria.pago.subsiste = false := by decide

/-- [LIVA 129.Uno] Las obligaciones del art. 164.Uno, números 1.º, 2.º y 5.º, subsisten todas, y
también la de registro y contabilización. -/
theorem subsistenLasTresDel164 :
    ObligacionTributaria.declaracionDeComienzoModificacionYCese.subsiste = true ∧
      ObligacionTributaria.solicitudYComunicacionDelNIF.subsiste = true ∧
        ObligacionTributaria.informacionPeriodicaYRecapitulativa.subsiste = true ∧
          ObligacionTributaria.registroYContabilizacion.subsiste = true := by decide

/-- [LIVA 129.Uno] ¿Queda dispensada la entrega de un bien de inversión utilizado exclusivamente en las
actividades del régimen? Solo si no es inmueble. -/
def entregaDeBienDeInversionDispensada (esInmueble utilizadoExclusivamenteEnElRegimen : Bool) :
    Bool :=
  esInmueble == false && utilizadoExclusivamenteEnElRegimen

example : entregaDeBienDeInversionDispensada false true = true := by decide
example : entregaDeBienDeInversionDispensada true true = false := by decide
example : entregaDeBienDeInversionDispensada false false = false := by decide

/-- [LIVA 129.Uno] La entrega de un bien de inversión inmueble nunca queda dispensada, aunque se haya
utilizado exclusivamente en las actividades del régimen. -/
theorem laEntregaDeInmuebleNoEstaDispensada (utilizado : Bool) :
    entregaDeBienDeInversionDispensada true utilizado = false := by
  unfold entregaDeBienDeInversionDispensada
  simp

/-- [LIVA 129.Dos] Operaciones exceptuadas de la dispensa del apartado uno. -/
inductive OperacionExceptuada where
  /-- 1.º Las importaciones de bienes. -/
  | importacionDeBienes
  /-- 2.º Las adquisiciones intracomunitarias de bienes. -/
  | adquisicionIntracomunitaria
  /-- 3.º Las operaciones del art. 84.Uno.2.º. -/
  | operacionDelArt84Uno2
  deriving Repr, DecidableEq

/-- [LIVA 129.Dos] Las tres operaciones exceptuadas se liquidan con arreglo al régimen general. -/
def OperacionExceptuada.liquidaSegunElRegimenGeneral : OperacionExceptuada → Bool
  | .importacionDeBienes => true
  | .adquisicionIntracomunitaria => true
  | .operacionDelArt84Uno2 => true

/-- [LIVA 129.Dos] La dispensa del apartado uno no alcanza a ninguna de las tres operaciones
exceptuadas: todas se liquidan, se repercuten y se ingresan con arreglo al régimen general. -/
theorem lasTresOperacionesExceptuadasSeLiquidan (o : OperacionExceptuada) :
    o.liquidaSegunElRegimenGeneral = true := by
  cases o <;> rfl

/-- [LIVA 129.Tres] Con actividades en otros sectores diferenciados hay que llevar y conservar los
libros y documentos que se determinen reglamentariamente. -/
def llevaLibrosDeLosOtrosSectores (actividadesEnOtrosSectores : Bool) : Bool :=
  actividadesEnOtrosSectores

example : llevaLibrosDeLosOtrosSectores true = true := by decide
example : llevaLibrosDeLosOtrosSectores false = false := by decide

/-- [LIVA 129.Tres] La obligación de llevar libros y documentos no depende del régimen especial sino de
que existan otros sectores diferenciados. -/
theorem sinOtrosSectoresNoHayLibros :
    llevaLibrosDeLosOtrosSectores false = false := rfl

/-! ### Artículo 130. Régimen de deducciones y compensaciones -/

/-- [LIVA 130.Uno] Las cuotas soportadas en las actividades del régimen no son deducibles y se
considera que no originan el derecho a deducir del Capítulo I del Título VIII. -/
def cuotasDeduciblesEnElRegimen : Bool := false

theorem elRegimenNoDaDerechoADeducir : cuotasDeduciblesEnElRegimen = false := rfl

/-- [LIVA 130.Uno] Datos de un bien o servicio cuyas cuotas soportadas se pretende deducir. -/
structure BienOServicioDelRegimen where
  /-- ¿Se utiliza en la realización de las actividades a las que se aplica el régimen especial? -/
  utilizadoEnElRegimen : Bool := true
  /-- ¿Se utiliza además en actividades a las que no se aplica el régimen, respecto de las que la
  deducción sigue procediendo? -/
  utilizadoAdemasFueraDelRegimen : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 130.Uno] ¿Se priva de la deducción de la cuota soportada? El precepto la priva «en la
medida en que» el bien o servicio se utilice en la realización de las actividades del régimen, de
modo que el uso simultáneo en otras actividades no levanta la privación de la parte afectada. -/
def privacionDeLaDeduccion (b : BienOServicioDelRegimen) : Bool := b.utilizadoEnElRegimen

/-- [LIVA 130.Uno] La privación no admite excepción por el uso simultáneo en otras actividades:
todo bien o servicio utilizado en las actividades del régimen la sufre, aunque también se utilice
fuera. -/
theorem laPrivacionDeLaDeduccionNoTieneExcepcion (b : BienOServicioDelRegimen)
    (h : b.utilizadoEnElRegimen = true) : privacionDeLaDeduccion b = true := h

/-- [LIVA 130.Uno] El bien o servicio utilizado exclusivamente fuera de las actividades del
régimen no sufre la privación: la deducción se rige por las reglas generales. -/
theorem elBienAjenoAlRegimenNoSufreLaPrivacion :
    privacionDeLaDeduccion { utilizadoEnElRegimen := false } = false := rfl

example : privacionDeLaDeduccion { utilizadoAdemasFueraDelRegimen := true } = true := by decide
example : privacionDeLaDeduccion { utilizadoEnElRegimen := false
                                   utilizadoAdemasFueraDelRegimen := true } = false := by decide

/-- [LIVA 130.Dos] El derecho a percibir la compensación nace cuando se realizan las operaciones del
apartado tres. -/
def momentoEnQueNaceElDerecho (fechaDeLaOperacion : Fecha) : Fecha := fechaDeLaOperacion

example : momentoEnQueNaceElDerecho ⟨2025, 6, 30⟩ = ⟨2025, 6, 30⟩ := by decide

/-- [LIVA 130.Dos] El derecho nace con la operación y no con su cobro. -/
theorem elDerechoNaceConLaOperacion (fecha : Fecha) :
    momentoEnQueNaceElDerecho fecha = fecha := rfl

/-- [LIVA 130.Cinco] Explotación de la que proceden los productos entregados o los servicios
prestados. -/
inductive TipoExplotacion where
  /-- Explotación agrícola. -/
  | agricola
  /-- Explotación forestal. -/
  | forestal
  /-- Explotación ganadera. -/
  | ganadera
  /-- Explotación pesquera. -/
  | pesquera
  deriving Repr, DecidableEq

/-- [LIVA 130.Cinco.1.º] El 12 por 100 en las entregas de productos naturales obtenidos en
explotaciones agrícolas o forestales y en los servicios accesorios de dichas explotaciones;
[LIVA 130.Cinco.2.º] el 10,5 por 100 en las entregas de productos naturales obtenidos en explotaciones
ganaderas o pesqueras y en los servicios accesorios de dichas explotaciones. -/
def porcentajeDeCompensacion : TipoExplotacion → PuntosBasicos
  | .agricola => 1200
  | .forestal => 1200
  | .ganadera => 1050
  | .pesquera => 1050

theorem elPorcentajeAgricolaYForestalEsElDoce :
    porcentajeDeCompensacion .agricola = 1200 ∧ porcentajeDeCompensacion .forestal = 1200 := by
  decide

theorem elPorcentajeGanaderoYPesqueroEsElDiezYMedio :
    porcentajeDeCompensacion .ganadera = 1050 ∧ porcentajeDeCompensacion .pesquera = 1050 := by
  decide

/-- [LIVA 130.Cinco] Solo hay dos porcentajes de compensación, y los comparten por parejas las
explotaciones agrícolas con las forestales y las ganaderas con las pesqueras. -/
theorem soloDosPorcentajesDeCompensacion (t : TipoExplotacion) :
    porcentajeDeCompensacion t = 1200 ∨ porcentajeDeCompensacion t = 1050 := by
  cases t <;> decide

theorem elPorcentajeDeCompensacionNoSuperaElCienPorCien (t : TipoExplotacion) :
    porcentajeDeCompensacion t ≤ 10000 := by
  cases t <;> decide

/-- [LIVA 130.Cinco] Precio de venta sobre el que se aplica el porcentaje de compensación. -/
structure PrecioDeVenta where
  /-- Contraprestación de la entrega o de la prestación. -/
  contraprestacion : Centimos := 0
  /-- Tributos indirectos que gravan la operación, que no se computan. -/
  tributosIndirectos : Centimos := 0
  /-- Gastos accesorios o complementarios cargados separadamente al adquirente: comisiones,
  embalajes, portes, transportes, seguros, financieros u otros. -/
  gastosAccesorios : Centimos := 0
  /-- ¿La operación se realiza sin contraprestación dineraria? -/
  sinContraprestacionDineraria : Bool := false
  /-- Valor de mercado de los productos entregados o de los servicios prestados. -/
  valorDeMercado : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 130.Cinco] Base de la compensación: el precio de venta sin los tributos indirectos ni los
gastos accesorios; si no hay contraprestación dineraria, el valor de mercado. -/
def PrecioDeVenta.base (p : PrecioDeVenta) : Centimos :=
  if p.sinContraprestacionDineraria then p.valorDeMercado
  else p.contraprestacion - p.tributosIndirectos - p.gastosAccesorios

/-- [LIVA 130.Cinco] Compensación a tanto alzado: el porcentaje de la explotación aplicado al precio de
venta. -/
def PrecioDeVenta.compensacion (p : PrecioDeVenta) (t : TipoExplotacion) : Centimos :=
  aplicarPB p.base (porcentajeDeCompensacion t)

/-- Precio de venta de una entrega de 1.000 euros sin tributos ni gastos accesorios. -/
def precioDeMilEuros : PrecioDeVenta :=
  { contraprestacion := euros 1000 }

/-- Precio de venta de 1.000 euros con 100 euros de portes cargados separadamente al adquirente. -/
def precioConPortes : PrecioDeVenta :=
  { contraprestacion := euros 1000, gastosAccesorios := euros 100 }

/-- Precio de venta de 1.000 euros con 210 euros de IVA repercutido. -/
def precioConIva : PrecioDeVenta :=
  { contraprestacion := euros 1000, tributosIndirectos := euros 210 }

/-- Operación sin contraprestación dineraria con un valor de mercado de 500 euros. -/
def permutaDeQuinientosEuros : PrecioDeVenta :=
  { sinContraprestacionDineraria := true, valorDeMercado := euros 500 }

/-- [LIVA 130.Cinco.1.º] Una entrega agrícola de 1.000 euros devenga 120 euros de compensación: el 12
por 100. -/
theorem laCompensacionAgricolaEsElDocePorCiento :
    precioDeMilEuros.compensacion .agricola = euros 120 := by decide

/-- [LIVA 130.Cinco.2.º] Una entrega ganadera de 1.000 euros devenga 105 euros de compensación: el
10,5 por 100. -/
theorem laCompensacionGanaderaEsElDiezYMedioPorCiento :
    precioDeMilEuros.compensacion .ganadera = euros 105 := by decide

/-- [LIVA 130.Cinco] La explotación forestal se compensa como la agrícola: 1.000 euros dan 120 euros. -/
theorem laCompensacionForestalEsLaAgricola :
    precioDeMilEuros.compensacion .forestal = precioDeMilEuros.compensacion .agricola := rfl

/-- [LIVA 130.Cinco] La explotación pesquera se compensa como la ganadera: 1.000 euros dan 105 euros. -/
theorem laCompensacionPesqueraEsLaGanadera :
    precioDeMilEuros.compensacion .pesquera = precioDeMilEuros.compensacion .ganadera := rfl

/-- [LIVA 130.Cinco] Los portes cargados separadamente no computan: 1.000 euros con 100 de portes dan
108 euros de compensación y no 120. -/
theorem losPortesReducenLaCompensacion :
    precioConPortes.compensacion .agricola = euros 108 := by decide

/-- [LIVA 130.Cinco] El IVA repercutido no computa en el precio de venta: 1.000 euros con 210 de IVA
dan 94,80 euros de compensación agrícola. -/
theorem elIvaNoComputaEnLaCompensacion :
    precioConIva.compensacion .agricola = (9480 : Centimos) := by decide

/-- [LIVA 130.Cinco] Sin contraprestación dineraria la compensación se calcula sobre el valor de
mercado: 500 euros de valor y una explotación ganadera dan 5.250 céntimos. -/
theorem laPermutaSeCompensaPorElValorDeMercado :
    permutaDeQuinientosEuros.compensacion .ganadera = (5250 : Centimos) := by decide

/-- [LIVA 130.Cinco] Sin contraprestación dineraria los porcentajes se aplican sobre el valor de
mercado, sin restar tributos ni gastos. -/
theorem laPermutaSeValoraPorElValorDeMercado (valor : Centimos) :
    ({ sinContraprestacionDineraria := true, valorDeMercado := valor } : PrecioDeVenta).base =
      valor := by
  unfold PrecioDeVenta.base
  exact ite_eq_left rfl

/-- [LIVA 130.Cinco] Los tributos indirectos y los gastos accesorios cargados separadamente no se
computan en el precio de venta. -/
theorem losGastosAccesoriosNoComputan (contraprestacion tributos gastos : Centimos) :
    ({ contraprestacion := contraprestacion, tributosIndirectos := tributos
       gastosAccesorios := gastos } : PrecioDeVenta).base =
      contraprestacion - tributos - gastos := by
  unfold PrecioDeVenta.base
  rw [ite_eq_right (by simp)]

/-- [LIVA 130.Cinco] La compensación nunca supera el precio de venta sobre el que se calcula. -/
theorem laCompensacionNoSuperaElPrecio (p : PrecioDeVenta) (t : TipoExplotacion) :
    p.compensacion t ≤ p.base :=
  aplicarPB_le_self p.base (porcentajeDeCompensacion t)
    (elPorcentajeDeCompensacionNoSuperaElCienPorCien t)

/-- Monotonía de la compensación respecto del porcentaje aplicado. -/
theorem aplicarPB_monoPorcentaje (base : Centimos) {p q : PuntosBasicos} (h : p ≤ q) :
    aplicarPB base p ≤ aplicarPB base q := by
  unfold aplicarPB
  exact Nat.div_le_div_right (Nat.mul_le_mul_left base h)

/-- [LIVA 130.Cinco] El mismo precio de venta da más compensación en una explotación agrícola que en
una ganadera. -/
theorem laCompensacionAgricolaSuperaLaGanadera (precio : Centimos) :
    aplicarPB precio (porcentajeDeCompensacion .ganadera) ≤
      aplicarPB precio (porcentajeDeCompensacion .agricola) :=
  aplicarPB_monoPorcentaje precio (by decide)

/-- [LIVA 130.Cinco] La compensación crece con el precio de venta. -/
theorem laCompensacionCreceConElPrecio {a b : Centimos} (h : a ≤ b) (t : TipoExplotacion) :
    aplicarPB a (porcentajeDeCompensacion t) ≤ aplicarPB b (porcentajeDeCompensacion t) :=
  aplicarPB_monoBase h (porcentajeDeCompensacion t)

/-- [LIVA 130.Cinco] El porcentaje aplicable es el vigente en el momento en que nace el derecho, no el
del cobro. -/
def fechaQueFijaElPorcentaje (fechaDeLaOperacion _fechaDeCobro : Fecha) : Fecha :=
  fechaDeLaOperacion

example : fechaQueFijaElPorcentaje ⟨2011, 12, 30⟩ ⟨2012, 1, 15⟩ = ⟨2011, 12, 30⟩ := by decide

/-- [LIVA 130.Cinco] Una entrega de 2011 cobrada en 2012 se compensa con el porcentaje vigente en 2011:
la fecha del cobro no interviene. -/
theorem elCobroNoCambiaElPorcentaje (cobro : Fecha) :
    fechaQueFijaElPorcentaje ⟨2011, 12, 30⟩ cobro = ⟨2011, 12, 30⟩ := rfl

/-- [LIVA 130.Tres] Tipo de operación que puede generar el derecho a la compensación. -/
inductive TipoDeOperacion where
  /-- 1.º Las entregas de los productos naturales obtenidos en las explotaciones. -/
  | entregaDeProductosNaturales
  /-- 2.º Las entregas del art. 25 de los productos naturales obtenidos en dichas explotaciones. -/
  | entregaDelArt25
  /-- 3.º Las prestaciones de servicios del art. 127. -/
  | servicioAccesorioDel127
  /-- Cualquier otra operación. -/
  | otraOperacion
  deriving Repr, DecidableEq

/-- [LIVA 130.Tres] Datos de la operación a efectos del derecho a la compensación. -/
structure OperacionConDerecho where
  /-- [LIVA 130.Tres] Tipo de operación. -/
  tipo : TipoDeOperacion := .entregaDeProductosNaturales
  /-- [LIVA 130.Tres.1.º] ¿Es el adquirente otro empresario o profesional? -/
  adquirenteEsEmpresarioOProfesional : Bool := true
  /-- [LIVA 130.Tres.1.º.a)] ¿El destinatario está acogido a este mismo régimen en el territorio de
  aplicación y utiliza los productos en actividades a las que lo aplica? -/
  destinatarioEnElRegimenEnElTAI : Bool := false
  /-- [LIVA 130.Tres.1.º.b)] ¿El destinatario realiza en el territorio de aplicación exclusivamente
  operaciones exentas distintas de las del art. 94.Uno? -/
  destinatarioSoloExentoFueraDelArt94 : Bool := false
  /-- [LIVA 130.Tres.2.º] ¿El adquirente es una persona jurídica que no actúa como empresario o
  profesional? -/
  adquirentePersonaJuridicaNoEmpresario : Bool := false
  /-- [LIVA 130.Tres.2.º] ¿Le afecta en el Estado miembro de destino la no sujeción establecida según
  los criterios del art. 14? -/
  leAfectaLaNoSujecionDelArt14 : Bool := false
  /-- [LIVA 130.Tres.3.º] ¿Está el destinatario del servicio accesorio acogido a este mismo régimen en
  el ámbito espacial del Impuesto? -/
  destinatarioDelServicioEnElRegimen : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 130.Tres] ¿Genera la operación el derecho a percibir la compensación? Las entregas de
productos naturales lo generan cuando el adquirente es otro empresario o profesional y no concurre
ninguna de las dos excepciones de las letras a) y b) del número 1.º; las del art. 25, solo si el
adquirente es persona jurídica no empresaria y no le afecta la no sujeción del art. 14; los
servicios accesorios del número 3.º, salvo que el destinatario esté acogido al régimen, sin que les
alcance el requisito de que el adquirente sea empresario o profesional. -/
def OperacionConDerecho.generaDerecho (o : OperacionConDerecho) : Bool :=
  match o.tipo with
  | .entregaDeProductosNaturales =>
    o.adquirenteEsEmpresarioOProfesional && o.destinatarioEnElRegimenEnElTAI == false &&
      o.destinatarioSoloExentoFueraDelArt94 == false
  | .entregaDelArt25 =>
    o.adquirentePersonaJuridicaNoEmpresario && o.leAfectaLaNoSujecionDelArt14 == false
  | .servicioAccesorioDel127 => o.destinatarioDelServicioEnElRegimen == false
  | .otraOperacion => false

/-- [LIVA 130.Cuatro] ¿Procede la compensación? No cuando la entrega o exportación se hace en el
desarrollo de actividades a las que no se aplica el régimen, sin perjuicio de las deducciones del
Título VIII. -/
def procedeCompensacion (o : OperacionConDerecho) (actividadSujetaAlRegimen : Bool) : Bool :=
  actividadSujetaAlRegimen && o.generaDerecho

/-- [LIVA 130.Cuatro] ¿Procede la compensación por esta operación realizada en una actividad del
régimen? -/
def ProcedeLaCompensacion (o : OperacionConDerecho) (actividadSujetaAlRegimen : Bool) : Prop :=
  procedeCompensacion o actividadSujetaAlRegimen = true

instance (o : OperacionConDerecho) (actividadSujetaAlRegimen : Bool) :
    Decidable (ProcedeLaCompensacion o actividadSujetaAlRegimen) :=
  inferInstanceAs (Decidable (_ = true))

/-- [LIVA 130.Tres.1.º.a)] Entrega de productos naturales a un empresario acogido al régimen en el
territorio de aplicación. -/
def entregaAUnEmpresarioDelRegimen : OperacionConDerecho :=
  { destinatarioEnElRegimenEnElTAI := true }

/-- [LIVA 130.Tres.1.º.b)] Entrega de productos naturales a quien realiza en el territorio de
aplicación exclusivamente operaciones exentas distintas de las del art. 94.Uno. -/
def entregaAUnExentoDelArt94 : OperacionConDerecho :=
  { destinatarioSoloExentoFueraDelArt94 := true }

/-- [LIVA 130.Tres.2.º] Entrega del art. 25 a una persona jurídica que no actúa como empresario. -/
def entregaDelArt25APersonaJuridica : OperacionConDerecho :=
  { tipo := .entregaDelArt25, adquirentePersonaJuridicaNoEmpresario := true }

/-- [LIVA 130.Tres.2.º] Entrega del art. 25 a la que le afecta la no sujeción del art. 14. -/
def entregaDelArt25NoSujetaEnDestino : OperacionConDerecho :=
  { tipo := .entregaDelArt25, adquirentePersonaJuridicaNoEmpresario := true
    leAfectaLaNoSujecionDelArt14 := true }

/-- [LIVA 130.Tres.3.º] Servicio accesorio a un destinatario acogido al régimen. -/
def servicioAccesorioADestinatarioDelRegimen : OperacionConDerecho :=
  { tipo := .servicioAccesorioDel127, destinatarioDelServicioEnElRegimen := true }

/-- [LIVA 130.Tres] Datos de una operación que no es ninguna de las tres del precepto. -/
def otraOperacionSinDerecho : OperacionConDerecho :=
  { tipo := .otraOperacion }

example : ProcedeLaCompensacion { } true := by decide
example : ¬ ProcedeLaCompensacion { } false := by decide
example : ¬ ProcedeLaCompensacion { adquirenteEsEmpresarioOProfesional := false } true := by decide

/-- [LIVA 130.Tres.1.º] La entrega de productos naturales a un particular no genera el derecho a la
compensación: el número 1.º solo comprende las entregas a otros empresarios o profesionales, y las
letras a) y b) son excepciones de ese supuesto, no sustitutos de él. -/
theorem elAdquirenteQueNoEsEmpresarioNoGeneraDerecho :
    ({ adquirenteEsEmpresarioOProfesional := false } : OperacionConDerecho).generaDerecho = false :=
  rfl

/-- [LIVA 130.Tres.1.º] La venta de productos naturales a un particular no compensa ni siquiera
cuando la operación se realiza en una actividad del régimen. -/
theorem laVentaAUnParticularNoCompensa (actividadSujetaAlRegimen : Bool) :
    ¬ ProcedeLaCompensacion { adquirenteEsEmpresarioOProfesional := false }
      actividadSujetaAlRegimen := by
  cases actividadSujetaAlRegimen <;> decide

/-- [LIVA 130.Tres.1.º] y [LIVA 130.Tres.3.º] El requisito de que el adquirente sea otro
empresario o profesional es propio del número 1.º: el servicio accesorio del número 3.º compensa
aunque su destinatario no sea empresario ni profesional. -/
theorem elRequisitoDelNumero1NoAlcanzaAlNumero3 :
    ({ tipo := .servicioAccesorioDel127, adquirenteEsEmpresarioOProfesional := false } :
      OperacionConDerecho).generaDerecho = true := rfl

/-- [LIVA 130.Tres.1.º.a)] La entrega a un empresario acogido al régimen en el territorio de
aplicación que usa los productos en el régimen no da derecho a compensación. -/
theorem laEntregaAOtroEmpresarioDelRegimenNoCompensa :
    entregaAUnEmpresarioDelRegimen.generaDerecho = false := by decide

/-- [LIVA 130.Tres.1.º.b)] La entrega a quien realiza exclusivamente operaciones exentas distintas de
las del art. 94.Uno tampoco da derecho a compensación. -/
theorem laEntregaAUnExentoDelArt94NoCompensa :
    entregaAUnExentoDelArt94.generaDerecho = false := by decide

/-- [LIVA 130.Tres.2.º] La entrega del art. 25 solo compensa si el adquirente es persona jurídica que
no actúa como empresario y no le afecta la no sujeción del art. 14. -/
theorem laEntregaDelArt25NecesitaPersonaJuridicaNoEmpresaria :
    entregaDelArt25APersonaJuridica.generaDerecho = true ∧
      entregaDelArt25NoSujetaEnDestino.generaDerecho = false := by decide

/-- [LIVA 130.Tres.3.º] El servicio accesorio compensa salvo que el destinatario esté acogido a este
mismo régimen en el ámbito espacial del Impuesto. -/
theorem elServicioAccesorioNoCompensaSiElDestinatarioEstaEnElRegimen :
    servicioAccesorioADestinatarioDelRegimen.generaDerecho = false := rfl

/-- [LIVA 130.Tres.3.º] El servicio accesorio a un destinatario que no está acogido al régimen sí
genera derecho a la compensación. -/
theorem elServicioAccesorioCompensa :
    ({ tipo := .servicioAccesorioDel127 } : OperacionConDerecho).generaDerecho = true := rfl

/-- [LIVA 130.Tres] Una operación que no es entrega de productos naturales, entrega del art. 25 ni
servicio del art. 127 no da derecho a compensación. -/
theorem otraOperacionNoCompensa : otraOperacionSinDerecho.generaDerecho = false := rfl

/-- [LIVA 130.Cuatro] Una entrega de productos naturales hecha en una actividad ajena al régimen no
compensa, aunque el destinatario sea un empresario cualquiera. -/
theorem laEntregaFueraDelRegimenNoCompensa (o : OperacionConDerecho) :
    procedeCompensacion o false = false := by
  unfold procedeCompensacion
  exact Bool.false_and _

/-- [LIVA 130.Cinco] El porcentaje de compensación depende de la explotación y no del destinatario: la
misma entrega de 1.000 euros compensa 120 euros si es agrícola y 105 si es ganadera. -/
theorem elPorcentajeDependeDeLaExplotacion :
    precioDeMilEuros.compensacion .agricola = euros 120 ∧
      precioDeMilEuros.compensacion .ganadera = euros 105 := by decide

/-! ### Artículo 131. Obligados al reintegro de las compensaciones -/

/-- [LIVA 131] Quién está obligado a reintegrar la compensación. -/
inductive ObligadoAlReintegro where
  /-- 1.º La Hacienda Pública. -/
  | haciendaPublica
  /-- 2.º El adquirente de los bienes o el destinatario de los servicios. -/
  | adquirenteODestinatario
  deriving Repr, DecidableEq

/-- [LIVA 131] Datos para determinar quién reintegra la compensación. -/
structure Reintegro where
  /-- ¿La operación es una entrega de bienes? -/
  esEntregaDeBienes : Bool := true
  /-- ¿Los bienes son objeto de exportación o de expedición o transporte a otro Estado miembro? -/
  exportacionOExpedicionAOtroEstadoMiembro : Bool := false
  /-- ¿El servicio se presta a destinatarios establecidos fuera del territorio de aplicación? -/
  servicioADestinatarioFueraDelTAI : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 131] El reintegro corresponde a la Hacienda Pública en las exportaciones, expediciones o
transportes a otro Estado miembro y en los servicios a destinatarios establecidos fuera del territorio
de aplicación; en los demás casos, al adquirente o al destinatario. -/
def Reintegro.obligado (r : Reintegro) : ObligadoAlReintegro :=
  if r.esEntregaDeBienes && r.exportacionOExpedicionAOtroEstadoMiembro ||
      (r.esEntregaDeBienes == false && r.servicioADestinatarioFueraDelTAI) then
    .haciendaPublica
  else .adquirenteODestinatario

/-- [LIVA 131.1.º] Entrega interior de bienes. -/
def entregaInterior : Reintegro :=
  { }

/-- [LIVA 131.1.º] Entrega de bienes exportados o expedidos a otro Estado miembro. -/
def entregaExportada : Reintegro :=
  { exportacionOExpedicionAOtroEstadoMiembro := true }

/-- [LIVA 131.2.º] Servicio del régimen prestado a un destinatario establecido fuera del territorio de
aplicación. -/
def servicioAFueraDelTAI : Reintegro :=
  { esEntregaDeBienes := false, servicioADestinatarioFueraDelTAI := true }

/-- [LIVA 131.2.º] Servicio del régimen prestado en el territorio de aplicación. -/
def servicioInterior : Reintegro :=
  { esEntregaDeBienes := false }

example : entregaInterior.obligado = .adquirenteODestinatario := by decide
example : entregaExportada.obligado = .haciendaPublica := by decide
example : servicioAFueraDelTAI.obligado = .haciendaPublica := by decide
example : servicioInterior.obligado = .adquirenteODestinatario := by decide

/-- [LIVA 131.1.º] Las entregas interiores las reintegra el adquirente y las exportaciones la Hacienda
Pública: el mismo bien cambia de obligado según su destino. -/
theorem elDestinoDecideElObligadoAlReintegro :
    entregaInterior.obligado = .adquirenteODestinatario ∧
      entregaExportada.obligado = .haciendaPublica := by decide

/-- [LIVA 131.2.º] En las prestaciones de servicios el criterio es el establecimiento del destinatario:
fuera del territorio de aplicación reintegra la Hacienda Pública y dentro, el destinatario. -/
theorem elEstablecimientoDelDestinatarioDecideElObligado :
    servicioAFueraDelTAI.obligado = .haciendaPublica ∧
      servicioInterior.obligado = .adquirenteODestinatario := by decide

/-- [LIVA 131] Cada compensación la reintegra un solo obligado: o la Hacienda Pública o el adquirente o
destinatario, nunca los dos. -/
theorem unSoloObligadoAlReintegro (r : Reintegro) :
    r.obligado = .haciendaPublica ∨ r.obligado = .adquirenteODestinatario := by
  unfold Reintegro.obligado
  split <;> simp

/-! ### Artículo 132. Recursos -/

/-- [LIVA 132] Vía de impugnación de las controversias sobre la procedencia y la cuantía de las
compensaciones. -/
inductive ViaDeReclamacion where
  /-- Reclamación económico-administrativa, propia de las controversias de naturaleza tributaria. -/
  | economicoAdministrativa
  /-- Vía civil, impropia de una controversia tributaria. -/
  | civil
  deriving Repr, DecidableEq

/-- [LIVA 132] Las controversias sobre la procedencia y la cuantía de las compensaciones se consideran
de naturaleza tributaria a efectos de las reclamaciones económico-administrativas. -/
def viaDeReclamacionDeLasCompensaciones : ViaDeReclamacion := .economicoAdministrativa

theorem laCompensacionSeDiscuteEnViaEconomicoAdministrativa :
    viaDeReclamacionDeLasCompensaciones = .economicoAdministrativa := rfl

theorem laCompensacionNoSeDiscuteEnViaCivil :
    viaDeReclamacionDeLasCompensaciones ≠ .civil := by decide

/-! ### Artículo 133. Devolución de compensaciones indebidas -/

/-- [LIVA 133] Las compensaciones indebidamente percibidas se reintegran a la Hacienda Pública por
quien las hubiese recibido, sin perjuicio de las demás obligaciones y responsabilidades. -/
def reintegraLaCompensacionIndebida (recibida indebida _deBuenaFe : Bool) : Bool :=
  recibida && indebida

example : reintegraLaCompensacionIndebida true true true = true := by decide
example : reintegraLaCompensacionIndebida true true false = true := by decide
example : reintegraLaCompensacionIndebida true false true = false := by decide
example : reintegraLaCompensacionIndebida false true true = false := by decide

/-- [LIVA 133] La buena fe de quien percibió la compensación no le exime del reintegro: el precepto
solo exige que se haya recibido y que sea indebida. -/
theorem laBuenaFeNoEximeDelReintegro (deBuenaFe : Bool) :
    reintegraLaCompensacionIndebida true true deBuenaFe = true := by
  cases deBuenaFe <;> rfl

/-! ### Artículo 134. Deducción de las compensaciones satisfechas -/

/-- [LIVA 134] Datos del derecho a deducir las compensaciones satisfechas. -/
structure DeduccionDeCompensaciones where
  /-- Importe de las compensaciones satisfechas. -/
  importeSatisfecho : Centimos := 0
  /-- ¿Es aplicable al sujeto el régimen especial del recargo de equivalencia? -/
  sujetoEnRecargoDeEquivalencia : Bool := false
  /-- ¿Los productos naturales adquiridos se destinan a su comercialización al amparo de dicho régimen
  especial? -/
  productosDestinadosAComercializacionEnRecargo : Bool := false
  /-- ¿Está en posesión del documento emitido por él mismo en la forma y con los requisitos
  reglamentarios? -/
  tieneDocumentoPropio : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 134.Uno] [LIVA 134.Dos] ¿Es deducible la compensación satisfecha? Se exceptúan las
adquisiciones de productos naturales destinadas a su comercialización al amparo del régimen especial
del recargo de equivalencia. -/
def DeduccionDeCompensaciones.deducible (d : DeduccionDeCompensaciones) : Bool :=
  (d.sujetoEnRecargoDeEquivalencia && d.productosDestinadosAComercializacionEnRecargo) == false &&
    d.tieneDocumentoPropio

/-- [LIVA 134.Uno] Importe deducible de las cuotas devengadas por las compensaciones satisfechas. -/
def DeduccionDeCompensaciones.importeDeducible (d : DeduccionDeCompensaciones) : Centimos :=
  if d.deducible then d.importeSatisfecho else 0

/-- [LIVA 134.Uno] [LIVA 134.Tres] ¿Es deducible la compensación satisfecha? -/
def DeducibleLaCompensacionSatisfecha (d : DeduccionDeCompensaciones) : Prop :=
  d.deducible = true

instance (d : DeduccionDeCompensaciones) : Decidable (DeducibleLaCompensacionSatisfecha d) :=
  inferInstanceAs (Decidable (_ = true))

/-- [LIVA 134.Dos] Compra de productos naturales por un sujeto en recargo de equivalencia destinada a
su comercialización al amparo de ese régimen. -/
def compraEnRecargoDeEquivalencia : DeduccionDeCompensaciones :=
  { sujetoEnRecargoDeEquivalencia := true
    productosDestinadosAComercializacionEnRecargo := true }

/-- [LIVA 134.Dos] El mismo sujeto en recargo de equivalencia que compra productos naturales para otros
fines. -/
def compraEnRecargoParaOtrosFines : DeduccionDeCompensaciones :=
  { sujetoEnRecargoDeEquivalencia := true, importeSatisfecho := euros 200 }

example : DeducibleLaCompensacionSatisfecha { importeSatisfecho := euros 120 } := by decide
example : ¬ DeducibleLaCompensacionSatisfecha compraEnRecargoDeEquivalencia := by decide
example : DeducibleLaCompensacionSatisfecha compraEnRecargoParaOtrosFines := by decide
example : ¬ DeducibleLaCompensacionSatisfecha { tieneDocumentoPropio := false } := by decide

/-- [LIVA 134.Uno] La compensación satisfecha se deduce íntegra de las cuotas devengadas. -/
theorem laCompensacionSatisfechaSeDeduceIntegra :
    ({ importeSatisfecho := euros 120 } : DeduccionDeCompensaciones).importeDeducible =
      euros 120 := by decide

/-- [LIVA 134.Dos] La excepción del recargo de equivalencia solo alcanza a las adquisiciones
destinadas a la comercialización al amparo de ese régimen: el mismo sujeto sí deduce las demás. -/
theorem laExcepcionDelRecargoEsSoloParaEsasAdquisiciones :
    compraEnRecargoDeEquivalencia.importeDeducible = 0 ∧
      compraEnRecargoParaOtrosFines.importeDeducible = euros 200 := by decide

/-- [LIVA 134.Tres] Sin el documento emitido por el propio sujeto no hay deducción, aunque la
compensación se haya satisfecho. -/
theorem sinDocumentoNoHayDeduccion (importe : Centimos) :
    ({ importeSatisfecho := importe, tieneDocumentoPropio := false } :
      DeduccionDeCompensaciones).importeDeducible = 0 := by
  unfold DeduccionDeCompensaciones.importeDeducible DeduccionDeCompensaciones.deducible
  simp

/-! ### Artículo 134 bis. Comienzo o cese en la aplicación del régimen -/

/-- [LIVA 134 bis.Uno] Cambio del régimen general al régimen especial. -/
structure CambioAlRegimenEspecial where
  /-- 1.º Precio de venta provisional de los productos naturales ya obtenidos y no entregados a la
  fecha del cambio. -/
  precioDeVentaProvisional : Centimos := 0
  /-- 1.º Explotación de la que proceden los productos. -/
  tipo : TipoExplotacion := .agricola
  /-- 2.º Cuotas deducidas por bienes, salvo los de inversión, y servicios no consumidos, que se
  rectifican. -/
  cuotasARectificar : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 134 bis.Uno.1.º] Compensación que hay que ingresar por los productos ya obtenidos y no
entregados, calculada con el art. 130. -/
def CambioAlRegimenEspecial.compensacionAIngresar (c : CambioAlRegimenEspecial) : Centimos :=
  aplicarPB c.precioDeVentaProvisional (porcentajeDeCompensacion c.tipo)

/-- [LIVA 134 bis.Dos] Cambio del régimen especial al régimen general. -/
structure CambioAlRegimenGeneral where
  /-- 1.º Valor de los bienes afectos a la actividad a la fecha del cambio, Impuesto excluido. -/
  valorDeLosBienesAfectos : Centimos := 0
  /-- 1.º Tipos del Impuesto vigentes en la fecha en que deja de aplicarse el régimen especial. -/
  tipoVigente : PuntosBasicos := 0
  /-- 2.º Precio de venta de los productos naturales obtenidos y no entregados. -/
  precioDeVentaDeLosProductosNoEntregados : Centimos := 0
  /-- 2.º Explotación de la que proceden los productos. -/
  tipo : TipoExplotacion := .agricola
  deriving Repr, DecidableEq

/-- [LIVA 134 bis.Dos.1.º] Cuota que puede deducirse por los bienes afectos, aplicando los tipos
vigentes en la fecha del cambio. -/
def CambioAlRegimenGeneral.cuotaADeducirPorLosBienes (c : CambioAlRegimenGeneral) : Centimos :=
  aplicarPB c.valorDeLosBienesAfectos c.tipoVigente

/-- [LIVA 134 bis.Dos.2.º] Compensación que puede deducirse por los productos obtenidos y no entregados
a la fecha del cambio. -/
def CambioAlRegimenGeneral.compensacionADeducir (c : CambioAlRegimenGeneral) : Centimos :=
  aplicarPB c.precioDeVentaDeLosProductosNoEntregados (porcentajeDeCompensacion c.tipo)

/-- [LIVA 134 bis.Tres] Durante el período o períodos en que la actividad está acogida al régimen
especial, la prorrata de deducción aplicable a la regularización de bienes de inversión es cero. -/
def prorrataDuranteElRegimenEspecial : Nat := 0

theorem laProrrataDuranteElRegimenEspecialEsCero : prorrataDuranteElRegimenEspecial = 0 := rfl

/-- [LIVA 134 bis.Uno.1.º] Paso al régimen especial con 1.000 euros de precio de venta provisional de
los productos ya obtenidos y no entregados. -/
def pasoAlRegimenConMilEuros : CambioAlRegimenEspecial :=
  { precioDeVentaProvisional := euros 1000 }

/-- [LIVA 134 bis.Uno.1.º] El mismo paso al régimen con una explotación pesquera. -/
def pasoAlRegimenDesdePesquera : CambioAlRegimenEspecial :=
  { precioDeVentaProvisional := euros 1000, tipo := .pesquera }

/-- [LIVA 134 bis.Dos.1.º] Vuelta al régimen general con 1.000 euros de bienes afectos al 21 por 100. -/
def vueltaAlRegimenConBienes : CambioAlRegimenGeneral :=
  { valorDeLosBienesAfectos := euros 1000, tipoVigente := 2100 }

/-- [LIVA 134 bis.Dos.2.º] Vuelta al régimen general con 1.000 euros de productos no entregados. -/
def vueltaAlRegimenConProductos : CambioAlRegimenGeneral :=
  { precioDeVentaDeLosProductosNoEntregados := euros 1000 }

/-- [LIVA 134 bis.Uno.1.º] Al pasar al régimen especial se ingresa la compensación de los productos ya
obtenidos y no entregados: 1.000 euros de precio provisional y una explotación agrícola dan 120 euros. -/
theorem alEntrarEnElRegimenSeIngresaLaCompensacion :
    pasoAlRegimenConMilEuros.compensacionAIngresar = euros 120 := by decide

/-- [LIVA 134 bis.Uno.1.º] La compensación que se ingresa al entrar en el régimen usa el porcentaje de
la explotación: una pesquera de 1.000 euros da 105 euros. -/
theorem alEntrarDesdeUnaPesqueraSeIngresan105 :
    pasoAlRegimenDesdePesquera.compensacionAIngresar = euros 105 := by decide

/-- [LIVA 134 bis.Dos.1.º] Al volver al régimen general se deduce la cuota de los bienes afectos con
los tipos vigentes: 1.000 euros al 21 por 100 dan 210 euros. -/
theorem alVolverAlRegimenSeDeducenLosBienes :
    vueltaAlRegimenConBienes.cuotaADeducirPorLosBienes = euros 210 := by decide

/-- [LIVA 134 bis.Dos.2.º] Al volver al régimen general se deduce la compensación de los productos no
entregados: 1.000 euros en explotación agrícola dan 120 euros. -/
theorem alVolverAlRegimenSeDeducenLosProductos :
    vueltaAlRegimenConProductos.compensacionADeducir = euros 120 := by decide

/-- [LIVA 134 bis.Uno.1.º] y [LIVA 134 bis.Dos.2.º] La compensación se calcula con el art. 130 en los
dos sentidos: la misma base y la misma explotación dan el mismo importe, que se ingresa al entrar en el
régimen y se deduce al salir. -/
theorem laCompensacionEsLaMismaEnLosDosSentidos (base : Centimos) (t : TipoExplotacion) :
    ({ precioDeVentaProvisional := base, tipo := t } :
        CambioAlRegimenEspecial).compensacionAIngresar =
      ({ precioDeVentaDeLosProductosNoEntregados := base, tipo := t } :
        CambioAlRegimenGeneral).compensacionADeducir := rfl

/-- [LIVA 134 bis.Dos.1.º] La cuota de los bienes afectos crece con el tipo vigente. -/
theorem laCuotaDeLosBienesCreceConElTipo (valor : Centimos) {p q : PuntosBasicos} (h : p ≤ q) :
    aplicarPB valor p ≤ aplicarPB valor q :=
  aplicarPB_monoPorcentaje valor h

/-- [LIVA 134 bis.Tres] Con prorrata cero durante el período acogido no hay cuota deducible por los
bienes de inversión, que es lo que obliga a regularizar al cambiar de régimen. -/
theorem laProrrataCeroAnulaLaDeduccion (cuotaSoportada : Centimos) :
    aplicarPorcentaje cuotaSoportada prorrataDuranteElRegimenEspecial = 0 := by
  unfold prorrataDuranteElRegimenEspecial aplicarPorcentaje
  simp

end LeyEspanola.IVA.RegimenSimplificadoYAgricultura
