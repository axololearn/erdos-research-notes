# Coste de una prueba por una marca y un detector

30 de diciembre de 2026. [Fuentes](frontera.md). Obstrucción incondicional para una familia concreta de cribas. A diferencia de los funcionales de [descenso](descenso.md), las medias aquí se refieren a enteros y primos reales.

## 1. Familia y resultado

Fijar $h$ par positivo, $c>0$, $L=\log X$, $I=[1,\lfloor cL^2\rfloor]\cap\mathbb Z$, $E=\{\{a,b\}\subset I:b=a+h\}$. Escribir $B=\mathfrak S(\{0,h\})$, $\lambda=cB$. Promediar en $X<m\le2X$ con X entero.

Fijar $k$ y funciones reales simétricas en las parejas como en [descenso §2](descenso.md), ahora suaves y de soporte compacto en el interior del simplex de presupuesto $\tau>0$, con $f_0$ escalar. Sean $F_j(v)=\int_{t_i\ge v_i} f_j(t)\,dt$. Para una lista de desplazamientos $S$ usar
$$
 D_F(m;S)=\sum_{d_i\mid m+s_i}\mu(d_1)\cdots\mu(d_{|S|})
 F((\log d_i/L)_i).
$$
Ordenar cada arista de menor a mayor y poner
$$
 Z=\sum_{j=0}^k\ \sum_{\substack{M\subset E,\ |M|=j\\ M\ \mathrm{emparejamiento}}}
 D_{F_j}(m;V(M)),\qquad W=Z^2.
$$
Se supone que las funciones no son todas nulas. Sea $G$ suave real de soporte en $[0,\gamma]$ en el semieje, extensible suavemente con soporte compacto, $G(0)=1$, con $\rho=\tau+\gamma<1/4$. Usar el mayorante de parejas de diferencia $h$
$$
 Q(m)=\sum_{e=(a,b)\in E}\mathbf1_{m+a\ \mathrm{primo}}\ D_G(m;b)^2 ,
 \qquad P(m)=\#\{a\in I:m+a\ \mathrm{primo}\}.
$$
Si $m+b$ es primo, $D_G=1$. Se tiene
$$
\lim\frac{\mathbb E WP}{L\mathbb E W}=c,\qquad
\liminf\frac{\mathbb E WQ}{\mathbb E W}
 \ge\frac{\max\{(\sqrt\lambda-\tau)_+^2,(\lambda/2)e^{-2\tau^2/\lambda}\}}{\rho}.
\tag{1}
$$

Así el certificado que busca un valor positivo de $\mathbb E W(P/L-A(1+Q))$ no puede funcionar si
$$
 A>\frac{5}{16B}.
$$
En efecto $\sup_{t\ge0}t^2/(1+(t-\tau)_+^2/\rho)=\rho+\tau^2$ por Cauchy, y $\rho+\tau^2<5/16$. Para $h=2$ tal certificado bastaría para una cadena sin diferencias 2 al cortar en todas esas parejas. También bloquea cualquier versión de ese mismo certificado que añada otros costes positivos. No acota directamente el número de parejas verdaderas desde abajo.

## 2. Una proyección en la fibra triple

Usamos la proposición 5.1 y la fórmula para su constante que sigue a (29) de [OpenAI](frontera.md). Una fibra simple evalúa la derivada con signo en cero y una doble integra el producto de las dos derivadas con signo. Para una fibra triple, con derivadas negativas $p,q,r$ en esa variable, su contribución es
$$
\frac12\int_{s,t\ge0}\!\!\!
  [p(s+t)q(s)r(t)+p(s)q(s+t)r(t)+p(s)q(t)r(s+t)]\,ds\,dt.
$$
En efecto, el factor de Fourier es
$$
\frac{w_1 w_2 w_3(w_1+w_2+w_3)}{(w_1+w_2)(w_1+w_3)(w_2+w_3)} .
$$
Expresar el último factor del numerador como la semisuma de los tres denominadores lineales. Integrar cada inversa restante como en la fórmula (14) de la fuente. El intercambio es absoluto por el decaimiento de Schwartz y las partes reales 1. Se entiende la operación como multilineal, manteniendo las otras variables, lo que permite funciones acopladas.

