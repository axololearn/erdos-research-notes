# Una obstrucción de rango con distancias fijadas en cada vértice

29 de diciembre de 2026 UTC. [Contexto de la pregunta 982](frontera.md). Sean P un conjunto de n puntos sin tres alineados, $D_p$ la cantidad de distancias positivas distintas desde p y $T(P)=\sum_p D_p$. En cada p agrupamos los demás puntos por distancia a p. Nos interesan los movimientos de primer orden que mantienen las igualdades **dentro de cada fila**, sin imponer nada entre aristas disjuntas de igual longitud. Su espacio se define por
$$
 (p-x)\cdot(v_p-v_x)=(p-y)\cdot(v_p-v_y)\quad
            \text{para } |p-x|=|p-y|,\quad x\ne y.                 \tag{1}
$$
Sea t la dimensión de este espacio real.

**Proposición.** Si $n\ge3$ y para todo p se cumple
$$
                 T(P)-T(P\setminus\{p\})<n-1,                    \tag{2}
$$
entonces, con $h=\lfloor n/2\rfloor$,
$$
                  t\le \frac{24n}{h+12}<48.                     \tag{3}
$$
Por tanto el grado de trascendencia sobre los racionales de las coordenadas tras una semejanza que manda dos puntos a $(0,0),(1,0)$ es como máximo $\lfloor24n/(h+12)\rfloor-4$.

**Aplicación.** Si el 982 tuviese un contraejemplo de orden par n, su suma sería a lo sumo $n(n/2-1)<\binom n2$. Por tanto contiene un subconjunto de orden mínimo con $T<\binom{|P|}2$. Este subconjunto sigue en posición estrictamente convexa, satisface (2) por minimalidad y obedece (3) con **su propio** orden. Un fallo en orden impar implica uno de orden par quitando un vértice. La reducción a un fallo mínimo de la desigualdad de Fishburn no conserva necesariamente la cota desde todos los vértices. El resultado no excluye configuraciones aisladas.

