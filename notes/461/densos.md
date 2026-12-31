# Una proporción lineal en la anchura para las brechas de un fallo

31 de diciembre UTC. [Notación y antecedentes](frontera.md). Para I uniforme en las T posiciones, sea $\delta=\Pr(X_I>T)$. Probaremos con constantes absolutas $c,C>0$ que
$$
        \Pr(X_I\ge T^{1-u})\ \ge\
            c u-u^{-C}\delta^{c u^2},\qquad 0<u\le1/2,        \tag{1}
$$
para T suficientemente grande según u. En particular sobre **cualquier** sucesión con $f(n,T)/T\to0$, sin suponer normalización, la proporción límite inferior es al menos $cu$ para todo u en ese rango. Se puede descartar además una proporción que tiende a cero por encima de T, porque cada valor mayor que T se presenta una sola vez. La conclusión no es la cota lineal pedida para el número de valores distintos.

## 1. Un conjunto de divisores con muchos múltiplos

Escribir $L=\log T$, $G=\gamma L$ con $0<\gamma<1/10$ fijo por ahora, $s=1/G$, $z=\exp G$. Usaremos [los pesos de Jordan](jordan.md)
$$
             w(d)=T^{-s}J_s(d)=(d/T)^s
                         \prod_{p\mid d}(1-p^{-s}).
$$
Considerar los d libres de cuadrados que cumplen
$$
       G\le\log(T/d)\le C_0G,\qquad
       p^2\prod_{\substack{q\mid d\\q>p}}q\le T
                      \quad(p\text{ primo},\ p\mid d),         \tag{2}
$$
donde $C_0$ será absoluto y q sólo recorre primos. Denotar la colección por $\mathcal D$. Entonces para T suficientemente grande según $\gamma$,
$$
                  \sum_{d\in\mathcal D} w(d)/d\gg\gamma.       \tag{3}
$$

