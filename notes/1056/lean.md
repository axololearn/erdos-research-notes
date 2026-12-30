# Alcance de la comprobación de 1056

30 de diciembre de 2026 UTC. El módulo [P1056Groups](../../lean/Erdos/P1056Groups.lean) formaliza la selección ponderada de grupos al final de [modular §4](modular.md). Se dan soportes finitos no vacíos y pesos naturales. contacts acota por dieciséis el número de soportes que un soporte puede tocar, contándose a sí mismo, si cada uno tiene tamaño a lo sumo cuatro y cada índice pertenece a lo sumo a cuatro soportes. select deduce de esa cota una subfamilia con soportes disjuntos y al menos una dieciseisava parte del peso total. En la aplicación el peso del grupo es su número de etiquetas después de la selección aleatoria. No formalicé los argumentos de distribución, azar, rango ni aritmética de factoriales.

Compilé desde lean con `lake build Erdos.P1056Groups` y comprobé con `#print axioms` que ambas pruebas sólo usan propext, Classical.choice y Quot.sound.
