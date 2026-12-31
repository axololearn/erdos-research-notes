# Huecos acotados y ventanas de longitud creciente

31 de diciembre UTC. [Antecedentes](nuevo.md), [primera construcción](escalas.md).

## 1. Resultado

Para cada $a>0$ fijo hay una sucesión infinita estrictamente creciente A de enteros positivos, con distancia acotada entre términos consecutivos, tal que para cada $y\in A$ ninguna suma de k términos consecutivos anteriores es y si
$$
                          2\le k\le(\log y)^a.                    \tag{1}
$$
Todos los logaritmos sin base indicada son naturales. La cota de los huecos puede depender de a. Es uniforme para todas las familias finitas de longitudes, tomando por ejemplo $a=1$ y empezando suficientemente tarde.

Esta propiedad es más fuerte que la barrera para densidad logarítmica. La densidad natural inferior es positiva, incluso en intervalos trasladados de longitud tendente a infinito. No se obtiene una sola lista para todo a, ni se excluyen todas las longitudes.

## 2. Una escala en cada intervalo prescrito

Para X suficientemente grande poner $K=\lfloor(\log X)^{1/11}\rfloor$, $\ell=\lfloor\log_2 K\rfloor$. Hay D real en $[.99X,X]$ con
$$
             \|D\log p\|_{\mathbb R/\mathbb Z}<K^{-3}
                      \qquad(p\le K\ \text{primo}).              \tag{2}
$$
En efecto, promediar allí
$$
                 F(u)=\prod_{p\le K}\cos^{2n}(\pi u\log p),
                       \qquad n=K^8 .
$$
Los coeficientes de Fourier son no negativos de suma uno. El término constante es al menos $(2n+1)^{-K}$ por la mayor masa binomial. Cualquier frecuencia no nula en ciclos es $\log(r/s)$ con r,s enteros positivos a lo sumo $K^{nK}$, así que en módulo es al menos $K^{-nK}$ por el teorema del valor medio. Su exponencial tiene media $O(K^{nK}/X)$ en valor absoluto. Como $\log X\ge K^{11}$, el error total es menor que la mitad de la cota del término constante. Donde falla (2), $F(u)\le\exp(-4n/K^6)$ por $|\sin(\pi v)|\ge2\|v\|$, menos que esa media para K grande. Esto prueba (2).

## 3. Parámetros y cortes

Fijar $m=\lceil11a\rceil+3$, $s=2m+10$. Usaremos s tipos numerados cíclicamente. Elegir s primos impares distintos $p_c$ y $Q=2\prod_c p_c$. Cada tipo c tiene un residuo $u_c$ módulo Q, cero módulo dos y módulo $p_c$, uno módulo los demás primos. Una suma de términos de tipo c no puede ser un término de otro tipo.

El primer término de A será un separador impar W suficientemente grande dependiendo de a y Q. Las rachas se numeran sucesivamente y se les asignan los s tipos en orden cíclico. Cada racha empieza en el último separador W ya colocado. Poner $X=W/(130Q)$ y elegir $K,\ell,D$ según §2. Tomar
$$
 B_j=2^jD,\quad 0\le j\le\ell,\qquad W_0=W.
$$
Para $1\le j\le\ell$ el nuevo separador $W_j$ será un impar en la banda
$$
        130-20j/\ell\ \le\ \frac{W_j}{QB_j}\
                       \le\ 130-20j/\ell+1/\ell.                 \tag{3}
$$
La razón inicial está entre 130 y $130/.99$. Las razones son estrictamente decrecientes, de modo que
$$
                      1.5W_j < W_{j+1}<2W_j .
$$
El último impar $W_\ell$ sirve de comienzo de la racha siguiente sin duplicarse. La razón entre final e inicio de cada racha es entre $K/3$ y K para X grande.

## 4. Términos entre dos separadores

Para $0\le j<\ell$ poner $B=B_j$ y considerar en su orden los centros
$$
       x_i=100QB\exp((i+1/2)/B),\qquad i\in\mathbb Z,\qquad
                      W_j+2Q < x_i < W_{j+1}-2Q .
$$
Los índices forman un intervalo. Para cada t desde cero hasta el número de centros, redondear la suma de los t primeros al entero más próximo en la clase $tu_c$ módulo Q, desempatando siempre por abajo. Tomar como términos ordinarios las diferencias sucesivas de estas sumas redondeadas, y luego el separador $W_{j+1}$. Cada término tiene el residuo del tipo de la racha. Cada suma consecutiva entera dentro del bloque, incluso un término, difiere de la correspondiente suma de centros en a lo sumo Q.