En efecto, decir que x tiene divisores z-densos significa que la razón entre consecutivos no excede z. Por [Saias, teorema 1, en la forma (2) citada por Weingartner](https://arxiv.org/pdf/1405.2585), para $A\ge1,z\ge2$ su número hasta A cumple
$$
              D(A,z)\asymp A\log z/\log(Az).
$$
Además la propiedad equivale a que cada primo p de x sea a lo sumo z por el producto de las potencias exactas de los primos divisores de x estrictamente menores que p. En efecto si falla hay una brecha hasta p. Recíprocamente al añadir una nueva potencia prima se unen las listas de divisores anteriores multiplicadas por las potencias sucesivas de p y no se abre una brecha mayor.

Tomar $A=T/z$ y escoger x uniforme entre los $D(A,z)\asymp\gamma A$ enteros. Si $p^j\mid x$, entonces $x/p^j$ tiene divisores $zp^j$-densos por la caracterización. La razón de los dos recuentos da
$$
             \Pr(p^j\mid x)\ll p^{-j}(1+j\log p/G).
$$
Sólo interesa $p^j\le A$ y los denominadores logarítmicos coinciden. Asimismo $\mathbb E\log(A/x)=O(1)$ uniformemente para T suficientemente grande según $\gamma$, sumando el cociente $D(Ae^{-a},z)/D(A,z)$ a través de los enteros $0\le a\le\log A$. Hasta $(\log A)/2$ es $O(e^{-a})$ y en el resto basta $O(e^{-a}/\gamma)$.

Dado x sortear $d\mid x$ con pesos $J_s(d)/x^s$. Por [Jordan §3](jordan.md) y el recuento precedente,
$$
 \mathbb E\log(x/d)\ll\sum_{p,j\ge1}
          (\log p)e^{-sj\log p}p^{-j}(1+j\log p/G)\ll G .
$$
La suma se toma para p primo. Para j al menos dos basta convergencia absoluta, y para $j=1$ Mertens en bandas unitarias de $\log p/G$. Por Markov, al menos la mitad de la masa cumple simultáneamente $x\ge A/2^{C_0}$ y $\log(T/d)\le C_0G$ con $C_0\ge10$ absoluto suficientemente grande. Para d libre de cuadrados se cumple automáticamente la segunda condición en (2), pues para cada primo p de d
$$
                p\le z\,(x/d)\prod_{q\mid d,\ q<p}q
                  \le (T/d)\prod_{q\mid d,\ q<p}q.
$$
Aquí $x/d$ incluye todas las copias de los primos pequeños no usadas por d.

La probabilidad de cada d con la restricción sobre x es a lo sumo
$$
    \frac{(A/d)J_s(d)}{D(A,z)(A/2^{C_0})^s}
          \ll\gamma^{-1} w(d)/d,
$$
pues $(T/A)^s=e$. La masa de $w(d)/d$ en los d hasta T con cuadrados es $o(1)$ para $\gamma$ fijo. En efecto si $p^2\mid d$, entonces $w(d)\le (1-p^{-s})$ y su suma armónica es $O(L/p^2)$, lo que por sí solo no da $o(1)$ para p fijo. En lugar de ello fijar la potencia exacta $p^j$, $j\ge2$. Para $V\ge1$ se tiene
$$
              \sum_{m\le V} J_s(m)/m\le2 V^s
$$
por el conteo de $\lfloor V/m\rfloor\ge V/(2m)$ y la identidad de Jordan. Por multiplicatividad la masa de d con esa potencia exacta es a lo sumo $2(1-p^{-s})p^{-j}$. Sumando resulta $O(1/G)$. Esto prueba (3).

## 2. Coste de las posiciones excepcionales

Para $b\le T$ libre de cuadrados poner $a(b)=\prod_{p\mid b}(1-p^{-s})$. En cualquier intervalo de longitud real M con $1\le M\le T$, tomando B uniforme entre sus enteros positivos (intervalos semiabiertos contenidos en los reales no negativos), vale
$$
 \mathbb E\left(\sum_{\substack{b\le\sqrt M,\ b\mid B\\ b\ \text{libre de cuadrados}}}
                         a(b)\right)^2
       \ll\prod_{p\le T}\left(1+\frac{2a(p)+a(p)^2}{p}\right)
       \ll\gamma^{-C}.                                      \tag{4}
$$
En efecto cada mcm de dos candidatos es a lo sumo M. Por tanto la probabilidad de divisibilidad es a lo sumo cuatro veces su inverso, y se puede ampliar la suma positiva para factorizarla. Por Mertens la suma de $a(p)/p$ es $O(1+\log(1/\gamma))$, separando en z y usando $a(p)\le s\log p$ por debajo.

Formar con los primos de cada d en (2), en orden decreciente, bloques sucesivos de producto b, empezando con prefijo $D=1$. Se incluyen tantos primos consecutivos como sea posible sujetos a $b\le\sqrt{T/D}$ y se actualiza $D\gets Db$. Por (2) siempre entra al menos un primo si quedan factores. El producto de dos bloques sucesivos excede la raíz usada al inicio del primero. Así dos pasos reducen a menos de la mitad el logaritmo de la longitud disponible. Como el logaritmo al acabar aún es al menos G, basta con
$$
                 K=2\lceil\log_2(1/\gamma)\rceil+1
$$
pasos, rellenando con bloques de producto uno.

Sea E un subconjunto de las posiciones de densidad $\delta$. Trabajar sólo con los caminos construidos, tomando la unión de sus prefijos y contando una vez cada historial. A profundidad k cada prefijo D determina su historial de modo único. Basta aplicar la misma regla al producto D. Los bloques anteriores al último no vacío siguen siendo máximos porque el siguiente primo aún está presente en D, y de ser necesario se rellena con unos hasta k. En consecuencia el producto de sus pesos es $a(D)$ y la masa en esa profundidad es
$$
      M_k=\sum_D a(D)\Pr(D\mid n+I)
           \le 2\prod_{p\le T}(1+a(p)/p)\ll \gamma^{-C}.
$$
Escribir $E_k$ para la misma suma restringiendo a $I\in E$ junto a la condición de divisibilidad. Para cada D, al condicionar en $D\mid n+I$ los cocientes son uniformes en un intervalo de longitud real $T/D$. Denotar por $\delta_D$ la probabilidad condicional de E. Se tiene
$$
 E_{k+1}\ll\gamma^{-C}\sum_D a(D)\Pr(D\mid n+I)
                               \sqrt{\delta_D}
        \le\gamma^{-C'}\sqrt{E_k}.
$$
La primera desigualdad usa (4) con Cauchy contra el indicador de E en cada D y la segunda usa Cauchy en D junto con la cota de $M_k$. Al iterar desde $E_0=\delta$ los exponentes en los factores de pérdida suman menos de dos veces el exponente de un solo paso. Como $2^{-K}\ge\gamma^2/8$ y $w(d)\le a(d)$, se obtiene
$$
       \frac1T\sum_{i\in E}\sum_{d\in\mathcal D,\ d\mid n+i}w(d)
           \le \gamma^{-C''}\delta^{\gamma^2/8}.                \tag{5}
$$

## 3. Conclusión

Para todas las posiciones sin restricción, el mismo miembro izquierdo vale al menos la mitad de (3) por conteo de múltiplos. Retirar por (5) las posiciones con $X_i>T$. En las restantes, cada d que contribuye divide $X_i$ pues $d<T$. Obliga a $X_i\ge T\exp(-C_0G)$ y el peso total es a lo sumo $(X_i/T)^s\le1$ por Jordan. Tomando $\gamma=u/C_0$ obtenemos (1) al ajustar las constantes.

## 4. También con un corte inferior en los primos

La misma proporción lineal en u se puede obtener con cualquier corte fijo $T^\theta$, $0<\theta<1$. Más precisamente, si sólo se supone $\Pr(X_I>T)=o(1)$, para cada $\theta,u$ fijos en $0<\theta<1,\,0<u\le1/2$ se tiene
$$
     \liminf\Pr(s_{T^\theta}(n+I)\ge T^{1-u})
          \ge c_\theta\min(1,u/\theta),\qquad
     \log c_\theta=-(1+o(1))\theta^{-1}\log(1/\theta)
                              \quad(\theta\downarrow0).         \tag{6}
$$
El orden logarítmico de la **constante uniforme en u** es óptimo por [Foundation-0, §3](https://github.com/Foundation-0/math0/blob/f19431067fd71efa4540faccb4a250ad9f1cebfe/studies/erdos-open-progress-2/erdos_461/PROOFS.md). En efecto su cota superior en $n=0$ para cada u fijo, donde $X_I\le T$, tiene el factor $1-u$ en lugar de uno. Dejar u fijo al tomar el límite en $\theta$ y después hacer $u\downarrow0$. Para u fijo no pretendemos optimizar el factor $1-u$.

Por monotonía basta tratar $\theta$ pequeña. Poner
$$
  \eta=(\log(1/\theta))^{-1/2}<1/10,\quad
  k=\lceil(1+\eta)/\theta\rceil,\quad
  r=(1-\eta/2)\theta,\quad a=(1-r)/k,\quad h=\eta\theta/40.
$$
Tomar k primos distintos sucesivamente. Si $v$ es el desvío de la suma de los exponentes $\log p/L$ ya elegidos respecto del número de elecciones por a, restringir el siguiente exponente a $[a-v-h,a-v+h]$.
Así el nuevo desvío es de módulo a lo sumo h y cada exponente pertenece a $[a-2h,a+2h]\subset[\theta/2,r-h)$, usando $a\le\theta/(1+\eta)$. El exponente residual $b=\log(T/d)/L$ para el producto d queda entre $r-h$ y $r+h<\theta$. La suma de $1/p$ para cada elección, descartando los primos previos, es al menos $c_1\eta$ con $c_1>0$ absoluto por Mertens, para T grande según $\theta$. El peso total $1/d$ sobre las tuplas ordenadas es por tanto al menos $(c_1\eta)^k$.

La proporción de posiciones excepcionales en las progresiones de paso d, en media con esos pesos, tiende a cero. En efecto aplicar §2 con un primo por paso y a(b) sustituido por uno para el primo elegido. Cada paso entra en la raíz de la longitud disponible pues su exponente es menor que el residual incluso al final. En (4) basta la suma acotada de recíprocos en $[T^{\theta/2},T^\theta]$. Los prefijos ordenados pueden tener multiplicidad hasta $k!$, acotada para $\theta$ fijo. Por tanto el coste de E en media es $O_\theta(\delta^{2^{-k}})$. Reemplazar el peso $1/d$ por la proporción de múltiplos no cambia los límites, pues $T/d\ge T^{r-h}$.

Los cocientes de cada progresión forman un intervalo de talla entera $M=T/d+O(1)<T^\theta$ para T grande. En él $s_M(v)>M$ implica $X_i\ge d\,s_M(v)>T$ porque $M+1>T/d$ si M es el piso o el techo y $dv=n+i$. Así (1) con $u'=\min(1/2,u/(2\theta))$ da, en media, proporción inferior al menos $cu'$ de valores con $s_M(v)\ge M^{1-u'}$.
En efecto el término de pérdida tiende a cero por Markov o concavidad, con ambos parámetros fijos. Estas posiciones satisfacen
$$
           s_{T^\theta}(n+i)\ge d\,s_M(v)\ge
             (1+o(1))T^{1-bu'}>T^{1-u}.
$$
Descartar las excepcionales, de peso o(1). En una posición restante el número de tuplas posibles no supera $(2/\theta)^k$ pues el producto de todos sus primos distintos de la banda es a lo sumo T. Dividiendo el total obtenido por ese máximo queda (6) con $c_\theta=(c/2)(c_1\eta\theta/2)^k$ para $\theta$ pequeña.

## 5. Salto entre una fila ordinaria y una excepcional

Se obtiene esta disyuntiva para la escala crítica $G=G_*$ de [Jordan §5](jordan.md), en una falla normalizada. Sortear d con la marginal de $\nu_G$ y, dado d, escoger dos posiciones $i,j$ uniformes independientes en la progresión de múltiplos de d. Fijado $0<u\le1/2$, existe $\kappa(u)>0$ tal que para todo T suficientemente grande de la sucesión, se cumple al menos una de las siguientes.

* $\Pr(0\le g_I\le uG)\gg u$ para la posición uniforme original, con constante absoluta.
* $\Pr(X_i<T,\ X_j>T\exp(CG))\ge\kappa(u)$, para cualquier C positivo fijado de antemano. El umbral de T puede depender de C.

Para verlo, restringir a los d con $G/10\le\log(T/d)\le 3G$. Por la ley exponencial y $\nu_G(X_i<T)=1/2+o(1)$, esta banda conserva masa al menos $1/4$ de parejas $(d,i)$ ordinarias. Sea $a_d$ la proporción de ordinarias en la progresión completa. Fijar un $\epsilon>0$ tan pequeño según u que en (1) con $u'=u/4$ y $\delta\le\epsilon$ quede al menos $cu'/2$ como cota inferior y que $\epsilon<cu'/4$.

Si la masa ordinaria en la banda con $1-a_d>\epsilon$ es al menos $1/8$, la segunda posición es excepcional con probabilidad conjunta al menos $\epsilon/8$. Por [Jordan §5](jordan.md) se pueden descartar las que tengan etiqueta en $[T,T\exp(CG)]$ con pérdida $o(1)$.

Si no, al menos $1/8$ del peso de d está en esa banda con $1-a_d\le\epsilon$. Aplicar (1) al intervalo de cocientes de talla M como en §4. Su proporción excepcional es a lo sumo $\epsilon$ y una fracción $\ge cu'/4$ de las posiciones es ordinaria con $X_i\ge d M^{1-u'}\ge T\exp(-uG)$. La masa de esas posiciones bajo $\nu_G$ es a lo sumo su proporción original más $o(1)$, por la marginal $e^{-g_i/G}/T$ de las ordinarias antes de normalizar y de añadir el borde $d=T$. Esto da la primera alternativa. En particular, si $g_I/G$ tiene un límite en distribución sin masa cerca de cero, la segunda alternativa es obligatoria para algún u fijo. Queda abierta la exclusión de tales saltos y de perfiles con cola inferior de orden al menos lineal.
