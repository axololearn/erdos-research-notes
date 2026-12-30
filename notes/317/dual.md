# Una barrera para las comparaciones de tres alturas

30 de diciembre de 2026 UTC. Usamos la notación de [ternas](ternas.md). En esa nota la tasa límite $b_0$ es exacta para un modelo que **permite todos los coeficientes enteros fijos en las formas lineales**. No es una afirmación de optimalidad sobre $M(n)$.

## 1. Reglas

Consideramos sólo las comparaciones entre tres cortes consecutivos de razón común r, en la escala
$$
          (a,b,c)=(1,r,r^2),\qquad (h_1,h_2,h_3)=\lambda r(a,b,c).
$$
Se trata de tamaños principales normalizados dividiendo por el primer corte. En cada forma lineal no nula el coste es $n_j-h_i$, con $n=(a,b,c)$, i el primer índice del soporte y j el último. Es la cota de tamaño de la forma multiplicada por el mcm del último corte, después de tomar logaritmo. Se permite sumar costes con pesos no negativos.

Para una posición de primo normalizada $t\in(c/3,c]$ cada coordenada de la cifra puede tomar cualquier suma con signos hasta $\lfloor n_l/t\rfloor$ (incluido cero). Una forma gana uno si $t\le n_j$ y se anula en la cifra. En cada t se cobra el mínimo de la ganancia ponderada conjunta sobre todas las cifras disponibles, y se integra en t. Esto corresponde al producto de formas y al teorema de los números primos en las dos primeras bandas, sin cobrar potencias adicionales por una congruencia que se levante. Los extremos de intervalos no afectan. Un coste estrictamente menor que lo cobrado daría contradicción.

## 2. Un promedio que alcanza la frontera

En $\lambda=b_0$, $r=7/(2\lambda)-3$, no hay tal contradicción, ni siquiera combinando comparaciones de este tipo sobre muchas ternas consecutivas si se minimiza de modo independiente para cada terna. Poner
$$
 A=1-\lambda r,\quad B=rA,\quad C=r^2 A,\quad D=(c-b)/2,\quad L=1-c/2,
$$
$$
 T=\frac{2(c-1+A)-L+A+C-D}3,\quad
 x=A-D-T,\quad y=B,\quad z=C-T,\quad m=L-x-y-z-T .
$$
Elegir los valores absolutos por la tabla y los signos individuales independientemente con probabilidades iguales. En el tramo central usar masas que suman L y dividirlas por L para las probabilidades.

| Tramo de t | Valores absolutos | Masa |
|---|---|---|
| $(b,c]$ | 001 | $c-b$ |
| $(1,b]$ | 011 | $b-1$ |
| $(c/2,1]$ | 111, 011, 101, 110, 010 | $m,x,y,z,T$ respectivamente |
| $(b/2,c/2]$ | $(0,1,1/2)$ | $D$ |
| $(c/3,b/2]$ | $(1,1/2,3/2)$ | $b/2-c/3$ |

Cada fila respeta los cortes, pues en la última sólo la primera coordenada podría carecer de la segunda opción de denominador. Con $.86676714<\lambda<.86676715$ se comprueba por sustitución que
$$
 .196<m<.197,\quad .052<x<.054,\quad .104<y<.105,
 \quad .080<z<.081,\quad .027<T<.028 .
$$

## 3. Verificación

Las formas individuales dan ganancia media integrada $A,B,C$, exactamente sus costes. Para parejas de coeficientes de igual módulo, y ternas de tres coeficientes de igual módulo, las ganancias son también exactas,
$$
\begin{aligned}
 (m+z)/2&=b-1+A, & (m+x+b-1)/2&=c-b+B,\\
 (m+y)/2+T&=c-1+A, &
 (b-1+x+y+z)/2+(b/2-c/3)/4&=c-1+A .
