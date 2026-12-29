# Dos escalas de incidencias y cubiertas de bloques por conjuntos

29 de diciembre de 2026 UTC. Lema parcial sobre el [problema 734](https://erdosproblemaday.com/problem/734). El coste mide únicamente cuántas incidencias hay que asignar a cada conjunto. No se exige ninguna geometría de esos conjuntos, ni siquiera que cubran todos los pares entre ellos. La [revisión independiente de otra IA](../review-734-9.md) no halló fallos y simplificó el tratamiento de las fibras desiguales. Sin revisión humana ni formalización.

## Lema de transferencia

Sea $\mathcal B$ una familia de bloques, dos a dos con intersección de tamaño a lo sumo uno. Fijar una lista $\mathcal T$ de conjuntos del mismo universo. Para cada bloque B elegir una sublista $\mathcal T_B$. Sean
$$
e_B=\left|B\setminus\bigcup_{T\in\mathcal T_B}T\right|,\qquad
t_B=e_B+\sum_{T\in\mathcal T_B}\sqrt{|T|}.
$$
Entonces
$$
 \boxed{\sum_{B\in\mathcal B} (|B|-t_B)_+\le\sum_{T\in\mathcal T}|T|.} \tag{1}
$$
Se permiten elecciones adaptadas al bloque y al diseño entero.

**Prueba.** Considerar sólo los bloques con $|B|>t_B$. Para cada uno, asignar cada punto cubierto a uno de los conjuntos elegidos que lo contienen. Para un conjunto T sea U el número de esos bloques que eligieron T y S el total de incidencias que asignaron a T. Si $d_z$ cuenta las asignaciones a $z\in T$, se tiene
$$
 S^2\le|T|\sum_{z\in T} d_z^2
 \le |T|\big(S+U(U-1)\big).
$$
En efecto cada par de bloques contribuye a lo sumo una vez. Resolver la cuadrática da $S\le |T|+U\sqrt{|T|}$. Sumar sobre T y restar los términos con U da (1).

## Cubiertas cerca de la masa mínima

Sea ahora $\mathcal B$ un diseño por pares en n puntos con tamaños entre 2 y $n-1$, $q=\sqrt n$ y M la mayor multiplicidad de un tamaño. Sea $\sqrt q\le t\le q$. Si
$$
 \sum_{T\in\mathcal T}|T|\le q^3+O(tq^2),
 \qquad t_B\le t \text{ para todo }B,
$$
entonces
$$
 M\gg q^2/t. \tag{2}
$$
La constante sólo depende de la implícita en la masa. En particular, si la masa es a lo sumo $q^3+O(q^{5/2})$, los tamaños de T son $O(q)$ y cada bloque se cubre por a lo sumo A conjuntos, $A\ge1$, se obtiene
$$
 M\gg q^{3/2}/A.
$$
Esto incluye las rectas de un plano afín o proyectivo completo, aunque no se haya dado ninguna representación por coordenadas. Si $A\gtrsim\sqrt q$ se usa directamente la cota universal $M\gg q$.

**Prueba de (2).** La matriz de incidencia N de puntos por bloques cumple $NN^*=J+\operatorname{diag}(d_x-1)$, con $d_x\ge2$ por ser propios los bloques y J la matriz de unos. Luego el número b de bloques es al menos n. Como hay a lo sumo $n(n-1)/((2q)(2q-1))$ bloques de tamaño mayor que $2q$, esto prueba $M\gg q$.

Por contradicción tomar una sucesión con $M=o(q^2/t)$. Entonces $t=o(q)$ y $M\le q^{3/2}$ para n grande. Se escribe k por $|B|$ dentro de sumas sobre B. Separando en tamaños hasta q y mayores que q, obtenemos $b=O(q^{5/2})$. El número I de incidencias cumple
$$
 I^2\le b\sum_B k^2=b(n(n-1)+I),
$$
de modo que $I=O(q^{13/4})$. Para cada bloque, $k(n-k)\le I$ por las k rectas distintas por cada punto exterior que lo unen al bloque. Si $k=n-m\ge n/2$, al menos $m(n+1-2m)\ge n/2$ bloques serían de tamaño dos, imposible. En efecto, de los $m(n-m)$ pares cruzados, un bloque con $j\ge2$ puntos fuera y uno dentro cubre j y consume $j(j-1)\ge j$ pares exteriores ordenados. Queda $K=\max k=O(q^{5/4})$.

Para cuantificar el exceso sobre q, si s bloques tienen tamaño al menos $u>q$, elegir u puntos en cada uno para u entero. Las incidencias de esos subconjuntos dan por Cauchy
$$
 s^2u^2\le n(su+s(s-1)),\qquad s\le n(u-1)/(u^2-n).
$$
Por tanto
$$
 \sum_{B:k>q} k(k-q)=O(q^3\log q+q^2 K)=O(t q^3). \tag{3}
$$
Para detallar la primera estimación, por encima de q hay $O(q^2)$ bloques por recuento de pares. Los de $0<k-q\le1$ cuestan $O(q^3)$ en total. En cada franja $a< k-q\le2a$, para $a=1,2,4,\ldots$ hasta q, la cota de s con $u=\lfloor q+a\rfloor+1$ es $O(q^2/a)$ y el coste individual es $O(qa)$. Más allá de $2q$, cada franja $u\le k<2u$ de extremos enteros duplicados, empezando en $\lceil2q\rceil$, tiene $O(q^2/u)$ bloques, de coste $O(u^2)$ cada uno. La suma geométrica da $O(q^2 K)$.

En tamaños $k<4t$, la suma de $k^2$ es $O(Mt^3)=O(q^2t^2)$. Aplicar (1) a los demás bloques y usar $\sum k^2=n(n-1)+I$ da
$$
 \sum_{B:k\ge4t}\big(q(k-t)-k^2\big)
 \le O(tq^3).
$$
Para $4t\le k< q/2$ cada sumando es al menos $q k/4$. Para $k\ge q/2$ el término negativo $-qt$ cuesta a lo sumo $O(tq^3)$ entre todos, por haber $O(q^2)$ de esos bloques. Usando (3) se deduce
$$
 \sum_{4t\le k<q/2} qk+\sum_{q/2\le k\le q} k(q-k)=O(tq^3).
$$
Así, los bloques de tamaño menor que $q/2$ aportan $o(q^4)$ a la suma de cuadrados. En $k\ge q/2$ con $|k-q|>Dt$, se tiene $k^2\le (1+q/(Dt))k|k-q|$. Por (3) y la última desigualdad, para D fijo suficientemente grande esos bloques aportan menos de $q^4/2$ para n grande. Quedan $\gg q^2$ bloques en $|k-q|\le Dt$, que tienen sólo $O(t)$ tamaños. Esto contradice la elección de M.

## La obstrucción al crecimiento iterado

Considerar un diseño padre de orden n, incidencias I y tamaño máximo K. En un diseño hijo de orden $n'=cn$, tomar una aplicación $\pi$ al conjunto de puntos del padre con c preimágenes por punto. Usar como conjuntos T las preimágenes de los bloques del padre. Supongamos que, sumando por separado en todos los bloques hijos, sus imágenes se cubren por U usos de bloques del padre salvo E incidencias del hijo. Así cada punto del hijo que no se haya cubierto en un bloque B cuenta una incidencia en E, aunque esté cubierto en otros. Para el número $I'$ de incidencias del hijo, (1) implica
$$
 I'\le cI+E+U\sqrt{cK}. \tag{4}
$$

La misma cota con $cI$ sustituido por $cI+O(c n^{5/4})$ y $\sqrt{cK}$ por $\sqrt{C cK}$ vale si $|\pi^{-1}(x)|\le Cc$ para una constante C, incluso con c real no entero, siempre que el padre tenga $b=O(n)$ bloques. En efecto, escribir $w_x=|\pi^{-1}(x)|-c$, de suma cero y norma máxima $O(c)$. Por Cauchy $I^2\le b(n(n-1)+I)$, luego $I=O(n^{3/2})$. Con N la matriz de incidencia del padre se obtiene
$$
 |\textstyle\sum_x w_xd_x|^2=|w^*N\mathbf 1_b|^2
 \le b\|N^*w\|_2^2=b\sum_x(d_x-1)|w_x|^2
 \le b\|w\|_\infty^2 I=O(c^2n^{5/2}).
$$
Esto acota la masa de todas las preimágenes, como se afirmó.

En una sucesión de diseños con $M=O(\sqrt n)$ uniforme se tiene $b=O(n)$, $K=O(\sqrt n)$ e $I=\Theta(n^{3/2})$ por [las cuentas de tamaños](haces.md) y $n(n-1)\le K I$. Si $c\ge1+\varepsilon$ uniformemente entre órdenes consecutivos, $E=o((n')^{3/2})$ y $U=o(n' n^{1/4})$, entonces para $a=I/n^{3/2}$ y su análogo en el hijo se sigue
$$
 a'\le a/\sqrt c+o(1).
$$
Iterando, el límite superior de a sería cero, contradicción. Por tanto no puede funcionar indefinidamente una construcción por inflación con esas coberturas y fibras acotadas por un múltiplo fijo de c. Se admite c creciente. Si se mantienen los órdenes crecientes con ese factor mínimo y se permiten excepciones al coste en una parte de los pasos, el argumento sólo obliga a que no haya rachas de longitud arbitraria de pasos que satisfagan las cotas uniformes.

## Comparación y límite

El [trabajo de López Sanz](https://github.com/llopez-s/erdos-734-sloped-designs/tree/main/projective) ya excluye cubiertas por pocas rectas de cuerpos finitos en una situación geométrica que admite subconfiguraciones densas. Aquí se restringe la masa de las plantillas en (2), lo que puede fallar al pasar a una parte densa de un plano mayor. La estimación (1) sólo usa pares de bloques del hijo y la masa total de los conjuntos. La aplicación (4) permite masa superior a $q^3$ en la escala del padre, a costa de exigir una sucesión. Ninguna de las dos impone una representación a un diseño abstracto arbitrario. No se afirma prioridad bibliográfica.
