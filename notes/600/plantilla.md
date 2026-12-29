# Una plantilla con triángulos únicos y muchos testigos de cada pareja ausente

29 de diciembre de 2026 UTC. Propuesta de refuerzo de [saturación](saturacion.md) para [Erdős 600](https://erdosproblemaday.com/problem/600). La plantilla usa ocho copias de una construcción de incidencias. Los tamaños de las ocho copias son iguales y el número de copias es constante.

## Resultado

Para todo primo impar q suficientemente grande hay un grafo de $36q^3$ vértices, con grados $4q^2$ y $16q^2$, donde para cualquier pareja de vértices distintos x,y se cumple
$$
 |N(x)\cap N(y)|=1\quad\text{si son adyacentes},\qquad
 |N(x)\cap N(y)|\ge q/8\quad\text{en otro caso}.                    \tag{1}
$$
Así el mínimo sobre las parejas no adyacentes puede crecer al menos como la raíz cúbica del orden sin que se pierda la unicidad del triángulo sobre cada arista.

## Dos hechos elementales

En una población de M posiciones, K marcadas, elegir m posiciones sin reposición uniformemente. Para el número X de aciertos y $\mu=mK/M$ se cumple
$$
 \mathbb E 2^{-X}\le (1-K/(2M))^m\le e^{-\mu/2}.
$$
La primera esperanza es el promedio de productos de m entradas distintas de una lista con K entradas iguales a $1/2$ y las demás iguales a uno. Sustituir dos entradas por su promedio no baja la expresión. En efecto sólo aumenta la contribución de los productos con ambas. Promediando en cada paso una máxima con una mínima se converge a la lista constante porque la suma de cuadrados baja en la mitad del cuadrado del rango en cada paso. Así se obtiene la desigualdad. Para una suma X de esos recuentos independientes con media total $\mu$, las esperanzas exponenciales se multiplican y
$$
             \Pr(X\le\mu/2)\le e^{-(1-\log 2)\mu/2}\le e^{-\mu/7}.       \tag{2}
$$
Aquí los logaritmos son naturales.

En el plano $\mathbb F_q^2$ usar $Q(u)=u_1^2-\nu u_2^2$ con $\nu$ no cuadrado y $B(u,v)=Q(u+v)-Q(u)-Q(v)$. Para t no nulo hay exactamente $q+1$ soluciones de $Q(u)=t$, y para cero sólo la solución nula. En efecto Q es la norma de $u_1+u_2\sqrt\nu$ en la extensión cuadrática, de modo que todas las fibras no nulas alcanzadas tienen igual tamaño por multiplicatividad. Se alcanzan todas porque los conjuntos de cuadrados y de t más $\nu$ por un cuadrado tienen ambos tamaño $(q+1)/2$. El tamaño común es $(q^2-1)/(q-1)=q+1$. La forma B es no degenerada.

## Una incidencia

Considerar puntos $(u,y)$ y planos $(a,b)$ con $u\in\mathbb F_q^2$, a una forma lineal sobre ese plano y valores $y,b\in\mathbb F_q$. Considerar también centros $(p,r)$ donde p es otra forma lineal y r un escalar. Son tres partes de tamaño $q^3$ cada una. Unir el punto con el plano si $y=a(u)+b$. Unir un centro con los puntos y planos dados por
$$
       y=Q(u)+p(u)+r,\qquad
       (a,b)=(B(v,\cdot)+p,\ r-Q(v))
$$
al variar u y v respectivamente. No poner otras aristas. En cada parte se usan dos coordenadas iniciales de vector o coeficiente lineal y una coordenada final escalar.

Cada vértice tiene $q^2$ vecinos en cada una de las otras partes. Las parejas entre partes tienen un vecino común si son aristas y $q+1$ si no lo son. Para puntos y planos se resuelve
$$
                       Q(u-v)=y-a(u)-b
$$
y se despejan p y r de la ecuación del plano. Para punto y centro se resuelve $Q(u-v)=Q(u)+p(u)+r-y$. Para plano y centro se completa el cuadrado en $Q(u)+(p-a)(u)+r-b=0$. La solución única tiene lugar precisamente si el plano es uno de los indicados para el centro. Cada posible vecino común se contó una vez por la no degeneración de B.

Dos puntos de parámetros u diferentes tienen q planos comunes. Dos planos de coeficientes a diferentes tienen q puntos comunes. Dos centros de coeficientes p diferentes tienen q puntos comunes. Además los vecinos de un vértice cualquiera en la parte de puntos o en la de planos, cuando dicha parte es distinta de la suya, forman el gráfico de una función de las dos primeras coordenadas. Para los planos vecinos de un centro se usa que $v\mapsto B(v,\cdot)+p$ es biyectiva.

## Cuatro incidencias en una copia

Una copia tiene cuatro partes propias $P_0,P_1,L_0,L_1$ de $q^3$ vértices cada una. Hay también un conjunto de $4q^3$ centros que después será común a todas las copias. Dividir los centros en cuatro clases $H_{ij}$ de tamaño $q^3$, con $i,j\in\{0,1\}$. Para cada i,j poner la incidencia anterior entre $P_i,L_j,H_{ij}$ en los papeles de puntos, planos y centros respectivamente. Éstas son todas las aristas. Cada parte propia participa en dos incidencias, con una parametrización que puede cambiar. Cada centro participa en una sola incidencia de la copia.

Un triángulo está necesariamente dentro de una incidencia porque los vértices propios forman un grafo bipartito, no se unen dos centros y un centro sólo alcanza las dos partes propias de su incidencia. Toda arista pertenece por tanto a un solo triángulo. Al usar varias copias no se crean más triángulos, pues sus vértices propios jamás se unen entre copias.

En cada parte propia ordenar arbitrariamente sus dos incidencias. Usar una primera parametrización fija $(u_1,u_2,y)$, con la misma notación para las tres coordenadas de un plano. En la segunda parametrización usar y como **primera** coordenada. Dentro de cada uno de los q estratos de y fijo asignar las dos coordenadas restantes mediante una biyección uniforme con $\mathbb F_q^2$, independientemente entre estratos y entre partes propias. Así dos vértices distintos de la misma parte propia tienen parámetros iniciales de dos coordenadas distintos en al menos una de sus incidencias y por tanto al menos q vecinos comunes.

En una parte propia, comparar el conjunto de vecinos de un vértice de una incidencia y el de un vértice de la otra incidencia, con sus parámetros fijados. Ambos conjuntos tienen tamaño $q^2$ y en cada parametrización son gráficos de funciones de las dos primeras coordenadas. El segundo elige uniformemente q de las $q^2$ posiciones de cada estrato de y, de manera independiente entre estratos. El primer conjunto es fijo, con cualquier reparto por estrato. Por tanto el tamaño de la intersección tiene media q y la probabilidad de que no supere $q/2$ es a lo sumo $e^{-q/7}$ por (2). Podemos exigir a la vez todas estas intersecciones mayores que $q/2$, porque hay sólo $O(q^6)$ elecciones de parámetros en un número constante de partes. Fijar parametrizaciones que lo consigan. Esto compara todos los parámetros posibles antes de asignar los centros.

El recuento cubre las parejas entre dos partes propias del mismo lado, comparando en una parte del lado contrario. También cubre las de un centro y un vértice propio de la copia ajeno a su incidencia, comparando en la parte del lado opuesto perteneciente a esa incidencia. Además cubre dos centros de clases distintas que compartan i o j. Para las parejas entre partes de la misma incidencia ya vale el recuento inicial. Sólo falta asegurar el recuento entre centros que no se hayan podido comparar así y entre vértices propios de copias distintas.

## Ocho copias con centros comunes

Agrupar las ocho copias en cuatro parejas. Un centro pertenece en cada copia a una clase, denominada por dos bits $(i,j)$. Para cada pareja de copias repartir a los centros de modo que sus clases respectivas sean
$$
                   (i,j),\qquad (i+j\bmod2,k).
$$
Cada una de las ocho ternas de bits se usa $q^3/2+O(1)$ veces, con todas las clases en ambas copias de tamaño exacto $q^3$. En efecto, para una paridad dada hay dos filas $(i,j)$ y dos valores k. En la tabla de dos por dos poner $\lceil q^3/2\rceil$ en la diagonal y $\lfloor q^3/2\rfloor$ fuera de ella.

Este esquema tiene dos propiedades.

1. Dos centros no pueden estar en clases opuestas, es decir distintas en ambos bits, en ambas copias a la vez. Si los dos bits se invierten en la primera copia, el primero de la segunda es el mismo.
2. El conjunto de centros disponibles para una parte propia es el de una condición de un bit fijo en su copia. Para cualquier parte propia de la primera copia y cualquier parte propia de la segunda, los dos conjuntos disponibles se cortan en $q^3+O(1)$ centros. En efecto cualesquiera dos formas tomadas una de $i,j$ y otra de $i+j,k$ son linealmente independientes en los tres bits.

Elegir las cuatro tablas de asignación mediante permutaciones uniformes independientes del conjunto de centros, una por pareja de copias. Para dos partes propias de copias en parejas distintas, los dos conjuntos disponibles de $2q^3$ centros tienen intersección de media $q^3$ y por (2) se puede garantizar a la vez que su tamaño sea al menos $q^3/2$. Fijar las asignaciones. Por el punto 2 vale ese límite para cualesquiera dos partes propias de copias distintas.

Ahora asignar en cada clase de cada copia los $q^3$ centros a los parámetros $(p,r)$ por biyecciones uniformes e independientes.

* Para dos centros distintos y en cada pareja de copias, tomar una copia garantizada por el punto 1. Si las clases difieren y no son opuestas, ya cuentan con más de $q/2$ vecinos comunes. Si coinciden y los coeficientes p difieren, tienen al menos q. La probabilidad de que coincidan los coeficientes es $(q-1)/(q^3-1)\le1/q^2$. Por independencia entre las cuatro parejas, la probabilidad de no alcanzar $q/2$ testigos en ninguna copia es a lo sumo $q^{-8}$. La suma sobre $O(q^6)$ parejas de centros tiende a cero.
* Para dos vértices propios de copias distintas, cada uno elige en cada una de sus dos clases disponibles una muestra uniforme de $q^2$ centros. Las cuatro elecciones son independientes. La cantidad de centros vecinos del primero que están disponibles para el segundo tiene media al menos $q^2/2$. Por (2), salvo probabilidad $e^{-q^2/14}$, hay al menos $q^2/4$. Dada esa primera selección, la cantidad de centros vecinos de ambos tiene media condicional al menos $q/4$ y salvo probabilidad $e^{-q/28}$ alcanza $q/8$. Sumar los dos errores sobre $O(q^6)$ parejas da una cantidad que tiende a cero.

Se pueden hacer elecciones que eviten todos los fallos. Quedan $4q^3$ centros de grado $16q^2$ y $32q^3$ vértices propios de grado $4q^2$. Esto prueba (1). ∎

## Consecuencia para los grafos casi cuadráticos

En el [paso 3 de saturación](saturacion.md) usar ahora esta plantilla en lugar de $D_l$, con un primo $q$ entre $\exp(\sqrt{\log n_0})$ y el doble por el postulado de Bertrand. Aquí $n_0$ es el orden del grafo J de diámetro dos y aristas de triángulo único, antes de la sustitución. Las fibras tendrán $h=36q^3$ elementos. Se mantienen las biyecciones independientes por incidencia de triángulo y vértice.

Entre fibras de orígenes adyacentes la conclusión de (1) sigue siendo directa, usando también el grado mínimo de la plantilla para etiquetas iguales. Para dos vértices de una misma fibra, el mero recuento de fibras vecinas de J puede ser pequeño frente a q. En una fibra vecina se obtienen al menos $q/8$ testigos cuando las dos etiquetas correspondientes en la plantilla son no adyacentes. La probabilidad de que sean adyacentes en un triángulo dado es a lo sumo $16q^2/(36q^3-1)\le1/q$. Los distintos triángulos que contienen al origen dan ensayos independientes. Cada vértice de J está en al menos la mitad de su grado mínimo de triángulos, y ese grado es al menos $q_0^2$, donde $q_0\ge100\log N$ era el tamaño de cuerpo del paso 2 y $n_0=(2N+1)q_0^3$. Así la probabilidad de fallo para alguna pareja de este tipo es a lo sumo $n_0h^2 q^{-q_0^2/2}=o(1)$.

Para orígenes no adyacentes, los dos triángulos a un testigo común z son distintos. Condicionadas las etiquetas en los dos orígenes, las dos muestras de vecinos en la fibra de z son independientes y uniformes de tamaños al menos $4q^2$. Su intersección tiene media al menos $16q^4/h=4q/9$. Por (2) la probabilidad de no llegar a $q/8$ es a lo sumo $e^{-4q/63}$, sumable sobre las parejas en el sentido de que $n_0^2h^2e^{-4q/63}=o(1)$.

El orden final es $n=n_0h$. Cada arista original aporta al menos $4q^2h$ nuevas aristas. La pérdida de densidad se acota por un factor $9q$, absorbible en $\exp(O(\sqrt{\log n}))$. Quedan pues grafos con al menos $n^2\exp(-O(\sqrt{\log n}))$ aristas, una sola vez en triángulos, y al menos $\exp(c\sqrt{\log n})$ vecinos comunes en **toda** pareja no adyacente para alguna constante $c>0$.

Al sustituir cada vértice por $r-1$ copias independientes como en la nota anterior se conserva el orden de la cota para r fijo. Para mejorar el número de aristas en el umbral siguiente hay que incluir al menos una pareja antes no adyacente. Hacer que sus triángulos no excedan r exige borrar al menos $\exp(c'\sqrt{\log n})$ aristas originales, para cierta constante $c'>0$ y n grande. Esto descarta reparaciones uniformes con menos borrados en todos los grafos de esa escala. No excluye otra estrategia en grafos extremales.
