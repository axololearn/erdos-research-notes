# Rango cíclico y recuperación de pesos en prismas

29 de diciembre de 2026 UTC. Tercera vía del retorno a Erdős 84. Ver [frontera](frontera.md) para los antecedentes sobre la red de ciclos y la identificación de pesos por mediciones con etiquetas. Aquí sólo se observa el **conjunto** de longitudes de ciclos simples. El problema es conservar casi toda la información de las subdivisiones una vez olvidados tanto los ciclos concretos como las multiplicidades.

## 1. Enunciado

El rango cíclico de un grafo es su número de aristas menos el de vértices más el de componentes. Sea $F(n,k)$ el número de espectros en grafos simples con n vértices y rango a lo sumo k, y $F_{\rm pl}(n,k)$ el recuento restringido a grafos planos. Todos los logaritmos de esta nota son en base dos.

**Proposición.** Para $k\ge2$ y $n/k\to\infty$, uniformemente,
$$
            \log F_{\rm pl}(n,k)=(3k-3)\log(n/k)+O(k).             \tag{1}
$$
Para grafos generales,
$$
   (3k-3)\log(n/k)-O(k)\le \log F(n,k)
   \le (3k-3)\log(n/k)+k\log k+O(k).                             \tag{2}
$$
Las cotas se conservan si se exige rango exactamente k. En particular se obtiene también equivalencia del término principal para grafos arbitrarios si $\log k=o(\log(n/k))$. Para $k=1$ y rango a lo sumo uno sólo son posibles el vacío y los espectros de un único ciclo de longitud entre tres y n. Estas estimaciones dispersas no resuelven el límite general.

## 2. Cuántas aristas pesan

Eliminar las aristas que no estén en ningún ciclo y los vértices aislados. Se conserva el rango. En cada componente que no sea un ciclo, suprimir los vértices de grado dos, conservando las longitudes positivas de las cadenas como pesos en un multigrafo con lazos de grado mínimo tres. Para una componente que sea un ciclo basta un solo lazo ponderado. En los núcleos se permiten ciclos de una arista lazo y de dos aristas paralelas. Los pesos sumados a lo largo de cada ciclo recuperan el espectro, ya que atravesar una cadena obliga a usarla completa.

Una componente de rango $r\ge2$ tiene a lo sumo $2r-2$ vértices y $3r-3$ aristas tras la supresión por suma de grados. Cada componente de rango uno usa un peso. En total hay a lo sumo $3k-3$ pesos para $k\ge2$, y suman a lo sumo $n+k$. Para e pesos positivos hay $\binom{n+k}{e}$ posibilidades ordenadas. Por la cota binomial usual, uniformemente para $e\le3k-3$ y $n/k$ grande, su logaritmo es a lo sumo $(3k-3)\log(n/k)+O(k)$.

Para describir los núcleos planos se necesitan $O(k)$ bits. En cada componente se elige un árbol generador en el dibujo sobre la esfera y un comienzo de recorrido del contorno de una vecindad del árbol. Al recorrer el contorno se escribe descenso o regreso para las aristas del árbol y se intercalan las incidencias de las aristas restantes. Éstas forman un emparejamiento sin cruces en el disco complementario, descrito por abrir o cerrar paréntesis. El contorno determina el vértice correspondiente a cada incidencia. El argumento incluye lazos, aristas paralelas y árboles de un solo vértice. Basta concatenar las palabras con separadores. Esta es la codificación clásica de mapas planos por recorrido de árbol.

En el caso general se escribe el bosque generador ordenado y la lista de tamaños y rangos de sus componentes con $O(k)$ bits. Para cada componente de rango r se guardan las r aristas restantes como multiconjunto de r pares de vértices con repetición permitida, entre $O(r^2)$ tipos posibles. Hay a lo sumo $(Cr)^r$ elecciones para una constante absoluta C. El producto tiene logaritmo a lo sumo $k\log k+O(k)$. Esto prueba las dos cotas superiores.

## 3. Tramos y lecturas

Sea b el número de celdas de una escalera con vértices superiores $A_0,\ldots,A_b$ e inferiores $B_0,\ldots,B_b$. Sus dos carriles tienen pesos $a_i,b_i$ en el paso de i a $i+1$, para $0\le i<b$, y sus peldaños $A_iB_i$ tienen pesos $r_i$, para $0\le i\le b$. Cada peso entero positivo representa un camino subdividido con interior propio.

Usamos una escala entera L grande. Elegir de modo independiente
$$
 b_i\in[2L,3L),\quad p_i\in[0,L)\ (1\le i\le b),\quad
 r_i\in[4L,5L),\qquad p_0=0,