\end{aligned}
$$
En orden se trata de los soportes 12, 23, 13 y 123. Se verifica sustituyendo $r=7/(2\lambda)-3$ y $36\lambda^2+203\lambda-203=0$. Los factores medios se obtienen por un acierto entre dos signos relativos cuando hay dos cifras activas no nulas, y entre cuatro en la última fila de la tabla para la terna.

Para una pareja de módulos desiguales, arriba de $c/2$ sólo se cobra como mucho T por un doble cero admisible. En el resto se cobra a lo sumo la mitad de la longitud $c/6$. Así el total es menor que $.119$, mientras los tres costes exceden $.138$.

Para las tres posiciones con módulos no todos iguales, a lo sumo una de las configuraciones con un cero entre las tres de masas $x,y,z$ contribuye, pues dos lo harían sólo si los tres módulos fueran iguales. Con las tres cifras no nulas a lo sumo un patrón relativo de signos anula la forma, ya que sólo el sumando de mayor módulo podría ser la suma de los otros dos en módulo. Sumando los tramos, la ganancia no excede de
$$
 (b-1)/2 + m/4 + \max(x,y,z)/2 + D/2 + (b/2-c/3)/4
     < .172 < c-1+A.
$$
En todos los casos el mínimo de una combinación no negativa queda acotado por su promedio y éste por el coste. Para $\lambda$ menor los mismos r y cifras siguen bastando. A la inversa el producto de pareja y el de [ternas §2](ternas.md) son admisibles en estas reglas y por la argumentación allí dada descartan una razón común entre uno y $7/(2\lambda)-3$ para $b_0<\lambda<7/8$.

La prueba no acopla las distribuciones de dos ternas superpuestas, ni intenta aprovechar divisibilidad dependiente entre primos.

## 4. Incluso cobrando en todas las bandas

Se puede extender la regla de §1 a todo $0<t\le c$ con el alfabeto allí prescrito y la misma barrera. Para $0<t\le c/3$ elegir como dos primeras coordenadas una pareja ordenada uniforme de elementos distintos de $\{3,6,9\}$ divididos por seis e independientemente como tercera una elección uniforme entre $1,5,7,11$ divididos por seis. Dar signos independientes. Las primeras coordenadas admiten dos términos y la tercera tres, suficientes para cada elección. No aparece ganancia adicional con módulos constantes en el soporte por la distinción en el primer par y la reducción módulo tres tras multiplicar por seis.

Para la pareja 12 de módulos distintos la razón requerida se alcanza en a lo sumo una de las seis parejas, así que su ganancia total es a lo sumo $c/12+c/36<.121$ (no hay doble cero admisible en este par). Para 13 y 23 sólo es posible coincidencia nueva si la razón de las dos cifras en módulo tiene numerador divisible por tres y denominador coprimo a tres al poner la tercera cifra abajo. Con esta condición no puede cobrarse el tramo $(c/3,b/2]$ que tiene cifra final $3/2$. La nueva contribución es a lo sumo $(c/3)/8$ por la elección de la tercera coordenada y del signo, suficiente incluso añadiendo $T+D/2$.

En las ternas de módulos no todos iguales, si se cobra algo en la configuración 111 del tramo central se necesita que un módulo sume los otros dos. Si además se cobra en alguna de las tres configuraciones con un cero en ese tramo, los módulos son proporcionales a una permutación de $(1,1,2)$. Entonces no se cobra nada nuevo por reducción módulo tres. Si no se cobra en 111 se ahorra $m/4>.049$ de la cota de §3. Si se omiten las tres configuraciones con un cero se ahorra al menos $y/2>.052$. Ambos ahorros superan cualquier posible ganancia nueva, pues dados los dos primeros módulos de cifras sólo hay dos opciones de tercera cifra absoluta que permitan cancelación, y para cada una a lo sumo uno de los cuatro signos relativos sirve. Así la ganancia nueva es a lo sumo $c/24<.045$.
