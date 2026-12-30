# Un ápice y distancias múltiplos de tres fuera de las excepciones

29 de diciembre de 2026 UTC. Segundo enfoque del retorno al 84. Consultar [frontera](frontera.md) para la relación con las construcciones de Botsford y los recuentos de Davis y Codex. El objetivo de este ensayo era recuperar dos conjuntos de marcas en residuos distintos. La recuperación es exacta en el modelo básico, pero el coste en vértices fuerza una pérdida.

## 1. Resultado y motivación

En un árbol T elegir un conjunto de vértices marcados M. Añadir un vértice nuevo unido precisamente a las marcas. Todos los ciclos simples usan el nuevo vértice y el camino único entre dos marcas distintas. Por tanto su espectro es dos más el conjunto de distancias positivas entre marcas. Se admiten vértices aislados fuera de esta construcción hasta completar n.

**Proposición.** Existen $\epsilon,c>0$ absolutos tales que para todo n grande hay a lo sumo $2^{(1/2-c)n}$ espectros de esta clase si, al retirar a lo sumo $\epsilon n$ marcas de M, todas las distancias entre marcas restantes son múltiplos de tres. Los ciclos se cuentan **antes** de retirar marcas. No se exige cota para el grado del ápice.

El ejemplo que motivó la proposición tiene un camino de longitud $3m$ con ambos extremos marcados, y otras marcas que se proyectan al camino en posiciones $3i+1$, a profundidades $3j$ desde esa proyección. Supongamos $0\le i-j\le i+j<m$ y que las distancias entre estas otras marcas son múltiplos de tres. Esto último es automático para un solo camino colgante por posición con marcas a esas profundidades. Sean
$$
             L=\{i-j\},\qquad R=\{i+j\}.
$$
Las distancias de residuo uno son exactamente $3R+1$, y las de residuo dos son $3(m-1-L)+2$. Se recuperan L y R del espectro incluso con colisiones dentro de cada uno de estos registros. No se recupera qué coordenadas provienen de una misma marca. La cota siguiente cobra el coste de crear diferencias entre L y R.

## 2. Dos registros de un árbol con raíz

En un árbol con raíz y t aristas elegir marcas arbitrarias, incluida o no la raíz. Sea A el conjunto de profundidades marcadas y B el de distancias positivas entre dos marcas. El número de parejas $(A,B)$ está acotado por
$$
                    (1+\sqrt3)^t 2^{o(t)}.                      \tag{1}
$$

Si hay al menos dos marcas, tomar un camino entre dos de distancia máxima d y guardar d. El árbol mínimo que contiene todas las marcas tiene diámetro d porque todas sus hojas son marcas. Guardar la distancia s de la raíz a ese árbol y la posición p y distancia b de la raíz respecto de su proyección en el camino de longitud d. Son $O(\log(t+2))$ bits. Si S registra las posiciones marcadas en el camino, entonces B contiene las diferencias positivas de S y $B\subseteq[1,d]$. Además A contiene las profundidades $b+|i-p|$ con $i\in S$. Hay a lo sumo $t-d$ marcas fuera del camino, de modo que se recupera A agregando a lo sumo $t-d$ valores del intervalo $[s,s+d]$.

La sección 3 de [escalera](escalera.md) da $2^{o(d)}$ parejas de contenedores que permiten fijar $S\subseteq U$ y $F\subseteq B$ con $|F|\ge|U|-o(d)$. Para el tamaño basta borrar los puntos con demasiadas incidencias fallidas y usar el primer punto restante como se explica al comienzo de la sección 4 de esa nota. Por tanto hay a lo sumo $2^{d+o(d)}$ opciones de $(S,B)$. El error puede escribirse $o(t)$ uniformemente para $d\le t$, absorbiendo los d acotados en las constantes. Esto da la cota
$$
 2^{o(t)}\sum_{d=0}^t 2^d\sum_{0\le j\le t-d}\binom{d+1}j .
