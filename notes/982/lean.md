# Comprobaciones de 982

En [P982Grid](../../lean/Erdos/P982Grid.lean) se comprueban los pasos siguientes de [dieciséis](dieciseis.md) y [quintos](quintos.md).

* overlap y first prueban la intersección de tamaño al menos seis de dos subconjuntos de once de un mismo conjunto de dieciséis.
* missing y mean prueban las estimaciones de incidencias y el umbral de un cuarto con las hipótesis escalares que proceden de agrupar las distancias.
* grid deduce el límite de cinco veces el tamaño de A a partir de la cota de energía. Los parámetros son enteros y se incluye la restricción estricta sobre L.
* cosine comprueba la identidad real para los polinomios de Chebyshev. orbit e interpolate dan una segunda prueba del control del número de raíces. Si los dos polinomios de grado p coincidieran, los coeficientes principales darían $\sigma(\rho)=\rho^p$. Al iterar d veces, con $\sigma^d(\rho)=\rho$, esto obligaría a $\rho^{p^d}=\rho$, imposible para un radio positivo diferente de uno y $p>1$. El lema two_directions acota por dos veces la cantidad de valores de una aplicación si cada fibra tiene tamaño a lo sumo dos.
* angular_bound reúne los argumentos en un cuerpo ordenado para una aplicación u sobre centros y un automorfismo cuyo efecto en cada par de valores u y $\rho u+c$ coincida con Chebyshev. Para interpretar el resultado se usa el subcuerpo real del ciclotómico y la existencia del automorfismo en papel. No se exige que éste conserve el orden.

No están formalizados en Lean el paso geométrico, la construcción del grupo de rotaciones, los detalles de los casos pequeños ni los programas de búsqueda y aritmética de intervalos. Los resultados son parciales.
