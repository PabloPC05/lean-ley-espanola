import LeyEspanola.IVA.Tipos
import LeyEspanola.IVA.HechoImponible
import LeyEspanola.IVA.ExencionesInteriores
import LeyEspanola.IVA.ExencionesExteriores
import LeyEspanola.IVA.LugarYDevengo
import LeyEspanola.IVA.BaseSujetosYTipos
import LeyEspanola.IVA.DeduccionesYProrrata
import LeyEspanola.IVA.RegimenSimplificadoYAgricultura
import LeyEspanola.IVA.RegimenesEspecialesOtros
import LeyEspanola.IVA.RecargoEquivalenciaYCaja
import LeyEspanola.IVA.VentanillaUnicaYFranquicia
import LeyEspanola.IVA.GestionYObligaciones
import LeyEspanola.IVA.ReglamentoIVA
import LeyEspanola.IVA.FlujosIVA

/-!
# Impuesto sobre el Valor Añadido (Ley 37/1992)

Agrega todos los módulos de la Ley del IVA (LIVA) y su Reglamento:

- `LeyEspanola.IVA.Tipos`: tipos comunes, importes y porcentajes.
- `LeyEspanola.IVA.HechoImponible`: título preliminar y título I: naturaleza, ámbito y hecho imponible (arts. 1–19).
- `LeyEspanola.IVA.ExencionesInteriores`: exenciones en operaciones interiores (art. 20).
- `LeyEspanola.IVA.ExencionesExteriores`: exenciones en las operaciones exteriores (arts. 21–67).
- `LeyEspanola.IVA.LugarYDevengo`: lugar de realización y devengo (arts. 68–77).
- `LeyEspanola.IVA.BaseSujetosYTipos`: base imponible, sujetos pasivos y tipos (arts. 78–91).
- `LeyEspanola.IVA.DeduccionesYProrrata`: deducciones y devoluciones (arts. 92–119 bis).
- `LeyEspanola.IVA.RegimenSimplificadoYAgricultura`: título IX, caps. I a III: régimen simplificado y de agricultura, ganadería y pesca.
- `LeyEspanola.IVA.RegimenesEspecialesOtros`: título IX, caps. IV, V, VI y IX: bienes usados, objetos de arte, antigüedades y objetos de colección, oro de inversión, agencias de viajes y grupo de entidades.
- `LeyEspanola.IVA.RecargoEquivalenciaYCaja`: título IX, caps. VII y X: recargo de equivalencia y criterio de caja.
- `LeyEspanola.IVA.VentanillaUnicaYFranquicia`: título IX, caps. XI y XII: ventanilla única (OSS e IOSS) y franquicia.
- `LeyEspanola.IVA.GestionYObligaciones`: títulos X a XIII: obligaciones, gestión, suspensión del ingreso e infracciones.
- `LeyEspanola.IVA.ReglamentoIVA`: Reglamento del IVA (RD 1624/1992).
- `LeyEspanola.IVA.FlujosIVA`: flujos completos: operaciones encadenadas de extremo a extremo.
-/