Si $p,q$ están soportadas en $[0,\tau],[0,\gamma]$ y $r=1$ en $[0,\rho]$, los dos primeros sumandos cubren en conjunto el rectángulo de $p,q$, dividido por el orden de las variables, y el tercero lo cubre completo. Resulta $(\int p)(\int q)$. Fijamos $r$ suave entre 0 y 1, igual a uno hasta $\rho$, nula desde $\rho+\epsilon<1/4$, y $R(t)=\int_t^\infty r(u)\,du$ para $t\ge0$. No necesitamos que $R(0)=1$.

## 3. Sumas por componentes

Al expandir un producto de dos sumas de emparejamientos unir sus aristas, y cuando se marca una pareja unirla también. Si hay una marca prima aislada para contar P, incluir ese vértice. En la evaluación con marca, los factores en la coordenada prima se suprimen poniendo el argumento cero, pues sólo el divisor 1 pertenece al soporte. Las demás funciones siguen siendo suaves, extensibles por recorte fuera del ortante, con el mismo presupuesto o menor. Cuando la arista marcada está presente se incluye siempre su segundo vértice mediante un detector.

Con $s$ vértices distintos y $d$ componentes, cada patrón tiene $O_{k,h,c}(L^{2d})$ posiciones, pues en cada componente bastan una traslación y las diferencias fijas. Cada posición cuesta $O(L^{-s}(\log L)^C)$ por (13), (28), usando en la marca prima $\vartheta/L$ en lugar del indicador. Al final este cambio se elimina por comparación multiplicativa en las cantidades no negativas, ya que $\log(m+a)/L=1+O(1/L)$. Las estimaciones de contraste firmado de §4 se hacen con $\vartheta/L$ en todo momento.

Para aristas solas $s\ge2d$ y sólo quedan las componentes de dos vértices. Para P dividido por L sólo quedan una marca aislada y las demás componentes de tamaño dos. En ambos casos los errores uniformes de (13) suman $o(1)$. El soporte total es menor que 1 sin marca y menor que $1/2$ con marca, incluso al comparar dos detectores de presupuesto $\rho+\epsilon$ junto con las funciones auxiliares de §4 si se escogen sus presupuestos como allí se especifica.

Cada arista disjunta no marcada debe aparecer en ambos emparejamientos, por la anulación de la derivada en las caras. Las series singulares se promedian sucesivamente por [descenso §4](descenso.md), con factor $BL^2c$ por arista libre ordenada en la lista de aristas, dividiendo por $j!$ al sumar $j$ aristas sin ordenar. Para una marca aislada el mismo argumento con un solo desplazamiento añade $cL^2$. Queda
$$
\mathbb E W\to w=\sum_j\frac{\lambda^j}{j!}\|f_j\|_2^2>0,
\qquad \mathbb E WP/L\to cw.
$$

## 4. Detector auxiliar acoplado

Escribir $g_j=f_j+Tf_{j+1}$ donde $T$ integra la última pareja. Para $e=(a,b)$ definir $Y_e$ sumando sobre todos los emparejamientos de tamaño $j\le k$ disjuntos de $e$, con lista de coordenadas $V(M),b$. Usar en cada término $D$ de la integral acumulada de
$$
 y_j(\mathbf u,t)=g_j(\mathbf u)\,r(t+\textstyle\sum_i u_i).
$$
Esta elección ajusta el detector al presupuesto restante. Toda la función acumulada tiene soporte de presupuesto $\rho+\epsilon$. Un producto separado con un detector de longitud $\rho+\epsilon$ adicional podría exceder la distribución disponible.

