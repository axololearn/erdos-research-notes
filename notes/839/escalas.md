# Una barrera para las sumas de longitud logarítmica

31 de diciembre UTC. [Comparación con antecedentes](nuevo.md).

## 1. Enunciado

Hay una sola sucesión creciente A de enteros positivos con
$$
 \liminf_{x\to\infty}\frac1{\log x}\sum_{a\in A,\ a\le x}\frac1a>0
$$
tal que **ningún** $y\in A$ es suma de k términos anteriores consecutivos para
$$
                    2\le k\le(\log y)/16.                      \tag{1}
$$
Aquí y en toda la nota el logaritmo es natural. En particular la condición de [espectros §5](espectros.md) sobre una familia conjunta para todos los índices racionales positivos es realizable con intensidad positiva, incluso como límite de listas con las exclusiones de (1). Queda la cuestión de las longitudes mayores. Los huecos entre las épocas de esta construcción llevan la densidad natural inferior a cero.

## 2. Elección simultánea de las escalas

Se trabaja con épocas de parámetro entero $K=16^j$ para todos los j desde un $j_0$ suficientemente grande. Sean $\ell=\lfloor\log_2 K\rfloor$, $M=K^3$. Buscamos muchos D reales con
$$
 \|D\log p\|_{\mathbb R/\mathbb Z}< 1/M\qquad(p\le K\ \text{primo}).     \tag{2}
$$
Definimos
$$
 F(u)=\prod_{p\le K}(1-M\|u\log p\|)_+,\qquad
 m(X)=\int_{-X}^{X}(1-|u|/X)F(u)\,du/X .
$$
La serie de Fourier de cada tienda periódica tiene coeficientes absolutamente sumables no negativos, con término constante $1/M$, por autoconvolución de un intervalo. Tras multiplicar las series e integrar, una frecuencia real $\xi$ en ciclos por unidad recibe el peso $(\sin(\pi X\xi)/(\pi X\xi))^2$ con extensión en cero. Este peso no aumenta al doblar X, por lo que
$$
                    M^{-\pi(K)}\le m(2X)\le m(X)\le1.
$$
Si no hay D de (2) en $[X/2,2X]$, queda sólo $|u|\le X/2$ para las dos integrales. Allí el cociente de los núcleos normalizados es a lo sumo $3/4$, luego $m(2X)\le(3/4)m(X)$.

Tomar $X=2^i$ entre $2e^K$ y $e^{12K}/(2K)$. De los $(11/\log 2+o(1))K$ índices i fallan a lo sumo
$$
              \frac{\pi(K)\log M}{\log(4/3)}<11K
$$
por telescopaje y el teorema del número primo. Se pueden elegir al menos $K/(2\ell)$ índices buenos separados entre sí por al menos $4\ell+10$, escogiendo siempre el menor disponible. En cada uno fijar un D de (2) en $[X/2,2X]$ y usar toda la racha de parámetros
$$
                 B=2^b D,\quad 0\le b<\ell .
$$
Están en $[e^K,e^{12K}]$ y entre el último parámetro de una racha y el primero de la siguiente hay un factor mayor que $10K$. Entre épocas sucesivas de parámetros K y $16K$ ese factor es mayor que $160K$.

## 3. Marcas y separadores

Para cada B tomamos el bloque de centros
$$
 x_i=100B\exp((i+1/2)/B),\qquad i=0,\ldots,\lfloor B\log(3/2)\rfloor-1 .
$$
Redondear **cada suma inicial**, incluida la vacía, al múltiplo de dos más próximo. Las diferencias sucesivas serán los términos ordinarios de A, todos pares. Cada término dista a lo sumo dos de su centro, y **toda suma consecutiva dentro del bloque** dista a lo sumo dos de la suma de centros. El espaciamiento de centros es al menos cien. Después de cada bloque añadir un término impar en $[160B,180B]$. La lista es estrictamente creciente para $j_0$ grande.

Al escoger el impar evitar todas las sumas impares consecutivas anteriores de longitudes entre 2 y K. Cada una debe contener otro impar. Hay $O(\log B)=O(K)$ impares anteriores porque los parámetros al menos se doblan. Cada uno interviene en $O(K^2)$ ventanas, luego sobra espacio en el intervalo. Esto asegura (1) para el objetivo impar pues $\log(180B)<16K$.

Cada bloque ordinario aporta una masa recíproca acotada inferiormente por una constante positiva. En cada época hay al menos $K/2$ bloques. Para $e^K\le x<e^{16K}$ la época anterior entera de parámetro $K/16$ ya aporta $\gg K$, lo que da la densidad anunciada.

## 4. Objetivos pares

