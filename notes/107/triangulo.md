# Tres vértices de peso dos e interiores arbitrarios

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Resultado finito asistido por ordenador.

**Teorema.** En un triángulo de vértices A, B, C en orden antihorario colocar quince puntos interiores cualesquiera. Se exige posición general en el conjunto de dieciocho puntos. Si cada vértice del triángulo pesa dos y cada punto interior pesa uno, existe un subconjunto en posición convexa de peso al menos siete. No se exige vaciedad. Con catorce interiores puede fallar.

La prueba permite que los quince interiores tengan cualquier tipo de orden realizable. En la [formulación de Davis y OpenAI Codex](https://itsdavis.com/solved-conjectures/results/erdos-szekeres-ordered-cluster-profiles/weighted-obstructions/) para el caso del heptágono, un ancla de peso dos representa seis puntos. Las tres anclas del teorema y esos quince interiores tendrían masa $3\cdot6+15=33$. Esto excluye una clase de obstrucciones a la conjetura, independientemente de la configuración de 32 puntos del primer ensayo.

## 1. Sólo se necesitan tres colores

Supóngase que no hay un subconjunto como en el teorema. Numerar los vértices cíclicamente 0, 1 y 2. Cada recta por dos puntos interiores separa un vértice del triángulo de los otros dos. Usar ese vértice como color de la pareja. En el orden de un vértice X, un punto i precede a j si $[X,i,j]>0$, donde los corchetes indican el determinante de orientación. Es un orden total porque los puntos están en el ángulo interior de X.

Ordenar inicialmente desde A. Para $i<j$ la recta ij deja A a la izquierda. La comparación en el orden de B es positiva exactamente para el color 2, y en el de C exactamente para el color 1. Usaremos que en cada uno de estos dos órdenes, si las comparaciones de ij y jk tienen el mismo signo, entonces ik también tiene ese signo.

**Regla local.** Si $i<j<k$ en el orden de A,
$$
 [i,j,k]>0 \quad\Longleftrightarrow\quad
 c(i,j)\ne2\quad\text{y}\quad c(j,k)\ne1.                 \tag{1}
$$
La regla se aplica también desde B o C con los colores permutados cíclicamente.

Para probarla, escribir las coordenadas baricéntricas positivas de cada punto interior como $(a,b,c)$ en ABC y usar las coordenadas
$$
                  x=c/(b+c),\qquad y=a/(b+c).
$$
Se obtiene B en $(0,0)$, C en $(1,0)$ y A en la dirección vertical positiva en el infinito. Las orientaciones de triples que no contengan A se conservan por el cambio homogéneo $(a,b,c)\mapsto(b+c,c,a)$ de determinante uno y la división por números positivos. El orden desde A es precisamente el de x creciente. Los signos de las orientaciones que incluyen A se conservan igualmente sustituyendo el punto en el infinito por uno suficientemente alto. Todo uso de posición convexa se justifica por esas orientaciones, ya que para cuatro puntos el producto de los signos en las cuatro ternas es positivo exactamente en posición convexa, y para más puntos basta verificar todas las cuaternas.

Fijar j. Las pendientes de las dos rectas ij y jk se clasifican según caigan antes de $-y_j/(1-x_j)$, entre ese valor e $y_j/x_j$, o después del segundo valor. Los colores son, respectivamente, 1, 0 y 2, según la posición de B y C respecto a la recta dirigida hacia x creciente. Si los dos colores son distintos, comparar pendientes da (1).

Si son iguales a X, por transitividad desde los tres vértices la tercera pareja también tiene color X. Sean Y,Z los otros dos vértices. Cada cuaterna formada por Y,Z y una pareja de la terna es convexa, porque Y,Z están al mismo lado de la recta de la pareja y la pareja al mismo lado de YZ. Las cuaternas con sólo Y o sólo Z y los tres interiores tienen el mismo producto de signos, opuesto al que se obtiene con X. Como $Y,Z,i,j,k$ no pueden formar un pentágono convexo de peso siete, es la cuaterna con X la que tiene producto positivo. Por tanto $[i,j,k]>0$ exactamente si X es A. Esto termina (1).

## 2. Cadenas y cláusulas

[Generador de la fórmula](../../experiments/107/triangulo.py). La fórmula usa una variable por cada color y pareja, con exactamente un color verdadero. Aplica las comparaciones de §1 y asigna las orientaciones por (1). Para cada cuaterna ordenada impone que los cuatro signos de las ternas en orden lexicográfico cambien a lo sumo una vez. En efecto las pendientes de las tres aristas consecutivas se comparan directamente en las ternas primera y última. En las intermedias se compara la primera pendiente con la media ponderada de las otras dos, o bien la media de las dos primeras con la última. Si las pendientes son monótonas los signos son constantes. Si la segunda es la mayor, la segunda terna negativa obliga a que también lo sea la tercera, y el caso de un mínimo es simétrico.

Una copa en el orden desde A tiene todas sus ternas consecutivas positivas. En las coordenadas anteriores tiene pendientes estrictamente crecientes, por lo que todas sus ternas son positivas. Un arco es lo mismo con los signos invertidos. Cada copa permite añadir A y obtener posición convexa, pues cada cuaterna con A y tres miembros es convexa. Por tanto no existen copas de cuatro aristas. Para una copa y un arco con los mismos dos extremos, los puntos intermedios están a lados opuestos de la cuerda y su unión es convexa. Sus números de aristas suman a lo sumo seis.

Las siguientes variables se pueden asignar por la existencia de las cadenas descritas. Al construir la fórmula basta imponer las implicaciones en la dirección indicada.

* En el orden desde el vértice h, las sucesiones de colores de una copa tienen la forma $(h+1)?\ h^*\ (h-1)?$, donde se admite una única arista de cualquier color, el signo de interrogación indica opcionalidad y el asterisco una cantidad arbitraria de repeticiones. Esto es (1) para todas las parejas de aristas adyacentes. La variable `rank(i,h,r)` indica que termina en i una copa de al menos r aristas sin utilizar el último color opcional, con $1\le r\le3$. Una pareja de color h, dirigida de a hacia b en ese orden, permite prolongar esas cadenas en a, luego el rango de a es menor que tres y el de b es al menos uno más. En los otros dos órdenes la pareja va de b hacia a. En el orden de $h-1$ permite iniciar una cadena de una arista que termina en a. En el de $h+1$ permite concluir una copa mediante la última arista opcional, de modo que el rango de b es menor que tres.
* En el orden de A, `cup` y `cap` indican copas y arcos entre dos índices con la longitud indicada en aristas. Se inicia cada pareja con longitud uno. La variable `free` corresponde a copas que no han usado el color 2 final. Se inicia con una arista que no sea de color 2, se prolonga con color 0 y se pasa a `cup` añadiendo una arista de color distinto de 1.
* Por (1) el arco tiene palabra $2^*\ 0?\ 1^*$. La variable `two` indica un camino sólo de color 2. Desde él se prolonga el arco con cualquier color y desde un arco cualquiera se prolonga con el color 1.
* Se prohíbe `cup` de longitud cuatro y toda coexistencia de `cup` y `cap` de longitudes que sumen siete entre los mismos extremos, para longitud de la copa de uno a tres.

Toda configuración que incumpla el teorema satisfaría la fórmula, con independencia de que cada solución abstracta admita realización geométrica.

## 3. Verificación

Reproducción desde la raíz con Python 3, CaDiCaL 3.0.1 y C++17 con aserciones.

~~~sh
mkdir -p work/107
python3 experiments/107/triangulo.py 15 > work/107/triangulo.cnf
cadical -q --lrat --no-binary work/107/triangulo.cnf work/107/triangulo.lrat
c++ -O3 -std=c++17 -Wall -Wextra experiments/107/rup.cpp -o work/107/rup
work/107/rup work/107/triangulo.cnf work/107/triangulo.lrat
~~~

El generador produce 2969 variables y 29 630 cláusulas, SHA-256 `275262a607627691327c76d45be95cd7ad876fe6032a58e9216bc70b16e79d63`. CaDiCaL dio `UNSATISFIABLE` con código de salida 20. Se verificó también la ejecución con `--check`. La traza de la ejecución indicada termina en la cláusula vacía de índice 329636, comprobada por el [lector de adiciones por propagación unitaria](../../experiments/107/rup.cpp). No hace falta almacenar la traza de 69 MiB en el repositorio.

El lector ignora las órdenes de borrado y conserva cada cláusula que ha comprobado. Para añadir una cláusula supone falsos todos sus literales. Sigue las referencias a cláusulas previas, exigiendo en cada una que o bien sea falsa, o bien sólo quede un literal posible, que debe entonces ser verdadero. Sólo acepta la adición si se llega a una contradicción. Así por inducción cada cláusula añadida es consecuencia de la fórmula de entrada. La última no contiene literales y excluye una asignación satisfactoria.

El cálculo no se formalizó en Lean. La construcción que prueba la optimalidad se verifica independientemente de la fórmula.

## 4. Catorce interiores y ampliación a 32 puntos

Tomar [esta lista de coordenadas enteras](../../experiments/107/catorce.txt). Las tres primeras entradas son A, B, C y pesan dos. Las otras catorce pesan uno. El [comprobador exhaustivo](../../experiments/107/catorce.py) examina la posición general, los tres semiplanos en cada interior y las $2^{17}-1$ selecciones no vacías, construyendo las dos cadenas de la envolvente. El máximo peso es seis. Los números de selecciones convexas de peso seis, clasificadas por la cantidad de esquinas usadas, son

| Esquinas | 0 | 1 | 2 | 3 |
|---|---:|---:|---:|---:|
| Selecciones | 201 | 224 | 91 | 1 |

Para hallar el testigo se tomaron varias asignaciones obtenidas con catorce puntos. Se buscó una realización ajustando numéricamente las coordenadas interiores en la dirección del gradiente de cada determinante cuyo signo o margen aún fallase. Se redondearon y simplificaron las coordenadas. Este proceso exploratorio no interviene en la prueba, que sólo utiliza el testigo entero dado.

Como aplicación, sustituir cada esquina P por seis puntos de la forma
$$
 P+\frac{t}{1000}(-b,a)+\frac{t^2}{1000^3}(a,b),\qquad 0\le t\le5,\quad t\in\mathbb Z,
$$
con $(a,b)$ igual a $(0,1),(-1,0),(1,0)$ respectivamente. Es la construcción por sustitución de las [obstrucciones ponderadas](https://itsdavis.com/solved-conjectures/results/erdos-szekeres-ordered-cluster-profiles/weighted-obstructions/) aplicada al testigo. Para verificar estas constantes concretas, el [segundo comprobador](../../experiments/107/treinta-dos-triangulo.py) multiplica por $1000^3$, comprueba la posición general y busca directamente un heptágono entre los 32 puntos. Sólo descarta extensiones de selecciones ya no convexas. No hay ningún heptágono. La parte nueva de la cota inferior es la realización de catorce interiores con las tres esquinas de peso dos. La existencia de 32 puntos sin heptágonos es clásica.

~~~sh
python3 experiments/107/catorce.py
python3 experiments/107/treinta-dos-triangulo.py
~~~

## 5. Controles, comparación y límites

SHA-256 de `catorce.txt` igual a `157c5494a210161c8193aac89e1d62c9c43ae1069c068903e1f7d1cb46d68bf9`. Un [segundo método](../../experiments/107/control-catorce.py) usa productos de signos en todas las cuaternas y reproduce exactamente 201, 224, 91 y 1 al ejecutar `python3 experiments/107/control-catorce.py`. El control de esta segunda prueba se detiene en ocho elementos porque cualquier conjunto convexo mayor contiene uno convexo de siete, que ya excedería el peso permitido. El [dictamen de la reducción a colores y de los testigos](../review-107-triangulo.md) incluye una repetición del cálculo con catorce interiores y del de 32 puntos. Otro [dictamen independiente](../review-107-rup.md) verificó el lector de la traza, sin volver a resolver el problema de satisfacibilidad.

El modelo de masa, la sustitución de un vértice pesado y las restricciones generales sobre las obstrucciones mínimas proceden de [Davis y OpenAI Codex](https://itsdavis.com/solved-conjectures/results/erdos-szekeres-ordered-cluster-profiles/weighted-obstructions/). El control de [una configuración fija de 32](celdas.md), los casos de extensión de [Martini](https://erdosproblemaday.com/submission/bfwk69) y la [prueba de Romman](https://doi.org/10.5281/zenodo.25175338) prescriben signos o coordenadas de puntos antiguos. Aquí el caso de tres pesos dos permite posiciones arbitrarias en el triángulo. No se encontró el umbral ponderado en las fuentes [consultadas](frontera.md), sin que ello acredite prioridad. Se deducen [restricciones para tres pares de soporte y para el número mínimo de puntos ordinarios](pares.md). Tanto la exclusión por propagación como la construcción y sus controles quedan fuera de Lean.
