# Alcance en Lean de la segunda ronda del 1210

[P1210Price](../../lean/Erdos/P1210Price.lean). En [precio](precio.md) el lema `parts` comprueba la identidad de suma parcial usada para el error en §1 con $m=n+1$ y los pesos empezando en índice cero. `absorb` resuelve la absorción escalar de §2 con el máximo de dos ramas y coeficiente de contracción supuesto. `secant` prueba para sumas finitas ponderadas la combinación de la cota por la cuerda y la del coste total en §3, con desigualdad puntual y coste total como hipótesis. Las entradas analíticas y los pasos a las integrales, la criba y las consecuencias probabilísticas se demuestran en papel.

Desde `lean` ejecutar `lake build Erdos.P1210Price` y consultar `#print axioms` para los tres lemas en el espacio de nombres `Erdos.P1210Price`. Sólo se obtuvieron `propext`, `Classical.choice` y `Quot.sound`.

[P1210Partners](../../lean/Erdos/P1210Partners.lean). En [unir](unir.md) el lema `point` acota la discrepancia puntual mediante los dos términos interiores y exteriores del §6 para valores reales, suponiendo las relaciones de soporte con el indicador y su contador. `half` verifica la cota para la diferencia de dos subconjuntos de igual cardinal dentro de un conjunto finito aplicada en §4. `adjust` comprueba el cambio de pesos por el coste medio del conductor en (8), con los logaritmos relativos como parámetros. La construcción de los aproximantes, los estimadores de criba y la consecuencia para 1210 quedan en papel.

Ejecutar `lake build Erdos.P1210Partners` en `lean`. `#print axioms` dio únicamente `propext`, `Classical.choice` y `Quot.sound` para los tres lemas en `Erdos.P1210Partners`.
