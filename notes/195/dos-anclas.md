# Dos anclas y densidad positiva en la franja de razón cuatro

29 de diciembre de 2026 UTC. Propuesta parcial para [Erdős 195](https://erdosproblemaday.com/problem/195). Se combina la [obstrucción de dos progresiones](dobles.md) con un argumento de caminos que desarrolla el [retorno finito](reloj.md). Para la franja de razón tres sigue disponible el resultado de [tres anclas](tres-anclas.md).

**Teorema.** Hay una constante absoluta $c>0$ tal que para todo N suficientemente grande vale lo siguiente. Si un orden de los enteros de cero a $8N$ evita las progresiones aritméticas de cuatro términos en orden y 0 y 1 aparecen antes de todos los puntos de $[N,4N]$, al menos $cN$ enteros y de esa franja cumplen
$$
           2y\prec y\qquad\text{o}\qquad 2y-1\prec y.
$$

## 1. Los destinos de cada paso

Supongamos lo contrario a lo largo de una sucesión $N\to\infty$ con $o(N)$ excepciones y. Como en la [prueba finita](reloj.md), los movimientos siguientes aumentan el tiempo salvo para $o(N)$ orígenes.
$$
 E(j)=2j\ \text{o}\ 2j-1\quad(N\le j\le4N),\qquad
 C(j)=(2j+r)/3,\quad r=j\bmod3\in\{0,1\},\quad 3N\le j\le8N.
$$
En C se usa $y=(j+2r)/3$. Llamar camino malo a uno que utilice un movimiento que no aumenta el tiempo.

Sea $J=[8/3,4)$ y considerar $j/N$ dentro de J. Formar un paso según la tabla. Las letras de una palabra se aplican de izquierda a derecha. Si algún C carece del residuo permitido se descarta la opción. El itinerario real de referencia se obtiene con
$$
 B(s)=\begin{cases}
       4s/3 & s<3,\\
       8s/9 & s\ge3
       \end{cases}
 \qquad (s\in J).
$$
Es la rotación por $\log(4/3)$ en coordenada logarítmica, módulo $\log(3/2)$. Es irracional por la independencia de las potencias de dos y tres. Las dos ramas tienen pendientes $P/Q$ indicadas en la tabla.

| s | palabras | $P,Q$ | destinos menos $Pa$ al partir de $j=Qa+i$, por $i=0,\ldots,Q-1$ |
|---|---|---|---|
| $s<3$ | EC | 4,3 | $\{0\},\{1\},\{2,3\}$ |
| $s\ge3$ | ECC, CEC | 8,9 | $\{0\},\{1\},\{2\},\{2,3\},\{4\},\{4,5\},\{5\},\{6,7\},\{7\}$ |

La tabla resulta al sustituir los tres o nueve residuos en las fórmulas de E y C. Todas las posiciones intermedias están en los dominios admisibles salvo efectos acotados de borde. Para EC el C parte de cerca de $2sN$, para ECC los dos C parten de cerca de $2sN$ y $4sN/3$, y para CEC el E se aplica cerca de $2sN/3$ y el último C cerca de $4sN/3$. Los extremos mínimo y máximo son funciones no decrecientes del origen y las imágenes de dos vecinos no dejan huecos entre ellas, incluso al pasar al bloque siguiente con a aumentado en uno. Así la imagen de un intervalo de enteros por cualquiera de las dos filas es también un intervalo de enteros.

## 2. Cobertura tras muchos pasos

Fijar K. Dividir J por los puntos que en las primeras K iteraciones, incluida la inicial, caen en un extremo o en 3. Hay un número finito de intervalos de itinerario fijo. Descartar de ellos los enteros j con $j/N$ a distancia $O_K(1/N)$ de sus extremos, con constante suficientemente grande. Así, durante K pasos todos los caminos desde j o $j+1$ siguen el itinerario real indicado por cualquier $s\in[j/N,(j+1)/N)$, con las reglas de dominio válidas. En efecto los redondeos de un paso son acotados, los productos de las pendientes aplicadas hasta cualquier instante están entre $2/3$ y $3/2$ por ser cocientes de dos posiciones de J, y los errores totales en enteros son $O(K)$. El descarte cuesta $O_K(1)$ enteros. También se retiran todos los orígenes con algún camino malo desde j o $j+1$ de hasta K pasos. Son $o_K(N)$ por grado de entrada acotado de cada movimiento elemental.

**Afirmación.** Fuera de a lo sumo $O(N/K)+o_K(N)$ orígenes, para todo s de la celda de j se llega a $\lfloor NB^K(s)\rfloor$ desde j, incluso imponiendo cualquiera de las opciones válidas del primer paso. También se llega desde $j+1$. La constante del primer término es absoluta.

Para probarlo fijar un itinerario con pendientes $\lambda_i=P_i/Q_i$ para $1\le i\le K$. En un paso de la tabla a partir de z, las discrepancias de los extremos
$$
       \min\text{destino}-\lambda_i z,\qquad
       \max\text{destino}-\lambda_i z
$$
son funciones del residuo de z módulo $Q_i$. Sus medias para un residuo uniforme se leen directamente de la tabla.
$$
 \begin{array}{c|rr}
     & \min & \max\\ \hline
    4/3 & -1/3 & 0\\
    8/9 & -1/9 & 2/9
 \end{array}
$$

Para el mínimo final puede seguirse siempre el mínimo de cada paso después del primero, y para el máximo siempre el máximo. En cada una de esas trayectorias los residuos que determinan las discrepancias son independientes y uniformes, en el siguiente sentido exacto. Contar clases iniciales j módulo $Q_1\cdots Q_K$ en el intervalo de itinerario fijo, usando las fórmulas de la tabla para todo representante. Dentro de una clase módulo $Q_1\cdots Q_l$ ya se han fijado las primeras l elecciones y al aumentar j en ese producto, el entero actual aumenta en $P_1\cdots P_l$. Este incremento es coprimo con $Q_{l+1}$. De ahí que en las $Q_{l+1}$ subdivisiones se vean todos los residuos nuevos una vez cada uno. Es válido también tras fijar $j\bmod Q_1$ y una de sus opciones de primer paso, y con arranque $j+1$. Al pasar de proporciones de clases a cuentas de enteros el coste es $O_K(1)$ por intervalo.

Las discrepancias finales respecto del producto de pendientes por j son sumas de las de los pasos con coeficientes $\lambda_{i+1}\cdots\lambda_K\in[2/3,3/2]$. El primer paso prescrito aporta $O(1)$. Para cada extremo la varianza de la suma restante es $O(K)$ por la independencia indicada y la acotación de las discrepancias. La media para el mínimo es a lo sumo $-c_1 K+O(1)$, y para el máximo al menos $c_1 K-O(1)$ con $c_1>0$ absoluto. En efecto la rama $4/3$ no puede ocurrir dos veces seguidas. Por Chebyshev, salvo una proporción $O(1/K)$, los dos extremos rebasan en sentidos opuestos el valor de referencia por más de cinco unidades para K suficientemente grande. La cota vale simultáneamente para las opciones del primer paso, en número acotado, y para los dos arranques. El destino requerido está a distancia a lo sumo tres del valor de referencia en ambos casos. La contigüidad de los intervalos de destinos prueba la afirmación. Se sumaron errores proporcionales a la longitud de cada intervalo, y los de redondeo se absorben manteniendo K fijo al hacer crecer N.

## 3. Recuperación de la rotación y de la variación

Tomar $R(j)$ igual a la proporción de enteros con índice normalizado en J que preceden a j. En ese intervalo los rangos son uniformes en el límite. Poner $F_N(s)=R(\lfloor Ns\rfloor)$ sobre J, permitiendo un error de extremo de una sola celda. Usamos la medida $ds/s$. La integral de
$$
           F_N(B^K(s))-F_N(s)
$$
vale cero por invariancia. Por la afirmación la diferencia es no negativa salvo un conjunto de medida $O(1/K)+o_K(1)$. Luego su norma uno es $O(1/K)+o_K(1)$. En las celdas buenas todos los rangos intermedios de *cualquier* primer paso desde j están entre estos dos rangos. En particular, la suma de diferencias absolutas de rango a lo largo de todas las flechas que integran algún primer paso válido, dividida por N, es $O(1/K)+o_K(1)$, contando esas flechas con multiplicidad acotada. La colección de primeros pasos no depende de K. Al hacer crecer K se obtiene $o(1)$ para esa suma normalizada.

También la integral de $R(\lfloor Ns\rfloor+1)$ difiere de la de $F_N$ en $O(1/N)$, trasladando las celdas y usando la variación acotada de la densidad $1/s$. La comparación desde $j+1$ hasta el mismo destino y la desigualdad triangular dan
$$
           \sum_{j/N\in J}|R(j+1)-R(j)|=o(N).
$$
Como todo primer paso termina a distancia acotada de $\lfloor NB(s)\rfloor$, se sigue $\|F_N\circ B-F_N\|_1=o(1)$. En esta sustitución cada entero se usa un número acotado de veces por las pendientes de las dos ramas. Las [secciones 2 y 3 de dobles](dobles.md) se aplican ahora con J y esta rotación. En particular tres formas lineales de dos en dos no proporcionales, de valores interiores a J, producen tres rangos asintóticamente independientes y uniformes. Se pueden redondear sus argumentos enteros en una cantidad acotada.

## 4. Las dos cuaternas desde la nueva franja

Como en [dobles §4](dobles.md), tomar x,u uniformes independientes en $(1.39,1.41)$ y $(1.59,1.61)$. Ahora redondear $Nx,Nu$ hacia abajo a múltiplos de 72 para obtener X,U. Estudiamos de nuevo
$$
 (A,V_0,V_1,V_2,V_3)=
 (R(3X),R(3U-X/2),R(2U),R(U+X/2),R(U+2X)).
$$
Los siguientes enteros de referencia están dentro de $[3N,4N)$ para N grande y son múltiplos de nueve.
$$
       \tfrac34(3X),\quad \tfrac34(3U-X/2),\quad
       \tfrac34(3U),\quad \tfrac32(U+X/2),\quad \tfrac34(U+2X).
$$
En el mismo orden, sus rangos difieren de los cinco anteriores en $o(1)$ en media. En efecto, para todo múltiplo j de nueve de esta parte de la franja, las opciones ECC y CEC con todos los residuos y anclas cero dan las rutas
$$
       (j,2j,4j/3,8j/9),\qquad (j,2j/3,4j/3,8j/9).
$$
La sección 3 controla las diferencias a lo largo de ambas. Cada entero de referencia toma cada valor con probabilidad $O(1/N)$. En particular la tercera referencia alcanza tanto $3U$ como $2U$, y la cuarta alcanza tanto $U+X/2$ como $2U+X$. La primera alcanza tanto $3X$ como $2X$. Las cinco formas de referencia son de dos en dos no proporcionales, así que en cualquier ley límite de las cinco variables cada terna es uniforme independiente.

En las progresiones
$$
       (X,U+X/2,2U,3U-X/2),\qquad (3X,U+2X,2U+X,3U)
$$
se tiene además $R(X)\le R(2X)$ salvo con probabilidad $o(1)$ por la hipótesis inicial. Como ambas progresiones están prohibidas en orden, en la ley límite se excluyen $A<V_2<V_1<V_0$ y $A<V_3<V_2<V_1$ por las mismas aproximaciones que en [dobles §4](dobles.md). Al condicionar a $A<\epsilon$ y pasar a un límite para $\epsilon\downarrow0$ quedan cuatro uniformes independientes dos a dos sin las ternas $V_2<V_1<V_0$ ni $V_3<V_2<V_1$. Entonces $V_1-V_0$ y $V_3-V_2$ tienen igual signo casi seguramente. Su suma tiene media absoluta $2/3$ y segundo momento $1/3$, contradicción.

## Prefijos arbitrarios

En una enumeración sin cuaternas, fijar cualquier prefijo con p etiquetas y agruparlas por parejas disjuntas. Para cada pareja $a<b$ de diferencia h usar las coordenadas $a+ih$ con $N_h=\lceil R/h\rceil$ y R suficientemente grande según el prefijo. Los dos primeros puntos están presentes y toda la franja de la pareja ya cae a la derecha de cuanto se ha visto. La pareja aporta al menos $cR/h$ inversiones distintas desde alguna de las dos anclas en conjunto. Contando pares de ancla e y punto y originales tenemos
$$
       \#\{(e,y):e\text{ en el prefijo},\ R-G\le y-e\le4R+4G,\ 2y-e\prec y\}
       \ \ge\ cR\sum_{\text{parejas}}\frac1{b-a},
$$
donde G es la mayor diferencia elegida, para al menos una pareja. El extremo inferior usa $N_h h-h\ge R-h$. No se cuenta dos veces porque las anclas de parejas distintas son disjuntas y, dentro de cada pareja, se elige una sola ancla para cada y aportado. Los mismos pares de anclas dan la estimación reflejada.

Si hay m etiquetas consecutivas vistas se pueden elegir $\lfloor m/2\rfloor$ parejas vecinas, con G igual a uno. Aunque la prefijación avance arbitrariamente despacio, el número de inversiones de este tipo dividido por R crece sin cota al permitir anclas de prefijos fijos cada vez mayores y luego dejar crecer R. Se trata de condiciones necesarias para una lista que evitara las cuaternas. No se ha excluido que todas se cumplan.

## Por qué dos en el enunciado finito

Una sola ancla, aun poniéndola en primer lugar, no basta para el enunciado de órdenes finitos. En $0,\ldots,m-1$ tomar $t(0)=0$ y $t(x)=2^m-D(x)$ para $x>0$, donde D invierte las m cifras binarias de x, incluidos los ceros iniciales. En una terna aritmética no constante, la cifra binaria menos significativa en la que difieren los dos primeros términos es la misma en ambos extremos y opuesta en el centro. Por tanto D coloca al centro antes o después de los otros dos. Entre las etiquetas positivas tampoco t admite una terna en orden. Eso excluye cualquier cuaterna, pues sólo la primera de sus posiciones podría ser cero. Pero en la terna $0,y,2y$ se tiene $D(0)=0$, de modo que $D(y)>D(2y)$ y $t(y)<t(2y)$ siempre. [P195Single](../../lean/Erdos/P195Single.lean) verifica el ejemplo. No se afirma la existencia de una enumeración infinita con esa propiedad.

La [revisión independiente](../review-195-dos-anclas.md) comprobó la tabla y la reducción a las dos progresiones. El módulo [P195Paths](../../lean/Erdos/P195Paths.lean) verifica las opciones de los pasos por congruencias, la contigüidad de los intervalos y los numeradores de las cuatro medias. No incluye las estimaciones asintóticas ni el argumento de Fourier.
