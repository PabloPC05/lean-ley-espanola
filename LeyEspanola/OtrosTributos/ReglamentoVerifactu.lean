import LeyEspanola.Nucleo.Calendario
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.OtrosTributos.Tipos
import LeyEspanola.LGT.Prescripcion

/-!
# Reglamento de los sistemas informáticos de facturación (Veri*factu)

Se formaliza el **Real Decreto 1007/2023, de 5 de diciembre, por el que se aprueba el Reglamento que
establece los requisitos que deben adoptar los sistemas y programas informáticos o electrónicos que
soporten los procesos de facturación de empresarios y profesionales, y la estandarización de formatos
de los registros de facturación**: `fuentes/es/BOE-A-2023-24840.md`, texto consolidado a 25/11/2026
descargado del BOE, porque la norma no figura en legalize-es. En las citas, `[RVF n]` es el artículo
del reglamento anexo y `[RD ...]` una disposición del real decreto.

## Qué se formaliza

* el objeto y el ámbito territorial: aplicación en todo el territorio español, salvaguarda de los
  regímenes forales, regla del domicilio fiscal y conversión de las referencias al IVA en el IGIC y
  el IPSI ([RVF 1.1], [RVF 1.2], [RVF 1.3]);
* el régimen jurídico como lista de fuentes ([RVF 2]);
* el ámbito subjetivo: las cuatro clases de obligados del apartado 1 y la regla de que usar el
  sistema solo para una parte de la actividad no excluye, la exclusión de las entidades exentas del
  art. 9.1 LIS y el alcance de las parcialmente exentas ([RVF 3.1]); la sujeción de los productores y
  comercializadores del apartado 2 como título distinto y acumulable al del apartado 1 ([RVF 3.2]); y
  la exclusión de quien lleva los libros registro del art. 62.6 RIVA, es decir, el Suministro
  Inmediato de Información ([RVF 3.3]);
* el ámbito objetivo y sus tres exclusiones ([RVF 4]);
* la resolución de no aplicación, su carácter temporal, su cese y su alcance a todas o a alguna de
  las obligaciones ([RVF 5]) y la delegación del cumplimiento sin exención de responsabilidad
  ([RVF 6]);
* las dos opciones de sistema, la compartición con registros diferenciados y el cumplimiento de la
  normativa de protección de datos ([RVF 7]);
* los requisitos del sistema: las seis características de los registros, la capacidad de remisión con
  los ocho adverbios del párrafo segundo, la detección y el aviso de las alteraciones, el plazo de
  conservación y las reglas de integridad, trazabilidad y conservación ([RVF 8.1], [RVF 8.2],
  [RVF 8.2.a], [RVF 8.2.b], [RVF 8.2.c]), el registro de eventos ([RVF 8.3]) y la disociación del
  acceso ([RVF 8.4]);
* la generación del registro de alta antes o a la vez que la factura ([RVF 9]), su contenido letra a
  letra y la regla de los importes en euros ([RVF 10.1], [RVF 10.2]), el registro de anulación y el
  encadenamiento de su contenido ([RVF 11.1], [RVF 11.2.e]) y la huella o «hash» y la firma
  electrónica ([RVF 12]);
* el **encadenamiento** de los registros por la huella del anterior ([RVF 10.1.ñ], [RVF 11.2.e],
  [RVF 8.2.b]) y su alcance: qué alteraciones detecta la cadena y cuál no;
* la declaración responsable del productor ([RVF 13.1] a [RVF 13.4]) y las facultades de
  verificación de la Administración ([RVF 14.1] a [RVF 14.3]);
* la **modalidad VERI*FACTU** frente al sistema no verificable: cuándo un sistema es verificable
  ([RVF 16.1]), la presunción de cumplimiento por diseño y la exclusión de la copia del art. 14.2
  ([RVF 16.2]), la dispensa de firma electrónica ([RVF 16.3]), la consideración de la aplicación
  informática de la Administración como sistema verificable «a todos sus efectos» ([RVF 16.4]), la
  opción y su duración mínima ([RVF 16.5]) y el estándar propio de la remisión voluntaria del
  art. 15, que es menor que el del art. 16.1 ([RVF 15]);
* la remisión de información por el receptor de la factura ([RVF 17.1], [RVF 17.2]);
* las disposiciones del real decreto: la autorización que dispensa datos ([RD DA1]), las agencias de
  viajes ([RD DA2]), la integración en los libros registro ([RD DA3]), las tres modificaciones del
  Reglamento de facturación —código «QR», frase «VERI*FACTU» y presunción de autenticidad—
  ([RD DF1]), el título competencial ([RD DF2]), el desarrollo por orden ministerial ([RD DF3]) y
  los **plazos de adaptación vigentes** tras las reformas ([RD DF4]).

## Simplificaciones

* La huella o «hash» es una mezcla lineal de los datos del registro, no el algoritmo que fije la
  orden ministerial; basta para que el encadenamiento y la detección de alteraciones sean
  comprobables por el kernel.
  Caso: cambiar el importe de un registro y recalcular su huella deja de casar con la huella del
  anterior que guarda el registro siguiente, y la cadena no valida.
  Fuente: [RVF 12] y [RD DF3.e], que remiten la política de firma y las especificaciones de la
  huella a la orden ministerial.
* El registro guarda del anterior solo su huella, y no el número, la serie ni la fecha que el
  art. 10.1.ñ enumera además: en el modelo esos datos ya están en el registro precedente de la cadena
  y el enlace se comprueba por la huella, que es lo que el precepto talla.
  Caso: la cadena de tres facturas valida con solo las huellas y deja de validar si se cambia el
  importe de una de ellas y se recalcula su huella, porque el registro siguiente la busca por la
  anterior.
  Fuente: [RVF 10.1.ñ] y [RVF 11.2.e], que piden «parte de la huella o hash de dicho registro
  anterior».
* La firma electrónica se modela como un dato presente o ausente, no como un certificado cualificado
  ni como una firma verificable criptográficamente.
  Caso: un sistema no verificable con huella pero sin firma incumple el art. 12; el mismo sistema
  marcado como verificable cumple, porque el art. 16.3 le dispensa de firmar.
  Fuente: [RVF 12], [RVF 16.3].
* Los plazos se cuentan con un `Calendario` de días naturales (un mes son 30 días) y todas las fechas
  de referencia —entrada en vigor del real decreto, de la orden técnica de la DF3 y de la que sirva de
  dies a quo al plazo de los obligados del art. 3.1, que la DF4 no fija y que la norma remitida ha de
  dar— se reciben como parámetros, no se deducen del texto.
  Caso: con la orden técnica en vigor el día 100 del modelo, los nueve meses de los productores
  vencen el día 370 y, recibido un plazo de veinticuatro meses para los obligados, el 820.
  Fuente: [RD DF4]; la convención de cómputo, en `LeyEspanola/Nucleo/Calendario.lean`.
* El plazo de adaptación de los obligados del art. 3.1 y el umbral que lo escalona no constan en el
  real decreto: su DF4, párrafo segundo, los remite a la disposición final cuarta del Real Decreto
  238/2026, de 25 de marzo, que no está en `fuentes/`. Se reciben en `PlazosDeAdaptacion` y el módulo
  no afirma cifra alguna sobre ellos.
  Caso: el módulo no puede decir si el obligado se adapta a los doce o a los veinticuatro meses; lo
  determina quien aporte los meses de la norma remitida.
  Fuente: [RD DF4], párrafo segundo.
* Las entidades exentas y parcialmente exentas del Impuesto sobre Sociedades se modelan por clase y
  por el hecho de que la operación genere rentas sujetas y no exentas; no se comprueba el art. 9 de
  la Ley 27/2014, que este módulo no formaliza.
  Caso: una entidad parcialmente exenta que documenta una operación exenta del IS queda fuera del
  reglamento para esa operación, y dentro para las que generan renta sujeta y no exenta.
  Fuente: [RVF 3.1.a], párrafos segundo y tercero; Ley 27/2014, art. 9, apartados 1 a 4.
* El registro de facturación de anulación se modela con los campos que intervienen en el encadenamiento
  y en la huella ([RVF 11.2.c], [RVF 11.2.e]); los demás del apartado 2 —quién genera el registro, la
  fecha de la factura anulada, el código del sistema y las características adicionales— no se enumeran
  uno a uno porque no alteran ningún resultado del modelo.
  Caso: dos anulaciones que solo difieran en el código de identificación del sistema informático dan
  la misma huella en el modelo y huellas distintas en el sistema real.
  Fuente: [RVF 11.2], letras a) a h).

## Interpretaciones

* La DF4, párrafo segundo, remite el plazo de los obligados del art. 3.1 a «la letra b) del apartado
  1 de la disposición final cuarta del Real Decreto 238/2026»: el precepto no fija el plazo, lo toma
  de una norma ajena que no está en `fuentes/` y que este módulo no puede leer. Los meses se reciben
  en `PlazosDeAdaptacion` y la única bifurcación que el modelo decide es si se aplica además el
  escalonamiento por volumen de operaciones de la letra a) —que el párrafo no cita— o solo la letra
  b), lectura literal adoptada por defecto en `Criterios.plazoEscalonado`.
  Caso: con `plazoEscalonado := false` el módulo no distingue al obligado que supera el umbral del
  que no; con `true` les aplica los meses que se hayan recibido para cada tramo.
  Fuente: [RD DF4], párrafo segundo.
* La DF4, párrafo tercero, exceptúa los sistemas «incluidos en los contratos de mantenimiento
  plurianual contratados antes de este último plazo»: se entiende antes del vencimiento de los nueve
  meses, no antes de su inicio, de modo que un contrato firmado en el mes quinto queda dentro de la
  excepción. La fecha de adaptación de esos sistemas es la de los obligados del art. 3.1.
  Caso: el productor que firma el mantenimiento en el mes quinto adapta ese sistema a los
  veinticuatro meses; el que lo firma en el mes décimo ya tenía que haber adaptado el producto a los
  nueve.
  Fuente: [RD DF4], párrafos segundo y tercero.
* El art. 1.3 no considera forales Canarias, Ceuta y Melilla —tienen «especialidades» en su normativa
  específica, no concierto ni convenio—, de modo que el reglamento se aplica allí y las referencias
  al IVA se leen como referencias al IGIC y al IPSI.
  Caso: un empresario con domicilio fiscal en Las Palmas está sujeto al reglamento, y el régimen de
  IVA que declare en el registro de alta se entiende referido al IGIC.
  Fuente: [RVF 1.3], párrafos primero y tercero, que remite a la «normativa específica» de Canarias,
  Ceuta y Melilla; de las dos, solo la Ley 20/1991, del IGIC (`BOE-A-1991-14463`), está en `fuentes/`.
* El art. 4, apartado 3, exige para excluir la operación que se lleven los libros registro conforme al
  art. 62.6 del Reglamento del IVA; sin esa condición la factura expedida por el destinatario o por un
  tercero no queda fuera del reglamento. La exclusión es, por tanto, conjunción de dos hechos y no
  disyunción. El texto no aclara si la llevanza se predica del destinatario o tercero que expide la
  factura —sujeto gramatical de la frase— o del obligado por la operación; el modelo lo imputa al
  obligado, que es el sujeto del reglamento, y de ahí que la condición del 4.3 quede absorbida por la
  exclusión general del art. 3.3 cuando se trata del Suministro Inmediato de Información.
  Caso: una factura expedida por el destinatario de un obligado que no lleva el Suministro Inmediato
  de Información sí genera registro de facturación.
  Fuente: [RVF 4.3], que la condiciona con «siempre y cuando lleven sus libros registros en
  los términos establecidos en el artículo 62.6».
* El art. 8.2.c remite la conservación al «plazo previsto en la Ley 58/2003»: es el plazo general de
  prescripción de cuatro años del art. 66 LGT, que se toma de `LeyEspanola.LGT.Prescripcion.aniosGenerales` en
  lugar de repetirlo.
  Caso: el registro de una factura de 2027 ha de conservarse, como mínimo, hasta 2031.
  Fuente: [RVF 8.2.c]; Ley 58/2003, art. 66, y `LeyEspanola/LGT/Prescripcion.lean`.

## Dudas y fricciones

* Fricción: [RVF 8.2.b] pide registros «encadenados» con un rastro que se siga «desde el primero al
  último», y [RVF 10.1.ñ] y [RVF 11.2.e] solo exigen el enlace con el registro inmediatamente
  anterior: el modelo comprueba la propiedad global (la cadena entera) porque es la que da sentido a
  la trazabilidad, y el enlace local porque es el único dato que el registro lleva.
  Caso: tres facturas encadenadas de la primera a la tercera validan; si se suprime la segunda sin
  re-encadenar la tercera, esta queda sin enlace y la cadena no valida, y si se re-encadena a la huella
  de la primera sí valida, que es el límite del requisito.
  Fuente: [RVF 8.2.b], [RVF 10.1.ñ], [RVF 11.2.e].
* Duda: [RVF 8.2.c] remite la conservación de los registros al «plazo previsto en la Ley 58/2003», que
  el modelo toma del plazo general de prescripción del art. 66 —cuatro años—. Ese artículo regula la
  prescripción de derechos y no un deber de conservación, de modo que el plazo podría ser otro si otra
  regla de la Ley General Tributaria lo fijara.
  Caso: un registro de 2027 conservado hasta 2031 cumple con el modelo; si la Ley General Tributaria
  fijara un plazo mayor para conservar los registros de facturación, ese mismo registro incumpliría.
  Fuente: [RVF 8.2.c]; Ley 58/2003, art. 66.
* Duda: [RVF 16.5] fija una duración mínima de la opción por VERI*FACTU, pero los «plazos y forma de
  renunciar» se remiten a la orden ministerial de la [RD DF3.j], que el texto no dicta: el modelo
  comprueba la duración mínima y deja la renuncia como desarrollo pendiente.
  Caso: quien empieza a remitir en 2027 no puede abandonar VERI*FACTU durante 2027, y el módulo no
  dice en qué fecha de 2028 podría hacerlo.
  Fuente: [RVF 16.5] y [RD DF3.j].

## No formalizado

- [RD pr] y [RVF pr] no formalizados: la exposición de motivos, que ocupa los apartados I a III del
  real decreto, no contiene reglas comprobables.
- [RD DISPONGO] y [RD Firma] no formalizados: la fórmula de promulgación y la firma no tienen régimen
  jurídico propio.
- [RVF 10.1.o] no formalizado en su literalidad: los «otros datos referentes al sistema informático»
  que permiten conocer sus características e instalación no están enumerados y se modelan como el
  código de identificación del sistema, sin lista cerrada.
- [RVF 5] no formalizado en su último párrafo: que las resoluciones «podrán establecer condiciones
  especiales para cada autorización» es una habilitación a la resolución, sin condición de validez que
  el modelo pueda comprobar.
- [RVF 8.3] no formalizado en su párrafo segundo: las «características que se determinen» para el
  registro de eventos y su contenido se remiten a la orden ministerial y el texto no las fija.
- [RVF 10.1.c] no formalizado en su segundo párrafo: la identificación del destinatario o tercero del
  art. 6 que utilice un sistema del art. 7 se modela dentro del campo `indicacionDeQuienExpide`, sin
  NIF propio.
- [RVF 14.1] no formalizado en su literalidad: los «requisitos, formalidades y límites» de la Ley
  General Tributaria y del Reglamento de gestión e inspección se citan como marco y no se reproducen.