Usar la medida positiva $\sum_{e=(a,b)} \mathbb E_m\vartheta(m+a)/L$ sobre $(m,e)$. La norma cuadrada de $Y$ tiende, por §3, a
$$
 \lambda \sum_j\frac{\lambda^j}{j!}\|y_j\|^2
 \le(\rho+\epsilon)v,\qquad
 v=\lambda\sum_j\frac{\lambda^j}{j!}\|g_j\|^2>0 .
$$
El factor $\lambda$ viene de la pareja distinguida. Calcular el producto interno de $Z D_G(m;b)$ con $Y_e$. Las aristas no marcadas coinciden por §3, con variables de integración $\mathbf u$. Si el primer emparejamiento no usa $e$, en $b$ hay una fibra doble y $\int -G'=1$, pues $r(t+\sum u_i)=1$ cuando $f_j(\mathbf u)\ne0$ y $t\le\gamma$. Queda $f_j(\mathbf u)g_j(\mathbf u)$. Si usa $e$, el borrado en a integra la primera de sus variables. La derivada restante en $b$ dispone de presupuesto $\tau-\sum u_i$. Por §2 la fibra triple integra también la segunda y queda $(Tf_{j+1})(\mathbf u)\,g_j(\mathbf u)$. No hay multiplicidad de la arista marcada. En total el producto interno tiende a $v$.

Por Cauchy el límite inferior de la norma cuadrada de $Z D_G(m;b)$ es al menos $v/(\rho+\epsilon)$. Esa norma cuadrada es $(1+O(1/L))\mathbb E WQ$. Enviar primero $X$ al infinito, después $\epsilon$ a cero, dividir por $w$ y aplicar [descenso (1)](descenso.md). Con ello se obtiene (1).

## 5. Coeficiente óptimo de la familia

La [observación de conservar el presupuesto restante](../review-238-operador.md) permite cerrar la diferencia entre $5/16$ y $1/4$. Incluso con varias diferencias y con funciones específicas de los emparejamientos, el mejor coeficiente del certificado anterior es el que da la familia constante $Z=1$.

Sea $E$ el conjunto de las aristas de todas las diferencias de una lista fija no vacía de pares positivos, $B$ la **suma** de sus series singulares y $\lambda=cB$. Cada emparejamiento $M$ de tamaño $\le k$ puede tener cualquier función $f_M$ suave de soporte compacto en el simplex abierto de presupuesto $\tau$, de una biblioteca finita fija, con cualquier ordenación de sus coordenadas y factor escalar uniformemente acotado. Usar su integral acumulada en Z. Se incluyen emparejamientos omitidos por el factor cero, y se usa cero por encima de k. Cada detector $G$ también puede elegirse según la arista en una lista finita con los mismos requisitos.

Poner $a_M=L^{-2|M|}\mathfrak S(V(M))$, $\sigma=\sum u_i$ en cada función, y
$$
 w=\sum_M a_M\int |f_M|^2,\qquad
 \mu=\frac1w\sum_M a_M\int \sigma |f_M|^2 .
$$
Exigir $\liminf w>0$ al variar X. El límite superior es finito por el promedio de extensiones de [descenso §4](descenso.md). Entonces
$$
 \limsup\frac{\mathbb E WP}{L\,\mathbb E [W(1+Q)]}
 \le \frac{\rho}{B}. \tag{2}
$$
En particular no se supera $1/(4B)$ con ninguna familia. Se aproxima arbitrariamente con $Z=1$ tomando $c$ grande y después $-G'$ cercano en $L^2$ al perfil constante $1/\gamma$ sobre $[0,\gamma]$, $\gamma\uparrow1/4$, $\tau\downarrow0$. En efecto para $Z=1$ la proposición 5.1 y la media sobre e dan $\mathbb E Q\to\lambda\int |G'|^2$. Los perfiles se pueden tomar suaves con integral uno y soporte en $(0,\gamma)$.