$$
y definir
$$
 a_i=b_i+p_{i+1}-p_i,\quad
 s_i=\sum_{j<i}(a_j+b_j),\quad A=\sum a_i,\quad B=\sum b_i,\quad S=A+B=s_b .
$$
Entonces $L<a_i<4L$. Hay $3b+1$ parámetros libres, cada uno con L opciones. Para evitar ambigüedad, el rango de elección de $b_i$ es $0\le i<b$. Las diferencias $p_j-p_i$ son exactamente las diferencias de los dos carriles entre i y j.

Un camino simple de izquierda a derecha cruza cada corte entre columnas consecutivas una sola vez, cambiando de carril en una subsecuencia creciente de peldaños. Un camino entre las dos esquinas del mismo lado cruza cada corte cero o dos veces. Por tanto avanza hasta un peldaño, lo usa y vuelve por el otro carril. Un ciclo interior de la escalera usa exactamente dos peldaños y los tramos intermedios. Véase también la explicación por grados en [escalera](escalera.md).

En particular, los caminos del carril superior izquierdo al inferior derecho que usan un solo peldaño se leen como
$$
                     X_i=B+p_i+r_i,
$$
y desde la esquina superior derecha a la inferior izquierda como
$$
                     Y_i=A-p_i+r_i.                              \tag{3}
$$
Cualquier camino de esos tipos con tres o más peldaños es más largo que todos los de un solo peldaño de su tipo. Para la primera dirección, respecto de B, se añaden los pesos de los peldaños y una suma alternada de los p en sus índices, empezando por signo positivo. El aumento para un peldaño es menor que $6L$, mientras que con $h\ge3$ es al menos $3hL$. El otro sentido se trata respecto de A, cambiando los signos.

Las longitudes entre esquinas de un mismo lado son
$$
                      P_i=s_i+r_i,\qquad Q_i=S-s_i+r_i.          \tag{4}
$$
La primera lista es estrictamente creciente y la segunda estrictamente decreciente, pues $s_{i+1}-s_i>3L$ y $|r_{i+1}-r_i|<L$. Todas las fórmulas son sobre longitudes físicas antes de una dilatación común si se usa.

## 4. Un bloque de rango grande con los extremos etiquetados por residuos

Añadir dos terminales u,v. Unir u con $A_0,A_b$ mediante caminos de longitudes respectivas 4 y 6, y v con $B_0,B_b$ mediante caminos de longitudes 4 y 5. Dilatar todos los pesos de la escalera por cuatro, dejando intactos esos cuatro conectores. La pieza es plana con u y v en una misma cara. Una ruta simple de u a v elige una esquina superior y una inferior. Sus longitudes identifican esa pareja por su residuo módulo cuatro, pues las sumas de conectores son 8, 9, 10 y 11. Restadas las constantes y deshecha la dilatación, el registro de rutas entrega las cuatro listas anteriores, las cruzadas tomando los $b+1$ menores valores de su tipo si no hay colisiones.

Se recuperan S y todos los $r_i,s_i$ desde (4), ya ordenadas, mediante
$$
                S=Q_0-P_0,\quad 2r_i=P_i+Q_i-S,\quad s_i=P_i-r_i.
$$
Para recuperar las listas (3) con sus índices exigir que
$$
              X_i+Y_j=S+2r_h\quad\Longrightarrow\quad i=j=h.     \tag{5}
$$
Esto excluye en particular colisiones dentro de cada lista. Para cualquier terna no constante, tras cancelar S queda una ecuación lineal con coeficiente no nulo en alguna variable $r_u$. Elegidos los datos uniformemente, la probabilidad de la ecuación es a lo sumo $1/L$. Por unión de eventos se pierde a lo sumo $(b+1)^3/L$ de todas las elecciones. Bajo (5), para cada h sólo hay una pareja con suma $S+2r_h$, y se pueden leer los $p_i=X_i-X_0-r_i+r_0$. De $s_{i+1}-s_i$ y $p_{i+1}-p_i$ se recuperan los dos pesos de carril por suma y diferencia. Así para $b=O(\log L)$ y L suficientemente grande hay al menos $L^{3b+1}/2$ registros de rutas distinguibles.

El rango de esta pieza es $b+2$. Con los dos terminales ya en un grafo conexo, añadirla con interior nuevo aumenta el rango en $b+3$. Para $b\ge1$ y L grande el número de aristas tras subdividir, y por tanto cualquier longitud de camino o ciclo interno, está acotado por $100bL$. En efecto antes de la dilatación la suma de los pesos es menor que $7bL+5(b+1)L$.