- [RVF 17.1] no formalizado en su párrafo segundo: que la sede electrónica o la aplicación muestre los
  datos del código «QR» en formato legible es un deber de la Agencia, no del emisor ni del receptor, y
  el modelo no tiene contra quién comprobarlo.
- [RD DA3] no formalizado en su párrafo primero: el mandato de desarrollar la integración de los
  registros en los libros registro «dentro del plazo señalado en el segundo párrafo de la disposición
  final cuarta» se modela como lista de deberes de la Agencia, sin plazo propio, porque el plazo es el
  de la DF4 y este módulo no lo fija.
- [RD DF1] no formalizado en el párrafo segundo de su apartado Uno: que en la factura electrónica la
  representación gráfica del código «QR» pueda sustituirse por el contenido que representa es una
  alternativa de formato, no una regla de conducta.
-/

namespace LeyEspanola.OtrosTributos.ReglamentoVerifactu

open LeyEspanola

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [RD DF4] El plazo de adaptación de los obligados del art. 3.1 se toma de la letra b) del
  apartado 1 de la disposición final cuarta del Real Decreto 238/2026; ¿se aplica también la letra a)
  de ese apartado, que el párrafo segundo no cita y que escalona el plazo por volumen de operaciones?
  `false` = solo la letra b) (lectura literal, adoptada); `true` = el escalonamiento entero. Los meses
  de cada tramo son parámetros y se reciben en `PlazosDeAdaptacion`.
  Caso: con `false` el obligado que supera el umbral de volumen de operaciones se adapta como el que
  no lo supera; con `true` cada uno se adapta en los meses recibidos para su tramo.
  Fuente: [RD DF4], párrafo segundo. -/
  plazoEscalonado : Bool := false

/-! ## Aprobación del reglamento anexo (artículo único del real decreto) -/

/-- [RD único] El real decreto aprueba el reglamento «cuyo texto se incluye a continuación»: los
diecisiete artículos que formaliza este módulo son el anexo del real decreto y no una norma
independiente. -/
def articulosDelReglamentoAnexo : List Nat :=
  [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17]

theorem el_reglamento_anexo_tiene_diecisiete_articulos :
    articulosDelReglamentoAnexo.length = 17 := by decide

/-! ## Objeto y ámbito territorial (art. 1) -/

/-- [RVF 1.2] Acciones que integran la expedición de facturas; el conjunto de hardware y software que
las realiza es el sistema informático de facturación. -/
inductive Accion where
  /-- Admitir la entrada de información de facturación por cualquier método. -/
  | admitirEntrada
  /-- Conservar la información de facturación, en el propio sistema o fuera de él. -/
  | conservar
  /-- Procesar la información de facturación para producir otros resultados derivados. -/
  | procesar
  deriving Repr, DecidableEq

/-- [RVF 1.2] Las tres acciones que definen el sistema informático de facturación. -/
def accionesDefinitorias : List Accion := [.admitirEntrada, .conservar, .procesar]

/-- [RVF 1.2] ¿Realiza el sistema las tres acciones del precepto y, por tanto, es un sistema
informático de facturación?
Interpretación: «el conjunto de hardware y software utilizado para expedir facturas mediante la
realización de las siguientes acciones» se lee como conjunción —el sistema ha de admitir, conservar y
procesar— y no como disyunción de tres supuestos alternativos, porque las letras a), b) y c) describen
fases del mismo proceso de facturación y no clases de sistema.
Caso: un programa que solo archiva facturas ya expedidas por otro, sin admitir su entrada ni procesar
la información, no es sistema informático de facturación y queda fuera del reglamento.
Fuente: [RVF 1.2], párrafos segundo y tercero, y el objeto del [RVF 1.1], que impone las seis
garantías sobre los registros a todo sistema «utilizado» para facturar. -/
def EsSistemaDeFacturacion (acciones : List Accion) : Prop :=
  accionesDefinitorias.all (fun a => acciones.contains a) = true

instance (acciones : List Accion) : Decidable (EsSistemaDeFacturacion acciones) :=
  inferInstanceAs (Decidable (_ = true))

theorem sin_procesar_no_hay_sistema_de_facturacion :
    ¬ EsSistemaDeFacturacion [.admitirEntrada, .conservar] := by decide

example : EsSistemaDeFacturacion [.procesar, .conservar, .admitirEntrada] := by decide

/-- Territorio donde está el domicilio fiscal del obligado, a efectos del art. 1.3. -/
inductive Territorio where
  /-- Territorio común. -/
  | comun
  /-- Islas Canarias: territorio común con especialidades y con IGIC en lugar de IVA. -/
  | canarias
  /-- Ceuta y Melilla: territorio común con especialidades y con IPSI en lugar de IVA. -/
  | ceutaMelilla
  /-- Territorio histórico del País Vasco, con concierto económico. -/
  | paisVasco
  /-- Comunidad Foral de Navarra, con convenio económico. -/
  | navarra
  deriving Repr, DecidableEq

/-- [RVF 1.3] ¿Hay régimen tributario foral de concierto o convenio en este territorio? -/
def Territorio.Foral : Territorio → Bool
  | .paisVasco | .navarra => true
  | _ => false

/-- [RVF 1.3], párrafo segundo: el reglamento se aplica a los obligados del art. 3 cuando tienen su
domicilio fiscal en territorio común, de modo que el domicilio foral queda para la normativa foral. -/
def Territorio.EsTerritorioComun : Territorio → Bool
  | .paisVasco | .navarra => false
  | _ => true

/-- [RVF 1.3] ¿Alcanza el reglamento al obligado por razón de su domicilio fiscal? -/
def AplicableEn (t : Territorio) : Prop := t.EsTerritorioComun = true

instance (t : Territorio) : Decidable (AplicableEn t) := inferInstanceAs (Decidable (_ = true))

example : AplicableEn .comun := by decide
example : AplicableEn .canarias := by decide
example : ¬ AplicableEn .navarra := by decide

theorem el_domicilio_foral_queda_fuera : ¬ AplicableEn .paisVasco ∧ ¬ AplicableEn .navarra := by
  decide

/-- Impuesto indirecto al que se entienden hechas las referencias al IVA del reglamento. -/
inductive ImpuestoIndirecto where
  | iva
  | igic
  | ipsi
  deriving Repr, DecidableEq

/-- [RVF 1.3], párrafo tercero: las referencias al IVA se entienden al Impuesto General Indirecto
Canario en Canarias y al Impuesto sobre la Producción, los Servicios y la Importación en Ceuta y
Melilla. -/
def impuestoIndirectoDe : Territorio → ImpuestoIndirecto
  | .canarias => .igic
  | .ceutaMelilla => .ipsi
  | _ => .iva

theorem los_forales_son_los_del_concierto_y_el_convenio :
    [Territorio.paisVasco, .navarra].all Territorio.Foral = true ∧
      Territorio.Foral .canarias = false := by decide

theorem las_islas_leen_el_iva_como_igic_o_ipsi :
    impuestoIndirectoDe .canarias = .igic ∧ impuestoIndirectoDe .ceutaMelilla = .ipsi := by
  decide

/-! ## Régimen jurídico (art. 2) -/

/-- [RVF 2] Normas por las que se rigen los sistemas informáticos de facturación y su utilización. -/
inductive NormaRectora where
  | reglamento
  | reglamentoDeFacturacion
  | disposicionesDeDesarrollo
  deriving Repr, DecidableEq

/-- [RVF 2] Las tres fuentes del régimen jurídico del sistema. -/
def fuentesRectoras : List NormaRectora :=
  [.reglamento, .reglamentoDeFacturacion, .disposicionesDeDesarrollo]

theorem el_reglamento_de_facturacion_tambien_rige_el_sistema :
    fuentesRectoras.contains .reglamentoDeFacturacion = true := by decide

/-! ## Ámbito subjetivo (art. 3) -/

/-- [RVF 3.1] Clases de obligados tributarios del apartado 1 del art. 3. Los productores y
comercializadores del apartado 2 no son una clase más de esta lista: se modelan aparte, en
`Obligado.esProductor`, porque una misma entidad puede estar sujeta por los dos títulos a la vez. -/
inductive ClaseObligado where
  /-- [RVF 3.1.a], párrafo primero: contribuyente del Impuesto sobre Sociedades. -/
  | sociedadIS
  /-- [RVF 3.1.a], párrafo segundo: entidad exenta del art. 9.1 de la Ley 27/2014. -/
  | sociedadISExenta
  /-- [RVF 3.1.a], párrafo tercero: entidad parcialmente exenta del art. 9.2 a 4 de la Ley 27/2014. -/
  | sociedadISParcial
  /-- [RVF 3.1.b]: contribuyente del IRPF que desarrolla actividades económicas. -/
  | personaFisica
  /-- [RVF 3.1.c]: contribuyente del IRNR con establecimiento permanente. -/
  | noResidente
  /-- [RVF 3.1.d]: entidad en régimen de atribución de rentas que desarrolla actividades
  económicas. -/
  | atribucionDeRentas
  deriving Repr, DecidableEq

/-- [RVF 3.1] ¿Entra la clase del apartado 1 en el ámbito subjetivo? Las entidades exentas del art. 9.1
de la Ley del Impuesto sobre Sociedades «no estarán sometidas a las obligaciones establecidas en este
real decreto» ([RVF 3.1.a]). -/
def ClaseObligado.EnAmbito : ClaseObligado → Prop
  | .sociedadISExenta => False
  | _ => True

instance (c : ClaseObligado) : Decidable c.EnAmbito := by
  cases c <;> simp only [ClaseObligado.EnAmbito] <;> infer_instance

/-- [RVF 3.1.b] [RVF 3.1.d] La pertenencia al ámbito exige desarrollar actividades económicas en el
IRPF y en las entidades en atribución de rentas. -/
def ClaseObligado.ExigeActividadEconomica : ClaseObligado → Bool
  | .personaFisica | .atribucionDeRentas => true
  | _ => false

/-- [RVF 3.1.a], párrafo tercero: las entidades parcialmente exentas están sometidas «exclusivamente
por las operaciones que generen rentas que estén sujetas y no exentas del Impuesto». -/
def ClaseObligado.SoloPorOperacionGravada : ClaseObligado → Bool
  | .sociedadISParcial => true
  | _ => false

/-- [RVF 3.1] Datos del obligado tributario que deciden la sujeción al reglamento. -/
structure Obligado where
  /-- [RVF 3.1] Clase del apartado 1 del art. 3. -/
  clase31 : ClaseObligado := .sociedadIS
  /-- [RVF 3.2] Es productor o comercializador de los sistemas informáticos del art. 1; la sujeción
  por este título es independiente de la del art. 3.1 y alcanza solo a sus actividades de producción
  y comercialización. -/
  esProductor : Bool := false
  /-- [RVF 3.1.b] [RVF 3.1.d] Desarrolla actividades económicas. -/
  actividadEconomica : Bool := true
  /-- [RVF 3.1.a] La operación genera rentas sujetas y no exentas del Impuesto sobre Sociedades. -/
  rentaSujetaYNoExenta : Bool := true
  /-- [RVF 3.3] Lleva los libros registro conforme al art. 62.6 del Reglamento del IVA. -/
  suministroInmediato : Bool := false
  /-- [RVF 1.3] Domicilio fiscal. -/
  domicilio : Territorio := .comun
  /-- [RD DF4] Volumen de operaciones del año natural inmediato anterior, en céntimos. El real decreto
  no menciona este dato: solo interviene si se aplica el umbral que la disposición final cuarta del
  Real Decreto 238/2026 escalona (`PlazosDeAdaptacion.umbralVolumenOperaciones`). -/
  volumenOperaciones : Centimos := 0
  deriving Repr, DecidableEq

/-- [RVF 3.1] El obligado está en el ámbito subjetivo del reglamento, con las precisiones del
apartado 1: la actividad económica en el IRPF y en la atribución de rentas, y la operación gravada en
las entidades parcialmente exentas. El párrafo primero precisa que el reglamento alcanza a quien
utilice el sistema «aunque solo [lo use] para una parte de su actividad»: esa regla no añade ninguna
condición que comprobar, porque el precepto no exige que el sistema cubra toda la actividad, y por eso
el predicado no la recoge como requisito. -/
def EnAmbitoSubjetivo (o : Obligado) : Prop :=
  o.clase31.EnAmbito ∧
    (o.clase31.ExigeActividadEconomica = false ∨ o.actividadEconomica = true) ∧
    (o.clase31.SoloPorOperacionGravada = false ∨ o.rentaSujetaYNoExenta = true)

instance (o : Obligado) : Decidable (EnAmbitoSubjetivo o) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

theorem la_entidad_exenta_no_esta_en_el_ambito (o : Obligado) (h : o.clase31 = .sociedadISExenta) :
    ¬ EnAmbitoSubjetivo o := by
  simp [EnAmbitoSubjetivo, ClaseObligado.EnAmbito, h]

theorem la_parcialmente_exenta_solo_entra_por_la_operacion_gravada (o : Obligado)
    (h : o.clase31 = .sociedadISParcial) (hr : o.rentaSujetaYNoExenta = false) :
    ¬ EnAmbitoSubjetivo o := by
  simp [EnAmbitoSubjetivo, ClaseObligado.EnAmbito, ClaseObligado.SoloPorOperacionGravada, h, hr]

theorem el_irpf_sin_actividad_economica_no_entra :
    ¬ EnAmbitoSubjetivo { clase31 := .personaFisica, actividadEconomica := false } := by decide

example : EnAmbitoSubjetivo { clase31 := .noResidente } := by decide

/-- [RVF 3.2] Los productores y comercializadores están sujetos solo «en las cuestiones relativas a
sus respectivas actividades de producción y comercialización de los sistemas informáticos puestos a
disposición de los obligados tributarios mencionados en el apartado 1». -/
def SujetoComoProductor (o : Obligado) : Prop := o.esProductor = true

instance (o : Obligado) : Decidable (SujetoComoProductor o) := inferInstanceAs (Decidable (_ = _))

/-- [RVF 3] La sujeción al reglamento por cualquiera de los dos títulos del art. 3: el apartado 1
—quien utiliza el sistema para expedir sus facturas— o el apartado 2 —quien produce o comercializa
los sistemas—. Las dos sujeciones son independientes y pueden concurrir en la misma entidad. -/
def SujetoAlReglamento (o : Obligado) : Prop := EnAmbitoSubjetivo o ∨ SujetoComoProductor o

instance (o : Obligado) : Decidable (SujetoAlReglamento o) := inferInstanceAs (Decidable (_ ∨ _))

/-- [RVF 3.2] Una sociedad que expide sus propias facturas y además produce sistemas está sujeta por
los dos títulos a la vez, que es lo que el precepto no excluye. -/
theorem el_productor_que_expide_sus_facturas_esta_sujeto_por_los_dos_titulos :
    EnAmbitoSubjetivo { clase31 := .sociedadIS, esProductor := true } ∧
      SujetoComoProductor { clase31 := .sociedadIS, esProductor := true } := by decide

/-- [RVF 3.1.a] [RVF 3.2] La exclusión de las entidades exentas del art. 9.1 de la Ley 27/2014 opera
dentro del apartado 1 del art. 3: la entidad exenta sigue sujeta como productora si lo es. -/
theorem la_exenta_sigue_sujeta_como_productora :
    SujetoComoProductor { clase31 := .sociedadISExenta, esProductor := true } ∧
      ¬ EnAmbitoSubjetivo { clase31 := .sociedadISExenta, esProductor := true } := by decide

