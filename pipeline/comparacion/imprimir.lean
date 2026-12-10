import LeyEspanola.Pruebas.ComparacionGaliciaManual

/-! Imprime la tabla de `LeyEspanola.Pruebas.ComparacionGaliciaManual` para que
`pipeline/comparar_manual.py` compare los dos módulos. Vive fuera de `LeyEspanola/` para que
`lake build` no ejecute nada. -/

open LeyEspanola.Pruebas.ComparacionGaliciaManual

def imprimirFilas : IO Unit := do
  for fila in filasComparacion do
    IO.println s!"CMP|{fila.deduccion}|{fila.entrada}|{fila.generado}|{fila.manual}"

#eval imprimirFilas
