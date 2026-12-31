# Alcance de Lean para el problema 461

[P461Model](../../lean/Erdos/P461Model.lean) corresponde a [la construcción del modelo](modelo.md). Para comprobarlo se usa `lake build Erdos.P461Model` desde lean.

* inv suma la función de Möbius sobre múltiplos hasta N. El lema column calcula cada suma interior por la biyección con los divisores de un cociente. over_multiples y to_factors prueban respectivamente la inversión y el cambio a los factores k.
* mixture y normalization comprueban las identidades de frecuencias y suma uno al especificar la frecuencia P de la rama independiente. sign_bound y headroom comprueban las últimas desigualdades numéricas de los pesos de §§2–3, suponiendo las cotas expresadas allí.
* factorial_test da la desigualdad puntual del segundo argumento de §4.

La estimación uniforme de Möbius, las integrales y la elección de escala, la construcción probabilística, la uniformidad por unidades, las estimaciones de primos y los límites en distribución siguen en la prueba matemática. La simulación en Python se verifica por separado.

## Saltos y transferencia

[P461Jump](../../lean/Erdos/P461Jump.lean) compila por `lake build Erdos.P461Jump`. Comprobé #print axioms para los cinco teoremas, sólo propext, Classical.choice y Quot.sound.

* endpoints obtiene el máximo común divisor de dos partes a partir de las divisibilidades y la coprimalidad del centro con el paso auxiliar. symmetric y consecutive son los casos simétrico y consecutivo de [saltos](saltos.md), una vez conocidas las divisibilidades básicas y la coprimalidad.
* rows es el intercambio de las sumas de [Jordan §2](jordan.md), suponiendo la identidad de los pesos en cada entero. Usar los enteros de 1 a T, o las etiquetas ordinarias como m en la segunda aplicación. deviation acota la variación por la pérdida de una masa inferior común. Se aplica antes de normalizar con la masa de las filas ordinarias.

Las colas para primos distintos, la ley de divisores, el cálculo de los pesos, los argumentos asintóticos, la entropía y las aplicaciones a intervalos no se han formalizado.

## Bloques

[P461Blocks](../../lean/Erdos/P461Blocks.lean) compila por `lake build Erdos.P461Blocks`. Comprobé #print axioms para los tres lemas, sólo propext, Classical.choice y Quot.sound.

* next comprueba la desigualdad de un paso de (2) en [densos](densos.md) al tomar q entero y a como producto de todos los factores anteriores y sobrantes. Para z real puede emplearse su techo si se ajusta A al cociente por el techo.
* depth itera la contracción de la longitud logarítmica cada dos bloques completos. iterate eleva las desigualdades entre masas ya normalizadas con una cota común para eliminar la constante en cada paso.
* El recuento de Saias, la ley de Jordan y sus estimaciones, la elección de los bloques y la desigualdad de segundo momento quedan en papel.

## Trayectoria

[P461Flow](../../lean/Erdos/P461Flow.lean) se comprueba por `lake build Erdos.P461Flow`. Sólo propext, Classical.choice y Quot.sound en las consultas de axiomas.

* leakage da el cálculo de [flujo (2)](flujo.md) en una fila del generador, una vez conocidas las dos cuentas de incidencias por salida y por entrada. Se usa $c=d/T$ y $h=\log(T/d)$.
* variation controla el signo y la pérdida de la suma de términos lineales en §3. Las variables v y w son el estado actual y el estado siguiente en esperanza condicional. Se presupone la desigualdad de convexidad tras tomar la esperanza, con e la ganancia no lineal y d la variación condicional de la función convexa.
* tilt es la cancelación en §5 suponiendo el cambio de tasa de (7) con c positivo. No se formalizan las leyes de las esperas, la supermartingala, la convexidad ni las estimaciones analíticas de [repetir](repetir.md).
## Proyecciones

[P461Project](../../lean/Erdos/P461Project.lean) se recompila con `lake build Erdos.P461Project`. Las consultas de axiomas dan propext, Classical.choice y Quot.sound. Para el momento cuadrático de [quitar §4](quitar.md), fijados d y la marca, se toman las posiciones como índices i,j y sus masas como $w_i$.

* cross suma sobre parejas ordenadas suponiendo los límites del número $c_{ij}$ de elecciones de t que dan colisión. Con b igual a $1/T$ y q el tamaño de la familia da $A^2+qA/T$ como tope para la suma de cuadrados antes de dividir por q.
* energy centra la suma de cuadrados sobre la familia de elecciones y los residuos, ahora con $b=A/q$, $e=qA/T$, $a=A$. Se suponen el tope del segundo momento sin centrar y las identidades de masas.

La identificación del conteo de colisiones con el segundo momento, la inyectividad modular, la criba y la predicción se argumentan en papel.
