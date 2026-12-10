import LeyEspanola.ITPAJD.Tipos
import LeyEspanola.ITPAJD.TransmisionesYActosJuridicos
import LeyEspanola.ITPAJD.ReglamentoITPAJD
import LeyEspanola.ITPAJD.FlujosITPAJD

/-!
# Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados (RDLeg 1/1993)

Agrega todos los módulos del TRLITPAJD:

- `LeyEspanola.ITPAJD.Tipos`: tipos monetarios, porcentajes y utilidades de cálculo.
- `LeyEspanola.ITPAJD.TransmisionesYActosJuridicos`: compatibilidad entre modalidades,
  Transmisiones Patrimoniales Onerosas (delimitación IVA, valor de referencia, tipos, escala
  de arrendamientos), Operaciones Societarias (constitución/aumento exentos, disolución/reducción
  al 1 %), Actos Jurídicos Documentados (prestamista en hipoteca, cuota fija y gradual 0,50 %,
  letras de cambio), exenciones (art. 45) y gestión (RDLeg 1/1993 completo, arts. 1–58).
- `LeyEspanola.ITPAJD.ReglamentoITPAJD`: Reglamento del ITPAJD (RD 828/1995).
- `LeyEspanola.ITPAJD.FlujosITPAJD`: flujos completos (calificación → base → tipo → exención → cuota).
-/
