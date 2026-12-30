# Alcance de las comprobaciones para el 84

29 de diciembre de 2026 UTC. Se indica el alcance exacto de los pasos finitos. La pregunta general sigue abierta en estas notas.

## Primer bloque, 16:30 a 16:50

* [P84Blocks](../../lean/Erdos/P84Blocks.lean) comprueba el cálculo de cuatro costes de dos bits, la selección de un incremento no nulo repetido con signo mediante conteo de fibras y la construcción de todas las combinaciones necesarias. En `Erdos.P84.ladder_progression` se parte de la representación aditiva obtenida tras congelar los bits exteriores, con al menos $r/4$ bloques y suma de cotas de variación a lo sumo $2n$. Desde todo valor z se obtiene un paso entero no nulo t y un entero m con $|t|r\le16n$, $r^2\le256nm$ y todos los $z+jt$ para $0\le j\le m$ en el registro. El modo de extraer los bloques de un grafo y de limitar su coste permanece escrito.
* [P84Parity](../../lean/Erdos/P84Parity.lean) prueba en `missing_even_bound` que, para u y v arbitrarias de valores binarios, el cuadrado del número de enteros positivos pares d menores que n donde v es falso está acotado por tres veces el número de excepciones a $v(j-i)=[u(i)=u(j)]$ en $0\le i<j<n$. Se inyectan las parejas ordenadas de distancias pares ausentes, divididas por dos, en progresiones de tres puntos. Si la pareja es $(a,b)$, el paso es $\min(a,b)$ y el origen es $2|a-b|-[a>b]$. El paso y el origen recuperan la pareja y el último punto no supera $2\max(a,b)$. Alguna de las tres relaciones falla, con a lo sumo un uso por lado para cada pareja defectuosa.
* [P84Networks](../../lean/Erdos/P84Networks.lean) prueba la cuenta de posiciones de las escaleras secundarias y la combinación de dos cotas ya dadas para los registros en [redes](redes.md). Para una lista de costes de suma Q da $M^{10}\le2^{8Q}$ donde M es el producto de los números de subconjuntos admisibles. En `concentration`, dadas $2^r\le R\le\min(2^{m-f},2^aM)$, $n\le2r+u$, $m+Q\le n+t$, $a\le f+e$ y $f\le m$, se obtiene $Q\le5(u+e+t)$. Esto permite $\kappa=4/5$. Se trata de un lema aritmético. El argumento para fijar las cadenas y los contenedores, la descomposición de los ciclos y las deducciones asintóticas siguen en papel.

Los tres módulos compilan con `lake build Erdos.P84Blocks Erdos.P84Parity Erdos.P84Networks` desde lean tras cargar el entorno local. Las tres declaraciones principales sólo dependen de propext, Classical.choice y Quot.sound según `#print axioms`.

## Recorridos exhaustivos

* `python3 -I -B experiments/84/ladder.py 16` verificó 16 368 ternas de dos listas de aristas de carril y una longitud de cierre en órdenes 5 a 16. En cada caso se enumeraron directamente los ciclos simples separándolos por uso del cierre, y se compararon ambos registros con las fórmulas de [escalera](escalera.md). También se probaron los cambios locales en cada palabra. En orden 16 hubo 8 191 ternas y 796 registros completos distintos. Se omiten las prolongaciones colgantes, los vértices aislados y los casos de cero o un peldaño.
* `python3 -B experiments/84/networks.py` verifica 5 184 asignaciones de caminos y escaleras a cinco redes, comparando los recorridos completos con la suma de conjuntos de longitudes a lo largo de ciclos de la red y la unión de registros interiores. Las redes son tres aristas paralelas, un anillo de cuatro piezas, dos anillos de dos piezas unidos por un vértice, dos anillos de dos piezas unidos por un puente, y el grafo completo de cuatro vértices. Se enumeran todas las asignaciones del catálogo del programa, no todas las redes posibles.

## Alturas variables

[P84Heights](../../lean/Erdos/P84Heights.lean) añade `mixed_height`, `parity_change` y `parity_all`. Se comprueban la diferencia de cuatro costes con transición ponderada, la equivalencia de paridades al cambiar un bit y el paso de pares consecutivos a todos los pares para la función de longitud interna. Compila con `lake build Erdos.P84Heights` sin dependencias axiomáticas adicionales. No se formaliza toda la variante ponderada de las progresiones ni el recuento de excepciones.

`python3 -B experiments/84/heights.py 14` recorrió 31 481 elecciones de longitudes positivas para órdenes de 4 a 14, con cierre y al menos dos peldaños. En cada caso verificó el registro completo por ciclos simples y la equivalencia entre un ciclo interior impar y dos paridades de longitudes de caminos de terminal a terminal.