example : ¬ SujetoComoProductor ({ clase31 := .sociedadIS } : Obligado) := by decide
example : SujetoAlReglamento { clase31 := .sociedadISExenta, esProductor := true } := by decide
example : ¬ SujetoAlReglamento { clase31 := .sociedadISExenta } := by decide

/-- [RVF 3.3] El reglamento no se aplica a los contribuyentes que lleven los libros registro «en los
términos establecidos en el apartado 6 del artículo 62 del Reglamento del Impuesto sobre el Valor
Añadido», es decir, los acogidos al Suministro Inmediato de Información. -/
def ExcluidoPorSuministroInmediato (o : Obligado) : Prop := o.suministroInmediato = true

instance (o : Obligado) : Decidable (ExcluidoPorSuministroInmediato o) :=
  inferInstanceAs (Decidable (_ = true))

example : ExcluidoPorSuministroInmediato { suministroInmediato := true } := by decide
example : ¬ ExcluidoPorSuministroInmediato ({ suministroInmediato := false } : Obligado) := by decide

/-! ## Ámbito objetivo (art. 4) -/

/-- [RVF 4] Operación documentada en factura, a efectos de las exclusiones del art. 4. -/
structure Operacion where
  /-- [RVF 4.1] La operación es de las de la disposición adicional tercera del Reglamento de
  facturación —entregas de energía eléctrica documentadas por el operador del sistema— o de la sexta
  —facturas expedidas por la Comisión Nacional de Energía en nombre y por cuenta de productores y
  distribuidores—. -/
  deAdicionalTerceraOSextaROF : Bool := false
  /-- [RVF 4.2] La operación la realiza un establecimiento permanente situado en el
  extranjero. -/
  deEstablecimientoPermanenteEnElExtranjero : Bool := false
  /-- [RVF 4.3] La factura la expide materialmente el destinatario o un tercero por
  disposiciones normativas de obligado cumplimiento. -/
  facturadaPorDestinatarioOTercero : Bool := false
  /-- [RVF 4.3], condición final: el obligado lleva los libros registro del art. 62.6 del
  Reglamento del IVA. -/
  librosRegistroArt62_6RIVA : Bool := false
  deriving Repr, DecidableEq

/-- [RVF 4] La operación queda fuera del reglamento: las tres exclusiones de los apartados 1 a 3, con
la doble condición que el apartado 3 impone a la factura expedida por el destinatario o un tercero. -/
def ExcluidaPorAmbitoObjetivo (op : Operacion) : Prop :=
  op.deAdicionalTerceraOSextaROF = true ∨
    op.deEstablecimientoPermanenteEnElExtranjero = true ∨
    (op.facturadaPorDestinatarioOTercero = true ∧ op.librosRegistroArt62_6RIVA = true)

instance (op : Operacion) : Decidable (ExcluidaPorAmbitoObjetivo op) :=
  inferInstanceAs (Decidable (_ ∨ _ ∨ _))

example : ExcluidaPorAmbitoObjetivo
    { deEstablecimientoPermanenteEnElExtranjero := true } := by decide
example : ¬ ExcluidaPorAmbitoObjetivo ({} : Operacion) := by decide

theorem la_autofactura_exige_ademas_llevar_los_libros_del_62_6 (op : Operacion)
    (hf : op.facturadaPorDestinatarioOTercero = true)
    (hl : op.librosRegistroArt62_6RIVA = false)
    (h1 : op.deAdicionalTerceraOSextaROF = false)
    (h2 : op.deEstablecimientoPermanenteEnElExtranjero = false) :
    ¬ ExcluidaPorAmbitoObjetivo op := by
  simp [ExcluidaPorAmbitoObjetivo, hf, hl, h1, h2]

theorem la_autofactura_con_libros_del_62_6_queda_fuera (op : Operacion)
    (hf : op.facturadaPorDestinatarioOTercero = true)
    (hl : op.librosRegistroArt62_6RIVA = true) : ExcluidaPorAmbitoObjetivo op := by
  simp [ExcluidaPorAmbitoObjetivo, hf, hl]

/-! ## Aplicación del reglamento (arts. 1, 3 y 4) -/

/-- [RVF 1.3] [RVF 3.1] [RVF 3.3] [RVF 4] El reglamento se aplica a la operación: el obligado está en
el ámbito subjetivo, su domicilio fiscal es de territorio común, no lleva los libros registro del
art. 62.6 del Reglamento del IVA y la operación no está excluida del ámbito objetivo. -/
def Aplicable (o : Obligado) (op : Operacion) : Prop :=
  EnAmbitoSubjetivo o ∧ AplicableEn o.domicilio ∧ ¬ ExcluidoPorSuministroInmediato o ∧
    ¬ ExcluidaPorAmbitoObjetivo op

instance (o : Obligado) (op : Operacion) : Decidable (Aplicable o op) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

example : Aplicable {} {} := by decide

theorem el_sii_deja_fuera_del_reglamento (o : Obligado) (op : Operacion)
    (h : o.suministroInmediato = true) : ¬ Aplicable o op := by
  simp [Aplicable, ExcluidoPorSuministroInmediato, h]

theorem el_domicilio_foral_deja_fuera_del_reglamento (o : Obligado) (op : Operacion)
    (h : o.domicilio = .navarra) : ¬ Aplicable o op := by
  simp [Aplicable, AplicableEn, Territorio.EsTerritorioComun, h]

theorem la_operacion_excluida_queda_fuera_del_reglamento (o : Obligado) (op : Operacion)
    (h : op.deAdicionalTerceraOSextaROF = true) : ¬ Aplicable o op := by
  simp [Aplicable, ExcluidaPorAmbitoObjetivo, h]

/-! ## No aplicación y delegación (arts. 5 y 6) -/

/-- [RVF 5], párrafo segundo: obligaciones del reglamento a las que puede alcanzar la resolución de no
aplicación cuando afecta «a alguna de las obligaciones». -/
inductive Obligacion where
  /-- [RVF 8] Tener el sistema informático con las características y requisitos del art. 8. -/
  | requisitosDelSistema
  /-- [RVF 9] [RVF 10] [RVF 11] Generar y conservar los registros de facturación. -/
  | registrosDeFacturacion
  /-- [RVF 12] Añadir la huella y firmar electrónicamente los registros. -/
  | huellaYFirma
  /-- [RVF 7.a], párrafo segundo: garantizar el cumplimiento del RGPD y de la Ley Orgánica 3/2018. -/
  | proteccionDeDatos
  deriving Repr, DecidableEq

/-- [RVF 5], párrafo segundo: las obligaciones del reglamento que el modelo enumera, que son las que la
resolución puede dejar sin efecto; la relación no es una lista cerrada del precepto, que no las
enumera. -/
def todasLasObligaciones : List Obligacion :=
  [.requisitosDelSistema, .registrosDeFacturacion, .huellaYFirma, .proteccionDeDatos]

/-- [RVF 5] Solicitud de no aplicación del reglamento dirigida al Departamento de Inspección
Financiera y Tributaria de la Agencia Estatal de Administración Tributaria. -/
structure SolicitudNoAplicacion where
  /-- [RVF 5.a] Sectores empresariales o profesionales o contribuyentes determinados, justificados
  por sus prácticas comerciales o administrativas o para evitar perturbaciones. -/
  porPracticasDelSector : Bool := false
  /-- [RVF 5.b] Operaciones con circunstancias excepcionales de índole técnico que imposibilitan el
  cumplimiento. -/
  porCircunstanciasTecnicas : Bool := false
  /-- [RVF 5] La resolución tiene carácter temporal. -/
  temporal : Bool := false
  /-- [RVF 5] Compromiso de realizar las adaptaciones necesarias. -/
  compromisoDeAdaptacion : Bool := false
  /-- [RVF 5] Han desaparecido las circunstancias excepcionales que motivaron la resolución. -/
  circunstanciasDesaparecidas : Bool := false
  /-- [RVF 5], párrafo segundo: la resolución afecta solo a alguna de las obligaciones y no a todas. -/
  soloAlgunaObligacion : Bool := false
  deriving Repr, DecidableEq

/-- [RVF 5], párrafo segundo: obligaciones que la resolución deja sin efecto. La que afecta a todas
alcanza a todas las de `todasLasObligaciones`; la que afecta solo a alguna, a las que la resolución
determine, que se reciben como lista porque el precepto no las enumera. -/
def SolicitudNoAplicacion.alcanza (s : SolicitudNoAplicacion) (alguna : List Obligacion) :
    List Obligacion :=
  if s.soloAlgunaObligacion then alguna else todasLasObligaciones

/-- [RVF 5], párrafo segundo: el alcance de la resolución es admisible cuando lo es total o, siendo
parcial, alcanza al menos a una obligación.
Interpretación: «afectar a todas o a alguna de las obligaciones» se lee como alternativa abierta —el
precepto no enumera las obligaciones ni exige una lista—, de modo que el modelo solo descarta el
alcance vacío, que no dejaría sin efecto ninguna obligación y no sería una resolución de no aplicación
de nada.
Caso: una resolución que solo alcanza a la firma electrónica de los registros es admisible; una que no
alcanza a ninguna obligación no lo es.
Fuente: [RVF 5], párrafo segundo. -/
def SolicitudNoAplicacion.AlcanceAdmisible (s : SolicitudNoAplicacion)
    (alguna : List Obligacion) : Prop :=
  s.soloAlgunaObligacion = false ∨ alguna.isEmpty = false

instance (s : SolicitudNoAplicacion) (alguna : List Obligacion) :
    Decidable (s.AlcanceAdmisible alguna) :=
  inferInstanceAs (Decidable (_ ∨ _))

theorem la_resolucion_total_alcanza_todas_las_obligaciones (s : SolicitudNoAplicacion)
    (alguna : List Obligacion) (h : s.soloAlgunaObligacion = false) :
    s.alcanza alguna = todasLasObligaciones := by
  simp [SolicitudNoAplicacion.alcanza, h]

theorem la_resolucion_parcial_alcanza_solo_lo_que_cita (s : SolicitudNoAplicacion)
    (alguna : List Obligacion) (h : s.soloAlgunaObligacion = true) : s.alcanza alguna = alguna := by
  simp [SolicitudNoAplicacion.alcanza, h]

theorem una_resolucion_parcial_sin_obligaciones_no_es_admisible :
    ¬ ({ soloAlgunaObligacion := true } : SolicitudNoAplicacion).AlcanceAdmisible [] := by decide

example : ({} : SolicitudNoAplicacion).alcanza [.huellaYFirma] = todasLasObligaciones := by decide
example : ({ soloAlgunaObligacion := true } : SolicitudNoAplicacion).alcanza [.huellaYFirma] =
    [.huellaYFirma] := by decide
example : ({ soloAlgunaObligacion := true } : SolicitudNoAplicacion).AlcanceAdmisible
    [.huellaYFirma] := by decide

/-- [RVF 5] La no aplicación procede por alguna de las dos circunstancias de las letras a) y b). -/
def ProcedeNoAplicacion (s : SolicitudNoAplicacion) : Prop :=
  s.porPracticasDelSector = true ∨ s.porCircunstanciasTecnicas = true

instance (s : SolicitudNoAplicacion) : Decidable (ProcedeNoAplicacion s) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [RVF 5] La resolución es concedible si procede por alguna de las dos circunstancias y, cuando es
temporal, va condicionada al compromiso de adaptación. -/
def Concedible (s : SolicitudNoAplicacion) : Prop :=
  ProcedeNoAplicacion s ∧ (s.temporal = false ∨ s.compromisoDeAdaptacion = true)

instance (s : SolicitudNoAplicacion) : Decidable (Concedible s) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [RVF 5] La resolución despliega efectos mientras no se constate la desaparición de las
circunstancias excepcionales que la motivaron; la que no es temporal no está condicionada. -/
def DespliegaEfectos (s : SolicitudNoAplicacion) : Prop :=
  s.temporal = false ∨ s.circunstanciasDesaparecidas = false

instance (s : SolicitudNoAplicacion) : Decidable (DespliegaEfectos s) :=
  inferInstanceAs (Decidable (_ ∨ _))

theorem la_no_aplicacion_temporal_exige_compromiso : ¬ Concedible
    { porCircunstanciasTecnicas := true, temporal := true, compromisoDeAdaptacion := false } := by
  decide

theorem la_no_aplicacion_cesa_al_desaparecer_las_circunstancias : ¬ DespliegaEfectos
    { porCircunstanciasTecnicas := true, temporal := true, compromisoDeAdaptacion := true,
      circunstanciasDesaparecidas := true } := by
  decide

theorem la_no_aplicacion_sin_circunstancias_no_procede :
    ¬ Concedible ({} : SolicitudNoAplicacion) := by decide

example : Concedible { porPracticasDelSector := true } := by decide

/-- [RVF 6] Delegación material del cumplimiento en el destinatario de la operación o en un tercero,
con la misma condición que les reconoce el art. 5 del Reglamento de facturación. -/
structure Delegacion where
  /-- [RVF 6] Hay destinatario o tercero que cumple materialmente. -/
  hayDestinatarioOTercero : Bool := false
  /-- [RVF 6] Concurre en él la misma condición de destinatario o tercero a efectos de facturación. -/
  mismaCondicionQueROF : Bool := false
  /-- [RVF 6] Tiene facultades otorgadas para llevar a cabo el cumplimiento. -/
  facultadesOtorgadas : Bool := false
  deriving Repr, DecidableEq

/-- [RVF 6] La delegación es válida con las tres condiciones del precepto. -/
def DelegacionValida (d : Delegacion) : Prop :=
  d.hayDestinatarioOTercero = true ∧ d.mismaCondicionQueROF = true ∧
    d.facultadesOtorgadas = true

instance (d : Delegacion) : Decidable (DelegacionValida d) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [RVF 6] Quién responde del cumplimiento ante la Administración tributaria. -/
inductive Responsable where
  /-- [RVF 6] El obligado que realiza las entregas de bienes o prestaciones de servicios. -/
  | elObligado
  /-- Alternativa que el precepto descarta con «en cualquier caso, esta posibilidad no exime». -/
  | elDelegado
  deriving Repr, DecidableEq

/-- [RVF 6] Responsable del cumplimiento: el obligado, aunque la ejecución material la lleve el
destinatario o un tercero con facultades otorgadas. La función no consulta la delegación porque el
precepto no admite que la desplace. -/
def responsableDelCumplimiento (_d : Delegacion) : Responsable := .elObligado

/-- [RVF 6] Ninguna delegación, por completa que sea, traslada la responsabilidad al delegado. -/
theorem ninguna_delegacion_traslada_la_responsabilidad (d : Delegacion) :
    responsableDelCumplimiento d ≠ .elDelegado := by
  simp [responsableDelCumplimiento]

example : responsableDelCumplimiento ⟨true, true, true⟩ = .elObligado := by decide

theorem sin_facultades_no_hay_delegacion_valida (d : Delegacion)
    (h : d.facultadesOtorgadas = false) : ¬ DelegacionValida d := by
  simp [DelegacionValida, h]

theorem sin_condicion_de_tercero_no_hay_delegacion_valida (d : Delegacion)
    (h : d.mismaCondicionQueROF = false) : ¬ DelegacionValida d := by
  simp [DelegacionValida, h]

example : DelegacionValida ⟨true, true, true⟩ := by decide
example : ¬ DelegacionValida ⟨true, true, false⟩ := by decide

