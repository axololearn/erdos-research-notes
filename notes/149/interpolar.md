# Una cota para todos los tamaños de grafo

29 de diciembre de 2026. Aplicación de dos resultados ajenos, el [teorema 4 de Peng y Wu](https://doi.org/10.5281/zenodo.25143307) y el argumento de [Davis y Codex](https://itsdavis.com/solved-conjectures/results/erdos-nesetril/degree-five-31/) en la forma [aquí detallada](cambios.md). La verificación del certificado de momentos de Peng y Wu es externa. La interpolación permite aplicar su estimación de cliques sin la hipótesis de grado suficientemente grande de su teorema de coloración. Ver [comparación](frontera.md).

Sea G un grafo simple finito de grado máximo a lo sumo $d\ge6$. Definir
$$
         B=2d(d-1),\qquad C=5d^2/2 .
$$
**Corolario.** Para $a\in\{0,1\}$ y q entero positivo, bastan $2q+a$ colores para una coloración fuerte si
$$
                 6q+2a\ge C+B-1/3-\frac{a(C-1-B)}{B+1}.       \tag{1}
$$
En particular se obtienen 50 colores en grado seis, 69 en grado siete y 91 en grado ocho. Son cotas superiores para grados sin restricciones locales ni de orden. Los objetivos originales son 45, 61 y 80 respectivamente.

En $H=L(G)^2$ cada vértice e tiene grado $d_e\le B$, contando desde los dos extremos las otras aristas incidentes y después hasta $d-1$ aristas por vecino exterior. El teorema 4 citado, aplicado con grado de Ore a lo sumo $2d$, da para toda clique Q de H
$$
                        \sum_{e\in Q}\frac1{C-1-d_e}\le1 .
$$
Poner $t=a/(B+1)$. En todo el intervalo $x\le B$,
$$
                    (1-t)(C-1-x)\le 2(3q+a-1/3-x).
$$
Basta la comprobación en B por las pendientes, y allí es (1). Al ser positivo el miembro izquierdo se puede dividir y sumar sobre una clique para obtener
$$
               \sum_{e\in Q}\frac{1-t}{3q+a-1/3-d_e}\le2 .
$$
Para $d_e\ge 2q+a$ cada sumando supera o iguala a t, pues si $a=1$ el denominador es a lo sumo $q-1/3\le B$ y $1-t=B/(B+1)$. Además $t$ sumado en cualquier vecindad cerrada no supera a a. Se cumplen todas las condiciones del criterio de cambios.

Los pares $(q,a)$ de los tres casos son $(25,0),(34,1),(45,1)$. Para reproducir los valores posteriores véase [este cálculo racional](../../experiments/149/budgets.py). El [módulo de pesos](../../lean/Erdos/P149Weight.lean) prueba la comparación de las fracciones, el paso de la suma de Peng y Wu a la de cambios sobre un conjunto finito, la condición puntual de t y las sustituciones numéricas. No formaliza los dos insumos de coloración y cliques ni la construcción del grafo de conflictos.