Sea y ordinario de parámetro $B'$ de la época K. Supongamos que es suma de k términos consecutivos con $2\le k\le K$. El último sumando es al menos $y/K$, así que pertenece a la misma racha que y, por el factor entre rachas. La ventana contiene a lo sumo un impar. En efecto, entre los dos últimos impares de una ventana con dos o más habría un bloque entero que es el inmediatamente anterior al bloque donde acaba la ventana (o ese propio bloque si acaba en un impar), contando también los saltos de época. Ese bloque tiene parámetro al menos $e^{K/16}$ y por tanto más de K términos. Como y es par, no hay impar alguno. Los sumandos pertenecen por ello a un bloque ordinario de parámetro $B=2^b D$ de la misma racha. El doble del mínimo de ese bloque supera su máximo, así que $B'=2^h B$ con $h\ge1$.

Para x positivo poner
$$
                       L(x)=B'\log(x/(100B')).
$$
Por el redondeo y el teorema del valor medio, $L(y)$ dista menos de $1/20$ de un semientero de la forma $m+1/2$. Si i es el índice inicial de la ventana, poner
$$
              z=100k B\exp((i+k/2)/B).
$$
La suma de los centros es $z+O(k^3/B)$, por Taylor de la exponencial con desviaciones de valor absoluto a lo sumo $k/(2B)$ y suma cero, uniformemente en i. Así $|y-z|\le2+o(1)$ y $|L(y)-L(z)|<1/20$. Pero
$$
      L(z)=2^h(i+k/2)+2^{b+h}D\log(k/2^h).
$$
El primer término es entero. El segundo dista de un entero a lo sumo
$$
            2^{b+h}(\log_2 k+h)/M=o(1),
$$
por (2), $b+h<\ell$ y la factorización de k con multiplicidad. Es imposible.

## 5. Una ley con todas las exclusiones

Tomar la lista obtenida y aplicar la extracción por muestreo armónico real de [espectros §5](espectros.md). La intensidad marginal es positiva. Para cada k fijo sólo hay un número finito de objetivos que pudiesen violar la exclusión, todos ellos menores que $e^{16k}$. Para r racional positivo fijo, cualquier acierto en coordenadas relativas fijas de los índices r y kr sería testificado por un cilindro finito y una fase fuera de discontinuidades. La masa de ese cilindro con esa condición de fase tiende a cero pues el objetivo correspondiente es $\lfloor krv\rfloor+O(1)$ al muestrear v y escapa a infinito en probabilidad. Tomar la unión numerable de testigos. Las dos invariancias y la ley marginal no usan las exclusiones. Queda así la ley de espectros §5 para todos los índices simultáneamente.

Por tanto aquellas condiciones necesarias, incluso impuestas todas a la vez, no bastan para forzar densidad nula. Tampoco bastaría para el problema logarítmico imponer solamente (1) a una lista real. No se ha construido una lista admisible para todas las longitudes.

## 6. Cualquier potencia fija del logaritmo

Se puede sustituir (1) por
$$
                        2\le k\le(\log y)^a
$$
para cualquier a real positivo fijado antes de elegir A. La densidad inferior logarítmica positiva puede depender de a.

Fijar un entero $m>a+2$ y usar en §2 la separación $(m+4)\ell+10$ entre los índices buenos elegidos. Quedan $\gg K/(m\ell)$ rachas por época para K suficientemente grande en función de m. El factor entre rachas supera $10 K^m$, tanto dentro de una época como al entrar en la de parámetro K desde la anterior. Las rachas mantienen longitud $\ell$ y (2) permanece sin cambios. En §3 para el impar se evitan las sumas impares de longitud hasta $K^m$. Se descartan $O(K^{2m+1})=o(B)$ objetivos, pues $B\ge e^K$.

En §4 se empieza con $k\le K^m$, suficiente para los objetivos de esa época. El factor entre rachas asegura como antes que el último sumando está en la del objetivo y los bloques de esa racha y el anterior tienen más de $K^m$ términos. Por la paridad todos los sumandos vuelven a estar en un solo bloque ordinario, de parámetro $B$. Pero ahora
$$
      k\le\frac{150B'+2}{100B-2}<2\frac{B'}B\le 2^\ell\le K .
$$
Así se aplica la prueba anterior sin aumentar el número de primos de (2). La masa por época sigue siendo $\gg K/m$ y la comprobación de §5 sigue valiendo.

Si se prescribe una familia finita de longitudes, basta comenzar suficientemente tarde para evitarlas todas globalmente, con la **misma** cota inferior logarítmica, por ejemplo tomando $a=1$. No se pueden intercambiar los cuantificadores. El cociente entre lo que mide una racha en escala logarítmica y la separación entre rachas decae en esta prueba si m tiende a infinito.