/-! ## Opciones de sistema (art. 7) -/

/-- [RVF 7] Las dos opciones que el precepto ofrece al obligado tributario. -/
inductive OpcionSistema where
  /-- [RVF 7.a] Un sistema informático propio que cumpla la Ley General Tributaria y el reglamento. -/
  | propio
  /-- [RVF 7.b] La aplicación informática que desarrolle la Administración tributaria. -/
  | aplicacionDeLaAdministracion
  deriving Repr, DecidableEq

/-- [RVF 7.a], párrafo tercero: un mismo sistema puede servir a varios obligados si los registros de
cada uno están diferenciados y se cumplen por separado los requisitos. -/
def SistemaCompartidoValido (registrosDiferenciados requisitosPorSeparado : Bool) : Prop :=
  registrosDiferenciados = true ∧ requisitosPorSeparado = true

instance (a b : Bool) : Decidable (SistemaCompartidoValido a b) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [RVF 7] Las dos opciones del precepto, que son las únicas. -/
def opcionesDeSistema : List OpcionSistema := [.propio, .aplicacionDeLaAdministracion]

theorem el_precepto_ofrece_dos_opciones : opcionesDeSistema.length = 2 := by decide

theorem sin_registros_diferenciados_no_se_comparte : ¬ SistemaCompartidoValido false true := by
  decide

example : SistemaCompartidoValido true true := by decide

/-- [RVF 7.a], párrafo segundo: cuando el sistema trata datos personales ha de garantizar el
cumplimiento del Reglamento General de Protección de Datos y de la Ley Orgánica 3/2018. -/
structure TratamientoDeDatos where
  /-- El sistema trata datos personales. -/
  trataDatosPersonales : Bool := false
  /-- Cumple el RGPD y la Ley Orgánica 3/2018. -/
  cumpleLaNormativaDeProteccionDeDatos : Bool := false
  deriving Repr, DecidableEq

/-- [RVF 7.a] El cumplimiento de la normativa de protección de datos solo se exige cuando el sistema
trata datos personales. -/
def ExigibleLaProteccionDeDatos (t : TratamientoDeDatos) : Prop :=
  t.trataDatosPersonales = true → t.cumpleLaNormativaDeProteccionDeDatos = true

instance (t : TratamientoDeDatos) : Decidable (ExigibleLaProteccionDeDatos t) :=
  inferInstanceAs (Decidable (_ → _))

theorem tratar_datos_personales_sin_cumplir_el_rgpd_incumple :
    ¬ ExigibleLaProteccionDeDatos ⟨true, false⟩ := by decide

example : ExigibleLaProteccionDeDatos ⟨false, false⟩ := by decide

/-! ## Requisitos del sistema informático (art. 8) -/

/-- [RVF 8.1] [RVF 1.1] Las seis características que el sistema debe garantizar sobre los registros de
facturación. -/
structure Garantias where
  integridad : Bool := false
  conservacion : Bool := false
  accesibilidad : Bool := false
  legibilidad : Bool := false
  trazabilidad : Bool := false
  inalterabilidad : Bool := false
  deriving Repr, DecidableEq

/-- [RVF 8.1] Las seis características del precepto, todas exigidas. -/
def Garantias.Completas (g : Garantias) : Prop :=
  g.integridad = true ∧ g.conservacion = true ∧ g.accesibilidad = true ∧
    g.legibilidad = true ∧ g.trazabilidad = true ∧ g.inalterabilidad = true

instance (g : Garantias) : Decidable g.Completas :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _))

/-- [RVF 8.1] [RVF 16.1] Los ocho adverbios con que el precepto describe la remisión a la
Administración tributaria. -/
structure Remision where
  continuada : Bool := false
  segura : Bool := false
  correcta : Bool := false
  integra : Bool := false
  automatica : Bool := false
  consecutiva : Bool := false
  instantanea : Bool := false
  fehaciente : Bool := false
  deriving Repr, DecidableEq

/-- [RVF 8.1] La remisión cumple la forma del precepto: continuada, segura, correcta, íntegra,
automática, consecutiva, instantánea y fehaciente. -/
def Remision.Completa (r : Remision) : Prop :=
  r.continuada = true ∧ r.segura = true ∧ r.correcta = true ∧ r.integra = true ∧
    r.automatica = true ∧ r.consecutiva = true ∧ r.instantanea = true ∧ r.fehaciente = true

instance (r : Remision) : Decidable r.Completa :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _))

/-- Remisión que cumple los ocho adverbios, para los casos de prueba. -/
def remisionPlena : Remision := ⟨true, true, true, true, true, true, true, true⟩

/-- Remisión que no cumple ninguno, para los casos de prueba. -/
def remisionNula : Remision := {}

/-- [RVF 8] Datos del sistema informático de facturación que se comprueban contra el reglamento. -/
structure Sistema where
  /-- [RVF 8.1] Las seis características de los registros. -/
  garantias : Garantias := {}
  /-- [RVF 8.1], párrafo segundo: capacidad de remitir los registros a la Administración. -/
  capacidadRemision : Bool := false
  /-- [RVF 8.1], párrafo segundo: la remisión ha de ser continuada, segura, correcta, íntegra,
  automática, consecutiva, instantánea y fehaciente. -/
  remision : Remision := {}
  /-- [RVF 8.2.a] El sistema detecta cualquier alteración de los registros. -/
  detectaAlteraciones : Bool := false
  /-- [RVF 8.2.a] El sistema avisa de la alteración detectada: el precepto exige las dos cosas, «sin
  que el sistema informático lo detecte y avise de ello». -/
  avisaDeLaAlteracion : Bool := false
  /-- [RVF 8.2.a], párrafo cuarto: proceso técnico fiable que asegura el carácter fidedigno. -/
  procesoTecnicoFiable : Bool := false
  /-- [RVF 8.2.b] Funcionalidades de seguimiento del rastro de forma clara y fiable. -/
  seguimientoDelRastro : Bool := false
  /-- [RVF 8.2.b], párrafo tercero: los datos están correctamente fechados. -/
  datosFechados : Bool := false
  /-- [RVF 8.2.c] Procedimiento de descarga, volcado y archivo seguro. -/
  descargaYArchivoSeguro : Bool := false
  /-- [RVF 8.2.c] Los registros se pueden exportar a un almacenamiento externo en formato
  electrónico legible. -/
  exportable : Bool := false
  /-- [RVF 8.3] Registro de eventos que recoge automáticamente las interacciones y los sucesos. -/
  registroDeEventos : Bool := false
  /-- [RVF 8.4] Acceso disociado de la información confidencial de carácter no patrimonial. -/
  accesoDisociado : Bool := false
  deriving Repr, DecidableEq

/-- [RVF 8.1] [RVF 8.2.a] [RVF 8.2.b] [RVF 8.2.c] [RVF 8.3] [RVF 8.4] El sistema cumple el art. 8:
las seis características, la capacidad de remisión con los ocho adverbios, la detección y el aviso de
alteraciones con proceso técnico fiable, el seguimiento fechado del rastro, la conservación con descarga
y exportación, el registro de eventos y el acceso disociado. -/
def CumpleArt8 (s : Sistema) : Prop :=
  s.garantias.Completas ∧ s.capacidadRemision = true ∧ s.remision.Completa ∧
    s.detectaAlteraciones = true ∧ s.avisaDeLaAlteracion = true ∧ s.procesoTecnicoFiable = true ∧
    s.seguimientoDelRastro = true ∧ s.datosFechados = true ∧ s.descargaYArchivoSeguro = true ∧
    s.exportable = true ∧ s.registroDeEventos = true ∧ s.accesoDisociado = true

instance (s : Sistema) : Decidable (CumpleArt8 s) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _))

/-- Sistema que cumple todos los requisitos del art. 8, para los casos de prueba. -/
def sistemaConforme : Sistema where
  garantias := ⟨true, true, true, true, true, true⟩
  capacidadRemision := true
  remision := remisionPlena
  detectaAlteraciones := true
  avisaDeLaAlteracion := true
  procesoTecnicoFiable := true
  seguimientoDelRastro := true
  datosFechados := true
  descargaYArchivoSeguro := true
  exportable := true
  registroDeEventos := true
  accesoDisociado := true

example : CumpleArt8 sistemaConforme := by decide
example : ¬ CumpleArt8 {} := by decide

theorem sin_integridad_no_hay_sistema_conforme (s : Sistema) (h : s.garantias.integridad = false) :
    ¬ CumpleArt8 s := by
  simp [CumpleArt8, Garantias.Completas, h]

theorem sin_registro_de_eventos_no_hay_sistema_conforme (s : Sistema)
    (h : s.registroDeEventos = false) : ¬ CumpleArt8 s := by
  simp [CumpleArt8, h]

theorem sin_capacidad_de_remision_no_hay_sistema_conforme (s : Sistema)
    (h : s.capacidadRemision = false) : ¬ CumpleArt8 s := by
  simp [CumpleArt8, h]

/-- [RVF 8.1], párrafo segundo: tener capacidad de remitir no basta si la remisión no es continuada,
segura, correcta, íntegra, automática, consecutiva, instantánea y fehaciente. -/
theorem remitir_sin_la_forma_del_parrafo_segundo_no_basta (s : Sistema)
    (h : ¬ s.remision.Completa) : ¬ CumpleArt8 s := by
  simp [CumpleArt8, h]

/-- [RVF 8.2.a] Detectar la alteración sin avisar de ella no cumple: el precepto exige «que lo detecte y
avise de ello». -/
theorem detectar_sin_avisar_no_basta (s : Sistema) (h : s.avisaDeLaAlteracion = false) :
    ¬ CumpleArt8 s := by
  simp [CumpleArt8, h]

/-- [RVF 8.2.c] El plazo de conservación es el de la Ley General Tributaria: cuatro años. -/
def aniosDeConservacion : Nat := LeyEspanola.LGT.Prescripcion.aniosGenerales

theorem la_conservacion_es_la_del_art_66_lgt : aniosDeConservacion = 4 := by
  simp [aniosDeConservacion, LeyEspanola.LGT.Prescripcion.aniosGenerales]

/-- [RVF 8.2.c] Los registros generados se conservan durante ese plazo: conservarlos menos años
incumple el precepto. -/
def ConservaDuranteElPlazo (aniosConservados : Nat) : Prop := aniosDeConservacion ≤ aniosConservados

instance (n : Nat) : Decidable (ConservaDuranteElPlazo n) := inferInstanceAs (Decidable (_ ≤ _))

theorem conservar_menos_del_plazo_incumple :
    ¬ ConservaDuranteElPlazo (aniosDeConservacion - 1) := by
  simp [ConservaDuranteElPlazo, aniosDeConservacion, LeyEspanola.LGT.Prescripcion.aniosGenerales]

theorem la_conservacion_minima_son_cuatro_anios : ConservaDuranteElPlazo 4 := by decide

example : ¬ ConservaDuranteElPlazo 3 := by decide

/-- [RVF 8.2.a], párrafo segundo: qué cuenta como alteración de los registros de facturación. -/
inductive Suceso where
  /-- No hay alteración. -/
  | ninguna
  /-- Ocultación o eliminación de un registro originalmente generado y registrado. -/
  | ocultacionOEliminacion
  /-- Ocultación o modificación, total o parcial, de los datos de un registro. -/
  | modificacionDeDatos
  /-- Adición de registros simulados o falsos. -/
  | adicionDeRegistrosSimulados
  /-- Corrección o anulación mediante un registro de facturación adicional posterior. -/
  | correccionMedianteRegistroPosterior
  deriving Repr, DecidableEq

/-- [RVF 8.2.a] Es alteración ocultar, eliminar, modificar o añadir registros falsos; no lo es
corregir con un registro adicional posterior, que es justo lo que el precepto exige. -/
def EsAlteracion : Suceso → Bool
  | .ninguna | .correccionMedianteRegistroPosterior => false
  | _ => true

theorem la_correccion_con_registro_posterior_no_es_alteracion :
    EsAlteracion .correccionMedianteRegistroPosterior = false := by decide

theorem modificar_sin_registro_posterior_es_alteracion :
    EsAlteracion .modificacionDeDatos = true := by decide

theorem las_tres_formas_de_alteracion_lo_son :
    [Suceso.ocultacionOEliminacion, .modificacionDeDatos, .adicionDeRegistrosSimulados].all
      EsAlteracion = true := by decide

/-! ## Registros de facturación (arts. 9, 10 y 11) -/

/-- [RVF 10.1.f] Clase de factura que se documenta en el registro de alta. -/
inductive ClaseFactura where
  | completa
  | simplificada
  deriving Repr, DecidableEq

/-- [RVF 9] Momento en que se genera el registro de facturación de alta respecto de la expedición de
la factura. -/
inductive MomentoAlta where
  | inmediatamenteAnterior
  | simultaneo
  | posterior
  deriving Repr, DecidableEq

/-- [RVF 9] El alta se genera «de forma simultánea o inmediatamente anterior a la expedición de cada
factura»; generarla después incumple el precepto. -/
def MomentoAlta.Valido : MomentoAlta → Prop
  | .inmediatamenteAnterior | .simultaneo => True
  | .posterior => False

instance (m : MomentoAlta) : Decidable m.Valido := by
  cases m <;> simp only [MomentoAlta.Valido] <;> infer_instance

theorem el_alta_no_puede_ser_posterior_a_la_factura : ¬ MomentoAlta.Valido .posterior := by decide
example : MomentoAlta.Valido .simultaneo := by decide

/-- [RVF 10.1] Campos que ha de incluir el registro de facturación de alta, letra a) a letra q). -/
inductive CampoAlta where
  /-- [RVF 10.1.a] NIF y nombre o razón social del obligado a expedir la factura. -/
  | nifYNombreDelExpedidor
  /-- [RVF 10.1.b] NIF y nombre del destinatario, cuando sea obligatorio. -/
  | destinatario
  /-- [RVF 10.1.c] Indicación de si la factura la expide el obligado, el destinatario o un tercero. -/
  | indicacionDeQuienExpide
  /-- [RVF 10.1.d] Número y, en su caso, serie de la factura. -/
  | numeroYSerie
  /-- [RVF 10.1.e] Fecha de expedición y fecha de las operaciones o del pago anticipado. -/
  | fechas
  /-- [RVF 10.1.f] Tipo de factura, completa o simplificada. -/
  | tipoDeFactura
  /-- [RVF 10.1.g] Carácter rectificativo e identificación de las facturas rectificadas. -/
  | rectificativa
  /-- [RVF 10.1.h] Identificación de las facturas simplificadas sustituidas. -/
  | sustitucionDeSimplificadas
  /-- [RVF 10.1.i] Descripción general de las operaciones. -/
  | descripcionDeOperaciones
  /-- [RVF 10.1.j] Importe total de la factura. -/
  | importeTotal
  /-- [RVF 10.1.k] Régimen o regímenes aplicados a efectos del IVA. -/
  | regimenIva
  /-- [RVF 10.1.l] Indicación de inversión del sujeto pasivo. -/
  | inversionDelSujetoPasivo
  /-- [RVF 10.1.m] Base imponible, tipos y cuota del IVA y del recargo de equivalencia; además, si la
  operación está exenta, la base exenta y la indicación de la exención o de su causa, y si el
  contribuyente aplica el régimen simplificado o el de recargo de equivalencia. -/
  | baseTipoYCuota
  /-- [RVF 10.1.n] Importe y causa de la no sujeción al IVA. -/
  | noSujecion
  /-- [RVF 10.1.ñ] Número, serie y fecha del registro anterior y parte de su huella. -/
  | encadenamiento
  /-- [RVF 10.1.o] Código de identificación del sistema informático y datos del productor. -/
  | codigoDeSistema
  /-- [RVF 10.1.p] Fecha, hora, minuto y segundo de generación del registro. -/
  | marcaTemporal
  /-- [RVF 10.1.q] Características adicionales de la generación del registro. -/
  | caracteristicasAdicionales
  deriving Repr, DecidableEq

