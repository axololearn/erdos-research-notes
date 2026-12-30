# Punto de retorno al 719

30 de diciembre de 2026 UTC. La nueva cota está en [pendiente §5](pendiente.md), para cualquier número de vértices y $r\ge12287$. La ganancia de .004 por símplice se transmite íntegra a todo rango superior mediante enlaces. Se usó como antecedente el umbral de 16383 del suplemento de Lopez. La [revisión de antecedentes](frontera2.md) incluye la precisión sobre la carga roja.

* Repetir desde la raíz `python3 -O experiments/719/precio.py` y `python3 -O experiments/719/torneos.py`. Controles independientes en [Shearer](../review-719-shearer.md) y [dos señales](../review-719-doble.md).
* [Lean](lean2.md) verifica el paso a todos los rangos y a la formulación con símplices a partir de la hipótesis de cubierta inicial. La prueba de esa hipótesis combina papel, los insumos de Lopez y las verificaciones externas.
* En rango pequeño falta un método distinto o una construcción con más ahorro. En particular, para $r=3$ interesan los contactos de dos propietarios que repiten caras externas. La [ruta por prioridades](prioridad.md) deja requisitos cuantitativos de grados. El criterio de [raíces](raices.md) permite, en otra dirección, resolver enlaces con bloques que por separado excedían el presupuesto.
