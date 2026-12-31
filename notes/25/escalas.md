# Adaptar la longitud necesaria a cada factorización

30 de diciembre UTC. [Fuentes y comparación](frontera.md). Se combinan los lemas de [diferencias §§1–3](diferencias.md), [mixto §4](mixto.md) y [espectro §2](espectro.md). Para cualquier entero positivo b poner
$$
                 L(b)=\left(\sum_{p^a\parallel b}
                                  \sqrt{a\log p}\right)^2 .
$$

## 1. Dos consecuencias

* Para **cualquier cantidad de residuos por módulo** basta activar cada q grande a partir de $\exp(C L(q))$ o después para obtener densidad natural igual a la masa profinita, con C absoluto. En particular basta una potencia fija si $L(q)=O(\log q)$. Se permite que el número de primos crezca y no se restringen las cifras.
* Con **la activación original y una clase por módulo**, usar el producto B(q) que se obtiene retirando las potencias de exponente al menos dos y los r mayores primos de exponente uno, con r fijo positivo. Hay densidad natural igual a la masa profinita bajo la condición
$$
                    (\log B(q))^2(\log\log q)^{r-1}=o(\log q).
                                                                  \tag{1}
$$
Así al retirar un solo primo en números libres de cuadrados se alcanza $\log B(q)=o(\sqrt{\log q})$. Se elimina el factor de tres logaritmos del [criterio (8)](diferencias.md).

## 2. Una variante de las diferencias finitas

Sean los pesos $w_j$ de [diferencias §1](diferencias.md) y $w(J)\le1$. Esta vez usar
$$
       p_R=\prod_{j\in R}\sqrt{w_j},\qquad A_J=\sum_{j\in J}\sqrt{w_j}.
$$
Tomar $S\ge 8$. Para la función $\psi$ usar $S/2$ más una suma de variables uniformes en $[0,S/(16j^{6/5})]$, hasta el máximo de los tamaños de los testigos o la dimensión total. Por comparación integral $\sum j^{-6/5}\le6$. Así $\psi(t)=1$ para $t\le S/2$ y $\psi(t)=0$ para $t>S$. Su diferencia de orden k en pasos $u_i$ cuesta como máximo
$$
                   (16/S)^k(k!)^{6/5}\prod_{i=1}^k u_i,            \tag{2}
$$
por la misma prueba con traslaciones de intervalos de diferencias §1.

Sean $F_{R,S}$ las mismas expresiones de diferencias §1 con este corte. La identidad puntual (1) de allí se mantiene. Para $k\ge1$ la suma de los cuadrados de sus normas, divididos por $p_R$, verifica
$$
 \sum_{|R|=k,\ w(R)\le1}\frac{\|F_{R,S}\|_2^2}{p_R}
     \le (16/S)^{2k}(k!)^{12/5}
                 \left(\frac{(S+1)^k}{k!}\right)^{3/2}
                    \sum_{T:w(T)>S/2}\|f_T\|_2^2 .               \tag{3}
$$
En efecto, para $R\ne\varnothing$ las diferencias se anulan ya si $w(T)\le S/2$ y también si $w(T)>S+1$. Para cada T restante,
$$
 \sum_{R\subseteq T,\ |R|=k}\prod_{j\in R}w_j^{3/2}
        \le\left(\sum_{R\subseteq T,\ |R|=k}\prod_{j\in R}w_j\right)^{3/2}
        \le ((S+1)^k/k!)^{3/2}.
$$
El exponente $3/2$ es el que deja (2) al cuadrado tras dividir por $p_R$.

El otro factor de Cauchy usa ahora $\sum_{R\subseteq J, |R|=k}p_R\le A_J^k/k!$. Así, cuando $S\ge C_0(1+A_J^2)$ con $C_0$ suficientemente grande, el factor combinado, antes de la norma de la cola espectral, es a lo sumo
$$
              (16\sqrt{A_J}(S+1)^{3/4}/S)^k(k!)^{-1/20}
                            \le 2^{-k}.                            \tag{4}
$$
La raíz cuadrada de $(k!)^{12/5-3/2-1}$ es $(k!)^{-1/20}$.

## 3. Un criterio finito mixto

Conservar la notación de [diferencias §3](diferencias.md), incluido el conjunto V, pero reemplazar la condición de K y (5) de allí por lo siguiente. Para $W\ge1$, $\log b_i\le W$, $d_i$ en el grupo alto con a lo sumo r factores contados con multiplicidad, supongamos que
$$
                    \log(X/d_i)\ge C_1(W+L(b_i)).                  \tag{5}
