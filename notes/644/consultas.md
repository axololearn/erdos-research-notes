# Transversales difíciles de encontrar incluso con consultas adaptativas

29 de diciembre de 2026 UTC. Propuesta parcial para [Erdős 644](https://erdosproblemaday.com/problem/644). Partimos de la [prueba de fiabilidad de Plasma](https://erdosproblems.ai/wiki/research/erdos_644/boolean_reductions) y de las máscaras de [bases de matroides](https://erdosproblems.ai/wiki/research/erdos_644/matroid_base_families). El [resultado de Davis](https://itsdavis.com/solved-conjectures/results/erdos-local-transversals/fixed-seven/) admite puntuaciones locales arbitrarias con un coste que depende del tamaño de los bloques y del cuadrado del número de coordenadas. Aquí admitimos muchas condiciones globales y órdenes de decisión distintos. El coste logarítmico se refiere al número de procedimientos.

## Cota finita

Sea H una familia finita no vacía de conjuntos no vacíos de tamaño a lo sumo k en un suelo finito V. Sea $t=\tau(H)$ y $m=k+t-1$. Se puede ampliar V con puntos aislados para que tenga al menos m. Una consulta pregunta si un punto pertenece a un conjunto T desconocido. Un procedimiento elige m puntos sin repetición, con libertad de usar las respuestas anteriores para decidir qué punto preguntar a continuación. Cada procedimiento sólo ve sus propias respuestas. Llamarlo exitoso cuando encuentra al menos t elementos de T. No hace falta que los elementos encontrados formen una transversal.

Suponer que cada selección de a lo sumo siete miembros de H se corta con a lo sumo dos puntos. Si una lista de D procedimientos tiene al menos h éxitos para cada transversal T de H, con $h>0$, entonces

$$ h\,7^m\ \le\ 7D\sum_{a=t}^m\binom ma 3^a4^{m-a}. \tag{1} $$

Se admiten repeticiones de procedimientos. En la demostración basta, aún más generalmente, que entre las siete listas asociadas a cada coloración haya en total h éxitos. Exigir el criterio por separado a cada zona transversal seguiría incluyéndolas todas, pues cualquier T aparece como zona en alguna coloración. Para procedimientos adaptativos no se sustituye sin más una transversal por otra menor.

**Demostración.** Asignar a cada punto de V de forma independiente y uniforme una de las siete rectas de Fano, consideradas como ternas de índices. Poner $T_i$ igual al conjunto de puntos cuya recta contiene el índice i. Algún $T_i$ es transversal. De lo contrario, escoger un miembro de H disjunto de cada $T_i$. Dos puntos de V comparten siempre algún índice y no pueden cortar esos siete miembros. El argumento permite coincidencias de miembros y repetir un punto.

Para un índice y un procedimiento fijos, las m respuestas sobre $T_i$ son bits independientes de parámetro $3/7$. En efecto, al condicionar por cualquier historia posible, el siguiente punto está determinado y su recta aún tiene la distribución uniforme. En cada coloración hay al menos h éxitos entre las siete listas. Tomando esperanzas resulta (1).

En particular si $4t>3(k-1)$, la cota de Hoeffding para una binomial da
$$ \log(7D/h)\ \ge\ \frac{2(4t-3(k-1))^2}{49m}. \tag{2} $$
Se obtiene también directamente de $\log\mathbb E e^{x(B-3/7)}\le x^2/8$ para un bit B de ese parámetro. El lado izquierdo y su derivada valen cero en cero y su segunda derivada es una varianza de Bernoulli, a lo sumo $1/4$. Multiplicar las m cotas y optimizar en $x\ge0$ da (2). Una familia maximal de filas disjuntas tiene a lo sumo dos miembros y su unión es transversal, así $m\le 3k-1$. Todo exceso lineal sobre tres cuartos exigiría $D/h$ exponencial en k. La misma desigualdad vale con $h/D$ sustituido por una cota inferior de la probabilidad de éxito de un procedimiento aleatorio para cada transversal.

## Aplicación a máximos de pesos en matroides

Para cada j se permiten un matroide $M_j$ en V, pesos no negativos $w_j$ y un umbral $b_j$. Poner
$$g_j(U)=\max\left\{\sum_{x\in I} w_j(x): I\subseteq U,\ I\text{ independiente en }M_j,\ |I|\le k\right\}.$$
Suponer que $U$ contiene una fila de H si y sólo si $g_j(U)\ge b_j$ para todo j. Los matroides, los pesos y los órdenes que inducen no necesitan guardar relación. Los puntos aislados añadidos para completar V se hacen lazos de peso cero. En general el conjunto I que maximiza cada puntuación es distinto. La equivalencia es una hipótesis, en particular toda coalición que supera las pruebas debe contener un testigo simultáneo de tamaño a lo sumo k.

Hay un procedimiento para cada j. Ordenar V por peso decreciente, rompiendo empates de forma fija. Partir de I vacío. Omitir sin preguntar los puntos que no aumentan el rango de I. Para los demás preguntar si están en T y añadir a I sólo los que no estén en T. Detener al tener k aceptaciones o t respuestas afirmativas o al agotar V. Completar las consultas que falten de forma arbitraria sin repeticiones. Antes de detenerse hay a lo sumo m consultas.

Si $g_j(V\setminus T)<b_j$, se obtuvieron necesariamente t respuestas afirmativas. En caso contrario retirar sólo los puntos que dieron esas respuestas antes de detenerse. En el suelo restante el recorrido efectuó el algoritmo voraz del matroide truncado a k. Las omisiones no preguntadas antes de detenerse eran dependientes y tras k aceptaciones ya no cabe añadir. En cada prefijo la elección se extiende hasta ser una base de ese prefijo en la truncación. Por tanto su suma es máxima por diferencias sucesivas entre pesos. Si se retiraron menos de t puntos, el suelo restante contiene una fila y el máximo es al menos $b_j$. Pero I es disjunto de T, contradicción.

Se sigue (1) con D el número de pruebas y h el mínimo número de pruebas fallidas por conjunto sin fila. En particular el límite superior es $3/4$ si $\log(D/h)=o(k)$. El caso de puntuaciones lineales ordinarias no negativas sin truncación también está incluido. Al existir un testigo simultáneo de tamaño a lo sumo k, se pueden truncar todas las sumas a sus k mayores sumandos sin cambiar la propiedad. El matroide libre da esas sumas. En lenguaje de juegos simples basta que la dimensión, el mínimo número de juegos ponderados cuya intersección da el juego, sea subexponencial. La aplicación incluye criterios de rango de matroides distintos.

## Demostración directa para pesos ordinarios

Para una desigualdad de pesos ordinarios no negativos, tomar como consultas los m puntos de mayor peso, un conjunto S. Si T es una transversal cuyo complemento falla la prueba, poner $D=S\cap T$. Si $|D|<t$, hay una fila A disjunta de D. En tal caso $|A\cup D|\le m$ y por maximalidad
$
 w(A)+w(D)\le w(S).
$
Por tanto $w(V\setminus T)\ge w(S\setminus D)\ge w(A)$, contradicción. Sólo hace falta que toda fila pase la prueba y que cualquier conjunto sin fila falle al menos h pruebas.

La [versión de Lean](../../lean/Erdos/P644Lists.lean) de (1) usa enteros y la cola definida por recurrencia en [P644Query](../../lean/Erdos/P644Query.lean), con parámetros m y t arbitrarios. [P644Pools](../../lean/Erdos/P644Pools.lean) incluye el caso de pesos naturales, que por escalado permite aplicar la desigualdad a pesos racionales no negativos. La reducción a naturales se extiende a pesos reales no negativos sobre suelo finito. Poner los umbrales negativos en cero y escalar todos los datos por un entero M tal que el margen de cada rechazo estricto, tras escalar, supere el tamaño del suelo. Redondear pesos y umbrales hacia arriba conserva aceptaciones y rechazos. La demostración para matroides, el cálculo de la cola exponencial y la generalización a r son escritos. [Revisión de la cadena formal](../review-644-consultas-lean.md). [Revisión de la prueba en papel](../review-644-consultas.md).

## El segundo enunciado para esta clase

Para $r\ge3$ fijo usar en lugar de las rectas las máscaras de omisión con carga común $\lambda_r$ de [preferencias](preferencias.md). En la esperanza aparecen r listas y la cola de $\operatorname{Bin}(m,\lambda_r)$. La misma prueba da $t\le c_r k+o(k)$ con $c_r=\lambda_r/(1-\lambda_r)$ si $\log(D/h)=o(k)$. La familia completa sobre $\lceil k/(1-\lambda_r)\rceil-1$ puntos tiene la propiedad local. Si hubiera r filas sin pareja de puntos que las corte, las máscaras de omisión de sus puntos serían dos a dos intersectantes y la carga uniforme por índice sería estrictamente menor que $\lambda_r$. Cada fila completa tiene k puntos y se permiten repeticiones. La familia se describe por una sola desigualdad de cardinal y su transversal es $c_r k+O(1)$. Para cualquier cota subexponencial al menos uno del cociente D/h se obtiene así convergencia en la clase restringida.

No se ha probado la existencia de una lista económica para toda familia de la pregunta. El tamaño del suelo puede ser arbitrariamente grande y las familias con factores de guarda muestran por qué una estimación de fiabilidad sin hipótesis no bastaría.