## Segundo bloque, 16:50 a 17:10

Referencias a las secciones de [tres](tres.md). Los módulos se compilaron con `lake build Erdos.P84Projection Erdos.P84Signals` y se verificaron las dependencias axiomáticas con `#print axioms`. Sólo aparecen propext, Classical.choice y Quot.sound o un subconjunto de éstos.

* [P84Projection](../../lean/Erdos/P84Projection.lean), namespace `Erdos.P84.Projection`. La declaración `decode` demuestra la recuperación de ambos conjuntos de coordenadas en la sección 1 desde la unión de los registros de los tres residuos, admitiendo colisiones. `crosses` y `alarm_count` prueban la cota (2) para cualquier conjunto de cortes cuyas señales estén activas. La definición `alarm` permite incluso que antes del corte haya varias L solas posteriores a la L elegida si no hay ninguna R de esa paridad que la acompañe. `long_distance` comprueba la equivalencia entre diferencias mayores que $2H$ de conjuntos de coordenadas y las distancias correspondientes a dos centros estrictamente ordenados.
* [P84Signals](../../lean/Erdos/P84Signals.lean), namespace `Erdos.P84.Signals`. Se comprueban los dieciséis casos de la desigualdad matricial en `certificate`, los márgenes en `margins`, la inducción ponderada en `walk_bound` y la cota para recorridos distintos de longitud n en `count`. Para I una familia que se inyecta en pares de estado inicial y lista de movimientos válidos, con a lo sumo K pasos que parten de un estado activo, se obtiene
$$
                115|I|5^n119^K\le16000\cdot14^n200^K.
$$
El movimiento cero indica letra vacía. Los movimientos de uno a cuatro codifican $1+2x+y$ para la letra no vacía de la sección 3. La inyección desde palabras de coordenadas y la identificación de sus estados con las señales de los cortes permanecen escritas. La reducción a árboles comprimidos, (1), la elección de H y el ensamblaje global también siguen en papel.

`python3 -I -B experiments/84/signals.py` vuelve a probar los dieciséis casos con aritmética entera. Recorre todas las familias de pares $(i-j,i+j)$ dentro de filas de longitud hasta siete, calcula sus proyecciones y señales, comprueba las transiciones, la inyectividad del código en las parejas de conjuntos observadas, el coste y las fórmulas para el espectro básico y para distancias grandes. En longitud siete hay 65 536 familias y 3 164 registros de proyecciones. El programa también recorre todos los árboles con raíz sin etiquetas hasta nueve vértices y cada subconjunto no vacío de marcas para comprobar las inclusiones y tallas usadas en (1). En orden nueve hay 286 formas y 2 033 registros de profundidades y distancias.

`python3 -I -B experiments/84/channels.py 20` es una exploración previa independiente. En una fila de d celdas se elige un soporte y se excluyen como longitudes las celdas de diferencias que ocuparían intervalos unitarios completos en ese soporte. Se permite que cada posición emita dos datos hacia celdas aún libres con índices a lo sumo i y $d-1-i$. El emparejamiento máximo voraz en ese modelo relajado alcanzó $\lfloor d/2\rfloor$ para $1\le d\le20$. No es una cota demostrada para d arbitrario ni una reducción de todos los árboles.

## Tercer bloque, 17:10 a 17:30

Para [rango](rango.md) y una comprobación adicional sobre la reflexión se incluyen tres módulos. Los módulos compilan con `lake build Erdos.P84Rails Erdos.P84Prism Erdos.P84Mirror`, sin axiomas fuera de propext, Classical.choice y Quot.sound según `#print axioms`.

* [P84Rails](../../lean/Erdos/P84Rails.lean). `Erdos.P84.Rails.Data.unique` comprueba que las cuatro **imágenes como conjuntos** de P, Q, X e Y determinan todos los datos $A,B,s,p,r$ dadas la monotonía estricta de P y la decreciente de Q, $s_0=p_0=0$ y (5). El lema auxiliar ordena una función estrictamente creciente en un segmento finito desde su imagen.
* [P84Prism](../../lean/Erdos/P84Prism.lean). `Erdos.P84.Prism.Model.unique` comprueba que, con las coordenadas s fijas, el registro de cuatro conjuntos $(T,M,E,J)$ y K determina los demás datos p y r bajo (6), distancias distintas y $p_0=0$. No se requieren etiquetas de pares en esos conjuntos.
* [P84Mirror](../../lean/Erdos/P84Mirror.lean). `Erdos.P84.Prism.Model.at_most_two` comprueba el paso de las distancias a las dos orientaciones posibles. Dados tres modelos con igual registro, orden estricto en las coordenadas, extremos comunes, (6), distancias distintas y normalización de p, si el primero satisface además la condición de sumas complementarias y (7), dos de los tres coinciden. La condición de sumas se formula como pertenencia de uno de los complementos al conjunto de coordenadas.