/-- [RVF 10.1] Los dieciocho campos de las letras a) a q) del registro de facturación de alta. -/
def camposDelAlta : List CampoAlta :=
  [.nifYNombreDelExpedidor, .destinatario, .indicacionDeQuienExpide, .numeroYSerie, .fechas,
   .tipoDeFactura, .rectificativa, .sustitucionDeSimplificadas, .descripcionDeOperaciones,
   .importeTotal, .regimenIva, .inversionDelSujetoPasivo, .baseTipoYCuota, .noSujecion,
   .encadenamiento, .codigoDeSistema, .marcaTemporal, .caracteristicasAdicionales]

/-- [RVF 10.1] El registro de alta contiene todos los campos del precepto. -/
def ContenidoCompleto (presentes : List CampoAlta) : Prop :=
  camposDelAlta.all (fun c => presentes.contains c) = true

instance (presentes : List CampoAlta) : Decidable (ContenidoCompleto presentes) :=
  inferInstanceAs (Decidable (_ = true))

example : ContenidoCompleto camposDelAlta := by decide
example : ¬ ContenidoCompleto (camposDelAlta.filter (fun c => c != .importeTotal)) := by decide
example : ¬ ContenidoCompleto [] := by decide

theorem sin_el_encadenamiento_el_registro_de_alta_no_esta_completo :
    ¬ ContenidoCompleto (camposDelAlta.filter (fun c => c != .encadenamiento)) := by decide

theorem sin_el_importe_total_no_hay_registro_de_alta_completo :
    ¬ ContenidoCompleto (camposDelAlta.filter (fun c => c != .importeTotal)) := by decide

/-- [RVF 10.2] Los importes del registro de alta se expresan en euros; si la factura se expidió en otra
unidad de cuenta o divisa, el registro lleva la correspondiente conversión. -/
def importeDelRegistro (yaEnEuros : Bool) (importeConvertido importeOriginal : Centimos) : Centimos :=
  if yaEnEuros then importeOriginal else importeConvertido

theorem la_factura_en_divisa_se_guarda_convertida :
    importeDelRegistro false (euros 850) (euros 1000) = euros 850 := by decide

theorem la_factura_en_euros_se_guarda_tal_cual :
    importeDelRegistro true (euros 850) (euros 1000) = euros 1000 := by decide

/-! ## Huella, firma y encadenamiento (arts. 10.1.ñ, 11.2.e y 12) -/

/-- Huella o «hash» de un registro de facturación. -/
abbrev Huella := Nat

/-- [RVF 10] [RVF 11] Registro de facturación de alta o de anulación, reducido a los datos que
intervienen en el encadenamiento y en la comprobación de la huella. -/
structure Registro where
  /-- [RVF 10.1.d] [RVF 11.2.c] Número de la factura. -/
  numero : Nat := 0
  /-- [RVF 10.1.d] Serie de la factura. -/
  serie : Nat := 0
  /-- [RVF 10.1.e] [RVF 10.1.p] Fecha de expedición, como día del modelo. -/
  dia : Dia := 0
  /-- [RVF 10.1.j] Importe total, en céntimos. -/
  importe : Centimos := 0
  /-- [RVF 10.1.ñ] [RVF 11.2.e] Huella del registro de facturación inmediatamente anterior. -/
  anterior : Option Huella := none
  /-- [RVF 12] Huella o «hash» del propio registro. -/
  huella : Huella := 0
  /-- [RVF 11.1] La anulación se genera porque la factura se emitió erróneamente. -/
  anulaAltaErronea : Bool := false
  deriving Repr, DecidableEq

/-- [RVF 12] Huella que corresponde a los datos del registro. Simplificación: la especificación real
la fija la orden ministerial ([RD DF3.e]); aquí es una mezcla lineal de los campos, suficiente para que
el encadenamiento sea comprobable y para que cualquier cambio de un dato cambie la huella. -/
def huellaEsperada (r : Registro) : Huella :=
  r.numero * 7919 + r.serie * 104729 + r.dia * 1299709 + r.importe * 15485863 +
    (match r.anterior with
      | none => 0
      | some h => h * 32452843)

/-- [RVF 12] La huella del registro corresponde a sus datos. -/
def HuellaCoherente (r : Registro) : Prop := r.huella = huellaEsperada r

instance (r : Registro) : Decidable (HuellaCoherente r) := inferInstanceAs (Decidable (_ = _))

/-- [RVF 10.1.ñ] [RVF 11.2.e] El registro siguiente guarda la huella del inmediatamente anterior. -/
def Enlazado (anterior siguiente : Registro) : Prop := siguiente.anterior = some anterior.huella

instance (a b : Registro) : Decidable (Enlazado a b) := inferInstanceAs (Decidable (_ = _))

/-- [RVF 8.2.a] Cada registro lleva la huella que corresponde a sus datos. -/
def huellasCoherentes : List Registro → Bool
  | [] => true
  | r :: t => (r.huella == huellaEsperada r) && huellasCoherentes t

/-- [RVF 10.1.ñ] Cada registro lleva la huella del inmediatamente anterior. -/
def enlacesValidos : List Registro → Bool
  | [] => true
  | [_] => true
  | a :: b :: t => (b.anterior == some a.huella) && enlacesValidos (b :: t)

/-- [RVF 10.1.ñ] Solo el primer registro del sistema carece de registro anterior. -/
def arrancaSinAnterior : List Registro → Bool
  | [] => true
  | r :: _ => r.anterior == none

/-- [RVF 8.2.b] [RVF 10.1.ñ] La secuencia de registros está encadenada de manera que el rastro se
puede seguir del primero al último: el primero no tiene anterior, cada uno lleva la huella de sus
datos y la del que le precede. -/
def cadenaValida (l : List Registro) : Bool :=
  huellasCoherentes l && enlacesValidos l && arrancaSinAnterior l

/-- [RVF 8.2.b] La secuencia de registros forma una cadena válida. -/
def CadenaValida (l : List Registro) : Prop := cadenaValida l = true

instance (l : List Registro) : Decidable (CadenaValida l) := inferInstanceAs (Decidable (_ = _))

/-- [RVF 12] El registro con la huella recalculada sobre sus propios datos. -/
def Registro.sellado (r : Registro) : Registro := { r with huella := huellaEsperada r }

/-- Un registro de alta con la huella que le corresponde. -/
def alta (numero : Nat) (dia : Dia) (importe : Centimos) (anterior : Option Huella) : Registro :=
  ({ numero := numero, dia := dia, importe := importe, anterior := anterior } : Registro).sellado

/-- Primera factura de la serie de prueba. -/
def registro1 : Registro := alta 1 100 (euros 100) none

/-- Segunda factura, encadenada con la primera. -/
def registro2 : Registro := alta 2 101 (euros 200) (some registro1.huella)

/-- Tercera factura, encadenada con la segunda. -/
def registro3 : Registro := alta 3 102 (euros 300) (some registro2.huella)

/-- [RVF 11.2] El registro de anulación se marca como generado por una factura emitida erróneamente. -/
def Registro.anulado (r : Registro) : Registro := { r with anulaAltaErronea := true }

/-- [RVF 11.2] Registro de anulación de la factura dos, encadenado con ella. -/
def registroAnulacion : Registro :=
  (alta 4 103 (euros 0) (some registro2.huella)).anulado

example : HuellaCoherente registro1 := by decide
example : ¬ HuellaCoherente { registro1 with importe := euros 200 } := by decide
example : ¬ remisionNula.Completa := by decide

example : CadenaValida [registro1, registro2, registro3] := by decide
example : CadenaValida [registro1] := by decide
example : CadenaValida [registro1, registro2, registroAnulacion] := by decide

theorem la_primera_factura_no_lleva_huella_anterior : registro1.anterior = none := by decide

/-- [RVF 10.1.ñ] Un registro que no es el primero no puede arrancar la cadena. -/
theorem un_registro_con_anterior_no_arranca_la_cadena (r : Registro) (x : Huella)
    (h : r.anterior = some x) : arrancaSinAnterior [r] = false := by
  simp only [arrancaSinAnterior]
  rw [h]
  rfl

/-- Primera factura alterada en su importe, con la huella recalculada. -/
def registro1Alterado : Registro := alta 1 100 (euros 990) none

/-- Segunda factura alterada en su importe, sin recalcular la huella. -/
def registro2SinRecalcular : Registro := { registro2 with importe := euros 250 }

/-- Tercera factura alterada en su importe, con la huella recalculada. -/
def registro3Alterado : Registro := alta 3 102 (euros 900) (some registro2.huella)

/-- [RVF 8.2.a] Cambiar el importe de un registro y recalcular su huella rompe el enlace del registro
siguiente: la cadena no valida. -/
example : ¬ CadenaValida [registro1Alterado, registro2] := by decide

/-- [RVF 8.2.a] Cambiar el importe de un registro sin recalcular la huella rompe la coherencia del
propio registro. -/
example : ¬ CadenaValida [registro1, registro2SinRecalcular, registro3] := by decide

/-- [RVF 8.2.a] Eliminar un registro de la cadena deja sin enlace al siguiente. -/
example : ¬ CadenaValida [registro1, registro3] := by decide

/-- [RVF 8.2.a] Añadir un registro simulado entre dos verdaderos rompe el encadenamiento. -/
example : ¬ CadenaValida [registro1, alta 99 100 (euros 9999) (some registro1.huella), registro3] :=
  by decide

/-- [RVF 8.2.a] [RVF 8.3] Simplificación del modelo: la cadena por sí sola no detecta dos alteraciones.
Primera, la del último registro si se recalcula su huella, porque no hay registro posterior cuyo enlace
se rompa. Segunda, la supresión de un registro interior si el siguiente se re-encadena a la huella del
anterior conservado, porque el enlace es local y la secuencia resultante es coherente consigo misma.
En el sistema real las detectan el registro de eventos, que guarda los sucesos ocurridos durante el uso
([RVF 8.3]), y la remisión de los registros ya generados ([RVF 8.2.b], [RVF 15] y [RVF 16.1]), que
fija el rastro en poder de la Administración; el modelo no encadena ni el registro de eventos ni la
remisión.
Caso: la cadena de tres facturas valida aunque se cambie el importe de la última y se recalcule su
huella, y también si se suprime la segunda y se re-encadena la tercera a la primera.
Fuente: [RVF 8.2.a], [RVF 8.3], [RVF 15] y [RVF 16.1]. -/
example : CadenaValida [registro1, registro2, registro3Alterado] := by decide

/-- [RVF 8.2.a] [RVF 8.3] La tercera factura re-encadenada a la huella de la primera, como si la
segunda no hubiera existido. -/
def registro3Reencadenado : Registro := alta 3 102 (euros 300) (some registro1.huella)

/-- [RVF 8.2.a] [RVF 8.3] El registro de anulación de la segunda factura, re-encadenado a la huella del
primero como si no hubiera existido la segunda. -/
def registroAnulacionReencadenado : Registro :=
  (alta 4 103 (euros 0) (some registro1.huella)).anulado

/-- [RVF 8.2.a] [RVF 8.3] Borrar el registro interior y re-encadenar el siguiente valida la cadena: la
supresión de la segunda factura no la rompe si el tercer registro se enlaza con el primero. Lo que la
detecta es el registro de eventos, no el encadenamiento. -/
example : CadenaValida [registro1, registro3Reencadenado] := by decide

/-- [RVF 8.2.a] [RVF 8.3] La misma ceguera con una anulación: suprimir el alta de la segunda factura y
re-encadenar su anulación a la primera no invalida la cadena. -/
example : CadenaValida [registro1, registroAnulacionReencadenado] := by decide

/-! ### Registro de anulación (art. 11) -/

/-- [RVF 11.1] Procede generar un registro de anulación cuando se ha emitido erróneamente una factura
y hay que anular su registro de alta. -/
def ProcedeAnulacion (r : Registro) : Prop := r.anulaAltaErronea = true

instance (r : Registro) : Decidable (ProcedeAnulacion r) := inferInstanceAs (Decidable (_ = true))

theorem sin_factura_erronea_no_procede_la_anulacion (r : Registro)
    (h : r.anulaAltaErronea = false) : ¬ ProcedeAnulacion r := by
  simp [ProcedeAnulacion, h]

/-- [RVF 11.2.e] El registro de anulación también se encadena con el registro inmediatamente
anterior. -/
theorem el_registro_de_anulacion_tambien_encadena : Enlazado registro2 registroAnulacion := by
  decide

/-! ## Modalidad del sistema y firma electrónica (arts. 12 y 16) -/

/-- [RVF 16.1] Modalidad del sistema: el «Sistema de emisión de facturas verificables» o
«VERI*FACTU», que remite efectivamente todos los registros, y el sistema del art. 7.a) que no lo
hace. -/
inductive Modalidad where
  | verificable
  | noVerificable
  deriving Repr, DecidableEq

/-- [RVF 12] La huella y la firma electrónica de los registros de facturación. -/
structure Firma where
  /-- [RVF 12], párrafo primero: el registro lleva huella o «hash». -/
  huella : Bool := false
  /-- [RVF 12], párrafo segundo: el registro está firmado electrónicamente. -/
  firmaElectronica : Bool := false
  deriving Repr, DecidableEq

/-- [RVF 16.3] La firma electrónica solo se exige a los sistemas que no son «Sistemas de emisión de
facturas verificables». -/
def ExigeFirmaElectronica : Modalidad → Bool
  | .verificable => false
  | .noVerificable => true

/-- [RVF 12] [RVF 16.3] El registro cumple el art. 12 con la huella y, cuando la modalidad lo exige,
con la firma electrónica. -/
def CumpleArt12 (f : Firma) (m : Modalidad) : Prop :=
  f.huella = true ∧ (ExigeFirmaElectronica m = false ∨ f.firmaElectronica = true)

instance (f : Firma) (m : Modalidad) : Decidable (CumpleArt12 f m) :=
  inferInstanceAs (Decidable (_ ∧ _))

theorem el_verificable_no_esta_obligado_a_firmar : ExigeFirmaElectronica .verificable = false := by
  decide

theorem el_no_verificable_esta_obligado_a_firmar : ExigeFirmaElectronica .noVerificable = true := by
  decide

theorem el_verificable_cumple_con_solo_huella (f : Firma) (h : f.huella = true) :
    CumpleArt12 f .verificable := by
  simp [CumpleArt12, ExigeFirmaElectronica, h]

theorem el_no_verificable_sin_firma_incumple (f : Firma) (h : f.firmaElectronica = false) :
    ¬ CumpleArt12 f .noVerificable := by
  simp [CumpleArt12, ExigeFirmaElectronica, h]

example : CumpleArt12 ⟨true, false⟩ .verificable := by decide
example : ¬ CumpleArt12 ⟨true, false⟩ .noVerificable := by decide
example : ¬ CumpleArt12 ⟨false, true⟩ .noVerificable := by decide

/-! ## Declaración responsable (art. 13) -/

