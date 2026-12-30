# Censo afín de trece puntos y la progresión

30 diciembre UTC. [Siete](963/siete.md), lectura y repetición independiente de [shape.cpp](../experiments/963/shape.cpp), [shape_check.py](../experiments/963/shape_check.py) y [progression.py](../experiments/963/progression.py). Se toman como entradas los resultados externos de ocho puntos y la clasificación afín de siete que invoca la nota.

## Paso a la forma

En la partición por la primera cifra binaria no constante no puede haber ocho en una parte, pues cinco afines de ella se extienden con cualquiera de la otra. En toda relación equilibrada hay un número par de términos no nulos de cada parte por esa cifra y paridad de la suma de coeficientes. Así en el reparto $7+6$ se puede fijar el orden de la parte de siete como $-a-b,-b,-a,0,a,b,a+b$ con $0<a<b$ usando la clasificación. El traslado al centro preserva la propiedad. La reflexión deja simétrica la parte de siete y reduce a lo sumo a tres los negativos del otro lado.

Las tres familias del generador son necesarias. Con cinco de seis y uno del lado de siete queda una igualdad en cuatro de los cinco, precisamente extremos contra interiores. Con tres y tres sólo cabe tomar dos de cada parte y comparar diferencias positivas o dos sumas. Con dos y cuatro o cuatro y dos se enumeran todos los pares de subconjuntos disjuntos de igual talla dos o tres, quitando el duplicado por intercambio. Un par de talla uno exigiría coincidencias, prohibidas. Se pueden omitir las configuraciones con cinco de siete o seis de una parte, pues se busca una relajación suficiente para clasificar las salidas.

## Cono

Los bits 1 a 7 representan los cinco huecos positivos, a y b−a. Los dos bits de extremo respecto a cero pueden perderse porque admitimos coincidencias con el centro provisionalmente. Las desigualdades del ortante en huecos, incluidas las redundantes, dan por sus conjuntos de igualdad las caras en todas las sucesivas secciones. Un corte sólo crea rayos desde el interior relativo de caras bidimensionales, caracterizadas por no contener otro rayo extremo dentro de los soportes combinados. Por unicidad de la cara mínima no se duplican. El corte temprano al probar cláusulas con tantas opciones como la mejor anterior conserva cobertura, pues basta elegir una y todas se revisan después del corte.

Repetí con clang++ -std=c++17 -O2 -fsanitize=undefined. Obtuve los 860, 1284, 2285 y 2597 nodos y 484 hojas. Verifiqué aparte las filas de coordenadas sobre todos los rayos de cada hoja. En 401 con un rayo y 21 con dos hay solape obligado entre orillas. Las 62 restantes tienen un único rayo con datos (−5,−3,−1,1,3,5,2,4), progresión completa.

## Prueba de la progresión

Repetí progression.py. Son 408 quíntuplas. La primera disyunción es imposible, tanto con los primeros parámetros de la unión como con cualquier parámetro exterior pues la intersección de los segundos conjuntos es vacía. Cambiar el signo de todos los segundos parámetros no afecta a la vaciedad. En la segunda basta suprimir las sumas enteras entre 10 y 50, o ninguna, representada por 0. Quedan como primeras coordenadas posibles 9,11,12,13,15, insuficientes para Y. Sin objeción en estos componentes. No incluye el otro programa de intersecciones para 8–11.
