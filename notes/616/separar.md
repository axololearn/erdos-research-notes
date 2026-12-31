# Separación de criterios para la capa de talla 3t

31 de diciembre UTC. [Antecedentes](frontera2.md). Damos una familia para t suficientemente grande cubierta por [capa](capa.md) en la que ninguna subfamilia de transversal mayor que t satisface [medida (2)](medida.md) ni admite el primer paso $m(S_1)\ge t+2$ de [cadena](cadena.md). Así tampoco le sirven el criterio entero de López ni la estrella de excepciones. La familia no es contraejemplo al 616.

## 1. Construcción

Usar M de talla 3t. Para cada punto x de M y cada i entre 1 y 4 marcar dos t-partes que se corten exactamente en x. Pedir que las $24t$ partes marcadas sean distintas y que dos de ellas no emparejadas se corten. Esto se logra sorteando cada pareja independientemente de forma uniforme bajo la condición en x. En dos parejas diferentes cada parte, condicionada a contener su punto indicado, es uniforme. La probabilidad de repetición es exponencialmente pequeña por el número de opciones. La probabilidad de disjunción también lo es, pues al revelar los $t-1$ puntos libres de la segunda parte tiene que evitarse la primera, con probabilidad a lo sumo $(2t/(3t-1))^{t-1}$. Basta la unión de los riesgos.

Asignar a las dos partes marcadas en x,i los tipos distintos $e_i,f_i$ respectivamente. Repartir las restantes entre diez tipos más del modo más equilibrado posible. Usar un punto exterior por cada terna de tipos distintos que no contenga simultáneamente $e_i,f_i$ para ningún i.

Por cada t-parte T tomar una fila con $M\setminus T$ y todos los puntos de ternas que incluyen su tipo. Por cada W de talla $t-1$ en M tomar $M\setminus W$. Completar con puntos privados todos distintos hasta $r=\lfloor16t/3\rfloor+365$, posible porque cada fila tiene a lo sumo $2t+\binom{17}2=2t+136$ puntos antes de completar.

## 2. Condiciones

No hay transversal de t puntos. Si se proponen todos en M se omiten por su fila T. Si hay uno exterior, con $t-1$ dentro en W, sirve la fila de W salvo que se haya elegido uno de sus privados, en cuyo caso sirve cualquier T que prolongue W. Si hay h exteriores con $2\le h\le t$, hay $\binom{2t+h}{h-1}>h$ filas de tipo W que omiten los interiores y cada punto exterior toca a lo sumo una de ellas.

Dos o tres filas se cortan en M, salvo la posibilidad de tres filas cuyas T formen una partición de M. Entonces no hay tipos incompatibles por la elección de las marcas. Los tipos presentes se extienden a tres distintos usando los tipos ordinarios, dando un punto exterior común. Cuatro filas distintas de intersección vacía tienen a lo sumo $8t+544$ incidencias no privadas y cada punto interviene a lo sumo tres veces. Su exceso es a lo sumo $\lfloor(16t+1088)/3\rfloor\le r+2$. Para l filas con $l\ge5$ basta $(l-1)(2t+136)\le(l-3)r+2$ para t grande, verificando primero en cinco. Esto da la condición local.

## 3. Criterios

Todas las filas T son necesarias pues sólo la suya omite T. En la ley uniforme sobre ellas, todo punto de M tiene probabilidad 2/3 y cada otro a lo sumo $3/10+o(1)$ por haber como máximo tres tipos en su etiqueta. Luego para todo peso del cubo, $3z(E)-Z$ en media vale a lo sumo $3t$, excluyendo medida (2).

Para cada x,i las dos filas marcadas correspondientes se cortan en $t+1$ puntos de M y en ninguno fuera de él, por incompatibilidad. Para un primer punto de exclusión en M elegir ese mismo x. Si es un punto exterior, fijar x arbitrario y escoger uno de los cuatro i tal que ese punto no esté en ninguna de las dos filas, posible porque puede tocar a lo sumo tres de los ocho tipos. Queda siempre $m(S_1)=t+1$.
