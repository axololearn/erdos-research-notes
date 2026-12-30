# Criba simultánea de primos cerca de una progresión

30 de diciembre de 2026 UTC. Lema para [los dos signos](bilateral.md). Adaptamos la criba superior de Selberg para ternas de [frontera §2](frontera.md) a k variable y a desplazamientos dentro de ventanas. Damos los pesos y los errores completos, sin suponer uniformidad en k de una cita para k fijo.

## 1. Enunciado

Sean
$$
 Y=\log\log N,\quad Z\to\infty,\quad Z\le Y,\quad
 D=e^{-Z}\log N,\quad k=\lceil\exp(Z^{3/4})\rceil,\qquad X=N\log N.
$$
Llamaremos ancla a un primo p de $[X/2,4X]$ tal que para algún número real w con
$$
                       |w|\le e^{\sqrt k}\log N
$$
existen $k-1$ **enteros distintos** $t_i$ entre uno y $k^2$ y primos $p+r_i$ distintos entre sí y de p, con
$$
                         |r_i-wt_i|\le 4D.
$$
No exigimos que los primos estén seguidos ni que w sea positivo. El número de anclas es
$$
                            \le N\exp(-kZ/2)                 \tag{1}
$$
para N suficientemente grande y Z suficientemente grande. Las constantes de los límites son absolutas y la condición de que Z tienda a infinito se usa sólo para escribir los errores.

## 2. Pesos para desplazamientos fijos

Poner $r_0=0$. Todos los desplazamientos tienen módulo a lo sumo $e^{2\sqrt k}\log N = X^{o(1)}$. Fijarlos, distintos. Sea $R=X^{1/20}$, $z=R^{1/(10k)}$. Usar sólo primos $\ell$ con $k^{12}<\ell\le z$. Tal primo prohíbe $\nu_\ell$ residuos de la variable inicial, los distintos valores de $-r_i\bmod\ell$. Para los primos del enunciado no hay igualdades con $\ell$. En adelante los divisores d son libres de cuadrados sobre esos primos. Escribir
$$
 q_\ell=\nu_\ell/\ell,\quad
 q(d)=\prod_{\ell\mid d}q_\ell,\quad
 g(d)=\prod_{\ell\mid d}\frac{q_\ell}{1-q_\ell},\qquad
 G=\sum_{d\le R}g(d).
$$

Para una variable entera inicial n, llamar $I_d(n)$ al indicador de que se incurre en un residuo prohibido para **todos** los divisores primos de d. La suma de este indicador en el intervalo de §1 es a lo sumo $4Xq(d)$ salvo el error de extremos. Precisamente es $(7X/2)q(d)+O(d)$ por el teorema chino.

Escoger los pesos mediante inversión finita
$$
       \lambda_d q(d)=\frac1G
            \sum_{\substack{l\le R\\ d\mid l}}\mu(l/d)\mu(l)g(l)
                    \qquad (d\le R).
$$
En particular $\lambda_1=1$ y $|\lambda_d|\le1/q(d)\le d$. Para cada n superviviente vale $(\sum_{d\le R}\lambda_d I_d(n))^2=1$.

Sumando el cuadrado para **todos** los n se obtiene la mayorante $4X/G+O(R^6)$. En efecto, con $[d,e]$ el mínimo común múltiplo e $I_dI_e=I_{[d,e]}$, el término de extremos cuesta $\ll\sum_{d,e\le R} de[d,e]\le R^6$ y el coeficiente principal es
$$
 \begin{aligned}
 \sum_{d,e\le R}\lambda_d\lambda_e q([d,e])
 &=\sum_{l\le R}\frac1{g(l)}
          \left(\sum_{\substack{d\le R\\ l\mid d}}\lambda_d q(d)\right)^2\\
 &=\sum_{l\le R}\frac1{g(l)}
          \left(\frac{\mu(l)g(l)}G\right)^2=1/G ,
 \end{aligned}
$$
usando $q([d,e])/(q(d)q(e))=\sum_{l\mid d,\, l\mid e}1/g(l)$.

