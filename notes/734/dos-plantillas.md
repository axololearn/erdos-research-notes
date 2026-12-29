# Dos plantillas con frecuencias de tamaño acotadas y cuentas exactas por celdas

29 de diciembre de 2026 UTC. Resultado parcial constructivo para [Erdős 734](https://erdosproblemaday.com/problem/734). La [revisión independiente de otra IA](../review-734-12.md) no detectó un error y añadió una obstrucción a la unicidad. Sin revisión humana ni formalización. **Queda abierta la unicidad por pareja.** El resultado siguiente admite parejas sin cubrir y parejas cubiertas dos veces.

## Enunciado

Para todo n suficientemente grande existe una familia de bloques distintos sobre n puntos con las propiedades siguientes. Las constantes implícitas son absolutas.

1. Cada bloque tiene tamaño comparable a $\sqrt n$. Cada tamaño aparece $O(\sqrt n)$ veces.
2. Cada pareja de puntos distintos aparece en cero, uno o dos bloques. Dos bloques distintos se cortan en a lo sumo cuatro puntos.
3. Todos los puntos pertenecen al mismo número de bloques. Hay una partición en $\asymp n^{1/4}$ celdas llenas de tamaño $H\asymp n^{3/4}$ y a lo sumo dos celdas menores. Para **todo** punto P, incluso de una celda menor, y **toda** celda llena A se tiene
$$
 \sum_{Q\in A\setminus\{P\}}\lambda_{PQ}=H-\mathbf1_{P\in A},           \tag{1}
$$
donde $\lambda_{PQ}$ es el número de bloques que cubren la pareja.

Es posible prescindir de las celdas menores en una sucesión de órdenes de cocientes acotados.

La [construcción de López Sanz](https://github.com/llopez-s/erdos-734-incidence-bounds/tree/main/local-counts) obtiene simultáneamente cargas exactas en una partición más fina y una cota absoluta sobre la multiplicidad por pareja. De ella tomamos la separación entre la tabla de conteos y las etiquetas, y el método de escoger vectores de diez enteros por la identidad de Jacobi. Según ese trabajo, [Koch, teorema 2](https://doi.org/10.5281/zenodo.25134586), consigue multiplicidad de pareja a lo sumo dos y carga global exacta para órdenes cuadrados especiales. Aquí se combina el límite dos con (1), la intersección máxima cuatro y todos los órdenes, a costa de celdas mayores que las de López Sanz. No se afirma prioridad bibliográfica.

## Parámetros

Usar un primo impar $p$ entre $4n^{1/4}$ y $8n^{1/4}$, por el postulado de Bertrand. Poner $H=p^3$, $m=\lfloor n/H\rfloor$, $M=m+1$. Entonces
$$
 p/4096 < M\le p/256+1,\qquad m\asymp p.
$$
Comenzar con M celdas completas indexadas por M elementos distintos i de $K=\mathbb F_p$. Si $n=mH$ se eliminará la última celda entera. En otro caso se conservarán $m-1$ celdas llenas y se repartirán los $H+(n-mH)$ puntos restantes entre las dos últimas celdas como se detalla más adelante. Cada celda tiene p grupos indexados por $x\in K$ y cada grupo lleva $p^2$ puntos indexados por $(y,z)\in K^2$. Para órdenes sin resto se puede fijar un primo grande y tomar $n=\lfloor p/512\rfloor p^3$. Las mismas desigualdades valen y se elimina la última celda entera. Eligiendo primos en intervalos diádicos se obtienen razones acotadas.

Escribir
$$
 b=\lfloor p/10\rfloor,\quad d=p+4b,\quad W=2pb,\quad R=pd=p^2+2W.
$$
Usaremos $2p$ índices $L=(e,a)$ con $e=0,1$ y $a\in K$. Las columnas de la construcción serán las parejas $(L,u)$ para $u\in K$. Antes de asignar puntos, hay que escoger el número de grupos activos por celda y columna.

## Primera escala de la tabla

Construimos $2p$ enteros $t_L$ tales que
$$
 p/2\le t_L\le 0.89p,\qquad \sum_L t_L=R,\qquad \sum_L t_L^2=p^3,   \tag{2}
$$
y cada valor se repite $O(1)$ veces. Poner $c=(d-1)/2$ y $B=c^2+(c+1)^2$. Formar p parejas de la forma
$$
 (c-z_j,c+1+z_j),\qquad z_j\ge0,
$$
sin otra condición sobre la asignación a los índices L. La suma por pareja es d y la suma de cuadrados es $B+4\tau(z_j)$, donde $\tau(z)=z(z+1)/2$. Se requiere
$$
 \sum_{j=1}^p \tau(z_j)=N=\frac{p(p^2-B)}4\sim\frac{p^3}{200}.
$$
El número N es entero por $B\equiv1\pmod4$ y p impar. Para $m_0=p-128$, escoger $\alpha>0$ por $\sum_{j=1}^{m_0}(\alpha j)^2/2=N$. Así $\alpha\to\sqrt{3/100}$. Usar $z_j=\max(0,\lfloor\alpha j\rfloor-1)$ en esos primeros puestos. El error por defecto en cada término está entre 0 y $2\alpha j$, pues $z_j\le \alpha j$ y para $\alpha j\ge2$ se tiene $z_j\ge \alpha j-2$. El resto E es entero no negativo, a lo sumo $\alpha m_0(m_0+1)\le0.19p^2$ para p grande.

Repartir E en 16 enteros no negativos tan iguales como sea posible. Cada uno es suma de cuatro cuadrados por el [teorema de Lagrange](https://mathworld.wolfram.com/LagrangesFour-SquareTheorem.html). Para h positivo usar $h^2=\tau(h)+\tau(h-1)$ y para cero usar dos ceros. Son exactamente 128 términos, cada índice a lo sumo $\sqrt{E/16+1}<0.12p$ para p grande. En los primeros puestos $z_j\le0.18p$ y la multiplicidad de un valor es acotada porque $\alpha$ se mantiene separado de cero. Los 128 términos finales preservan ese orden de multiplicidad. Como $c/p\to0.7$, esto demuestra todas las condiciones de (2).

## Segunda escala de la tabla

Para cada i construiremos enteros $\delta_i(u)$ de módulo menor que $0.1p$ tales que
$$
 \sum_u\delta_i(u)=0,\qquad \sum_u\delta_i(u)^2=W.
$$
Los soportes de las M filas son disjuntos. Además, para $\Delta(u)=\sum_i\delta_i(u)$ cada valor aparece $O(1)$ veces cuando u recorre K. Esta última condición es la que permitirá separar los tamaños que vienen del mismo L.

Distribuir $\lfloor p/20\rfloor$ paquetes de veinte posiciones u entre las M filas, lo más equitativamente posible. Las menos de veinte posiciones sobrantes reciben ceros en todas las filas. El número $g_i$ de paquetes por fila toma a lo sumo dos valores y está entre 11 y 220 para p grande por las cotas de M. Repartir $pb$ en $g_i$ enteros N tan iguales como sea posible, siempre en el mismo orden para el mismo $g_i$. En cada paquete se eligen diez enteros $a_1,\ldots,a_{10}$ de suma de cuadrados N, y se ponen $a_1,-a_1,\ldots,a_{10},-a_{10}$ en esa fila y ceros en las demás. Se cumple $N\asymp p^2$ y $\sqrt N<0.1p$ para p suficientemente grande.

Justificamos la dispersión. Para cada N hay $\gg\sqrt N$ tuplas enteras de diez entradas y norma cuadrada N que no repiten un valor en ninguna coordenada fija. En efecto, por la [identidad de Jacobi de ocho cuadrados](https://websites.math.leidenuniv.nl/algebra/modularforms.pdf#page=45),
$$
 r_8(k)=16\sum_{d\mid k}(-1)^{k-d}d^3\asymp k^3\quad(k\ge1),
$$
pues la suma de los valores absolutos para divisores propios es a lo sumo $k^3\sum_{j\ge2}j^{-3}<k^3$. También $r_8(0)=1$. Elegir libremente dos coordenadas de módulo a lo sumo $\sqrt N/4$ da $\gg N^4$ tuplas en total. Fijada una sola coordenada hay $O(N^{7/2})$ posibilidades, eligiendo otra libremente. Seleccionar una tupla y borrar todas las que coinciden con ella en alguna coordenada permite por tanto seleccionar $\gg\sqrt N$.

Agrupar los paquetes por $g_i$ y por número de paquete dentro de la fila. Para cada grupo usar la lista anterior, repitiéndola cíclicamente si es preciso. Hay $O(p)$ paquetes por grupo y la lista tiene longitud $\gg p$. Por tanto cada valor se repite $O(1)$ veces en cada coordenada de ese grupo. Al incluir sus opuestos, sumar los grupos en número acotado e incorporar las posiciones sobrantes se obtiene la afirmación para $\Delta$.

Definir finalmente
$$
 T_{i,L,u}=t_L+\delta_i(u).                                       \tag{3}
$$
Estos enteros están estrictamente entre cero y p. Las sumas en u y en L son respectivamente $p t_L$ y $p(d+2\delta_i(u))$.

## Reparto exacto entre los grupos de una celda

Buscamos indicadores $F_{i,x,L,u}$ que cumplan simultáneamente
$$
 \sum_x F_{i,x,L,u}=T_{i,L,u},\qquad
 \sum_u F_{i,x,L,u}=t_L,\qquad
 \sum_L F_{i,x,L,u}=d+2\delta_i(u).                              \tag{4}
$$
Se hace para cada i por separado. La matriz T en L,u tiene entradas entre cero y p y márgenes p veces los enteros prescritos. Se descompone en p matrices de ceros y unos con esos márgenes enteros por el siguiente argumento de redondeo.

Si restan k capas y la matriz restante es A con entradas entre 0 y k, $A/k$ tiene los márgenes de una capa. Redondear cada entrada a su suelo o su techo preservando los márgenes es posible. En el grafo bipartito de las entradas fraccionarias cada vértice no aislado tiene grado al menos dos por ser enteros los márgenes. Seguir un ciclo y aumentar y disminuir alternadamente sus valores hasta que alguno alcance un entero elimina al menos una entrada fraccionaria sin crear otras. Repetir hasta terminar. La matriz redondeada es binaria y se puede restar de A dejando entradas entre 0 y $k-1$, ya que en los casos de 0 y k la capa quedó forzada. Esto prueba (4) por inducción.

Si $n>mH$, escribir $n-mH=h p^2+r$ con $0\le r<p^2$. Si $r=0$ se conservan $p+h$ grupos completos de las dos últimas celdas. Si $r>0$ se conservan $p+h-1$ grupos completos y un grupo parcial en cada una de las dos celdas. Los grupos parciales tendrán respectivamente $\lfloor(p^2+r)/2\rfloor$ y $\lceil(p^2+r)/2\rceil$ puntos, tomando como parcial también el caso de que el segundo se conserve entero. En ambos casos repartir los grupos completos tan equitativamente como sea posible entre esas dos celdas. Las capacidades bastan, pues $h\le p-1$ y en el caso $r>0$ se colocan a lo sumo $p-1$ grupos completos en cada celda antes de los dos parciales. Así todo grupo no vacío tiene tamaño al menos $p^2/2$.

En cada celda que se recorta, sea $h_i$ el número previsto de grupos completos antes del posible grupo parcial. Redondear primero la matriz $h_i T/p$ de esa celda con sus márgenes enteros por el mismo argumento. La matriz redondeada U tiene entradas de 0 a $h_i$ y $T-U$ de 0 a $p-h_i$ porque la matriz fraccionaria y su complemento ya cumplían esas cotas enteras. Descomponer las dos matrices por separado como antes y conservar los $h_i$ primeros grupos. Si alguna descomposición tiene cero capas se omite. En cada columna se conservan $h_i T_{i,L,u}/p+O(1)$ grupos completos, y el grupo parcial, cuando haga falta, se escoge entre los restantes. Se pueden conservar en él cualesquiera puntos del tamaño previsto.

## Etiquetas y comprobación de las multiplicidades de parejas

Elegir un no cuadrado $\nu\in K^*$ y poner $\beta_0=1$, $\beta_1=2$. Para cada columna $(L,u)$, $L=(e,a)$, y cada traslación $(v,w)\in K^2$, tomar el bloque con los puntos siguientes en todos los grupos activos, es decir, con $F_{i,x,L,u}=1$,
$$
 y=(a+i)(x-u)+e i^2+v,\qquad
 z=\beta_e\big((x-u)^2+2\nu i a\big)+w.                         \tag{5}
$$
Añadir como bloques también todos los grupos completos de tamaño $p^2$. Primero hacerlo en las M celdas enteras, y al final restringir a los puntos conservados. Descartar los bloques de grupos vacíos.

Para un mismo e, incluso si se activaran todos los grupos, una pareja en grupos distintos admite una sola columna y traslación. En efecto, para los grupos $(i,x),(j,x')$ poner $D=x-x'$, $t=x-u$. Tras restar las coordenadas de (5) y los términos constantes, la matriz en $(a,t)$ es
$$
 \begin{pmatrix}D&i-j\\ 2\beta_e\nu(i-j)&2\beta_e D\end{pmatrix}.
$$
El determinante $2\beta_e(D^2-\nu(i-j)^2)$ no se anula. Se fijan a y u y después v y w. Al recortar soportes sólo se pueden perder representaciones. Los dos valores de e dan multiplicidad a lo sumo dos. Dentro de un grupo la pareja sólo aparece en el bloque de ese grupo.

Para dos bloques de e distinto, comparar las fórmulas de y. Si las a son distintas, la igualdad fija x como un polinomio cuadrático en i con coeficiente cuadrático no nulo. Al sustituir en la igualdad de z queda un polinomio de grado cuatro con término principal no nulo por $\beta_0\ne\beta_1$. Hay a lo sumo cuatro coincidencias. Si las a son iguales, la ecuación de y deja a lo sumo dos valores de i y, dado i, la de z a lo sumo dos de x. Para cada grupo queda a lo sumo un punto común. Dos bloques del mismo e se cortan en a lo sumo uno por la unicidad anterior y un bloque de grupo tiene intersección a lo sumo uno con cualquier otro bloque.

## Cargas, tamaños y el ajuste de las celdas finales

Cada punto de un grupo activo pertenece a una sola traslación por columna. Por (4) tiene grado R en los bloques de (5). Para un punto P en el grupo $(i,x)$, el número de incidencias con compañeros de una celda llena j, incluyendo inicialmente a P, es
$$
 \begin{aligned}
 \sum_{L,u} F_{i,x,L,u} T_{j,L,u}
 &=\sum_L t_L^2+\sum_u(d+2\delta_i(u))\delta_j(u)\\
 &=p^3+2W\mathbf1_{i=j}.
 \end{aligned}
$$
Si $i=j$ restar R por el propio P y añadir $p^2-1$ por los vecinos del bloque de grupo. Como $R=p^2+2W$, esto da (1). Las cuentas frente a las celdas llenas se conservan para los puntos que sobreviven en las celdas finales. Se mantiene el grado $R+1$ de todos los puntos supervivientes porque cada grupo no vacío conserva su bloque. Si una de las últimas celdas se conservó entera también cumple (1).

Denotar por J los índices de las dos últimas celdas y por $\theta_i=h_i/p$ las fracciones de grupos completos conservados en ellas, sin el posible grupo parcial. Cuando $n=mH$ se toman esas dos fracciones iguales a uno y cero, respectivamente. Al restringir, el tamaño de cada bloque de (5) es
$$
 \left(m-1+\sum_{i\in J}\theta_i\right)t_L+\Delta(u)
      -\sum_{i\in J}(1-\theta_i)\delta_i(u)+O(1).               \tag{6}
$$
El error viene de los redondeos y de un posible punto en cada grupo parcial. Cada tamaño es comparable a $p^2$ por (2), (3) y $m\asymp p$. Dado un tamaño k, (6) exige $|m t_L-k|=O(p)$, por lo que quedan $O(1)$ valores de $t_L$ y $O(1)$ índices L. Para cada L las posiciones donde algún $\delta_i(u)\ne0$ con $i\in J$ son $O(1)$ por el número acotado de paquetes de esas filas. En las otras posiciones la condición sobre k reduce $\Delta(u)$ a $O(1)$ enteros y por la dispersión deja $O(1)$ valores de u. Cada columna tiene $p^2$ traslaciones. Hay $O(p^2)$ grupos, suficientes para mantener también la cota de multiplicidad en los tamaños que ellos usan. Por la cota de intersección y los tamaños grandes no se duplican los bloques de (5).

Todos los bloques tienen por tanto tamaños propios para n grande, incluso los de grupos parciales. Esto concluye la construcción.

## Límite de la construcción

Para grupos distintos cada una de las dos plantillas asigna una columna potencial. La prueba sólo establece que la cuenta total de compañeros en cada celda llena es correcta y que la multiplicidad individual pertenece a $\{0,1,2\}$. Para resolver la pregunta habría que lograr que exactamente una de las dos columnas potenciales tenga activos ambos grupos para cada pareja. La [nota sobre pendientes](pendientes.md) documenta la obstrucción del revisor y una corrección a nivel agregado. La [versión de tolerancia](tolerancia.md) permite además hacer arbitrariamente pequeña la fracción de excepciones por punto y por grupo, con constantes dependientes de la tolerancia.
