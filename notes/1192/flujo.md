# Una fracción absoluta del término factorial en el problema 1192

30 de diciembre de 2026 UTC. Segunda vuelta. Se combinan la serie de Abel de [Hong, teorema 4](https://hexagonmath.org/pdf/2612.07887v1), el polinomio de [órdenes](ordenes.md) y una desigualdad para la distribución de su argumento cerca de los ceros de Laguerre.

## 1. Enunciado

Para todo orden entero $r\ge2$ poner
$$
 a=\lceil r/2\rceil,\quad b=\lfloor r/2\rfloor,\quad e=a-b,\quad H=r!,\quad L=a!b!.
$$
Sea A una base asintótica de orden r en los enteros no negativos. Contando en $R_r$ todas las tuplas ordenadas, con repeticiones, se tiene
$$
 K:=\limsup_{X\to\infty} \frac1X\sum_{n\le X}R_r(n)^2
      >H(2H-L)+10^{-12}HL .                                      \tag{1}
$$
El interés de la constante es su independencia de r. La ganancia sobre $H(2H-L)$ es una proporción fija de HL, en lugar de una constante por $L^2$. En órdenes pequeños [ajuste](ajuste.md) y [radial](radial.md) dan más. No se prueba que K sea infinito.

Para $r<32$, (1) resulta de la ganancia $2L^2/15$ en ajuste, pues $H/L\le2^r$. Suponer $r\ge32$ y por contradicción $K\le H(2H-L)+10^{-12}HL$.

## 2. Datos de partida

Para $0<s\le1$ usar la medida de probabilidad angular y escribir
$$
 X=(s/H)^{1/(2r)}\sum_{j\in A}e^{-sj/2+ij\theta},\qquad
 Y=(s/H)^{1/(2r)}\sum_{j\in A}(1-rsj)e^{-sj/2+ij\theta},
 \qquad W=|X|^2,\quad M_k=\int W^k .
$$
Aquí X es la serie, no la variable del límite. Para $s\downarrow0$ se tiene
$$
  k!-o(1)\le M_k\le 2k!+o(1)\quad(0\le k\le r).                 \tag{2}
$$
En efecto $M_r\le K/H+o(1)$ por Abel. En [órdenes §2](ordenes.md) se probó que para todo k de ese intervalo
$$
 M_k/k!=\sum_{j\le k}\binom kj u_j/j!+o(1),\qquad
                          u_0=1,\quad u_j\ge0 .
$$
Recordemos la razón. La cobertura salvo repeticiones da $M_1\ge1-o(1)$. En dos tuplas de suma común se marcan las posiciones coincidentes hasta que las restantes no tienen valores comunes. Para dejar j libres en cada lado hay $\binom kj^2(k-j)!$ maneras de situar las parejas, de peso total $M_1^{k-j}$ por elección. La sobrecuenta por repeticiones marcadas es despreciable porque cada etiqueta marcada tiene peso individual $o(1)$ y todos los momentos hasta k están acotados. Expandir $M_1=1+(M_1-1)_++o(1)$ da los $u_j$ de la fórmula. Esto prueba (2) por monotonía de los binomiales.

Definir
$$
 p(w)=\sum_{l=0}^b(-1)^l\binom al\binom bl l!\,w^{b-l}.
$$
Para $J=\{|\theta|>\sqrt s\}$,
$$
                 \int_J W^e p(W)^2\le 10^{-12}L+o(1).             \tag{3}
$$
Es exactamente [órdenes (4) y §5](ordenes.md). En todo el círculo, al cuadrar y sustituir la expansión de momentos, los coeficientes cuentan los emparejamientos parciales que evitan dos rectángulos opuestos de tamaños $a\times b$ y $b\times a$. No superan los de $M_r$ y en el término constante se pasa de H a L. En el arco complementario a J los términos de grado inferior a r son despreciables por Hölder y $\int W^r$ aporta allí al menos $H-o(1)$ por la cobertura y la serie de prueba geométrica.

## 3. Identidad de distribución radial

Denotar por $\mathbb E_T$ el promedio en el círculo y en $-T\le v=\log s\le0$ con medida $dv/T$. Los errores subsiguientes tienden a cero cuando T crece, con r fijo. Para todo polinomio f de grado a lo sumo $r-1$ y también para su producto por el indicador de una unión finita de intervalos compactos dentro de $(0,\infty)$, se tiene
$$
       \mathbb E_T f(W)|Y|^2
          = r\mathbb E_T \int_0^W f(w)\,dw+o(1).                 \tag{4}
$$
Sea $\mathcal D=\partial_v^2-\partial_v+(s^2/4)\partial_\theta^2$. Por diferenciación de las series,
$$
 \mathcal D W= |Y|^2/r^2-W/r,\qquad
 (\partial_v W)^2+(s^2/4)(\partial_\theta W)^2=W|Y|^2/r^2.
$$
Se puede verificar la primera igualdad aplicando $\mathcal D$ a cada término de la doble suma. Las dos identidades valen incluso en los ceros. Para f suave elegir $\Phi(0)=0$ y $\Phi'(w)=w^{-1}\int_0^w f(t)\,dt$, con el valor por continuidad en cero. Resulta
$$
        r^2\mathcal D\Phi(W)=f(W)|Y|^2-r\int_0^W f(t)\,dt .
$$
Al promediar, la parte angular desaparece y los extremos en v cuestan $O_r(1/T)$ con constante dependiente de f. En efecto $\Phi(W)=O_f(1+W^r)$ y $|\partial_v\Phi(W)|\ll_f (1+W^{r-1})\sqrt W |Y|$. Tanto X como Y están acotados uniformemente en norma $2r$, usando para Y la comparación por coeficientes con X en $s/2$ antes de aplicar Parseval a la potencia r. Para los intervalos tomar aproximaciones suaves de sus indicadores con valores en $[0,1]$ y convergencia puntual, incluso en los extremos. Las estimaciones de borde son uniformes y se puede pasar al límite para cada T. Esto da (4).

Para todo entero k con $r/2\le k\le r$ también se tiene
$$
              \mathbb E_T W^{k-2}|Y|^4
                     \le 60\,\mathbb E_T W^k+o(1).               \tag{5}
$$
En $X^{k-2}Y^2$, promediar los dos lugares de Y. Para una tupla de suma $n>0$ el multiplicador con $y=sn$, $\gamma=k/r$ es
$$
       1-2y/\gamma+\beta y^2/\gamma^2,\qquad
       \beta=\frac{k(n^2-\sum n_i^2)}{(k-1)n^2}\in[0,1].
$$
Seguir [radial §3, fórmula (4)](radial.md). Sólo para las parejas de suma común $1\le n\le e^T$ prolongar la integral en $y=sn$ hasta todo el semieje positivo, usando la ley gamma de parámetro $\gamma$. Para $n>e^T$ acotar la cola de las integrales originales sin prolongarlas, por bloques diádicos. Los errores suman $o(1)$ en el promedio pues los coeficientes son acotados y $\sum_{n\le B}R_k(n)^2\ll_r(1+B)^\gamma$ por (2). La suma cero también da $o(1)$. Por Cauchy y convexidad basta acotar la norma al cuadrado en los extremos $\beta=0,1$. Sus valores respectivos son $1+4/\gamma$ y $3/\gamma^2+6/\gamma^3$, ambos a lo sumo 60.

## 4. Un intervalo con masa

Sean $\mathcal K=[r/2,3r/4]\cap\mathbb Z$, $m=|\mathcal K|\ge r/5$ y
$$
          Q(w)=\sum_{k\in\mathcal K}\frac{w^{k-1}}{(k-1)!}.
$$
Por (2) y (4),
$$
 rm-o(1)\le\mathbb E_T Q(W)|Y|^2\le2rm+o(1),\qquad
          \mathbb E_T Q(W)|Y|^4\le120r^2m+o(1),                  \tag{6}
$$
usando (5) con $k+1$ para la última. En $I=[r/4,3r/2]$ queda por lo menos $0.70\,rm-o(1)$ de la primera masa. Para cada k y $W<r/4$, comparar con el exponente $k-1-6$ en (4). El coste dividido por r es a lo sumo
$$
      2\frac{(r/4)^6}{(k-1)\cdots(k-6)}+o(1)
                       \le2(2/3)^6+o(1).
$$
Agrupar el mayor y el menor de los seis factores, y análogamente los otros. Cada producto es al menos $(r/2-1)(r/2-6)\ge(3r/8)^2$ para $r\ge32$. Para $W>3r/2$ comparar con el exponente $k-1+6$. Cada uno de los seis factores superiores es a lo sumo $3r/4+5\le15r/16$, dando coste a lo sumo $2(5/8)^6+o(1)$ tras dividir por r. Las dos cotas suman menos de $0.30+o(1)$.

## 5. Evitar los ceros del polinomio

El polinomio p es el de Laguerre mónico de grado b para el peso $w^e e^{-w}$. Poner
$$
       u(w)=w^{(e+1)/2}e^{-w/2}p(w)/\sqrt L,\qquad
       q(w)=\frac{r+1}{2w}-\frac14+\frac{1-e^2}{4w^2}.
$$
Se cumple $u''+qu=0$ y la medida $u(w)^2 dw/w$ es de probabilidad, con media $r+1$ y varianza
$$
             b(b+e)+(b+1)(b+1+e)\le0.54 r^2 .
$$
Para comprobarlo usar la fórmula de Rodrigues
$p(w)=(-1)^b w^{-e}e^w(d/dw)^b(w^{b+e}e^{-w})$.
Integrar por partes da ortogonalidad y norma al cuadrado $b!(b+e)!=L$. La recurrencia para los polinomios mónicos $p_j$ con e fijo es $w p_b=p_{b+1}+(2b+e+1)p_b+b(b+e)p_{b-1}$. Se obtiene comparando el coeficiente subprincipal y usando la razón de normas. Tomar producto interior con $p_b$ y calcular la norma tras restar el término central da los dos momentos. La ecuación diferencial se obtiene sustituyendo en $w p''+(e+1-w)p'+bp=0$, que se comprueba en los coeficientes.

En $I_*=[r/8,15r/8]$ hay masa mayor que $1/5$ por Chebyshev, pues la distancia desde la media a los extremos es al menos $7r/8-1$. Como $\log 15<3$, hay un punto con $u^2\ge1/16$. En todo $I_*$ vale $1/60\le q\le4$ y $q'<0$. Por la ecuación diferencial, $u'^2+q u^2$ decrece y $u'^2/q+u^2$ crece. Comparando con el punto hallado resulta
$$
                         u'^2+q u^2\ge 1/960 .
$$
Así donde $|u|\le\epsilon=10^{-4}$ en I se tiene $|u'|\ge1/32$. Cada componente de ese conjunto B es un intervalo de longitud a lo sumo $64\epsilon$ y, salvo en los bordes de I, contiene un cero. Entre dos ceros consecutivos en I hay distancia al menos $\pi/2$, por integración de $u''+qu=0$ contra u y la desigualdad de Poincaré con extremos cero. En todo intervalo de longitud $1/2$ hay intersección con B de longitud a lo sumo $128\epsilon$. En efecto, no puede haber dos componentes interiores y no se puede alcanzar los dos bordes.

Para cada $w\in B$, en $[w-1/2,w]$ se tiene $Q(t)\ge Q(w)/5$ por $(1-2/r)^{3r/4}>1/5$ para $r\ge32$. Por tanto para $z\ge0$,
$$
   \int_{[0,z]\cap B}Q(w)\,dw
       \le10\int_{[0,z]\cap B}\int_{w-1/2}^w Q(t)\,dt\,dw
       \le1280\epsilon\int_0^z Q(t)\,dt.                        \tag{7}
$$

## 6. Conclusión

Aplicar (4) a $Q\,1_B$ y Q. Por (7) la pérdida en B no supera $0.128$ de la masa total de (6), salvo $o(1)$. Fuera de I la pérdida no supera $0.30\,rm+o(1)$. Usando que la pérdida en B es una fracción del total,
$$
         \mathbb E_T 1_{I\setminus B}(W)Q(W)|Y|^2
                                    \ge rm/2-o(1).
$$
Por Cauchy y (6), $\mathbb E_T 1_{I\setminus B}(W)Q(W)\ge m/480-o(1)$. El complemento angular de J cuesta $o(1)$ en esta última fórmula porque Q es acotado en I y el arco se contrae. En $I\setminus B$ se cumple
$$
        w^e p(w)^2=\frac{L e^w u(w)^2}{w}
                         \ge \frac{2L\epsilon^2}{3r}Q(w).
$$
Así la media de la integral de (3) es al menos $L\epsilon^2/3600-o(1)>10^{-12}L$ para T grande, contradicción.
