# Tres intervalos con franja central de longitud variable

29 de diciembre de 2026 UTC. Resultado parcial para Erdős 195. Se extiende el [umbral de dos centros](dos-centros.md). Las cotas siguientes conciernen a la presencia de un patrón en las posiciones de aparición de una progresión. No se sabe imponer el patrón en toda enumeración.

## Resultados

En una progresión de $2n+m$ etiquetas, escribir L para las primeras n en sentido espacial, C para las m siguientes y D para las últimas n. Pedir que en orden de aparición D preceda por completo a C y C por completo a L. Se admite cualquier orden interno. Se puede cambiar el sentido espacial tomando el paso contrario.

* Para cada $m\ge1$ existe un orden **finito** con $n=m$ que evita toda progresión aritmética monótona de cuatro términos.
* Para $m\ge2$ una cuaterna está forzada dentro de la progresión inicial si $n\ge40(\lfloor m/3\rfloor+1)$. Para $m\ge181$ basta $n\ge60(\lfloor m/20\rfloor+1)$.
* En una enumeración de todos los enteros se permite buscar la cuaterna también fuera de la progresión inicial. Bastan respectivamente $n\ge20(\lfloor m/3\rfloor+1)$ y $n\ge28(\lfloor m/20\rfloor+1)$.

En particular el mayor tamaño lateral posible en el problema finito para $m\ge2$ crece linealmente con m. El ejemplo finito no es una enumeración y no prueba una cota inferior en la tercera afirmación.

## Construcción en seis partes

Numerar las posiciones de cero a $3m-1$. Por ahora pediremos L antes que C y C antes que D, y al final reflejaremos la numeración espacial. La parte de i tiene número $b(i)=\lfloor 2i/m\rfloor$, de cero a cinco. Leer las partes en el orden
$$
                       1,0,3,2,5,4.
$$
Las partes de número par se leen por el orden binario T de los índices y las de número impar en el inverso de T. T lee los bits desde las unidades, con el cero antes del uno. En tres términos de una progresión cambia en ambos saltos el mismo primer bit. Por ello las dos comparaciones en T son opuestas. En Lean se usan los índices duplicados, que dan el mismo orden al anteponer un bit cero común.

Para una progresión espacial creciente de cuatro términos, si usa cuatro partes distintas no puede ser monótona. En la permutación indicada caben como máximo tres partes en orden creciente y dos en decreciente. Si repite parte, su paso d satisface $2d<m$. En cada salto se mantiene la parte o se pasa a la siguiente. Para usar tres partes se necesitan entonces tres partes consecutivas, que tampoco aparecen en orden monótono. Una terna en una misma parte está descartada por la regla binaria. Sólo queda un reparto de dos y dos en partes contiguas. En T la primera y la última comparación coinciden y sólo una se invierte en la construcción. Esto impide la cuaterna. El argumento cubre también m impar y las partes vacías para m igual a uno.

## Dos obstrucciones finitas

Una fila $(b,a,p)$ de la tabla significa que, en una malla con $2(b+p)+a$ posiciones, exigir el orden prescrito sobre las tres partes centrales de tamaños $b,a,b$ basta para forzar una cuaterna. Las p posiciones de cada extremo están libres de toda exigencia de corte.

