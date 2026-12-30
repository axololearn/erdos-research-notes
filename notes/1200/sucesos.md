# Una criba con información parcial de las intersecciones

30 de diciembre de 2026 UTC. [Fuentes](frontera.md). Para intentar construir cubiertas corrigiendo un centro con clases independientes, interesa la distribución de los supervivientes del centro en otras clases. Los errores de distribución recuperados en la bibliografía no vienen con pesos exponenciales en la cantidad de factores primos. El modelo siguiente admite errores sin tales pesos.

## 1. Hipótesis y resultado

Sea $X\to\infty$ y $P$ una selección de primos hasta X, con $\sum_{p\in P}1/p\le K+o(1)$, $K\ge0$ fijo. Sea $\mathcal D$ el conjunto de productos de primos distintos tomados de P, incluido 1. En un espacio de probabilidad cualquiera, que puede cambiar con X, se dan sucesos $A_p$ para $p\in P$. Para $d\in\mathcal D$ escribir $A_d=\bigcap_{p\mid d} A_p$, con intersección vacía igual a todo el espacio. Se supone
$$
       \sum_{d\in\mathcal D,\ d\le D} \left|\Pr(A_d)-1/d\right|
                      =o(1),\qquad
           \frac{\log D}{\log X}\longrightarrow u>0 .              \tag{1}
$$
No se exige independencia ni estructura de progresiones. Definir $a=e^{-K}$, $V(P)=\prod_{p\in P}(1-1/p)$ y $g=\Pr(\bigcap_{p\in P} A_p^c)/V(P)$. Como en [reloj](reloj.md), llamamos cotas a las funciones de a y u que acotan por debajo y por encima los límites inferior y superior de g en toda sucesión como ésta.

**Teorema.** Se conservan para g las dos cotas de [uniforme](uniforme.md), en particular
$$
            \liminf g\ge f(u+2(e^\gamma-1)a)\qquad (u>1).          \tag{2}
$$
Para $u\ge1.9999$ se conservan las dos de [retardo](retardo.md), es decir
$$
            f(u+2a)-O(a^{1.46})\le\liminf g\le\limsup g
                                \le F(u+2a)+O(a^{1.46}),           \tag{3}
$$
con constantes absolutas. Las f y F son las de la criba lineal, normalizadas como en reloj §1. La proposición tiene aplicación directa a leyes uniformes sobre conjuntos de enteros donde se dispone de una suma de errores $o(1)$ después de dividir por el tamaño del conjunto inicial.

## 2. Cotas de partida

Siempre tenemos $0\le \liminf g\le\limsup g\le e^{2K}$ pues $-\log(1-1/p)\le 2/p$. Si $u>2$ y $k=\lfloor u-1\rfloor$ se tiene además
$$
                    \limsup |g-1|\le e^{2K}\frac{K^k}{k!}.
$$
Aplicar las dos truncaciones de Bonferroni en órdenes $k-1,k$ a la ley dada y al modelo de sucesos independientes de probabilidades $1/p$. Los productos involucrados son todos $\le X^k\le D$, de modo que ambos extremos coinciden con los del modelo salvo $o(1)$ y su distancia en el modelo es a lo sumo $(\sum 1/p)^k/k!$ antes de normalizar. En particular si se restringe la selección a $p\le\log X$, el cociente normalizado tiende a uno para cualquier $u>0$ por el mismo argumento con k fijo arbitrario.

Para $0<u\le2$ vale también la cota superior $1/H_a(u/2)$ de reloj §2. Detallamos el cambio en el uso de Selberg. Fijar $0<c<u/2$ y $Y=X^c$. Tomar los mismos pesos $\lambda_j$ de reloj §2 para $j\in\mathcal D$, $j<Y$. Conservar sólo los de $\omega_0(j)\le B$ para B entero positivo fijo, donde $\omega_0$ cuenta los factores primos distintos. En particular $\lambda_1=1$. El cuadrado de la suma de los $\lambda_j\mathbf1_{A_j}$ que se mantienen mayoriza el indicador de supervivencia. En la esperanza de ese cuadrado cada término sobre la intersección $A_m$, $m=[i,j]$, tiene $m<Y^2\le D$ y para cada m hay a lo sumo $3^{\omega_0(m)}\le3^{2B}$ parejas de índices. Además $|\lambda_j|\le j/\varphi(j)\le e^{2K+o(1)}$. Por (1) la esperanza difiere en $o(1)$ de la del modelo independiente para K y B fijos.

En el modelo, restituir todos los términos al cuadrado expandido cuesta en valor absoluto a lo sumo
$$
   e^{4K+o(1)}\sum_{m\in\mathcal D,\ \omega_0(m)>B}
                   \frac{3^{\omega_0(m)}}m
       \le 2^{-B} e^{10K+o(1)}
$$
por producto euleriano. La esperanza sin truncación es $1/\sum_{m\in\mathcal D,\ m<Y}1/\varphi(m)$ por la identidad de Selberg. Normalizar, tomar límite superior, dejar crecer B y después $c\uparrow u/2$. La comparación del denominador en reloj §2 sólo depende de P y da lo afirmado.

