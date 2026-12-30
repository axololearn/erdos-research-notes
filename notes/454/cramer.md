# La constante dos tercios en el modelo de Cramér

30 de diciembre de 2026 UTC. Candidata motivada por el [454](frontera.md). Seleccionar cada entero $x\ge3$ independientemente con probabilidad $1/\log x$. Se puede fijar aparte el dos. Numerar los seleccionados como $a_1<a_2<\cdots$ y para $j\ge2$ escribir
$$
          H_j=\min_{1\le i<j}(a_{j-i}+a_{j+i}-2a_j).
$$

## 1. Enunciado

Casi seguramente
$$
       \lim_{X\to\infty}\frac{\max_{X\le a_j<2X}H_j}{\log^2 X}
             =\frac23,\qquad
       \limsup_{j\to\infty}\frac{H_j}{\log^2 j}=\frac23.        \tag{1}
$$
Más aún, para cada $0\le c<2/3$ el número de $a_j$ en ese intervalo con $H_j>c\log^2 X$ es
$$
                           X^{2/3-c+o(1)} .                    \tag{2}
$$
En particular el modelo predice orden de potencia $2/3$ para el número de primos convexos en el punto medio de McNew. Todas las conclusiones de esta nota se refieren exclusivamente al modelo independiente de Cramér. En §6 se separan las condiciones que faltan para los primos.

Trabajaremos primero para $X=(5/4)^m$ con m entero creciente e intervalos $[X,bX)$, $b=5/4$ o $b=3$. Sea $L=\log X$, $0<\varepsilon<1/12$ fijo y
$$
    h=\lfloor X^{2/3-\varepsilon}\rfloor,\qquad
    H=\lceil X^{2/3+\varepsilon}\rceil,\qquad
    t=\lfloor cL^2\rfloor+1.
$$

## 2. Supervivencia a tasa constante

Sea $0<p\le1/2$ y sean $D_i=G_i-G'_i$ diferencias de dos independientes de ley geométrica con parámetro p sobre los enteros positivos, todas las variables independientes. Escribir $S_i=\sum_{j=1}^iD_j$ y $A_r=\Pr(S_i\ge0\ \forall 1\le i\le r)$. Para t entero no negativo y $r\ge1$,
$$
          \Pr(S_i\ge t\ \forall 1\le i\le r)=(1-p)^t A_r,
              \qquad A_r\asymp r^{-1/2}.                      \tag{3}
$$
Las constantes son absolutas. En efecto $\Pr(D_1=d)=p(1-p)^{|d|}/(2-p)$. En la condición con umbral t basta restar t a $D_1\ge t$, dejando el resto de la trayectoria sin cambio en sus incrementos. Así se paga el factor indicado.

Para la segunda estimación poner $A_0=B_0=1$ y $B_j=(1-p)A_j$ para $j>0$, la probabilidad de mantenerse estrictamente positivo. En una trayectoria de longitud r, incluyendo el cero inicial, partir en el primer instante j del mínimo. La parte anterior recorrida al revés desde j queda estrictamente por encima del mínimo. Sus incrementos negados tienen la misma ley por simetría y son independientes del resto, que tiene la condición débil. Luego
$$
                        1=\sum_{j=0}^r B_j A_{r-j}.
$$
Por monotonía esto da $1\ge(r+1)A_r^2/2$. Aplicando la identidad en $2r$ se tiene a la inversa $1\le2 A_r\sum_{j\le r} A_j\ll A_r\sqrt r$.

## 3. Suceso acotado por una ventana

Condicionar a que x en $[X,bX)$ esté seleccionado. Para $1\le r\le H$ tomar la ventana de radio $w_r=\lceil 20rL\rceil$ alrededor de x, excluyendo x. Sea $F_r(x)$ el suceso de tener al menos r seleccionados a cada lado, y que para cada $1\le i\le r$ la distancia de x al i-ésimo de la derecha menos la distancia al i-ésimo de la izquierda sea al menos t. Sea $G_r(x)$ su unión con el suceso de no alcanzar r a algún lado. Son sucesos que no dependen de la selección o no de x.