| b | a | p | Posiciones totales | Prueba |
|---:|---:|---:|---:|---|
| 20 | 2 | 20 | 82 | [Primer certificado](dos-centros.md#refuerzo-de-la-revisión-independiente) |
| 28 | 19 | 32 | 139 | [Segundo certificado](../../lean/Erdos/P195Nineteen.lean) |

Para la segunda fila usar las [reglas de orden](../../lean/Erdos/P195Window.lean) en las posiciones 0 a 138. Las comparaciones exigidas entre los tres bloques se limitan a las posiciones 32 a 106, con los cortes en 60 y 79. El certificado usa las mismas cuatro reglas de [dos centros](dos-centros.md#contradicción-en-82-posiciones). La [guía](../../experiments/195/varios.chain) permite regenerar las deducciones explícitas mediante `python3 -B experiments/195/centros_lean.py varios`. Se obtuvo al recortar las exigencias de la fórmula de búsqueda con [alas.py](../../experiments/195/alas.py). Esa fórmula puede omitir algunas restricciones de transitividad. Por ello sólo se usaron contradicciones y el núcleo de Lean comprueba cada deducción a partir de las reglas válidas. El [teorema nineteen_force](../../lean/Erdos/P195Triple.lean) da la obstrucción sin depender de la búsqueda.

## Del certificado a un centro de longitud m

Tomar como cero local la primera posición de C, de modo que sus índices sean $0,\ldots,m-1$. Elegir un paso entero positivo d y un resto r con
$$
              0\le r<d,\qquad r+(a-1)d<m\le r+ad .
$$
La malla de paso d que empieza en $r-(b+p)d$ tiene exactamente a posiciones en C, de r a $r+(a-1)d$. Las b anteriores y las b posteriores caen en los lados prescritos si $bd\le n$. En efecto la anterior a r es negativa y las b de la derecha no exceden $m-1+bd$. Si $(b+p)d\le n$ también caben los dos márgenes de p posiciones sin salir del intervalo. En todos los enteros esos márgenes existen de todos modos. Así se aplica la fila correspondiente de la tabla.

Basta tomar $d=\lfloor m/(a+1)\rfloor+1$ y $r=\max(0,m-ad)$. Se cumple $m<(a+1)d$ y sólo hace falta comprobar $(a-1)d<m$. Para a igual a dos vale desde $m=2$. Para a igual a 19, escribiendo $m=20k+v$ con $0\le v<20$, hace falta $2k+v>18$, lo que vale desde $m=181$. Las [pruebas en Lean](../../lean/Erdos/P195Margins.lean) conservan tanto el paso de submalla como el paso inicial de la progresión, que puede ser negativo.

## Verificación

Desde `lean/`, ejecutar `lake build Erdos.P195Margins`. La construcción usa [inversión de bits](../../lean/Erdos/P195Binary.lean), [seis partes](../../lean/Erdos/P195Bands.lean) y `triple_equal`. El orden de las partes se comprueba por una tabla de seis índices posibles en cada una de cuatro posiciones, verificada por el núcleo. La aplicación de los certificados se encuentra en `triple_small`, `triple_large`, `Listing.small_middle` y `Listing.large_middle`. No hay condición sobre la frecuencia de ternas, el tipo de orden en los lados ni la longitud de los huecos entre tiempos consecutivos de aparición de las etiquetas.

## Desacuerdos entre intervalos aun sin separación exacta

En una enumeración sin cuaternas, fijar cualquier malla de tamaños $n,19d,n$ con $d\ge1$ y $n\ge28d$. Una inversión entre partes vecinas es una pareja de D y C con la etiqueta de C primero, o de C y L con la etiqueta de L primero. Hay al menos d inversiones **sin ningún extremo en común** y al menos $d^2/4$ inversiones distintas en total.

En efecto, con origen en el principio de C, cada uno de los d residuos $0\le r<d$ sirve para la segunda fila de la tabla. Si no hubiera inversión entre dos partes vecinas en esa clase, se obtendría el orden requerido en la submalla y, al agregar sus márgenes, una cuaterna. Las clases separan todos los extremos. Esta es la prueba de [Listing.disjoint](../../lean/Erdos/P195Disjoint.lean). Su versión `Listing.phase` permite toda r y toda m con $r+18d<m\le r+19d$ y $0\le r<d$.

Para la cuenta escrita, seleccionar una de esas inversiones por clase. Si k de las elegidas son entre D y C, ordenar sus k etiquetas de C por tiempo creciente. La etiqueta de D emparejada con la j-ésima aparece después de las primeras j de C. Hay al menos $k(k+1)/2$ inversiones distintas de ese tipo. Las otras dan al menos $(d-k)(d-k+1)/2$ por la misma razón. La suma alcanza $d^2/4$. En particular hay que retirar al menos d etiquetas para que en las tres partes restantes no haya inversión de ninguna clase. Este argumento exige la extensión de la enumeración a los enteros de los márgenes.