## 5. Muchas piezas sin perder sus nombres

Tomar
$$
               L=\lfloor n/(10000k)\rfloor,\qquad D=\lceil\log L\rceil .
$$
Primero suponer $k\ge D$. Dividir k en $h=\lfloor k/D\rfloor$ enteros $k_i$ entre D y $2D$ (repartir el resto). Tomar una pieza como en la sección 4 por cada $b=k_i-3$. En esta sección $b_i^*=k_i-3$ es el número de celdas de la pieza i. Poner $W_i=100b_i^*L$, $W=\sum W_i$. Elegir un camino de longitud $5W$ con un extremo v y coordenadas medidas desde él. Para cada i pegar la pieza entre v y el punto $u_i$ del camino en la coordenada
$$
                      c_i=4W+\sum_{j<i}W_j.
$$
Los interiores son todos disjuntos. Es una sustitución de las aristas de un abanico por grafos planos con los terminales en una cara, así que queda plano. Las piezas internas son simples tras subdividir. El rango total es k. Se usan a lo sumo $6W+1\le n$ vértices para n grande y se añaden aislados.

Todo ciclo que sale de una pieza la atraviesa de terminal a terminal. Un ciclo que usa dos piezas no usa una tercera porque todas inciden en v y el ciclo es simple. Su resto sólo puede ser el tramo del camino entre los dos puntos correspondientes, de longitud a lo sumo W. Estos ciclos tienen longitud a lo sumo $3W$, y los ciclos interiores a una pieza no superan W. En cambio los ciclos que utilizan una sola ruta de pieza y el camino desde v tienen longitudes en $(c_i,c_i+W_i]$, disjuntos por i. Por tanto del registro total se obtiene por separado el registro de rutas de cada pieza. No se paga el coste de permutar las piezas ni se exige ausencia de colisiones entre los ciclos breves.

Por la sección 4 el logaritmo de la cuenta es al menos
$$
             \sum_i ((3b_i^*+1)\log L-1)=(3k-8h)\log L-h.
$$
Como $h\log L\le k$ y $\log L=\log(n/k)+O(1)$, esto prueba la cota inferior deseada para $k\ge D$.

## 6. Rango pequeño sin perder parámetros

Cuando $k<D$ no queremos pagar ocho parámetros por pieza. Si $k\ge4$, tomar una sola escalera de la sección 3 con $b=k-2\ge2$ y añadir las dos aristas de cierre de carril $A_0A_b$ y $B_0B_b$, de pesos U y V, respectivamente. Es un prisma plano de rango $b+2=k$. Aquí no se dilata por cuatro ni se agregan terminales. Elegir independientemente
$$
             U\in[100bL,100bL+L),\qquad V\in[300bL,300bL+L).
$$
Hay $3b+3=3k-3$ parámetros con L opciones por parámetro. La suma de pesos es menor que $500bL$, de modo que caben las subdivisiones y se completan los n vértices con aislados.

Se reconocen cuatro tipos de ciclos según usen ninguno, sólo el superior, sólo el inferior o los dos cierres. Sus longitudes están en las bandas de ancho $30bL$ que empiezan en $0,100bL,300bL,400bL$, pues la suma de pesos de la escalera es menor que $17bL$. Para $0\le i<j\le b$ escribir $d_{ij}=s_j-s_i$ y $t_{ij}=p_j-p_i$.

* Sin cierres la lista es $T_{ij}=r_i+r_j+d_{ij}$.
* Con sólo el cierre superior, el mínimo es $U_0=U+A$. El camino que vuelve de extremo a extremo usa un número par de peldaños. Si usa dos, el exceso sobre el mínimo es $E_{ij}=r_i+r_j-t_{ij}$. Con cuatro o más, el exceso es al menos $12L$, mientras que con dos es menor que $11L$. Se leen pues todos los E en el intervalo abierto entre cero y $11L$ tras restar el mínimo.
* Con sólo el inferior el mínimo es $V_0=V+B$, y se leen análogamente $J_{ij}=r_i+r_j+t_{ij}$.
* Con los dos cierres la lista es $M_{ij}=U_0+V_0+r_i+r_j-d_{ij}$. En efecto al quitar los dos cierres quedan dos caminos disjuntos entre las cuatro esquinas. Si cruzaran de izquierda a derecha usarían las dos aristas de cada corte. Ello consumiría los grados interiores y no permitiría cambios de carril. Serían los dos carriles, que darían dos ciclos separados al volver a poner los cierres. Por tanto uno une las esquinas izquierdas por el peldaño i y el otro las derechas por el peldaño j, con $i<j$. Su suma más los cierres da la expresión indicada.

