# Una reserva lineal para puntuaciones locales y un número arbitrario de filas

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 644](https://erdosproblemaday.com/problem/644). El modelo y el argumento del precio se deben a [Cinna Davis y OpenAI Codex](https://itsdavis.com/solved-conjectures/results/erdos-local-transversals/fixed-seven/). Para siete filas su cota tiene término de error $B(7d\lceil 7d/4\rceil+1)$. El argumento de esta nota obtiene $B(14d)$ en el mismo modelo y se aplica a todo r fijo. Ver la corrección de atribución antes de comparar estos errores. Los dos pasos son una regla de asignación por máscaras independientes y un redondeo con reserva común para dimensiones de escalas arbitrarias.

## Corrección de atribución

El [trabajo de Fernando Moreno Ruiz del 26 de diciembre](https://github.com/f3rnandomoreno/erdos-644-transversal-bounds/blob/0cc39b34cff9faa2c625db486f8ab2245c98e39b/scores/scores.pdf), §1, ya demuestra en el mismo modelo, para todo $r\ge3$,
$$\tau\le\lceil c_r k\rceil+B(rd)-1.$$
El [dictamen actualizado](https://erdosproblemaday.com/submission/eykr3f) incluye tanto esta cota como el cálculo para siete. Por la integralidad de $\tau$ y B, equivale a $\tau<c_r k+B(rd)$. Como $B(rd)\le B(2rd)$, la cota de arriba implica el teorema de esta nota y permite una reserva menor. Omitimos esta referencia en la edición 22 y en el primer apartado del envío s5xhs5. La regla de producto desplazado que sigue da una demostración alternativa con más bloques. No reivindicamos prioridad para el error lineal, para el coeficiente ni para la extensión a r arbitrario.

## 1. Enunciado

Sea $r\ge3$ un entero. Entre las distribuciones de probabilidad sobre una colección de subconjuntos no vacíos de $[r]$ que se intersecan dos a dos, minimizar la mayor probabilidad de contener un índice. Denotar el óptimo por $\lambda$ y poner $c_r=\lambda/(1-\lambda)$. Son las [constantes para familias completas](https://erdosproblems.ai/wiki/research/erdos_644/complete_families). Hay un mínimo por compacidad, es positivo y menor que uno por el ejemplo de los complementos de puntos. Se puede exigir una misma probabilidad $\lambda$ en cada índice, añadiendo índices a las máscaras elegidas con la probabilidad necesaria. Esto no destruye sus intersecciones. Para siete vale $\lambda=3/7$ y $c_7=3/4$, por el cálculo para familias completas. Al final damos una prueba corta de ese valor.

Sea H una familia finita no vacía de conjuntos de tamaños entre 1 y k, con suelo finito V particionado en bloques no vacíos $V_i$. Sea $\tau$ el mínimo de puntos que cortan H. Suponer que toda selección de a lo sumo r miembros de H se corta con a lo sumo dos puntos. Para cada bloque se da una función arbitraria
$$ f_i:2^{V_i}\to\mathbb R^d_{\ge0},\qquad f_i(\varnothing)=0,\qquad d\ge1. $$
Suponer que existe un vector b tal que para todo $U\subseteq V$,
$$
  (\exists A\in H,\ A\subseteq U)
  \quad\Longleftrightarrow\quad
  \left(\exists X_i\subseteq U\cap V_i,\ \sum_i f_i(X_i)\ge b\right).       \tag{1}
$$
Las comparaciones son coordenada a coordenada y las elecciones $X_i$ son comunes a todas ellas. No se exige monotonía ni cota superior uniforme de los valores. Sea $B(s)$ la suma de los tamaños de los s bloques mayores o el total si hay menos.

**Teorema.** Se tiene
$$ \tau<c_r k+B(2rd).                                                  \tag{2} $$

En consecuencia, a r fijo y si $B(2rd)=o(k)$, la cota superior normalizada es $c_r+o(1)$. Si se permite elegir d, el máximo en la clase con $B(2rd)\le b_k$ para cualquier $b_k=o(k)$ con $b_k\ge 2r$ tiene límite normalizado $c_r$. En efecto, la familia completa de k-subconjuntos de $\lceil k/(1-\lambda)\rceil-1$ puntos admite bloques unitarios y una sola suma de cardinalidades. Tiene transversal mínima $\lceil c_r k\rceil$. Cualesquiera r filas sin pareja transversal darían por las omisiones de sus puntos una distribución intersectante de carga común menor que $\lambda$, imposible. Esto no establece la convergencia sin restricción.

## 2. Redondeo simultáneo

**Lema.** Dadas n listas finitas no vacías de vectores en $\mathbb R^q_{\ge0}$ con $n\ge 2q$ y $q\ge1$, se puede reservar un conjunto R de $2q-1$ listas de modo que, para **cualesquiera** combinaciones convexas dadas después en las demás listas, se pueda escoger un vector por cada una de las n listas cuya suma domine la suma de las combinaciones convexas de las listas no reservadas.

Para $\epsilon>0$ reservar $2q-1$ listas y un vector $v_i$ de cada una maximizando
$$ \prod_{j=1}^q A_j,\qquad A_j=\epsilon+\sum_{i\in R}v_{ij}. $$
Escribir $\|u\|_A=\sum_j u_j/A_j$ para vectores no negativos. Probaremos que $\|w\|_A<1$ para cualquier vector de una lista exterior. La reducción de la reserva en una lista procede de la [revisión de la versión inicial](../review-644-reserva.md). Damos una prueba por borrado.

Si $\|w\|_A\ge1$, poner $C=A+w$. Entonces
$$ \prod_j C_j=\prod_j A_j\prod_j(1+w_j/A_j)\ \ge\ 2\prod_j A_j. $$
En la colección aumentada de $2q$ vectores de listas distintas, quitar cualquiera de ellos, y, deja una elección válida para el máximo original. De aquí
$$
 1-\sum_j y_j/C_j\ \le\ \prod_j(1-y_j/C_j)
       \ \le\ \frac{\prod_j A_j}{\prod_j C_j}\ \le\ \frac12.
$$
La primera desigualdad se obtiene por inducción porque $0\le y_j/C_j<1$. Sumando sobre los $2q$ vectores se llegaría a
$$ q\ \le\ \sum_j (C_j-\epsilon)/C_j\ < q. $$
Esto prueba la cota.

En las listas exteriores dividir cada coordenada j por $A_j$. Partir de las combinaciones convexas dadas. Fijar para siempre los ceros de los coeficientes y toda lista con una sola opción positiva. En cada etapa mantener las sumas por lista y las sumas totales de las coordenadas aún vigiladas, que son todas al comienzo. Si quedan p listas sin fijar, retirar para siempre de la vigilancia toda coordenada cuya contribución **actual de esas p listas** sea a lo sumo 1. Esa coordenada perderá como máximo 1 respecto de su valor original, puesto que hasta ahora se conservó, las listas fijas no cambian y las aportaciones finales serán no negativas.

Si $p>0$, la contribución conjunta sobre todas las coordenadas de las p listas es a lo sumo p por la cota de norma. Quedan estrictamente menos de p coordenadas vigiladas. Hay al menos $2p$ variables positivas en estas listas y menos de $2p$ ecuaciones a conservar. Escoger una dirección no nula en el núcleo y avanzar hasta el primer cero. Hay una entrada negativa porque las sumas por lista no cambian. Repetir. Cada paso pierde una variable positiva y el algoritmo termina con vectores únicos. Las coordenadas vigiladas hasta el final no han perdido nada.

Al restaurar unidades las pérdidas son a lo sumo $A_j$. Los vectores reservados aportan $A_j-\epsilon$, por lo que la suma final alcanza cada objetivo salvo un error de a lo sumo $\epsilon$. Para hacer la reserva independiente de las combinaciones, tomar primero una sucesión $\epsilon\downarrow0$ en la que se estabilizan las listas reservadas y sus vectores. Esto es posible por finitud. Para cualquier elección posterior de combinaciones, a lo largo de una subsucesión se estabilizan asimismo los vectores externos finales, que por paso al límite alcanzan todos los objetivos. ∎

## 3. Una elección local con r filas

Fijar una colección intersectante de máscaras con cargas iguales a $\lambda$. En un bloque una opción consiste en dar un conjunto $X_a$ a cada fila $a\in[r]$, de modo que todo punto del bloque esté ausente en al menos los índices de alguna de las máscaras fijadas. La opción vacía se admite. Sus puntuaciones forman un vector de $rd$ coordenadas.

Sea T un entero no negativo. En un grupo no vacío I de bloques con tamaño máximo M, suponer que se puede borrar cualquier conjunto de hasta T puntos y aún encontrar en esos bloques elecciones de tamaño total a lo sumo k con suma de puntuaciones al menos b. Suponer $T+1\ge c_r k+M$. Probaremos que hay combinaciones convexas de las opciones locales en cada bloque de I que, sumadas, alcanzan b en cada fila.

De lo contrario, por separación estricta de la suma compacta de poliedros convexos respecto del ortante trasladado, hay pesos no negativos $\alpha_{aj}$ con los que toda elección suma estrictamente menos que $\sum_{a,j}\alpha_{aj} b_j$. Los signos se deben a las direcciones positivas ilimitadas del ortante. Escribir $\alpha_j=r^{-1}\sum_a\alpha_{aj}$, $u_i(X)=\sum_j\alpha_j f_i(X)_j$ y $c=c_r$.

Como en [la prueba de Davis](https://itsdavis.com/solved-conjectures/results/erdos-local-transversals/fixed-seven/), definir para $z\ge0$
$$ D_i(z)=\min_{S\subseteq V_i}
    \left[z|S|+\max_{X\subseteq V_i\setminus S}
                  (u_i(X)-cz|X|)\right].                                \tag{3} $$
Hay un z con $\sum_{i\in I} D_i(z)\ge\alpha\cdot b$. En z cero basta que una tupla minimizante borre a lo sumo T. Si no, para z suficientemente grande el único borrado minimizante es vacío. Tomar el primer z que admite una tupla con borrado total a lo sumo T. Existe por continuidad y finitud. En este z también es minimizante una tupla con borrado total mayor que T, por una subsucesión constante de precios inferiores tendiendo al elegido. Cambiar de una a otra bloque a bloque. Al primer cruce se obtiene un borrado minimizante total de tamaño s entre $T+1-M$ y T. En (3) las elecciones supervivientes de tamaño a lo sumo k dan $\sum_i D_i(z)\ge zs+\alpha\cdot b-czk\ge\alpha\cdot b$.

En cada bloque, por separado, tomar conjuntos disjuntos $E_1,E_2,\ldots$ sucesivamente, maximizando el término interior de (3) tras borrar los anteriores. Si se elige el vacío, repetirlo para siempre. La sucesión contiene sólo una cantidad finita de términos no vacíos. Para $e_h=|E_h|$ se cumple
$$
    u_i(E_h)\ \ge\ D_i(z)+cz e_h-z\sum_{\ell<h}e_\ell .                 \tag{4}
$$
Para cada término no vacío se toma una máscara al azar de la ley fijada, independientemente entre términos. A cada fila asignar el **primer** término cuya máscara no la contenga, o el vacío si no lo hay. Esto es una opción local porque todo punto de un término sólo se asigna fuera de la máscara de ese término. La probabilidad de recibir el término no vacío de índice h es $p_h=(1-\lambda)\lambda^{h-1}$ en cada fila. Se puede extender la suma a infinito porque los términos vacíos valen cero. Ahora
$$
 \sum_{h\ge1}p_h u_i(E_h)
 \ \ge\ D_i(z)+z\sum_{\ell\ge1}e_\ell
           \left(c p_\ell-\sum_{h>\ell}p_h\right)
 =D_i(z).
$$
La cancelación es exacta, pues $c p_\ell=\lambda^\ell$. Sumando en bloques y filas, la esperanza con los pesos originales es al menos $r\alpha\cdot b$. Esto contradice la separación y demuestra la afirmación fraccionaria. ∎

## 4. Aplicación

Suponer $\tau\ge c_r k+B(2rd)$. Hay más de $2rd$ bloques porque $\tau\le |V|$ y $c_r k>0$. Con $q=rd$, aplicar el lema de redondeo a las listas de opciones antes de construir las combinaciones convexas. Borrar los bloques reservados, de tamaño total L, y tomar I igual al resto. Para el tamaño máximo M en I se tiene $L+M\le B(2rd)$. Por tanto $T=\tau-1-L$ cumple $T+1\ge c_r k+M$. Tras borrar esos T puntos adicionales o menos, queda una fila de H en I. Aplicando (1) a la propia fila se hallan elecciones de tamaño total a lo sumo k que alcanzan b en I. Se usa aquí que la puntuación vacía es cero.

La sección 3 da las combinaciones. El lema de la sección 2 proporciona una opción integral por bloque entre **todos** los bloques, cuya suma alcanza b para cada fila. Por (1) las r uniones respectivas contienen miembros de H. Cualquier pareja de puntos, incluso en dos bloques distintos, falta simultáneamente en algún índice porque sus máscaras se intersecan. Esos miembros no admiten una transversal de tamaño a lo sumo dos. Contradicción. ∎

## 5. El valor de la carga para siete

Las siete trasladadas de $\{0,1,3\}$ módulo siete tienen intersecciones de dos en dos y dan carga $3/7$. Para la otra dirección, si algún conjunto de la colección tiene a lo sumo dos elementos, la suma de las cargas en él es al menos uno. La mayor carga es entonces al menos $1/2$. Si todos los conjuntos tienen tamaño al menos tres, la suma de las siete cargas es al menos tres y alguna llega a $3/7$. ∎

## 6. Más puntos en la condición local

La misma prueba funciona cuando el límite de puntos en la hipótesis local es $s$, con $1\le s<r$. Llamar $\lambda_s$ al mínimo de la carga máxima para máscaras tales que cualesquiera de una a s tengan intersección no vacía. Los complementos de puntos aún sirven y se puede igualar la carga. Se obtiene
$$ \tau<\frac{\lambda_s}{1-\lambda_s}k+B(2rd). $$
En la sección 3 sólo se usan las probabilidades marginales y el valor del cociente. En la sección 4 cualesquiera s puntos faltan a la vez en alguna fila por la definición de intersección múltiple. Para la familia completa, la ausencia de una transversal de tamaño a lo sumo s da exactamente el requisito de las máscaras en las omisiones, de modo que el límite bajo el mismo control de bloques vuelve a ser exacto.