$$
Aquí $C_1$ es una constante absoluta suficientemente grande, r se puede tomar cero y se permiten clases repetidas del mismo módulo. En esta forma queremos probar
$$
                \rho\ \ll_r\ \beta\big(1+\log(1/\beta)\big)          \tag{6}
$$
para $0<\beta\le1$. El caso nulo da conjunto vacío en el producto finito.

Usar los pesos de los bloques de cifras $2^{j+1}\log p/(4W)$ de diferencias §3. Para la parte baja $b_i$ la suma de las raíces de sus pesos, incluso sin quitar los bloques que deciden V, es $O(\sqrt{L(b_i)/W})$. Basta sumar una progresión geométrica en cada primo. Sea $J_i$ el soporte del testigo tras quitar esos bloques de V. Para cada i elegir la primera escala diádica $S=2^j$ que cumple $S\ge C_0(1+A_{J_i}^2)$. Entonces $W(S+1)\ll W+L(b_i)$. En esa escala es válida la estimación por denominador exacto de [diferencias (7)](diferencias.md), con $D=4W(S+1)$, por (5) tomando $C_1$ grande.

Descomponer f en las coordenadas bajas no reservadas para V como allí, promediando las normas también en los demás parámetros. Se tiene
$$
         \sum_{T:w(T)>t}\|f_T\|_2^2\le \min(\beta,C_2 e^{-c_2 t}),  \tag{7}
$$
por ortogonalidad y por [espectro (2)](espectro.md) en cada sección. Al fijar el resto, o bien la sección es nula por V, o es una unión de condiciones de coste a lo sumo uno.

Para $k\ge1$ aplicar la prueba de diferencias §3 a los puntos de una sola escala usando (3) y (4). Si $\rho_S$ es su masa entre los X enteros, la contribución de ese k y esa escala a la identidad de la suma de los puntos asignados tiene valor absoluto a lo sumo
$$
               O_r(2^{-k})\sqrt{\rho_S\min(\beta,C_2 e^{-c_2 S/2})}.
$$
Para $k=0$ se requiere un paso adicional, pues la parte de peso muy bajo no decae con S. Sea $S_*$ la menor escala permitida, la primera potencia de dos al menos $C_0$. Separar de $F_{\varnothing,S}$ el término común $F_{\varnothing,S_*}$. Éste se suma de una vez sobre **todos** los puntos con coste $O_r(\sqrt{\beta\rho})$ mediante diferencias (7) a la escala menor.

Para el resto en cada escala usar $\|F_{\varnothing,S}-F_{\varnothing,S_*}\|_2$. El ahorro exponencial de (7) no se aplica directamente a esa diferencia, porque su soporte comienza a escala $S_*$, no a escala S. Descomponerla en incrementos consecutivos
$$
           F_{\varnothing,S}-F_{\varnothing,S_*}
             =\sum_{S_*<T\le S}
                    (F_{\varnothing,T}-F_{\varnothing,T/2})
$$
con T diádico. Para cada T se suman conjuntamente los puntos de todas las escalas $S\ge T$. La condición (5) permite diferencias (7) con parámetro T para toda esa unión. El incremento se anula por debajo o a la altura de $T/4$, de modo que su coste es
$$
              O_r\big(\sqrt{\rho\min(\beta,C_2 e^{-c_2 T/4})}\big).
$$
Por tanto
$$
         \rho\ll_r\sqrt\rho\left(\sqrt\beta+
               \sum_{T\ge S_*\ \mathrm{diádico}}\sqrt{\min(\beta,C_2 e^{-c_2 T/4})}\right).
$$
Hasta $O(1+\log(1/\beta))$ hay $O(1+\log(1+\log(1/\beta)))$ escalas, y más allá de ese corte con constante suficientemente grande la cola cuesta $O(\sqrt\beta)$. Al cuadrar se obtiene incluso
$$
       \rho\ll_r\beta(1+\log(1+\log(1/\beta)))^2,
$$
que implica (6).

## 4. Activación según L

Para la primera afirmación de §1 apliquemos (6) con todos los primos bajos, $r=0$, $W=(\log X)/(2C_1)$. Si $C=2C_1$, cada q grande que pueda haber actuado hasta X tiene $L(q)\le W$, por tanto también $\log q\le W$, y satisface (5). Tomar V que evita un prefijo fijo hasta M, incluyendo todos los umbrales excepcionales. Para X grande sus coordenadas pesan en total menos de uno. Asignar cada entero eliminado fuera de ese prefijo a una sola de sus clases testigo. Su proporción tiene límite superior $O(\beta_M(1+\log(1/\beta_M)))$, donde $\beta_M=\mu(U\setminus U_M)$, por monotonía de esa cota en la masa. El error se anula al aumentar M y cada prefijo fijo da su densidad completa. Esto prueba la conclusión.