Tenemos, para c fijo no negativo,
$$
 \Pr(F_H(x))\gg_c X^{-c}H^{-1/2},\qquad
 \Pr(G_r(x))\ll_c X^{-c}r^{-1/2}\quad(L^3\le r\le h).          \tag{4}
$$
La misma notación de probabilidad puede usarse con x condicionado o sin condicionar.

Para la primera, acoplar cada posición con una prueba de Bernoulli de parámetro fijo $p=1/\log x$ usando el mismo uniforme. Los éxitos a la izquierda sólo aumentan con respecto al modelo homogéneo, y a la derecha sólo disminuyen. El fallo del número de éxitos bajo la ley verdadera cuesta $O(e^{-c_0 H})$ por una cota binomial con parámetro inferior $1/(2L)$, para $c_0>0$ absoluto. En el modelo homogéneo ampliado indefinidamente en ambos sentidos se aplica (3), ya que las dos listas de separaciones son geométricas independientes. Si se cumple su condición y hay suficientes éxitos verdaderos en la ventana, los i-ésimos vecinos verdaderos dan diferencias al menos tan grandes. Como $(1-p)^t\asymp_c X^{-c}$, esto da la cota inferior.

Para la segunda, bajo la ley homogénea la probabilidad de $G_r$ es $\ll_c X^{-c}r^{-1/2}$ por (3) y el mismo descarte binomial. En la ventana de radio $w_r$ cada probabilidad verdadera es $p+\delta$ con $|\delta|\ll r/(XL)$ por derivación. Bajo la ley homogénea el cociente de probabilidades de una posición, verdadera entre homogénea, es $1+U$ con
$$
        \mathbb E U=0,\qquad |U|\ll r/X,\qquad
        \mathbb E U^2=\frac{\delta^2}{p(1-p)}\ll\frac{r^2}{X^2 L}.
$$
Tomando $s=\lceil L\rceil$, tenemos $s|U|=o(1)$, de modo que $(1+U)^s\le1+sU+O(s^2 U^2)$ uniformemente por Taylor. Así el producto Z de cocientes en la ventana satisface
$$
               \mathbb E_{\rm hom} Z^s
                 \le \exp(O(s^2r^3/X^2))\le2 .
$$
Por Hölder la probabilidad verdadera de $G_r$ es a lo sumo
$2^{1/s}\Pr_{\rm hom}(G_r)^{1-1/s}\ll_c X^{-c}r^{-1/2}$.
Nótese que el corte con exponente $2/3-\varepsilon$ permite el cambio de ley con error multiplicativo acotado incluso para un suceso raro.

## 4. El segundo momento

Sea A el número de x seleccionados en $[X,bX)$ con $F_H(x)$. Por (4),
$$
                       \mathbb E A\gg_c X^{1-c}H^{-1/2}/L.    \tag{5}
$$
Los indicadores correspondientes a $x<y$ son independientes si $d=y-x>2w_H$. Si $d<100 L^4$, la suma de todas estas esperanzas de productos es $O(L^4\mathbb E A)$ cobrando a x. Para las demás distancias hasta $2w_H$ usar
$$
                    r=\min(h,\lfloor d/(61L)\rfloor).
$$
Entonces $L^3\le r\le h$ y $2w_r<d$. Cada $F_H$ implica $G_r$ para su propio centro. Las dos condiciones de ventana menor son independientes pues están en conjuntos disjuntos de posiciones, también al exigir la inclusión de los centros. Las esperanzas de los productos valen a lo sumo $O_c(X^{-2c}/r)$ por (4), omitiendo los factores por los centros. Al sumar en d se obtiene
$$
 \operatorname{Var}(A)
       \ll_c L^4\mathbb E A+
                X^{1-2c}(L^2+HL/h).                          \tag{6}
$$
Si $0\le c<2/3$, tomar $\varepsilon$ tan pequeño que $2/3-c-\varepsilon/2>0$. El primer término al dividir por $(\mathbb E A)^2$ decrece como una potencia negativa de X por (5). El segundo queda
$$
       \ll_c X^{-1/3+3\varepsilon} L^4 ,
