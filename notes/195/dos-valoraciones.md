# Dos valoraciones bastan para la distancia de Kendall de un nivel

29 de diciembre de 2026 UTC. Refuerzo de [doble radio](doble-radio.md), independiente de la hipótesis de evitar progresiones de cuatro. Usamos [el emparejamiento por partes suaves](partes-suaves.md) y [la compacidad de cortes con ternas impares escasas](cortes-impares.md), a partir del muestreo y de la prueba del centro equilibrado de [Montero Canete](https://github.com/mocca95/erdos-195-inversions/blob/ee68391795c063966c165ba618d3b8928da4c310/centre.tex).

## Resultado

Con la [notación de Kendall](kendall.md#1-enunciado), en todo orden de los enteros de 0 a $2N$ se puede elegir un orden binario T que satisface simultáneamente
$$
               D_j(N,T)\le C\left(A_j(2N)+A_{j+1}(2N)\right),\qquad j\ge0,      \tag{1}
$$
para una constante absoluta C. Se mejora de tres a dos valoraciones sin aumentar el radio.

El número de valoraciones no se puede reducir a una, ni siquiera con un intervalo mayor. Para ver la necesidad de contar $A_1$ en la raíz se usa el ejemplo de [Montero Canete, §8](https://github.com/mocca95/erdos-195-inversions/blob/ee68391795c063966c165ba618d3b8928da4c310/centre.tex). Poner primero los pares no múltiplos de tres, después los impares múltiplos de tres, luego los pares múltiplos de tres y al final los impares no múltiplos, en cualquier orden dentro de cada grupo. En cada progresión de paso impar no divisible por tres, todo par de etiquetas consecutivas tiene la par antes de la impar. Si el paso es impar divisible por tres, la pertenencia a los múltiplos de tres es constante, de modo que también alternan las comparaciones. Así $A_0=0$ aunque ambas preferencias en la raíz fallan en cuadráticamente muchas parejas. Para la necesidad de $A_0$ basta poner $1\bmod4$, los pares y $3\bmod4$ en ese orden, ordenando binariamente cada parte con las dos clases impares juntas en orden binario al quitar los pares.

## 1. Elección de una pareja con pocas ternas asociadas

Basta probar el caso $j=0$. Como en [doble radio](doble-radio.md#preferencias-en-parejas-cortas), de fallar la cota habría una sucesión de órdenes en $[0,2N]$ con
$$
               1\le a=A_0(2N)+A_1(2N)=o(K),\quad
               K=\min_T D_0(N,T),\qquad N\to\infty .
$$
En particular $a=o(N^2)$. Por la separación cualitativa en uniones de celdas de diámetro a lo sumo $16N/25$, hay una preferencia de paridad y un conjunto E de $o(N)$ etiquetas fuera del cual se respeta esa preferencia en todas las parejas de paridades opuestas a distancia a lo sumo $3N/5$. Aquí sólo se aplica la separación en la raíz, para la que bastan las dos valoraciones del enunciado.

Sea $B_N=\lfloor\sqrt{K/a}\rfloor$, que tiende a infinito. Para cada etiqueta u contar en $H(u)$ las incidencias
$$
           u+i d,\quad u+(i+1)d,\quad u+(i+2)d                         \tag{2}
$$
que sean ternas dentro de $[0,2N]$, con $d\ne0$ de valoración cero o uno e índice entero $-2\le i\le B_N$. Se cuentan ambos signos de d. Cada terna determina u una vez fijados el signo y el índice. Por ello $\sum_u H(u)\le2(B_N+3)a=o(K)$.

Tomar las parejas $x<y$ en $[0,N]$ de paridad opuesta que contradicen la preferencia. Hay al menos K. Poner $z=2y-x$ y descartar los casos en que $x,y,z$ ya es terna. Se pierden a lo sumo a. En las parejas restantes la media de $H(x)+H(y)+H(z)$ es $o(N)$, porque cada etiqueta ocupa cada papel a lo sumo $N+1$ veces. Elegir una pareja con
$$
                   H(x)+H(y)+H(z)=o(N).                              \tag{3}
$$
Al invertir el orden entero e invertir la preferencia si hace falta, la paridad P de x,z es la preferida. Se tiene
$$
                           y\prec x,\qquad y\prec z .
$$
En lo sucesivo $h=y-x$. Podemos pasar a una subsucesión con $h/N$ convergente.

## 2. Un corte que contiene casi toda una franja

En la paridad P usar el corte formado por las etiquetas anteriores a y. Salvo $o(N)$ excepciones, pertenecen a él todas las v de P tales que
$$
             |v-y|\le 3N/5,\qquad 0\le 2v-y\le2N .                    \tag{4}
$$
En efecto, fuera de las excepciones de v y $2v-y$ en E, se tiene $v\prec2v-y$. De fallar la pertenencia al corte habría una terna $y,v,2v-y$ contada en $H(y)$.

Si $h/N$ tiende a un número positivo, tomar $J=[x,z]\cap P$. La reflexión $v\mapsto2y-v$ permuta J y el corte difiere de su reflejo en $o(N)$ posiciones, por (3) aplicado a las ternas centradas en y. J tiene $h+1$ etiquetas, un número par. En sus índices consecutivos, las ternas de paso impar corresponden a paso de valoración uno en el intervalo original y son $o(|J|^2)$. Por el [lema 1 de cortes](cortes-impares.md) la parte menor del corte en J es $o(N)$. Como la porción $|v-y|\le h/3$ satisface (4) y tiene tamaño lineal, casi todo J precede a y.

Si $h=o(N)$, tomar $J=[y+N/8,y+N/4]\cap P$. En este caso (4) incluye a J y a toda la franja $[y,y+N/3]\cap P$. En ambos casos J se entiende como un intervalo de índices consecutivos en la paridad P. Tiene tamaño $\gg N$.

## 3. Dos emparejamientos para el mismo intervalo

Trabajar en coordenadas de P, es decir, índices que aumentan en uno al aumentar la etiqueta en dos. Los índices de x,z tienen paridades opuestas porque su diferencia es h, impar. Desde cada ancla $e\in\{x,z\}$ se puede emparejar casi todo J de modo que, en cada pareja, el índice de paridad **opuesta** al de e preceda al de la misma paridad. Precisamente, dado $\epsilon>0$ fijo se deja sin emparejar a lo sumo $\epsilon N+o_\epsilon(N)$ posiciones.

Para verlo, escribir las etiquetas de J como $e+2\sigma n$ con n entero entre 1 y N, omitiendo el ancla si pertenece a J. El signo $\sigma$ es positivo para x y también para z en el caso $h=o(N)$, y es negativo para z en el caso de límite positivo. Las distancias n forman un intervalo. Aplicar el [lema de partes suaves](partes-suaves.md) con $M=N$ y $L=2$. Cada pareja corresponde a posiciones i e $i+1$ de
$$
                      e,\ e+d,\ e+2d,\ldots,\ e+(i+1)d,
                    \qquad d=2\sigma q,\quad q\text{ impar},
$$
con $i<B$ fijo en el sentido de que B sólo depende de $\epsilon$. Toda la progresión queda dentro de $[0,2N]$.

En el caso de límite positivo, $e+d\in J$, por lo que $e+d\prec y$ salvo $o(N)$ valores de q. En el caso $h=o(N)$, de $n=iq$ para la primera posición y de la definición de J se obtiene $q\gg_\epsilon N$, pues i está acotado. Así $e+d$ queda a la derecha de y y no más allá del extremo derecho de J. Por (4) sigue valiendo $e+d\prec y$ salvo $o(N)$ valores de q. Cada q participa en a lo sumo B parejas, luego se descartan sólo $o_\epsilon(N)$ parejas por estas excepciones.

También se pierden a lo sumo $B H(e)=o_\epsilon(N)$ parejas al descartar toda q en cuya progresión hasta la posición usada haya una terna consecutiva, pues para N grande $B_N\ge B$. En las restantes, las comparaciones alternan desde $e+d\prec y\prec e$. Por tanto las posiciones impares preceden a las pares adyacentes, como se quería.

Al restringir el orden a J, cada segmento inicial contiene en cada pareja al menos tantas etiquetas de la paridad preferida por ese emparejamiento como de la contraria. Los dos emparejamientos dan preferencias opuestas. Por consiguiente el desequilibrio de cualquier corte de J es a lo sumo $\epsilon N+o_\epsilon(N)$. Como $\epsilon$ es arbitrario y $|J|\gg N$, el máximo desequilibrio es $o(|J|)$. Pero J tiene $o(|J|^2)$ ternas de paso impar en sus coordenadas, contradicción con el [lema 2 de cortes](cortes-impares.md).

Queda demostrado el nivel cero. El cambio de coordenadas en cada nodo usado en [doble radio](doble-radio.md#cierre) da (1). En particular el [corolario de cobertura de una semirrecta](kendall.md#4-suma-por-niveles-y-aplicación-a-una-semirrecta) ya garantiza $\gg mN$ ternas de paso no divisible por cuatro en $[0,2N]$. El problema de cuatro términos sigue abierto por esta vía. $\square$
