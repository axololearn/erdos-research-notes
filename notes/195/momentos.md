# Transferir peso entre residuos en la segunda semirrecta

29 de diciembre de 2026 UTC. Resultado condicional sobre el modelo de [dos colas de Davis](https://github.com/1337isnot1337/solved-conjectures/blob/675654f67f240d08a3d9f348ec715cf3192c9b31/research/erdos-195-signed-monotone-progressions/SPLIT-TAILS.md). Se conserva el modelo de [segunda](segunda.md). Se mejora la cota para los momentos enteros positivos del soporte finito. No se supone ninguna cota para su radio. El resultado no demuestra la imposibilidad de ese modelo ni resuelve la pregunta [195](https://erdosproblemaday.com/problem/195).

**Actualización.** La [lectura de los pesos](../review-195-9.md) observó que (3) se aplica entre cualesquiera dos hojas en orden. El [descenso de hojas](descenso.md) descarta ya la existencia para m grande. Se conserva este cálculo intermedio por el paso entre residuos.

## Enunciado

Sea P un prefijo finito compuesto sólo de negativos. Le siguen los no negativos en un orden binario T y después los negativos libres en el inverso de T. En cada clase módulo una potencia de dos un orden binario da prioridad a uno de sus dos hijos. Suponemos que este orden completo evita progresiones aritméticas ordenadas de cuatro términos, con cualquier signo del paso. Sea $S=\{s\ge0:-1-s\in P\}$. Suponer que $[0,m-1]\cap\mathbb Z\subseteq S$. Para $p\ge0$ fijo definir
$$
 A_p=2^{p+1}(1-3^{-p-1}).
$$
Entonces, al crecer m,
$$
 \sum_{y\in S}(1+y)^p \gg_p m^{p+\log_2(1+A_p)}.                     \tag{1}
$$
En particular, la suma de los valores absolutos de las etiquetas en el prefijo es $\gg m^{1+\log_2(41/9)}$. La [cota previa](segunda.md) da una estimación más fuerte para el recuento sin pesos. Las dos se pueden combinar tomando el mayor de $A_p$ y $2^p(1+\sqrt5)/2$.

## El paso local

Trabajar en los índices $s=-1-v$ para las etiquetas enteras v. Llamar E al primer hijo y B al último de un nodo del árbol de la **última** cola, en coordenadas s. Para $x\in E\cap S$, $y\in B\cap S$ con $2x<y$, necesariamente
$$
                    2y-x\in S\quad\text{o}\quad 3y-2x\in S.           \tag{2}
$$
En efecto, la etiqueta de y no puede preceder a la de x. Los índices $2x-y,3x-2y$ son negativos, pertenecen respectivamente a B y E y aparecen en ese orden en la primera cola. Se produciría una progresión de cuatro. Si los dos índices de (2) estuvieran ausentes de S, aparecerían en el orden indicado en la última cola, también imposible. A diferencia de una reflexión en el máximo, ahora usamos todos los valores de B.

Para $m\ge16$ sea $Q=2^D$ la mayor potencia de dos con $16Q\le m$. Poner $R=12Q$ y asignar a cada hoja r módulo Q el peso
$$
 W_r = \sum_{y\in S,\ y\equiv r\bmod Q,\ y>R}(y-R)^p .
$$
En **cada** nodo de profundidad inferior a D vale
$$
               \min_{r\subset E} W_r \ \ge\ A_p \max_{b\subset B} W_b. \tag{3}
$$
Aquí las letras r y b designan hojas módulo Q, incluso si se encuentran muchos niveles por debajo del nodo.

Fijar r en E y escoger b en B con peso máximo. Tomar los seis enteros $x\in[0,6Q)$ congruentes con $2b-r\bmod Q$. Pertenecen a S por la cobertura y a E porque $2b-r\equiv r$ módulo la potencia de dos de los hijos. Para cada y que contribuye a $W_b$ se cumple $2x<y$. Los destinos de (2) son
$$
 c=2y-x\equiv r\pmod Q,\qquad d=3y-2x\equiv 2r-b\pmod Q .
$$
La hoja $b'=2r-b\bmod Q$ está en B porque $2r-b\equiv b$ en el módulo de los hijos. Se tiene $c-R\ge2(y-R)$ y $d-R\ge3(y-R)$ pues $x\le R$.

* Un mismo c puede proceder de tres pares $(x,y)$ a lo sumo. Si dos pares dan el mismo c, sus valores de x difieren en un múltiplo de $2Q$.
* Un mismo d puede proceder de dos pares a lo sumo. La igualdad $3(y-y')=2(x-x')$ obliga a que $(x-x')/Q$ sea múltiplo de tres.

En ambos casos, conocido x y el destino, queda determinado y. Cobrando uno de los destinos presentes por cada par y usando las cotas de multiplicidad se obtiene
$$
 6 W_b\le 3\cdot 2^{-p} W_r+2\cdot 3^{-p} W_{b'}
       \le 3\cdot 2^{-p} W_r+2\cdot3^{-p}W_b.
$$
Despejar prueba (3).

## Suma en el árbol

Toda hoja contiene un y en $[15Q,16Q)$, de modo que $W_r\ge(3Q)^p$. Si en el camino de la raíz a una hoja hay h entradas por E, entonces $W_r\ge A_p^h(3Q)^p$. En efecto, una cota inferior común para las hojas de un nodo se hereda en B y se multiplica por $A_p$ en E por (3). Hay exactamente $\binom{D}{h}$ caminos de ese tipo. Resulta
$$
 \sum_r W_r\ge (3Q)^p(1+A_p)^D.
$$
Como $Q>m/32$, esto implica (1). Para $p\ge1$ se tiene $2(1-3^{-p-1})\ge16/9>(1+\sqrt5)/2$, lo que da la mejora anunciada. ∎

## Consecuencia para el empalme con el primer lado acotado

Si P puede incluir $a$ etiquetas no negativas y cubre de $-B$ a $-1$, tomar q la menor potencia de dos que cumple $q\ge2(a+1)$. En al menos $q/2$ clases residuales no hay etiquetas no negativas en P. Cada una, escalada mediante $v=r+qj$ con $0\le r<q$, da el caso anterior con $m=\lfloor B/q\rfloor$. Cada índice local $y>12Q$ aporta magnitud $q(1+y)-r\ge qy$. Si $B\ge16q$, la suma de (1) restringida a $y>12Q$ y la comparación $y\ge(1+y)/2$ para esos índices dan
$$
 \sum_{v\in P}|v|^p \gg_p B^{p+1}
 \left(\frac{B}{a+1}\right)^{\log_2(1+A_p)-1}\qquad (p>0).
$$
No se afirma que la [condición de empalme](empalme.md) exija una suma acotada.

El [programa de control](../../experiments/195/transfer.py) verifica las congruencias y las dos multiplicidades, y compara recuentos de caminos para varios exponentes. No se usa para deducir la validez del argumento asintótico.
