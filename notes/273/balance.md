# Estado de la investigación local del 273

30 de diciembre de 2026 UTC. El problema completo sobre clases de módulos distintos $p-1$ con p primo mayor que tres sigue abierto en este trabajo. Se obtienen tres condiciones necesarias para el mcm Q de los módulos. No se supone ningún límite en el mayor módulo de la cubierta ni se usan como entradas las exclusiones externas de [antecedentes](frontera.md).

1. $Q>10^{16}$ por [árbol](periodo.md) y [capacidades de dos cadenas](escalera.md). Reproducción en escalera §6 desde la raíz del proyecto con score.cpp y stairs.cpp. La salida intermedia de score tiene 780 prefijos por completar y su código de salida uno es deliberado. Repetí el cálculo con detección de desbordamiento y ambas comprobaciones independientes de stairs usaron el mismo fichero de prefijos.
2. $\omega(Q)\ge10$ por [soporte](soporte.md), con el tratamiento separado de la ausencia del tres. Reproducción en soporte §4 con bases.py y distinct.cpp. El código de los perfiles fijos de cinco filas supone la tabla validada por bases.py.
3. Al menos ocho factores distintos de Q están en $[5,4096]$, aunque el número de factores mayores sea arbitrario. La [reserva de tercer momento](cubo.md) se reproduce en §4 con los dos archivos anteriores y cubic.cpp, que incluye distinct.cpp en la compilación. Repetí las cinco filas con sanitizador de comportamiento indefinido sin variación.

Los archivos de programas se encuentran en [experiments/273](../../experiments/273/). El [alcance de Lean](lean.md) es parcial en los tres casos. Ninguna de las verificaciones de programas se atribuye a Lean. Véanse las lecturas sobre [el árbol](../review-273-arbol.md), [las capacidades](../review-273-anticadenas.md), [los sitios](../review-273-celdas.md), [los soportes](../review-273-soporte.md) y [los primos y la cola cúbica](../review-273-primos.md).

El [lema de asignación](celdas.md) permite usar presupuestos conjuntos sobre los sitios físicos de la base 144. Su comparación experimental con los objetivos de Pérez usa dos entradas externas y no interviene en las tres conclusiones. Las 68 mejoras de precios no son exclusiones.

## Dónde se detiene la última estimación

Como prueba de la siguiente escala, en una copia de cubic.cpp cambié T a 2048 y el control en v a $8\cdot10^{18}$. Con esos valores el máximo previo al control sigue bajo $9\cdot10^{18}$, por $11/p<0.006$ y $10^{26}/(p-1)^3<2\cdot10^{16}$. La reserva subió a 733687. Quedó un fallo para cada una de las filas 0, 1 y 4, siempre en la misma rama con los siete primos desde cinco hasta 23. No es un testigo de cubierta. Para investigar ese límite conviene concentrar el trabajo en este prefijo antes de repetir el árbol. La conclusión certificada conserva el umbral de 4096.
