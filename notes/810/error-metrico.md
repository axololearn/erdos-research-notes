# El coste de etiquetar por productos aproximados

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). En el modelo métrico de [Gowers y Long, teorema 1.9](https://arxiv.org/pdf/1904.08732#page=9) es importante que la densidad obtenida allí puede depender de la precisión. Se da una limitación a esa densidad para el 810. Se separan explícitamente las etiquetas de índices diferentes dentro de cada una de las tres partes.

## 1. Aproximación por un grupo con distancia biinvariante

Sean b grande, n filas, n columnas, a lo sumo n colores, posibles huecos y cuatro colores distintos en cada rectángulo lleno. En un grupo G con distancia D invariante por izquierda y derecha dar a filas, columnas y colores etiquetas $x_i,y_j,z_c$, respectivamente, a distancias mutuas al menos uno en cada lista. Sea $p(n,b)$ el supremo de la fracción de las $n^2$ casillas que están ocupadas y satisfacen
$$
                         D(x_i^{-1}y_j,z_c)\le1/b.
$$
Se permiten grupos y distancias distintos para cada elección. Para alguna constante absoluta $a>0$,
$$
                  \limsup_{n\to\infty}p(n,b)\ll (\log b)^{-a}.       \tag{1}
$$
Se admite también que D tome el valor infinito, pues todas las estimaciones de errores involucran únicamente distancias finitas. La cota no es uniforme en b antes del límite en n.

## 2. Observación cuantitativa sobre el lema de escala

En [escala](escala.md) se puede tomar un error **fijo suficientemente pequeño** en función de $\delta$ y de la separación. En concreto, fijar $C,\sigma$. En lugar de la condición $\epsilon\to0$ basta
$$
                 0<\epsilon<\exp(-A\delta^{-B})                        \tag{2}
$$
con A,B suficientemente grandes según esos parámetros. Se obtiene el mismo grupo local y el mismo traslado con $\gg\delta^{O(1)}n$ términos. Se puede exigir que el radio r sea mayor que $100\epsilon$ y menor que cualquier potencia prefijada de $\delta$ multiplicada por una constante positiva prefijada, ajustando A y B. Se prescinde de la conclusión $r=o(1)$ en este uso con error fijo.

En efecto hasta el final de [escala §3](escala.md) todas las pérdidas son polinómicas en $1/\delta$ para k fijo. El grafo de parejas tiene densidad proporcional a $\delta$, el número de paseos por extremos es al menos $\alpha\lambda^2 n^3/4$, y el número inicial de centros es a lo sumo $2n/\delta$. La cobertura de $A^{-1}A$ pierde sólo esos factores y $C^3$ con potencias fijas. La cuenta de Cauchy, la elección de $\beta$ y la selección separada pierden potencias fijas. Para $T^k$ se elevan esas cotas a exponentes dependientes de k, que se puede limitar a 2001. En particular los radios de la cobertura de $T^k$ son a lo sumo constantes por $\epsilon$ y la cota de número de bolas cerca de la identidad en [escala §4](escala.md) es $O(\delta^{-O(1)})$. Se puede por tanto hacer que todos los intervalos propuestos allí, desde $\sqrt\epsilon$ hasta $100\sqrt\epsilon\,1000^{O(\delta^{-O(1)})}$, estén por debajo del umbral deseado y por encima de $100\epsilon$. El resto de la formación de clases usa sólo esa separación. No se afirma que los límites del teorema de estructura o de Hales–Jewett sean polinómicos.

## 3. De las casillas a la energía de las filas

Fijar $0<\delta<1/2$. Suponer al menos $\delta n^2$ casillas acertadas para n arbitrariamente grande, con $1/b$ menor que un umbral de la forma (2) que concretamos por dependencias. Conservar sólo las filas de al menos $\delta n/2$ aciertos. Quedan al menos $\delta n^2/2$ aciertos. Sean X las etiquetas de esas filas. Hay al menos $\delta^2n^3/4$ pasos de una fila a otra por una columna acertada en ambas, por Cauchy. Por tanto hay al menos $\delta^2 n^2/8$ parejas ordenadas de filas con al menos $\delta^2n/8$ tales columnas.

En cada una de estas parejas $x,x'$ el cociente $x^{-1}x'$ está a distancia $\le2/b$ de los productos $z_c z_{c'}^{-1}$ correspondientes a las columnas comunes. Esos pares de colores son distintos al variar la columna, por separación de sus etiquetas de columna y $2/b<1$. Si se toman centros maximales a distancia mutua mayor que $4/b$ entre los cocientes de esas parejas, sus listas de pares de colores son disjuntas y hay a lo sumo $8n/\delta^2$ centros. Por Cauchy al asignar las parejas a esos centros se obtiene
$$
  |\{(x,x',u,u')\in X^4:D(x^{-1}x',u^{-1}u')\le8/b\}|
                          \ge \delta^6 n^3/512 .
$$
Así se aplica la observación anterior con $C=1$, $\sigma=1/3$, densidad $\delta^6/512$ y error $8/b$, si $b>\exp(A'\delta^{-B'})$ con constantes absolutas suficientemente grandes. Se puede tomar $100/b<r<1/10$.

## 4. Llevar las columnas al mismo grupo local

Conservar las $\gg_\delta n$ filas que tienen $x=u_x g$ con $u_x\in T$. Cada una conserva todavía su grado original. Seleccionar por promedio $\gg_\delta n$ columnas con $\gg_\delta n$ aciertos entre esas filas. Para cada columna seleccionada y, listar los colores de sus aciertos entre ellas, todos distintos por separación de las etiquetas de fila. Tomar una familia maximal disjunta de esas listas. Tiene tamaño $O_\delta(1)$, por lo que para una de ellas, de columna $y_0$, hay $\gg_\delta n$ columnas cuyas listas la cortan.

Para cada una de estas y hay $v_y\in T^2$ con $D(y,v_y y_0)\le2/b$. En efecto el mismo color en las dos listas da
$D(g^{-1}u_x^{-1} y,g^{-1}u_{x'}^{-1} y_0)\le2/b$, de donde sirve $v_y=u_x u_{x'}^{-1}$. Fijar un testigo por columna. Las clases de $u_x$ y de $v_y$ son inyectivas en sus respectivas partes, pues $r+4/b<1$.

Quedan $\gg_\delta n^2$ aciertos. En ellos
$$
               D(u_x^{-1}v_y,\ g z_c y_0^{-1})\le3/b .
$$
Dos productos en la misma clase corresponden al mismo color por $r+6/b<1$. Las casillas así etiquetadas son un subconjunto denso de $Q\times Q$ para el grupo aproximado local Q de [escala §5](escala.md). Se aplica directamente [el cuadrado de Hamming §3](hamming.md) a las etiquetas de fila y columna. La contradicción para n grande depende de $\delta$, y basta para demostrar (1) tomando $\delta$ múltiplo suficientemente grande de $(\log b)^{-1/B'}$.

## 5. Alcance

El mismo límite de potencia inversa de logaritmo, con constantes que pueden depender de $\eta$, vale para la cantidad de [Hamming (1)](hamming.md) dividida por $n^3$ al usar error $1/b$. En efecto la densidad de índices retenida tras escala es al menos $c_\eta\delta^D$ por una potencia fija D si la cantidad inicial es al menos $\delta n^3$. Los pasos de su §2 son al menos $c_\eta^2\delta^{2D}\eta^2 n^3$ antes de comprobar los representantes. En el §2 de esta nota puede elegirse r por debajo de la mitad de ese coeficiente, preservando los pasos necesarios para el resto de la prueba.

En particular, si en una familia de matrices del 810 se aplica el modelo del teorema 1.9 de Gowers y Long con error $1/b$, la fracción de casillas acertadas bajo las condiciones de separación de §1 no puede estar acotada inferiormente por una constante uniforme en b al crecer n. Su teorema permite que esa fracción se reduzca mucho más deprisa. No se deduce que esas matrices tengan $o(n^5)$ octaedros, ni que una matriz sin modelo de densidad positiva en precisiones arbitrarias tenga pocas casillas ocupadas.
