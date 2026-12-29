# Discrepancia en ambas direcciones y momentos para fracciones pequeñas

29 de diciembre de 2026 UTC. Prueba auxiliar candidata de IA para [Erdős 778 (i)](https://erdosproblemaday.com/problem/778), con [lectura adversarial de IA](../review-778-24.md). Sin revisión humana o formal. Se apoya en [reloj](reloj.md), [exposición](exposicion.md) y [promoción](promocion.md). El [dictamen 23](../review-778-23.md) sugirió repartir la discrepancia de las jugadas activas exteriores a prorrata de cada conjunto vigilado. Aquí también se controla el exceso azul y se adelgaza el conjunto de aristas libres antes de cambiar de etapa.

## Resultado

Con $A_s=\binom ns 2^{-\binom s2}$, $x=\log n$ y f como en reloj, fijar $0<\kappa<1/2$ y $1+2\kappa<y<2$. Para n suficientemente grande y s entero con $|s-f(n)|\le2$ y
$$
                   n^2/x^\kappa\le A_s\le n^2,
$$
Bob puede construir una clique azul de tamaño s. A la vez, para un conjunto predeterminado de $h=\lfloor 0.5 n\log x/s\rfloor$ centros, puede marcar durante la partida un grafo rojo E de aristas entre los centros y los otros vértices con
$$
  |E|\le (y+o(1))h n/s,\qquad
  \max_{v\text{ centro}}\deg_E(v)\le\lceil yn/s\rceil,
$$
tal que cada clique roja de $s+1$ vértices necesite más de $0.01\log_2 n$ aristas marcadas. El número de marcas se puede limitar a $(1+2\kappa+\epsilon)h n/s$ para cualquier $\epsilon>0$ fijo.

No se excluyen todas esas cliques. La mejora en la potencia de x se refiere a la construcción azul con esta condición necesaria de exposición.

## 1. Parámetros

Usar $k=s-1$, $q=s+1$, B el núcleo de $b=n-h$ puntos restantes, $N=\binom b2$, $a=\binom k2$ y $g=a/N$ como en reloj. Elegir constantes fijas
$$
       1/2+\kappa<m<\ell<y/2,\qquad m<\nu<1,
$$
tomando $2\ell<1+2\kappa+\epsilon$ si se pide la última cota de marcas. Poner
$$
       T_0=n^3/x^{1+m},\qquad L=\lceil\ell\log x/g\rceil.
$$
Usar las reglas de promoción con grado $\lceil yn/s\rceil$. Interrumpir tras el primer ciclo grande, incluidas sus reservas, en que se alcance L aumentos o queden a lo sumo $N x^{-\nu}$ aristas grandes libres en B. Entonces
$$
        T_0\le T\le (1+o(1))n^3/x^{1+m-\ell},\qquad
        |E|\le1+L=(2\ell+o(1)) h n/s .
$$
Al haber menos de $h$ promociones por un factor constante, una proporción positiva de los centros conserva todas sus aristas hacia B sin activar durante esta etapa. A diferencia de la versión original de promoción se permite un total de hasta $hn=O(N\log x/x)$ aristas exteriores activas.

En las ternas de reloj tomar
$$
             \sigma=(1-\ell)/8,\qquad
             d_3=\lceil x^{2\sigma}\rceil,\qquad \epsilon_3=x^{-\sigma}.
$$
Conservar las penalizaciones de parejas de bases y $d_2,\epsilon_2$ de aquella nota. Poner $\eta=x^{-2+\nu}\log x=o(x^{-1})$. Se mantienen las estimaciones de las secciones 1–4 de reloj con los siguientes cambios de magnitud y las correcciones de promoción.

* La masa inicial sobre B es $(1+o(1))x^{-1/2} A_s s2^k/n\gg n^3/x^{1.5+\kappa}$, suficiente por la elección de m. En la inicialización los coeficientes de parejas no cambian y el coste relativo de las tuplas por ternas es $O(k^3\exp(-\Omega(x^\sigma)))$.
* Se tiene $z_C\le 2 x^\ell$, $1-O(\eta)\le b_e\le1$, pues $L/(N x^{-\nu})=O(\eta)$. En el recorte $\mu_2\gg n x^{1-m}$ y $\mu_3\gg x^{2-m}$. La probabilidad de repetir una base de una terna multiplicada por $d_3^2$ es $O(x^{4\sigma+\ell-2+m})=o(1)$. El error por repetir un vértice adicional se acota por $O(d_3^2x^{-50+\ell}/\mu_3)$, y en parejas basta el factor n en $\mu_2$. Se conserva (6) de reloj, pues $d_3\epsilon_3\to\infty$.
* La variación en cada aumento sigue teniendo los mismos términos principales. Los errores sólo usan que los multiplicadores están acotados por potencias de x, $a/M=x^{O(1)}/n^2$ y $T\le n^3 x^{O(1)}$.

## 2. Discrepancia

Para cada interior de un subconjunto del núcleo o corte dentro del núcleo denotar por A su conjunto de aristas. Poner $p_A=|A|/N$. Introducir en R dos términos de valor inicial $\exp(-4n)$, con signos $\theta=1,-1$. Fijar $\rho=n^{-1/2}$. Para una arista grande libre e usar el coeficiente
$$
 p_e(A)=
 \begin{cases}
  \mathbf1_{e\in A}, &e\subset B,\\
  p_A, &e\text{ exterior activa},\\
  0, &e\text{ neutra}.
 \end{cases}
$$
Al tomarla en grande multiplicar el término por $1+\theta\rho p_e(A)$ si es roja y por $1-\theta\rho p_e(A)$ si es azul. Las reservas no cambian R. Aplicar además la siguiente regla después de cada respuesta roja grande neutra, antes de las reservas. Para F el conjunto de aristas grandes libres del núcleo **antes de la azul** y $M=|F|$, multiplicar el término de signo $-1$ por
$$
                  \exp(-2\rho |A\cap F|/M).
$$

Al maximizar en promoción añadir sobre cada arista jugable por Bob la carga de R con factor $\theta\rho p_e(A)$ por término, **incluidas las activas exteriores**. En un ciclo ordinario los términos dobles son todavía no negativos en R, pues cada término da un producto de dos factores del mismo signo. El coste máximo de la apertura en R es despreciable. En ciclos de aumento, comparar con el promedio en F da, además de la contribución de P, una contribución inicial de R de al menos
$$
                -\sum_A \rho\,\frac{|A\cap F|}{M}R_A^- ,
$$
con $R_A^-$ el valor antes de la azul del término de signo $-1$. Pero justo antes del factor exponencial, $R_A^-$ sólo ha podido aumentar por la azul. Si $0\le z\le\rho$, entonces $1-e^{-2z}\ge z$ para n grande. Por ello la reducción de R al aplicar el factor cubre la pérdida anterior. La corrección no altera P, la cuenta I ni W.

El argumento de [promoción](promocion.md#crecimiento) conserva por tanto las cotas (1)–(4) de allí, con $|I|\le hn=O(N\log x/x)$ en vez del límite anterior. En particular para $\alpha=1-I/N=1+O(\log x/x)$ se tiene
$$
 \frac ST=\alpha+O(x^{-4}),\quad
 \sum_e|S_e-\mu_2r_e b_e|=O(aTx^{-4}),\quad R\le2T.                  \tag{1}
$$
Aquí se usan únicamente el recorte, la cuenta agregada, la cota inferior del potencial y el pago por reserva. No se han usado todavía los momentos de la ley de bases.

Sea $I_0$ la misma cuenta exterior sin factores c, es decir, la cantidad de azules grandes exteriores activas menos las rojas grandes exteriores activas. Por $1-c=O(\eta)$ se tiene $|I-I_0|=O(N\eta)$. El logaritmo de cada término de R, las dos orientaciones y la cota de reservas $J\le n^{1.35+o(1)}$ implican
$$
        \left|\sum_{e\in A} r_e-\alpha |A|\right|
                    \ll n^{3/2}+\eta |A|.                               \tag{2}
$$
En efecto el sesgo de rojas grandes sobre azules grandes en A entra junto con $-p_A I_0$. El error cuadrático en el logaritmo es $O(\rho^2 n^2)$, se absorben las reservas en $O(n^{3/2})$ y el descuento adicional del segundo signo cuesta en las cuentas de incidencias a lo sumo $2L |A|/(N x^{-\nu})=O(\eta|A|)$. Al cambiar $I_0$ por I se mantiene el factor $p_A$.

## 3. Estimaciones ponderadas

En la lista final de la primera etapa escoger C con probabilidades $u_C/S$ como en reloj. Poner $R_{uv}^*=r_{uv}/\alpha$ si $u\ne v$ y cero en la diagonal. No se trata de una carga del potencial R. Para $0\le t_u\le 4$, escribiendo $\bar t=b^{-1}\sum t_u$, (2) da
$$
 \frac1{b^2}\sum_{u,v}t_u t_v R_{uv}^*
      =\bar t^2+O(\eta\bar t^2+n^{-1/2}),\qquad
 \frac1{b^2}\sum_{u,v}t_u R_{uv}^*
      =\bar t+O(\eta\bar t+n^{-1/2}).                                  \tag{3}
$$
La primera se obtiene por muestreo independiente con probabilidades $t_u/4$. Para la segunda, la suma de grados en un subconjunto es el doble de su interior más su corte, con error relativo $O(\eta)$ y absoluto $O(n^{3/2})$. Se promedia de nuevo. Las diagonales cuestan $O(1/n)$.

Dividiendo (1) por S se puede sustituir la probabilidad de inclusión de una pareja ordenada de vértices distintos por
$$
            \frac{k(k-1)}{b(b-1)} R_{uv}^* b_{uv}
$$
con error absoluto sumado sobre todas las parejas $O(k^2 x^{-4})$. Para una terna ordenada de vértices distintos, (6) de reloj da la cota superior
$$
        (1+O(x^{-\sigma}))\frac{k(k-1)(k-2)}{b(b-1)(b-2)}
                          R_{uv}^* R_{uw}^* R_{vw}^* .                    \tag{4}
$$
Aquí $\alpha^3 T/S=1+O(\log x/x)$.

Para $\langle t\rangle_C=k^{-1}\sum_{u\in C}t_u$ resulta
$$
 \begin{aligned}
 \mathbb E\langle t\rangle_C&=\bar t+O(\eta\bar t+x^{-4}),\\
 \mathbb E(\langle t\rangle_C-\bar t)^2
          &\ll \bar t/k +\eta\bar t^2+x^{-4}.                          \tag{5}
 \end{aligned}
$$
Para el primer momento sumar las parejas con peso $t_u$ y dividir por $k(k-1)$. Para el segundo sumar las parejas con peso $t_ut_v$ y añadir la diagonal de coste $O((\bar t+x^{-4})/k)$ por la primera fórmula. Quitar $b_{uv}$ introduce sólo error relativo $O(\eta)$ en cada principal no negativo. Se ha absorbido $n^{-1/2}$ en $x^{-4}$.

### Aristas escasas

Fijar un conjunto histórico F de un aumento y $\delta=|F|/N\ge x^{-\nu}$. Sean
$$
     t_{uv}=R_{uv}^*\mathbf1_{uv\in F},\quad
     t_u=b^{-1}\sum_v t_{uv},\quad
     D_u=|\{v\in C:uv\in F\}|,\quad
     w_u=1/(t_u+\delta).
$$
Por el balance de jugadas posterior al registro, $\sum_{e\in F}r_e=|F|+O(hn+L+J)$ y $\bar t=\delta+O(\log x/x)=(1+o(1))\delta$. Se cumple
$$
      \mathbb E\left[\frac1k\sum_{u\in C}w_u(D_u/k-t_u)^2\right]
               \ll \frac1k + x^{-\sigma}\delta+x^{-4}/\delta.         \tag{6}
$$
Para comprobarlo, el término en $t_u^2$ tiene principal $b^{-1}\sum w_u t_u^2$ por (5) aplicada a $w_ut_u^2\le t_u$, con error $O(\eta\bar t+x^{-4})$. Para el momento mixto antes del factor dos aplicar la sustitución de parejas con pesos $w_ut_u\mathbf1_{uv\in F}\le1$. El principal es el mismo con error $O((1/k+\eta)\bar t+x^{-4})$. En el término de $D_u^2$, la diagonal cuesta $O(1/k)$, pues
$$
         \mathbb E k^{-2}\sum_{u\in C}D_u\ll\bar t+x^{-4}
$$
por parejas y $w_u\le1/\delta$. Fuera de la diagonal (4) da una cota superior de
$$
 \frac{1+O(x^{-\sigma})}{b^3}
           \sum_{u,v,w}w_u t_{uv} t_{uw} R_{vw}^* .
$$
Para cada u aplicar la primera fórmula de (3) con los pesos $t_{uv}$, de media $t_u$. El resultado se acota por el mismo principal más $O(x^{-\sigma}\bar t+n^{-1/2}/\delta)$, suficiente para (6).

Por Cauchy y (5),
$$
  \mathbb E\left|\frac1k\sum_{u\in C}(D_u/k-t_u)\right|
  \le \left(\mathbb E\frac1k\sum_{u\in C}(t_u+\delta)\right)^{1/2}
      O\left(\sqrt{1/k+x^{-\sigma}\delta+x^{-4}/\delta}\right)
   \ll\delta x^{-c}
$$
para alguna constante $c>0$, ya que $k\delta\gg x^{1-\nu}$. También $\mathbb E|\langle t\rangle_C-\bar t|\ll\delta x^{-c}$ por (5), reduciendo c si hace falta. Con $j_C=|E(C)\cap F|$ se tiene $k^{-2}\sum_{u\in C}D_u=(1-1/k)j_C/a$. De aquí y del balance histórico
$$
                     \mathbb E|g-j_C/|F||\ll g x^{-c}.
$$
Al sumar las actualizaciones en la ley final, $Lg=O(\log x)$ da $\mathbb E|\log z_C|=o(1)$, por lo que retirar las bases con $z_C>2$ cuesta $o(S)$.

## 4. Conjuntos evitables

Para $y<y'<2$ y $|H|=\lfloor y'n/s\rfloor$ poner $Z=|C\cap H|$ y $F_i=\mathbb E(Z)_i$ con factorial descendente. Por (5), (1) y (2), $F_1=y'+o(1)$ y $F_2=(y')^2+o(1)$. En la segunda afirmación se usa el error absoluto $O(k^2x^{-4})$ en parejas, y el coste local de quitar $b_{uv}$ es $O(\eta)$.

En (4) la contribución de la suma de triángulos sobre H satisface
$$
     \sum_{u,v,w\in H} R_{uv}^*R_{uw}^*R_{vw}^* = |H|^3+o(|H|^3).
$$
En efecto, para cada u aplicar (3) a $R_{uv}^*\mathbf1_{v\in H}$ como función de v. Queda sumar los cuadrados de los grados internos ponderados $d_u=\sum_{v\in H}R_{uv}^*$. Para cada $Y\subseteq H$, la suma en Y de $d_u-|H|$ es $O(\eta|H|^2+n^{3/2})$ por (2) en los interiores de H, Y y su diferencia. Tomar los Y de signos para obtener $\sum_{u\in H}|d_u-|H||=o(|H|^2)$. Como $d_u=O(|H|)$, la suma de cuadrados es la afirmada, y los errores de (3) suman $o(|H|^3)$.

Así $F_3\le(y')^3+o(1)$ y la desigualdad de Cauchy de reloj da
$$
      \Pr(Z=0)\ge 1-y'+\frac{(y')^2}{y'+2}-o(1)
                =\frac{2-y'}{2+y'}-o(1).
$$
La probabilidad sigue acotada inferiormente por una constante positiva uniforme para todo H más pequeño. Esto permite descartar $z_C>2$ y conservar una fracción fija de S. Entre los centros no promovidos, todos salvo $o(h)$ tienen menos de $(y'-y)n/(2s)$ aristas de reservas hacia B porque $2J=o(hn/s)$. Para ellos se aplica la cota con H formado por las rojas grandes y las reservas anteriores. Todos los radios restantes son grandes libres.

## 5. Cierre

El segundo tramo de [exposición](exposicion.md#3-segundo-tramo) se aplica con la misma cuenta. El factor $T/T_0=O(x^\ell)$ permite seguir usando $x^{41}$ y $x^{-49}$ en las estimaciones de parejas de bases. Las cargas iniciales por arista para las candidatas completas siguen acotadas por potencias de x. La suma simple H de candidatas satisface
$$
                    H\gg h2^{-k}T\gg n^2 x^{-m}\log x .
$$
Si se alcanzan L aumentos, entonces $H\gg n^2 x^{\ell-m}\log x\gg n^2$. Si se llega al cambio por M, quedan a lo sumo $N x^{-\nu}+hn=o(H)$ jugadas gracias a $m<\nu<1$. En ambos casos el coste por ciclos es $o(H)$ y las demás pérdidas de exposición son absorbibles sin cambiar sus exponentes de n. La defensa de aquella nota concluye el resultado.
