# Tras cualquier prefijo suficientemente largo aparecen dos exigencias binarias incompatibles

29 de diciembre de 2026 UTC. Resultado parcial con [revisión adversarial de IA](../review-195-11.md) para [Erdős 195](https://erdosproblemaday.com/problem/195). Se apoya en el [descenso de hojas](descenso.md) y estudia una condición necesaria del [método de dos colas de Davis](https://github.com/1337isnot1337/solved-conjectures/blob/675654f67f240d08a3d9f348ec715cf3192c9b31/research/erdos-195-signed-monotone-progressions/SPLIT-TAILS.md). El enunciado no exige que el orden de partida evite progresiones. La obstrucción se obtiene de las parejas colocadas en el prefijo. No prueba por sí sola la imposibilidad de una enumeración evitante.

## Las dos exigencias

Sea P una palabra finita de enteros distintos, en un orden cualquiera. Para cada par a,b en ese orden dentro de P formar
$$
                          c=2b-a,\qquad d=3b-2a.
$$
Si c y d están libres y ambos son no negativos, imponer $d<_T c$. Si están libres y ambos son negativos, imponer $c<_T d$. Ignorar todos los demás casos. T es un orden binario en las **etiquetas enteras**. El nodo de esta exigencia es la clase de a módulo $q=2^{\nu_2(b-a)}$. Las dos ramas son las subclases módulo $2q$. La exigencia fija cuál de ellas debe ir primero en T.

Una elección de T existe exactamente si no hay dos exigencias opuestas en el mismo nodo, porque cada comparación prescribe un solo bit y los bits son independientes. La existencia es necesaria si se quiere colocar los no negativos libres en T y los negativos libres en su inverso, incluso si se intercalan las dos semirrectas. En efecto una extensión que evite las progresiones tiene que colocar d antes que c para todos los pares considerados.

**Teorema finito.** Sea $L\ge128$. Supongamos que P tiene un segmento inicial contenido en $[-1-L,L]$ que cubre $[-128,127]$. Supongamos además que en **cada** clase de etiquetas módulo 128 hay en P una etiqueta $v>4L$ y otra con $-1-v>4L$. Entonces dos de las exigencias se contradicen en el mismo nodo.

**Consecuencia.** En cualquier enumeración de los enteros con posiciones naturales se cumple la conclusión para todo prefijo suficientemente largo. Basta esperar primero hasta cubrir los 256 valores centrales, fijar L que acote lo visto y esperar después hasta ver los dos valores grandes por clase. En particular no hay una cadena exhaustiva de prefijos admisibles por las dos colas, aunque se cambie el árbol en cada paso. El mismo resultado vale para cualquier origen fijo y para la restricción a una progresión aritmética bilateral en sus coordenadas.

## Prueba

Supongamos que T cumple todas las exigencias. En cada lado usar índices $s\ge0$, con etiquetas $v=s$ en el lado positivo y $v=-1-s$ en el negativo. El orden en los índices que compararía las etiquetas libres de cada lado se obtiene transportando T en el primero y T inverso en el segundo. Ambos son binarios. Si un par de índices puestos en orden produciría dos índices libres del mismo lado en orden según ese árbol, tenemos contradicción. Esto vale incluso si las dos primeras etiquetas son del otro lado, cuando el cálculo se hace prolongando la misma coordenada afín a todos los enteros.

Numerar las 128 hojas de **etiquetas** por T de 1 a 128. En la hoja i escribir $p_i$ para su mayor índice positivo ocupado y $n_i$ para su mayor índice negativo ocupado, con la convención de índices anterior. Para todo $i<j$,
$$
                  p_i\ge2p_j-L,\qquad n_j\ge2n_i-L.                 \tag{1}
$$

En efecto, fijar un lado y dos hojas, una anterior y otra posterior en ese lado. Escribir r para el residuo de **índices** de la anterior. En el nodo que las separa tomar el máximo y de los índices ocupados de todo el hijo posterior. Supera $4L$ y aparece después del segmento inicial. Tomar $x\in[0,127]$ en la clase $2y-r\bmod128$, que pertenece al hijo anterior. El índice $3y-2x$ supera y y está en el hijo posterior, por lo que está libre. Si $2y-x$ estuviera libre, la pareja ya puesta x,y exigiría el hijo posterior antes del anterior. Por tanto $2y-x$ está ocupado en la hoja buscada. Esto prueba (1) al recordar que los negativos recorren las hojas de etiquetas en sentido contrario.

Si $p_{97}\ge n_{32}$, elegir las primeras 32 hojas y el lado positivo. En el caso contrario elegir las últimas 32 y el lado negativo. Son las hojas de un nodo módulo cuatro. Escribir H para el máximo índice del lado **opuesto** en ese nodo. Por (1), en el primer caso $H=n_{32}$ y en el segundo $H=p_{97}$. En ambos $H>4L$. Al iterar (1) por lo menos 65 veces, el máximo del lado elegido en cada una de las 32 hojas es al menos
$$
                             L+2^{65}(H-L)>32H.                    \tag{2}
$$

En las coordenadas s del lado elegido, la clase del nodo se escribe $s=e+4t$ con $0\le e<4$. Sustituir s por t, también para los índices negativos. Las etiquetas del otro lado tienen $s=-1-u$ con $0\le u\le H$ cuando están en P. En particular todos los índices locales de P son al menos $-H$. Hay una semilla ocupada $0\le t\le H$ en cada una de las 32 hojas locales por la cobertura inicial. Por (2) cada hoja tiene también un máximo ocupado al menos $4H$.

### La versión con etiquetas del otro lado

Repetimos el [descenso](descenso.md) con parámetro H en vez de L en este nodo. Basta comprobar que, si x está ocupado en el hijo anterior, $0\le x\le H$, e y está ocupado en el hijo posterior con $y\ge4H$, entonces uno de $2y-x$ y $3y-2x$ está ocupado. Si y se puso primero, los índices $2x-y$ y $3x-2y$ son menores que $-H$, por tanto están libres y ambos en el lado opuesto. Las preferencias allí son inversas, así que esos dos índices estarían en orden. Esto contradice la exigencia de la pareja y,x. Si x se puso primero, al faltar los dos destinos positivos se violaría la exigencia de la pareja x,y del mismo modo.

Éste es el único uso de que el prefijo inicial del [descenso](descenso.md) fuese de un solo lado. En su comparación de hojas todos los y son por lo menos $4H$, y permanecen por encima al repetir el segundo destino. En la restricción al hijo anterior mediante $t=e'+2w$ con $e'\in\{0,1\}$ se conservan las preferencias opuestas y las exigencias de parejas. Los índices locales w de P son al menos $-H$, luego también al menos $-M$ para el parámetro nuevo $M=Y_{23}\ge4H$. La prueba de las dos parejas hermanas vuelve a dar una semilla a lo sumo M y un máximo al menos $4M$ en cada hoja. El número de índices no negativos puestos disminuye estrictamente en cada paso. Es imposible. ∎

## Alcance

La proyección usada arriba preserva las exigencias porque toma una clase completa. Todo destino de una pareja en ella pertenece a ella. Un destino libre en la restricción era libre también en el prefijo original. La consecuencia no permite sustituir el árbol por un orden futuro arbitrario. Dos exigencias distintas en un nodo pueden cumplirse a la vez por un orden que mezcle sus dos hijos. La [caracterización del modelo de tres partes](tres-partes.md) ilustra por qué hay alternativas a un corte uniforme.
