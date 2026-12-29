# Transiciones entre pasos que comparten un punto de la unión

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 711](fuentes.md). [Revisión adversarial de IA](../review-711-18.md) sin objeción invalidante. Sin revisión humana ni formalización. Se refuerza la condición de [equidistribución por prefijos](prefijos.md) a dos pasos elegidos por incidencia en un punto común. Todo el argumento, salvo la estimación final de dos costes entrópicos, admite inicios arbitrarios.

## El acoplamiento y las cotas

Tomar M primos distintos $q\in(n/2,n]$ con inicios enteros $0\le b_q<q$. Elegir q uniforme e I independiente uniforme entre los K enteros de $[K,2K)$, donde $1\le K\le n$. Poner $X=b_q+Iq$ y suponer que X toma a lo sumo M valores. Dado X tomar $(r,J)$ con la ley de $(q,I)$ condicionada a X, independientemente de $(q,I)$ dado X. En particular $X=b_r+Jr$. Se permite repetir el mismo paso.

Sea R un módulo coprimo con todos los pasos tal que $2K^2\le R\le K^2 n^{o(1)}$. Definir
$$
   B=r\bmod R,\quad C=b_r\bmod R,\quad
   E=H(q\mid X,I),\quad F=H(C\mid B).
$$
**Proposición.** Se tienen
$$
 \begin{aligned}
  H(B\mid q)&\ge 2\log K-2E-2F-o(\log n),\\
  H(r,I,J\mid q,B)&\le 2E+2F+o(\log n).
 \end{aligned}                                                        \tag{1}
$$
Bajo las hipótesis de [la proposición de prefijos](prefijos.md#resultado), tomar el primer producto de la cadena al menos $2K^2$. Entonces $E=o(\log n)$ por el agrupamiento de cifras y $F=0$. Así, al fijar q se conserva en media casi toda la entropía posible de B en escala logarítmica. Pero tras revelar B queda sólo entropía $o(\log n)$ para recuperar r y ambos índices. Por simetría lo mismo sucede en sentido contrario. En particular,
$$
   H(q\mid q\bmod R,r\bmod R)=H(r\mid q\bmod R,r\bmod R)
      =\log M-2\log K+o(\log n),
$$
donde la igualdad de las dos entropías se debe a la simetría del acoplamiento y la estimación usa la primera parte de (1) y $H(q\bmod R)=2\log K+o(\log n)$.

## Suma de cuadrados de multiplicidades

Fijado q, para cada unidad b módulo R usar $D(q,b)$ como en [el recuento de intersecciones](prefijos.md#recuento-para-inicios-arbitrarios). Es la mínima norma máxima de un vector entero no nulo $(u,v)$ con $uq\equiv vb\pmod R$. Para cada c la cantidad de parejas de índices i,j con
$$
              b_q+iq\equiv c+jb\pmod R
$$
es a lo sumo $N_q(b)=1+K/D(q,b)$. En efecto, dos diferencias de soluciones tienen determinante divisible por R y menor en módulo que $2K^2$, de modo que todas las soluciones son colineales. En la coordenada de mayor variación se separan al menos D unidades.

Uniformemente en q se tiene
$$
                  \sum_{b\text{ unidad}} N_q(b)^2\le K^2 n^{o(1)}.      \tag{2}
$$
Para $1\le T\le K$ hay a lo sumo $4T^2\tau(R)$ residuos b con $D(q,b)\le T$. Los dos coeficientes u,v son no nulos y se suma sobre ellos la cota $\gcd(v,R)$ para el número de soluciones b, usando $\sum_{1\le v\le T}\gcd(v,R)\le T\tau(R)$. Agrupar las D hasta K por intervalos diádicos. Cada grupo aporta $O(K^2\tau(R))$ a la suma y para $D>K$ se aporta a lo sumo $4R$ en total. La cota usual $\tau(R)=n^{o(1)}$ da (2).

## Transferencia de entropía

Poner $h=H(B\mid q)$ y $w=\mathbb E\log N_q(B)$. Por concavidad del logaritmo, para cada q fijo de masa positiva con $p_b=\Pr(B=b\mid q)$,
$$
     \sum_{p_b>0} p_b\log\frac{N_q(b)^2}{p_b}\le\log\sum_b N_q(b)^2.
$$
Por (2) y promedio,
$$
                    h+2w\le 2\log K+o(\log n).                        \tag{3}
$$
Por otro lado $H(X)\le\log M$, $H(r,J)=\log(MK)$ y $H(r\mid X,J)=E$. De aquí $H(J\mid X)\ge\log K-E$. La independencia condicional da
$$
    H(I,J\mid q)=\log K+H(J\mid X)\ge2\log K-E .
$$
Dado q se pueden revelar primero B,C y luego la pareja de índices mediante la congruencia. En consecuencia $2\log K-E\le h+F+w$. Combinando con (3) da $w\le E+F+o(\log n)$ y la primera cota de (1).

Por último
$$
  H(r,I,J\mid q,B)\le F+w+H(r\mid X,J)=F+w+E
$$
porque q e I determinan X. Esto prueba la otra cota. ∎

## Variante que conserva el margen de entropía

Como señala la [revisión, apartado 4](../review-711-18.md), poner $\delta=\log M-H(X)$. Se tiene $0\le\delta\le E$ y $H(J\mid X)=\log K+\delta-E$. Con ello el argumento anterior da
$$
 w\le E+F-\delta+o(\log n),\quad
 h\ge 2\log K-2E-2F+2\delta-o(\log n),\quad
 H(r,I,J\mid q,B)\le2E+2F-\delta+o(\log n).
$$

## Límite

Una entropía condicional sublogarítmica permite recuperar listas de tamaño subpolinómico salvo una fracción despreciable de la masa, tomando un umbral suficientemente lento en la desigualdad de Markov para el logaritmo de la inversa de la probabilidad condicional. No identifica emparejamientos exactos de todas las fibras. Queda por explotar que en un ciclo de estas transiciones deben coincidir los levantamientos enteros. Para inicios libres pueden además ser grandes E y F.
