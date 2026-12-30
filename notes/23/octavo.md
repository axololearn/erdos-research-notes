# El extremo de un octavo del codegrado mínimo

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). [Wang, Yang y Zhao](https://arxiv.org/pdf/2408.05547) prueban que en un grafo sin triángulos de orden n, si toda no arista tiene más de $n/8$ vecinos comunes, el grafo se envía al pentágono. La escalera de Möbius de ocho vértices con pesos iguales muestra la necesidad del signo estricto. Estudiamos la igualdad. Usamos sus particiones alrededor del pentágono, las ocho vecindades comunes de su lema 2.5 y varias de las familias disjuntas de sus afirmaciones 3.2 a 3.5.

**Proposición.** Sea G un grafo simple finito sin triángulos con masas **positivas** de suma uno. Si para cada par de vértices distintos no adyacentes el peso de sus vecinos comunes es al menos $c=1/8$, entonces G es un vértice, un bipartito completo o una ampliación completa de una de tres plantillas. Las plantillas son el pentágono, la escalera de Möbius de ocho vértices y el grafo de Clebsch. Las dos últimas ampliaciones son equilibradas. Por ampliación completa se entiende la sustitución de cada vértice por una clase independiente no vacía y cada arista por todas las posibles entre las clases.

En particular $\beta\le1/25$ bajo la hipótesis del codegrado, incluida la igualdad. No suponemos regularidad ni la existencia de una distribución estacionaria de cortes.

## 1. Dos capas de una escalera

Escribir $[u,v]=N(u)\cap N(v)$. Dos pares con alguna arista entre sus extremos tienen conjuntos de vecinos comunes disjuntos. Supongamos primero que hay una escalera sobre vértices $v_i$, con índices módulo ocho, aristas por diferencias $\pm1,4$. Está inducida pues cada par a distancia dos o tres tiene ya un vecino común. Omitimos la v en las etiquetas de estas ocho posiciones.

Las ocho clases $A_i=[i-1,i+1]$ son disjuntas. En efecto, entre los pares de posiciones para diferencias uno, dos, tres o cuatro hay una arista por diferencia uno o cuatro. Por tanto forman una partición de masas c. El único otro vecino posible de una posición de $A_i$ en la escalera es $i+4$. Llamar $S_i$ a los que lo ven y $T_i$ al resto. En particular $i\in S_i$ y $w(T_i)<c$.

Las aristas entre clases A sólo pueden tener diferencias $\pm1,\pm3,4$ y las de diferencia $\pm3$ exigen dos extremos T. Si $z\in S_i$, los únicos vecinos comunes posibles de z con $i+2$ están en $A_{i+1}$. Se debe usar toda esa clase por la cota c y lo mismo ocurre con $A_{i-1}$. Si $z\in T_i$, los únicos vecinos comunes posibles con $i+4$ están en $T_{i-3}\cup T_{i+3}$. Debe ver puntos de ambos, pues cada uno pesa menos de c. Así, si aparece un T, los ocho son no vacíos. Esto también excluye toda arista de $S_{i+4}$ a $T_i$, pues cada punto de $S_{i+4}$ ve las dos clases $A_{i\pm3}$. Las clases S opuestas son completas entre sí, pues una no arista entre ellas carecería de vecino común.

Si no hay T, ya tenemos la escalera equilibrada. Supongamos que hay T. Tomar $x\in T_0$ y elegir $y\in T_3$ adyacente a x. Usar las siguientes dos filas de pares.
$$
\begin{array}{llllllll}
02&06&13&14&27&35&4x&7y\\
02&0y&13&17&24&3x&46&57
\end{array}                                                       \tag{1}
$$
En cada fila los ocho pares son no aristas y cualquier par de columnas tiene una arista entre sus extremos. Basta la escalera y las aristas $1x,7x,2y,4y,xy$. Para hacer explícita la comprobación, en esa misma sucesión de columnas damos, para cada columna desde la segunda, una arista testigo contra cada una de las anteriores.

```
fila primera                     fila segunda
62                               y2
10 10                            10 10
10 10 43                         10 10 73
70 26 21 21                      40 2y 21 21
32 56 51 34 32                   32 xy x1 37 32
40 40 43 x1 x7 43                40 40 43 67 62 43
70 70 73 y4 y2 73 7x             70 70 51 51 54 73 54
```

Por el umbral c cada fila vuelve a particionar todo el grafo en las ocho vecindades comunes. Un punto de $T_3$ sólo ve las posiciones 2 y 4 de la escalera, y uno de $T_5$ sólo ve 4 y 6. La primera fila les exige ver x para pertenecer a la columna $4x$. Uno de $T_4$ sólo ve 3 y 5, y la segunda fila le exige ver x para pertenecer a $3x$. Rotando, cada $T_i$ ve completas las clases $T_{i\pm3}$ y $T_{i+4}$. No puede ver las $T_{i\pm1}$, pues se formaría triángulo vía $T_{i+4}$.

Llamar $s_i=w(S_i)$. Los pares de clases $S_i,T_i$ tienen por vecinos comunes $S_{i\pm1}$, y $S_{i+4},T_i$ tienen $T_{i\pm3}$. De ambas desigualdades, desplazando en cuatro la segunda, sale $s_{i-1}+s_{i+1}=c$. Las clases $S_i,S_{i+3}$ exigen $s_{i-1}+s_{i+4}\ge c$. Al sumar en i hay igualdad. Por tanto $s_{i+1}=s_{i+4}$ y todas las masas de las dieciséis clases son $1/16$.

El cociente obtenido tiene
$$
 N(S_i)=\{S_{i-1},S_{i+1},T_{i-1},T_{i+1},S_{i+4}\},\quad
 N(T_i)=\{S_{i-1},S_{i+1},T_{i-3},T_{i+3},T_{i+4}\}.                  \tag{2}
$$
Es el grafo de Clebsch. Por sustitución en (2) tiene grado cinco, ningún vecino común en aristas y dos en todas las no aristas entre clases distintas. Para recordar la identificación con el modelo usual, fijar un vértice y rotular los diez vértices distintos no vecinos por sus dos vecinos comunes con él. Son parejas todas distintas porque los dos vecinos ya tienen exactamente dos testigos. Dos parejas sólo se unen si son disjuntas, y por el grado cinco se unen siempre que son disjuntas.

## 2. Las posiciones de un pentágono sin escalera

Supongamos ahora que no hay escalera. Toda no arista tiene testigo, de modo que si el grafo es bipartito es completo entre sus partes o se reduce a un vértice. Si no lo es, hay un pentágono. En efecto un ciclo impar mínimo es inducido, y si su longitud fuese al menos siete sus extremos de un tramo de tres aristas tendrían un vecino común, que junto al tramo da un pentágono.

Fijar un pentágono y numerar sus puntos del 1 al 5 en orden cíclico, ahora con índices módulo cinco. Poner $D_i=[i-1,i+1]$. Las cinco clases son disjuntas, independientes, sólo se unen en posiciones consecutivas y pesan al menos c. Llamar W al exterior de su unión D. Un vértice de W tiene a lo sumo un vecino entre las cinco posiciones numeradas.

**Cada x en W toca al menos dos clases D.** Si sólo pudiese tocar $D_1$, poner $U_j=[x,j]$ para $2\le j\le4$. Las clases $D_2,D_3,D_4,D_5,U_2,U_3,U_4$ son disjuntas. En efecto no hay contactos de x en esas D, y una intersección de $U_2,U_4$ caería en $D_3$. Elegir $w_3\in U_3,w_4\in U_4$. No son adyacentes por x. Entonces $X=[w_3,w_4]$ es disjunto de las siete clases anteriores por las aristas $3w_3,4w_4,xw_3$. Como en la afirmación 3.2 de Wang, Yang y Zhao, hemos obtenido ocho conjuntos de masa al menos c. En la igualdad forman una partición en ocho clases de masa c.

El paso adicional consiste en considerar $[w_4,2]$. Es una no arista porque $w_4\notin D_3$. Sus vecinos comunes no pertenecen a $U_j$ por $xw_4$, ni a $D_3,D_5$ por $4w_4$, ni a $D_2,D_4$ por las aristas de 2 con 1 y 3. Luego deben llenar X. Pero $x\in X$ no ve a 2 y tiene masa positiva. Contradicción.

**Ningún x de W toca dos D consecutivas.** Supongamos que toca $D_1,D_2$ en $x_1,x_2$. Entonces no ve las posiciones 1 ni 2. Tampoco puede tocar $D_4$, pues con un vecino $x_4$ allí se forma la escalera de la afirmación 3.3 de Wang, Yang y Zhao. Se realiza por el ciclo $1,5,x_4,3,2,x_1,x,x_2$ con cuerdas $12,5x_1,x_4x,3x_2$.

Poner $U_3=[x,3]$ y $U_5=[x,5]$, legales por $3x_2,5x_1$. La segunda partición de esa afirmación consiste en
$$
 D_3,D_4,D_5,U_3,U_5,\quad [x_1,x_2],\ [x_2,5],\ [x_1,3].             \tag{3}
$$
En efecto, $U_3,U_5$ no tocan $D_3,D_5$ porque ambas clases están formadas por vecinos de 4. No tocan $D_4$ ni se solapan entre sí porque x no toca $D_4$. Las tres últimas parejas son no aristas por x y por los contactos de $x_1,x_2$ con las posiciones 2 y 1. Sus vecindades comunes son disjuntas entre sí y de las cinco primeras por la regla de aristas entre extremos. Así todas las clases pesan c.

Si x tocase las dos clases $D_3,D_5$ también, tocaría $D_5,D_1$ y la opuesta $D_3$, que da una escalera como antes. Por tanto falta al menos una de $D_3,D_5$. Ahora $[x,4]$ debe tener masa al menos c. En (3) no puede tocar $D_4$, ni $U_3,U_5$ porque los vecinos de 4 no ven a 3 ni a 5. Tampoco toca las tres últimas por $xx_1,xx_2$. Sólo quedan $D_3,D_5$ y al menos una está excluida. La otra tendría que estar entera en $[x,4]$, imposible pues x no ve a 3 ni a 5.

## 3. Eliminar el resto del pentágono

En consecuencia cada punto de W toca exactamente dos clases D de posiciones no consecutivas. Sea $W_i$ el grupo que toca $D_{i-1},D_{i+1}$.

**No hay aristas dentro de un mismo grupo.** De haber una arista xy en $W_1$, orientar las letras de modo que x no vea la posición 2. Usar las ocho clases de la afirmación 3.4 de Wang, Yang y Zhao,
$$
 D_1,D_3,D_4,[x,3],[x,4],[y,3],[y,4],[x,2].
$$
Las tres primeras no tocan las demás por la definición de $W_1$. La única disjunción entre las últimas cinco no inmediata por una arista entre extremos es la de $[x,4]$ y $[x,2]$, que se cortaría en $D_3$. Pero ninguna de las ocho clases contiene x, ya que no ve a 3 ni a 4. Por su masa positiva no hay lugar para las ocho.

Sea $P_i$ el conjunto de los puntos de $W_i$ que ven la posición $i+1$. Si $x\in P_i$, entonces no ve a $i-1$. Ningún vecino común de x y $i-1$ puede estar en D, pues los posibles vecinos en D de $i-1$ están en $D_{i-2},D_i$, que x no toca. En W, los puntos que ven $i-1$ pertenecen a $W_i$ o a $W_{i-2}$. El primer grupo es independiente y el segundo aporta sólo puntos de $P_{i-2}$. Por tanto $w(P_{i-2})\ge c$. Iterar fuerza cinco clases P de masa al menos c, además de las cinco D, imposible. No hay puntos de $P_i$ para ningún i y, reflejando, tampoco los hay que vean $i-1$.

Si aún quedara $x\in W_i$, tendría que compartir un vecino con $i-1$ que, por el mismo argumento, pertenecería al vacío $P_{i-2}$. Así W está vacío. Dos vértices en clases D consecutivas no tendrían vecino común, y en consecuencia deben ser adyacentes. Queda la ampliación completa del pentágono.

## 4. Cortes

En el pentágono con masas $a_i$ puede dejarse sin cortar sólo el par consecutivo de menor producto, de peso a lo sumo $(\prod_i a_i)^{2/5}\le1/25$. En la escalera equilibrada dar a las ocho clases los signos $+,-,+,-,-,+,-,+$ en orden deja sólo dos aristas del cociente, de coste $2/64$. En (2) colorear por paridad del índice deja sólo los ocho pares opuestos, de coste $8/256$. Los casos bipartitos cuestan cero. Las dos plantillas equilibradas tienen codegrado mínimo exactamente $1/8$, por recuento en las clases, de modo que deben admitirse en la clasificación. No se reclama que todos los pesos en un pentágono tengan codegrado mínimo de un octavo.
