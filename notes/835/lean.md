# Alcance de Lean y de los experimentos del 835

29 de diciembre de 2026 UTC. Este registro se refiere a pasos de [la congruencia](congruencia.md) y [la ley de tres bloques](triples.md). Se mantienen separados los enunciados completos escritos y las declaraciones verificadas.

## Primer bloque, 17:50 a 18:10

Se ejecutó `lake build Erdos.P835Shears Erdos.P835Weights` desde lean con el entorno local. En las declaraciones principales sólo aparecen propext, Classical.choice y Quot.sound o un subconjunto de éstos según la inspección de axiomas.

* [P835Shears](../../lean/Erdos/P835Shears.lean) da una variante de la prueba de unicidad por diagonalización. Trabaja directamente sobre los coeficientes y admite cualquier potencia $p^r$ de un primo. Para una variable 10 de cada matriz llamar a y b a sus exponentes, para 00 usar x y z, para 11 usar y y t, para 01 usar u y v. Las funciones row y col calculan, por la fórmula de derivación de un monomio, la derivada al sumar la fila cero a la fila uno o la columna uno a la columna cero. El procedimiento sólo usa dos de los cuatro cambios del argumento escrito.
* La declaración Erdos.P835.Shears.mod_unique demuestra que si un arreglo de coeficientes F se anula en la diagonal $a=b=u=v=0$, tiene soporte en $a+b=u+v<p$ y ambas derivadas son nulas, entonces F es cero. En la aplicación $F=Y\bmod p^2$. La condición sobre los exponentes se obtiene de las caras de la tabla. La anulación de las derivadas de ese Y específico y su restricción diagonal se justifican en papel.
* [P835Weights](../../lean/Erdos/P835Weights.lean) incluye Erdos.P835.Weights.reciprocal, la expansión del inverso del producto de $1-tw_i$ como $1+t\sum w_i$ cuando $t^2=0$. Para $t=p$ en los enteros módulo $p^2$ esta condición se comprueba en square. La declaración congruence transforma la anulación del coeficiente después de la sustitución en la identidad para $2D$. La declaración numerator prueba la anulación del numerador para los tres indicadores de coincidencia de colores, a partir de esta última identidad cuando dos es una unidad. El lema two comprueba la invertibilidad para $p>2$.

La eliminación de coeficientes en el primer módulo funciona como sigue. Si ya se anulan todas las entradas con primeros exponentes a y b, las dos ecuaciones reducidas contienen sólo entradas con primeros exponentes $(a+1,b)$ y $(a,b+1)$. Al denotar las entradas multiplicadas por $a+1$ y $b+1$ por U y V, se obtiene
$$
 U(x-1,z,y,t)+V(x,z-1,y,t)=0,\qquad
 U(x,z,y-1,t)+V(x,z,y,t-1)=0,
$$
con índices negativos interpretados como cero y u,v fijos. Se deduce $U(x,0,y,t)=0$. Si se anula U en la capa z, la segunda igualdad da la anulación de V en esa capa y la primera la de U en la siguiente. Esto prueba la anulación de ambos por inducción. Los multiplicadores se cancelan por ser menores que p cuando el soporte lo permite. El argumento se repite desde $a=b=0$.

## Experimentos de la primera vía

La orden `python3 -B experiments/835/positive.py` recorre todas las tablas admisibles para cada primo impar menor que 53, reconstruye los coeficientes de la potencia del discriminante por el desarrollo de Cayley y comprueba las cinco elecciones de igualdades entre los colores. Se prueban integridad, no negatividad y, para $k\ge10$, equivalencia de la anulación con las parejas prohibidas. El procedimiento está documentado en [signos](signos.md) y tuvo una [segunda ejecución](../review-835-signos.md). En la convención del código el bit menos significativo identifica el primer bloque.

El programa auxiliar `python3 -I -B experiments/835/triples.py 2 4 6 10 12 16 18 22` recorre los tamaños indicados para las cuentas globales. En los triples sin dos bloques iguales o complementarios también contrasta la divisibilidad por el número de permutaciones de ranuras de colores iguales y complementaciones que conservan la tabla. No encontró fallos. Este control no es una prueba de esa divisibilidad para k arbitrario.

No se formalizó la existencia o imposibilidad de una coloración, ni el paso completo desde clases de Steiner hasta la congruencia. La [frontera](frontera.md) señala los antecedentes de Aleznox sobre tres bloques y sobre los cálculos de cuatro bloques.

## Intercambios y ciclos de tres puntos

El 29 de diciembre de 2026 UTC se verificaron los módulos P835Orient, P835Slice y P835Short. Se usó lake build Erdos.P835Short Erdos.P835Slice y se inspeccionaron los axiomas de Erdos.P835.Orient.Local.alternating, Erdos.P835.Orient.cycle_mod y Erdos.P835.Short.estimate. En los tres casos se obtuvieron propext, Classical.choice y Quot.sound.

