# 963 · Intersección de formas

30 de diciembre UTC. Lectura de [siete](963/siete.md), con énfasis en [intersection.cpp](../experiments/963/intersection.cpp). Uso las tres entradas afines y el resultado de He citados allí, así como la clasificación intermedia del caso de trece enteros. Volví a ejecutar shape y shape_check con las 62 hojas de progresión y progression.py con las 408 quíntuplas. La comprobación detallada del programa de secciones para trece puntos se deja por separado.

## Censo de intersección

Recompilé en C++20 con -O3 y aserciones para los cuatro pares tamaño/límite indicados. No apareció candidato. Los números de nodos de la primera fase fueron

* 8/9 con 201, 491, 2104, 4527, 28709.
* 9/5 con 201, 201, 514, 2934, 5707.
* 10/1 con 201, 201, 201, 535, 5523, 24077.
* 11/0 con 201, 201, 201, 201, 2422, 21915.

La traslación reduce un valor de la intersección a cero y no cambia su cardinal. La reflexión con orden inverso permite los cortes de signo listados, incluso si hay un cero. Para cada quíntupla, una relación afín exige igualdad entre dos sumas de parejas disjuntas. En los cuatro índices restantes al omitir uno, sólo cabe la pareja exterior frente a la interior. Los casos de valor común son las cinco formas con un signo menos y las diez de tres coeficientes positivos. La actualización de w no cambia las formas ya copiadas.

Los rayos son de un cono apuntado, y la máscara de desigualdades conserva la información de las caras aun al agregar ecuaciones. El criterio de adyacencia excluye exactamente las parejas en una cara mínima con un tercer rayo. Los soportes de las soluciones estrictas requieren sólo las brechas, no los signos estrictos a los lados del corte. Los productos escalares tienen a lo sumo once términos de módulo a lo sumo 20000. Los productos cruzados usan enteros de 64 bits y el paso a 32 se controla por aserciones. La salida sumando rayos en caso afirmativo no se usó.

En branch, interrumpir el examen de una cláusula cuando llega al tamaño de la mejor deja en pie la anterior y no la considera satisfecha para otros cortes. En verify, el primer bucle separa todas las degeneraciones de la quíntupla escogida. Cuando no degenera, sus valores dan una lista suficiente incluso si varios se especializan al mismo valor. Para una forma y una cláusula incompatibles de modo genérico, el segundo bucle ensaya todas las subsecciones especiales, incluso si incluyen degeneraciones ya revisadas. Sólo fuera de todas ellas descuenta esa forma. La ausencia de una quíntupla sin colisión idéntica sería detectada por aserción y además contradice el teorema afín de ocho sobre un punto de coordenadas distintas del cono.

## Aplicación

Se corrigió una objeción de signo. Con X de residuo tres, Y ya es uno, su triple módulo ocho. Negar todo Y habría sido incorrecto. El texto actual lo recoge. Las cuatro filas se obtienen de las únicas sumas posibles 3 y −5. Para q ocho la diferencia de esas sumas multiplicada por r da exactamente q módulo 2q. Comprobé las dos disyunciones de la progresión usando que una forma no entera sobre índices no aporta valores y que la excepción por la suma de índices tiene rango de 10 a 50. En d doce y e cinco, cualquier quíntupla excepcional satisface $-4S=5z+\sum B$, que la determina. Borrar uno de sus elementos basta. La partición siguiente admite acompañantes distintos y da sumas diferentes. Para W de la segunda fila, módulo dieciséis obliga a suma −5 tanto en X cuando q supera ocho como en B cuando q vale ocho. Los dos traslados finales de G pueden compartir a lo sumo dos elementos por la condición de parejas. No encontré otra objeción.

[P963](../lean/Erdos/P963.lean) coincide por lectura con [el alcance](963/lean.md). big y small dan las implicaciones numéricas para los dos regímenes de tamaños con d a lo sumo doce. threshold usa la desigualdad entre la cardinalidad y los valores absolutos positivos, y las dos cotas de paridad. El censo y su aplicación no quedan certificados en Lean.
