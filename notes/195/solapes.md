# Trasladar un anillo completo a ambos signos

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Esta vez sí se usa que cada etiqueta tenga sólo un número finito de predecesores. La comparación es con [la compresión de cuaternas](compresion.md). No se presupone un desplazamiento común a todos los radios.

## 1. Resultado

Considerar una enumeración de los enteros sin cuaternas aritméticas en orden. Fijar $0<\alpha\le1$ real y $K\ge3$ entero. Para cada signo elegido y para infinitos n hay una constante $c>0$, independiente de n, con una de las siguientes conclusiones. Se dan los rótulos para el signo positivo y se reflejan todos para el negativo.

* Hay al menos $cn^2$ inversiones simultáneas con los cuatro términos en $[-Rn,Rn]$, donde $R=3K+10$.
* Para **todo** entero $D$ con $(1+\alpha)n<D\le Kn$, hay al menos $cn$ etiquetas $x\in[n,(1+\alpha)n]$ con al menos una de las dos comparaciones
$$
       T_n(x+D)>T_n(x)+cn,\qquad
       T_n(x-2D)>T_n(x-D)+cn .                                \tag{1}
$$
Aquí $T_n$ es el rango en la ventana $[-Rn,Rn]$, a partir de uno.

En particular, con escasez cuadrática de inversiones simultáneas en todos los radios no se puede cubrir asintóticamente toda una semirrecta por familias de copias desplazadas como en [compresión](compresion.md) para casi todas las etiquetas de cada anillo. Se permite que D cambie con n. Los infinitos n pueden ser distintos para cada signo.

## 2. Pegado lineal de distancias de Kendall

Sea M una potencia de dos y $k\ge1$ fijo. Dividir un intervalo de $(k+1)M$ enteros consecutivos en bloques $B_0,\ldots,B_k$ de longitud M. Sea $I_j=B_{j-1}\cup B_j$, $1\le j\le k$. Para cualquier orden usar $D(J)$ para el mínimo número de parejas que discrepan en J con un orden binario. Entonces
$$
       D(B_0\cup\cdots\cup B_k)\ll_k M+\sum_{j=1}^k D(I_j).     \tag{2}
$$
El término lineal importa para pares de distancia grande que están juntos en el orden binario truncado.

Elegir para cada $I_j$ un orden binario óptimo. Al truncarlo a las clases módulo M se obtiene una permutación de esas M clases. Sea $P$ la primera de estas permutaciones. Dos permutaciones sucesivas discrepan sobre a lo sumo $D(I_j)+D(I_{j+1})$ parejas de clases, pues en el bloque común hay un representante por clase. Luego por la desigualdad triangular en cada $I_j$ el número de desacuerdos con P entre clases diferentes es a lo sumo
$$
        D(I_j)+8\sum_i D(I_i).
$$
El factor ocho permite cuatro parejas de etiquetas por pareja de clases y dos cargos a cada ventana al sumar distancias sucesivas.

Numerar las clases según P por $0,\ldots,M-1$. Sean x e y dos etiquetas con números de clase $p<q$ que aparecen en orden inverso. Fijar ventanas $I_i,I_j$ que las contienen, elegidas por una regla fija para cada etiqueta. Recorrer las ventanas consecutivas desde una hasta la otra, en cualquiera de los sentidos espaciales. Con $d=|j-i|+1$ hay d ventanas y $d-1$ bloques de solape. Si $q-p<d$ se tienen en total $O_k(M)$ posibilidades, por las multiplicidades acotadas. En otro caso usar los números de clase
$$
               r_l=p+\left\lfloor l(q-p)/d\right\rfloor,
                    \qquad 0\le l\le d .
$$
Son estrictamente crecientes. En cada bloque de solape l, $1\le l<d$, tomar el único representante de $r_l$. Junto con x e y se forma una cadena en la que cada pareja consecutiva pertenece a la ventana correspondiente. Una de estas parejas tiene que discrepar con P.

Fijados i, j, l y esa pareja de clases $r_l,r_{l+1}$, hay a lo sumo $2d+1$ opciones para $q-p$, pues
$$
               |d(r_{l+1}-r_l)-(q-p)|<d .
$$
Con la diferencia fijada, $r_l$ determina p. Cada clase tiene $k+1$ representantes en el intervalo completo. Así los cargos a cada desacuerdo local tienen multiplicidad $O_k(1)$. Completando P por el primer árbol escogido, las parejas dentro de la misma clase cuestan a lo sumo $M\binom{k+1}2$. Esto demuestra (2).

## 3. De la escasez local a toda una semirrecta

Para cualquier orden de los positivos, si en cada $[n,(1+\alpha)n]$ hay $o(n^2)$ ternas aritméticas en orden, en cualquiera de los dos sentidos, entonces en $[1,N]$ también hay $o(N^2)$ ternas.

En efecto, por [doble radio](doble-radio.md) en un intervalo de dos bloques de longitud M el valor de D está acotado por una constante por el número de ternas en el intervalo de longitud $4M$ que empieza en el mismo sitio. La traslación conserva la clase de órdenes binarios porque permuta nodos y sus dos hijos. Fijar $\gamma>0$ pequeño y tomar M potencia de dos entre $\alpha\gamma N/16$ y $\alpha\gamma N/8$. Empezando en $\lceil\gamma N\rceil$, tomar tantos bloques como hagan falta para cubrir hasta N. Son $O_{\gamma,\alpha}(1)$. Para cada ventana empezada en n, los $4M$ puntos están en $[n,(1+\alpha)n]$. Por tanto cada distancia local es $o_{\gamma,\alpha}(N^2)$ y por (2) también la del intervalo cubierto. Cada terna en orden contiene una comparación consecutiva contraria al árbol, y cada pareja interviene de ese modo en a lo sumo dos ternas. Las ternas que tocan el tramo anterior a $\gamma N$ son $O(\gamma N^2+N)$. Hacer tender $\gamma$ a cero demuestra la afirmación.