/-- [RVF 13] Declaración responsable del productor del sistema informático. -/
structure DeclaracionResponsable where
  /-- [RVF 13.2] Consta por escrito. -/
  porEscrito : Bool := false
  /-- [RVF 13.2] Consta de modo visible en el propio sistema en cada una de sus versiones. -/
  visibleEnCadaVersion : Bool := false
  /-- [RVF 13.2] Está a disposición del cliente y del comercializador al adquirir el producto. -/
  aDisposicionDelClienteYDelComercializador : Bool := false
  /-- [RVF 13.3] El productor o comercializador guarda y conserva las declaraciones de todas las
  versiones. -/
  conservaTodasLasVersiones : Bool := false
  /-- [RVF 13.4] Identifica el sistema, su tipología, composición, funcionalidades e instalación. -/
  identificaElSistema : Bool := false
  /-- [RVF 13.4] Contiene los datos identificativos y de localización del productor y la fecha y lugar
  de la firma. -/
  datosDelProductorYFirma : Bool := false
  deriving Repr, DecidableEq

/-- [RVF 13.1] [RVF 13.2] Lo que la declaración responsable certifica —el cumplimiento del art. 29.2.j)
de la Ley General Tributaria, del reglamento y de la orden ministerial de desarrollo— y la forma escrita
que el apartado 2 le exige para constar. -/
def DeclaracionResponsable.Certifica (d : DeclaracionResponsable) (cumpleLGT cumpleReglamento
    cumpleLaOrden : Bool) : Prop :=
  d.porEscrito = true ∧ cumpleLGT = true ∧ cumpleReglamento = true ∧ cumpleLaOrden = true

instance (d : DeclaracionResponsable) (a b c : Bool) : Decidable (d.Certifica a b c) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

/-- [RVF 13.1] La declaración responsable la suscribe «la persona o entidad productora del sistema
informático»: certificar es obligación del productor, no de quien se limita a expedir facturas con el
sistema. -/
def CertificaLaDeclaracion (o : Obligado) (d : DeclaracionResponsable) : Prop :=
  o.esProductor = true ∧ d.porEscrito = true

instance (o : Obligado) (d : DeclaracionResponsable) : Decidable (CertificaLaDeclaracion o d) :=
  inferInstanceAs (Decidable (_ ∧ _))

theorem quien_solo_expide_facturas_no_suscribe_la_declaracion (o : Obligado)
    (h : o.esProductor = false) : ¬ CertificaLaDeclaracion o {} := by
  simp [CertificaLaDeclaracion, h]

example : CertificaLaDeclaracion { esProductor := true } { porEscrito := true } := by decide

/-- [RVF 13.2] [RVF 13.3] [RVF 13.4] La declaración responsable es completa con los requisitos de
forma, conservación y contenido del precepto. -/
def DeclaracionResponsable.Completa (d : DeclaracionResponsable) : Prop :=
  d.porEscrito = true ∧ d.visibleEnCadaVersion = true ∧
    d.aDisposicionDelClienteYDelComercializador = true ∧ d.conservaTodasLasVersiones = true ∧
    d.identificaElSistema = true ∧ d.datosDelProductorYFirma = true

instance (d : DeclaracionResponsable) : Decidable d.Completa :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _))

theorem sin_declaracion_por_escrito_no_hay_declaracion (d : DeclaracionResponsable)
    (h : d.porEscrito = false) : ¬ d.Completa := by
  simp [DeclaracionResponsable.Completa, h]

theorem la_declaracion_ha_de_cubrir_todas_las_versiones (d : DeclaracionResponsable)
    (h : d.conservaTodasLasVersiones = false) : ¬ d.Completa := by
  simp [DeclaracionResponsable.Completa, h]

theorem la_declaracion_certifica_por_escrito (d : DeclaracionResponsable) (a b c : Bool)
    (h : d.Certifica a b c) : d.porEscrito = true := h.1

theorem sin_cumplir_la_lgt_no_se_certifica (d : DeclaracionResponsable) :
    ¬ d.Certifica false true true := by
  simp [DeclaracionResponsable.Certifica]

example : DeclaracionResponsable.Completa ⟨true, true, true, true, true, true⟩ := by decide

/-! ## Verificación por la Administración (art. 14) -/

/-- [RVF 14] Facultades de la Administración tributaria sobre el sistema informático y sus registros. -/
inductive Facultad where
  /-- [RVF 14.1] Personarse en el lugar donde se encuentre o se utilice el sistema. -/
  | personarse
  /-- [RVF 14.1] Acceso completo e inmediato a los registros de facturación y de eventos o a sus copias
  seguras. -/
  | accesoCompletoEInmediato
  /-- [RVF 14.1] Descarga, volcado o copiado y consulta en formato legible, con las claves de
  seguridad necesarias. -/
  | descargaVolcadoYCopia
  /-- [RVF 14.2] Copia de los registros conservados conforme al art. 8.2.c. -/
  | requerirCopiaDeLoConservado
  /-- [RVF 14.3] Información de los productores o comercializadores para verificar el cumplimiento. -/
  | requerirInformacionAProductores
  deriving Repr, DecidableEq

/-- [RVF 14.1] [RVF 14.2] [RVF 14.3] Las facultades que el precepto atribuye a la Administración. -/
def facultadesDeVerificacion : List Facultad :=
  [.personarse, .accesoCompletoEInmediato, .descargaVolcadoYCopia, .requerirCopiaDeLoConservado,
   .requerirInformacionAProductores]

/-- [RVF 14.1] La Administración puede personarse y exigir el acceso completo e inmediato a los
registros de facturación y de eventos. -/
theorem la_administracion_accede_a_los_registros :
    facultadesDeVerificacion.contains .personarse = true ∧
      facultadesDeVerificacion.contains .accesoCompletoEInmediato = true := by decide

/-- [RVF 14.2] La Administración puede requerir copia de los registros conservados. -/
theorem la_administracion_puede_pedir_copia_de_lo_conservado :
    facultadesDeVerificacion.contains .requerirCopiaDeLoConservado = true := by decide

/-- [RVF 14.3] La Administración puede requerir información a los productores y comercializadores. -/
theorem la_administracion_requiere_informacion_a_los_productores :
    facultadesDeVerificacion.contains .requerirInformacionAProductores = true := by decide

/-! ## Remisión voluntaria y modalidad VERI*FACTU (arts. 15 y 16) -/

/-- [RVF 15] La forma que el art. 15 exige a la remisión: «de forma automática y segura por medios
electrónicos». Son dos adverbios, no los ocho del art. 8.1 y del art. 16.1. -/
def Remision.AutomaticaYSegura (r : Remision) : Prop := r.automatica = true ∧ r.segura = true

instance (r : Remision) : Decidable r.AutomaticaYSegura := inferInstanceAs (Decidable (_ ∧ _))

/-- [RVF 15] Remisión voluntaria a la Agencia Estatal de Administración Tributaria de todos los
registros generados, «de forma automática y segura por medios electrónicos», por los sistemas
informáticos del art. 7.a): el precepto no alcanza a la aplicación informática del art. 7.b) y no
exige la remisión efectiva ni los seis adverbios restantes, que son exigencia del art. 16.1 para ser
sistema verificable. -/
def RemisionDelArt15 (o : OpcionSistema) (remiteTodos : Bool) (r : Remision) : Prop :=
  o = .propio ∧ remiteTodos = true ∧ r.AutomaticaYSegura

instance (o : OpcionSistema) (remiteTodos : Bool) (r : Remision) :
    Decidable (RemisionDelArt15 o remiteTodos r) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [RVF 16.1] Es «Sistema de emisión de facturas verificables» el sistema del art. 7.a) que, cumpliendo
todas las obligaciones del reglamento y de acuerdo con las especificaciones técnicas, el obligado
utiliza para remitir efectivamente todos los registros de facturación «de forma continuada, segura,
correcta, íntegra, automática, consecutiva, instantánea y fehaciente». -/
def EsVerificable (o : OpcionSistema) (cumpleElReglamento remiteTodos : Bool) (r : Remision) : Prop :=
  o = .propio ∧ cumpleElReglamento = true ∧ remiteTodos = true ∧ r.Completa

instance (o : OpcionSistema) (cumpleElReglamento remiteTodos : Bool) (r : Remision) :
    Decidable (EsVerificable o cumpleElReglamento remiteTodos r) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

/-- [RVF 16.4] La aplicación informática a que se refiere la letra b) del art. 7 tiene la consideración
de «Sistema de emisión de facturas verificables» «a todos sus efectos», sin condiciones. -/
def EsVerificablePorDefinicion : OpcionSistema → Bool
  | .aplicacionDeLaAdministracion => true
  | .propio => false

/-- [RVF 16] Modalidad del sistema: es verificable el del art. 7.a) que cumple el art. 16.1 y lo es
siempre, por mandato del art. 16.4, el de la aplicación informática de la Administración del art.
7.b), remita o no y acredite o no el cumplimiento. -/
def modalidadDe (o : OpcionSistema) (cumpleElReglamento remiteTodos : Bool) (r : Remision) :
    Modalidad :=
  if EsVerificable o cumpleElReglamento remiteTodos r then .verificable
  else if EsVerificablePorDefinicion o then .verificable
  else .noVerificable

/-- [RVF 16.2] A los sistemas verificables se les presume el cumplimiento por diseño del art. 8. -/
def SePresumeConformePorDiseno : Modalidad → Bool
  | .verificable => true
  | .noVerificable => false

/-- [RVF 16.2] La copia de los registros conservados del art. 14.2 no se pide a los sistemas
verificables. -/
def AplicaCopiaDelArt14_2 : Modalidad → Bool
  | .verificable => false
  | .noVerificable => true

/-- [RVF 16.5], párrafo primero: la opción por VERI*FACTU se entiende adoptada «por el hecho de iniciar
sistemáticamente la remisión de registros de facturación a la sede electrónica de la Agencia Estatal de
Administración Tributaria, en los términos del apartado 1 de este artículo», de modo que quien remite
solo con la forma menor del art. 15 no opta por VERI*FACTU. -/
def OptaPorVerifactu (o : OpcionSistema) (iniciaSistematicamente cumpleElReglamento : Bool)
    (r : Remision) : Prop :=
  iniciaSistematicamente = true ∧ EsVerificable o cumpleElReglamento true r

instance (o : OpcionSistema) (b c : Bool) (r : Remision) : Decidable (OptaPorVerifactu o b c r) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [RVF 16.5], párrafo segundo: la opción «se prolongará, al menos, hasta la finalización del año natural
en el que se haya producido, de forma efectiva, el primer envío de los registros». El predicado mide esa
garantía mínima: el año natural del primer envío queda cubierto por la opción, y ni antes del primer
envío —cuando la opción aún no existe, porque la constituye el envío efectivo— ni después del final de
ese año como año garantizado. Que la opción siga más allá depende de los «plazos y forma de renunciar»
de la [RD DF3.j], que el módulo no fija. -/
def AnioGarantizadoPorLaOpcion (anioPrimerEnvio anio : Nat) : Prop :=
  anioPrimerEnvio ≤ anio ∧ anio ≤ anioPrimerEnvio

instance (a b : Nat) : Decidable (AnioGarantizadoPorLaOpcion a b) := inferInstanceAs (Decidable (_ ∧ _))

/-- [RVF 15] [RVF 16.1] El estándar de la remisión del art. 16.1 es más exigente que el del art. 15:
quien cumple el del art. 16.1 cumple el del art. 15, y no al revés. -/
theorem la_forma_del_art_16_1_incluye_la_del_art_15 (o : OpcionSistema)
    (cumpleElReglamento remiteTodos : Bool) (r : Remision)
    (h : EsVerificable o cumpleElReglamento remiteTodos r) : RemisionDelArt15 o remiteTodos r := by
  simp only [EsVerificable, RemisionDelArt15, Remision.AutomaticaYSegura, Remision.Completa] at h ⊢
  exact ⟨h.1, h.2.2.1, ⟨h.2.2.2.2.2.2.2.1, h.2.2.2.2.1⟩⟩

/-- [RVF 15] Los sistemas del art. 7.b) no tienen remisión voluntaria del art. 15: la aplicación de la
Administración es verificable por definición ([RVF 16.4]) y no remite nada. -/
theorem la_remision_voluntaria_es_solo_de_los_sistemas_del_art_7_a (remiteTodos : Bool)
    (r : Remision) : ¬ RemisionDelArt15 .aplicacionDeLaAdministracion remiteTodos r := by
  simp [RemisionDelArt15]

/-- [RVF 16.1] El sistema verificable por cumplir el art. 16.1 es siempre del art. 7.a). -/
theorem el_verificable_del_art_16_1_es_del_art_7_a (cumpleElReglamento remiteTodos : Bool)
    (r : Remision) : ¬ EsVerificable .aplicacionDeLaAdministracion cumpleElReglamento remiteTodos r := by
  simp [EsVerificable]

/-- [RVF 16.1] Un sistema que no remite todos los registros no es verificable. -/
theorem sin_remitir_todos_los_registros_no_es_verificable (o : OpcionSistema)
    (cumpleElReglamento remiteTodos : Bool) (r : Remision) (h : remiteTodos = false) :
    ¬ EsVerificable o cumpleElReglamento remiteTodos r := by
  simp [EsVerificable, h]

/-- [RVF 16.1] Un sistema que incumple el reglamento no es verificable, aunque remita. -/
theorem incumplir_el_reglamento_impide_ser_verificable (o : OpcionSistema) (remiteTodos : Bool)
    (r : Remision) : ¬ EsVerificable o false remiteTodos r := by
  simp [EsVerificable]

/-- [RVF 16.1] Un sistema que remite sin la forma del art. 8.1 no es verificable. -/
theorem remitir_sin_la_forma_del_art_8_1_impide_ser_verificable (o : OpcionSistema) (r : Remision)
    (h : ¬ r.Completa) : ¬ EsVerificable o true true r := by
  simp [EsVerificable, h]

example : EsVerificable .propio true true remisionPlena := by decide
example : ¬ EsVerificable .propio true false remisionPlena := by decide

/-- Remisión que cumple solo los dos adverbios del art. 15, para los casos de prueba. -/
def remisionAutomaticaYSegura : Remision := { automatica := true, segura := true }

/-- [RVF 15] La remisión que solo es automática y segura basta para el art. 15 y no para el art. 16.1:
una cosa es la remisión voluntaria y otra el sistema verificable con sus ocho adverbios. -/
theorem la_remision_del_art_15_no_basta_para_el_art_16_1 :
    RemisionDelArt15 .propio true remisionAutomaticaYSegura ∧
      ¬ EsVerificable .propio true true remisionAutomaticaYSegura := by decide

theorem la_remision_del_art_15_no_cumple_la_forma_del_art_8_1 :
    ¬ remisionAutomaticaYSegura.Completa := by
  decide

theorem la_modalidad_del_sistema_propio_depende_de_la_remision (cumpleElReglamento : Bool)
    (r : Remision) : modalidadDe .propio cumpleElReglamento false r = .noVerificable := by
  simp [modalidadDe, EsVerificable, EsVerificablePorDefinicion]

/-- [RVF 16.4] La aplicación informática de la Administración es «Sistema de emisión de facturas
verificables» a todos sus efectos: lo es sin remitir y sin acreditar el cumplimiento, que es lo que
significa «a todos sus efectos». -/
theorem la_aplicacion_de_la_administracion_es_siempre_verificable (cumpleElReglamento remiteTodos : Bool)
    (r : Remision) :
    modalidadDe .aplicacionDeLaAdministracion cumpleElReglamento remiteTodos r = .verificable := by
  simp [modalidadDe, EsVerificable, EsVerificablePorDefinicion]

