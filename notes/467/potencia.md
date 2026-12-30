# Error de potencia para el parámetro virtual

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Se refuerza el argumento de [record](record.md). La potencia ligeramente superior a un medio permite cobrar los defectos en el extremo crítico con un coste del orden de $X/\log X$ cuando el producto de densidades es comparable a $1/\sqrt{\log X}$. Ésta es la escala natural de la supervivencia conjunta de dos colores al cribar hasta una potencia fija de X.

## 1. Enunciado

Para cualquier conjunto finito P de primos, poner
$$
     W_p=\prod_{q\in P,\ q\ge p}(1-1/q)^{-1},\qquad
     V_P=\prod_{q\in P}(1-1/q).
$$
Sea $D>0$ tal que
$$
                    W_p^2\log p\le D\quad(p\in P).                   \tag{1}
$$

Elegir una clase por primo y un intervalo de Y enteros con $Y\ge1$, $\log(Y+1)\ge sD$. Escribir g para la proporción de los que evitan todas las clases dividida por $V_P$. Con $f,F$ de [colas §2](colas.md), definir
$$
 \alpha=51/100,\quad a=\alpha-1/2,\qquad
 \Phi(s)=\begin{cases}(2/s)^{1+a}&0<s<2,\\
                   e^{-(s-2)/2}&s\ge2,
             \end{cases}
$$
y para $s>1$ el operador positivo
$$
  T H(s)=\int_1^\infty v^{2\alpha}H(sv^2-1)\,dv
        =\frac1{2s^{1+a}}\int_{s-1}^\infty (1+u)^a H(u)\,du .
$$
**Resultado.** Con constantes absolutas se tiene
$$
 \begin{aligned}
      g&\le F(s)+O(D^{-\alpha}\Phi(s)),&&s>0,\\
      g&\ge f(s)-O(D^{-\alpha} T\Phi(s)),&&s>1.
 \end{aligned}                                                      \tag{2}
$$
En la segunda línea $T\Phi(s)$ puede crecer al aproximarse s a uno.

## 2. Una contracción con la potencia incorporada

Para $s\ge2$ se cumple
$$
                          T^2\Phi(s)\le .98\Phi(s).                 \tag{3}
$$
En $s=2$ el operador sobre $T\Phi$ se entiende integrando sólo argumentos estrictamente mayores que uno.

En efecto, por Tonelli
$$
 T^2\Phi(s)=\frac1{4s^{1+a}}
 \int_{s-2}^\infty (1+w)^a \Phi(w)
 \int_{s-1}^{w+1}(1+1/u)^a\,du/u\,dw .
$$
Trasladar ambas variables en $s-2$ hacia abajo. La integral interior se acota por $2^a\log(1+w)$ en las nuevas coordenadas. El aumento de $(1+w)^a$ por un factor a lo sumo $(s-1)^a$ se absorbe en el factor exterior porque $s-1\le(s/2)^2$. Por la derivada logarítmica de $\Phi$,
$\Phi(w+s-2)\le\Phi(w)\Phi(s)$. Así
$$
 \frac{T^2\Phi(s)}{\Phi(s)}
 \le\frac18\int_0^\infty (1+w)^a\log(1+w)\Phi(w)dw
 \le\frac{3^a}{8}
  \left(\frac4{1-a}+\frac{\log3}{h}+\frac1{3h^2}\right)<.98,
 \quad h=1/2-a/3 .
$$
En el tramo hasta dos usar $\log(1+w)\le w$ y después $\log(1+w)\le\log3+(w-2)/3$. Bastan $\log3<1.1$, $3^a<1.012$ y $h>.496$.

## 3. Cerrar la estimación para parámetros menores que dos

Para cada $D_0$ fijo tomar el supremo M de $D^\alpha(g-F(s))_+/\Phi(s)$ para los datos de §1 con $D\le D_0$ y $s\ge2$.

Es finito. Si P es vacío no aporta nada, y en otro caso $D\ge\log 2>1/2$ y hay sólo finitas P. Por periodicidad el error de g respecto a uno es $O_{D_0}(1/Y)$.

Para $0<s<2$ afirmamos que
$$
   g\le F(s)+[1.01 M+O(1)]D^{-\alpha}\Phi(s) .                      \tag{4}
