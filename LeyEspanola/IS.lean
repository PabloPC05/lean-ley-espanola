import LeyEspanola.IS.Tipos
import LeyEspanola.IS.HechoImponibleYContribuyentes
import LeyEspanola.IS.BaseImponibleYGastos
import LeyEspanola.IS.ValoracionYExencionParticipaciones
import LeyEspanola.IS.ReduccionesYCompensacionBIN
import LeyEspanola.IS.TiposCuotaYDeducciones
import LeyEspanola.IS.RegimenesEspecialesEmpresas
import LeyEspanola.IS.ConsolidacionYReestructuracion
import LeyEspanola.IS.GestionYRetenciones
import LeyEspanola.IS.RegimenCooperativas
import LeyEspanola.IS.RegimenSOCIMI
import LeyEspanola.IS.ReglamentoIS
import LeyEspanola.IS.FlujosIS

/-!
# Impuesto sobre Sociedades (Ley 27/2014)

Agrega todos los módulos de la Ley del Impuesto sobre Sociedades (LIS):

- `LeyEspanola.IS.Tipos`: tipos monetarios, porcentajes, puntos básicos y utilidades de cálculo.
- `LeyEspanola.IS.HechoImponibleYContribuyentes`: naturaleza, ámbito, actividad económica,
  entidades patrimoniales, contribuyentes y exenciones (arts. 1–9).
- `LeyEspanola.IS.BaseImponibleYGastos`: determinación de la base, imputación temporal,
  amortizaciones, deterioros, gastos no deducibles y limitación de gastos financieros (arts. 10–16).
- `LeyEspanola.IS.ValoracionYExencionParticipaciones`: reglas de valoración, operaciones vinculadas,
  impuesto de salida y exención del 95 % sobre dividendos y plusvalías (arts. 17–22).
- `LeyEspanola.IS.ReduccionesYCompensacionBIN`: patent box, obra benéfico-social, reserva de
  capitalización (reforma Ley 7/2024), compensación de BINs y DA 15.ª (arts. 23–28, DA 15.ª).
- `LeyEspanola.IS.TiposCuotaYDeducciones`: tipos de gravamen (microempresas, ERD, nueva creación,
  DT 44.ª), tributación mínima del 15 % (art. 30 bis), doble imposición, bonificaciones (Ceuta y
  Melilla), deducciones I+D+i y pagos fraccionados + DA 14.ª (arts. 29–41, DT 44.ª, DA 14.ª).
- `LeyEspanola.IS.RegimenesEspecialesEmpresas`: AIE, UTE, capital-riesgo, arrendamiento de
  viviendas, ERD, reserva de nivelación, leasing, ETVE y entidades parcialmente exentas (arts. 42–54, 101–117).
- `LeyEspanola.IS.ConsolidacionYReestructuracion`: consolidación fiscal (con DA 19.ª), régimen
  FEAC de reestructuraciones y transparencia fiscal internacional (arts. 55–100, DA 19.ª).
- `LeyEspanola.IS.GestionYRetenciones`: índice de entidades, declaración, devoluciones, retenciones
  y conversión de activos por impuesto diferido (arts. 118–136, DA 13.ª).
- `LeyEspanola.IS.RegimenCooperativas`: régimen fiscal de las cooperativas (Ley 20/1990).
- `LeyEspanola.IS.RegimenSOCIMI`: régimen fiscal especial de las SOCIMI (Ley 11/2009).
- `LeyEspanola.IS.ReglamentoIS`: Reglamento del Impuesto sobre Sociedades (RD 634/2015).
- `LeyEspanola.IS.FlujosIS`: la liquidación encadenada de extremo a extremo.
-/