example : EsVerificablePorDefinicion .aplicacionDeLaAdministracion = true := by decide
example : EsVerificablePorDefinicion .propio = false := by decide

example : modalidadDe .aplicacionDeLaAdministracion false false remisionNula = .verificable := by decide

/-- [RVF 16.4] [RVF 16.2] [RVF 16.3] Consecuencia operativa del art. 16.4: al sistema de la aplicación
de la Administración no se le exige la firma electrónica del art. 12 ni se le pide la copia del
art. 14.2, porque la modalidad que resulta de `modalidadDe` es la verificable. -/
theorem la_aplicacion_de_la_administracion_no_firma_ni_entrega_copia
    (cumpleElReglamento remiteTodos : Bool) (r : Remision) :
    ExigeFirmaElectronica (modalidadDe .aplicacionDeLaAdministracion cumpleElReglamento remiteTodos r) =
        false ∧
      AplicaCopiaDelArt14_2
          (modalidadDe .aplicacionDeLaAdministracion cumpleElReglamento remiteTodos r) = false := by
  rw [la_aplicacion_de_la_administracion_es_siempre_verificable]
  decide

/-- [RVF 16.4] [RVF 16.3] La aplicación de la Administración es verificable por definición y, por
tanto, le basta la huella sin firma electrónica. -/
theorem a_la_aplicacion_de_la_administracion_le_basta_la_huella (f : Firma) (h : f.huella = true) :
    CumpleArt12 f (modalidadDe .aplicacionDeLaAdministracion false false remisionNula) := by
  rw [la_aplicacion_de_la_administracion_es_siempre_verificable]
  exact el_verificable_cumple_con_solo_huella f h

/-- [RVF 16.2] Al sistema verificable no se le pide la copia del art. 14.2. -/
theorem al_verificable_no_se_le_pide_copia : AplicaCopiaDelArt14_2 .verificable = false := by decide

/-- [RVF 16.2] La presunción de cumplimiento por diseño solo alcanza a los sistemas verificables. -/
theorem la_presuncion_solo_alcanza_al_verificable :
    SePresumeConformePorDiseno .verificable = true ∧
      SePresumeConformePorDiseno .noVerificable = false := by decide

/-- [RVF 16.2] La copia del art. 14.2 se pide justo cuando no hay presunción de diseño. -/
theorem la_copia_se_pide_solo_al_no_verificable :
    AplicaCopiaDelArt14_2 .noVerificable = true := by decide

/-- [RVF 16.5] Quien inicia sistemáticamente la remisión con la forma del art. 16.1 opta por
VERI*FACTU. -/
theorem iniciar_la_remision_en_los_terminos_del_16_1_es_optar :
    OptaPorVerifactu .propio true true remisionPlena := by decide

theorem no_iniciar_la_remision_no_es_optar :
    ¬ OptaPorVerifactu .propio false true remisionPlena := by decide

/-- [RVF 15] [RVF 16.5] Remitir solo con los dos adverbios del art. 15 no es optar por VERI*FACTU, que
exige la remisión «en los términos del apartado 1». -/
theorem remitir_como_el_art_15_no_es_optar :
    ¬ OptaPorVerifactu .propio true true remisionAutomaticaYSegura := by decide

/-- [RVF 16.5] La opción cubre todo el año natural del primer envío efectivo. -/
theorem la_opcion_cubre_el_anio_del_primer_envio (anio : Nat) : AnioGarantizadoPorLaOpcion anio anio :=
  ⟨Nat.le_refl anio, Nat.le_refl anio⟩

/-- [RVF 16.5] El año siguiente al del primer envío queda fuera de la garantía mínima: abandonar en él
depende de la renuncia de la [RD DF3.j]. -/
theorem el_anio_siguiente_queda_fuera_de_la_garantia : ¬ AnioGarantizadoPorLaOpcion 2027 2028 := by decide

/-- [RVF 16.5] La opción no puede preceder al hecho que la constituye: un primer envío efectivo en 2027
no deja la opción vigente en 2026. -/
theorem la_opcion_no_precede_al_primer_envio : ¬ AnioGarantizadoPorLaOpcion 2027 2026 := by decide

example : AnioGarantizadoPorLaOpcion 2027 2027 := by decide
example : ¬ AnioGarantizadoPorLaOpcion 2027 2026 := by decide

/-! ## Remisión de información por el receptor (art. 17) -/

/-- [RVF 17.1] Remisión voluntaria de información por el receptor de la factura, con los datos del
código «QR». -/
structure RemisionDelReceptor where
  /-- [RVF 17.1] El receptor remite la información de forma voluntaria. -/
  voluntaria : Bool := true
  /-- [RVF 17.1] Facilita los datos del código «QR» de la factura. -/
  llevaCodigoQR : Bool := false
  /-- [RVF 17.1], párrafo tercero: la factura lleva la frase «Factura verificable en la sede
  electrónica de la AEAT» o «VERI*FACTU». -/
  fraseVerificableEnLaFactura : Bool := false
  deriving Repr, DecidableEq

/-- [RVF 17.1], párrafo cuarto: la remisión de información por el receptor «no tendrá la consideración
de denuncia pública». Es una calificación legal de la remisión, no una condición que el receptor haya de
cumplir, y por eso el modelo la codifica como constante. -/
def EsDenunciaPublica (_r : RemisionDelReceptor) : Bool := false

/-- [RVF 17.1] La remisión del receptor es admisible por el cauce del art. 17 si es voluntaria y facilita
los datos del código «QR»: son las dos únicas condiciones que el precepto pide al receptor. -/
def RemisionDelReceptorAdmisible (r : RemisionDelReceptor) : Prop :=
  r.voluntaria = true ∧ r.llevaCodigoQR = true

instance (r : RemisionDelReceptor) : Decidable (RemisionDelReceptorAdmisible r) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [RVF 17.1] Solo se puede verificar que la factura se remitió si lleva la frase del precepto. -/
def PuedeVerificarLaRecepcion (r : RemisionDelReceptor) : Prop :=
  r.fraseVerificableEnLaFactura = true

instance (r : RemisionDelReceptor) : Decidable (PuedeVerificarLaRecepcion r) :=
  inferInstanceAs (Decidable (_ = true))

/-- [RVF 17.1] La remisión del receptor no es una denuncia pública, aunque sirva para verificar que el
emisor remitió la factura: la calificación es legal y no depende de lo que remita. -/
theorem la_remision_del_receptor_no_es_denuncia_publica (r : RemisionDelReceptor) :
    EsDenunciaPublica r = false := rfl

/-- [RVF 17.1] La remisión del receptor exige los datos del código «QR». -/
theorem la_remision_del_receptor_exige_el_codigo_qr (r : RemisionDelReceptor)
    (h : RemisionDelReceptorAdmisible r) : r.llevaCodigoQR = true := h.2

/-- [RVF 17.1] La remisión del receptor es «de forma voluntaria»: sin voluntariedad no hay cauce. -/
theorem la_remision_del_receptor_es_voluntaria (r : RemisionDelReceptor)
    (h : RemisionDelReceptorAdmisible r) : r.voluntaria = true := h.1

/-- [RVF 17.1] El cauce del art. 17 es el de una remisión «de forma voluntaria»: la que no lo es no se
ampara en él. -/
theorem una_remision_no_voluntaria_no_es_la_del_art_17 (r : RemisionDelReceptor)
    (h : r.voluntaria = false) : ¬ RemisionDelReceptorAdmisible r := by
  simp [RemisionDelReceptorAdmisible, h]

theorem sin_la_frase_no_se_puede_verificar_la_recepcion (r : RemisionDelReceptor)
    (h : r.fraseVerificableEnLaFactura = false) : ¬ PuedeVerificarLaRecepcion r := by
  simp [PuedeVerificarLaRecepcion, h]

theorem sin_codigo_qr_no_hay_remision_admisible (r : RemisionDelReceptor)
    (h : r.llevaCodigoQR = false) : ¬ RemisionDelReceptorAdmisible r := by
  simp [RemisionDelReceptorAdmisible, h]

/-- [RVF 17.2] La Agencia puede utilizar la información del receptor «para el ejercicio de sus
competencias para la aplicación de los tributos», conforme a los arts. 93 y siguientes de la Ley
General Tributaria. Es un efecto de la remisión, no una condición suya. -/
def PuedeUsarlaParaAplicarLosTributos (_r : RemisionDelReceptor) : Bool := true

/-- [RVF 17.2] El destino de la información es la aplicación de los tributos: la Agencia puede usarla
para sus competencias, y eso no la convierte en denuncia pública. -/
theorem la_remision_sirve_para_aplicar_los_tributos_y_no_es_denuncia (r : RemisionDelReceptor) :
    PuedeUsarlaParaAplicarLosTributos r = true ∧ EsDenunciaPublica r = false := ⟨rfl, rfl⟩

/-! ## Disposiciones del real decreto (DA1 a DA3 y DF1 a DF4) -/

/-- [RD DA1] Autorización del Departamento de Gestión Tributaria que dispensa de ciertos datos del
registro de alta. -/
structure Autorizacion where
  /-- [RD DA1] La autorización la concede el Departamento de Gestión Tributaria. -/
  concedidaPorGestionTributaria : Bool := false
  /-- [RD DA1] Datos de facturación dispensados por la autorización. -/
  datosDispensados : List CampoAlta := []
  deriving Repr, DecidableEq

/-- [RD DA1] Con autorización, el dato dispensado no es obligatorio en el registro de facturación. -/
def ExigibleElCampo (a : Autorizacion) (c : CampoAlta) : Prop :=
  ¬ (a.concedidaPorGestionTributaria = true ∧ c ∈ a.datosDispensados)

instance (a : Autorizacion) (c : CampoAlta) : Decidable (ExigibleElCampo a c) :=
  inferInstanceAs (Decidable (¬ (_ ∧ _)))

theorem con_autorizacion_el_dato_dispensado_no_es_exigible (c : CampoAlta) :
    ¬ ExigibleElCampo { concedidaPorGestionTributaria := true, datosDispensados := [c] } c := by
  simp [ExigibleElCampo]

theorem sin_autorizacion_todos_los_datos_son_exigibles (c : CampoAlta) :
    ExigibleElCampo { datosDispensados := [c] } c := by
  simp [ExigibleElCampo]

/-- [RD DA1] Cuando un dato deja de ser obligatorio por la autorización, «deberá indicarse tal
circunstancia» en el registro de facturación: la dispensa no ampara el silencio. -/
def DispensaIndicada (a : Autorizacion) (c : CampoAlta) (seIndicaEnElRegistro : Bool) : Prop :=
  a.concedidaPorGestionTributaria = true ∧ c ∈ a.datosDispensados → seIndicaEnElRegistro = true

instance (a : Autorizacion) (c : CampoAlta) (b : Bool) : Decidable (DispensaIndicada a c b) :=
  inferInstanceAs (Decidable (_ → _))

theorem el_dato_dispensado_ha_de_indicarse_en_el_registro (c : CampoAlta) :
    ¬ DispensaIndicada { concedidaPorGestionTributaria := true, datosDispensados := [c] } c false := by
  simp [DispensaIndicada]

theorem sin_dispensa_no_hay_nada_que_indicar (c : CampoAlta) :
    DispensaIndicada ({ datosDispensados := [c] } : Autorizacion) c false := by
  simp [DispensaIndicada]

/-- [RD DA1] La autorización no dispensa de los datos que no ha hecho constar. -/
theorem la_autorizacion_no_dispensa_de_los_demas_datos (c otro : CampoAlta) (h : otro ≠ c) :
    ExigibleElCampo { concedidaPorGestionTributaria := true, datosDispensados := [c] } otro := by
  simp [ExigibleElCampo, h]

/-- [RD DA2] Sujeto al que la disposición adicional segunda imputa los requisitos del art. 8: la agencia
de viajes que expide las facturas en los supuestos de la disposición adicional cuarta del Reglamento de
facturación. -/
inductive SujetoDeLosRequisitos where
  /-- [RD DA2] La agencia de viajes que expide las facturas de la disposición adicional cuarta. -/
  | agenciaDeViajes
  deriving Repr, DecidableEq

/-- [RD DA2] En los casos de la disposición adicional cuarta del Reglamento de facturación, «los
requisitos de los sistemas informáticos de facturación establecidos en el artículo 8 [...] serán
exigibles a las agencias de viajes que expidan las facturas». Fuera de esos supuestos el precepto no
designa sujeto: devuelve `none` y la sujeción se rige por el art. 3.1. -/
def sujetoDeLosRequisitos (esSupuestoDeLaDA4ROF : Bool) : Option SujetoDeLosRequisitos :=
  if esSupuestoDeLaDA4ROF then some .agenciaDeViajes else none

theorem en_las_facturas_de_la_da4_del_rof_responde_la_agencia :
    sujetoDeLosRequisitos true = some .agenciaDeViajes := by decide

theorem fuera_de_la_da4_del_rof_el_precepto_no_designa_sujeto :
    sujetoDeLosRequisitos false = none := by decide

/-- [RD DA3] Deberes que la disposición adicional tercera impone a la Agencia Estatal de Administración
Tributaria al integrar los registros en los libros registro. -/
inductive DeberDeLaAgencia where
  /-- [RD DA3] Poner a disposición de los usuarios de VERI*FACTU, de forma conjunta, la información
  remitida de las facturas expedidas. -/
  | ponerLaInformacionDeFormaConjunta
  /-- [RD DA3] Facilitar las herramientas para completar en la sede electrónica la llevanza de los
  libros registro. -/
  | facilitarHerramientasParaLosLibros
  /-- [RD DA3] Permitir al destinatario descargar la información de las facturas recibidas para
  integrarla en sus libros registro. -/
  | permitirLaDescargaAlDestinatario
  deriving Repr, DecidableEq

/-- [RD DA3] Los deberes de la Agencia al desarrollar la integración en los libros registro. -/
def deberesDeLaAgencia : List DeberDeLaAgencia :=
  [.ponerLaInformacionDeFormaConjunta, .facilitarHerramientasParaLosLibros,
   .permitirLaDescargaAlDestinatario]

theorem la_agencia_ha_de_permitir_la_descarga_al_destinatario :
    deberesDeLaAgencia.contains .permitirLaDescargaAlDestinatario = true := by decide

theorem la_agencia_facilita_las_herramientas :
    deberesDeLaAgencia.contains .facilitarHerramientasParaLosLibros = true := by decide

/-- [RD DF1] Factura expedida con un sistema del reglamento, a efectos de las modificaciones que la
disposición final primera introduce en el Reglamento de facturación. -/
structure FacturaDelSistema where
  /-- [RVF 10.1.f] [RD DF1] La factura es completa o simplificada. -/
  clase : ClaseFactura := .completa
  /-- [RD DF1], apartado Uno, art. 6.5.a) del Reglamento de facturación: representación gráfica del
  contenido parcial de la factura mediante un código «QR». -/
  llevaCodigoQR : Bool := false
  /-- [RD DF1], apartado Uno, art. 6.5.b) del Reglamento de facturación: frase «Factura verificable en
  la sede electrónica de la AEAT» o «VERI*FACTU». -/
  llevaFraseVerificable : Bool := false
  deriving Repr, DecidableEq

