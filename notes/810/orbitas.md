# La energía de un emparejamiento en un soporte de traslaciones

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 810](fuentes.md). El [resumen de Gyárfás, Sárközy y Wagner](https://eurekamag.com/research/102/778/102778796.php) menciona coloraciones invariantes por traslación en el problema **perfecto**, con un argumento por emparejamientos inducidos. Aquí se impone una condición local a un solo color de un soporte dado por un grupo. Se estudia, en particular, el caso en que la traslación de celdas permuta los colores regularmente y hay tantos colores como vértices en cada lado. No se afirma haber consultado todas las definiciones del artículo.

## Enunciado

Sea G un grupo finito de orden n. Las filas y columnas están indexadas por G. Se ocupa $(u,v)$ si $u^{-1}v\in D$ para cierto conjunto $D\subset G$. Fijar $D_0\subset D$ y para cada $d\in D_0$ tomar una celda $(x_d,x_d d)$, donde $x_d\in G$. Exigir que para todo par de índices distintos d y e no estén ocupadas ambas cruzadas. Es decir,
$$
                x_d^{-1}x_e e\notin D
                 \quad\text{o bien}\quad
                x_e^{-1}x_d d\notin D .                                  \tag{1}
$$
Esto fuerza filas y columnas diferentes y se cumple para cualquier subconjunto de un color que sea emparejamiento con todas sus diferencias distintas en una matriz con los rectángulos llenos multicolores.

**Teorema.** Para $P=\{(d,x_d):d\in D_0\}\subset G\times G$ se tiene, uniformemente en el grupo y las elecciones,
$$
                 E(P)=|\{(a,b,c,d)\in P^4:a^{-1}b=c^{-1}d\}|=o(n^3).      \tag{2}
$$
Aquí $P^4$ en el conteo significa cuatro elecciones independientes. Las potencias de conjuntos en el resto de la prueba son conjuntos producto. El grupo puede ser no conmutativo.

Para $D_0=D$ esta es una condición necesaria para la construcción por una sola órbita de colores. Trasladar simultáneamente a izquierda las celdas elegidas por cada $g\in G$, con color g. Cada celda del soporte aparece exactamente una vez porque d distingue las órbitas de celdas. En cada color (1) evita todas las repeticiones en rectángulos. Recíprocamente una coloración propia con esa acción regular en los colores tiene exactamente un representante de cada d en el color identidad.

En particular, si una construcción así tuviera densidad positiva, el conjunto $P^{-1}P$ tendría tamaño superlineal por Cauchy–Schwarz. No podría haber una parte lineal de P contenida en una traslación de un subgrupo de tamaño $O(n)$, ni siquiera de un grupo aproximado con constante acotada y tamaño $O(n)$. La estimación de energía no excluye todos los conjuntos con n elementos en un grupo de orden $n^2$.

## 1. Un grupo aproximado y sus fibras verticales

Supongamos por contradicción $E(P)\ge\epsilon n^3$ a lo largo de una sucesión de órdenes tendentes a infinito. En particular $|P|\ge\epsilon^{1/3}n$ porque tres entradas determinan la cuarta. Aplicar el [teorema 5.4 de Tao, de (i) a (iv)](https://arxiv.org/pdf/math/0601431#page=17) en $G\times G$ con medida de conteo y conjuntos $P^{-1},P$. Se obtiene $H\subset P$, $|H|\ge\delta n$, contenido en una traslación a izquierda $gQ$ de un grupo aproximado simétrico Q de tamaño $O_\epsilon(n)$ y constante $O_\epsilon(1)$. En efecto, para el segundo conjunto se obtiene directamente una traslación a derecha $Qy$, que se escribe $y(y^{-1}Qy)$ y la conjugación conserva las cotas. En adelante todas las constantes pueden depender de $\epsilon$.

Poner $S=H^{-1}H$ y $\pi(u,v)=u$. Se tiene $S\subset Q^2$, así que $|HS^k|=O_k(n)$ para cada k fijo por la propiedad de grupo aproximado. La proyección $\pi$ es inyectiva en H. Para cada $h\in G$ la multiplicación
$$
                       H\times(S^k\cap\pi^{-1}(h))\longrightarrow HS^k
$$
es inyectiva. La primera coordenada recupera el elemento de H al cancelar h por la derecha y después se recupera el segundo factor. Así **cada fibra de $S^k$ tiene tamaño a lo sumo $C_k$**, una constante independiente de n.

## 2. Un cubo de elementos que conmutan

Para cada m fijo probaremos que existen $(h_i,s_i)\in S^2$, $1\le i\le m$, que conmutan dos a dos, tales que todos sus productos de subcolecciones pertenecen a $S^2$ y tienen primeras coordenadas distintas.

Primero, G contiene un subgrupo abeliano A de tamaño tendente a infinito. Si todos tuvieran tamaño a lo sumo M, sólo podrían dividir n primos hasta M por el teorema de Cauchy. En cada subgrupo de Sylow T tomar un subgrupo normal abeliano B maximal entre los de ese tipo. Su centralizador en T es B. Si fuese mayor, su imagen no trivial en $T/B$ sería normal y cortaría al centro no trivialmente, por la ecuación de clases de un grupo de orden potencia de primo. Un representante en el centralizador de un elemento de ese corte distinto del neutro generaría junto con B un subgrupo normal abeliano mayor. Por tanto $T/B$ se inyecta en los automorfismos de B, lo que acota $|T|\le M M!$ y por ello n.

Escoger dentro de H un conjunto U proyectado sobre una única clase $zA$ con $|U|\ge\delta |A|$, por promedio. Se pueden formar, para cualquier largo fijo R, elementos $g_1,\ldots,g_R$ de S con proyecciones en A y un $u\in U$ tales que
$$
                         u g_1^{e_1}\cdots g_R^{e_R}\in U
                          \qquad(e_i\in\{0,1\})
$$
y con las $2^R$ primeras coordenadas distintas. He aquí la construcción de derecha a izquierda. Sea V el conjunto actual de bases, inicialmente U. Si $|V|\ge\eta |A|$, sus $|V|^2$ diferencias ordenadas pertenecen a S con proyección en A y hay a lo sumo $C_1|A|$ valores posibles. Excluir las proyecciones h para las que se solapen la lista de productos proyectados ya construida y esa misma lista multiplicada por h. Son a lo sumo $4^R$ valores y cada uno participa en a lo sumo $|V|$ parejas por la inyectividad. Para $|A|$ grande, alguna diferencia g restante se realiza en al menos $\eta^2|A|/(2C_1)$ parejas. Sustituir V por $\{v\in V:vg\in V\}$ y anteponer g a la lista. La densidad en A sigue acotada inferiormente por una constante para el número fijo de pasos. Al final elegir cualquier base superviviente u. En particular todos los productos ordenados sin la base pertenecen a S.

Colorear cada pareja $i<j$ por
$$
                             g_j^{-1}g_i^{-1}g_jg_i .
$$
Hay a lo sumo $C_4$ colores, pues las proyecciones conmutan y estos elementos están en $S^4$. Por el teorema finito de Ramsey para parejas, con R suficientemente grande quedan $2m$ índices, en su orden, de un mismo color t. Omitir los demás y renombrar los elegidos. Escribir $b_i=g_{2i-1}$, $c_i=g_{2i}$ y $w_i=c_i b_i^{-1}$. Para cualquier elemento anterior g de la sublista, anterior a ambos, se tiene $g^{-1}c_i g=c_i t$ y $g^{-1}b_i g=b_i t$. Por tanto g conmuta con $w_i$. En particular los $w_i$ conmutan dos a dos.

En el producto $b_1\cdots b_m$ sustituir $b_i$ por $c_i=w_i b_i$ para $i\in I$. Moviendo esos $w_i$ a la izquierda se obtiene $(\prod_{i\in I}w_i)b_1\cdots b_m$. Tanto el producto original como el modificado pertenecen a S y las proyecciones de los modificados son distintas para distintos I. Al dividir a la derecha por el producto original obtenemos la conclusión con $w_i=(h_i,s_i)$.

## 3. Cuatro palabras

Fijar m suficientemente grande según $\delta,C_5$ para el [teorema de Hales–Jewett de densidad](https://arxiv.org/abs/0910.3926) con cuatro letras y densidad $\delta/C_5$. Usar el alfabeto de pares
$$
                         (0,0),\ (1,0),\ (0,-1),\ (1,1).
$$
Para una palabra $(\alpha,\beta)$ de longitud m poner $h_\alpha=\prod_i h_i^{\alpha_i}$ y $s_\beta=\prod_i s_i^{\beta_i}$, con exponentes negativos interpretados en el grupo. Elegir $z\in G$ tal que al menos una fracción $\delta$ de las palabras cumpla
$$
                         d=s_\beta z h_\alpha\in\pi(H).
$$
Existe por promedio en z, incluso si distintas palabras dan el mismo elemento. Para estas palabras escribir x(d) por la segunda coordenada en H.

Para cada $\beta$ que aparezca entre ellas elegir como referencia una $\alpha^0$ admitida con ese mismo $\beta$, y poner $d_0=s_\beta z h_{\alpha^0}$. Colorear la palabra por
$$
                       x(d_0)^{-1}x(d)s_\alpha^{-1}s_{\alpha^0} .
$$
La pareja con primera coordenada neutra y segunda coordenada ese color pertenece a $S^5$. En efecto se obtiene multiplicando la diferencia en H por el inverso del producto de los $w_i$ marcado por $\alpha$, y después por el marcado por $\alpha^0$. Sus primeras coordenadas se cancelan y ambos productos están en $S^2$. Hay por tanto a lo sumo $C_5$ colores.

Una clase de densidad al menos $\delta/C_5$ contiene una línea combinatoria. Sea I su conjunto no vacío de posiciones variables y escribir $h=\prod_{i\in I}h_i$, $s=\prod_{i\in I}s_i$. En particular $h\ne1$. Las cuatro palabras dan, en el orden del alfabeto, elementos
$$
                           d,\quad e=dh,\quad s^{-1}d,\quad s e
$$
de $\pi(H)\subset D$. Las dos primeras palabras tienen el mismo vector $\beta$ y por ello la misma referencia. Por igualdad de colores $x(e)=x(d)s$. Las dos últimas palabras dicen exactamente que ambas cruzadas están ocupadas para d y e, contradiciendo (1). Esto prueba (2).
