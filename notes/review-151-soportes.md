# Lectura del censo de soportes del 151

29 de diciembre de 2026 UTC. [Nota](151/nucleo.md), sobre todo secciones 3 a 5. Se tomaron como premisas el coste mixto y las desigualdades de deficiencias de los trabajos anteriores. Esta lectura verifica el paso desde esos presupuestos, la condición de estrella y la inextensibilidad de los núcleos a la contradicción computacional. No revalida las referencias externas ni el caso sin cuatro-cliques en J.

## Auditoría del programa

No encontré un descarte invalidante. Había que justificar una poda adicional. En la versión inicial examinada de [fast6.cpp](../experiments/151/fast6.cpp) la línea que descarta los núcleos de ocho vértices y menos de diez aristas presupone una extensión para toda elección roja. Ejecuté el generador con las opciones -qkd2 8 0:9, sin imponer conexidad. Los 19 grafos superaron [insert_exact.verify](../experiments/151/insert_exact.py) en sus 8 960 coloraciones binarias agregadas, incluyendo el filtrado de triángulos. Tras el aviso el autor quitó la poda. Las instrucciones de reproducción usan el programa actualizado.

* Los unitarios inactivos son aislados en el enlace completo. Por tanto su omisión conserva los codegrados y la igualdad de las vecindades cerradas de cualquier par adyacente. La cota de grado interno $36-r_i\le5$ justifica el filtro del generador. La restricción a grafos sin cuatro-cliques es necesaria en el enlace. En [roles.py](../experiments/151/roles.py) las marcas son subconjuntos de los cuatro bits. En el papel de una ancla se traslada ésta al bit de unidades, se resta ese bit y en C++ se desplaza el resultado una posición a la derecha. Las otras tres anclas se corresponden entonces con los bits 1, 2 y 4. Sólo se ordenan las posiciones de papeles idénticos, conservando todas las asignaciones relevantes. Las posiciones sin papel deben tener un vecino interno.
* Para los unitarios activos la máxima independencia se calcula tras quitar los vecinos de todas las posiciones compartidas con la ancla de destino. Que una de las tres ampliaciones supere tres basta para descartar la fila, por $r_j\ge31$ y $r_j+k_j\le34$. El término de coincidencias cuenta los vecinos que aportan dos veces en el total de grados, nunca tres por la exclusión de una clique de cinco. Si una pareja tiene grado cero en un lado, del otro lado de grado a la desigualdad $d_Z+a\le8$ permite la truncación del coste. La clave para las filas mínimas conserva grado máximo, actividad, cada una de las tres ampliaciones y tamaño total ocupado, suficientes bajo (3).
* El pelado no descarta ningún conjunto inducido de grado mínimo dos. El bucle sobre los subconjuntos del núcleo conserva a las tres anclas y ensaya todos los independientes para la estrella, tomando los tres mayores pesos. La restricción adicional de ocho vértices ensaya aristas rojas en el grafo inducido, no en el enlace total. Los pares maximales y los triángulos son precisamente todas sus cliques maximales. Al encontrar una extensión S de las aristas ya rojas, cualquier obstrucción que refine esa selección debe volver roja una arista dentro de S, pues todas las cliques que ya se alcanzaban siguen alcanzadas. El reparto por primera arista cubre todas las alternativas. Bajo la hipótesis de elección roja sin triángulos, dos aristas rojas prohíben la tercera. La máscara del triángulo acaba de completarse al procesar el mayor par con el vértice mayor como primer extremo, pues ya se procesaron los dos pares restantes. Ocho vértices dan a lo sumo 28 aristas y 56 ternas, así que las máscaras y listas caben.
* La cuenta previa descuenta $8t$ en base, equivalente a tomar $d_Z\le6$ por triple en (1), dejando $+t$. En el paso final se devuelve ese descuento antes de aplicar los costes reales de (3). El desplazamiento de precios se cobra una sola vez a cada destino. El programa permite combinar soportes incompatibles, una relajación correcta para buscar una cota inferior del coste mínimo. La representación canónica de los papeles entre las otras tres anclas no fija orientaciones indebidamente, porque se ensayan todas las asignaciones, y las tres ampliaciones se devuelven con la misma permutación.

## Segundo cálculo

Recompilé el C++ y generé de nuevo las 6 121 entradas de soporte. Las 6 992 filas coincidieron byte a byte con la salida original. Para las tres filas más cercanas a cero escribí un [segundo enumerador](../experiments/151/check_pair_roles.cpp), especializado en papeles 248 y 2248. Genera las asignaciones a partir de un subconjunto de uno o dos vértices y dos vértices ordenados. Usa una tabla de independencia por recurrencia de inclusión y exclusión de un vértice. Para la estrella elige primero cada terna independiente y después halla la cardinalidad máxima de un independiente que la contenga. Examina los subconjuntos sin pelado. Para ocho vértices recodifica el grafo, enumera las cliques por intersección de vecindades y ramifica por una arista elegida o prohibida, sin umbral de diez aristas. Se mantiene el mismo criterio lógico de extensión y el mismo generador externo de soportes.

Las dos implementaciones dan exactamente los mismos 335 mínimos de coste más actividad por papel, ampliaciones y tope de grado 3, 4 o 5. [El segundo cálculo global](../experiments/151/check_role_prices.py) genera órbitas completas de trazas y defectos simultáneamente, compara esos 335 mínimos y aplica los incrementos de precio al añadir cada soporte. Sobre el resto de los papeles usa las filas producidas por fast6.cpp. Obtuve de nuevo las 112 órbitas iniciales, las 87 tras el límite de actividad y 33 papeles, con estos extremos.

