# Ventanas en el exponente uno para el primer salto

29 de diciembre de 2026 UTC. Con la notación de la [ganancia espectral](espectro.md), definir
$$
  g(n)=F_3(n)-F_2(n),\qquad u(n)=\log\frac{F_3(n)}{F_2(n)},\qquad
  \kappa=\tfrac12\log 2
$$
para $n\ge3$. Los logaritmos son naturales. El umbral de [Erdős 600](https://erdosproblemaday.com/problem/600) es $e(n,r)=1+F_r(n)$, así que g es la diferencia de los dos primeros umbrales.

**Teorema.** Se cumple
$$
 \liminf_{N\to\infty}\frac1{\log\log N}\sum_{n=3}^N\frac{u(n)}n\ge\kappa.       \tag{1}
$$
Sean $c,d>0$ con $3c+d<\kappa$. Llamar S al conjunto de centros $n\ge3$ tales que para todo entero $j\ge3$ con $|j-n|\le cn/\log n$ se tenga $g(j)\ge d F_2(j)/\log j$. Entonces
$$
       \liminf_{N\to\infty}\frac1{\log\log N}
                \sum_{\substack{n\le N\\ n\in S}}\frac1n
       \ge\frac{\kappa-3c-d}{\log(23/12)}>0.                                   \tag{2}
$$
La constante del denominador usa la [cota del cociente](dobles.md). Puede usarse $\log 2$ mediante [extracción](cociente.md), secciones 1 a 3.

Para $r=2$ el [envío de Juanfran Alcántara del 20 de diciembre](https://erdosproblemaday.com/submission/grz42y) anuncia ventanas de radio $n/(\log n)^{1+\varepsilon}$ y ganancia relativa $1/(\log j)^{1+\varepsilon}$ con suma divergente de recíprocos de los centros, para cada $\varepsilon>0$. Aquí se alcanza el exponente uno en ambas escalas con constantes positivas y se cuantifica la divergencia. No se demuestra divergencia de g a lo largo de todos los enteros ni convergencia del cociente a uno.

## 1. Comparación y suma

Para $b\ge a\ge3$ y cada r,
$$
               1\le\frac{F_r(b)}{F_r(a)}\le\frac{\binom b3}{\binom a3}.       \tag{3}
$$
La primera desigualdad añade aislados. Para la segunda tomar a vértices uniformemente de un óptimo de orden b y conservar todas las aristas de sus triángulos completos. Por cada arista original basta que sobreviva un triángulo prefijado que la contiene. En particular los valores de $-\log y_2(n)$ para enteros en $[x/2,2x]$ difieren en $O(1)$ al crecer x.

Fijar $1<\alpha<2$, escribir $f(x)=-\log y_2(\lfloor x\rfloor)\ge0$ y $U(x)=u(\lfloor x\rfloor)$. En la [desigualdad de dos órdenes](espectro.md) poner $m=\lfloor x/\alpha\rfloor$, $n=\lfloor x\rfloor$, con $\eta>0$ fijo suficientemente pequeño según $\alpha$. Al dividir entre $y_2(m)$ y tomar logaritmos se obtiene para x suficientemente grande
$$
 U(x)\ge f(x)-f(x/\alpha)
        +c_\alpha\frac{\exp(-2f(x/\alpha))}{1+f(x/\alpha)}.                     \tag{4}
$$
En efecto, el argumento del logaritmo de la ganancia relativa es al menos $1+t$, donde se puede tomar $0\le t\le1$ disminuyendo la constante. Entonces el logaritmo es al menos $t/2$.

Integrar desde $X_0$ fijo grande hasta $X\ge X_0$ contra $dx/x$. Los dos primeros términos dejan, salvo una constante, la integral de f en $[X/\alpha,X]$ con la misma medida. Por (3) dicha integral es $(\log\alpha) f(X)+O(1)$. Por tanto
$$
 \int_{X_0}^X U(x)\frac{dx}x
 \ge (\log\alpha) f(X)+
 c_\alpha\int_{X_0/\alpha}^{X/\alpha}
            \frac{\exp(-2 f(t))}{1+f(t)}\frac{dt}t-O_\alpha(1).                  \tag{5}
$$

## 2. Las dos alternativas para la densidad

Fijar $0<\delta<1/2$. Si para algún $X\in[X_0,N]$ se tiene $f(X)\ge(1/2-\delta)\log\log N$, aplicar (5) en ese X. Por $U\ge0$ el lado izquierdo hasta N es al menos $(\log\alpha)(1/2-\delta)\log\log N-O_\alpha(1)$. En caso contrario, aplicar (5) en N y restringir la segunda integral a $[X_0,N/\alpha]$. La contribución es
$$
                     \gg_\alpha \frac{(\log N)^{2\delta}}{1+\log\log N},
$$
superior al mismo objetivo para N grande. Como $\int_n^{n+1}dx/x\le 1/n$, se puede pasar a la suma en (1). Tomar primero límite inferior en N y luego $\delta\downarrow0$, $\alpha\uparrow2$. En ningún paso se necesita uniformidad de $c_\alpha$ cerca de 2.

## 3. Persistencia de la ganancia

Por (3), $|u(b)-u(a)|\le \log(\binom b3/\binom a3)\le3(b-a)/(a-2)$. Para cada $\epsilon>0$, si $u(n)\ge (3c+d+\epsilon)/\log n$ y n es suficientemente grande, en toda la ventana se cumple
$$
         \frac{g(j)}{F_2(j)}\ge u(j)\ge
         \frac{d+\epsilon/2}{\log n}\ge \frac{d}{\log j}.
$$
Por consiguiente fuera de S la contribución a (1) hasta N es a lo sumo $(3c+d+\epsilon)\log\log N+O_\epsilon(1)$. En S se tiene $u(n)\le\log(23/12)$ para $n\ge3000$. Restar, dividir y dejar que $\epsilon$ tienda a cero da (2).
