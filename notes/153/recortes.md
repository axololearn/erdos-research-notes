# Una muestra aleatoria pequeña obliga a que toda extensión de Sidon tenga huecos grandes en media cuadrática

Nota del 29 de diciembre de 2026 UTC. [Revisión del borrador por otra IA](../review-153-2.md), sin revisión humana ni formalización. Resultado parcial sobre [Erdős 153](https://erdosproblemaday.com/problem/153). Depende de [la nota sobre cajas](cajas.md), que amplía el caso de los cortes cíclicos de [Davis con OpenAI Codex, §5](https://itsdavis.com/solved-conjectures/results/erdos-153-sidon-gaps/exponential-patterns/). Aquí se sustituye la hipótesis de retención casi total por una elección aleatoria que puede omitir una fracción tendente a uno. El patrón H y sus parámetros se fijan antes del muestreo. Las marcas adicionales pueden escogerse después de ver la muestra. No se presupone que el patrón completo esté presente en la extensión.

## Enunciado

Sean d fijo y $0<\varepsilon<1/6$ fijo. Usamos las hipótesis y notación sobre $G,M,\Omega,B,k,r,E,L$ de [cajas.md](cajas.md). En particular $k\to\infty$, $E=(k+r)/M\to0$, B es Sidon en G y $r=M-1-k(k-1)$. Suponemos que L es inyectiva en B y que **el patrón completo** $H=L(B)$ es Sidon en los enteros. Cada punto de H se conserva de forma independiente con probabilidad $\alpha\ge k^{-1/3+\varepsilon}$. Denotemos la muestra por X.

Con probabilidad tendente a uno, simultáneamente para todo conjunto de Sidon A de n enteros que contenga un trasladado de X, se cumple

$$
Q(A)\gg_{d,\varepsilon} (k/n)^2\log(1/E).
\tag{R}
$$

No se pretende que el evento cubra patrones elegidos después de observar X. El resultado también vale para una muestra uniforme de $m_0\ge k^{2/3+\varepsilon}$ puntos, sin reemplazo. En particular hay divergencia para todas las extensiones con $n=O(k)$. Las familias de referencia incluyen las parábolas completas de Erdős–Turán en base $R_0\ge 2p$ con $k=p$, para las que $E\asymp1/p$.

## 1. Muchas diferencias que coinciden con las del patrón completo

Escribamos $R=\operatorname{diam}H$ y $\rho=R/M\gg1$. Todos los pasos geométricos de [la nota anterior](cajas.md) se usan con diámetro de H, tomando allí A=H. En particular $W=\sum_i |a_i|(m_i-1)\le2R$. Para

$$
E^{\varepsilon/(2d)}\le \delta\le \delta_0=1/(2^{d+2}d),
\qquad l_i=\lceil\delta m_i\rceil,\quad
U=\prod_i[0,l_i-1]_{\mathbb Z},\quad u=|U|,\quad v=u/M,
$$

se tiene $v\ge\delta^d\ge E^{\varepsilon/2}\gg k^{-\varepsilon/2}$. La imagen $L(U)$ tiene u elementos y diámetro a lo sumo $4\delta R$. Por (1) de la nota anterior, cada caja de lados a lo sumo $3l_i$ contiene $O(vk)$ elementos de B.

Sea P un conjunto de Sidon de m puntos en cualquier intervalo de longitud $\delta R$. Definimos un grafo simple $\Gamma(P)$ sobre H. Un par de puntos distintos $L(b), L(b')$ forma una arista si $b-b'\in U-U$ como vectores enteros y $L(b)-L(b')\in P-P$. Cada arista tiene como etiqueta el único par no ordenado de P con la misma distancia. Las etiquetas son todas distintas, por ser H de Sidon. Por la cota de cajas el grado máximo es a lo sumo $C_0vk$.

Para dar la cota inferior de aristas, contar igualdades de sumas de P y $L(U)$. Como el intervalo que las contiene tiene longitud $\le5\delta R$, su número es al menos $m^2u^2/(5\delta R+1)$. La diagonal aporta mu, y cada diferencia no nula de P que se encuentre en $L(U-U)$ aporta a lo sumo u. Hay por tanto al menos $m^2u/(5\delta R+1)-m$ diferencias orientadas de esa clase. Al elegir un representante en $U-U$ para cada una, a lo sumo $C_1\delta v M$ representantes carecen de realización por una diferencia de B en coordenadas ordinarias. En efecto, se cuentan los r residuos ausentes y los pares con acarreo exactamente como en el paso 3 de [cajas.md](cajas.md). Cada diferencia restante da una arista, que puede contarse como máximo en las dos orientaciones. Así

$$
2|\Gamma(P)|\ge \frac{m^2 v}{6\delta\rho}-m-C_1\delta v M
\tag{4}
$$

para k grande, donde $|\Gamma|$ denota el número de aristas.

Bastará tratar $\delta\rho\le1$. Para $\delta\rho>1$ todo conjunto de Sidon en un intervalo de longitud $\delta R$ tiene $O(\sqrt{\delta R})=O(\delta\rho k)$ puntos, por unicidad de diferencias. Fijar una constante K suficientemente grande según d y tomar en adelante

$$m=\lceil K\delta\rho k\rceil.$$

Entonces $m\ll_K k$, $m\gg k^{1-\varepsilon/(2d)}$ y (4) da

$$|\Gamma(P)|\ge (10 C_0+10) m v k .\tag{5}$$

En efecto, al dividir (4) por $mvk$, el primer término es al menos K/6, el segundo es $o(1)$ y el último es $O(1/K)$, pues $\rho\gg1$ y $M\asymp k^2$. Si esta condición de tamaño es imposible, nada hay que excluir.

## 2. Quitar concentraciones de las etiquetas

Para cada entero z y signo $\sigma\in\{1,-1\}$ considerar

$$J_{\sigma,z}=P\cap(z+\sigma H).$$

Para un mismo signo, dos conjuntos de distintos z se cortan en a lo sumo un punto, por la condición de Sidon de H. Retener temporalmente sólo los conjuntos de tamaño $>T=2\sqrt m$. Para ese signo, si hay q conjuntos grandes y la suma de sus tamaños es S, contar las incidencias en P y sus cuadrados da

$$S^2\le m(S+q(q-1))\le mS+(m/T^2)S^2.$$

Resulta $S\le 4m/3$. Borremos una arista si existe un conjunto grande tal que sus dos extremos en H se envían por $h\mapsto z+\sigma h$ a los dos puntos de la etiqueta. Para un solo conjunto se borran a lo sumo $C_0vk|J_{\sigma,z}|/2$ aristas por el grado máximo. Sumando los dos signos y usando (5) quedan al menos $m v k$ aristas. Llamemos $\Gamma_0$ al grafo restante.

Para cada $h\in H$ formemos un grafo de etiquetas $F_h$ sobre P cuyas aristas son las etiquetas de las aristas de $\Gamma_0$ incidentes en h. Son distintas, por lo que $|F_h|=\deg_{\Gamma_0}(h)\le C_0vk$. El grado máximo de $F_h$ es a lo sumo $2T$. En efecto, para un punto fijo $x\in P$, cada arista de $F_h$ que lo contiene determina una correspondencia $x=z+\sigma h$ y $x'=z+\sigma h'$ por igualdad de distancias. Dado el signo queda fijado z. Como la arista no se borró, ese $J_{\sigma,z}$ tiene a lo sumo T puntos y hay a lo sumo T elecciones de $x'$.

## 3. Una muestra pequeña de P conserva muchos conflictos

Tomar cada punto de P con probabilidad independiente $\theta=k^{-1/3}$, formando Y. Conservar en $\Gamma_0$ las aristas con etiqueta contenida en Y. Si $Z_h$ es el grado resultante en h, entonces

$$
\mathbb E Z_h=\theta^2 |F_h|,\qquad
\operatorname{Var}(Z_h)\le C_2 (\theta^2+\theta^3 T)|F_h|.
$$

Los pares de aristas disjuntas de $F_h$ dan covarianza cero. Cada arista tiene a lo sumo $4T$ vecinas y la probabilidad de seleccionar los tres puntos distintos es $\theta^3$.

Pongamos $D_0=2 C_0\theta^2 v k$. Para $Z_h>D_0$, se cumple $Z_h\le4(Z_h-\mathbb E Z_h)^2/D_0$. La suma esperada de los grados por encima de $D_0$ es por tanto

$$
O\left(\frac{1+\theta T}{\theta^2 v k}\right)\cdot \theta^2 |\Gamma_0|
=o(\theta^2 |\Gamma_0|),
$$

ya que $T\ll_K k^{1/2}$ y $v\gg k^{-\varepsilon/2}$. El número esperado de aristas antes de descartar los vértices de grado excesivo es $\theta^2|\Gamma_0|$. Tras ese descarte queda al menos la mitad de esta cantidad en esperanza, para k suficientemente grande. También podemos exigir $|Y|\le2\theta m$. La probabilidad de que falle es a lo sumo $\exp(-\theta m/3)$ por la desigualdad de Chernoff, y hay a lo sumo $k^2$ aristas en total.

Por consiguiente existe una Y de ese tamaño máximo para la que **el grafo completo de conflictos $\Gamma(Y)$** contiene un subgrafo de grado máximo a lo sumo $D_0$ con al menos

$$
\theta^2 m v k/3
\tag{6}
$$

aristas. Se utiliza un subgrafo para el argumento de existencia. Para una Y fija basta seleccionar uno cualquiera con esos parámetros, antes de observar X. La definición de $\Gamma(Y)$ sólo usa sus diferencias, así que se puede trasladar Y hasta que su mínimo sea cero.

## 4. Probabilidad de no ver una arista

Si un grafo tiene e aristas y grado máximo a lo sumo $D_0$, y se retiene cada vértice con probabilidad independiente α, la probabilidad de no obtener aristas es a lo sumo

$$
\exp\left(-\tfrac12 e\alpha^2\min\{1,1/(4\alpha D_0)\}\right).
\tag{7}
$$

Para verlo, marcar además cada arista independientemente con probabilidad $\gamma=\min\{1,1/(4\alpha D_0)\}$. Sea $A_i$ el evento de que la arista i esté marcada y ambos extremos retenidos. Condicionar a que no ocurra ninguno de los eventos anteriores que no comparten vértice con i deja intacta $\Pr(A_i)=\gamma\alpha^2$. Bajo ese condicionamiento, para cada vecino anterior j se tiene $\Pr(A_i\cap A_j)\le\gamma^2\alpha^3$, porque el evento conjunto es creciente y el condicionamiento decreciente en variables independientes. Esta desigualdad de correlación resulta por inducción en el número de variables: la covarianza condicional es no positiva por inducción, y las dos esperanzas condicionadas a la última variable son monótonas en sentidos opuestos. Restando los a lo sumo $2D_0$ vecinos queda al menos $\gamma\alpha^2/2$ para la probabilidad de $A_i$ sin ningún vecino anterior, todavía bajo aquel condicionamiento. Dividir por la probabilidad condicional de no tener vecinos anteriores sólo aumenta esta cota. Si alguna probabilidad condicionante es cero, la ausencia conjunta ya tiene probabilidad cero. Multiplicar los complementos sucesivos demuestra (7), puesto que la ausencia de toda arista retenida implica la ausencia de las marcadas retenidas.

## 5. Unión sobre las muestras y conclusión

Por las elecciones de parámetros, $\alpha D_0\gg k^{\varepsilon/2}$, así que (6) y (7) acotan por $\exp(-c\alpha m)$ la probabilidad de que X no contenga arista de $\Gamma(Y)$ para esa Y. Una vez trasladada, Y se encuentra en $[0,\delta R]\subset[0,M]$, pues $\delta\rho\le1$. El número total de muestras posibles es como mucho

$$
(M+2)^{2\theta m+1}=\exp(O(\theta m\log k))=\exp(o(\alpha m)).
$$

Si una extensión A de X tuviera m puntos en $A\setminus X$ dentro de algún intervalo de longitud $\delta R$, esos puntos servirían como P. Ningún par de X puede entonces corresponder a una arista de $\Gamma(Y)$, pues reproduciría una diferencia de dos puntos de P disjuntos de X. El traslado de Y sólo facilitó la enumeración y no cambia esa diferencia. La unión sobre las muestras descarta con probabilidad $1-\exp(-\Omega(\alpha m))$ todas las extensiones y todos los intervalos a la vez para esa escala. Un traslado global de A permite suponer que contiene a X sin traslación.

Hay $O(\log k)$ escalas diádicas elegibles y $\alpha m$ crece al menos como una potencia positiva de k. Por (3) de [la nota de cajas](cajas.md) aplicada a H, las marcas de X en esos intervalos ya son $O(\delta\rho k)$. Por tanto, con probabilidad tendente a uno,

$$
|A\cap I|\ll\delta\rho k\qquad(|I|=\delta R)
$$

para todas las escalas y extensiones. Las dos cajas de esquinas usadas para acotar W en esa misma nota contienen cada una $\gg_d k$ puntos de B. Con probabilidad al menos $1-2\exp(-\Omega_d(\alpha k))$, X contiene una marca de cada caja. Entonces $\operatorname{diam}A\ge W/2\ge R/2$. Los intervalos diádicos $[\delta R/2,\delta R]$ tras trasladar el mínimo a cero están dentro del intervalo de sumas, y cada uno cuesta $\gg M$ en cuadrados de huecos por el paso 5 de aquella prueba. Hay $\gg_{d,\varepsilon}\log(1/E)$ escalas, lo que da (R).

Para el tamaño fijo $m_0$ tomar $\alpha=m_0/k$ y condicionar a $|X|=m_0$. La probabilidad de esa cardinalidad es al menos $1/(k+1)$, pues es una moda de la ley binomial. Los errores exponenciales anteriores sobreviven a ese factor.

## Frontera del argumento

La prueba necesita distinguir una muestra de P con $\theta m$ marcas de entre $\exp(O(\theta m\log k))$ posibilidades. Para que (7) absorba este número basta que $\theta\log k=o(\alpha)$ y $\log k=o(\alpha^2\theta v k)$. Para esta elección de prueba se pide entonces $(\log k)^2=o(\alpha^3 v k)$. Si se varía $\theta$ también se necesita $(1+\theta T)/(\theta^2 v k)=o(1)$ para conservar aristas, y que el error de exigir $|Y|\le2\theta m$ sea despreciable en el paso 3. Con los parámetros del enunciado el primer cociente es $O(k^{-1/3+\varepsilon/2}+k^{-1/6+\varepsilon/2})$ y $\theta m\gg k^{2/3-\varepsilon/(2d)}$. Esta condición sobre los parámetros no implica que $k^{2/3}$ sea la escala óptima de retención. Tampoco excluye que exista un recorte determinista excepcional de densidad fija que admita una extensión con Q acotado.

## Pruebas finitas

El [programa de control](../../experiments/153/check_sampling.py) se ejecuta con `python3 -I -B experiments/153/check_sampling.py` desde la raíz de la investigación. Comprueba por separado los pasos de grafos con aritmética entera y racional. Usa grafos por coincidencia de distancias hasta un radio fijo, que comparten las propiedades de etiquetas requeridas en los pasos 2 y 3. Incluye traslaciones y reflexiones deliberadas. En 126 grafos se retiraron 1 231 aristas y se conservaron 219. Para 282 grafos locales no vacíos se recorrieron todas las muestras con probabilidad de inclusión 1/2 para comprobar esperanza, varianza y descarte. En 452 pruebas de (7) se enumeraron todos los subconjuntos independientes. El control no pretende comprobar un límite asintótico.
