# Árboles aleatorios de conflictos en un conjunto de Singer

## 1. Constante uniforme para prefijos grandes

Usamos la notación de [vecinos](vecinos.md), §1. Sea $A\subset[1,N]$ Sidon, de tamaño k. Para cierta constante $B>0.093$ probamos
$$
 \sqrt2 C_{A,N}\ \ge\ 1+\frac{B-o(1)}k\qquad(k\to\infty). \tag{1}
$$
Aquí se toma primero el límite inferior en M para cada prefijo fijo. El error posterior es uniforme en N y A. Como antes, se trata de una mejora sobre $(1-\log 2)/4$ en el término de primer orden. El argumento no prueba una ganancia uniforme separada de cero.

Fijemos $0<c<1$, $t=1-c/k$. Utilizamos [la ventana y las parejas de Lopez](https://github.com/Javilop/erdos-44-sidon-prefixes/blob/851fc085f8aba4652093a2e957993fea0d722a44/paper.pdf), pero **todas** las marcas serán exteriores. Esto deja un parámetro de traslación libre. Retenemos cada conflicto aunque se pudiera romper en el resultado de la suma. Contamos únicamente el coste de borrar sumandos.

## 2. Palabras con una letra única

Fijamos un generador g de $K^*/\mathbf F_q^*$, para q primo impar, $K=\mathbf F_{q^3}$, $L=q^2+q+1$ y $\ell(g)=1$. Usamos $W=\ker\operatorname{Tr}$, $D=u+\ell(\mathbf P W)$ y escribimos $u=-\ell(\beta)$. Para $a\in A$ la forma de la pareja es
$$
   (X,Y)\mapsto\operatorname{Tr}(XY/(\beta g^a)).
$$
Es singular si y solo si $\operatorname{Tr}(\beta g^a)=0$, pues el ortogonal de W para la traza ordinaria es la recta de escalares. En ese caso tiene rango uno. Al multiplicar la forma por la norma de $\beta$, sus entradas en una base fija de W son polinomios cuadráticos en las tres coordenadas de $\beta$, pues $\beta^q,\beta^{q^2}$ son lineales sobre $\mathbf F_q$. Multiplicar la matriz por la izquierda por el giro $(x,y)\mapsto(-y,x)$ da una matriz que representa $J_a$ cuando la forma es no singular y que conserva el rango siempre.

Sea R la acción de elevar a q en W. Para q suficientemente grande según A se puede elegir $\beta$ con todas las formas no singulares y tal que ninguna palabra de longitud acotada en las $J_a$ **con alguna letra usada una sola vez** represente $1,R,R^2$. En efecto, especializamos $\beta$ en el plano de singularidad de esa letra y fuera de los demás planos. Son distintos porque $g^{a-b}$ no es escalar si $0<|a-b|<L$, y no cubren ese plano por sus intersecciones si $q>k$. El producto de matrices entonces tiene rango uno y no es proporcional a ninguno de los tres operadores. Por tanto la condición de proporcionalidad para cada palabra y cada operador impone al menos una ecuación polinómica no idéntica de grado a lo sumo dos veces la longitud, con $O(q^2)$ soluciones a longitud fija. Basta evitar un número finito de ecuaciones y planos. Podemos hacer tender lentamente a infinito la longitud protegida al crecer q con k fijo.

Sea X uniforme en $\mathbf P W$. Si $T_i$ son palabras de longitudes acotadas y toda $T_i T_j^{-1}$ para $i\ne j$ admite escritura de longitud acotada con alguna letra única, las coordenadas $\phi(T_iX)/L$ se equidistribuyen conjuntamente cuando q crece para A fijo. En efecto la elección precedente garantiza órbitas distintas para las proyectividades, así que se aplica el argumento de (2) de vecinos. Basta escribir cada inverso en orden inverso, pues las letras son involuciones.

## 3. Distribución de componentes

Para el representante m en $[tL,(1+t)L)$ ponemos $z=k(m/L-t)\in[0,k)$. Un par de marca a se conecta cuando $m+n-a$ es otro representante, es decir, para $n=\phi(J_aX)$ con la elección indicada de representante, cuando
$$
 z+z'<c+ka/L .
$$
Se puede sustituir por $z+z'<c$ al coste de borrar $o(q)$ vértices para k fijo, por equidistribución de cada par. Los lazos y las coincidencias de vecinos de marcas distintas cuestan $O_k(1)$ extremos. Para cálculos de tamaños fijos se pueden ignorar asimismo los entornos de radio fijo de estos extremos, por grado acotado con k fijo.

Escogemos un vértice raíz uniforme **entre los activos**, esto es $z<c$. Su fracción tiende a $c/k$. En el doble límite, primero q y luego k, su componente en la gráfica de las aristas $z+z'<c$ tiene esta ley de árbol finito:

* El tipo de la raíz es uniforme en $[0,c]$.
* Independientemente para cada vértice de tipo z, los hijos son un proceso de Poisson de intensidad uno en $[0,c-z]$.

La descendencia está dominada por una de media $c<1$, de modo que el árbol es finito casi seguramente.

**Demostración de la convergencia.** Fijemos un árbol finito T con raíz, sin tipos y con v vértices distinguibles. Contemos inmersiones inyectivas con raíz fijada en la raíz aleatoria. Los colores de sus aristas son marcas de A, distintos en cada estrella. Fijada una coloración, las imágenes se obtienen aplicando palabras a la raíz. Si los $v-1$ colores son todos distintos, cualquier camino tiene una letra única y por §2 las coordenadas son conjuntamente uniformes e independientes en $[0,k)$ antes de condicionar la raíz. Dos vértices colisionan con probabilidad $o_q(1)$ para k fijo. Las condiciones de arista hacen activos todos los vértices.

Para impedir aristas adicionales, cada vértice tiene una casilla disponible por color no usado en su estrella. La casilla da una arista si la coordenada del vecino de ese color cumple la desigualdad. Puede dar un vecino ya listado, y puede suceder que dos casillas ofrezcan una misma arista. Basta que ninguna casilla dé arista. Usamos las cotas de Bonferroni para ese suceso, contando j casillas distintas ordenadas y dividiendo por $j!$. Se tratan como j hojas más, sin imponer que sus imágenes sean nuevas. Todo el árbol ampliado sigue estando correctamente coloreado en cada estrella.

Fijado j, sea $m=v-1+j$. Para los m colores distintos, hay $(k)_m$ elecciones de colores por cada lista de padres de las hojas añadidas. Por la equidistribución, cada arista a una de esas hojas aporta $(c-z_i)/k$ al condicionar los tipos de T. Tras sumar sobre los padres y tomar sucesivamente los límites, el término j sin signo vale
$$
 \frac1{c\,j!}\int_{[0,c]^v}
 \prod_{il\in E(T)}{\bf1}_{z_i+z_l<c}
 \left(\sum_{i=1}^v(c-z_i)\right)^j\,d\mathbf z . \tag{2}
$$
Aquí $(k)_m/k^m\to1$. Para $j=0$ y $v=1$ la integral normalizada vale uno.

**Colores repetidos.** Si hay $s<m$ colores, hay $O_{T,j}(k^s)$ asignaciones. Ordenamos las aristas añadiendo hijos nuevos al árbol formal, primero las de T y luego las hojas adicionales. Retenemos la raíz, cada primer hijo de un color nuevo y el hijo de la primera arista de color repetido. Estos $s+2$ vértices tienen coordenadas conjuntamente equidistribuidas. En efecto, desde cualquier hijo de color nuevo el camino a cada vértice anterior contiene ese color una sola vez. Para la primera repetición el camino o tiene una letra única o consistiría solo en dos letras iguales seguidas, prohibidas por la coloración en cada estrella. El producto de palabras que compara dos vértices se reduce a las letras del camino por cancelación del prefijo común de los recorridos. El §2 basta. Como todas las aristas exigidas fuerzan activas las imágenes, el coste probabilístico tras condicionar la raíz es a lo sumo $(c/k)^{s+1}+o_q(1)$. La suma desaparece al hacer crecer k. No se exige equidistribución de todas las palabras con repeticiones.

Al alternar (2) y dejar crecer el orden del truncamiento, la serie converge absolutamente a la integral con factor $\exp(-\sum_i(c-z_i))$. Dividir por los automorfismos de T que fijan la raíz da la probabilidad de que T sea exactamente la componente enraizada. Esta es la ley anunciada. En efecto para un padre de tipo z los h hijos ordenados al azar tienen densidad conjunta $e^{-(c-z)}/h!$ sobre su caja, incluyendo en esa densidad la probabilidad de que sean h. Las ordenaciones de hijos en T contribuyen el producto de los factoriales dividido por los automorfismos. Como las probabilidades de los árboles finitos suman uno en la ley límite, basta truncar a un número finito de ellos para controlar el resto, incluidos los ciclos. Todos los límites iterados de esta prueba pueden leerse como cotas superior e inferior sucesivas mediante Bonferroni. No se presupone la existencia de un límite exacto en q para ningún término con colores repetidos.

## 4. Borrar un recubrimiento mínimo por vértices

En un árbol finito T, el mensaje $m_{v\to w}$ vale uno cuando en el lado de v al cortar la arista vw todos los mensajes entrantes a v son cero. Vale cero en otro caso. Es la recursión que empieza en las hojas, cuyo mensaje es uno. Escribimos $b_v=1$ si v recibe al menos un uno de algún vecino, y cero en otro caso. El tamaño mínimo H de un conjunto de vértices que toca todas las aristas es
$$
 H(T)=\sum_v b_v-\sum_{vw\in E(T)}m_{v\to w}m_{w\to v}. \tag{3}
$$
En efecto, al enraizar T, cubrir un subárbol exigiendo la raíz cuesta uno más que la suma de costes libres de los hijos, y omitirla obliga a elegir todos los hijos. Por inducción el sobrecoste de exigir la raíz frente al óptimo libre es el mensaje al padre. Así el coste libre es la suma de costes libres de los hijos más el indicador de recibir un uno de algún hijo. Pasar a contar $b_v$ añade uno en cada extremo hijo de una arista con dos mensajes uno y solo allí.

Para una raíz uniforme de una componente, $H(T)/|T|$ se obtiene promediando $b_v-\frac12\sum_{w\sim v}m_{v\to w}m_{w\to v}$. Este valor local está entre cero y uno pues a lo sumo una arista incidente tiene ambos mensajes uno. Todos los vértices de una componente activa son activos. Podemos por tanto promediar esta regla en el árbol límite por §3. En las componentes con ciclos basta borrar todos los vértices y su coste medio tiende a cero.

En la ley límite, sea $p(z)$ la probabilidad de que ningún hijo mande un uno a la raíz de tipo z. Las ramas son independientes. El número de unos recibidos es Poisson de media $\lambda(z)=\int_0^{c-z}p(v)\,dv$, de modo que
$$
 p(z)=e^{-\lambda(z)},\qquad p'(z)=p(z)p(c-z).
$$
Una arista con mensajes uno en ambos sentidos existe en la raíz exactamente si recibe un único uno. Así el coste medio multiplicado por c es
$$
 D(c)=\int_0^c \left[1-p(z)+\tfrac12 p(z)\log p(z)\right]\,dz .
$$
Las identidades anteriores hacen continua y luego diferenciable a p. La suma $p(z)+p(c-z)$ es constante $1+a$, con $a=p(0)$ y $p(c)=1$. En consecuencia
$$
 \int_0^c p(z)\,dz=(1+a)c/2=-\log a,
 \qquad
 D(c)=c+\log a+\tfrac12\int_a^1\frac{\log u}{1+a-u}\,du.
$$

## 5. Valor numérico

Retiramos los extremos excepcionales y un recubrimiento de los restantes conflictos. Se hacen además los descartes finales de [vecinos §3](vecinos.md) y se elige otra vez el mayor primo con $(1+t)L\le M$. La fracción eliminada de todo el Singer para conflictos es a lo sumo $(D(c)+o(1))/k$ en el sentido sucesivo anterior. Por ello
$$
 \sqrt2 C_{A,N}\ge
 \frac{1-(D(c)+o(1))/k}{\sqrt{1-c/(2k)}}
 =1+\frac{c/4-D(c)+o(1)}k .
$$
Con $c=4\log2/3<1$ la única solución para a es $1/2$, por monotonía. El término de primer orden queda, cambiando $u=1-x/2$,
$$
 B=\frac12\int_0^1\frac{-\log(1-x/2)}{1+x}\,dx
 >\sum_{i=1}^{12}\sum_{j=0}^{12}
 \frac{1}{2^{i+j+2}i(i+j+1){i+j\choose i}}
 =\frac{231589126899498166133}{2490061388888250777600}>0.093.
$$
Se truncaron por abajo las series en $x/2$ y $(1-x)/2$ respectivamente y se integró $x^i(1-x)^j$. La cota vale para el peor prefijo de cada tamaño, con M y el umbral de los primos dependientes del prefijo.

### Comprobación y optimización

El [control finito](../../experiments/44/trees.py) reproduce la suma racional y contrasta (3) y su versión local contra todos los subconjuntos en los 18249 árboles etiquetados de uno a siete vértices.

En revisión, el agente de grafos observó que el valor elegido de c maximiza exactamente $c/4-D(c)$ en este método para $0<c<1$. Para $J(a)=\int_a^1\log u/(1+a-u)\,du$, derivando y luego integrando por partes,
$$
 J'(a)=\int_a^1\frac{du}{u(1+a-u)}=-\frac{2\log a}{1+a}=c.
$$
Por tanto
$$
 (c/4-D(c))'=-3/4-(1/a+c/2)a'=(2a-1)/4.
$$
Como a decrece y pasa por $1/2$ al tomar $c=4\log 2/3$, el máximo es el empleado. Esto no optimiza sobre construcciones diferentes ni sobre la posibilidad de borrar resultados de las sumas.