$$
Para $z=1/(1+\sqrt3)$ se tiene $2z(1+z)=1$. Al multiplicar por $z^t$, cada sumando para d fijo se acota por $(2z)^d(1+z)^{d+1}=1+z$. Se deduce (1), incluyendo los casos de cero o una marca con un factor polinómico.

## 3. El coste de dos conjuntos de proyecciones

En una fila de m posiciones enteras considerar un conjunto de pares $(i-j,i+j)$ con $j\ge0$ y ambas coordenadas en la fila. En cada centro i poner $h_i$ igual al mayor j usado, cero si no hay ninguno. Interesan únicamente los conjuntos L y R de primeras y segundas coordenadas. Para cada fila con esos conjuntos, codificar por posición la letra vacío, L sola, R sola o ambas.

En cada corte entre posiciones consecutivas, mirar por separado las posiciones pares e impares. La última letra no vacía a la izquierda de cada paridad y la primera no vacía a la derecha de cada paridad dan cuatro señales. Una señal izquierda es activa si la letra es L sola y una derecha si es R sola. Una letra inexistente da señal inactiva. Si alguna señal es activa, forzosamente un par cruza el corte. En efecto, una L sola tiene segunda coordenada estrictamente posterior de la misma paridad, y por la última posición no vacía dicha coordenada debe estar al otro lado. El argumento para R sola es simétrico. Por tanto el número K de cortes con alguna señal activa cumple
$$
                            K\le 2\sum_i h_i.                    \tag{2}
$$
Basta cubrir los cortes por los intervalos de radio $h_i$ en cada centro. Los cortes exteriores de la fila no tienen señales activas para parejas realizables.

Sea $w=119/200$. La suma de $w^K$ sobre las palabras realizables es a lo sumo
$$
                           C(14/5)^m .                            \tag{3}
$$
Se prueba con una matriz de dieciséis estados. Antes de leer una posición usar los bits $(a,b,c,d)$ de las señales, primero las dos izquierdas y luego las dos derechas, empezando en cada caso por la paridad de la posición a leer. Una letra vacía permite la transición a $(b,a,d,c)$. Una no vacía permite pasar a $(b,x,d,y)$, donde x indica L sola actual y c indica R sola actual. Por tanto $cx=0$ e y es libre. Las letras que llevan al mismo estado por vías distintas se cuentan por separado. El camino de estados junto con las transiciones distingue todas las palabras. Permitir cualquier estado inicial y final sólo aumenta la cuenta.

Pesar cada transición por 1 si el estado de partida es cero y por w en otro caso. Esta ponderación da $w^K$ en las palabras realizables. Para la matriz resultante P, con filas de partida, el vector v en orden binario $8a+4b+2c+d$ es
$$
(1000,219,308,115,343,219,179,115,455,192,308,115,313,192,179,115).
$$
Se comprueba $Pv\le(14/5)v$ entrada a entrada. Como $115\le v_i\le1000$, iterar da (3) con $C=16000/115$. Son importantes los dos márgenes estrictos
$$
             14/5 < 2^{3/2},\qquad w^{-2}<2^{3/2}.              \tag{4}
$$

## 4. La red de las excepciones

Si la proposición fallara, tomando $\epsilon=c=1/j$ se obtendría una sucesión de órdenes crecientes con $2^{n/2-o(n)}$ registros distintos. Elegir una realización de cada uno con $o(n)$ marcas excepcionales en forma uniforme. Sin pérdida hay al menos dos marcas, y se pueden pasar hasta dos más al conjunto excepcional para que éste tenga al menos dos elementos. Las restantes se llamarán ordinarias.

