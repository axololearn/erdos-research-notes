# Una sucesión de impactos obligados de ambos colores

30 de diciembre de 2026 UTC. [Fuentes](frontera.md). Conservamos [perfil](perfil.md). Para una partición en colores P y Q de los primos hasta Y, suponer que P cubre el intervalo de longitud Y y satisface $W_p^2\log p\le T=\log(Y+1)$ en cada primo de P. Elegir cualquier clase para cada primo de Q.

## 1. Resultado

Existen constantes absolutas $c,\eta>0$ tales que, para Y suficientemente grande y $T^{1/3}\le d\le T^{2/3}$, por lo menos $cY/T$ posiciones reciben exactamente un impacto de P, por un primo p con
$$
      d\le T-\log p<2d ,
$$
y no reciben ninguno de Q hasta $e^{\eta d}$. Si además Q cubre, todas ellas han de recibir un impacto de Q en algún primo $q>e^{\eta d}\ge(Y/p)^{\eta/2}$. Sumando d diádicos, son $\gg Y\log T/T$ posiciones distintas.

Se usa que al medir dónde caen los impactos únicos de P respecto de Q, conviene restar las bandas del primer impacto en Q. Permite pagar los errores de criba en la escala del peso que todavía no ha recibido impacto en Q.

## 2. Criba con una condición de otro color

Sea $H$ suficientemente grande, $L\ge H^2$. Tomar dos conjuntos anidados de primos $Q_0\subseteq Q_1$ hasta $e^L$. La condición E es evitar las clases de $Q_0$ y recibir algún impacto de $Q_1$. Escribir $V_i$ para los productos de densidad de esas paletas y $\sigma=1-V_1/V_0$.

