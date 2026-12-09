import LeyEspanola.IRNR.Tipos
import LeyEspanola.IRNR.NoResidentes
import LeyEspanola.IRNR.ReglamentoIRNR
import LeyEspanola.IRNR.FlujosIRNR

/-!
# Impuesto sobre la Renta de no Residentes (RDLeg 5/2004)

Agrega todos los módulos del TRLIRNR:

- `LeyEspanola.IRNR.Tipos`: tipos monetarios, porcentajes y utilidades de cálculo.
- `LeyEspanola.IRNR.NoResidentes`: hecho imponible, establecimiento permanente (obras > 6 meses),
  rentas exentas (matriz-filial 5 %, intereses UE, aeronaves), rentas con y sin EP (base íntegra vs
  gastos UE/EEE del art. 24.6, tipos 24 % / 19 %, escala de pensiones, retención del 3 % en
  inmuebles y afección por el menor), gravamen especial del 3 % (arts. 40–45), opción de tributar
  por IRPF (art. 46), retenciones y disposiciones adicionales (RDLeg 5/2004 completo).
- `LeyEspanola.IRNR.ReglamentoIRNR`: Reglamento del IRNR (RD 1776/2004).
- `LeyEspanola.IRNR.FlujosIRNR`: flujos completos de la renta del no residente de extremo a extremo.
-/
