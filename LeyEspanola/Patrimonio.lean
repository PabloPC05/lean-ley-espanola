import LeyEspanola.Patrimonio.Tipos
import LeyEspanola.Patrimonio.ImpuestoPatrimonio
import LeyEspanola.Patrimonio.GrandesFortunas
import LeyEspanola.Patrimonio.FlujosPatrimonio

/-!
# Impuesto sobre el Patrimonio e Impuesto Temporal de Solidaridad de las Grandes Fortunas

Agrega los módulos de imposición patrimonial estatal:

- `LeyEspanola.Patrimonio.Tipos`: tipos monetarios, porcentajes y utilidades de cálculo.
- `LeyEspanola.Patrimonio.ImpuestoPatrimonio`: Ley 19/1991 completa (exenciones de vivienda
  habitual y empresa familiar, obligación personal y real, valoración de inmuebles y valores,
  mínimo exento de 700.000 €, tarifa estatal de 8 tramos, límite conjunto IRPF-IP 60 %/80 %,
  bonificación Ceuta/Melilla 75 % y obligación de declarar > 2.000.000 €).
- `LeyEspanola.Patrimonio.GrandesFortunas`: Ley 38/2022 art. 3 (ITSGF sobre patrimonio neto
  > 3.000.000 €, mínimo exento 700.000 €, escala estatal 1,7 % / 2,1 % / 3,5 %, deducción de
  la cuota del IP efectivamente satisfecha, límite conjunto 60 %/80 % y Ceuta/Melilla).
- `LeyEspanola.Patrimonio.FlujosPatrimonio`: flujos completos del IP y del ITSGF.
-/