En el intervalo de centros incluyendo un paso por cada lado, la diferencia entre centros consecutivos está entre $90Q$ y $300Q$ para B grande, por el valor de la derivada. Hay $\gg B$ centros y la distancia a los separadores de los dos términos más próximos es a lo sumo $304Q$ en ambos extremos. Por tanto los términos son crecientes y todo hueco es a lo sumo $304Q$.

Al elegir $W_{j+1}$ evitar todas las sumas **impares** anteriores de longitudes entre dos y $K^m$. Para comprobar que se puede hacer, prolongar provisoriamente el bloque ordinario hasta el extremo superior de (3) para ese separador. La lista previa a cualquier elección real coincide con un prefijo de la provisional, porque el redondeo hasta cada centro sólo depende de sus predecesores y de él mismo. Una suma impar en la provisional usa algún impar ya fijado. Hay $O(\log W_{j+1})=O(\log X)$ impares previos por el crecimiento de factor $1.5$ y $W_{j+1}\le KW$. Cada uno interviene en $O(K^{2m})$ ventanas. Quedan impares disponibles pues la banda tiene longitud al menos $.99Q X/\ell$. Se procede de izquierda a derecha. Puesto que $(\log(KW))^a<K^m$ para X grande, esto cubre (1) con objetivo impar. El primer término no requiere ninguna prueba.

## 5. Un objetivo ordinario sólo puede venir de su racha

Fijar un término ordinario y, y usar W, X, K de su racha. En una suma con (1) el último sumando sería al menos $W/K^m$. Todas las rachas que cortan $[W/K^m,KW]$ tienen comienzo U con $\log U=(1+o(1))\log W$ uniformemente. En efecto $U\le KW$ y su extremo final es a lo sumo $U(\log U)^{1/11}$, que debe alcanzar $W/K^m$. Sus parámetros de §2 son por tanto $(1+o(1))K$, y cada racha completa aumenta el separador por un factor al menos $K^{1/2}$.

Por consiguiente, entre la racha del último sumando y la de y no puede haber $s-1$ rachas completas intermedias, pues $K^{(s-1)/2}>K^{m+1}$. Si el último sumando es un separador se le asigna a la racha de la izquierda, salvo el primero de toda la lista. Las rachas distintas entre las consideradas tienen tipos distintos.

Si en la suma hubiera al menos dos separadores, entre los dos últimos habría un bloque ordinario entero. Su extremo derecho es el último separador de la suma, y es al menos la mitad del último sumando por las razones entre separadores. Ese bloque tiene $\gg W/(Q K^m)>K^m$ términos por §4, imposible. Tampoco puede haber exactamente un separador por paridad. Por tanto todos los sumandos son ordinarios de un mismo bloque y el residuo módulo el primo de su tipo obliga a que y esté en la misma racha.

## 6. Cálculo dentro de la racha

Sean B el parámetro del bloque de sumandos y $B'$ el del objetivo. El doble de cada sumando supera el separador final de su bloque, de donde $B'=2^hB$ con $h\ge1$. Por las razones en (3) y la inicial,
$$
                 k<3B'/B\le 3K/2 .
$$
De hecho $k<K$, pues $k\le y/W_j < W_\ell/W_0\le K$ para el bloque j de los sumandos. Poner $L(x)=B'\log(x/(100QB'))$. El número $L(y)$ está a distancia menor de $1/20$ de un semientero $i'+1/2$ por el redondeo y la cota de derivada $B'/x$.

Si i es el primer índice de la ventana, su suma de centros difiere de
$$
                  z=100kQB\exp((i+k/2)/B)
$$
en $O(Q k^3/B)=o(Q)$, por Taylor alrededor del índice central y cancelación de los términos de primer orden. Por tanto $|y-z|\le Q+o(Q)$ y $|L(y)-L(z)|<1/20$. Pero
$$
                  L(z)=2^h(i+k/2)+B'\log(k/2^h).
$$
El primer término es entero, y el segundo dista de un entero a lo sumo $2^\ell(\log_2 k+h)/K^3=o(1)$ por (2). Esto descarta la igualdad y termina la prueba.

## 7. Hueco de 680 para el logaritmo natural

Para $a=1$ se puede exigir que las diferencias consecutivas sean **a lo sumo 680**, incluido todo paso entre rachas. En general basta una cota $O((1+a)^2\log(2+a))$ con constante absoluta. Detallamos las modificaciones a §§2–6.

### 7.1. Cuatro tipos bastan

Podemos tomar $K=\lfloor(\log X)^{3/8}\rfloor$ a cambio de reemplazar el lado derecho de (2) por $O(K^{-11/10})$. Esa precisión sigue bastando en §6, pues se multiplica a lo sumo por $2K\log_2 K$.