| z | Trazas en el máximo | Holgura | Segunda holgura |
|---|---|---:|---:|
| 23 | 3569ac | −4 | −20 |
| 24 | 33569ac | −2 | −12 |
| 25 | 33569acc | −6 | −13 |

Los tres perfiles extremos carecen de defecto, por lo que basta comparar el mínimo local de coste más actividad con topes de grado $36-r_i$ y capacidad ocho, sin un índice de defecto.

## Reproducción del contraste

Desde la raíz del proyecto, con geng en la ruta indicada o equivalente.

~~~sh
mkdir -p work151
for n in 5 6 7 8; do ruta/a/geng -qkD5 "$n"; done > work151/review151.g6
c++ -O3 -std=c++17 experiments/151/fast6.cpp -o work151/review151fast6
python3 -B - <<'PY'
import sys, subprocess
sys.path.insert(0,'experiments/151')
import roles
subprocess.run(['work151/review151fast6',*roles.shapes()],
    stdin=open('work151/review151.g6'), stdout=open('work151/review151.dat','w'), check=True)
PY
c++ -O3 -std=c++17 experiments/151/check_pair_roles.cpp -o work151/review_pair
work151/review_pair < work151/review151.g6 > work151/review_pairs.dat
python3 -I -B experiments/151/check_role_prices.py work151/review151.dat work151/review_pairs.dat
~~~

## Adenda sobre umbrales

Revisé [umbrales](151/umbrales.md). La inducción sobre b sólo necesita las cotas de orden previas para $b-q+1\le7$. Los máximos del límite de trazas dan efectivamente $-2,3,9,15,23,30,38,46$ para $3\le b\le10$. El levantamiento de la cobertura al grafo inicial es válido. Si una clique maximal no trivial antigua no incluyera ninguna de las nuevas, sería libre en el mínimo y por la propiedad de paso también en el grafo original. La estrella elimina a lo sumo $4b-16$, dejando $15,19,23$, números estrictamente mayores que $13,17,22$. Corresponden a los tres umbrales $31,39,47$ elegidos.

Ejecuté de nuevo census.py y check_alt.py con Python sin optimización y la ruta ruta/a/geng. Ambos pasaron con las aserciones añadidas. En el primero se comprueba el máximo de la suma de los tres pesos mayores y la talla del independiente. En el segundo, fijada una terna, la holgura es cuatro menos su peso y menos el número de independencia del residual fuera de sus vecindades cerradas. El mínimo de las holguras es siete menos el máximo de la estrella. El descarte temprano con valor mayor que siete es correcto para la cota inferior cinco. Los órdenes 8, 9 y 10 dieron respectivamente 7, 39 y 140 enlaces tras los filtros.

### Justificación directa de la estrella en orden al menos ocho

En el enlace L sin triángulos de grado mínimo dos, todos los pesos son no negativos, con $w(3)=1$ y $w(4)=2$. Si hay grado al menos cinco basta su vecindad independiente. Un vértice v de grado cuatro deja al menos tres puntos fuera de $N[v]$, por lo que admite allí dos independientes. Con v se alcanza cinco.

Supongamos grados dos y tres, y valor de estrella menor que cinco. Si hay un v de grado tres, el residual fuera de $N[v]$ no puede tener independencia tres, pues junto con v se obtendría un independiente de cuatro con peso adicional al menos uno. Como $R(3,3)=6$ el orden de L es a lo sumo nueve. El residual tiene al menos cuatro puntos y cada uno admite un compañero no adyacente en él. En efecto un vértice universal del residual dejaría a los otros tres mutuamente independientes. Ningún punto del residual tiene grado tres en L, pues con su compañero y v daría una terna independiente de peso al menos dos. Así los puntos de grado tres forman una clique, necesariamente de tamaño cero o dos por paridad y ausencia de triángulos.

Un camino con colores binarios de aristas prohíbe como máximo una de las cuatro asignaciones de colores a sus extremos, cuando se exige que ninguna arista tenga ambos extremos de su color. En efecto, si el primer color de vértice difiere del color de la primera arista se permiten ambos valores en el siguiente vértice y, por inducción, en el último. Si coincide, se fuerza el color contrario en el próximo y la propagación de una obligación sólo continúa mientras los colores de las aristas alternen. En un ciclo par la única pareja prohibida, si existe al abrirlo en un vértice, tiene extremos de distintos colores, por lo que el ciclo admite cualquiera de los dos valores en el vértice común. Todo ciclo impar admite al menos uno.

Las componentes que sean ciclos admiten por tanto extensión. Si hay dos vértices de grado tres son adyacentes. Siguiendo desde ellos las cadenas de vértices de grado dos se obtienen tres caminos entre los dos o dos ciclos unidos por la arista entre ellos. En el primer caso quedan por lo menos $4-3=1$ asignaciones de extremos permitidas. En el segundo al menos un ciclo es par, pues dos impares sin triángulos ocuparían diez vértices. El extremo en el ciclo par puede elegirse para evitar la prohibición de la arista de enlace. Esto da extensión en todos los casos y contradice la propiedad exigida de L. De este modo la cota de cinco sólo requiere el censo hasta siete como entrada para el umbral inferior del orden.
