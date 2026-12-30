# Un 2-factor de pentágonos con cualquier grado exterior positivo

30 de diciembre de 2026 UTC. [Antecedentes y alcance](frontera-giros.md). Se amplía [la regla de cuatro pasos](factor-cinco.md). Cuando pueden coincidir en un puerto varias conexiones, se permite aplazar un giro largo.

**Teorema.** Si un grafo simple finito no vacío de grado mínimo tres tiene un 2-factor de pentágonos, contiene un ciclo simple de longitud potencia de dos. No se pide emparejamiento perfecto en las aristas exteriores, ni cota superior de grado.

## 1. Giros de longitud interior cero

Suponer que no hay tal ciclo. Una cuerda de un pentágono daría un cuadrado. Así de cada uno de sus cinco puntos, llamados puertos, sale alguna arista a otro pentágono. En un ciclo de m pentágonos distintos unidos por aristas exteriores, con $m\ge2$, se usan en cada pentágono dos de esas aristas, distintas. El giro tiene tipo 0, 1 o 2 según la distancia en el pentágono entre los puertos usados. El tipo 0 permite usar directamente el punto común. Los tipos 1 y 2 se llaman corto y largo, respectivamente. Las posibles aportaciones, incluyendo una arista exterior, son
$$
                   \{1\},\quad\{2,5\},\quad\{3,4\}.
$$
Toda elección de una aportación por giro da un ciclo simple. Para m igual a dos no pueden ser ambos giros cero, por simplicidad. Dos conexiones entre el mismo par de pentágonos por puertos distintos en **ambos** ya son imposibles por [factor de cinco §1](factor-cinco.md). Dos conexiones desde el mismo puerto a puertos a distancia dos en otro pentágono darían un cuadrado. En particular dos salidas desde puertos a distancia dos tienen destinos en pentágonos distintos.

## 2. Tabla de regresos

Construir un camino de pentágonos distintos $V_0,\ldots,V_t$ comenzando con una arista exterior. En cada $V_i$ con $i\ge1$ se elige un puerto de salida a distancia uno o dos del de llegada, y después cualquier arista exterior en ese puerto. Fijado el tipo siempre hay dos puertos posibles. Se quiere continuar sin repetir pentágono. Una salida que regrese a $V_s$, $s<t$, cerraría un ciclo de $m=t-s+1$ pentágonos. Los $m-1$ giros de $V_{s+1}$ a $V_t$ están prescritos, incluido el ensayo actual. El de $V_s$ tiene algún tipo $d\in\{0,1,2\}$.

Usar distancias entre índices largos de tres o cuatro, contando el índice cero como largo ficticio. Cada paso respeta esta separación y se ensaya un largo a más tardar en el cuarto paso después del anterior. Si q es el número de largos en los $m-1$ giros prescritos, se tiene
$$
 \lfloor(m-1)/4\rfloor\le q\le\lceil(m-1)/3\rceil.
$$
La tabla completa de **únicos regresos que podrían no producir una potencia** es
$$
\begin{array}{c|c|c}
m&q&d\\\hline
2&0&0\\
3&0&1\\
3&1&0\\
5&1&1\\
7&1&0
\end{array}                                                       \tag{1}
$$

Para $2\le m\le8$ basta formar las sumas
$$
       2(m-1)+q+3i+j+x,\qquad
       0\le i\le m-1-q,\quad 0\le j\le q,
$$
con x de la lista de d en §1. Véase la [comprobación finita](../../experiments/64/regresos.py). Para $m\ge9$ se tiene $q\ge2$. Las sumas de los primeros $m-1$ giros llenan un intervalo al variar i y j y siguen formando un intervalo al agregar x. Sus extremos finales I y U son
$$
\begin{array}{c|c|c}
d&I&U\\\hline
0&2m-1+q&5m-4-q\\
1&2m+q&5m-q\\
2&2m+1+q&5m-1-q
\end{array}
$$
Si $U\ge2I-2$ ya hay potencia. Se tiene $3q\le m+1$. En la fila 1 siempre basta. En la fila 0 sólo queda $m=3q-1$, donde la única potencia P que podría satisfacer $P<I\le U<2P$ sería $7q-4$. En la fila 2 sólo quedan $m=3q$ o $3q-1$, donde sería $7q$ o $7q-2$, respectivamente. Ninguno es potencia porque módulo siete se requiere 1, 2 o 4. Esto prueba (1).

Usaremos también tres consecuencias directas de sumar las listas, sin imponer separación de giros.

* En cuatro pentágonos bastan cuatro giros no nulos. También bastan un cero, dos cortos y un largo, que dan $1+2+2+3=8$.
* En seis pentágonos bastan un cero y entre uno y tres largos, con los demás cortos. Para uno, dos o tres largos se puede sumar 16, respectivamente como $1+4+5+2+2+2$, $1+3+3+5+2+2$ o $1+4+4+3+2+2$.
* En seis pentágonos bastan dos ceros, dos largos y dos cortos, pues $1+1+3+4+2+5=16$.

## 3. Dos pasos cortos

Sea h el último índice largo, al principio cero. En $t=h+1,h+2$ se elige un corto. Comprobamos que alguna de las dos salidas avanza. Elegir una arista por puerto y suponer que ambas vuelven. Sus destinos son pentágonos distintos por §1. Por tanto tienen longitudes m distintas.