* Orient y Slice demuestran la alternancia de los seis recuentos firmados desde las ecuaciones de estrella y de conjunto superior en una región arbitraria. La cuenta toma como datos los dos indicadores enteros que satisfacen dichas ecuaciones. El paso modular de cycle_mod usa las identidades numéricas y paridades como datos, sin formalizar el paso desde los conjuntos de bloques a la intersección de las imágenes.
* Short verifica la desigualdad determinista para tres pasos y la cuenta de fallos en el producto cartesiano de un conjunto X tres veces. Dados los errores uniformes q tras cada prefijo, la identidad de transposición y la permanencia de los bloques fijos en el tercer paso, hay a lo sumo $2|X|q^2$ fallos para el umbral $(1/2-5/d)K$, con d entero al menos seis. Sirve para $d=\lceil\log_2 n\rceil$ tomando $r=d^3$ en el argumento de entropía. La restricción a pasos disjuntos sólo reduce el número absoluto de fallos. La estimación de q por entropía, el condicionamiento a la disjunción, la aplicación a listas y las estimaciones asintóticas quedan en papel.

Estos módulos no demuestran que el 835 sea imposible.

## Signo de los emparejamientos

El 29 de diciembre de 2026 UTC se verificó P835Cover mediante lake build Erdos.P835Cover. Los teoremas Erdos.P835.Cover.factor y Erdos.P835.Cover.triangle sólo usan propext, Classical.choice y Quot.sound. Se recibió [revisión independiente](../review-835-recubrimiento.md).

En la estructura System se identifica el conjunto de las estrellas con el producto de las etiquetas de parejas por los puntos mediante una misma biyección para todas las clases. El campo mem da la pertenencia a la estrella así identificada. El campo h recoge la biyección obtenida por borrado de un punto de la pareja. Las ecuaciones mark y sep expresan respectivamente la pertenencia según el lado de ese punto y la extensionalidad de las estrellas. SameMarks exige la misma identificación entre las clases. Se prueba la factorización de signos y su cancelación en un triángulo sin exigir disjunción. La traducción desde la definición de diseño a esa estructura, el caso de circuitos arbitrarios y las secciones 2 y 3 de recubrimiento.md quedan en papel.

## Aritmética de los signos en 16 y 18

El 29 de diciembre de 2026 UTC se compiló Erdos.P835Pfaffian. R_eq y colors_eq expresan los exponentes por binomiales ordinarios. signs16 y signs18 verifican con reducción de núcleo que la igualdad de paridades de las dos listas de [pfaffiano](pfaffiano.md) da respectivamente cero y uno para la paridad de la suma de signos negativos de los emparejamientos. La inspección de los cuatro teoremas indicó propext, Classical.choice y Quot.sound.

El módulo presupone la igualdad de paridades de los dos recuentos. La prueba combinatoria que la justifica y la evaluación para k arbitrario por Pascal módulo cuatro están en papel. Se hizo una [lectura independiente](../review-835-pfaffiano.md).

### Ampliación de la primera sección de recubrimiento

Después de la revisión de P835Cover se añadió P835Circuit. Con la misma representación verifica la independencia del signo al cambiar el etiquetado de parejas y la fórmula de todo circuito finito incluso con repeticiones. Se compiló mediante lake build Erdos.P835Circuit y se inspeccionaron los axiomas de Erdos.P835.Cover.change_labels y Erdos.P835.Cover.circuit. Sólo aparecen propext, Classical.choice y Quot.sound. Esta ampliación sustituye la indicación anterior de que los circuitos arbitrarios quedaban en papel. No cambia el alcance sobre los diseños ni las secciones 2 y 3.

## Conectividad por cinco doceavos

P835Line y P835Cut se compilaron el 29 de diciembre de 2026 UTC mediante lake build Erdos.P835Cut. Para Erdos.P835.Line.no_cut, Erdos.P835.Line.certificate y Erdos.P835.Line.charge se obtuvieron propext, Classical.choice y Quot.sound al consultar los axiomas.

El resultado final no_cut verifica una contradicción numérica entre un conjunto no vacío de enlaces y un conjunto de núcleos con sus incidencias. La hipótesis LinkData codifica el número no nulo de vértices mixtos, los dominios de y,z, el valor medio del desequilibrio y las desigualdades normalizadas obtenidas por ambos conteos de triángulos y el de vértices puros. La hipótesis CoreData codifica que el valor absoluto del desequilibrio es constante en un núcleo mixto y que se cumple la cota de mayorías cuando el desequilibrio es positivo en valor absoluto.

Desde esas desigualdades se deducen el dominio $y<0.1337$ cuando $y\ge0$, la recta inferior, el coste de pasar de $1/6$ al parámetro finito y la incompatibilidad de las sumas en los dos sentidos. El certificado de la recta usa una identidad polinómica de coeficientes positivos en $y-0.01$ y $0.1337-y$, en lugar de la concavidad de [doce §3](doce.md). El [programa](../../experiments/835/links.py) reconstruye esos coeficientes.