## 4. Ternas locales por traslación

Suponer que §1 falla en los positivos. Para cada constante suficientemente pequeña sólo hay finitos n que cumplen una de las conclusiones. Tomando una sucesión de constantes tendiente a cero por escalones suficientemente largos, en todas las ventanas hay $o(n^2)$ inversiones simultáneas, y para cada n grande se dispone de $D=D_n$ como en §1 para el cual, salvo $o(n)$ valores de x, fallan las dos comparaciones (1) con un mismo margen $o(n)$.

Las cuaternas
$$
                         x+D,\quad x,\quad x-D,\quad x-2D
$$
son disjuntas al variar x en el anillo, porque su longitud espacial de variación es menor que D. Por [compresión §§1–3](compresion.md), tras descartar $o(n)$ etiquetas x sus cuatro rangos distan $o(n)$ uniformemente. Si hay $\gg n^2$ ternas u, v, w de paso con signo en el anillo que se leen en ese orden, podemos suponer que sus tres puntos evitan el descarte y que ambas diferencias de rangos exceden el doble del error uniforme. En efecto, cada etiqueta pertenece a $O(n)$ ternas y cada pareja consecutiva de rangos próximos determina la terna, con $o(n^2)$ pérdidas.

Así en el orden se lee
$$
                        u+D\prec v\prec w-D.
$$
Es una terna mixta porque $D>(1+\alpha)n$, y el cuarto punto $2(w-D)-v$ está también en la ventana. Para evitar el cuatro se fuerza una inversión simultánea de centros $v,w-D$. Estos centros determinan u, v y w, contradicción a la escasez. El argumento sirve para ambos signos del paso de la terna interna. Luego por §3 hay $o(N^2)$ ternas de todo tipo en $[1,N]$.

Ahora el [teorema de una semirrecta](simultaneas.md) da cuadráticamente muchas inversiones simultáneas en radios arbitrariamente grandes. Sus hipótesis se cumplen incluso contando todos los pasos. Basta agrandar cada radio hasta el múltiplo siguiente de R para contradecir la escasez en nuestras ventanas. Éste es el uso del pasado finito, en el argumento de elección de un radio para una etiqueta central de aquel teorema.

## 5. El desplazamiento variable $D=2x$

En el caso centrado hay una barrera **en cada ventana finita**, sin usar el tipo de orden. Existe $c>0$ tal que para todo N suficientemente grande en todo orden sin cuaternas de $[-4N,4N]$ hay $cN^2$ inversiones simultáneas o hay al menos $cN$ enteros $1\le x\le N$ con
$$
         T(3x)>T(x)+cN\qquad\text{o}\qquad T(-3x)>T(-x)+cN,
$$
donde T denota el rango entero en esa ventana.

Si falla el resultado, en una sucesión con $o(N^2)$ inversiones simultáneas se tienen ambas desigualdades opuestas con margen $o(N)$ salvo $o(N)$ etiquetas x. Cada etiqueta corresponde a lo sumo a dos cuaternas $(3x,x,-x,-3x)$. Por [compresión](compresion.md), salvo $o(N)$ valores de x, sus cuatro rangos distan $o(N)$ uniformemente.

Primero mostraremos que son escasas las ternas locales de los positivos. Sea $u\prec v\prec w$ una terna aritmética de paso no nulo, con $p=2u-v$ también en $[1,N]$ y $u,v,w\in[1,N]$. La ausencia de cuaternas da $u\prec p$. Aplicar la compresión de los rangos en u, v y w. Salvo $o(N^2)$ elecciones, quedan
$$
                         3u\prec p,\qquad -3v\prec -w.
$$
En efecto cada sitio excepcional cuesta $O(N)$ elecciones y las parejas consecutivas p,u y v,w con diferencia de rangos a lo sumo dos veces el error uniforme cuestan $o(N^2)$. Se tiene
$$
               3u=2p+w,\qquad 3v=p+2w.
$$
Luego es una inversión simultánea de centros $p,-w$. Estos centros recuperan la terna. Por tanto hay $o(N^2)$ ternas de este tipo.

Tomar M la mayor potencia de dos con $64M\le N$. En los quince intervalos de $4M$ puntos que empiezan en $jM+1$ para $5\le j\le19$ toda terna tiene $p\in[1,N]$, pues $5M-4M>0$ y $19M+4M+4M<N$. Por doble radio en cada intervalo seguido de §2 se obtiene un solo orden binario T' a distancia $o(N^2)$ del dado en $[5M+1,21M]$.

Considerar ahora las dos clases de impares módulo cuatro en $[5M+1,6M]$. En T' una precede por completo a la otra. En el orden dado, por la distancia $o(N^2)$, salvo $o(N^2)$ elecciones de un x de la primera y un y de la segunda, se tiene $x\prec y$ pero $3y\prec3x$, pues triplicar intercambia ambas clases y conserva los productos en el intervalo mayor. La compresión de x con $3x$ y de y con $3y$ obliga a que la pareja x,y tenga diferencia de rangos $o(N)$ salvo $o(N^2)$ excepciones. Pero a lo sumo $o(N^2)$ parejas tienen tal diferencia, contradicción.

La conclusión sigue siendo una disyuntiva. Al contrario de un paso común, el paso $2x$ permite usar a la vez la reflexión de los extremos de una terna y la permutación de las dos clases impares al triplicar.

Dos controles independientes en [solapes](../review-195-solapes.md) y [copias](../review-195-copias.md). Los cálculos discretos de las dos transferencias y de la pendiente interpolada se recogen en el [registro de Lean](lean.md).
