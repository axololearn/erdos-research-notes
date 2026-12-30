# Estado del problema de los dos mcm

30 de diciembre de 2026 UTC. El [enunciado completo y los antecedentes](frontera.md) distinguen los dos intervalos de igual longitud de otras preguntas sobre mcm.

## ¿Cuánto faltaría explorar?

Para cada $k\ge3$ damos un [extremo superior computable](criticos.md) usando abc efectivo sobre los enteros y dos divisores cuadrados en el mismo valor. La fórmula no contiene constantes inefectivas. Para k impar o $k+1$ cuadrado impar hay una [segunda cota directa](pesos.md) con diferencias de logaritmos. Son demasiado grandes para enlazar con los intervalos de exclusión conocidos. Por eso no se puede afirmar que el problema quede resuelto, ni siquiera para siete.

Para la parte algebraica, [la estimación de valores críticos](extremos.md) controla los solapamientos uniformemente en el factor real de escala y [el recuento de nodos](genero.md) da el género. La [salida modular](../../experiments/677/criticos.txt) se refiere a los solapamientos y no a la existencia de soluciones enteras.

## ¿Qué tendría que cumplir un primer ejemplo?

* [Energía de la rejilla](energia.md) para los factores de exceso y [cantidad de celdas de primos grandes](aristas.md). Se estudian pesos simultáneos en vez de examinar una sola pareja.
* [Intersección y separación de cinco alturas](conicas.md). Se controla el número de puntos de cada razón admisible. [Signo de la parte truncada](resto.md) reduce el umbral de exclusión cuando hay una potencia racional.
* [Compatibilidad en cada primo con aproximación simultánea](local.md). Hay candidatos aritméticos por ambos lados de la igualdad tan próximos como se quiera. [Símbolos de una rejilla simulada](reciprocidad.md), [rigidez para longitudes grandes](trasladar.md) y [prueba alternativa por diferencias](desplazar.md) muestran por qué esos signos tampoco bastan. La construcción con símbolos no impone las congruencias completas en los primos de la rejilla.

Cada texto identifica los resultados externos o hipótesis que usa. La comprobación con Lean se limita a los pasos descritos en cada nota. La dificultad restante es excluir **una sola pareja** del rango intermedio, para cada k y razón, o exhibir una colisión exacta.
