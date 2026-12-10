import LeyEspanola.IRPF.Tipos
import LeyEspanola.IRPF.HechoImponible
import LeyEspanola.IRPF.ImputacionTemporal
import LeyEspanola.IRPF.Exenciones
import LeyEspanola.IRPF.RendimientosTrabajo
import LeyEspanola.IRPF.RentasEnEspecie
import LeyEspanola.IRPF.CapitalInmobiliario
import LeyEspanola.IRPF.CapitalMobiliario
import LeyEspanola.IRPF.ActividadesEconomicas
import LeyEspanola.IRPF.GananciasPatrimoniales
import LeyEspanola.IRPF.ValoracionYLoterias
import LeyEspanola.IRPF.BaseImponibleYLiquidable
import LeyEspanola.IRPF.Minimos
import LeyEspanola.IRPF.CuotaYEscalas
import LeyEspanola.IRPF.Deducciones
import LeyEspanola.IRPF.TributacionConjunta
import LeyEspanola.IRPF.RegimenesInternacionales
import LeyEspanola.IRPF.PagosACuenta
import LeyEspanola.IRPF.Gestion
import LeyEspanola.IRPF.RegimenesTransitorios
import LeyEspanola.IRPF.Remisiones
import LeyEspanola.IRPF.Liquidacion
import LeyEspanola.IRPF.Disposiciones
import LeyEspanola.IRPF.ReglamentoIRPF
import LeyEspanola.IRPF.LiquidacionAutonomo
import LeyEspanola.IRPF.ArrendamientoDetallado
import LeyEspanola.IRPF.FIFOValoresYCripto
import LeyEspanola.IRPF.HerenciasYTransmisionesComplejas

/-!
# Ley del Impuesto sobre la Renta de las Personas Físicas (Ley 35/2006)

Módulo agregador de la formalización en Lean 4 de la Ley 35/2006, de 28 de noviembre, del IRPF
(`BOE-A-2006-20764`, texto consolidado oficial del BOE a 25/11/2026).

Comprende los 22 módulos temáticos bajo `LeyEspanola/IRPF/`:
* `Tipos`: aritmética exacta en céntimos de euro (`Centimos`, `Saldo`) y puntos básicos (`PuntosBasicos`), escalas progresivas y tipos comunes.
* `HechoImponible`: Título Preliminar y Título I Capítulos I–II salvo art. 7 (arts. 1–6 y 8–11).
* `ImputacionTemporal`: Título I Capítulo III (arts. 12–14).
* `Exenciones`: art. 7 completo (letras a–z) y DA 19.ª, 43.ª, 51.ª, 63.ª y 65.ª.
* `RendimientosTrabajo`: arts. 17–20 y DA 53.ª.
* `RentasEnEspecie`: arts. 42–43 y DT 24.ª.
* `CapitalInmobiliario`: arts. 21–24, 85, DA 55.ª y DT 38.ª.
* `CapitalMobiliario`: arts. 25–26, DA 3.ª y DA 26.ª.
* `ActividadesEconomicas`: arts. 16, 27–32 y DT 32.ª.
* `GananciasPatrimoniales`: arts. 33–39.
* `ValoracionYLoterias`: arts. 40–41 y DA 33.ª.
* `BaseImponibleYLiquidable`: arts. 15, 44–55 y 61 bis.
* `Minimos`: Título V (arts. 56–61).
* `CuotaYEscalas`: arts. 62–66, 71–77, 79–80 y DA 32.ª.
* `Deducciones`: arts. 67–70, 80 bis, 81, 81 bis, DA 48.ª, 50.ª, 57.ª, 58.ª, 61.ª, 62.ª y DT 15.ª, 18.ª.
* `TributacionConjunta`: Título IX (arts. 82–84).
* `RegimenesInternacionales`: arts. 91–92, 94–95 ter y DA 66.ª.
* `PagosACuenta`: arts. 99–101.
* `Gestion`: arts. 86–108 (regímenes especiales, obligación de declarar, autoliquidación, devolución, sanciones y jurisdicción).
* `RegimenesTransitorios`: DT 2.ª, DT 9.ª, DT 12.ª y DT 22.ª.
* `Remisiones`: mapa tipado, generado desde `fuentes/remisiones/IRPF.tsv`, de las remisiones de la
  ley a normas externas (el reglamento del impuesto, la Ley General Tributaria, los textos
  refundidos, la Ley de Presupuestos, los convenios de doble imposición y el Derecho de la Unión).
* `Liquidacion`: la liquidación completa encadenada de extremo a extremo (arts. 15, 17 a 26, 33, 35, 47 a 50, 51 a 61, 62, 63, 66, 67, 68, 73, 74, 76, 77 y 79), con seis escenarios comprobados y las fricciones y lagunas que aparecen al encadenar los demás módulos.
* `Disposiciones`: las disposiciones adicionales, transitorias, derogatorias y finales con regla vigente
  (DA 2.ª, 4.ª, 5.ª, 6.ª, 7.ª, 15.ª, 17.ª, 18.ª, 20.ª, 23.ª, 37.ª, 54.ª, 59.ª y 60.ª; DT 1.ª, 3.ª, 5.ª y
  8.ª; DD 1.ª y 2.ª; DF 7.ª y 8.ª) y la lista razonada de las que no la tienen.

Y el desarrollo reglamentario:
* `ReglamentoIRPF`: Reglamento del IRPF (RD 439/2007).

Y los módulos de liquidación encadenada y motores de detalle:
* `LiquidacionAutonomo`: liquidación anual de un autónomo de extremo a extremo.
* `ArrendamientoDetallado`: amortización, gastos, límite del art. 23.1.a).1.º, reducción por vivienda e imputación de rentas.
* `FIFOValoresYCripto`: motor FIFO de valores, criptomonedas y fondos (arts. 33.5, 34.1, 35, 37 y 94 LIRPF).
* `HerenciasYTransmisionesComplejas`: transmisiones patrimoniales complejas, herencias, desmembración y reinversión.
-/