$$
Si $sD$ está acotado por una constante absoluta basta $g\le V_P^{-1}\ll\sqrt D$ por (1) en el menor primo, cuando P no es vacío. En lo sucesivo tomar $sD$ suficientemente grande en términos absolutos.

Poner $V=\sqrt{2/s}$ y $v_p=(1-1/p)W_p$. Si $V_P^{-1}<V$ basta $g<V<F(s)$. Si no, tomar p con $v_p<V\le W_p$, pues estos intervalos son consecutivos. Fijar una constante A suficientemente grande. Si $\log p\le sD/A$, la criba por los primos elegidos hasta p deja proporción normalizada a lo sumo 1.03. Para ello aplicar [Ford 3.6(a)](https://ford126.web.illinois.edu/sieve2023.pdf#page=38) con tope p y nivel $\lfloor\sqrt Y\rfloor$, dimensión uno, parámetro al menos $A/2-o(1)$ y restos normalizados $O(\log(2Y)/\sqrt Y)$ por Mertens. Así $g\le1.03v_p\le F(s)$ pues $b>1.03\sqrt2$.

En otro caso retirar p y los mayores. Los restantes satisfacen (1) con $D'=D/V^2$, pues cada producto se divide por $W_p\ge V$. Ahora $\log(Y+1)\ge2D'$. De ahí
$$
       g\le W_p(F(2)+M(D')^{-\alpha})
        \le (W_p/V)(F(s)+M D^{-\alpha}\Phi(s)).
$$
Aquí $W_p/V\le 1+2e^{-sD/A}\le1.01$ y $F(s)e^{-sD/A}\ll D^{-\alpha}\Phi(s)$ por la acotación de $(sD)^\alpha e^{-sD/A}$. Esto prueba (4).

## 4. Recursión completa y redondeos

Con $s>1$ aplicar [record §3](record.md) retirando y reponiendo **todos** los primos. En $\mathcal I_p=(v_p,W_p]$ definir $G(v)=g_p$ de la progresión para p, y uno más allá del último intervalo. En los índices de la progresión de longitud $Y_p$ se usan todos los primos anteriores, por lo que el nuevo D es $D_p=D/W_p^2$ y
$$
                 \log(Y_p+1)\ge D_p(sW_p^2-1).
$$
El nuevo parámetro es mayor que cero y la progresión es no vacía. La telescopía da
$$
 g=1-\int_1^\infty(G(v)-1)\,dv+\epsilon,\qquad
 |\epsilon|\le\sum_{p\in P}\frac{W_p g_p}{Y}
     \ll D^{-1/2}e^{-(s-1)D}.                                     \tag{5}
$$
En efecto $W_p g_p\le V_P^{-1}\ll\sqrt D$, y hay $O(e^D/D)$ primos.

Esta cota del redondeo es $O(D^{-\alpha} T\Phi(s))$ para $s>1$ y $O(D^{-\alpha}\Phi(s))$ para $s\ge2$. Para lo primero, con $r=s-1$ hay que comparar $D^a e^{-rD}$ con $T\Phi(1+r)$. Cerca de cero basta $D^a e^{-rD}\ll r^{-a}$ y en la integral de $T\Phi$ se toma $[r,2r]$. En el infinito ese mismo intervalo de integración puede reemplazarse por $[r,r+1]$, dando $T\Phi(1+r)\gg e^{-r/2}/r$. Como $D\ge\log2$ si hay redondeos, esto basta también entonces y para la segunda cota.

Para $u>0$ las funciones
$$
       (1+u)^\alpha\Phi(u),\qquad
       (1+u)^\alpha T\Phi(u)\quad (u>1\text{ en la segunda})
$$
son decrecientes por inspección de la derivada logarítmica y de la representación integral. Así en cada intervalo $\mathcal I_p$, por (4),
$$
   G(v)\le F(sv^2-1)+[1.01M+O(1)]D^{-\alpha}
                                       v^{2\alpha}\Phi(sv^2-1).
$$
En efecto, en el extremo $W_p$ esto es (4) o la definición de M y hacia la izquierda ambos términos aumentan. Comparando (5) con la identidad integral para f de [colas §4](colas.md) se obtiene
$$
       g\ge f(s)-[1.01M+O(1)]D^{-\alpha}T\Phi(s).
$$

Ahora para $s\ge2$ se usa este minorante en las progresiones de (5). De nuevo basta el valor en el extremo derecho por la segunda monotonía, pues el error se resta. Los valores $G=1$ también cumplen ambos controles. Por (3) y la identidad para F,
$$
              M\le .98(1.01M+O(1))+O(1).
$$
Esto acota M independientemente de $D_0$ y prueba (2).

## 5. Saturación en el extremo

Supongamos $\log(Y+1)=D$ y que las clases cubren todo el intervalo. Sean
$$
 \mathcal L=\{p\in P:W_p\le\sqrt3\},\qquad W_*=\prod_{p\in\mathcal L}(1-1/p)^{-1}.
$$
Para $p\in\mathcal L$, denotar por $A_p$ las posiciones de la clase de p que no reciben impactos de $P\setminus\mathcal L$, y por $J_p$ las que sólo reciben el de p en todo P. Entonces
$$
 \begin{aligned}
 \sum_{p\in\mathcal L}\frac{|A_p\setminus J_p|}{Y V_P}
       &\ll D^{-1/2},\\
 \sum_{p\in\mathcal L}\left|
       \frac{|J_p|}{Y V_P}-
       \int_{\mathcal I_p} F(v^2-1)\,dv\right|
       &\ll D^{-1/2}.                                               \tag{6}
 \end{aligned}
$$
Consideramos D grande. La suma en (5) sobre p de la cota de redondeo sigue siendo $O(D^{-1/2})$ con $s=1$.

En la extensión por unos de (5), (2) y la monotonía de §4 dan
$$
 \int_1^\infty (G(v)-F(v^2-1))_+\,dv\ll D^{-1/2}.
$$
En $1<v<1+1/D$ basta $G\ll\sqrt D$. Más allá el coste está mayorado por
$$
   D^{-\alpha}\int_{1+1/D}^\infty v^{2\alpha}\Phi(v^2-1)dv
        \ll D^{-\alpha}D^a=D^{-1/2}.
$$
La posible progresión vacía se entiende con $g_p=0$. Como $g=0=f(1)$, por (5) y la identidad integral para $f(1)$ también la parte negativa tiene integral $O(D^{-1/2})$. De aquí se sigue la segunda cota con los conjuntos de primer impacto de p en vez de $J_p$, sumando los redondeos en valor absoluto.

Para ver que cabe omitir todos los demás primos de $\mathcal L$ al mayorar el tamaño de $A_p$, en los índices de la progresión de p usar sólo $P\setminus\mathcal L$. El parámetro de coste es $D_*=D/W_*^2$, y para $v\in\mathcal I_p$,
$$
       \log(Y_p+1)\ge D_* W_*^2 (1-1/v^2).
$$
El nuevo argumento $u=W_*^2(1-1/v^2)$ es positivo y a lo sumo $W_*^2-1\le2$. Por tanto
$$
         (W_*/v)F(u)= F(v^2-1).
$$

Definir $G^*$ en esos intervalos de la misma forma que G pero usando $|A_p|$ en lugar de los primeros impactos, con el **mismo denominador** $Y_p V_P W_p$. Al aplicar (2) el cambio de producto exige multiplicar por $W_*/W_p\le W_*/v$, que es precisamente el factor absorbido en esta identidad. Además $D_*\ge D/3$, $u\ge v^2-1$, así que el control de la integral de la parte positiva sigue valiendo para $G^*$. De ahí
$\int_1^{W_*}(G^*-G)\ll D^{-1/2}$. Los redondeos se controlan como antes porque $W_pG^*\le1/V_P$.

En consecuencia, sobre las posiciones sin impacto fuera de $\mathcal L$, la suma del exceso de impactos contando desde el segundo es $O(YV_P D^{-1/2})$. El coste de retirar todas las incidencias repetidas es como máximo el doble. Esto da (6) por desigualdad triangular.

En una partición en dos colores para la que (1) se cumpla en uno de ellos al tamaño Y, se tiene en ese color $V_P\ge\sqrt{\log 2/D}$. Si además $V_P\ll D^{-1/2}$, la cota de posiciones repetidas es $O(Y/D)$. No se ha impuesto (1) ni equilibrio al otro color. La condición (1) se cumple en los máximos de [record §1](record.md) y no se presupone en la pregunta original.