Sin truncar por R, la suma de los $g(d)$ es $\prod(1-q_\ell)^{-1}$. Tras normalizar, el divisor aleatorio incluye cada $\ell$ con probabilidad $q_\ell$ y la esperanza de $\log d$ es a lo sumo
$$
        k\sum_{\ell\le z}\frac{\log\ell}{\ell}
            \le k(\log z+O(1)) < (\log R)/2
$$
por Mertens. Markov garantiza $1/G\le 2\prod(1-q_\ell)$.

Por el número de parejas con residuo coincidente,
$$
 k-\nu_\ell\le\sum_{i<j} 1_{\ell\mid r_j-r_i}.
$$
Con $U(a)=\prod_{\ell\mid a,\,\ell>k^{12}}(1+2/\ell)$ para $a\ne0$, poner $U(0)=0$. Por $1-v\le e^{-v}$, $e^{1/\ell}\le1+2/\ell$ y Mertens de nuevo,
$$
    1/G\le 2\exp\{-kY+O(k\log k)\}
                \prod_{0\le i<j< k}U(r_j-r_i).                \tag{2}
$$
En efecto $\log\log z=\log\log X-\log(200k)$ y la pérdida por los primos pequeños es $O(\log\log k)$ en la suma recíproca.

## 3. Promedio del producto corrector

En cualquier intervalo J de entre D y $12D$ enteros de valor absoluto $\le e^{3\sqrt k}\log N$, se tiene uniformemente
$$
                \frac1{|J|}\sum_{m\in J}U(m)^k\ll 1.           \tag{3}
$$
Si $\sqrt Y\le Z\le Y$, usamos una observación del revisor de la criba. Para $m\ne0$ el número de factores es $O(Y+3\sqrt k)$ y cada uno cuesta a lo sumo $2k^{-11}$ en el logaritmo de la potencia. Luego $U(m)^k\le \exp(O((Y+3\sqrt k)k^{-11}))=1+o(1)$ uniformemente, puesto que $k\ge\exp(Y^{3/8})$. Esto cubre incluso $D=1$.

Queda $Z<\sqrt Y$. Para $m\ne0$ expandir el producto usando $(1+2/\ell)^k\le1+4k/\ell$ para $\ell>k^{12}$. Los términos de divisor $d\le D$ no cuestan más en promedio que
$$
           2\prod_{\ell>k^{12}}(1+4k/\ell^2)=O(1)
$$
por conteo de múltiplos. Para $d>D$ usar la cota puntual
$$
    D^{-1/2}\prod_{\substack{\ell\mid m\\ \ell>k^{12}}}
                 (1+4k/\sqrt\ell)
       \le \exp\{-(Y-Z)/2+O((Y+3\sqrt k)/k^5)\}=o(1).
$$

## 4. Unión por formas

Redondear w hacia abajo a la malla $D/k^2$, lo que cambia los productos $wt_i$ en a lo sumo D. Hay $\exp(O(\sqrt k+Z+\log k))$ elecciones de ese paso y a lo sumo $(k^2)^{k-1}$ listas de índices. Para cada elección dejar variar cada $r_i$, $i>0$, en el intervalo de radio $5D$ alrededor de su múltiplo del paso. Estos intervalos tienen de D a $12D$ posiciones y satisfacen la cota de tamaño del §2, también tras el redondeo.

En el promedio independiente sobre estas posiciones, el producto de (2) tiene esperanza a lo sumo $C^k$ con C absoluto. Basta promediar sobre la última variable con las anteriores fijas y aplicar Hölder con exponente k a todos los factores que la incluyen, añadiendo unos si es necesario. Se usa (3) en intervalos trasladados por los desplazamientos anteriores. Repetir en sentido inverso. La convención $U(0)=0$ suprime las colisiones, así que la cuenta no necesita condicionarse a la distinción.

La suma de los términos de extremos de §2 es $\ll R^6\exp(O(kY))=N^{.3+o(1)}$. La de los principales está acotada por
$$
    X\exp\{-kY+(k-1)(Y-Z)+O(k\log k+Z+\sqrt k)\}
     =N\exp\{-(1-o(1))kZ\}.
$$
Se usa aquí que el ancla fija $r_0$, por lo que sólo se cuentan $k-1$ desplazamientos. El ahorro de la primera potencia de $\log N$ compensa exactamente la longitud X en lugar de N. Dado que $kZ=o(\log N)$, las dos contribuciones juntas dan (1).