En efecto, poner $M=\lceil K^{8/5}\rceil$ y
$$
 Z(v)=\frac1M\sum_{j=0}^{M-1} e^{2\pi i j v},\qquad
 F(u)=\prod_{p\le K}|Z(u\log p)|^4 .
$$
De nuevo los coeficientes son no negativos de suma uno. Las constantes de $|Z|^2$ y $|Z|^4$ son respectivamente $1/M$ y $c\ge1/(2M)$, la segunda por Cauchy sobre las probabilidades de las $2M-1$ sumas. En el producto de §2 con estos factores la única forma de tener frecuencia cero es tomar los términos constantes de todos, por factorización única. La cota de error al promediar sobre $[.99X,X]$ es $O(K^{2MK}/X)$ por el cálculo de §2. Esto vale también al reducir uno de los exponentes de cuatro a dos. Como $K^{13/5}\log K=o(K^{8/3})$, el error es $o(c^{\pi(K)})$ en todos los casos.

Ahora $\|v\|^2 |Z(v)|^4\le |Z(v)|^2/(4M^2)$ por la suma geométrica. Bajo la probabilidad proporcional a F en el intervalo, la esperanza de $\sum_{p\le K}\|u\log p\|^2$ es por tanto $O(K/M^2)$, pues cada producto modificado tiene media a lo sumo tres veces la media inicial. Algún D da la precisión simultánea requerida.

Usar $s=2+\lfloor 8a/3\rfloor$ tipos. Para la paridad, el número de candidatos impares y las cotas polinómicas se puede conservar el mismo m que en §3. Para separar tipos basta observar que entre las rachas del último sumando y de y no caben $s-1$ rachas completas. De caberlas, el cociente entre y y ese sumando sería $\gg_a K^{s-1}$ porque todas las rachas implicadas tienen parámetros $(1+o(1))K$. Pero $k\le(\log y)^a\ll_a K^{8a/3}$ y $s-1>8a/3$.

### 7.2. Redondeo con varias clases permitidas

Basta que cada tipo c tenga un conjunto periódico $R_c$ de enteros pares, con huecos de tamaño a lo sumo G, contenidos en los múltiplos de un número $d_c$ y evitando los múltiplos de todo $d_{c'}$ ajeno. El valor de la siguiente suma inicial redondeada se escoge entre la anterior más $R_c$, el más próximo a la nueva suma ideal y desempatando por abajo. El error de cada suma inicial es a lo sumo $G/2$, y el de cada intervalo a lo sumo G. Esta regla es secuencial, como se requiere al mover el separador. No se redondea cada centro por separado.

En general se toman s primos $p_c>s$ de tamaño $O(s\log(2s))$, $d_c=2p_c$ y todos los múltiplos admitidos. De s múltiplos consecutivos de $d_c$ a lo sumo uno es prohibido por cada primo ajeno. Basta entonces $G=2s\max_c p_c$. Con este valor en lugar de Q para las escalas, cotas y errores de §§3–6, ya se obtiene la cota general.

Para $a=1$, tomar los cuatro módulos
$$
                         12,\ 16,\ 20,\ 30 .
$$
Al escribir $d_c v$ las exclusiones sobre v son, respectivamente, evitar múltiplos de $(4,5)$, $(3,5)$, $(3,4)$ y $(2)$. En los tres primeros casos de tres enteros consecutivos se elimina a lo sumo uno por divisor. En el cuarto basta tomar v impar. Por tanto todos los huecos son a lo sumo $G=60$.

### 7.3. Ajuste de las constantes geométricas

Para esos cuatro módulos poner $X=W/270$, usar (3) con $W_j/B_j$ en vez de $W_j/(QB_j)$ y $270-10j/\ell$ en vez de $130-20j/\ell$. La razón inicial está entre 270 y $270/.99$. Las razones entre separadores siguen estrictamente entre 1.5 y 2, y el factor de racha entre $K/3$ y K. Tomar centros
$$
                  250 B\exp((i+1/2)/B)
$$
con margen de 61 unidades respecto de ambos separadores. La derivada para un paso por cada lado está entre 250 y 550 para X suficientemente grande, pues el centro dividido por B en el intervalo está entre 260 y $540/.99$. Por tanto los términos están ordenados y los huecos entre dos de ellos son a lo sumo $550+120=670$. De cada separador al ordinario más próximo de cada lado el hueco es a lo sumo $61+550+60=671$.

Por último en §6 tomar $L(x)=B'\log(x/(250B'))$. En todos los tramos del teorema del valor medio $x/B'\ge260-o(1)$ y cada error de posición es a lo sumo $60+o(1)$, también en la suma por Taylor. La separación requerida subsiste por $2\cdot60/260<1/2$. Esto termina el ajuste.
