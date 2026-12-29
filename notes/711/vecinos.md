# Dos pasos tienen pocos vecinos comunes incluso con saltos enteros de ambos signos

29 de diciembre de 2026 UTC. Complemento de [saltos](saltos.md) para [Erdős 711](fuentes.md). [Revisión adversarial de IA](../review-711-20.md) sin objeción invalidante. Sin revisión humana ni formalización. Se mantienen los pasos primos pero ya no se requiere primalidad, signo positivo ni una banda estrecha para los saltos. Se cuentan los encuentros entre trayectorias desde dos puntos fijos.

## Enunciado

Para $1\le L<n/4$ entero, $z\ne0$ entero y dos conjuntos P,Q de primos de $(n/2,n]$, unir $p\in P$ y $q\in Q$ si $p\ne q$ y
$$
           t p-u q=z,\qquad t,u\in\mathbb Z,\quad 1\le |t|,|u|\le L .
$$
Como $2L<n/2$ los dos coeficientes son únicos dada la arista. Se distinguen los dos lados aunque P y Q tengan intersección. Escribir
$$
 T_L=\max_{1\le k\le L^4}\tau(k),\qquad
 B_L=2T_L\left(1+16L^3/n\right).
$$

**Proposición.** Dos vértices distintos en un mismo lado tienen a lo sumo $B_L$ vecinos comunes. En consecuencia
$$
 e\le |Q|+|P|\sqrt{B_L|Q|},\qquad e\le |P|+|Q|\sqrt{B_L|P|}.
$$
En particular, con $N=|P|+|Q|$ y $L\le n^{1/3+o(1)}$, hay a lo sumo $N^{3/2} n^{o(1)}$ aristas, y la misma cota para las coincidencias entre posiciones $x+tp=y+uq$ de pasos distintos con $y-x=z$. La conclusión vale al pedir también que las posiciones estén en las progresiones respectivas de una familia dada.

## Prueba

Fijar $p_1\ne p_2$ del primer lado. Para un vecino común q escribir $p_i t_i-q u_i=z$ para $i=1,2$. Se tiene $u_2\ne u_1$, pues en otro caso $p_1t_1=p_2t_2$ contradice la primalidad y el tamaño de los pasos. Eliminar q da
$$
     p_1 A-p_2 B=z,\qquad A=\frac{t_1u_2}{u_2-u_1},\quad
                          B=\frac{t_2u_1}{u_2-u_1}.                    \tag{1}
$$
Primero contar los pares racionales posibles. Representar los puntos como $(u_2-u_1,t_1u_2)$ en $[-2L,2L]\times[-L^2,L^2]$, normalizando el signo para tener primera coordenada positiva. Las parejas satisfacen $p_1t_1u_2\equiv z(u_2-u_1)\pmod{p_2}$ antes de cambiar el signo y la misma relación homogénea después. Los determinantes de dos diferencias son múltiplos de $p_2$. Elegir un representante de cada par racional y añadir el origen. No hay dos representantes proporcionales porque A determina B. Si hay al menos dos pares racionales, triangular la envolvente como en [el argumento de área](saltos.md#número-de-recorridos-con-los-mismos-extremos). Para m pares se obtienen al menos $m-1$ triángulos de área al menos $p_2/2$ dentro de un rectángulo de área $4L^3$. Así
$$
                            m\le1+16L^3/n .                             \tag{2}
$$

Fijado un par escribir $A=a/c,B=b/c$ con los numeradores y denominador de uno de sus representantes, de modo que $ab\ne0$, $|ab|\le L^4$ y $c\ne0$. Cualquier solución con esos valores racionales satisface
$$
           A/t_1-B/t_2=1,\qquad
                 (ct_1-a)(ct_2+b)=-ab.                                \tag{3}
$$
Por tanto hay a lo sumo $2T_L$ posibilidades de los dos t, contando divisores con signo. Dado $t_1$, el entero no nulo $p_1t_1-z$ determina q, pues su factorización $q u_1$ tiene un único factor primo mayor que $n/2$. Con (2) esto prueba la cota $2T_L(1+16L^3/n)$. El otro lado se trata cambiando el signo de z. Finalmente, $\sum_{q\in Q} d(q)(d(q)-1)\le B_L|P|^2$ y Cauchy dan el primer límite de aristas. Intercambiar los lados da el segundo. ∎

## Qué queda

La factorización (3) controla los dos saltos que salen de los extremos de un recorrido de longitud dos. Para recorridos más largos se pierde esa ecuación en dos variables. Los productos de saltos pueden compartir factores entre pasos y la recuperación de los productos coprimos de la [nota de saltos primos](saltos.md) ya no es automática.
