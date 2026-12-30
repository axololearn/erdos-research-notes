# El coste adicional de alcanzar una meta puede ser superlineal en el prefijo

30 de diciembre de 2026 UTC. [Erdős 195](https://erdosproblemaday.com/problem/195). Un orden total auxiliar de los enteros es admisible si para ningún entero $a$ y paso entero $h\ne0$ aparecen en orden $a,a+h,a+2h,a+3h$. Se permiten los dos signos de $h$. El problema abierto pide decidir si existe tal orden de tipo $\omega$.

## 1. El coste que no aparece en el grafo

Para un prefijo finito $P$, usar como en [8qc3x6, §3](https://erdosproblemaday.com/submission/8qc3x6) el grafo en $\mathbb Z\setminus P$ con flechas
$$
  2b-a\longrightarrow 3b-2a\qquad(a\prec_P b).
$$
Se omiten las flechas con algún extremo en $P$. Desde una meta $t$ exterior, sea $D_P(t)$ el conjunto alcanzable por caminos de longitud positiva. Cada flecha obliga a colocar su destino antes que su origen. Por tanto $D_P(t)$ tiene que ir entero antes que $t$. El antecedente permite incluir otros puntos en el bloque que llega a la meta. ¿Pueden ser muchos incluso si el bloque óptimo es finito?

**Proposición.** Para $k\ge1$ entero y $n=8^k$, hay un prefijo $P$ de longitud $6n+3\cdot36^k$ con $|D_P(0)|=3n$. Todas las flechas desde cero terminan en sumideros. En los órdenes admisibles con ese prefijo, el mínimo número de predecesores de cero es exactamente
$$
       |P|+3n+n^2.
$$
En particular el coste adicional es de orden $|P|^{\log_{36}64}$. La cota inferior vale también para cualquier enumeración con ese prefijo si existiese. La igualdad se alcanza en un orden auxiliar.

## 2. Las tres familias

Trabajamos primero con vectores de $3+3k$ coordenadas enteras. Las tres primeras son marcadores $e_A,e_B,e_C$ de la base canónica. Cada familia $A,B,C$ consta de $n$ vectores. Los de $A$ llevan el marcador $e_A$ y cada una de las otras $3k$ coordenadas se elige independientemente entre cero y un multiplicador $a$. Hacer lo propio con $B,C$ y multiplicadores $b,c$. La tabla usa $k$ repeticiones de cada fila.

| $a$ | $b$ | $c$ |
|---:|---:|---:|
|1|2|4|
|2|4|1|
|4|1|2|

Codificar el vector $u$ de la familia $X$ por el entero
$$
 d=1+9\left(s_X+36\sum_{i=1}^{3+3k} u_i 1000^i\right),\qquad (s_A,s_B,s_C)=(0,1,15).
$$
Conservamos los nombres para los conjuntos de enteros. Las relaciones lineales homogéneas en esos enteros con suma de módulos de coeficientes a lo sumo 20 pasan a sus vectores. En efecto, la contribución baja tiene módulo $\le20\cdot136<324000$, luego debe anularse. Por inducción sobre las posiciones tampoco puede sobrevivir una coordenada no nula, ya que su módulo es $\le80<1000$.

Para las parejas de familias $(X,Y)=(A,B),(B,C),(C,A)$ definimos
$$
 R_{XY}=2X-Y,\qquad H_{XY}=2Y-X.
$$
Cada conjunto de la primera lista tiene $36^k$ elementos. En dos de cada tres tipos de coordenadas la diferencia local tiene tres valores, y en el otro tiene cuatro. Para la segunda lista cada conjunto tiene $64^k=n^2$ elementos. Las diferencias locales son múltiplos de $4v-u$ o $2v-4u$ con $u,v\in\{0,1\}$ y son inyectivas en cada caso. Los marcadores separan los seis conjuntos entre sí y de $D=A\cup B\cup C$. Todos tienen altura uno, llamando altura a la suma de las tres primeras coordenadas.

## 3. El coste necesario

Situar en $P$ los cinco bloques siguientes, cuyo orden interior se precisará en §4.
$$
             -2D,\quad -D,\quad R_{AB},\quad R_{CA},\quad R_{BC}.
$$
Los dos primeros son conjuntos de dilatados, de alturas $-2,-1$. Si $2b-a=0$ para dos puntos del prefijo, las alturas fuerzan $b=-d$, $a=-2d$ para el mismo $d\in D$. Se obtiene como destino $d$ y todos se obtienen. Ningún $d\in D$ emite una flecha. En efecto, $a=2b-d$ con $a,b\in P$ obliga por altura a que ambos sean etiquetas $R$. Pero el marcador de $2b-d$ sería $4e_X-2e_Y-e_Z$, con una coordenada al menos tres. Esto prueba la afirmación sobre $D_P(0)$.

Por cada $(x,y,z)\in A\times B\times C$ al menos una de las comparaciones $x\prec y$, $y\prec z$, $z\prec x$ se cumple. Para cualquiera de ellas, escrita $i\prec j$, la progresión
$$
                2i-j,\quad i,\quad j,\quad 2j-i
$$
obliga a poner el último punto antes de $j$ porque el primero ya está en el prefijo. El último pertenece a $H_{XY}$, y por las inyecciones anteriores identifica la pareja y sus familias. Cubre a lo sumo $n$ de las $n^3$ ternas. Hacen falta al menos $n^2$ puntos nuevos antes de cero, fuera de $P\cup D$.

## 4. El mínimo se alcanza

Tras $P$ se añaden precisamente los cinco bloques
$$
              H_{CA},\quad C,\quad B,\quad A,\quad\{0\}.
$$
Llamemos $Q$ al prefijo resultante. Los puntos de la cola se ordenan por clases en dos niveles. En el primero el dígito de $v$ es $v+2\pmod9$. Sólo la clase 3 se subdivide, con segundo dígito $(v-1)/9\pmod {36}$. Para cada nivel la fila $I$ indica el orden de los bloques en $Q$, mirando dentro de la clase correspondiente en el segundo nivel. La fila $T$ indica el orden de las clases para los puntos restantes.

~~~
 I9    0 1 3 2
 T9    3 2 7 0 5 6 8 1 4
 I36   35 30 23 21 15 1 0
 T36   5 3 21 0 29 30 15 33 18 8 26 13 17 24 10 27 28 9
       14 32 12 2 20 6 4 16 22 34 23 35 11 1 7 25 19 31
~~~

En cada clase terminal usar sobre los enteros el orden binario por el bit de menor peso distinto, cero primero, e invertir ese orden para los puntos de su bloque en $Q$. Una progresión contenida en una clase terminal queda excluida. En el primer bit que varía, los cuatro bits alternan, de modo que no hay ternas en orden dentro de cada parte y el primer y último par tienen comparaciones opuestas entre las dos partes.

Si una posible progresión se separa en algún nivel, mirar el primero de esos niveles. Los dígitos forman una progresión modular de paso no nulo. Aunque el módulo sea compuesto, los dígitos consecutivos son distintos. Los siguientes hechos se verifican por enumeración directa en [conos.py](../../experiments/195/conos.py) sobre los 72 y 1260 casos de inicio y paso.

* No hay cuatro dígitos en orden en $T$, ni los últimos tres en orden en $T$ cuando el primero pertenece a $I$. Esto excluye cero o un punto de $Q$.
* Para cada pareja $i,j$ en orden en $I$, el dígito $3j-2i$ va antes que $2j-i$ en $T$ salvo posiblemente para $(1,2)$ en el primer nivel y $(15,0)$ en el segundo.
* Las únicas ternas en progresión en orden en $I$ son $(0,1,2)$ y $(30,15,0)$ respectivamente. Terminan precisamente en las parejas excepcionales.

En la primera excepción los puntos son $-d,0$ con $d\in D$, de modo que el siguiente punto $d$ ya figura antes de cero. En la segunda son $z\in C,x\in A$, de modo que el punto $2x-z$ pertenece a $H_{CA}$ y ya figura antes de $x$. Así se excluyen también dos, tres o cuatro puntos de $Q$. Esto prueba la igualdad.

La tabla exterior viene de [la construcción módulo nueve](pasado.md). La interior se encontró buscando por SAT un orden transversal de clases y se verifica de forma independiente de esa búsqueda. La cola auxiliar no está enumerada por los naturales. El ejemplo obliga a pagar el coste en un prefijo elegido y no afirma que una enumeración arbitraria deba encontrar dichos prefijos.