La prueba interna para distancias globales del problema 1082 permite el mismo recurso de escalado de bloques inspirado en [Dvir, Garg, Oliveira y Solymosi](https://arxiv.org/abs/1610.08923). Pero allí se necesitan pocas longitudes **globales** o la identificación de variables entre filas. Aquí se usa la condición local de borrado y se evitan las variables de longitud. La comparación con los antecedentes está en [la nota de búsqueda](rango-fuentes.md).

## 1. Bases disjuntas de filas en cada punto

En cada grupo de j puntos en torno a p, elegir un camino sin repeticiones que recorra los j. Introducir en la matriz M de (1) las $j-1$ filas de comparaciones de pares consecutivos. Por telescopado el núcleo no cambia. Cada fila tiene tres bloques no nulos de longitud dos, uno por punto. El bloque en p es $y-x$ y los otros dos son múltiplos no nulos de $x-p,y-p$. Dos puntos u,w participan juntos en **a lo sumo seis filas**. Cuando el centro es uno de ellos hay a lo sumo dos filas por centro por ser un camino. Cuando son las dos metas el centro debe estar en la mediatriz y hay a lo sumo dos centros por ausencia de tres alineados.

Fijar p. Escoger todas las $n-1-D_p$ filas centradas en p. Añadir, por cada otro centro q que vea a p en un grupo de tamaño al menos dos, una comparación centrada en q que contenga p. Si hay d centros de éstos, borrar p reduce la suma en $D_p+n-1-d$. Luego (2) implica $d\ge D_p+1$ y se han escogido al menos n filas.

Vista la columna doble de p, una dirección cualquiera contiene a lo sumo $\lfloor(n-1)/2\rfloor$ de las filas centradas en p. En efecto, las cuerdas paralelas en una misma circunferencia no comparten extremo y los grupos son disjuntos. Entre las filas añadidas, esa dirección sólo puede darse una vez, pues no hay tres alineados. Así, entre las filas escogidas, al menos h quedan fuera de cada dirección. Se pueden formar h pares disjuntos de filas con direcciones independientes en p. Si hay una clase con h o más miembros, emparejar h de ellos con otros h fuera. En otro caso elegir $2h$ filas, colocar juntas las de cada clase y emparejar posiciones a distancia h.

## 2. Un escalado que funciona para todos los puntos

Para cada fila i poner $w_i$ igual al número de puntos que la usaron en sus h pares, dividido entre h. Entonces $w_i\le 3/h$ y $\sum w_i=2n$. Sea $M_p$ la columna doble de p, $X=\operatorname{diag}(e^{x_i})$. La función
$$
      f(x)=\sum_p \log\det(M_p^\top X M_p)-\sum_i w_i x_i
$$
está acotada inferiormente. En efecto, en la fórmula de Cauchy–Binet, para cada p se puede conservar el término de cualquiera de sus h pares, con coeficiente el cuadrado de un determinante no nulo. Promediar las h cotas del logaritmo y sumar en p cancela todos los términos lineales.

Minimizar $f(x)+\epsilon\|x\|^2$ para $\epsilon\downarrow0$. Existen mínimos por coercividad, y comparando con cero se obtiene $\epsilon\|x\|^2=O(1)$, de modo que $\nabla f(x)=-2\epsilon x\to0$. En tales puntos formar la matriz A con columnas dobles
$$
          A_p=X^{1/2} M_p(M_p^\top X M_p)^{-1/2}.
$$
Tiene el mismo rango que M y cada bloque tiene columnas ortonormales. La derivada respecto de $x_i$ del logaritmo del determinante del bloque es la norma al cuadrado de la fila i de $A_p$, por la fórmula de Jacobi. Por tanto las tres contribuciones $a_i,b_i,c_i$ de las filas no nulas de cada trío de bloques en i cumplen $a_i+b_i+c_i=w_i+o(1)$. Se mantiene n fijo en todo este paso.

## 3. Traza

Para $G=A^\top A$ los bloques diagonales son identidades. Cada bloque fuera de la diagonal es suma de a lo sumo seis productos exteriores. Por Cauchy y la cota para la suma de productos por parejas de tres números,
$$
 \|G-I\|_F^2\le12\sum_i(a_i b_i+a_i c_i+b_i c_i)
       \le 4\sum_i(w_i+o(1))^2
       \le \frac{24n}h+o(1).
$$
La traza de G es $2n$ y la de $G^2$ es $2n+\|G-I\|_F^2$. Cauchy sobre los autovalores no nulos da
$$
    (2n)^2\le (2n-t)\left(2n+\frac{24n}h\right)
$$
al pasar al límite. Esto prueba (3).

Las cuatro semejanzas infinitesimales son independientes al restringirse a dos puntos distintos, de manera que al fijar ambos sólo quedan $t-4$ dimensiones. Cada derivación sobre los racionales del cuerpo generado por las coordenadas normalizadas da una solución de (1) que se anula en esos puntos, al derivar los cuadrados de las distancias. Las derivaciones respecto de una base de trascendencia se extienden por separabilidad y dan vectores linealmente independientes, pues se recuperan sus valores sobre la base por la regla de la cadena. Esto prueba la última afirmación.

## 4. Mejora por todos los caminos

La [revisión de la selección](../review-982-bases.md) sugiere **$t\le 16n/(h+8)<32$**, con los mismos supuestos. Así, en coordenadas normalizadas queda grado de trascendencia a lo sumo 27. Damos los detalles.

Incluir en M todos los pares de cada grupo de j metas. En cada grupo no trivial usar un camino uniformemente aleatorio para la selección de §1, y como comparación de una meta elegir una arista incidente uniforme de ese camino. La formación de h pares de filas por punto puede deshacer empates de cualquier manera fija. Promediar en §2 sobre estas elecciones finitas. Cauchy–Binet está aplicado siempre a la misma matriz que incluye todos los pares. En un grupo de tamaño j cada cuerda aparece con probabilidad $2/j$ y cada extremo elige a cualquier otro con probabilidad $1/(j-1)$, por simetría. De ahí para las medias de los pesos
$$
             w_i\le C_j/h,\qquad C_j=2/j+2/(j-1).
$$

Para estimar un bloque de G de dos puntos distintos aplicar Cauchy con peso $1/(j-1)$ si son centro y meta y peso uno si son dos metas. La suma de los pesos es a lo sumo cuatro. En efecto cada uno de los dos posibles centros internos aporta a lo sumo uno por sus $j-1$ comparaciones y hay a lo sumo dos centros externos. Así con $u=j-1$, variable según la fila i, poniendo a para la contribución del centro y b,c para las dos metas, obtenemos
$$
       \|G-I\|_F^2\le 8\sum_i\big(u a_i(b_i+c_i)+b_ic_i\big).
$$
Escribir $\alpha_i=a_i+b_i+c_i$. El sumando está acotado por $u^2\alpha_i^2/(4u-1)$. En efecto, cuatro veces la diferencia de los numeradores tras multiplicar por el denominador es
$$
     (2u a_i-(2u-1)(b_i+c_i))^2 + (4u-1)(b_i-c_i)^2.
$$
Como $C_j u^2\le 4u-1$ para $u\ge1$ y $\alpha_i\le C_j/h+o(1)$, la suma con el factor ocho es a lo sumo $8\sum_i\alpha_i/h+o(1)=16n/h+o(1)$. El argumento de la traza de §3 concluye.

[P982Rank](../../lean/Erdos/P982Rank.lean) verifica las consecuencias numéricas de borrar un punto y excluir una dirección, la cota escalar de tres productos y las estimaciones polinómicas de §4 incluida la consecuencia de la traza. Son seis lemas. El argumento geométrico, los pares de filas, la optimización de logaritmos y las derivaciones de cuerpos quedan fuera de Lean.
