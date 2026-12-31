# Cuatro extremos a dos velocidades

31 de diciembre UTC. Esta vía para [retornos §1](retornos.md) sustituye la condición sobre la cola por mezcla débil relativa. Elimina la necesidad de innovaciones de entropía positiva.

## 1. Alcance y entrada

Tenemos el mismo enunciado que en [retornos §1](retornos.md) y la misma consecuencia de §7 con exponente de irracionalidad arbitrario, si μ es totalmente ergódica y la extensión del factor de Kronecker $\mathcal K$ a μ es débilmente mezclante para toda potencia no nula de T. Se omite por completo la condición sobre $p_c$. Aquí $\mathcal K$ es la σ-álgebra del espectro puntual. En particular se admite como μ cualquier factor de un producto de una rotación totalmente ergódica y un sistema débilmente mezclante, incluso de entropía cero, como explicamos al final.

Para $F$ acotada escribimos $\bar F$ para conjugación, $T^aF(X)=F(T^a X)$ y $F^0=\mathbb E(F\mid\mathcal K)$. Usamos [Bergelson y Leibman, §§2.2–2.3](https://people.math.osu.edu/bergelson.1/PolSz.pdf), con la siguiente consecuencia. Si $p_i(n)$ son polinomios enteros con diferencias dos a dos no constantes y $|F_i|\le1$, entonces
$$
 \mathbb E_{n\le N}
 \left\|\Big(\prod_i T^{p_i(n)}F_i\Big)^0
             -\prod_i T^{p_i(n)}F_i^0\right\|_2\longrightarrow0.       \tag{1}
$$
Restar mediante expansión un sumando en que algún $F_i^0=0$. Podemos sumar un mismo polinomio a todos los exponentes para hacerlos no constantes, por invariancia de la norma. El cuadrado de ésta es la integral en el cuadrado relativamente independiente sobre $\mathcal K$ del producto con funciones $F_i\otimes\bar F_i$. Por §2.2 el cuadrado sigue siendo relativamente débilmente mezclante en toda potencia, y para el índice centrado la esperanza condicional del tensor es cero. La proposición 2.3 con el grupo cíclico da que la media de esa integral tiende a cero. Aplicar Cauchy. Un sistema de período finito totalmente ergódico es trivial y se puede prescindir de esta entrada en tal caso.

Las estimaciones con media de valores absolutos o normas que tiende a cero sirven también dentro de cualquier subfamilia de densidad inferior positiva en bandas $[L,2L]$, aun a lo largo de una subsucesión de bandas.

## 2. Promedio que necesitamos

Sean R y P impares positivos. Se fija R. Para cada P tomar un acoplamiento $\lambda_P$ de μ consigo misma, invariante por $(T,T^P)$. En una banda de m impares considerar $n=(m-1)/2$, $d=Rn+(R-1)/2$, $e=PRn+(PR-1)/2$. En las coordenadas X,Y del acoplamiento poner
$$
         A_n=(T^e F_+)(X)(T^{-e} F_-)(X)
             (T^d G_+)(Y)(T^{-d}G_-)(Y)
$$
para funciones acotadas en módulo por uno. Si uno de los dos G tiene proyección nula,
$$
 \lim_{L\to\infty}\limsup_{V\to\infty}
  \mathbb E_{P}\left\|\mathbb E_{n} w(n)A_n\right\|_{L^2(\lambda_P)}^2=0. \tag{2}
$$
Aquí n recorre el intervalo correspondiente a $L\le m\le2L$. Se permite como w una exponencial $e^{2\pi i n\theta}$ o una suma fija de ellas. La media en P se puede tomar sobre cualquier subconjunto de proporción positiva de impares en $[V,2V]$. La proporción puede depender de L y de todos los parámetros exteriores, pues primero V tiende a infinito. Incluso se puede tomar P igual a un múltiplo impar **fijo** de esos impares, y el multiplicador también se puede fijar después de L. La cota final tras el límite interior será independiente de esa elección. Los acoplamientos pueden variar con cada elección.

Para un recorte de m por una progresión y un número finito de arcos en fases lineales como en [retornos §2](retornos.md), w puede ser la indicadora del recorte. En efecto, en el cierre compacto de la órbita las fronteras tienen medida cero con los radios elegidos allí. Aproximar en media por polinomios trigonométricos mediante funciones continuas, usando equidistribución. El factor para pasar a la media normalizada dentro del recorte se mantiene acotado cuando L crece.

## 3. Dos diferencias en n

Usamos la estimación de van der Corput en un espacio de Hilbert. Para vectores $v_n$ de norma a lo sumo uno sobre un intervalo de tamaño N, el cuadrado de la norma de su media es
$$
 \ll 1/H+ H/N + \mathbb E_{1\le h\le H}
              |\mathbb E_n\langle v_{n+h},v_n\rangle| .             \tag{3}
$$
Basta promediar primero las H traslaciones y desarrollar su norma al cuadrado. Los vectores que aparezcan fuera del intervalo se definen por la misma fórmula. Se puede aplicar (3) en media en P o en otros parámetros.

Para (2) tomar una sola exponencial, que en (3) sólo aporta una constante de módulo uno. Absorber los desplazamientos iniciales en las funciones F,G, operación que puede depender de P **sólo en las F**. Escribir $\Delta_vF=(T^vF)\bar F$ e identificar los productos de funciones de coordenadas distintas con funciones en el acoplamiento.

Con h fijo, en el producto escalar trasladar X por $-PRn$ e Y por $-P^2Rn$. Sale el factor fijo $\Delta_{PRh} F_+$, con el resto
$$
 B_n=(T^{-2PRn}\Delta_{-PRh}F_-)(X)
         \prod_{\sigma=\pm 1}(T^{(\sigma-P^2)Rn}D_\sigma)(Y),
       \qquad D_\sigma=\Delta_{\sigma Rh}G_\sigma .
$$
Por Cauchy el valor absoluto de la media de productos escalares es a lo sumo la norma de la media de $B_n$. Aplicar (3) de nuevo, con incremento u entre uno y U. Trasladar X por $2PRn$ e Y por $2P^2Rn$ para retirar la última F como factor fijo. Después de Cauchy basta la norma en μ de la media de
$$
 C_n=\prod_{\sigma=\pm1} T^{(\sigma+P^2)Rn}
                     \Delta_{(\sigma-P^2)Ru} D_\sigma .            \tag{4}
$$
En particular han desaparecido el acoplamiento y toda posible dependencia en P de las funciones F.

## 4. Separación por el cuadrado de P

Definir
$$
                 W_v=\prod_{\sigma=\pm1}T^{\sigma Rv}D_\sigma .
$$
Entonces (4) es $T^{P^2 R(n-u)} W_{n+u}\cdot T^{P^2 Rn}\bar W_n$. En el cuadrado de la norma de la media de (4) aparecen cuatro polinomios en P con coeficientes respectivos
$$
                  R(n-u),\quad Rn,\quad R(n'-u),\quad Rn'.
$$
Son distintos salvo si $n'=n,n\pm u$, coste $O(1/N)$ con $N$ la talla de la banda de n. Con n, $n'$, h, u fijos, aplicar (1) en la variable P. Tras proyección e integración, la media de los valores absolutos de las integrales, también en la parte de P permitida, queda mayorada en el límite por $\|W_n^0\|_2$ puesto que las demás funciones están acotadas por uno.

En media en n, por (1) con exponentes $\pm Rn$, esto cuesta a lo sumo $\|D_\sigma^0\|_2+o(1)$, donde σ es el signo de un G de proyección nula. Y en media en h el último término principal tiende a cero, por (1) con exponentes $0,\sigma Rh$ y $G_\sigma^0=0$.

Para aclarar el orden de límites, fijar H,U y la banda en n. Hacer primero el promedio en P con corte V que tiende a infinito. La cota resultante para el cuadrado de la norma de la media de C, promediado en P e incrementos, después de hacer $N\to\infty$, es a lo sumo
$\mathbb E_{h\le H}\|D_\sigma^0\|_2$.
Las aplicaciones de (3) y Cauchy dan entonces para el limsup de la izquierda de (2) una cota por una constante multiplicada por
$$
 \frac1H+\left(\frac1U+
                  (\mathbb E_{h\le H}\|D_\sigma^0\|_2)^{1/2}
                      \right)^{1/2}.
$$
Hacer crecer H,U. Todo esto también vale para cualquier mezcla de bandas de P sometidas a los mismos recortes y con mínimo V suficientemente grande, por linealidad antes de Cauchy.

## 5. Una sola configuración

Si sólo se observan los dos extremos en X, con $e=(PRm-1)/2$, se tiene (2) con una F de proyección nula. De hecho en el cuadrado de norma los exponentes son los cuatro polinomios $\pm(PRm-1)/2,\pm(PRm'-1)/2$ en el índice de los impares P. Las pendientes son distintas salvo $m=m'$. Por (1) la media sobre P de cada integral en valor absoluto tiende a cero para m distintos. Sólo se pierde la diagonal, aun al recortar la banda en m. En esta estimación R puede depender de L, al fijarse antes del límite en P.

## 6. Sustitución en la prueba de retornos

Mantener los productos decrecientes y las elecciones de [retornos §§2,4–6,9](retornos.md) con los cambios siguientes. Para cada color c usar la proyección $p_c=(1_{X_0=c})^0$ sobre $\mathcal K$. Redondear a un vector de probabilidades finito U tal que $\mathbb E\|p-U\|_1<\delta$, con δ arbitrariamente pequeño. El alfabeto B de los $B_i=(C_i,U_i)$ sigue siendo finito. Al elegir los arcos de frecuencias de los multiplicadores exigir
$$
             \|T^{\pm(R_{ij}-1)/2}p_c-p_c\|_1<\delta            \tag{5}
$$
para cada cadena permitida, por aproximación por autofunciones. Las dos marginales individuales de cualquier par de centros tienen ley μ, aun para la elección fija, por ergodicidad total.

Queremos de nuevo (5) de retornos, dados los B anteriores y en variación total media. Fijar $i<i'<j-1$ y fijar los multiplicadores posteriores a i pero anteriores a j. Para una banda del paso j los desplazamientos son los de §2 con $P=R_{ii'}$, $R=R_{i',j-1}$. La ley de la pareja de configuraciones centradas obtenida promediando los pasos hasta i está a distancia de variación total a lo sumo ρ del acoplamiento con x logarítmico en el primer centro e imagen afín de pendiente P en el segundo. Esta afirmación en el espacio de configuraciones vale por [retornos §5](retornos.md) para cilindros y por aproximación para toda la σ-álgebra. El acoplamiento de referencia es invariante por $(T,T^P)$.

Para cada átomo de B anterior y para cada asignación de cuatro colores:

* En el producto de cuatro indicadores sustituir primero las dos G por sus proyecciones. Los errores tienen una G centrada respecto a $\mathcal K$. Promediar en m del paso j. La indicadora del átomo de B es la misma en toda esa media, aunque puede usar otros centros. Basta por tanto la esperanza del módulo de la media, que depende sólo de los dos centros considerados. Transferir al acoplamiento de referencia con error $O(\rho)$, aplicar Cauchy y (2). Para ello se promedia $m_{i+1}$, el primer factor de P, conservando los demás fijos.
* Las dos proyecciones G se pueden sustituir por las coordenadas de U en el segundo centro con error integrado $O(\delta)$ por (5). Estas coordenadas ya no dependen de m. Aplicar §5 a los errores de sustituir las F por sus proyecciones y volver a (5) en el primer centro. Para la versión individual sólo hace falta este último argumento con $m_{i+1}$ anterior a j.

El coste de reemplazar las proyecciones por U se carga **antes** de multiplicar por el número de átomos de B. Al sumar los errores absolutos integrados con cada indicador de átomo basta usar que éstos suman uno. Los demás errores, controlados para cada átomo por separado, pueden hacerse arbitrariamente pequeños después de fijar U.

Las bandas se preparan en orden inverso. Para $j$ fijado ya se conocen los multiplicadores posteriores y los recortes de la propia banda j. El límite exterior en (2) permite elegir todas sus bandas suficientemente grandes. Ahí se usa R, que incluye factores todavía no fijados. Para evitar esta dependencia se precisa la uniformidad siguiente, que detallamos abajo.

## 7. El factor R también crece

En la aplicación $R=R_{i',j-1}$ tiene al menos un factor, por $i'<j-1$. Primero se hace tender V a infinito en $m_{i+1}$ para cada R fijado. Ahora, **todavía para n,h,u fijos**, promediar también en $m_{i'+1}$ con todos los factores posteriores fijos. En efecto las cuatro funciones en $W_n$, restituyendo el desplazamiento absorbido en G, llevan exponentes
$$
             \pm(Rn+(R-1)/2),\qquad
             \pm(R(n+h)+(R-1)/2).
$$
Como polinomios del índice de los impares $m_{i'+1}$ tienen pendientes distintas pues $n,h>0$. Una G original tiene proyección nula. Por (1), la media de $\|W_n^0\|_2$ tiende a cero, también en la parte permitida de esa banda. Es decir, al final del §4 en lugar de la media de las normas de D se puede poner cero. La estimación de (2) vale por tanto en la versión iterada con tres límites, primero el corte en $m_{i+1}$, luego el de $m_{i'+1}$ y por último el de $m_j$.

Más precisamente para un error prescrito, elegir las bandas de $m_j$ bastante grandes para los errores de (3), de la aproximación de w y de la diagonal. Fijadas éstas y los otros factores de R, las bandas de $m_{i'+1}$ pueden satisfacer la estimación para los finitos n,h,u. Finalmente en $m_{i+1}$ se tienen fijados todos los demás parámetros y se satisface el coste requerido en el promedio cuadrático de P. Sólo hay finitas parejas, centros, colores y funciones para cada J, y las bandas necesarias para aproximar la medida por CRT son finitas y se pueden tomar tan lejanas como se quiera. Así son compatibles todas las precisiones.

De este modo se obtiene (5) de retornos en variación total esperada y se aplica allí el §6 sin cambiar las constantes, con $rt+\delta$ para el defecto de bondad pues U es medible en $\mathcal K$. En §7 de retornos se mantiene la transferencia al problema original bajo las hipótesis aquí anunciadas.

## 8. Un ejemplo de alcance

Un producto de una rotación totalmente ergódica y un sistema débilmente mezclante es totalmente ergódico. Su factor de Kronecker es la rotación, y el cuadrado relativamente independiente sobre ella es el producto con dos copias del segundo sistema. Es ergódico en cada potencia no nula. Si se pasa a un factor de la ley original, la proyección ortogonal sobre el factor conmuta con el desplazamiento, por lo que las proyecciones espectrales puntuales de sus funciones se mantienen dentro del factor. Así la proyección de sus funciones sobre la rotación es exactamente la proyección sobre su propio Kronecker. Se conserva la propiedad de mezcla relativa por el criterio de correlaciones de Bergelson y Leibman §2.2.

En particular entra el ejemplo sugerido en el [control de retornos](../review-839-transferir.md) con una sucesión genérica para una ley binaria débilmente mezclante no trivial de entropía cero y una rotación irracional. Todo acoplamiento invariante de esos sistemas es producto, pues las autofunciones no constantes de la rotación tienen proyección nula en el sistema débilmente mezclante. La paleta fina recupera los símbolos binarios y tiene entropía cero. Por eso aquella paleta no cumple la condición de la cola de retornos, pero sí este criterio. El ejemplo distingue los criterios, sin excluir que la colisión concreta se pueda demostrar por otro medio.