Sea G el árbol mínimo que une las marcas excepcionales. Sea g su número de aristas. Son especiales sus vértices de grado distinto de dos en G y los excepcionales, en total $o(n)$ por la fórmula de grados de un árbol. Se conoce G, con las excepciones marcadas, usando $o(n)$ bits. En efecto el árbol reducido sobre los vértices especiales se escribe en orden de profundidad con un bit por descenso y uno por regreso, y un bit por marca excepcional. Las longitudes positivas de sus aristas subdivididas suman g y se guardan por sumas parciales. Usamos repetidamente que una lista de $o(n)$ enteros no negativos de suma $O(n)$ cuesta $o(n)$ bits por estrellas y barras, y que un subconjunto de $o(n)$ posiciones en $O(n)$ sitios tiene igual coste. Se elige una realización ordenada sin necesidad de que el orden sea canónico.

Cada marca ordinaria se proyecta de forma única a un vértice de G. Agrupar por el centro o proyección. La profundidad es la distancia al centro. Para cada centro p no vacío se consideran todas las marcas ordinarias proyectadas en él, incluida una posible marca en el propio centro.

### 4.1. Cómo se guarda un centro aislado

Si hay al menos dos centros no vacíos, fijar en otro centro una marca ordinaria. La distancia a ella desde cualquier marca del primero es la profundidad más una misma constante, y debe ser múltiplo de tres. Así las profundidades en el primero tienen un residuo común. Para dos marcas del centro, la profundidad del último ancestro común tiene ese mismo residuo, por la fórmula de distancia y la invertibilidad de dos módulo tres. Enraizar aquí en el centro.

En el árbol mínimo de las marcas del centro, tomar como raíz su punto más cercano al centro. Este punto es una marca o un ancestro común de dos marcas, igual que todo vértice de ramificación. Tras suprimir los vértices de grado dos no marcados distintos de la raíz, todas las aristas restantes miden múltiplos de tres. Dividir sus longitudes entre tres, conservando la raíz y subdividiendo de nuevo a aristas unitarias, da un árbol con $t_p$ aristas. Su registro (1) junto con la distancia del centro a la raíz recupera todas las profundidades y todas las distancias positivas internas, multiplicando por tres antes de añadir el desplazamiento a las profundidades. El coste real de este grupo fuera de G es al menos $3t_p$. Esto vale también para un solo punto, con $t_p=0$.

Si hay sólo un centro en total puede faltar la condición común sobre profundidades. En ese caso sea U el árbol mínimo de sus marcas y r su punto más próximo al centro. Todas las distancias entre marcas son múltiplos de tres. Si r es marca, todas las profundidades desde r son múltiplos de tres. Si en r salen al menos tres ramas con marcas, fijando una marca de cada una y sumando profundidades dos a dos se obtiene lo mismo, también para cualquier otra marca. En estos casos se aplica la compresión anterior. Si r no es marca y sólo hay dos ramas con marcas, separar los dos grupos. En cada uno hay un residuo común respecto de r por comparación con el otro. Guardarlos como dos centros aislados con desplazamiento desde el centro original. Las distancias entre ambos se calculan sumando profundidades desde r, por lo que se guarda también la distancia del centro a r. Sus árboles comprimidos consumen aristas disjuntas. Este caso ya determina el registro completo con la red y a lo sumo dos factores (1). Si no hay centros basta G.

### 4.2. Los centros que quedan entre dos especiales

Orientar cada cadena entre dos vértices especiales de G. Para tres centros interiores no vacíos situados en $p<q<r$ sobre ella y una marca de cada centro, sumar las distancias primera-segunda y segunda-tercera y restar primera-tercera. Se obtiene el doble de la profundidad en q, por tanto múltiplo de tres. Retirar para codificación aislada los centros especiales y el primero y último no vacíos interiores de cada cadena. Son $o(n)$ en total. Todos los centros restantes en una cadena tienen profundidades múltiplos de tres y posiciones de una sola clase módulo tres, por la fórmula de distancia. La clase se guarda con dos bits por cadena. Las posiciones de los centros retirados se guardan explícitamente.

Para cada centro restante p poner $h_p$ igual a su profundidad máxima dividida por tres. Se cumple $3\sum_p h_p\le n$ por disjunción de las ramas fuera de G. Sea b uno más el número de cadenas y centros ya retirados, de modo que $b=o(n)$. Se puede elegir un entero H que tiende a infinito con
$$
                 Hb=o(n),\qquad H\#\{p:h_p>H\}=o(n).