Tomar R otra paleta disjunta, con productos W y $V_R$ referidos sólo a R y $W_p^2\log p\le D$, $0<D\le e^L$. Para Y' enteros consecutivos que satisfacen
$$
                \log(Y'+1)\ge sD+HL
$$
llamar g a la proporción de posiciones que cumplen E y evitan R dividida por $V_RV_0$. Afirmamos, para $0<s\le2$,
$$
               \sqrt s\,g\le\sigma b+O(e^{-H}).                    \tag{1}
$$
No se requiere que $\sigma$ esté separado de cero.

Usaremos Ford 3.6(a) como en [record §2](record.md), ahora con las dos uniones $R\cup Q_i$. Cuando $s\ge H$, o R es vacío, o los primos de R tienen logaritmo a lo sumo $\log(Y'+1)/H$, da
$$
                         g=\sigma+O(e^{-5H}).                     \tag{2}
$$
En efecto el nivel $\lfloor\sqrt{Y'}\rfloor$ permite parámetro al menos $H/2-o(1)$ y los errores normalizados de cada criba son $O(e^{-5H})$ por el lema fundamental y Mertens, pues $\log Y'\gg H^3$. Al restarlas el segundo error lleva factor $V_1/V_0\le1$.

Usar $h,k,B,f,F$ de [colas §4](colas.md). Sea M el supremo de $\sqrt s (g-\sigma F(s))_+/h(s)$ para $2\le s\le H$ y todos los datos anteriores con H y L fijos. Es finito pues $1/V_R\ll1+\sqrt D$ y $1/V_0\ll L$.

Para $s<2$, quitar los mayores primos hasta alcanzar producto recíproco $V=\sqrt{2/s}$. Si no se alcanza, (2) con R vacío y $\sqrt2<b$ bastan. Si el último primo retirado es a lo sumo $e^L$, conservarlo y aplicar (2) con producto retirado menor que V. Si no, el producto retirado es a lo sumo $(1+2e^{-L})V$ y los restantes admiten escala $D/V^2$ y parámetro dos. Al aumentar el conjunto contado por la omisión obtenemos
$$
    \sqrt s\,(g-\sigma F(s))_+
         \le (1+2e^{-L})M+O(e^{-5H})=:M'.
$$

Para $1<s\le H$ quitar hasta alcanzar producto recíproco $\sqrt{H/s}$ o agotar R, y sea W el producto alcanzado, a lo sumo $2\sqrt H$. Por (2) la criba inicial cuenta $W(\sigma+O(e^{-5H}))$ en la normalización de g. Reponer los retirados en orden creciente. Como en [potencia §4](potencia.md), con G el nuevo valor de g en cada progresión de p y extendida por $\sigma$ más allá de W,
$$
                 g=\sigma-\int_1^\infty(G(v)-\sigma)\,dv
                                  +O(e^{-4H}).                    \tag{3}
$$
Las clases de E en los índices de la progresión siguen siendo una por primo. La nueva escala es $D/W_p^2$ y el parámetro $sv^2-1$ para cada $v\in(v_p,W_p]$, conservando el sumando HL en la hipótesis de longitud. El redondeo relativo en el integrando es $O(p/Y')\ll e^{-HL}$. Basta la cota trivial $G\ll L e^{L/2}$.

Aplicar la comparación superior en G para $u=sv^2-1\le H$ y (2) en el resto hasta W. Después de W se usa $\sigma\le\sigma F(u)$. Por [colas §4](colas.md),
$$
 \sqrt s\,(\sigma f(s)-g)_+
 \le M' B(s)+O(e^{-3H})
$$
también en $s=1$ trivialmente. Aplicar ahora este minorante en G para $2\le s\le H$, otra vez con (2) para $u>H$ hasta W. La misma contracción de colas da
$$
                M\le \frac{e}{2\sqrt2} M'+O(e^{-2H})
$$
porque las integraciones de los errores cuestan a lo sumo $2\sqrt H$ y la última normalización $\sqrt H e^{H/2}$. Esto demuestra (1).

## 3. Restar las bandas

Volvemos a §1. Para p en el tramo indicado, $v\in\mathcal I_p$, poner
$$
 D_p=T/W_p^2,\qquad m_v=T(1-v^{-2}),\qquad u_v=m_v/D_p.
$$
Por [perfil §4](perfil.md), $m_v\asymp d$, $D_p\asymp T$ y la suma de las longitudes de estos intervalos es comparable a $d/T$. La progresión de p tiene longitud $Y_p$ con $\log(Y_p+1)\ge m_v$. En sus índices retenemos los primos de P anteriores a p, que cumplen la hipótesis de §2 con escala $D_p$.

Para $\eta>0$ suficientemente pequeña y fija, poner $L_j=2^{-j}\eta d$ hasta el último J con $L_J\ge d^{1/3}$, y $H_j=2\log(d/L_j)$. Los $L_j$ superan tanto a $H_j^2$ como a $\log T$. Tomar por E el primer impacto de Q en la franja de logaritmos $(L_{j+1},L_j]$, usando cero para el límite inferior de la última.

Escribir $V_j$ para el producto de Q hasta $e^{L_j}$, $V_{J+1}=1$. En (1) usar $s=(m_v-H_jL_j)/D_p\in(0,2)$. La proporción en los índices de la progresión que tiene su primer impacto de P en p y cumple E, dividida sólo por $V_P W_p$, es a lo sumo
$$
 \begin{aligned}
 \frac{V_{j+1}}{\sqrt s}
   \bigg[\left(1-\frac{V_j}{V_{j+1}}\right)b+O(e^{-H_j})\bigg]
 \le
 F(v^2-1)
 \left[V_{j+1}-V_j+ O\left(V_{j+1}\frac{H_jL_j}{d}\right)\right].
 \end{aligned}
$$
En efecto $u_v\ge v^2-1$, $F(v^2-1)=b/\sqrt{v^2-1}$ y $H_jL_j/m_v\ll\eta\log(1/\eta)$.

Por perfil §1, $V_j\asymp L_j^{-1/2}$ para $0\le j\le J$. Por tanto
$$
 \sum_{j<J} V_{j+1} H_j L_j/d\ll V_0\eta\log(1/\eta).
$$
En la última franja $H_JL_J/d=O(d^{-2/3}\log d)=o(V_0)$. Así, fijando $\eta$ pequeña, la suma de las cotas es a lo sumo
$$
                    F(v^2-1)(1-V_0/2).                            \tag{4}
$$


## 4. Contar las posiciones

Integrar (4) sobre los intervalos de §3 da una cota superior para los primeros impactos de P que reciben impacto de Q hasta $e^{\eta d}$, en unidades $YV_P$, salvo el error de redondeo $O(T^{-1/2})$ de [potencia §5](potencia.md). La misma cota vale a fortiori si se restringe a impactos únicos. Restar de la segunda estimación (6) de potencia. Queda al menos
$$
   \frac{V_0}2\sum_p\int_{\mathcal I_p} F(v^2-1)dv-O(T^{-1/2})
             \ \ge\ c_1 V_0\sqrt{d/T}-c_2/\sqrt T
$$
con constantes absolutas positivas independientes de $\eta$. Como $V_0\gg(\eta d)^{-1/2}$, tomando $\eta$ suficientemente pequeña el primer término es al menos el doble del segundo. Multiplicar por $YV_P\asymp Y/\sqrt T$ prueba §1. El argumento no garantiza que $pq>Y$, ni impone la hipótesis sobre P para cualquier partición.