/-- [RD DF1], apartado Uno, art. 6.5.b) del Reglamento de facturación: las facturas del sistema
«incorporarán además la frase» «Factura verificable en la sede electrónica de la AEAT» o «VERI*FACTU»
«únicamente en aquellos casos en los que el sistema informático realice la remisión de todos los
registros». El precepto tiene dos direcciones —la frase es obligatoria cuando se remite todo y está
prohibida cuando no—, no solo la segunda. -/
def LlevaLaFraseConforme (f : FacturaDelSistema) (remiteTodos : Bool) : Prop :=
  f.llevaFraseVerificable = remiteTodos

instance (f : FacturaDelSistema) (b : Bool) : Decidable (LlevaLaFraseConforme f b) :=
  inferInstanceAs (Decidable (_ = _))

/-- [RD DF1] Toda factura expedida con estos sistemas lleva el código «QR», también la simplificada
(apartado Dos). -/
def LlevaElCodigoQR (f : FacturaDelSistema) : Prop := f.llevaCodigoQR = true

instance (f : FacturaDelSistema) : Decidable (LlevaElCodigoQR f) :=
  inferInstanceAs (Decidable (_ = true))

/-- [RD DF1], apartado Tres (= art. 8.4 del Reglamento de facturación): la autenticidad del origen y la
integridad del contenido de la factura «se presumirán acreditadas cuando se haya expedido utilizando un
sistema o programa informático en conformidad con los requisitos» del reglamento. La única condición es
esa: el código «QR» y la frase del art. 6.5 son obligaciones del formato, no presupuestos de la
presunción. -/
def SePresumeLaAutenticidad (sistemaConformeAlReglamento : Bool) : Prop :=
  sistemaConformeAlReglamento = true

instance (b : Bool) : Decidable (SePresumeLaAutenticidad b) :=
  inferInstanceAs (Decidable (_ = _))

/-- [RD DF1] El sistema que no remite todos los registros no puede llevar la frase: está prohibida. -/
theorem el_sistema_que_no_remite_no_puede_llevar_la_frase (f : FacturaDelSistema)
    (h : f.llevaFraseVerificable = true) : ¬ LlevaLaFraseConforme f false := by
  simp [LlevaLaFraseConforme, h]

/-- [RD DF1] El sistema que remite todos los registros ha de llevar la frase: es obligatoria. -/
theorem el_sistema_que_remite_todo_ha_de_llevar_la_frase (f : FacturaDelSistema)
    (h : f.llevaFraseVerificable = false) : ¬ LlevaLaFraseConforme f true := by
  simp [LlevaLaFraseConforme, h]

theorem la_simplificada_tambien_lleva_el_codigo_qr :
    LlevaElCodigoQR { clase := .simplificada, llevaCodigoQR := true } := by decide

example : ¬ LlevaElCodigoQR { clase := .simplificada } := by decide

/-- [RD DF1] Sin sistema conforme al reglamento no hay presunción de autenticidad: es la única
condición que el precepto pone. -/
theorem sin_sistema_conforme_no_hay_presuncion_de_autenticidad :
    ¬ SePresumeLaAutenticidad false := by decide

example : SePresumeLaAutenticidad true := by decide

/-- [RD DF2] El real decreto se aprueba al amparo del art. 149.1.14.ª de la Constitución, que atribuye
al Estado la competencia sobre la hacienda general. -/
structure TituloCompetencial where
  articulo : Nat := 149
  apartado : Nat := 1
  regla : Nat := 14
  deriving Repr, DecidableEq

/-- [RD DF2] El título competencial del real decreto. -/
def tituloCompetencial : TituloCompetencial := {}

theorem el_reglamento_se_dicta_por_la_hacienda_general :
    tituloCompetencial = { articulo := 149, apartado := 1, regla := 14 } := by decide

/-- [RD DF3] Aspectos del reglamento que la orden ministerial de la persona titular del Ministerio de
Hacienda y Función Pública puede detallar técnicamente. -/
inductive AspectoDesarrollable where
  /-- [RD DF3.a] Especificaciones técnicas y funcionales del sistema del art. 7.a), en particular las
  del art. 8. -/
  | especificacionesDelSistema
  /-- [RD DF3.b] Condiciones y límites de la aplicación informática del art. 7.b). -/
  | limitesDeLaAplicacion
  /-- [RD DF3.c] Estructura y formato del registro de alta del art. 10. -/
  | estructuraDelAlta
  /-- [RD DF3.d] Estructura y formato del registro de anulación del art. 11.2. -/
  | estructuraDeLaAnulacion
  /-- [RD DF3.e] Política de firma y especificaciones de la huella y de la firma electrónica del
  art. 12. -/
  | especificacionesDeHuellaYFirma
  /-- [RD DF3.f] Contenido de la declaración responsable del art. 13.4. -/
  | contenidoDeLaDeclaracion
  /-- [RD DF3.g] Especificaciones técnicas de la remisión voluntaria de los arts. 15 y 16.1. -/
  | especificacionesDeLaRemision
  /-- [RD DF3.h] Herramientas de la disposición adicional tercera. -/
  | herramientasDeIntegracion
  /-- [RD DF3.i] Datos que se añaden al registro de alta para completar los libros registro. -/
  | datosParaLosLibros
  /-- [RD DF3.j] Plazos y forma de renunciar al «Sistema de emisión de facturas verificables». -/
  | renunciaAlSistema
  deriving Repr, DecidableEq

/-- [RD DF3] Los diez aspectos desarrollables por orden ministerial, letras a) a j). -/
def aspectosDesarrollables : List AspectoDesarrollable :=
  [.especificacionesDelSistema, .limitesDeLaAplicacion, .estructuraDelAlta,
   .estructuraDeLaAnulacion, .especificacionesDeHuellaYFirma, .contenidoDeLaDeclaracion,
   .especificacionesDeLaRemision, .herramientasDeIntegracion, .datosParaLosLibros,
   .renunciaAlSistema]

theorem el_desarrollo_por_orden_cubre_la_huella_y_la_firma :
    aspectosDesarrollables.contains .especificacionesDeHuellaYFirma = true := by decide

theorem la_renuncia_al_sistema_se_regula_por_orden :
    aspectosDesarrollables.contains .renunciaAlSistema = true := by decide

theorem el_desarrollo_tiene_diez_aspectos : aspectosDesarrollables.length = 10 := by decide

/-! ## Entrada en vigor y plazos de adaptación (DF4) -/

/-- [RD DF4], párrafo primero: el real decreto y el reglamento entran en vigor al día siguiente de su
publicación en el «Boletín Oficial del Estado». -/
def entradaEnVigor (publicacion : Dia) : Dia := publicacion + 1

theorem entra_en_vigor_al_dia_siguiente (d : Dia) : entradaEnVigor d = d + 1 := rfl

theorem la_publicacion_obliga_desde_el_dia_siguiente :
    entradaEnVigor 0 = 1 := by decide

/-- Plazos y umbral de la adaptación que la disposición final cuarta no fija y que recibe, por
remisión, de la disposición final cuarta del Real Decreto 238/2026, de 25 de marzo. Esa norma no está
en `fuentes/`, de modo que este módulo no reproduce ni afirma su contenido: los meses de cada tramo y
el umbral que los separa se reciben como parámetros. -/
structure PlazosDeAdaptacion where
  /-- [RD DF4], párrafo segundo: meses de que dispone el obligado del art. 3.1 según el «plazo previsto
  en la letra b) del apartado 1 de la disposición final cuarta» del Real Decreto 238/2026. -/
  mesesObligados : Nat
  /-- Remisión a la letra a) del mismo apartado, que el párrafo segundo no cita: meses del obligado que
  supera el umbral, para la lectura escalonada de `Criterios.plazoEscalonado`. -/
  mesesObligadosSobreUmbral : Nat
  /-- Umbral de volumen de operaciones que separa los dos tramos de la letra a), en céntimos. -/
  umbralVolumenOperaciones : Centimos

/-- ¿Supera el obligado el umbral de volumen de operaciones que la norma remitida fija para escalonar
el plazo? -/
def ExcedeElUmbral (p : PlazosDeAdaptacion) (o : Obligado) : Bool :=
  p.umbralVolumenOperaciones < o.volumenOperaciones

/-- [RD DF4], párrafo segundo: meses de que dispone el obligado del art. 3.1 para tener adaptados los
sistemas. Con la lectura literal son los meses de la letra b) del apartado 1 de la disposición final
cuarta del Real Decreto 238/2026 para todos; con la escalonada, los de su letra a) o b) según el
volumen de operaciones. El dies a quo lo pone esa norma y el módulo no lo fija: se recibe en
`vencimientoDeLaAdaptacion`. -/
def mesesAdaptacionObligados (c : Criterios) (p : PlazosDeAdaptacion) (excedeElUmbral : Bool) : Nat :=
  if c.plazoEscalonado then
    if excedeElUmbral then p.mesesObligadosSobreUmbral else p.mesesObligados
  else p.mesesObligados

/-- [RD DF4], párrafo tercero: nueve meses desde la entrada en vigor de la orden ministerial de la
disposición final tercera para que los productores y comercializadores ofrezcan sus productos
plenamente adaptados. -/
def mesesAdaptacionProductores : Nat := 9

/-- [RD DF4], párrafo tercero, segunda frase: los sistemas incluidos en contratos de mantenimiento
plurianual contratados antes del vencimiento de los nueve meses se adaptan en la fecha de los
obligados del art. 3.1. -/
def mesesAdaptacionProductor (c : Criterios) (p : PlazosDeAdaptacion) (excedeElUmbral : Bool)
    (mantenimientoPlurianualAnterior : Bool) : Nat :=
  if mantenimientoPlurianualAnterior then mesesAdaptacionObligados c p excedeElUmbral
  else mesesAdaptacionProductores

/-- [RD DF4], párrafo cuarto: nueve meses para que la Agencia Estatal de Administración Tributaria tenga
disponible el servicio de recepción de los registros remitidos por los sistemas verificables. -/
def mesesServicioDeRecepcion : Nat := 9

/-- [RD DF4] El plazo de los productores y comercializadores vence antes que el de los obligados
tributarios, con cualquiera de las dos lecturas del plazo de estos y siempre que el plazo recibido
para los obligados sea superior a nueve meses, que es lo único que el texto permite comparar. -/
theorem los_productores_van_antes_que_los_obligados (c : Criterios) (p : PlazosDeAdaptacion)
    (excede : Bool) (h : mesesAdaptacionProductores < p.mesesObligados)
    (hs : mesesAdaptacionProductores < p.mesesObligadosSobreUmbral) :
    mesesAdaptacionProductores < mesesAdaptacionObligados c p excede := by
  cases c with
  | mk escalonado => cases escalonado <;> cases excede <;> simp_all [mesesAdaptacionObligados]

/-- [RD DF4] El sistema en mantenimiento plurianual anterior se adapta en la misma fecha que los
obligados del art. 3.1, y no a los nueve meses. -/
theorem el_mantenimiento_plurianual_va_con_los_obligados (c : Criterios) (p : PlazosDeAdaptacion)
    (excede : Bool) :
    mesesAdaptacionProductor c p excede true = mesesAdaptacionObligados c p excede := by
  simp [mesesAdaptacionProductor]

theorem sin_mantenimiento_plurianual_el_plazo_es_de_nueve_meses (c : Criterios) (p : PlazosDeAdaptacion)
    (excede : Bool) : mesesAdaptacionProductor c p excede false = 9 := by
  simp [mesesAdaptacionProductor, mesesAdaptacionProductores]

/-- [RD DF4] El servicio de recepción de la Agencia vence en el mismo plazo que la adaptación de los
productores: nueve meses. -/
theorem el_servicio_de_recepcion_va_con_los_productores :
    mesesServicioDeRecepcion = mesesAdaptacionProductores := rfl

/-- Cifras de ejemplo para los casos de prueba, no las de la norma remitida: el módulo no puede leerla y
no afirma su contenido. -/
def plazosDePrueba : PlazosDeAdaptacion where
  mesesObligados := 24
  mesesObligadosSobreUmbral := 12
  umbralVolumenOperaciones := euros 8000000

/-- [RD DF4] Vencimiento de la obligación de adaptación, contado desde la fecha que sirva de dies a quo —la
entrada en vigor de la orden técnica de la DF3 para los productores y la que dé la norma remitida para los
obligados del art. 3.1— con el calendario que se reciba; en el de días naturales, un mes son 30 días. -/
def vencimientoDeLaAdaptacion (cal : Calendario) (entradaEnVigorDeLaOrden : Dia) (meses : Nat) : Dia :=
  cal.masMeses entradaEnVigorDeLaOrden meses

/-- [RD DF4] Con la orden en vigor el día 100 y el calendario de días naturales, un plazo recibido de
veinticuatro meses para los obligados vence el día 820. -/
example : vencimientoDeLaAdaptacion Calendario.naturales 100
    (mesesAdaptacionObligados {} plazosDePrueba false) = 820 := by decide

/-- [RD DF4] Con el mismo calendario, los nueve meses de los productores vencen antes: el día 370. -/
example : vencimientoDeLaAdaptacion Calendario.naturales 100 mesesAdaptacionProductores = 370 := by
  decide

example : ExcedeElUmbral plazosDePrueba { volumenOperaciones := euros 8000001 } = true := by decide
example : ExcedeElUmbral plazosDePrueba { volumenOperaciones := euros 8000000 } = false := by decide

/-- [RD DF4] Con la lectura literal, el volumen de operaciones no altera el plazo de los obligados. -/
theorem con_la_lectura_literal_el_volumen_no_altera_el_plazo (p : PlazosDeAdaptacion) (b : Bool) :
    mesesAdaptacionObligados {} p b = mesesAdaptacionObligados {} p false := by
  simp [mesesAdaptacionObligados]

/-- [RD DF4] Con la lectura escalonada, el que supera el umbral se adapta en el plazo de la letra a) y
no en el de la letra b). -/
theorem el_que_supera_el_umbral_se_adapta_en_el_plazo_de_la_letra_a (p : PlazosDeAdaptacion) :
    mesesAdaptacionObligados { plazoEscalonado := true } p true = p.mesesObligadosSobreUmbral := by
  simp [mesesAdaptacionObligados]

/-- [RD DF4] El plazo de los obligados del art. 3.1 no está en el texto: lo recibe, y por eso el módulo
no puede fijar un día de vencimiento sin que se le entregue. -/
theorem el_plazo_de_los_obligados_es_el_que_se_recibe (p : PlazosDeAdaptacion) :
    mesesAdaptacionObligados {} p false = p.mesesObligados := by
  simp [mesesAdaptacionObligados]

/-! ## Propuestas para el núcleo -/

/-! El encadenamiento por huella del registro anterior (arts. 8.2.b, 10.1.ñ y 12) es la misma estructura
que necesitan el suministro inmediato de información del art. 62.6 del Reglamento del IVA y los libros
registro electrónicos: una secuencia de registros fechados en la que cada uno lleva la huella del
anterior. Si otro módulo lo formaliza, `Huella`, `Registro`, `Enlazado`, `huellaEsperada`,
`huellasCoherentes`, `enlacesValidos` y `cadenaValida` deberían vivir en `LeyEspanola/Nucleo/`. Aquí
`Registro` se reduce a los campos que intervienen en el encadenamiento. -/

end LeyEspanola.OtrosTributos.ReglamentoVerifactu