## 3. Recursión sin sesgo por las intersecciones mal aproximadas

Para $u>1$ se mantiene la regla (3) de reloj. Para probarla introducir de menor a mayor los primos $p>\log X$. Denotar por $g_p$ la probabilidad condicional de evitar los primos anteriores dado $A_p$, dividida por el producto $V_{<p}$ de los factores anteriores. Si $\Pr(A_p)=0$ darle valor uno. Siempre $0\le g_p\le 1/V(P)$. Por la estimación para los primos hasta $\log X$ de §2, por el coste $o(1)$ de sustituir $\Pr(A_p)$ por $1/p$ en la suma de las bajas y por telescopía de productos se tiene
$$
       g=1+\sum_{p>\log X,\ p\in P}\frac{V_{<p}}{pV(P)}(1-g_p)+o(1).    \tag{4}
$$
Para cada primo de la suma definir
$$
      R_p=\sum_{d\in\mathcal D_{<p},\ dp\le D}
                            |\Pr(A_{dp})-1/(dp)| ,
$$
usando sólo productos de primos anteriores. Así $\sum_p R_p=o(1)$ ya que $p$ es el mayor factor del producto $dp$. El sumando con $d=1$ figura siempre para X grande. Descartar los primos con $pR_p>\epsilon_X$, donde $\epsilon_X\to0$ suficientemente despacio. Cuestan masa recíproca $o(1)$ de modo que se les puede dar $g_p=1$ en (4). Para los demás $\Pr(A_p)=(1+O(\epsilon_X))/p$ y
$$
 \sum_{d\in\mathcal D_{<p},\ dp\le D}
       |\Pr(A_d\mid A_p)-1/d|
 \le \frac{R_p}{\Pr(A_p)}
          +O(\epsilon_X)\sum_{d\in\mathcal D}\frac1d
 =o_K(1)
$$
uniformemente. Se ha usado $\sum_{d\in\mathcal D}1/d\le e^{K+o(1)}$.

Para una subsucesión de esos primos con
$v_p=\exp(\sum_{q\in P,\ q\ge p}1/q)\to v$ se tiene $p\le X^{1/v+o(1)}$ por Mertens y la masa previa es a lo sumo $\log(1/(av))+o(1)$. La ley condicional satisface (1) para
$$
        X'=\max\{p,X^{1/v}\},\qquad D'=\min\{D/p,X^{u-1/v}\}.
$$
En efecto el nuevo cociente de logaritmos tiende a $uv-1>0$. Toda pareja de cotas $l,h$ para el problema general de §1 da por tanto
$$
           l(av,uv-1)\le\liminf g_p\le\limsup g_p\le h(av,uv-1).
$$
Las cotas incluyen uno por el modelo independiente. Para cotas de Borel localmente acotadas, el paso de (4) a las integrales de reloj §3 vale ahora literalmente por Fatou, incluyendo los primos descartados a los que dimos valor uno. Las nuevas cotas son
$$
         1-\int_1^{1/a}(h(av,uv-1)-1)\,dv,\qquad
         1+\int_1^{1/a}(1-l(av,uv-1))\,dv.                           \tag{5}
$$

## 4. Cierre de las dos comparaciones

Iniciar $l_0,h_0$ con las mejores de las cotas de §2. Definir $l_{j+1},h_{j+1}$ tomando las mejores entre las de índice j y (5) cuando $u>1$. Estas funciones son de Borel y localmente acotadas ya que se conservan las cotas triviales y se usa integración de funciones de Borel acotadas en compactos.

Para aplicar uniforme §§2–3 basta ajustar el mayorante inicial. Restringirse a $b\le a\le1$ con $b>0$ arbitrario. El error inferior está acotado por uno y el superior por $b^{-2}$. Por tanto en uniforme §3 se puede reemplazar $2E$ por $b^{-2}$ pues los argumentos de las integrales sólo usan valores de $av\ge b$. Haciendo crecer j se obtiene (2) y su versión superior.

Para aplicar resto §§2–4 y retardo, la única diferencia es que no hemos partido de $l_0=f,h_0\le F$. En cambio para todo $b>0$ fijo y $b\le a\le1$, la suma de los dos errores positivos
$$
       (f(w+2a)-l_j(a,w))_+ +(h_j(a,w)-F(w+2a))_+
$$
es $\ll_b e^{-w}$ para $w\ge U-1$, $U=1.9999$. En efecto para $w>2$ se usa Bonferroni con $k=\lfloor w-1\rfloor$ en §2 y $f\le1\le F$. Para $w\le2$ bastan las cotas triviales.

Así para $a\ge.00005$ se mantiene (2) de resto con constante absoluta tomando $b=.00005$. Para $a<.00005$ la misma desigualdad se conserva por §2, (5) y $l_j\ge0$, usando la cota anterior a b fijo para la dominación antes de pasar al límite j. Al iniciar los mayorantes de resto §4 se toma $q_0(w)=C_b e^{-w}$ con constante dependiente de b en lugar de $b^{-p}(F-f)$. Retardo §1 absorbe tal constante al dejar crecer j por el factor $\lambda^j$. Así (3) conserva constantes absolutas.