Se formaliza la inversión de los datos intermedios. Permanecen en la prueba escrita la obtención de esas imágenes desde los espectros de grafos, las pérdidas por ecuaciones lineales, la deducción de los dos cierres individuales desde sus mínimos y la cuenta asintótica completa.

`python3 -I -B experiments/84/rank.py` usa una semilla fija, escala $10^{10}$ y recorre exhaustivamente los ciclos de cada núcleo ponderado ensayado. En 160 prismas de 2 a 9 celdas, el algoritmo que lee únicamente las bandas de longitudes, la escala y el tamaño devolvió los pesos iniciales y su reflejo. El código comprueba (7) y admite desplazamientos reflejados fuera del rango de generación. En 15 abanicos de piezas abiertas de cinco listas de tamaños, el algoritmo recuperó todos los datos de carriles y peldaños desde el espectro, la escala y los anchos de las bandas. Se controlan también rango y coste. Son pruebas de ejemplos pseudoaleatorios, no una enumeración de todos los pesos.

## Cuarto bloque, 17:30 a 17:50

Se comprobó la compilación con `lake build Erdos.P84Hubs Erdos.P84Bias`. Las declaraciones principales dependen sólo de propext, Classical.choice y Quot.sound.

* [P84Hubs](../../lean/Erdos/P84Hubs.lean), en Erdos.P84.Hubs. Para [dos](dos.md), strips verifica la igualdad aritmética (1) y el orden de cuatro posiciones. Data.odd y Data.odd_split verifican la descomposición de las longitudes impares incluida (5). Data.large_even comprueba la descripción de los pares mayores que 2B si las sumas de dos rutas auxiliares de componentes distintas y los ciclos locales auxiliares tienen longitud a lo sumo 2B. Data.determined comprueba que, si además todo par entre 4 y 2B aparece y las longitudes son al menos tres, dos familias con los mismos registros de la componente dominante y las mismas uniones de rutas auxiliares por paridad tienen el mismo espectro. Las familias pueden tener conjuntos de índices diferentes. Data.budget verifica esa hipótesis con $B=\lfloor q\rfloor+2$ si los costes se miden en vértices y cada componente auxiliar y cada pareja de ellas usa a lo sumo $2q$ vértices. Cada ruta local cuesta a lo sumo una unidad más que su componente y cada ciclo local a lo sumo dos más. La arista uv tiene coste de componente cero.
* [P84Bias](../../lean/Erdos/P84Bias.lean), en Erdos.P84.Bias. La declaración loss verifica toda la desigualdad finita de [sesgo](sesgo.md) para dos codificaciones inyectivas de un conjunto finito, con datos laterales arbitrarios. No asume equiprobabilidad de las entradas realizables.

Se parte de la fórmula de unión de los registros locales y de las sumas de rutas entre componentes distintas. Su obtención desde los grafos, la extracción de parejas disjuntas, la prueba por contenedores, la eliminación, la estructura de las progresiones y las cuentas asintóticas siguen en papel.

`python3 -I -B experiments/84/hubs.py` verificó la fórmula de ciclos y la de rutas contra una búsqueda directa de recorridos sin repetir vértices. También contrastó las longitudes impares con la suma de las dos uniones de rutas por paridad. Se probaron las 33 255 asignaciones de vecindades permitidas en un camino de uno a doce vértices, los 7 569 pares ordenados de esas asignaciones en caminos de uno a cuatro vértices y 1 000 listas seudoaleatorias de tres a seis caminos de uno a diez vértices. Cada ensayo incluye tanto el caso con arista uv como el caso sin ella. En doce vértices se obtuvieron 449 registros locales distintos.

## Segunda vuelta, traslaciones

30 de diciembre de 2026 UTC. [P84Shifts](../../lean/Erdos/P84Shifts.lean), módulo verificado con los tres axiomas usuales.

* choose_disjoint toma un conjunto S no vacío de desplazamientos y un conjunto R de más de $(t-1)|S|^2$ índices, con resta natural. Elige t índices de R tales que la unión de sus trasladados de S tiene cardinal $t|S|$.
* supersets_bound cuenta los subconjuntos de V que deben contener un testigo fijado, incluso si alguna posición de éste escapa de V.
* shifts_bound combina ambas cuentas. Dados los desplazamientos fijos S y una ventana finita W en los enteros, el número de subconjuntos Y de V para los que más de $(t-1)|S|^2$ índices j de W satisfacen $j+S\subseteq Y$ es a lo sumo $\binom{|W|}t2^{|V|-t|S|}$, con resta natural en el exponente.