## 5. Coste medio de L sobre partes pequeñas

Para $W\ge1$ se tiene
$$
                   \sum_{b\le e^W}\frac{W+L(b)}b\ll W^2.           \tag{8}
$$
La parte constante es inmediata. Para la diagonal del cuadrado en L usar $\sum a\log p=\log b\le W$. Para la parte cruzada se acota la suma de recíprocos de los múltiplos de $p^a q^c$, con primos distintos, por $(1+W)/(p^a q^c)$. Esto deja a lo sumo
$$
            (1+W)\left(\sum_{p^a\le e^W}
                             \frac{\sqrt{a\log p}}{p^a}\right)^2 .
$$
Las potencias con $a\ge2$ dan una suma acotada, y para los primos la cota de Chebyshev en intervalos $e^{k-1}<p\le e^k$ da $O(1/\sqrt{k})$ en cada uno. Esto prueba (8).

## 6. Activación en el módulo

Con la notación de [mixto §§5–6](mixto.md), poner ahora $Y=\log X$, $J=\log Y$, $W_0=\max(10J,\max_{q\le X}\log B(q))$ sobre la familia y $W=(r+2)W_0$. Por (1), $W^2J^{r-1}=o(Y)$. Retirar como allí la parte poderosa de tamaño excesivo, es decir, descartar los módulos cuya parte poderosa excede $Y^8$. Poner en el grupo bajo todos los primos hasta $e^{W_0}$. Todo módulo restante verifica $\log b\le W$, y d contiene a lo sumo r primos con multiplicidad.

Para un b fijo el tramo de d que viola (5) corresponde a $X e^{-D_b}<d\le X$, $D_b=C_1(W+L(b))$. Uniformemente $D_b=O(W^2)=o(Y)$, pues $L(b)\le \omega(b)\log b$ por Cauchy, con $\omega$ el número de primos distintos. Por [mixto (8)](mixto.md) aplicado con ese ancho la suma de recíprocos de tales d es $O_r(D_b J^{r-1}/Y)$. Así el coste total de descartar esos módulos es a lo sumo
$$
                    O_r\left(\frac{J^{r-1}}{Y}
                      \sum_{b\le e^W}\frac{D_b}b\right)=o(1)
$$
por (8). Aquí se necesita una sola clase por módulo. Aplicar (6) a los demás con V que evita el prefijo fijo y terminar igual que en §4. Esto concluye la prueba de (1).

## 7. Segundo corte para sustituir el término pequeño por una cota de orden

**Mejora de (1).** Para la activación original y una clase por módulo basta
$$
                   (\log B(q))^2(\log\log q)^{r-1}=O(\log q).       \tag{9}
$$
En particular para $r=1$ se admite la frontera $\log B(q)\le C\sqrt{\log q}$ con C fijo arbitrario. Usaremos dos veces (6), con rangos altos acotados por constantes distintas.

Conservar $Y,J,W_0,W$ de §6, ahora con $W^2J^{r-1}/Y$ acotado. Se mantiene la eliminación de las partes poderosas mayores que $Y^8$. En cualquier $b\le e^W$ se cumple $L(b)=o(Y)$ uniformemente. En efecto $\omega(b)=O(W/\log W)$, ya que el producto de k primos distintos es al menos $k!$, y $L(b)\le W\omega(b)$. Por tanto sigue siendo válida la estimación de la suma de recíprocos en las bandas de §6.

Aplicar primero (6) a los módulos que cumplen (5) con el primer corte. Resta la familia F de los que no cumplen esa condición. Para cualquier conjunto E de partes b se tiene
$$
     \sum_{q\in F,\ b\in E}\frac1q
          \ll_r \frac{J^{r-1}}Y
                  \sum_{b\le e^W,\ b\in E}\frac{W+L(b)}b .          \tag{10}
$$
La suma de la derecha sin E es $O(W^2)$ antes del factor. Necesitamos además
$$
                   \sum_{b\le e^W}\frac{(W+L(b))^2}{b}\ll W^3.     \tag{11}
$$
Para verlo expandir la cuarta potencia de $\sum_{p^a\parallel b}\sqrt{a\log p}$. Agrupar los cuatro puestos según igualdad de primo, y para un grupo de h puestos pagar
$$
          \sum_{p^a\le e^W}\frac{(a\log p)^{h/2}}{p^a}\ll_h W^{h/2}
                 \qquad(1\le h\le4)