Un regreso de longitud dos tiene que ser de tipo cero en el pentágono anterior. Esto da otra llegada a $V_t$ desde el mismo puerto de $V_{t-1}$. Al emplearla en el ciclo formado por la otra salida, el giro final corto se vuelve largo, porque los dos posibles puertos de salida cortos están a distancia dos. Ese cambio ya fuerza potencia en cada otra fila de (1). Para m igual a tres las nuevas combinaciones son dos cortos y un largo cuando $d=1,q=0$ antes del cambio, o dos largos con un cero si $d=0,q=1$ antes. En ambos se obtiene 8. Para cinco, dos largos y tres cortos alcanzan 16. Para siete con un cero y dos largos se llega a 16 con los mínimos $1+2\cdot3+4\cdot2=15$ y un incremento de uno.

Si los regresos son de tres y cinco, recorrer $V_t,V_{t-4},V_{t-3},V_{t-2},V_t$. Todos los giros son no nulos. En $V_{t-4}$ se usa la fila de cinco de (1). En $V_{t-2}$, para $t=h+1$ la arista de regreso usa el puerto de salida original por (1), distinto del de llegada. Para $t=h+2$ usa un puerto a distancia uno del de salida original y la llegada estaba a distancia dos. Los otros dos giros son no nulos por construcción. Resulta una potencia.

Un regreso de siete exige $q=1$. Esto sólo ocurre en el segundo paso corto con $h>0$ y con distancia **cuatro** al largo anterior. En efecto, si cabe la longitud siete y el largo precedente cae entre $t-5$ y t, hay dos largos. En el caso de distancia cuatro se empleará la siguiente propiedad de la construcción, justificada en §4. En $V_{h-1}$ hubo dos salidas largas que regresaban al mismo puerto de $V_{h-3}$ usado hacia $V_{h-2}$. Se aplazó entonces el largo un paso, eligiendo un corto en $V_{h-1}$.

* Si el otro regreso es de tres, usar el ciclo $V_{t-6},V_{t-5},V_{t-4},V_{t-3},V_{t-2},V_t,V_{t-6}$. El primer giro es cero, los tres siguientes cortos, el de $V_{t-2}$ no nulo como antes y el de $V_t$ largo. Sirve §2.
* Si el otro regreso es de cinco, usar las dos salidas largas del aplazamiento como alternativas en el ciclo
$$
             V_{t-5}, V_{t-4}, V_t, V_{t-1}, V_{t-2}, V_{t-3}, V_{t-5}.
$$
En $V_{t-5}$ el giro es cero. En $V_{t-4}$ puede ser cero o largo, pues llegan a distancia uno de su salida original tanto la arista original de entrada como la nueva desde $V_t$. En $V_t,V_{t-1},V_{t-2}$ es corto, corto y largo, respectivamente. En $V_{t-3}$ se elige corto o largo, pues desde el puerto de salida corta que se usó tras aplazar, los dos puertos largos originales quedan a distancias uno y dos. Si hay dos ceros se elige largo y si sólo hay uno se elige corto. En ambos casos se aplica §2.

En consecuencia puede darse cada uno de los dos pasos cortos.

## 4. Ensayo largo y posible aplazamiento

En $t=h+3$ se ensaya un largo. La única fila compatible de (1) tiene $m=3,q=1,d=0$. En efecto cinco y siete incluirían el largo h siempre que haya sitio para ese regreso. Si alguna salida avanza se usa. Si no, hay dos aristas desde los dos puertos largos al mismo puerto de $V_{t-2}$ que se usó hacia $V_{t-1}$. Se toma un corto en su lugar. Para ver que se puede, un regreso corto de longitud tres necesitaría por (1) otro puerto en $V_{t-2}$, imposible por §1 al existir ya las aristas largas. Uno de cinco daría el ciclo de cuatro giros no nulos del §3 usando una arista larga hacia $V_{t-2}$, que toca allí el puerto de salida original. Uno de siete daría
$$
                  V_{t-6},V_{t-5},V_{t-4},V_{t-3},V_{t-2},V_t,V_{t-6}.
$$
El primer giro es cero, los cuatro siguientes son corto, corto, largo y corto y el final no nulo. Esto fuerza potencia por §2. Queda sólo la posible longitud dos, que no puede ocupar ambos puertos de salida corta.

En el paso siguiente $t=h+4$ se exige un largo. Sólo quedan las filas de tres con $d=0$ y de cinco con $d=1$. En el caso de cinco usar
$$
                     V_{t-4}, V_{t-3}, V_{t-1}, V_t, V_{t-4},
$$
empleando una arista del aplazamiento entre los dos vértices intermedios. Los cuatro giros son no nulos. En el caso de tres usar
$$
                     V_{t-3}, V_{t-2}, V_t, V_{t-1}, V_{t-3}.
$$
El giro en $V_{t-3}$ es cero por las aristas del aplazamiento. El de $V_{t-2}$ es corto, pues el regreso de tres usa su puerto de salida original. El de $V_t$ es largo y el de $V_{t-1}$ puede elegirse corto seleccionando la arista adecuada del aplazamiento. De nuevo §2 da una potencia.

Estos argumentos sólo usan los pasos ya realizados. Desde el primer largo ficticio se pueden añadir dos cortos y después un largo, con un tercer corto intercalado únicamente en la situación descrita. Así se prolongaría sin fin un camino de pentágonos distintos en un grafo finito. La contradicción prueba el teorema.