En papel queda el paso desde la definición del grafo a la estructura de incidencia, las hipótesis LinkData y CoreData y el rango de los parámetros a y τ. Así no_cut no constituye una formalización completa del teorema de conectividad ni del 835. El lema sobre cinco clases en [cinco](cinco.md) se demuestra en papel y se contrasta en el mismo programa.

### Desde los dos presupuestos normalizados

Se amplió la parte algebraica con P835Normalize, comprobado al recompilar juntos los once módulos P835 el 29 de diciembre de 2026 UTC. El teorema Erdos.P835.Line.no_raw_cut usa propext, Classical.choice y Quot.sound. Su estructura Raw parte del dominio de los grados, el presupuesto de vértices puros y el de triángulos mixtos de [conectividad §2](conectividad.md), expresados en las variables a,d,y,z normalizadas por c. Así se deducen también en Lean las dos versiones de la cota de enlaces que antes entraban por LinkData. Las hipótesis CoreData y los rangos de los parámetros siguen siendo datos. El recuento de triángulos, la obtención de núcleos mixtos desde una desconexión y sus restricciones de grados y mayorías siguen únicamente en papel.

## Cuatro emparejamientos disjuntos que conmutan

30 de diciembre de 2026 UTC. [P835Orbit](../../lean/Erdos/P835Orbit.lean) compilado con lake build Erdos.P835Orbit. La consulta #print axioms de Erdos.P835.Orbit.multiple da propext, Classical.choice y Quot.sound.

Se comprueba la obstrucción de [dos tamaños §2](dos-tamanos.md) aplicada a cuatro involuciones de los apartados 2 y 6. La hipótesis Compatible exige involuciones y conmutación de cada par. La separación se expresa por cinco imágenes distintas al incluir la identidad. El conjunto finito S debe contener la órbita de cada punto propio, lo que se cumple para el universo finito de los emparejamientos. La conclusión es divisibilidad de su talla por ocho. Se induce sobre la lista de generadores para probar que toda órbita tiene cardinal divisor de 16. Su tamaño mínimo es cinco y se suman por retirada de órbitas enteras. No se usa clasificación de grupos. El argumento de Turán, los sistemas derivados de ternas y los recuentos de fronteras siguen en papel.

## Torneo de signos de filas

30 de diciembre de 2026 UTC. [P835Rows](../../lean/Erdos/P835Rows.lean) se compiló con lake build Erdos.P835Rows. La consulta #print axioms para Erdos.P835.Rows.no_three dio propext, Classical.choice y Quot.sound.

Frame codifica las filas extendidas de [cambios §4](cambios.md), tras identificar por una biyección común el dominio de las dos posiciones y Z con el alfabeto de colores X. Para cada par de índices distintos las dos primeras posiciones se llenan con esos índices en orden y las restantes no cambian si se invierten. Los valores de la diagonal no intervienen y pueden elegirse como la identidad. Los lemas reverse_row, opposite y no_three deducen que se invierte el signo al intercambiar los dos índices y que no hay tres índices con signo uniforme. El paso desde una coloración a estos datos, la relación entre los signos de la fila y su prolongación, y los defectos cuantitativos quedan en papel.

## Último nivel de diferencias

30 de diciembre de 2026 UTC. [P835Level](../../lean/Erdos/P835Level.lean), verificado con lake build Erdos.P835Level y #print axioms Erdos.P835.Level.full_level. Resultado con propext, Classical.choice y Quot.sound.

Se formaliza el final de [grado §3](grado.md) en el caso principal. Dado $d+1=q^a$, $h+d+1<q^{a+1}$ y $q\mid\binom{h+d+i}i$ para todo $1\le i\le h$, se concluye $h=0$. Se usa Kummer en lugar de Lucas. Si P es la mayor potencia de q divisora de $h+d+1$, no se produce acarreo al sumar P a $h+d$. El lema unit_binom concluye que q no divide el binomial correspondiente. Luego $P>h$ y como $P\le q^a$, la divisibilidad obliga a $P\mid h$, como se quería. Las entradas desde diferencias, diseño, generación del núcleo, rango y soporte cuantitativo permanecen en papel.

## Intersecciones en el corte de grado máximo

30 de diciembre de 2026 UTC. [P835Maximum](../../lean/Erdos/P835Maximum.lean) compilado con lake build Erdos.P835Maximum. Consultas #print axioms sobre triples y bound con propext, Classical.choice y Quot.sound.

Se formaliza la suma del recuento sobre los dos lados de [máximo §2](maximo.md). En triples, R es la matriz de vecindades rojas cerradas en X y C es la matriz de aristas rojas de X a Y. Se admiten entradas reales y se suponen no negativas las de R. Las premisas incluyen las dos tallas normalizadas, las sumas para S y S−W, la cota inferior de cada intersección y la cota superior de cada fila de C. El lema concluye $b(S-H(3D-t))\le (H-w)(S-W)$. El lema bound deduce (3) suponiendo además los dos límites para $S+W,S-W$ y $0\le b$, $H-w\le b/2$. Las estimaciones de cada pareja, la existencia y estructura del corte, §3, el peso de §4 y los certificados de intervalos de §5 están fuera de este módulo.
