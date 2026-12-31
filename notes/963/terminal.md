# Extracción fuerte en una banda con un último grupo

31 de diciembre UTC. [Antecedentes](retorno.md). La variante impar pide $|O|\le2^{d(O)-1}$ para impares positivos. Ya se sabe deducirla de una hipótesis impropia en general, la existencia de ciertas estrellas en el árbol de residuos. [L270](https://erdosproblems.ai/wiki/theory/number_theory/L270_recentered_pivot_obstruction) da obstrucciones a esos certificados en cada intervalo de razón fija mayor que uno, incluso con libertad de centrar. Aquí cambiamos el objeto buscado. Las últimas cinco posiciones sólo tienen que formar un patrón afín, y el punto de referencia puede quedar fuera del patrón.

## 1. Enunciado

Sea P un conjunto finito de **positivos**. Supongamos que en toda relación ternaria entre sus miembros la suma de coeficientes vale cero o tiene módulo al menos q, con q entero positivo. Si $d=d(P)\ge4$ y
$$
                   \max P\le(1+5q/54)\min P,
$$
entonces
$$
                              |P|<2^{d-1}.                         \tag{1}
$$
En particular todos los impares positivos con razón a lo sumo $32/27$ satisfacen la versión fuerte. Si $d=1,2,3$, para estos impares una relación de longitud hasta cuatro debe ser equilibrada por magnitud. La cota no estricta usual $|O|\le2^{d-1}$ se obtiene por primera cifra binaria variable. Para q igual a uno y $d\ge4$, (1) da incluso un elemento de ganancia sobre el piso en la formulación con valores reales de ambos signos al restringir las magnitudes a la banda correspondiente.

## 2. El último grupo de ocho

Como en [escalones](escalones.md) basta trabajar con enteros. Poner $A=\min P$, $L=\max P-A>0$, $x_a=(a-A)/L$ y $N=2^d$. Suponer $|P|\ge N/2$. En el árbol de la primera cifra binaria variable cortar cada camino cuando llega por primera vez a un nodo C con siete puntos o menos. Estos nodos son disjuntos y particionan P. En cada uno escribir V para su padre. Tiene al menos ocho puntos y algún subconjunto de cinco afínmente disociados, por [el resultado previo de ocho puntos](https://erdosproblems.ai/wiki/research/erdos_963/proof_sketch), también usado por Ozols, PROOF §2.8.

Para a en C nos interesan los hermanos en la ruta desde la raíz hasta V, sin incluir al hermano de C. Llamamos elegible a a si esa ruta tiene al menos $D=d-4$ pasos. Hay a lo sumo $7\cdot 2^D$ no elegibles. Sus nodos C están a profundidad a lo sumo D y son incomparables, de modo que hay a lo sumo $2^D$. El conjunto R de elegibles satisface
$$
                        |R|\ge N/16.
$$

En un a elegible escoger los D hermanos de menor coste, donde el coste de cada uno es la menor distancia $|x_b-x_a|$ a uno de sus miembros b. Tomar esos acompañantes y los cinco puntos en V. Se obtienen $d+1$ puntos afínmente disociados. En efecto al restar a en una hipotética relación equilibrada, el acompañante de menor nivel presente da la única valoración más baja, pues los miembros de V están en la rama profunda de todos esos cortes. Sin acompañantes se usa la elección de los cinco. El razonamiento sólo necesita el punto de referencia a para restarlo, aunque no aparezca en la selección.

## 3. Coste de las posiciones anteriores

Sea $h_a(r)$ el número de hermanos del recorrido hasta V con coste no superior a r, y $g_a(r)=(D-h_a(r))_+$. Su integral en $(0,1)$ es la suma de los D costes elegidos. Por el argumento de [escalones §2](escalones.md), si ésta fuese menor que $qA/L-5$, al añadir los cinco puntos de V se tendría una suma de distancias estrictamente menor que $qa/L$. Toda relación sería equilibrada y por tanto trivial. Así para cada elegible
$$
                  \int_0^1g_a(r)\,dr\ge qA/L-5.                 \tag{2}
$$

En todo intervalo I de longitud r en las coordenadas normalizadas vale
$$
                 \sum_{x_a\in I}2^{-h_a(r)}\le14.                  \tag{3}
$$
Restringir el árbol detenido en los C a los terminales que tienen algún miembro en I. Suprimir los vértices de un solo hijo. Si C queda a profundidad k, cada uno de los k hermanos correspondientes tiene un punto en I. Al contar sólo hasta V se puede perder a lo sumo el último, de donde $h_a(r)\ge k-1$. El coste exponencial por punto es a lo sumo $2\cdot 2^{-k}$. Se concluye por Kraft y por los siete puntos máximos por C. Aquí importa detener todos los caminos por tamaño y no por profundidad fija. Así se acota simultáneamente el número de puntos de cada grupo y se conserva la posibilidad de la selección en su padre.

Partir en $K=\lceil1/r\rceil$ intervalos y aplicar (3). La media sobre R de $2^{D-h_a(r)}$ es a lo sumo $14K\cdot2^D/|R|\le16K$. La desigualdad de enteros de [escalones §3](escalones.md) con $j=4+\lfloor\log_2 K\rfloor$ da una media de $g_a(r)$ a lo sumo $4+f(K)$. Integrando y usando (2) se tendría
$$
                      q A/L<5+4+9/5=54/5,
$$
contradicción. Esta prueba no usa las enumeraciones de doce y trece puntos de esta carpeta.

## 4. Ponderación del último grupo

Ambos lectores observaron que también aquí sirve la ponderación de [escalones](escalones.md). Da $1+5q/49$ como razón admisible en (1), en particular $59/49$ para impares. En (2) conservar el término $q x_a$ en el lado derecho. En (3) multiplicar por $1/2$ tras el primer intervalo, de forma que el exponente del sumando pase a $-h_a(r)-J_a$ con $J_a=1_{x_a\ge r}$. Cada no elegible contribuye al menos una unidad tras multiplicar por $2^D$, al tener recorrido de longitud menor que D. Escribiendo $m=|R|/2^D\ge1$ y usando $|P|\ge8\cdot 2^D$, la media en R de $2^{D-h_a(r)-J_a}$ queda acotada por
$$
                 \frac{7(K+1)-(8-m)}m\le7K.
$$
Se puede usar $j=3+\lfloor\log_2K\rfloor$ al mayorar $g_a(r)-J_a$. Se integra y se cancela $x_a$, quedando $qA/L<5+3+9/5=49/5$.

La verificación del signo en (1) requiere la desigualdad estricta de la serie de escalones, válida por §4 de esa nota.
