# Alcance de Lean para el problema 461

[P461Model](../../lean/Erdos/P461Model.lean) corresponde a [la construcción del modelo](modelo.md). Para comprobarlo se usa `lake build Erdos.P461Model` desde lean.

* inv suma la función de Möbius sobre múltiplos hasta N. El lema column calcula cada suma interior por la biyección con los divisores de un cociente. over_multiples y to_factors prueban respectivamente la inversión y el cambio a los factores k.
* mixture y normalization comprueban las identidades de frecuencias y suma uno al especificar la frecuencia P de la rama independiente. sign_bound y headroom comprueban las últimas desigualdades numéricas de los pesos de §§2–3, suponiendo las cotas expresadas allí.
* factorial_test da la desigualdad puntual del segundo argumento de §4.

La estimación uniforme de Möbius, las integrales y la elección de escala, la construcción probabilística, la uniformidad por unidades, las estimaciones de primos y los límites en distribución siguen en la prueba matemática. La simulación en Python se verifica por separado.
