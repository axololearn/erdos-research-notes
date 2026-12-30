# Intervalos y cortes del 470 en Lean

El [módulo P470Band](../../lean/Erdos/P470Band.lean) usa intervalos semiabiertos de longitud t y conjuntos de naturales. Se comprueba desde lean con `lake build Erdos.P470Band`.

* La condición Dense exige el extremo superior s y un elemento de B entre $x+1-g$ y x para cada $0\le x<s$. Adjacent pide un vecino a distancia uno. tile propaga una franja por traslaciones usando Dense. join une dos copias. single y double dan las extensiones de [ocho §1](ocho.md) a partir de la presencia de ambos juegos de copias. single también permite conjuntos de traslación distintos del que proporciona la franja original, como en [cinco §2](cinco.md).
* advance expresa el crecimiento de T en [cinco §1](cinco.md) suponiendo el crecimiento de S. upper y lower comprueban los dos redondeos de §3. Se da como hipótesis la desigualdad de abundancia necesaria y se concluye la cota sobre el último primo, o se obtiene el exceso mínimo en el producto.

Los argumentos sobre divisores concretos, multiplicatividad, persistencia de las hipótesis, exhaustividad del árbol y cálculos en [ocho](../../experiments/470/ocho.py) y [cinco](../../experiments/470/cinco.py) no están formalizados íntegramente. Las notas separan el razonamiento matemático de las salidas reproducibles.

El [módulo P470Cut](../../lean/Erdos/P470Cut.lean) añade al [caso de exceso dos](exceso.md) la cota inferior del producto dada una pareja de congruencias y la coprimalidad, la cota J sobre el déficit positivo y la combinación de desigualdades para los dos últimos primos. La deducción de la coprimalidad y de las congruencias a partir de la suma de divisores permanece en el texto. El árbol completo y su recuento se comprueban en [Python](../../experiments/470/exceso.py).

## Ampliación del 30 de diciembre, salto

En [P470Seed](../../lean/Erdos/P470Seed.lean), Has permite usar o descartar cada entrada de la lista, en orden. Se prueba por traslaciones la descripción exacta de las sumas para la lista de los quince divisores propios de 1155. Se comprueban la equivalencia para los múltiplos de tres al añadir 1155 y la regla de reserva de [salto](salto.md), que evita 1152. No se formalizan aquí la identificación aritmética de la lista, Kneser, las agrupaciones de primos ni el argumento de los niveles superiores.
