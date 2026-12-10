import LeyEspanola.Territorial.IRPFAutonomico
import LeyEspanola.Territorial.IRPFAutonomicoNorte
import LeyEspanola.Territorial.IRPFAutonomicoSurEspanaInsular
import LeyEspanola.Territorial.DeduccionesIRPFMadrid
import LeyEspanola.Territorial.DeduccionesIRPFCataluna
import LeyEspanola.Territorial.DeduccionesIRPFAndaluciaYValencia
import LeyEspanola.Territorial.DeduccionesIRPFGalicia
import LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA
import LeyEspanola.Territorial.ISDyIPAutonomico
import LeyEspanola.Territorial.ISDyIPAutonomicoResto
import LeyEspanola.Territorial.ITPAJDAutonomico
import LeyEspanola.Territorial.ITPAJDAutonomicoResto
import LeyEspanola.Territorial.RegimenesForales
import LeyEspanola.Territorial.Alava.Tipos
import LeyEspanola.Territorial.DeduccionesAutonomicasVocabulario
import LeyEspanola.Territorial.DeduccionesIRPFAndaluciaYValencia
import LeyEspanola.Territorial.DeduccionesIRPFCataluna
import LeyEspanola.Territorial.DeduccionesIRPFCatalunaCooperativas
import LeyEspanola.Territorial.DeduccionesIRPFCatalunaViolenciaMachista
import LeyEspanola.Territorial.DeduccionesIRPFCatalunaViviendaHabitual
import LeyEspanola.Territorial.DeduccionesIRPFGalicia
import LeyEspanola.Territorial.DeduccionesIRPFMadrid
import LeyEspanola.Territorial.DeduccionesIRPFMurciaDonaciones
import LeyEspanola.Territorial.DeduccionesIRPFMurciaVivienda
import LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA
import LeyEspanola.Territorial.IRPFAndaluciaConceptos
import LeyEspanola.Territorial.IRPFAutonomicoSurEspanaInsular
import LeyEspanola.Territorial.ISDyIPAutonomicoResto
import LeyEspanola.Territorial.ITPAJDAutonomicoResto
import LeyEspanola.Territorial.MinimosIRPFGalicia
import LeyEspanola.Territorial.MinimosIRPFMadrid

/-!
# Capa territorial: parámetros autonómicos y forales

Agrega las capas paramétricas autonómicas y forales sobre los impuestos estatales:

- `LeyEspanola.Territorial.IRPFAutonomico`: IRPF: escalas, mínimos y deducciones por CCAA (cinco primeras comunidades).
- `LeyEspanola.Territorial.IRPFAutonomicoNorte`: escalas y mínimos autonómicos de Aragón, Asturias, Cantabria, Castilla y León y La Rioja.
- `LeyEspanola.Territorial.IRPFAutonomicoSurEspanaInsular`: escalas y mínimos autonómicos de Illes Balears, Canarias, Castilla-La Mancha, Extremadura y Murcia.
- `LeyEspanola.Territorial.DeduccionesIRPFMadrid`: deducciones autonómicas del IRPF de la Comunidad de Madrid.
- `LeyEspanola.Territorial.DeduccionesIRPFCataluna`: deducciones autonómicas del IRPF de Cataluña.
- `LeyEspanola.Territorial.DeduccionesIRPFAndaluciaYValencia`: deducciones autonómicas del IRPF de Andalucía y la Comunitat Valenciana.
- `LeyEspanola.Territorial.DeduccionesIRPFGalicia`: deducciones autonómicas del IRPF de Galicia.
- `LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA`: deducciones autonómicas del IRPF de las diez comunidades de régimen común restantes.
- `LeyEspanola.Territorial.ISDyIPAutonomico`: capa autonómica del ISD y del Impuesto sobre el Patrimonio (cinco primeras comunidades).
- `LeyEspanola.Territorial.ISDyIPAutonomicoResto`: capa autonómica del ISD y del Impuesto sobre el Patrimonio (diez comunidades restantes).
- `LeyEspanola.Territorial.ITPAJDAutonomico`: capa autonómica del ITP y el AJD (cinco primeras comunidades).
- `LeyEspanola.Territorial.ITPAJDAutonomicoResto`: capa autonómica del ITP y el AJD (diez comunidades restantes).
- `LeyEspanola.Territorial.RegimenesForales`: las cuatro Haciendas Forales: la capa paramétrica diferencial.
-/