En [cuerdas §2](cuerdas.md) esto se usa después de eliminar los índices en que interviene la longitud hamiltoniana determinista. Esa eliminación, la unión de varias listas de desplazamientos y las estimaciones exponenciales quedan en papel. El módulo no formaliza la geometría de las cuerdas ni el teorema probabilístico global.

## Segunda vuelta, cubos

30 de diciembre de 2026 UTC. [P84Cube](../../lean/Erdos/P84Cube.lean) compilado con los tres axiomas usuales. Para un conjunto finito de enteros naturales positivos U, sums incluye cero y todas las sumas de subconjuntos de U. grow demuestra que un nuevo incremento mayor que los anteriores añade al menos $|U|+1$ valores, y quadratic verifica $2|\mathrm{sums}(U)|\ge2+|U|(|U|+1)$. Es el paso para incrementos distintos en [típicos §2](tipicos.md). La extracción de esos incrementos o de una progresión por repetición, la probabilidad correspondiente y el argumento sobre el grafo permanecen en papel.

## Dos pasos finitos de la reducción a una arista

30 de diciembre de 2026 UTC. [P84Triangle](../../lean/Erdos/P84Triangle.lean) compila mediante lake build Erdos.P84Triangle y ambas consultas de axiomas dan propext, Classical.choice y Quot.sound.

* short_rows prueba la cota $|I|\le 2t+D$ de [triangular §3](triangular.md) para cualquier matriz simétrica no negativa en una lista ordenada, dados el límite D de la diagonal, la cota de energía en I y la cota t de los pesos de los anteriores en la lista original para cada elemento de I. Para la otra lista se invierte el orden.
* free_slot formaliza en [semilla §5](semilla.md) la existencia de dos cortes consecutivos con marca a la izquierda del primero y a la derecha del segundo, dadas las marcas de extremos y la disyunción de cobertura en cada corte.

Quedan en papel la construcción por Fourier, la cota de energía, el muestreo de sumas y las sustituciones de palabras en el grafo. El módulo no formaliza los teoremas completos de esas notas.

## Proyecciones de ramas y presupuesto de posiciones

30 de diciembre de 2026 UTC. [P84Rays](../../lean/Erdos/P84Rays.lean) se compiló con lake build Erdos.P84Rays. Las cuatro consultas de axiomas dieron propext, Classical.choice y Quot.sound.

* separated comprueba que $t-s>2H$ en [rayos §3](rayos.md) fuerza el orden correcto de centros y el valor de la distancia.
* toward_tip y toward_base dan las dos restricciones de §5 para el cruce con un descendiente, bajo las cotas sobre la longitud restante desde el punto de unión.
* budget cuenta las dos listas restringidas en §5 con el coste de las coincidencias por separado. Sobre el diámetro se usa el intervalo $[h,d]$ para $s+h$ y t, equivalente a trasladar ambos en $-h$ como en la nota. En cada rayo se usa $[0,L]$.

Las afirmaciones de geometría del árbol, la selección de H y h y el paso asintótico por contenedores siguen en papel.

## Suma recortada con densidad menor que un medio

30 de diciembre de 2026 UTC. Compilé [P84Suffix](../../lean/Erdos/P84Suffix.lean) con lake build Erdos.P84Suffix. La consulta de axiomas para Erdos.P84.Suffix.half da propext, Classical.choice y Quot.sound.

half establece [sufijo §1](sufijo.md) en el caso k igual a dos, para conjuntos finitos de naturales. Es suficiente tomar C en el intervalo, pues la hipótesis de Lean contaría también los puntos posteriores si los hubiera. La inducción mantiene el segundo sumando en sus coordenadas originales y avanza su mínimo r. El déficit por bloque, la igualdad y los valores mayores de k se dejan en papel.

## Árboles arbitrarios

30 de diciembre de 2026 UTC. Compilé [P84Apex](../../lean/Erdos/P84Apex.lean) con lake build Erdos.P84Apex. Las dos consultas de axiomas dieron sólo propext, Classical.choice y Quot.sound. En [ápice §3](apice.md), endpoint da el coste de un soporte de entradas restringido por el último punto del otro, dado el número de parejas excepcionales en éste. La reflexión da la otra versión. combine comprueba la combinación de los tres presupuestos en milésimas de bit sin errores sublineales, con el redondeo superior .241 en el tercer registro y resultado .615. El paso geométrico y asintótico, la aplicación maximal y la función generadora permanecen en papel.
