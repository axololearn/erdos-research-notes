# Cobertura parcial y progresiones aritméticas generalizadas

29 de diciembre de 2026 UTC. Resultado parcial para el [153](https://erdosproblemaday.com/problem/153). Extiende [trasladados](trasladados.md). La [revisión de esa nota](../review-153-trasladados.md) propuso independientemente trabajar con coberturas de casi todas las incidencias. Aquí se da una prueba por selección y reparación, con [umbrales en Lean](lean.md).

## 1. Cobertura parcial

Para cada $K\ge0$ entero fijar $d=2\cdot 2^{100K}$ y $c=3+16(K+1)d^2$. Sea A un conjunto de Sidon de n enteros, $n\ge 2d^2$. Sean H y B conjuntos finitos de enteros. Si
$$
 |H|\ge 2cn,\qquad |B|\le(1+1/(4d))n^2,\qquad
 |\{(x,h)\in A\times H:x+h\notin B\}|\le n|H|/(8dc),
$$
entonces $Q(A)\ge K$.

En efecto, al menos la mitad de H tiene a lo sumo $n/(4dc)$ fallos por desplazamiento. Escoger exactamente cn de éstos y completar B con las sumas ausentes correspondientes. Se añaden a lo sumo $n^2/(4d)$ sitios, y $cn>2n(1+8(K+1)d^2)$. Se cumplen los umbrales de [trasladados §1](trasladados.md#1-umbrales). Por tanto basta cubrir una proporción $1-o(1)$ de las parejas si $|H|/n\to\infty$ y $|B|\le (1+o(1))n^2$.

## 2. Una progresión de rango creciente

Supóngase que todas salvo $o(n)$ marcas de A están en una progresión
$$
 b+G,\quad G=\left\{\sum_{j=1}^r v_j i_j:0\le i_j<m_j\right\},
 \qquad \prod_j m_j\le(1+o(1))n^2.
$$
Los índices y las longitudes son enteros, los pasos son enteros cualesquiera y se admite que distintas listas de índices produzcan el mismo punto. Si para una constante $\eta>0$ se cumple
$$
                         r\log r\le (1-\eta)\log n,
$$
entonces $Q(A)\to\infty$. Esto incluye todo rango positivo fijo. A diferencia de [cajas](cajas.md), no se exige unicidad de diferencias en el producto de grupos ni que los parámetros procedan de un Sidon modular. En cambio se exige que sólo una fracción que tiende a cero quede fuera de la progresión.

Para K fijo tomar $t=\lceil 32dr\rceil$ y $u_j=\lceil m_j/t\rceil$. Sea H la progresión con los mismos pasos, origen cero y longitudes $u_j$. En $G+H$ cada índice es menor que $m_j+u_j-1\le m_j(1+1/t)$. En particular
$$
 |G+H|\le\prod_j(m_j+u_j-1)\le (1+o(1))n^2 e^{1/(32d)}
                    \le (1+1/(4d))n^2
$$
para n grande. La última desigualdad usa $e^x\le1+2x$ para $0\le x\le1$. La cubierta $b+G+H$ sólo puede fallar en las parejas de las marcas excepcionales.

Para ver que H contiene muchos **enteros distintos**, escribir cada índice de $G+G$ como $q_j u_j+a_j$ con $0\le a_j<u_j$. Como $2m_j\le 2t u_j$, se tiene $q_j<2t$. Así $G+G$ está cubierto por $M=(2t)^r$ trasladados de H. Para la parte $C=A\cap(b+G)$ se deduce
$$
       |C|(|C|+1)/2=|C+C|\le M |H|.
$$
Se cumple $M=o(n)$ porque $\log M\le r\log r+O_K(r)$ y $r=o(\log n)$. Luego $|H|/n\to\infty$. El §1 concluye la prueba.

## 3. Exactitud de la formalización

[progression_cost](../../lean/Erdos/P153Box.lean) permite longitudes de bloque $u_j$ y números de bloques $q_j'$ arbitrarios con $2m_j\le u_j q_j'$ y $u_j>0$. Impone $4Mcn\le|C|(|C|+1)$ para $M=\prod_j q_j'>0$, y comprueba el umbral sobre el volumen ensanchado. Los pasos negativos se sustituyen antes por positivos revirtiendo esos índices y alterando el origen. Tras normalizar A se escribe el nuevo origen como diferencia de dos naturales. La formalización cubre la desigualdad finita con estos parámetros naturales. La elección asintótica de t y la conclusión sobre el rango se explican aquí. No se ha demostrado la existencia de una progresión de este tipo para todo posible contraejemplo.
