# Revisión 26 de Erdős 810

29 de diciembre de 2026 UTC. Examen de [gemelos](810/gemelos.md). No encuentro objeción invalidante. Propuse el argumento de paridad recogido en §1, que no considero revisado aquí por un segundo autor. Revisé de cero la nueva inducción, la acción afín, la equivalencia con los signos y la mejora de la cota general.

## Inicio y subproblemas

Dos filas con l vecinos comunes usan $2l$ colores distintos en esas columnas porque cualquier repetición cruzada daría un ciclo no admisible, y las repeticiones incidentes están prohibidas. Así d impar superior a uno queda excluido al sumar los l desde una fila. Para d par, la suma de unos fuera de la diagonal por fila y columna de la adyacencia normalizada es $d-1$ en cada sentido. De los $2d-1$ índices posibles, exactamente uno queda fuera de ambas listas. Esto da el emparejamiento simétrico $F_c$ y también $G_c$ en las columnas. La multiplicidad $d-2l$ es par. La fórmula de Gram y el cálculo del núcleo antisimétrico en §1 son coherentes con la orientación por filas del manuscrito.

La igualdad de núcleos de B y su transpuesta puede hacerse sobre los reales, usando que $I-F_c$ es semidefinida positiva. Por ello $P_c^\top$ lleva el espacio constante en componentes de filas al análogo de columnas, de forma biyectiva. Igualdad de valores en todas las funciones de ese espacio caracteriza estar en una misma parte. El hecho adicional de que el indicador de cada parte esté en un núcleo garantiza que cada bloque de dos partes opuestas tenga alguna arista. Su color identifica las dos partes, forzando b común. Las componentes son no vacías, de tamaño par, y por la paridad hay al menos dos. Dentro de un bloque cada color que aparezca ocupa un emparejamiento perfecto completo y el bloque tiene grado $b/2<d$. La inducción no necesita suponer que todos esos grados son pares. Si hay un grado impar mayor que uno la imposibilidad inicial ya excluye ese bloque. Para $b=2$ el grado es uno.

## Normalidad

Identificar las columnas por el color c mantiene las dos matrices de Gram diagonales por bloques, aunque sus bloques diagonales no coincidan de entrada. El conmutador satisface
$$
  (I-F+K)(I-F-K)-(I-F-K)(I-F+K)=2(FK-KF).
$$
La diagonal por bloques del miembro derecho no recibe sumandos cruzados porque F respeta cada parte. Por tanto se puede calcular con la sola restricción de B a cada bloque diagonal. Ahí el color c es parte del subproblema inductivo y el emparejamiento $F_c$ restringido al bloque coincide con el emparejamiento local, pues ambos caracterizan el único índice con los dos signos negativos. La inducción ofrece las parejas complementarias locales, y ese color identifica cada pareja de filas con una de columnas. Ambas matrices de Gram del bloque diagonal coinciden por (2). Así la diferencia total se anula primero fuera de los bloques y luego dentro de ellos. Esto justifica la normalidad sin darla por supuesta y prueba (4).

## Acción y rigidez

Para un bloque cualquiera, (4) entrelaza sus dos permutaciones de huecos restringidas. Cada restricción izquierda conmuta entonces con el producto del bloque por su transpuesta, y por (2) con el emparejamiento local. Para una parte fija toda restricción de un color se realiza como alguna de esas locales. Las permutaciones globales de cada lado conmutan entre sí. Los productos de parejas de permutaciones siguen cumpliendo la relación (4). Si una acción es trivial en una parte, primero quedan fijas todas las columnas por ausencia de columnas idénticas en cada bloque, y después todas las filas. La ausencia de duplicados sale de que en (2) el producto de dos filas distintas es cero o negativo y el cuadrado de su norma es b. La acción es así fiel, transitiva y abeliana en cada parte. Es regular y las elecciones de orígenes permiten usar el mismo grupo W en todas. La igualdad de los dos vectores locales de hueco en un bloque se obtiene usando un color que efectivamente ocupa ese bloque, no una biyección arbitraria de sus lados.

Para comprobar la inferencia afín escribí $B_{iu}=H_{iu}P_u^\top$ tras ordenar columnas, con $P_u$ la permutación local de c. Entonces
$$
 B_{iu}B_{iu}^\top=b(I-D_{iu}),\qquad
 B_{ui}^\top B_{ui}=bP_i(I-E_{ui})P_i^\top .
$$
Son iguales por antisimetría de los bloques opuestos fuera de la diagonal y por normalidad local en la diagonal. Esto da exactamente $f_i(x+a_{iu})=f_i(x)+a_{ui}$. Cualquier expresión de un elemento de W como suma de generadores produce un incremento independiente de x. Dos expresiones dan el mismo incremento al evaluar la biyección en cero, así que no falta una condición de compatibilidad. Tras escribir la acción afín, cambiar $(x,y)$ por $(x+L_uv,y+v)$ para $i\ne u$ deja el argumento izquierdo fijo. El derecho recorre todo W antes del cambio y se desplaza por $(I+L_iL_u)v$. La ausencia de períodos fuerza $L_iL_u=I$. Tres partes permiten deducir que todas las partes lineales coinciden y son involutivas.

Todo vector fijo no nulo de L da signos cruzados iguales dentro de un bloque diagonal. Como los dos positivos son imposibles, debe ser el único vector de hueco allí. Así $\dim\ker(I+L)\le1$. Puesto que $\operatorname{im}(I+L)\subseteq\ker(I+L)$, resulta $k\le2$. Para sólo dos partes la generación por dos vectores llega al mismo límite sin usar triples de partes. En orden cuatro una función equilibrada en el grupo binario tiene período no nulo, la suma de los dos puntos positivos, contradicción. Se concluye $b=2$.

## Equivalencia final

Tras llegar a bloques de dos, en bloques de filas distintas las dos cruzadas de una repetición existen simultáneamente para alguna elección de bits si y sólo si el producto de los cuatro signos es positivo. Las posiciones de los colores en la matriz pequeña forman un cuadrado latino. Para un par fijo de filas y color, esas dos ecuaciones binarias son precisamente la comparación de los términos opuestos de $SU_c^\top$. Dentro de una misma pareja de filas no hay columnas comunes. Se obtiene así (6) en ambos sentidos. Sumarlo da $SS^\top=dI$, y la divisibilidad por cuatro para $d>2$ sigue de tres filas ortogonales. La mejora para d congruente con dos módulo cuatro combina bien con [la exclusión de $2d-1$](810/perfectas.md).