**Demostración de (2).** El conteo por componentes de §3 sigue valiendo porque cada componente tiene un número acotado de formas y todas las funciones usadas se obtienen por operaciones multilineales en listas fijas. Las restricciones en la posición inicial de cada componente sólo disminuyen el coste en las cotas de error. Los términos principales se conservan con sus series exactas. Si dos emparejamientos distintos tienen los mismos vértices, su unión produce una componente de al menos tres vértices, ya descartada. Resultan $\mathbb E W=w+o(1)$ y $\mathbb E WP/L=cw+o(1)$ por el promedio uniforme de la marca aislada.

Para la arista marcada e y $M$ disjunto de e, emplear en §4
$$
 g_{M,e}=f_M+T_e f_{M\cup\{e\}},\qquad
 y_{M,e}(\mathbf u,t)=
 g_{M,e}(\mathbf u)\frac{r(t+\sigma)}{\rho+\epsilon-\sigma}.
$$
Se identifican las variables por sus vértices. El denominador es estrictamente positivo en el soporte, con prolongación suave por cero en la parte sobrante. El mismo producto interno es ahora $v_\epsilon+o(1)$ y la norma auxiliar cuadrada a lo sumo $v_\epsilon+o(1)$, donde
$$
 v_\epsilon=\sum_{M,e}a_{M\cup\{e\}}\int\frac{|g_{M,e}|^2}{\rho+\epsilon-\sigma}.
$$
Por $2\langle z,y\rangle-\|y\|^2\le\|z\|^2$ se obtiene $\mathbb E WQ\ge v_\epsilon-o(1)$, usando que $v_\epsilon$ es acotado para $\epsilon$ fija. Todas las sumas sobre $(M,e)$ incluyen $|M|=k$, en cuyo caso sólo contribuye $f_M$.

Mirar la norma en la suma directa que define $v_\epsilon$. La parte de $f_M$ solo tiene norma al cuadrado
$$
 (\lambda+o(1))\sum_M a_M\int\frac{|f_M|^2}{\rho+\epsilon-\sigma}
 \ \ge\ \frac{(\lambda+o(1))w}{\rho+\epsilon-\mu}
$$
por la media uniforme de extensiones y Jensen. La parte de $T_e f_{M\cup\{e\}}$ tiene norma al cuadrado a lo sumo $\mu w$. En efecto, si $e=\{a,b\}$, Cauchy da
$$
 |T_e f_{M\cup\{e\}}|^2\le
 (\tau-\sigma)\int (u_a+u_b)|f_{M\cup\{e\}}|^2\,du_a\,du_b
$$
para $\sigma\le\tau$, y la izquierda vale cero más allá. Dividir por $\rho+\epsilon-\sigma$ reduce el factor de la integral a un número menor que uno. Cada emparejamiento final no vacío contribuye una vez por cada una de sus aristas, por lo que los pesos $u_a+u_b$ suman exactamente el coste total de sus vértices.

La triangular y Cauchy en dos dimensiones dan
$$
 \lambda+o(1)
 \le (\rho+\epsilon-\mu)(\sqrt{v_\epsilon/w}+\sqrt\mu)^2
 \le (\rho+\epsilon-\mu)(1+\mu)(1+v_\epsilon/w)
 \le (\rho+\epsilon)(1+v_\epsilon/w).
$$
Se usó $\rho+\epsilon<1$. Tomar el límite superior del cociente en (2) y después $\epsilon\downarrow0$.

La optimalidad es interna. Por ejemplo, las cotas clásicas que mejoran la constante 4 para gemelos por otras cribas también mejoran directamente la conclusión positiva de este certificado en el caso $h=2$.

## 6. Comprobación del recuento

El [control finito](../../experiments/238/components.py) revisa los exponentes de §3 antes del paso analítico en un intervalo de diez posiciones con diferencias 2 y 4 hasta dos parejas. De 78 emparejamientos resultan 78 términos diagonales para la masa, 500 para la marca prima aislada y 434 y 140 términos de fibra doble y triple en el contraste. Se filtran los patrones de exponente negativo y los que tienen coordenadas simples no marcadas. La prueba para todo intervalo es la de componentes.
