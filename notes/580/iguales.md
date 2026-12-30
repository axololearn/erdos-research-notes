# Cuatro vértices de corte y dos mitades iguales

29 de diciembre de 2026. Continuación de [tres](tres.md) y [antecedentes](frontera.md). Para las mitades de tamaños diferentes véase [desigual](desigual.md).

**Afirmación.** Supongamos que $|S|=4$ y que $|L|=|R|=k-2$ en la separación del grafo de $2k$ vértices entre dos altos. También aquí se cumple la conclusión del 580 para árboles de k vértices.

## 1. Plazas y cubiertas

Como en [tres](tres.md), suponemos que falta el árbol y usamos $a\ge6$, $\ell\le a-4$ por Liu. Cada alto de L o R se pierde a lo sumo un vecino en su lado unido a S. La prueba por Hall de tres §1 funciona si un lado tiene a altos. Supondremos pues
\[
 k=2a+\epsilon,\quad 0\le\epsilon\le2,\quad
 a-3+\epsilon\le l,r\le a-1,\quad l+r\ge k-4,
\]
pues $k-4$ altos han de estar fuera de S. Existe un $s\in S$ para el que la suma de las fracciones de altos de L y de R a los que es adyacente alcanza $3/2$. Es el promedio mínimo porque cada alto de los lados toca tres o más puntos de S. Intercambiando los lados si hace falta, s ve al menos
\[
 p=\lceil3l/4\rceil\text{ altos de L y }q=\lceil r/2\rceil\text{ de R}.
\]
Enviamos el centroide z a s. Reservamos además un punto de $S-s$ para ampliar cada lado en una plaza. Los dos puntos son distintos y el último queda sin usar.

Ordenar las D ramas en z por tamaños $m_1\ge\dots\ge m_D$. Tienen suma $k-1$, cada tamaño es a lo sumo $\lfloor k/2\rfloor$ y $2\le D\le a-4$. Como en tres, las cubrimos por sus raíces y clases menores tras borrarlas. Tomamos el peso
\[
 w_i=\lceil m_i/2\rceil,\quad W=\sum_i w_i,\quad
 2W\le k-1+D\le3a+\epsilon-5.
\]
Se añaden vértices arbitrarios a la cubierta de cada rama hasta ese peso si hace falta.

Basta enviar a R un grupo de c ramas con suma de tamaños m y de pesos w, y el resto a L, con
\[
 c\le q,\quad D-c\le p,\quad 2\le m\le k-3,\quad
 w\le r-1,\quad W-w\le l-1.                                  \tag{1}
\]
En efecto, ahora las dos zonas de inserción tienen $k-1$ plazas y en cada una hay como máximo $k-3$ puntos del árbol a colocar. Se aplica en ambas el procedimiento de tres §3.

Se permite aumentar en uno la capacidad de peso de un lado cuando contiene más de $a-4-D$ ramas de tamaño al menos tres. Al menos una de ellas contiene una única hoja de T porque en total hay a lo sumo $a-4$ y cada rama tiene al menos una. Es un camino desde la raíz de la rama hasta la hoja. En esa rama se elige como cubierta la de las posiciones 1,3,5 y así sucesivamente. El tercer punto es un alto exigido que queda aislado en el bosque de la cubierta y no es raíz. Se pone al final, pudiendo ocupar cualquier alto que quede. Los demás altos se asignan con las garantías previas. El extremo $f=1$ del Hall de tres §3 sólo necesita $2w\le k-3+c$, cierto incluso con $w=r\le a-1$ porque $c\ge1$. El otro extremo sigue idéntico. Lo mismo vale en L.

## 2. Reparto desde a igual a 14

Para $a\ge14$ basta (1) sin el aumento. Tomar el prefijo de $c_0=\max(1,D-p)$ ramas y ampliarlo de una en una hasta dejar en L peso a lo sumo $l-1$.

Si el prefijo inicial basta, $c_0\le q$ por $p+q\ge5(a-3)/4\ge D$. Cuando $c_0=1$, su peso es a lo sumo $(a+2)/2\le r-1$. Cuando $c_0=D-p>1$,
\[
 2w\le k-1-D+2c_0=k-1+D-2p\le3a+\epsilon-5-3l/2\le2r-2.
\]
La última comparación usa $l+r\ge k-4$ y $l\le a-1$. Quedan en L al menos dos puntos, pues se deja todo salvo una rama o se dejan p raíces.

Si hubo que ampliar, el prefijo de $c-1$ ramas tiene peso a lo sumo $W-l$. Por ordenación pesa al menos $(c-1)W/D$. De aquí
\[
 c\le1+D(1-l/W)\le1+(a-4)\frac{a+1}{3a-5}\le(a-3)/2\le q,
\]
donde la comparación central final equivale a $(a-3)(a-11)\ge0$. La parte de L conserva peso al menos $l-w_c\ge a-3-(a+2)/2\ge2$.

Si $c\ge3$, la última rama del prefijo pesa a lo sumo $(W-l)/2\le(a+1-\epsilon)/4$. Basta observar que
\[
 l+r-1-W\ge(a+\epsilon-5)/2\ge(a+1-\epsilon)/4
\]
para concluir $w\le W-l+w_c\le r-1$. Si $c=2$ y $w\ge r$, las dos primeras ramas tienen tamaño combinado al menos $2w-2$. Así $W\le w+k-1-(2w-2)\le k+1-r$. Por tanto $w_1\le W-l\le5$, dando $r\le w\le10$ contra $r\ge a-3$.

En todos los casos $m\ge2$ porque $k-1>D$ obliga a que la mayor rama tenga al menos dos puntos. Esto completa (1).

## 3. Órdenes restantes

El [verificador por particiones](../../experiments/580/iguales.py) cubre $6\le a\le13$. Ensaya los tres valores de $\epsilon$, todas las cantidades l y r en los intervalos que suman al menos $k-4$, y todas las listas de tamaños no crecientes con las cotas indicadas mediante recursión en la suma pendiente. Para cada una busca un subconjunto de índices que cumpla (1) permitiendo el aumento por caminos en cada lado según §1. El número de ramas de R recorre desde $\max(1,D-p)$ hasta $\min(q,D-1)$, y se usan todas las combinaciones de esos tamaños. No se necesita que todas las listas correspondan a árboles realizables. Verifiqué 25934 casos sin fallo.

| a | $\epsilon=0$ | $\epsilon=1$ | $\epsilon=2$ |
|---|---:|---:|---:|
| 6 | 6 | 3 | 1 |
| 7 | 54 | 24 | 11 |
| 8 | 186 | 99 | 41 |
| 9 | 486 | 264 | 111 |
| 10 | 1050 | 597 | 248 |
| 11 | 2076 | 1191 | 493 |
| 12 | 3792 | 2214 | 909 |
| 13 | 6618 | 3873 | 1587 |
