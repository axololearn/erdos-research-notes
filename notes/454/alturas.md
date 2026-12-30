# Densidad nula de los buenos primos de Selfridge

30 de diciembre de 2026 UTC. Candidata para la segunda parte de la pregunta 5.1 de [McNew](https://www.nathanmcnew.com/Convex.pdf#page=14). Usamos [planos](planos.md) §§1–3. La distinción con §4 es que aquí se permiten tres primos en progresión, aunque su término central sea bueno. La idea de separar niveles por Fourier y de pagar las subdivisiones por entropía se desarrolló conjuntamente en la revisión de la primera parte. Se emplea aquí el orden de las variables sugerido en esa revisión para evitar pérdidas dependientes del rango.

## 1. Una familia de equidistancias prohibidas

Sea $G=\mathbb Z/P\mathbb Z$ con P primo impar. En una fracción al menos $\sigma>0$ de las posiciones de G hay una etiqueta en $\{1,\ldots,K\}$, las demás se consideran huecos. Se prohíbe cualquier terna $x+z=2y$ de posiciones etiquetadas en la que la etiqueta de y sea **estrictamente mayor que ambas** etiquetas de x y de z.

Sea $M\ge\max(2,\log(K+1))$ suficientemente grande en función de $\sigma$. Demostraremos que alguna etiqueta tiene densidad $\gg_\sigma1$ en una traslación de un conjunto de Bohr B regular, de rango $O_\sigma(M)$ y logaritmo del inverso del radio $O_\sigma(M\log M)$. Las constantes no dependen de P ni de cómo se ordenen los niveles. La regularidad que usaremos se especifica enseguida.

Para un conjunto $\Gamma$ de d frecuencias de G y $0<r\le1/8$ escribimos
$$
 B(\Gamma,r)=\{h:\|\gamma h/P\|_{\mathbb R/\mathbb Z}\le r
                      \ \text{para toda }\gamma\in\Gamma\}.
$$
Poner $\epsilon=M^{-4}$ y $\eta=M^{-8}$. Llamamos regular al radio r si
$$
 |B(\Gamma,(1+\eta)r)|\le (1+\epsilon)|B(\Gamma,(1-\eta)r)|.
$$
Para $d\le M^2$ podemos escoger un radio regular entre u y $2u$ siempre que $2u\le1/8$. En efecto, la cardinalidad a radio $3u$ está acotada por $13^d$ veces la cardinalidad a radio $u/2$ por partición de $[-3u,3u]^d$ y resta de un representante en cada caja. Si no hubiera tal radio, tomando $\gg 1/\eta$ radios con ventanas disjuntas en ese tramo, el logaritmo de la razón aumentaría en $\gg\epsilon/\eta\gg M^2$. Para B regular la distribución uniforme sobre B cambia en variación total $O(\epsilon)$ al trasladarla por cualquier elemento de $B(\Gamma,\eta r)$.

Usaremos traslaciones de conjuntos regulares y al pasar de B a una escala interior D conservaremos las frecuencias y elegiremos radio regular entre $\eta r/100$ y $\eta r/50$. En la escala interior se permite agregar una frecuencia antes de elegir el radio. También $2\cdot D=\{2h:h\in D\}$ es regular, con frecuencias multiplicadas por el inverso de dos en G. Los desplazamientos de $2\cdot D$ siguen cambiando la ley en B en $O(\epsilon)$.

## 2. Detección en una escala interior

Partir de una traslación de B regular y moverla al origen trasladando las etiquetas. Los colores permanecen definidos en **todo** G. Supongamos que la masa de posiciones etiquetadas en B es al menos $\sigma/2$ y que ninguna etiqueta tiene masa $\sigma/8$ allí. Cortar los niveles en dos grupos, los inferiores L y los superiores H, cada uno con masa al menos $\sigma/8$ en B, deteniéndose cuando se llega por primera vez a esa masa abajo. Usamos también L y H para los indicadores de las dos familias en G. Escribir $\alpha,\beta$ para sus medias en B.

Elegir una escala interior D de B y otra E de D, sin añadir frecuencias. Tomar t uniforme en B, h en D y u en E, independientes. Siempre vale
$$
             H(t+u)L(t+h)L(t+2u-h)=0.                         \tag{1}
$$
Al reemplazar H por $\beta$, la media del producto se convierte en
$$
     \beta\,\mathbb E_{x\in B} L(x)\,\mathbb E_{h\in D} L(x-2h)
                  +O(\epsilon).                             \tag{2}
$$
Aquí las medias se anidan, con x fijo en la interior. En efecto para h fijo poner $x=t+h$, con error $O(\epsilon)$ al volver a B, y para x,u fijos absorber u en h por la regularidad de D.

Si $\mathbb E_{x\in B}|\mathbb E_{h\in D}L(x-2h)-\alpha|\ge\alpha^2/2$, ya tenemos una familia aleatoria de sucesores, $x+2\cdot D$, en que la densidad de L se aparta de su media en una cantidad media $\gg_\sigma1$. La mezcla de sus uniformes dista $O(\epsilon)$ de la uniforme en B.

En otro caso (2) es $\gg_\sigma1$. Para una fracción $\gg_\sigma1$ de los t se tiene, con $g_t(u)=H(t+u)-\beta$,
$$
 \left|\sum_{u\in E,h\in D}g_t(u)L(t+h)L(t+2u-h)\right|
                     \gg_\sigma |E||D| .
$$
Escribir $D^+=B(\Gamma,(1+\eta)r_D)$ con $r_D$ radio de D. Como $2u-h\in D^+$, se evalúa en $2u$ la convolución sin normalizar de $L(t+\cdot)1_D$ y $L(t+\cdot)1_{D^+}$. Por inversión de Fourier y Cauchy–Schwarz con Parseval se acota el miembro izquierdo por
$$
 \sqrt{|D||D^+|}\max_\xi
               \left|\sum_{u\in E}g_t(u)e^{2\pi i \xi u/P}\right|.
$$
Así, para cada t de esa fracción hay una frecuencia $\xi(t)$ con correlación normalizada $\gg_\sigma1$.

Para todos los t, tomar una escala interior $C_t$ de E añadiendo esa frecuencia, arbitraria si no se dio el caso. El sucesor escogido es $t+u+C_t$ con t y u como al principio. Su uniforme promediada sigue a distancia $O(\epsilon)$ de la de B por regularidad de E y B, ya que $C_t$ no depende de u. Para cada t con correlación grande, al sustituir $g_t(u)$ por su media en $u+C_t$ en esa correlación se pierde $O(\epsilon+\eta)$. Basta trasladar la suma en E por cada elemento de $C_t$ y usar que la fase cambia en $O(\eta)$. Así la densidad de H del sucesor dista de $\beta$ en media absoluta $\gg_\sigma1$, incluso tras promediar en t.

## 3. Coste de todas las subdivisiones

Usar la ley p de las etiquetas, con los huecos como símbolo cero, y el potencial
$$
  \Phi(p)=\frac{4M}{\sigma}(1-p_0)+
     \sum_{i=0}^K (p_i+b)\log(p_i+b),\qquad b=1/(K+1).
$$
La suma está entre $-2M$ y $2\log2$ por convexidad y la masa dos. El potencial es $O_\sigma(M)$-Lipschitz en norma uno. Iniciar en todo G, esto es, con lista vacía y radio $1/8$. El valor inicial es al menos $2M$ y, de hecho, al menos $2M+2\log2$ por Jensen. Por tanto mientras no disminuya seguirá habiendo masa etiquetada al menos $\sigma/2$.

El potencial gana $\gg_\sigma1$ en esperanza con los sucesores de §2. En efecto, si q es la ley en el sucesor, entonces $\|\mathbb E q-p\|_1=O(\epsilon)$. A lo largo del segmento de p a q la segunda derivada en el parámetro real s es
$$
       \sum_i\frac{(q_i-p_i)^2}{(1-s)p_i+s q_i+b}
                   \ \ge\ \frac12\|q-p\|_1^2
$$
por Cauchy. Al integrar y promediar, el término lineal cuesta $O_\sigma(M\epsilon)$ y la ganancia es por lo menos $(\mathbb E\|q-p\|_1)^2/4$, que basta por §2.

Tomar en cada paso un sucesor que gane al menos esa constante neta. Antes de $O_\sigma(M)$ pasos ha de aparecer la etiqueta prometida, pues $\Phi\le4M/\sigma+2\log2$. Cada paso aumenta el rango a lo sumo en uno y cuesta $O(\log M)$ en el logaritmo del radio inverso. Esto justifica también $d\le M^2$ en todas las selecciones.

## 4. Obtención de las etiquetas

Un primo $p_n$ es bueno si $p_n^2>p_{n-i}p_{n+i}$ para $1\le i<n$. Si hubiera densidad superior positiva entre los primos, para cierto $\alpha>0$ habría al menos $2\alpha N$ buenos en $N\le n<2N$ para infinitos N, por suma diádica. Quitar todos los centros donde $p_{n+L_J}-p_{n-L_J}\ge N^{1/3}$ con $L_J$ de [planos §3](planos.md), $L_J=N^{o(1)}$. Por suma de brechas se pierden $O(L_J N^{2/3}\log N)=o(N)$ índices. En los restantes, para $h\le L_J$,
$$
       p_n(p_{n+h}+p_{n-h}-2p_n)
                <(p_{n+h}-p_n)(p_n-p_{n-h})\le N^{2/3}.
$$
Por integridad vale (4) de planos para $u_n=-p_n$ a esos saltos. Sólo se usan tales saltos.

Aplicar planos §§1–3 con $C=1$ y dos precisiones. Al seleccionar la celda de longitud RS exigir en las subceldas activas $d_{j-1}\ge\alpha/4$, pues el coste en masa donde $d_j\ge\alpha/2$ y falla esto es a lo sumo $16/(\alpha^2J)$. Y en el último nivel de §2 excluir, antes de elegir la rama, los intervalos I donde la oscilación original en las $S|I|$ posiciones es mayor que $100 E |I|$, con $E=S\log^3 N$. Para esto exigir **variación** del padre a lo sumo RE al elegirlo en §3. La misma estimación de masa sirve y los intervalos excluidos ocupan a lo sumo $1/100$, compatible con las pérdidas de §2.

Queda un intervalo de T índices originales, con $T=S|I|\ge SR^{.15}$. En él hay $\gg_\alpha T$ centros seleccionados, tomando **todos** los de las subceldas activas dentro de I. Para ellos se tiene en coordenadas locales $1\le x\le T$, con n el índice correspondiente,
$$
                  |-p_n-ax-b'|\ll E .                          \tag{3}
$$
En efecto, la pendiente por subcelda de planos (3) es $O(E)$ por la separación de dos subceldas activas en $\gg |I|$ posiciones y por la cota de oscilación del último nivel. Pasar de la coordenada de subcelda a la del índice dividiendo la pendiente por S cuesta $O(E)$, y la oscilación en cada subcelda activa es $\le E$. En particular $|a|\ll\log^3N$, y $|a|\ge1/2$ para N grande porque dos índices a distancia $\gg_\alpha T$ tienen primos a distancia al menos esa y $E=o(T)$.

Elegir $P$ primo entre $4T$ y $8T$. Etiquetar las x elegidas en G por el piso de $-p_n-ax-b'$, trasladando las etiquetas por una constante entera para colocarlas en $[1,K]$, $K=O(E+1)$. Dejar todo lo demás sin marcar. La condición de §1 vale porque las progresiones se leen sin reducción y el residuo antes del piso en el centro no supera el promedio de los de los extremos. Hay densidad $\sigma\gg_\alpha1$. Tomar
$$
                  M=(\log T)^{1/30}.
$$
Para N grande $M\ge\log(K+1)$ por $\beta_{j-1}=\beta_j/100$ y $T\ge SR^{.15}$ con J fijo.

## 5. Criba de la última progresión

Por §§1–3 obtenemos una traslación de B regular de rango $d\ll_\alpha M$, radio $r\ge\exp(-O_\alpha(M\log M))$ y con una etiqueta de densidad $\ge\sigma/8$. Tomar
$$
                 L=\lceil\exp((\log T)^{1/4})\rceil.
$$
Por aproximación simultánea de Dirichlet a las frecuencias $\gamma/P$ y a la pendiente a hay
$$
       1\le q\le\lceil 100L/(\eta r)\rceil^{d+1}=T^{o(1)}
$$
tal que $\|q\gamma/P\|,\|qa\|\le\eta r/(100 L)$ para todas las frecuencias. Podemos multiplicar q por dos, ajustando el límite superior por ese factor, para que el entero w más cercano a qa sea no nulo. Así $Lq=o(T)$, $L|qa-w|<1/10$ y $|w|\le T$ para N grande por $\log\log N=o(\log T)$.

Promediar la indicadora de esa etiqueta en las progresiones $z+tq$, $1\le t\le L$, con z uniforme en la traslación de B. Cada desplazamiento está en el margen de regularidad, por lo que hay alguna progresión con $\gg_\alpha L$ posiciones de la etiqueta. Entre esas posiciones no hay salto de módulo, pues todas se ubican en $[1,T]$, $P>4T$ y $Lq=o(T)$. Así con una única elección de representante entero de z, todas las abscisas marcadas se escriben $x=z+tq$ como igualdad entera.

En esas posiciones los enteros $p_n+tw$ están en un intervalo de longitud menor que dos por el error de aproximación y la coincidencia de etiqueta. Por tanto para un mismo entero c hay $\gg_\alpha L$ valores de t con $c-tw$ primo mayor que N.

Esto es imposible por una criba elemental. Tomar los primos $\ell$ entre $(\log T)^2$ y $L^{1/4}$ que no dividan w. La suma A de sus inversos tiende a infinito por Mertens, pues $\log L=(1+o(1))(\log T)^{1/4}$ y los divisores omitidos pierden $O(\log T/(\log T)^2)$ por $0<|w|\le T$. Cada primo elimina una clase de t. En $[1,L]$ el número de clases eliminatorias que contienen un t uniforme tiene media $A+O(L^{-3/4})$ y varianza $O(A+1)$, pues las parejas de primos distintos tienen error $O(1/L)$ por el teorema chino. Sólo $o(L)$ valores evitan todas las clases. Como $L^{1/4}<N$, queda la contradicción.

Por tanto $G(x)=o(\pi(x))$ en la notación de McNew. Esto y planos responden a ambas partes de la pregunta 5.1, a reserva de verificación. No dan un equivalente asintótico ni resuelven el problema 454.