$$
por la misma suma en intervalos de §5. Esto es válido porque para potencias de primos distintos la suma de los recíprocos de los múltiplos comunes hasta $e^W$ cuesta a lo sumo $1+W$ dividido por el producto. Los exponentes elegidos para repeticiones del mismo primo son iguales. El término de $W^2$ y el mixto se acotan ya por §5.

Tomar K grande **fijo** y mover el corte de $W_0$ a $w=W_0/K$ en escala logarítmica. Descomponer $b=uv$ con u en primos hasta $e^w$ y v en $(e^w,e^{W_0}]$. Si $W_0\le Y^{1/3}$ basta (10) y §5 para obtener $o(1)$ en toda F, sin necesidad del segundo corte. En el resto del argumento se toma $W_0>Y^{1/3}$, donde sí se cumple $e^w>Y^8$ para cada K fijo y X suficientemente grande. En esta parte de la sucesión v es, pues, libre de cuadrados, ya que la parte poderosa no supera $Y^8$.

Dentro de F desechar los módulos con $\log u>K^{1/4}w$ o $\omega(v)>K$. Sus partes b tienen suma de recíprocos
$$
            \ll W\left(K^{-1/4}+(1+\log K)/K\right).
$$
En efecto la suma ponderada por $\log u$ cuesta $O(W w)$, sumando $\log p$ por cada potencia de p que divide b y usando $\sum_{p\le e^w}\log p/(p-1)\ll w$. La ponderada por $\omega(v)$ cuesta $O(W(1+\log K))$ por Mertens. Por Cauchy con (10) y (11), y la cota de $W^2 J^{r-1}/Y$, el coste de esos módulos descartados es
$$
                     O\left(\sqrt{K^{-1/4}+(1+\log K)/K}\right)      \tag{12}
$$
con constante independiente de K, pero que puede depender de r y de la cota en (9).

Ahora escribir $q=u(vd)$ y usar $W'=K^{1/4}w$. La parte alta tiene rango a lo sumo $K+r$. Entre los módulos que quedan en F se debe desechar sólo el tramo
$$
                Xe^{-C_1(W'+L(u))}<vd\le X.
$$
Para u y v fijos, d sigue teniendo a lo sumo **r** primos y, por pertenencia a F, $d>X^{1/2}$ para X grande. En el intervalo indicado de d la estimación por el mayor primo de [mixto §5](mixto.md) cuesta por tanto
$$
                     O_r((W'+L(u))J^{r-1}/Y).
$$
No hay dependencia de K en esa constante, pues el mayor primo de d supera $X^{1/(2r)}$ y la razón de extremos no cambia al dividir por v. La suma sobre v cuesta
$$
         \sum_v1/v\le \prod_{e^w<p\le e^{W_0}}(1-1/p)^{-1}\ll K
$$
por Mertens. Sumando sobre u por (8) de esta nota, el peso perdido resulta
$$
          O_r\left(K (W')^2 J^{r-1}/Y\right)=O(K^{-1/2}).            \tag{13}
$$

Aplicar (6) con el segundo corte y rango $K+r$ a los restantes. Con K fijo y un prefijo fijo de módulos hasta M, V evita el prefijo para ambas aplicaciones cuando X es grande. La suma de las cotas de (6) tiende a cero al tomar límites superiores en X y después enviar M a infinito. La constante de la segunda aplicación sí puede depender de K. Por fin enviar K a infinito en (12) y (13). Se obtiene (9).

## 8. Multiplicidad creciente en la misma frontera

La prueba de §7 usa una clase por módulo sólo en los descartes por suma de recíprocos. Se admite para $0\le\eta<1$ fijo un máximo de $O((\log(2q))^\eta)$ clases por módulo y la hipótesis
$$
            (\log B(q))^2(\log\log q)^{r-1}=O((\log q)^{1-\eta}),
$$
manteniendo la activación en q. En efecto, pagar $O(Y^\eta)$ en cada descarte. El de las partes poderosas sigue siendo $o(1)$ pues costaba $O(Y^{-3})$. Ahora $W^2 J^{r-1} Y^{\eta-1}$ es acotado. El primer paso de §7 que permite prescindir del segundo corte si $W_0\le Y^{1/3}$ se hace en cambio para $W_0\le Y^{(1-\eta)/3}$, y más allá se cumple todavía $e^w>Y^8$ para cada K fijo. Los costes en (12) y (13) se conservan exactamente en orden al incluir $Y^\eta$ en (10) y en el último descarte. El paso sobre las demás clases sigue siendo (6), sin restricción de multiplicidad.
