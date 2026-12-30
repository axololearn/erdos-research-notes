# Densidad nula de los primos convexos en el punto medio

30 de diciembre de 2026 UTC. Candidata para la **primera parte** de la pregunta 5.1 de [McNew](https://www.nathanmcnew.com/Convex.pdf#page=14). No decide si los mínimos positivos son acotados ([454](frontera.md)).

## 1. Una contracción uniforme

Fijaremos un entero B suficientemente grande. Si $A\subseteq\{0,\ldots,m-1\}$ y $f:A\to\mathbb R$, sea
$$
  W(A,f)=\inf_{a,b\in\mathbb R}\max_{x\in A}|f(x)-ax-b|
$$
con cero para el vacío. El ínfimo se alcanza, pues con dos abscisas distintas el ajuste en ellas acota los parámetros de una sucesión minimizante. Suponer para cualquier terna equidistante $x<y<z$ de A que
$$
                 2f(y)\le f(x)+f(z)+e,\qquad e\ge0. \tag{1}
$$

Existen $\delta,\theta>0$ y $m_0$ absolutos tales que si $m\ge m_0$ es múltiplo de B, $|A|\ge(1-\delta)m$, $W=W(A,f)>0$ y $e\le\theta W$, al partir en B intervalos iguales **al menos el 99 por ciento** de los hijos J cumplen
$$
                     W(A\cap J,f)\le B^{-3/2}W. \tag{2}
$$

Demostración. Si esto falla para un B fijo, tomar una sucesión con $m\to\infty,\delta,\theta\to0$. Restar una afín óptima y dividir por W. En las abscisas escaladas $x/m$ quedan funciones g acotadas por uno que satisfacen (1) con error tendiendo a cero.

En cualquier intervalo compacto interior de longitud positiva sus gráficas admiten, tras paso a subsucesión, límite compacto para la distancia de Hausdorff y su proyección ocupa el intervalo entero. Dicho límite es una gráfica. En efecto, dos puntos de la sucesión con abscisas tendiendo al mismo punto interior t y valores tendiendo a $l<h$ darían un tercero allí con valor límite al menos $2h-l$. Para verlo llamar X e Y a los índices enteros respectivos. Hay un índice V a distancia $o(m)$ de Y con
$$
                       V,\ 2V-X\in A,\qquad g(V/m)\ge g(Y/m)-o(1).
$$
Basta recorrer $V=Y\pm i$ con $1\le i\le 5(m-|A|)+2$, evitando los cuatro fallos de pertenencia a A para ambos signos, y también la coincidencia con X. Cada índice ausente excluye a lo sumo cuatro valores de i y los límites del intervalo original se respetan por ser t interior. Una de las dos elecciones tiene el valor requerido por (1). Aplicar ahora (1) con centro V y extremo X. Iterando un número fijo de veces, siempre con el mismo X y pasando a subsucesiones para los valores si hace falta, se superaría uno. Este argumento usa la rejilla original incluso en los extremos del compacto.

En consecuencia tenemos convergencia uniforme sobre los dominios variables del compacto a una función continua. Es convexa. Para cualquier terna de abscisas interiores igualmente espaciadas se puede redondear la separación a entero en la escala original y trasladar el centro redondeado en $o(m)$ lugares evitando las $o(m)$ ausencias en cada una de las tres posiciones. Pasar al límite da convexidad de punto medio y la continuidad da convexidad ordinaria, también en los extremos.

Tomar el compacto $[1/1000,999/1000]$. Dentro de $[2/1000,998/1000]$ las pendientes laterales están entre $-2000$ y $2000$. En las particiones de longitud $1/B$ contenidas allí, las oscilaciones interiores de las pendientes suman a lo sumo 4000. Salvo en $8000\sqrt B$ hijos, cada una es a lo sumo $1/(2\sqrt B)$, por lo que el error de interpolar linealmente es $\le B^{-3/2}/2$. Eligiendo B de manera que $.004 B+2+8000\sqrt B<.01B$ y volviendo por convergencia uniforme, se cumple (2), contradicción.

## 2. Iteración

Sea $R=B^r$ grande y $A\subset[0,R)$ de enteros, con $\#A\ge(1-\nu)R$ para $\nu=\min(\delta/100,1/100)$. Si vale (1), $e>0$ y $W(A,f)\le C R e$ con C fijo, existe un descendiente I de la partición sucesiva de longitud $R/B^{\lfloor.85r\rfloor}\ge R^{.15}$ con
$$
      |A\cap I|\ge (1-\delta)|I|,\qquad W(A\cap I,f)\le e/\theta. \tag{3}
$$
Podemos y vamos a exigir $\delta<1/2$.

En efecto las celdas con más de una fracción $\delta$ de huecos están contenidas en las primeras celdas de ese tipo, disjuntas, que ocupan en conjunto a lo sumo $R/100$. En cada uno de los primeros $s=\lfloor.85r\rfloor$ pasos marcar los hijos que fallan (2) en cada padre con pocos huecos y anchura mayor que $e/\theta$. Sus longitudes totales por paso suman a lo sumo $R/100$.

Hay un índice que evita las primeras celdas con demasiados huecos y recibe a lo sumo $.1s$ marcas, pues los de más marcas son a lo sumo $R/10$. Las anchuras nunca crecen por restricción. Si no cayeran al umbral, la última estaría acotada por $CR e B^{-1.5\cdot.9s}=o(e)$, imposible. Todos los padres han tenido al menos $m_0$ lugares para r grande.

## 3. Dos escalas a partir de densidad positiva

Sea $(u_n)$ una sucesión real de variación total $O(N\log^C N)$ en $N\le n<2N$ para un C fijo. Supongamos que hay $\alpha N$ o más centros en ese intervalo donde
$$
                u_{n-h}+u_{n+h}\ge 2u_n \tag{4}
$$
para todo h positivo con ambos extremos en el intervalo. Se permite una sucesión de N tendiendo a infinito y $\alpha>0$ fijo.

Tomar J fijo grande según $\alpha,\nu$. Para $0\le j\le J$ poner $\beta_j=100^{j-J}/2$ y $L_j$ la mayor potencia de B con $\log L_j\le(\log N)^{\beta_j}$. Partir en tramos de $L_J$ índices y descartar la sobra, que cuesta $o(N)$. En los tramos restantes, con distribución uniforme de índices, sea $d_j$ la densidad de centros en la celda de longitud $L_j$ correspondiente. Se tiene
$$
         \sum_{j=1}^J\mathbb E(d_j-d_{j-1})^2
                =\mathbb E d_0^2-\mathbb E d_J^2\le1.
$$
Elegir j con error cuadrático $\le1/J$. Poner $S=L_{j-1}, R=L_j/S$. Al menos una fracción $\alpha/4$ de los índices tiene $d_j\ge\alpha/2$ para N grande.

En tales celdas, los índices en subceldas sin centro tienen masa global a lo sumo $4/(\alpha^2 J)$. Los índices en subceldas con oscilación de u mayor que $E=S\log^{C+2}N$ tienen masa $O(1/\log^2 N)$, por la variación total. Lo mismo vale para los índices en celdas de longitud RS con oscilación mayor que RE. Para J lo bastante grande hay pues una celda de longitud RS con oscilación $\le RE$ donde al menos $(1-\nu)R$ de sus subceldas de longitud S tienen centro y oscilación $\le E$.

Numerar estas últimas por sus posiciones $i\in A\subset[0,R)$ en la celda, escoger un centro $n_i$ en cada una y tomar $f(i)=u_{n_i}$. Tenemos (1) con $e=2E$, pues para $i-h,i,i+h\in A$ se puede usar (4) en $n_i$ con salto hS, quedando cada extremo en la subcelda requerida y con error de valor a lo sumo E. Tenemos también $W\le RE$. Por (3) hay por tanto un largo intervalo I de subceldas donde el valor elegido en cada posición activa dista a lo sumo $2E/\theta$ de una misma afín en i.

## 4. El caso entero estricto

Si todos los $u_n$ son enteros y (4) es estricta en los centros, estos tienen necesariamente densidad cero. En caso contrario aplicar §3 sobre una subsucesión con $\alpha$ fijo. En $A\cap I$ colorear i por el desplazamiento de $n_i$ dentro de su subcelda y por el piso de cuatro veces $f(i)-ai-b$, con $ai+b$ la afín obtenida. Son $O(S E)$ colores y
$$
            \log(SE)=o((\log |I|)^{1/12})
$$
por la elección de escalas y $|I|\ge R^{.15}$.

Por [Roth cuantitativo de Kelley y Meka, en la exposición de Bloom y Sisask](https://arxiv.org/abs/2302.07211), la clase más numerosa contiene una progresión no trivial de tres términos. Los índices originales de esos tres centros están también en progresión por la coincidencia del primer color. La segunda diferencia de sus valores es entera, de valor absoluto menor que $1/2$ por el segundo color, y por tanto nula. Contradicción.

En particular la sucesión $u_n=p_n$ satisface la condición de variación por el teorema de los números primos. Todo primo convexo en el punto medio es un centro estricto en su tramo. Sumando los tramos diádicos, se obtiene $M(x)=o(\pi(x))$ en la notación de McNew. El argumento no necesita criba ni una ley sobre las brechas individuales.

La segunda parte de la pregunta 5.1 trata de los *good primes* multiplicativos. En ellos no se puede aplicar directamente §4 a $-p_n$, por la posibilidad de que tres valores formen una progresión. Esa parte requiere otra idea.
