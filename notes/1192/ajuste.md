# Una corrección de menor grado en todos los órdenes

29 de diciembre de 2026 UTC. Se amplía [órdenes](ordenes.md) con las propuestas de [cambio de derivada y sustracción](../review-1192-ordenes.md) y de [separación de la diagonal](../review-1192-wick.md). Se conservan sus hipótesis y notación, incluida la normalización $H=r!$ y $L=a!b!$. Se obtiene
$$
                          K>H(2H-L)+2L^2/15.                         \tag{1}
$$
Para orden tres [radial §6](radial.md) da más. Suponer lo contrario en (1) y poner
$$
 x=L/H,\qquad \delta=2Hx^2/15,\qquad \eta=\delta/(2H)=x^2/15.
$$
En particular $x\le1/2$ y $\eta\le1/60$.

## 1. Elección de variables y proyección central

Se conservan X, W y U. Poner
$$
 t=19/15,\quad h=1+(t-1)^2,\quad \theta_0=(r-1)h+1,\quad
 Y=\sum_{j\in A}(t-rsj)x_j e^{ij\theta},\quad
 F=X^{a-1}\overline X^{b-1},\quad V=F(|Y|^2-\theta_0).
$$
La prueba central con $g(y)=t-y$ da $\int_IW^{r-1}|Y|^2\ge hH-o(1)$. Con $g=1$ conservar el producto exacto $\sqrt H A_s^r$ para obtener $\int_I W^r\ge H A_s^{2r}-o(1)$. Por [órdenes (4)](ordenes.md),
$$
 \int_J |U|^2\le\delta+o(1),\quad \int_I W^r\le H+\delta+o(1),
 \quad A_s^r\le 1+\eta+o(1).
$$
La última usa $2(A_s^r-1)\le A_s^{2r}-1$. Por Cauchy, ignorando en I los términos de orden menor que $2r$,
$$
 \int_I U\overline V\ge hH-o(1),\qquad
 \int_I |V|^2\ge h^2H^2/(H+\delta)-o(1)\ge h^2(H-\delta)-o(1).
$$

## 2. Términos de grado reducido

En el promedio logarítmico,
$$
 \left[\int W^{k-1}|Y|^2\right]=(r/k+h-1)[M_k]+o(1).
$$
Esto usa la media de $(t-ry/k)^2$ en la ley gamma de parámetro $k/r$. Al desarrollar $U\overline V$, la parte de coeficiente $r/k$ da a lo sumo $[M_r]-H+o(1)$ por [órdenes (5)](ordenes.md). La parte con $h-1$ usa
$$
 \sum_l(-1)^l p_l M_{r-l}\le M_r-H+L+o(1).
$$
En efecto, el coeficiente de $u_j$ cuenta emparejamientos en un tablero de lado r evitando un único rectángulo $a\times b$. No supera $C_{r,j}$ y para $j=0$ hay exactamente L, porque las a filas deben ocupar las a columnas complementarias. Además
$$
             \int U\overline F=\sum_l(-1)^l p_l M_{r-1-l}\ge-o(1)
$$
por el mismo recuento en el tablero de lado $r-1$, en el que aún cabe el rectángulo. Al restar el arco central resulta
$$
                    \left[\int_J U\overline V\right]\le-L+h\delta+o(1).
$$
En la norma de V, la corrección por $\theta_0$ en todo el círculo es
$$
 -2\theta_0(h+1/(r-1))[M_{r-1}]+\theta_0^2 [M_{r-2}]+o(1)
    \le -GH+o(1),\qquad G=\frac{\theta_0^2}{r(r-1)}.
$$
Se ha usado $M_{r-1}\ge (r-1)M_{r-2}-o(1)$ por comparación término a término en [órdenes (3)](ordenes.md), y $M_{r-2}\ge(r-2)!-o(1)$. También $G\ge h^2$ pues $h<2$.

## 3. Coste de la norma principal

En $\int |F|^2|Y|^4$ separar las parejas con el mismo multiconjunto. Su masa sin multiplicador es $HA_s^r+o(1)\ge H-o(1)$ por la estimación de repeticiones. Para las demás parejas el argumento de [órdenes §4](ordenes.md) usa ahora $t^2-2ty+\beta y^2$, $0\le\beta\le1$. La norma gamma al cuadrado es
$$
             t^4-4t^3+8t^2+4(t^2-6t)\beta+24\beta^2.
$$
Por convexidad y los dos extremos está acotada por $A_*=369481/50625$. Las parejas restantes cuestan así en promedio a lo sumo $A_*(H-L+\delta)+o(1)$.

Para la diagonal tomar Z de ley $\Pr(Z=sj)=x_j^2/A_s$, y T suma de r copias independientes. Como en [radial §4](radial.md), $1/(1+\eta)-o(1)\le\mathbb E T\le1+2\eta+o(1)$ y $\mathbb E(T^2)\le2+4\eta+o(1)$, usando $R_r(n)/H$ en lugar de $r(n)/6$. Escribir
$$
 g=t-1+\eta,\qquad B=1+(t-1)^2/r+7\eta.
$$
Entonces $|v|=|\mathbb E(t-rZ)|\le g+o(1)$ y
$$
 u=\mathbb E(t-rZ)^2=t^2-2t\mathbb E T+r\mathbb E(T^2)-(r-1)(\mathbb E T)^2
                  \le rB+o(1),
$$
pues $2t+4r+2(r-1)\le7r$. El cuadrado en la definición de u está dentro de la esperanza.

Promediar las dos posiciones con multiplicador antes de emparejar. La contribución por pareja de permutaciones es así no negativa y se pueden contar las H permutaciones aun con repeticiones. Deshacer el promedio y distinguir intersecciones de dos, una o cero posiciones entre las dos parejas marcadas da un coste diagonal a lo sumo
$$
 HA_s^r \frac{2u^2+4(r-2)uv^2+(r-2)(r-3)v^4}{r(r-1)}
 \le HD+o(1),\qquad
 D=(1+\eta)\left(\frac{2r}{r-1} B^2+4Bg^2+g^4\right).
$$
Las multiplicidades del numerador cuentan las elecciones ordenadas de la segunda pareja marcada tras fijar la primera.

## 4. Cierre racional

Como $L>h\delta$, Cauchy sobre J exigiría
$$
 (L-h\delta)^2\le\delta\{HD+A_*(H-L+\delta)-GH-h^2(H-\delta)\}.
$$
Al cancelar $h^2\delta^2$ resulta
$$
 \frac{15}2=\frac{L^2}{H\delta}
 \le D+A_*-G-h^2-(A_*-2h)x+2A_*\eta.
$$
Para $2\le r\le13$, cotas superiores en milésimas del miembro derecho, por sustitución racional, son respectivamente
$$
 7454,\ 6723,\ 6981,\ 7143,\ 7307,\ 7367,\ 7408,\ 7417,\ 7419,\ 7414,\ 7407,\ 7400.
$$
Para $r\ge14$ usar $G\ge h^2$, omitir el término negativo en x y tomar todos los factores de D y $\eta$ en $r=14$, pues decrecen. Se obtiene menos de $7.471$. Todas las cotas contradicen $15/2$. [Cálculo reproducible](../../experiments/1192/momentos.py).
