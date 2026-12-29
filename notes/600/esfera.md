# Una sola esfera y certificados de no adyacencia por residuos

29 de diciembre de 2026 UTC. Variante de la [construcción resistente](resistencia.md), con la [plantilla regular](regular.md). El objetivo es reducir la pérdida en la densidad. Se necesita cubrir las parejas entre dos hojas donde puede haber aristas principales. Este texto da un criterio de cobertura que admite muchas particiones diferentes de cada hoja y no presupone equilibrio exacto de cada celda para todas ellas.

## Resultado

En una sucesión de órdenes n podemos exigir en el resultado de [regular](regular.md#4-aplicación-a-la-resistencia-simultánea) que el grado común asintótico D satisfaga
$$
                     D\ge n\exp(-O(\sqrt{\log n\log\log n})).
$$
El mínimo de testigos de una pareja no adyacente es ahora $\exp(\Omega(\sqrt{\log n\log\log n}))$. Se conservan la unicidad del triángulo por arista y la pérdida mínima de $Db/10$ bajo el intercambio de b posiciones de [resistencia](resistencia.md#1-resultado). Los logaritmos son naturales. Sigue siendo una obstrucción a métodos de comparación para [Erdős 600](https://erdosproblemaday.com/problem/600), sin afirmación de extremalidad.

## Parámetros y etiquetas

Seguimos la notación de [resistencia](resistencia.md) y detallamos todas las modificaciones. Para h potencia de tres que tiende a infinito, usar
$$
 k=\left\lfloor\frac{\log h}{\log\log h}\right\rfloor,\quad M=h^k,\quad
 q=h^{80},\quad K=h^{14},\quad Q=h^{300},\quad L=h^4.
$$
Una celda de la sección 5 tiene ahora **L** posiciones, numeradas por $0\le g<L$, y hay $M/(Q^3L)$ columnas b. En el cálculo de las aristas auxiliares, las ternas, las copias de un color y el tamaño de los emparejamientos, se sustituye el factor h de las celdas por L. La etiqueta principal sigue en $(\mathbb Z/h\mathbb Z)^k$. Para cada incidencia de hoja y triple de hojas, la asignación de etiquetas es ahora una permutación uniforme sin restricciones entre sus M posiciones, independientemente entre incidencias.

Sea $b_0=\lfloor h^{1-232/k}/8\rfloor$. En la caja entera $[0,b_0)^k$ tomar **toda** una clase de máxima cardinalidad de suma de cuadrados R y llamarla S. Usamos los triángulos principales $x,x+u,x+2u$ para $u\in S$. La esfera evita progresiones no constantes módulo h porque $2b_0<h$ y la igualdad de punto medio entre tres miembros de la caja se lee como igualdad entera en cada coordenada. Se cumple
$$
 M h^{-235}\ \le\ \frac{b_0^k}{1+kb_0^2}\ \le\ |S|\ \le\ M h^{-232}
$$
para h suficientemente grande. En efecto, $b_0\ge h^{1-232/k}/16$ y $16^k k=h^{o(1)}$. No se recorta S.

Poner
$$
 d=\frac{2qM}{QL|S|},\qquad D_*=2d|S|.
$$
Se tiene $2h^8\le d\le2h^{11}$, $d^6/q=o(1)$ y $d/K=o(1)$. En la sección 4 d se usa como parámetro de media, sin exigirlo entero. Todas las cuentas de esa sección se aplican literalmente, incluidas las uniones de probabilidades puesto que $d\gg\log(qK)$ con cociente creciente. La selección de $5K^2$ clases auxiliares usa $K^2d^2=o(q)$. Los grados principales son $(1+o(1))D_*$ y cada centro tendrá grado $4qM/(QL)=D_*$. Las contribuciones ordinarias de las aristas auxiliares y las que llegan a centros suman $2(K-1)Q^2L=o(D_*)$.

## Pruebas locales para excluir una arista principal

Cada pareja adyacente de hojas corresponde a una relación de etiquetas. Después de ordenar sus lados se comparan $X,Y$ en $(\mathbb Z/h\mathbb Z)^k$ con la regla de adyacencia $Y-X\in S$. En la pareja primera-tercera se multiplican previamente ambas etiquetas por el inverso de dos módulo h. Cada prueba particiona los dos espacios en clases de etiquetas, llamadas firmas. Se especifican parejas permitidas de firmas. El término permitido se refiere a que podrán ser vecinos de un mismo centro. Pedimos

1. Nunca hay una arista principal entre dos firmas permitidas.
2. Toda pareja no adyacente de etiquetas tiene firmas permitidas en alguna prueba.
3. Cada prueba usa a lo sumo $h^2$ firmas por lado y cada firma tiene proporción al menos $h^{-2}$ en su espacio.

Tomar los siguientes dos grupos de pruebas.

* Para cada coordenada registrar su valor completo. Permitir dos valores cuando su diferencia, en el orden $Y-X$ y reducida al intervalo $[0,h)$, queda fuera de $[0,b_0)$. Cada firma tiene firmas permitidas en el otro lado.
* Para cada primo $p\le 10\log h$, registrar en cada coordenada del representante entero en $[0,h)$ su mitad de pertenencia (inferior si es menor que $h/2$, superior en otro caso) y su residuo módulo p. Para dos firmas definir $c_i=1$ si $X_i$ está en la mitad superior e $Y_i$ en la inferior, y cero en otro caso. Permitir la pareja si
$$
                     \sum_{i=1}^k (Y_i-X_i+c_i h)^2\not\equiv R\pmod p .
$$

Para una diferencia cuyas coordenadas reducidas están todas en $[0,b_0)$, la vuelta módulo h se da exactamente en el cruce de mitad superior a inferior. En efecto un cruce de ese sentido exige vuelta, y una vuelta sólo puede ocurrir desde una posición al menos $h-b_0$ hacia una posición menor que $b_0$. Por tanto el segundo grupo nunca permite una pareja adyacente. Si fallan todas las pruebas del primer grupo pero la pareja es no adyacente, la suma de cuadrados de la diferencia reducida difiere de R en un entero no nulo de módulo menor que $kh^2$. El producto de los primos hasta $10\log h$ supera $kh^2$ para h grande, por la forma usual del teorema de los números primos $\sum_{p\le x}\log p\sim x$. Alguna prueba del segundo grupo permite la pareja. Cada combinación de mitad y residuo ocurre en al menos $h/(3p)$ valores de una coordenada para h grande. Como $(30\log h)^k\le h^2$, se obtiene también el tercer requisito. Se pueden omitir las pruebas sin ninguna pareja permitida.

Fijar las asignaciones uniformes de etiquetas con la exigencia de que toda firma de cada prueba aplicable aparezca al menos $L/(2h^2)$ veces en cada celda de la hoja correspondiente. Con probabilidad $1-o(1)$ esto ya se cumple sin condicionar. En una celda fija la media de su recuento hipergeométrico es al menos $L/h^2=h^2$. La cota de cola inferior de la sección 9 de resistencia se puede sumar sobre todas las celdas, firmas, pruebas y triples de hojas, en número a lo sumo $M h^{O(1)}$. Para la sección de concentración final no se condicionará en este evento de antemano.

## Dos distribuciones de los centros de cada tabla

Usar la geometría y los cambios de coordenadas de la sección 6 de resistencia. En lugar de designar una coordenada de la sección 7, designar una de las pruebas anteriores, la misma para las posibles dos adyacencias excepcionales de las hojas. La transformación por el inverso de dos se toma por separado en cada adyacencia donde corresponda. En total hay menos de $h^{190}$ tablas pues $q^2K^2=h^{188}$ y hay $O(\log h)$ pruebas. La tabla sin designación se queda como estaba.

Para cada tabla con designación usar dos arreglos de sus $\binom K2$ columnas de tabla. El **primero** es la tabla de la sección 7 con la designación requerida. El **segundo** es otra tabla que no tiene designación ni permite adyacencias en ninguna columna de tabla. Se conservan en ambos las permutaciones prefijadas de las clases auxiliares salvo en las excepciones de la sección 7. La propiedad de compartir una hoja izquierda en una clase auxiliar sin designaciones se mantiene para dos columnas de tabla cualesquiera, incluso si proceden de arreglos distintos.

Como en la sección 8 repartir la primera componente de p de los colores de incidencia (6) de resistencia en bloques casi iguales entre las tablas. Escribimos l para el tamaño del bloque de una tabla, así que $l\ge h^{109}$. En cada pareja cruzada de hojas y cada columna b deben repartirse las
$$
                    P=lQ^2 L^2
$$
ternas de color y dos números de posición. Para la tabla sin designación se procede como antes. Para las tablas con designación, a cada columna de tabla del primer arreglo se le asignan
$$
                    t=\lfloor P h^{-8}\rfloor
$$
centros y a cada columna de tabla del segundo $P-t$ centros. Una pareja cruzada de hojas aparece en una columna de tabla de cada arreglo. Por tanto para cada columna b esa pareja usará exactamente las P ternas, una por centro entre los dos arreglos. El total de centros es $\binom K2Q^3L^2=o(M)$.

En todas las parejas cruzadas que no intervienen en las adyacencias excepcionales del primer arreglo se reparten las P ternas por una biyección uniforme, contando juntos los dos arreglos. Los sorteos son independientes entre tablas, parejas cruzadas y columnas b. En la tabla sin designación se toma directamente la biyección a sus P centros por columna de tabla. Queda explicar cómo aplicar la restricción de firmas a las parejas en las adyacencias excepcionales.

## Numeración por firmas

Considerar una adyacencia excepcional entre dos hojas de las clases designadas. Cada una de ellas tiene su propia pareja cruzada dentro de su clase. Si hay dos adyacencias excepcionales se hacen las operaciones siguientes independientemente para ellas. Las parejas cruzadas implicadas son distintas por el argumento de la sección 8 de resistencia.

En cada una de las dos hojas designadas, por cada firma $\sigma$ reservar un intervalo propio $I_\sigma$ de
$$
                    L_0=\lfloor L/(4h^2)\rfloor
$$
números entre cero y $L-1$, disjunto de los intervalos de las demás firmas. Para cada celda de esa hoja y cada color del bloque, numerar sus posiciones de tal forma que los números de $I_\sigma$ correspondan sólo a posiciones de firma $\sigma$. Hay posiciones suficientes por el equilibrio obtenido antes. Para una posición ordinaria de firma $\sigma$, exigir además que entre los $lQ$ colores del bloque que contienen su v, aparezca numerada por un número de $I_\sigma$ en al menos $lQ/(10h^2)$ de ellos. Esto es posible simultáneamente. Para cada celda y color hacer una numeración uniforme con las restricciones anteriores, independientemente. Para la posición dada en cada uno de esos colores la probabilidad es al menos $L_0/L\ge1/(5h^2)$. La cota inferior para sumas de Bernoulli y la unión sobre $M h^{O(1)}$ posiciones y tareas dan la existencia requerida.

Fijar esta numeración. La misma se usará al repartir las ternas en ambos arreglos de la tabla para la pareja cruzada en cuestión. En la otra hoja de su pareja cruzada basta usar la numeración original. Las numeraciones de los colores de otras tablas no interfieren porque son colores distintos. Las aristas de una columna b siguen particionadas por (6) de resistencia y los dos números de las celdas, ya que cada numeración por celda y color es una biyección completa.

## Reparto en la adyacencia excepcional

Para la adyacencia en cuestión, distribuir los t centros del primer arreglo de la columna de tabla señalada lo más uniformemente posible entre las parejas permitidas de firmas. Usar una asignación aleatoria uniforme entre las que tienen esas cantidades fijadas. Hay a lo sumo $h^4$ parejas permitidas, por lo que cada lista tiene al menos $t/(2h^4)$ centros. El supuesto de que exista una pareja permitida vale para las dos posibles adyacencias, pues antes del cambio por el inverso de dos el espacio de firmas y la regla de la prueba son comunes.

En cada uno de los dos lados de esta adyacencia y cada columna b repartir las ternas entre los t centros como sigue. Para los centros que tienen fijada la firma $\sigma$ en ese lado, elegir sin reposición uniformemente las ternas cuyo número en la hoja designada pertenece a $I_\sigma$. Son $l Q^2 L L_0=P L_0/L\ge P/(5h^2)\ge t$ ternas por firma. Las asignaciones de firmas distintas usan conjuntos disjuntos. Se sortean independientemente los dos lados, las columnas b y las asignaciones dentro de las diferentes firmas, condicionados los rótulos de firma de cada centro. En el segundo arreglo asignar las $P-t$ ternas restantes biyectivamente. Sólo en el primero puede haber adyacencias excepcionales y están cubiertas por la restricción de firmas permitidas en **todas** las columnas b. Así no se forma ningún triángulo adicional al unir los centros.

Para una posición fija con la firma apropiada, un centro con esa firma tiene probabilidad al menos
$$
       \frac{(lQ/(10h^2))L}{lQ^2 L L_0}\ge\frac{1}{3QL}               \tag{8}
$$
de contenerla, por la condición de numeración. Los centros de una sublista fija de una misma firma seleccionan ternas sin reposición. Si hay dos hojas designadas adyacentes y dos posiciones que no constituyen una arista principal, tomar la tabla cuya prueba permite las dos firmas. Entre los $t/(2h^4)$ o más centros de la lista de esa pareja de firmas, con probabilidad de fallo a lo sumo $\exp(-\Omega(t/(h^4 QL)))$ la primera posición tiene al menos $t/(12h^4 QL)$ incidencias. Para la segunda posición la probabilidad de no obtener ninguna entre ellas es a lo sumo
$$
                \exp(-\Omega(t/(h^4 Q^2 L^2)))=\exp(-\Omega(l/h^{12})).
$$
Se han usado la cola hipergeométrica de la sección 9 y la independencia de los dos lados dadas las firmas.

Si dos hojas de clases distintas no son adyacentes, tomar la tabla de sus números y de la primera prueba de coordenada. En ella toda firma tiene al menos una pareja permitida. Cada una de las dos hojas usa un reparto ordinario o está sometida a una restricción, pero de adyacencias distintas si ambas lo están. En el caso ordinario la intersección de sus $lQL$ centros entre P con los t del primer arreglo tiene media $t/(QL)$. En el caso restringido basta una lista apropiada de al menos $t/(2h^4)$ centros y la cota (8). Así para cualquiera de las dos posiciones hay al menos $t/(12h^4 QL)$ centros en el primer arreglo salvo probabilidad $\exp(-\Omega(t/(h^4 QL)))$. Sus conjuntos de centros allí son independientes y uniformes condicionados a sus tamaños, por invariancia bajo permutaciones de los t centros y la independencia de las restricciones diferentes. La probabilidad de no encontrarse es a lo sumo
$$
                  \exp(-\Omega(t/(h^8 Q^2 L^2)))=\exp(-\Omega(l/h^{16})).
$$

## Resto de las verificaciones

Para dos posiciones de una misma clase se aplica el argumento de la sección 9 de resistencia usando la tabla sin designación en los casos aleatorios. En una misma pareja cruzada y columna b, si hace falta un color particular para conseguir un centro común, en la tabla de ese color se han usado todas las ternas entre ambos arreglos. Para cada celda y ese color se mantuvo la misma numeración en los dos arreglos, como pide el argumento. Para un centro y una posición ordinaria basta que en la columna b correspondiente se use una gráfica de (6) con un lugar por celda de la gráfica. Las numeraciones por firmas no cambian este hecho.

Para dos centros hay una clase auxiliar común donde se aplicó el reparto ordinario de los dos arreglos juntos. En la hoja que comparten, en cada columna b la probabilidad de contener ambos una posición concreta es al menos $1/(2Q^2 L^2)$, con independencia o sin reposición en el mismo lote. Las columnas b de ese reparto son independientes. El coste de fallo es a lo sumo $\exp(-M/(2Q^5 L^3))$. Todas las probabilidades de fallo suman $o(1)$, pues $\log M=O((\log h)^2)$ y $l\ge h^{109}$. Así se obtiene la base de diámetro dos con los grados prescritos.

Usar la ampliación de la [sección 4 de regular](regular.md#4-aplicación-a-la-resistencia-simultánea) con primo z entre $h^{1/8}$ y $2h^{1/8}$, $A=12z^3$, $E=4z^2$, $D=E D_*$. En la sección 11 de resistencia, cada patrón principal tiene por lado grado $D'=E|S|$. El envío aleatorio desde las etiquetas abstractas a las posiciones reales sólo necesita una permutación uniforme de las M etiquetas y permutaciones independientes dentro de sus fibras. Ahí el tamaño de bloque de la exposición es **$H=A$**, porque no hay restricción por celdas principales. La estimación (7) y las dos aplicaciones de concentración se mantienen, con $\rho^2d/H\to\infty$ para $\rho=h^{-1/4}$ y $d/H\gg\log n$ con cociente creciente.

La condición de frecuencias de firmas en cada celda de L posiciones se obtiene con probabilidad $1-o(1)$ bajo las permutaciones principales sin restricciones. No se condiciona el cálculo de concentración en ella. Tras obtener las etiquetas principales se completan las aristas auxiliares y de centros si se cumple la condición. La probabilidad de que falle la ampliación sobre estas elecciones es uniformemente $o(1)$, por el cálculo de regular. Por unión de fallos existe una realización que cumple todo lo pedido.

En esta variante $\log n\sim(\log h)^2/\log\log h$ y $\log(n/D)=O(\log h)$. Además $\log h=\Theta(\sqrt{\log n\log\log n})$. Resultan las cotas enunciadas. ∎