$$
también sumable sobre las escalas geométricas. Por Chebyshev y Borel–Cantelli casi seguramente se tiene $A\ge(\mathbb E A)/2$ en todas las escalas suficientemente grandes.

## 5. Saltos largos y final

Casi seguramente para cada intervalo entero $I\subset[3,10X]$ el número de seleccionados difiere de su media en a lo sumo $\sqrt{|I|}L$ para todas las escalas X suficientemente grandes. En efecto la desigualdad de Hoeffding da probabilidad de fallo $O(X^2\exp(-2 L^2))$ tras la unión. Incluir el dos cuesta a lo sumo uno.

Tomar $x=a_j\in[X,bX)$ y $i>H$ con $i<j$. Escribir $u=x-a_{j-i}$ y $v=a_{j+i}-x$. Si $v-u<t$, los intervalos de enteros $[x-u,x)$ y $(x,x+u+t]$ tendrían el primero i seleccionados y el segundo al menos i. Pero la diferencia de sus medias, izquierda menos derecha, es
$$
            \gg u^2/(XL^2)-O(t+1).
$$
En efecto se emparejan $x-l,x+l$ para $1\le l\le u$, omitiendo a lo sumo un par que toca el dos, y la derivada de $1/\log z$ tiene valor absoluto al menos una constante por $1/(XL^2)$ en $[3,10X]$. Las posiciones finales sólo cuestan t. Como $u\ge i>H$, el término positivo domina $O(t+1+\sqrt u L)$, contradicción. Así todos los saltos largos pasan la prueba. Para x contado por A se obtiene $H_j\ge t$ y (5) da al menos $X^{2/3-c-\varepsilon/2-o(1)}$ centros válidos.

A la inversa, un centro con $H_j\ge t$ requiere $G_h(x)$, incluso si en la ventana no hay suficientes puntos. Por (4) el número esperado de candidatos es $O_c(X^{2/3-c+\varepsilon/2})$. El caso de sucesión finita tiene probabilidad nula por la estimación de intervalos. Para $c>2/3$ elegir $\varepsilon$ pequeño demuestra ausencia final casi segura por sumación. Para $0\le c<2/3$ aplicar Markov para descartar que haya más de $X^{2/3-c+\varepsilon}$, con la misma conclusión de ausencia de fallos a partir de cierta escala aleatoria.

Intersectar los sucesos de probabilidad uno para c y $\varepsilon$ racionales en los rangos usados, incluyendo $c=0$. Cada intervalo $[Y,2Y)$ grande contiene una de las ventanas de razón $5/4$ y queda dentro de una de razón tres de las escalas consideradas. Los logaritmos difieren de $\log Y$ en $O(1)$, así que por aproximación de c a ambos lados se obtienen (2) para todo c del intervalo indicado y la primera parte de (1). Para cero se usa el propio umbral entero uno. La concentración para intervalos también da $\#\{j:a_j\le Y\}\sim Y/\log Y$ casi seguramente por suma de las medias, de modo que $\log a_j\sim\log j$. Esto termina (1).

## 6. Qué falta para los primos

Los pasos con independencia no se desprenden del teorema de los números primos. Para transferir el criterio inferior se necesitaría, por ejemplo, obtener en infinitos bloques centros suficientes con las primeras H comparaciones, y que alguno de ellos sobreviva al régimen largo. El segundo momento utiliza que los candidatos a distancia grande se comportan independientemente y controla los cercanos por ventanas menores. El régimen largo se sigue de una cota de discrepancia simultánea en dos intervalos móviles, con término principal medido mediante la derivada de $1/\log x$. No se ha probado la simultaneidad necesaria para centros primos.

En [carrera](carrera.md) se da una caracterización determinista de todos los saltos por conteos, incluyendo una convención necesaria al agotarse los primos de la izquierda. Permite precisar la escala crítica de este modelo y tratar los centros excepcionales sin escoger saltos de antemano.