$$
En efecto entre las potencias de dos comprendidas entre $(n/b)^{1/4}$ y $(n/b)^{1/2}$ hay una cantidad que tiende a infinito. La suma de los productos $H\#\{p:h_p>H\}$ para esas potencias es a lo sumo $2\sum h_p$. Elegir el mínimo producto y guardar H. Retirar también para codificación aislada todos los centros con $h_p>H$.

## 5. Reconstrucción y recuento

Los centros retirados se conocen por sus posiciones, desplazamientos y registros de la sección 4.1. Su número es $o(n)$ y la suma de desplazamientos y tallas está acotada por el número de aristas del árbol, salvo la separación en dos grupos de un centro único, ya tratada. Poner $T_1=\sum t_p$ sobre los retirados. Las tallas y desplazamientos cuestan $o(n)$ bits y los registros tienen a lo sumo $(1+\sqrt3)^{T_1}2^{o(n)}$ posibilidades. Los errores sublineales se suman con esa cota porque los tamaños grandes tienen coste de error arbitrariamente pequeño por unidad y hay $o(n)$ centros de tamaños acotados.

Partir cada cadena en los centros retirados. En cada tramo interior libre usar todas las posiciones de la clase fijada, con unidad de tres aristas y H posiciones de prolongación a cada lado. Si el tramo empieza o termina fuera de la clase, usar la primera y última posición de esa clase en su interior, omitiendo el tramo si no existe ninguna. La suma m de las longitudes de las filas resultantes es a lo sumo $g/3+o(n)$ por la elección de H. Cada marca de un centro no retirado suministra ahora un par $(i-j,i+j)$, donde i es la posición del centro en la fila y $3j$ la profundidad. Poner $T_2=\sum h_p$ en estos centros. Se tiene
$$
                       g+3T_1+3T_2\le n .
$$
Conocer L y R para cada tramo permite recuperar los conjuntos de distancias de sus marcas a cada extremo, pues son funciones afines de R desde la izquierda y de L desde la derecha. Las prolongaciones son sólo para índices y no cambian las distancias físicas. Así se conocen las distancias entre marcas de tramos distintos, con centros retirados y con excepciones, sumando los conjuntos apropiados y las longitudes de conexión en G. Para dos tramos distintos se usan los extremos orientados uno hacia el otro en el árbol. Las distancias entre centros retirados distintos se conocen igualmente por sus profundidades y G.

Dentro de un tramo, las distancias que superan $6H$ son exactamente los valores $3(r-l)>6H$ con $r\in R,l\in L$. En efecto dos marcas de un mismo centro distan a lo sumo $6H$. Y una diferencia de coordenadas mayor que $2H$ fuerza el centro de r estrictamente a la derecha del de l, de modo que la distancia pasa por ambos centros. Guardar directamente el conjunto global de distancias hasta $6H$ cuesta $o(n)$ bits. No se necesita emparejar las primeras y segundas coordenadas.

Por (2) y (3) los conjuntos de proyecciones para todos los tramos juntos tienen a lo sumo
$$
                       2^{o(n)}(14/5)^m w^{-2T_2}
$$
posibilidades. Se multiplica (3) por tramos, con $o(n)$ factores C, y cada registro realizable aporta un peso al menos $w^{2T_2}$. Los presupuestos agregados se guardan en $O(\log n)$ bits. En total, usando (4) y $1+\sqrt3<14/5$, el número de registros se acota por
$$
             2^{o(n)}\max(14/5,w^{-2})^{n/3} = 2^{(1/2-\Omega(1))n},
$$
una contradicción.

La condición se aplica a cualquier árbol marcado, sin hipótesis de altura, distribución de marcas o topología de la red de excepciones, pero depende de que tras retirar pocas marcas todas las distancias ordinarias sean múltiplos de tres. No cubre el caso general del 84.