Estas lecturas no dan los pares de índices. Los identificamos hasta una ambigüedad admisible con dos pruebas de sumas. Para la primera poner $K=U_0+V_0$. Para pares de índices crecientes a, b', c, d exigir
$$
              T_a+M_{b'}-K=E_c+J_d
                    \quad\Longrightarrow\quad a=b'=c=d.           \tag{6}
$$
Si $a\ne b'$ la ecuación contiene algún peso inferior $b_i$ con coeficiente no nulo, ya que se restan sumas sobre intervalos distintos con coeficientes dos. Si $a=b'$ y $c\ne d$, queda algún $p_i$ con $i\ge1$ y coeficiente no nulo porque $p_j-p_i$ y $p_v-p_u$ como formas lineales sólo coinciden para el mismo par creciente. Si $a=b'$ y $c=d$ pero $a\ne c$, alguna variable de peldaño tiene coeficiente no nulo. La probabilidad de cualquier igualdad prohibida es a lo sumo $1/L$. Se descarta una proporción $O((b+1)^8/L)$ por unión de eventos. La igualdad con los cuatro pares iguales sí vale siempre, de modo que (6) garantiza a la vez ausencia de colisiones dentro de cada lista y el emparejamiento unívoco de los cuatro datos de cada par.

De una cuádrupla emparejada se obtienen
$$
              d_{ij}=(T_{ij}-M_{ij}+K)/2,\quad
              r_i+r_j=(E_{ij}+J_{ij})/2,\quad
              t_{ij}=(J_{ij}-E_{ij})/2.
$$
Para la segunda prueba exigir que los $d_{ij}$ sean todos distintos y que
$$
                 d_{ij}+d_{uv}=s_b
$$
sólo cuando los intervalos de índices $[i,j)$ y $[u,v)$ particionan $[0,b)$. Cualquier igualdad indeseada de una de estas dos clases tiene coeficiente no nulo en algún $b_i$, de modo que se descarta a lo sumo otra proporción $O((b+1)^4/L)$. Dado $b=O(\log L)$ queda al menos la mitad de las elecciones para L grande.

Se reconoce $s_b$ como el máximo de las distancias $d_{ij}$. Las parejas que suman $s_b$ son precisamente las $b-1$ parejas complementarias $\{s_i,s_b-s_i\}$ con $0<i<b$. Ninguna tiene sus dos miembros iguales ni comparte un valor con otra por la distinción de las distancias. El conjunto de coordenadas interiores se obtiene eligiendo un elemento de cada pareja, con a lo sumo $2^{b-1}$ opciones. Ordenar esas coordenadas fija los índices y permite asociar a cada distancia su cuádrupla. Para $b\ge2$, las sumas de todos los pares de peldaños determinan cada peldaño, pues $2r_i=(r_i+r_j)+(r_i+r_h)-(r_j+r_h)$ para tres índices distintos. Las diferencias $t_{0i}$ dan los $p_i$, las distancias consecutivas y diferencias de p dan los pesos de carril y al final los mínimos dan U y V. Quedan pues al menos $L^{3k-3}/2^b$ espectros distintos.

Para $k=2,3$ usar respectivamente el núcleo de tres aristas paralelas sobre dos vértices o el grafo completo de cuatro vértices. Cada uno tiene $3k-3$ aristas. Elegir pesos de $[L,2L)$ y subdividir. Los vectores de incidencia de sus ciclos generan todo el espacio real de las aristas, como en el [lema de la red de ciclos](https://doi.org/10.1016/j.laa.2020.10.027). Aquí se ve directamente tomando para cada arista dos caminos alternativos entre sus extremos, internamente disjuntos y sin la arista. Sumar las dos longitudes que incluyen la arista y restar la de la unión de los caminos da el doble de su peso. Hay un número absoluto de ciclos, así que aunque el espectro no los identifique y haya coincidencias, sólo hay un número absoluto de funciones de esos ciclos al conjunto observado. Esto completa (1) y (2).

## 7. Límites

El error de las cotas inferiores es lineal en k aun para k fijo, con constantes sin optimizar. Esta afirmación es más precisa que una equivalencia multiplicativa del exponente. Pero al crecer k hasta una fracción positiva de n la escala L puede dejar de ser grande y el argumento no da una mejora respecto a $2^{n/2}$. El término $k\log k$ de la cota superior general paga la topología del núcleo, y no se ha demostrado que los espectros puedan retenerlo.
