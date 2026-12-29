# Búsqueda independiente para la coloración perfecta de grado seis y orden doce

29 de diciembre de 2026 UTC. Revisión computacional por IA. Realicé la búsqueda desde el enunciado de la variante de [coloraciones perfectas](810/perfectas.md), sin leer el código de la primera búsqueda. El [programa independiente](../experiments/810/independent12.cpp) concluye que **no hay ejemplo con grado seis y doce vértices por lado**. La comprobación es finita, sin formalización ni revisión humana. No se ensaya aquí el orden trece.

## Reducción y enumeración de soportes

Sea A la matriz binaria del grafo. Un color es un emparejamiento perfecto y mediante una permutación de filas puede ocupar la diagonal. Entre dos índices distintos i,j no pueden estar presentes las dos entradas cruzadas por el rectángulo que formarían con las diagonales. Como hay cinco entradas no diagonales por fila y por columna, cada índice tiene cinco vecinos de salida y cinco de entrada, disjuntos. El único índice restante es su pareja sin ninguna dirección presente. Esto da un emparejamiento perfecto de huecos, al que se le puede asignar por permutación simultánea las parejas $(0,1),(2,3),\ldots,(10,11)$.

En cualquier par de filas, los colores de sus entradas en las columnas comunes son todos distintos. Repetir uno en columnas diferentes produciría un rectángulo con ese color en dos esquinas. Repetirlo en la misma columna o dentro de una fila violaría la propiedad de coloración propia. Hay por tanto a lo sumo tres columnas comunes. En una pareja de huecos ninguna de las diagonales pertenece a esas columnas comunes, por lo que sólo se dispone de cinco colores y hay a lo sumo dos columnas comunes. El mismo argumento vale al transponer.

El programa recorre las filas r en orden. Cada máscara tiene seis bits, incluye r y no incluye su pareja $r\mathbin{\mathrm{xor}}1$. Hay a lo sumo $\binom{10}5=252$ máscaras antes de fijar entradas por filas anteriores, caben en las 256 posiciones del último índice de choices. En toda posición contra una fila anterior no emparejada se usa el complemento de la dirección ya fijada, y se dejan libres las direcciones hacia índices posteriores no emparejados. La columna r queda completamente determinada al mismo tiempo, pues fuera de r y su pareja es el complemento de la fila, en r hay uno y en su pareja hay cero. Esto permite comprobar las dos condiciones de intersecciones por cada índice anterior. Las filas ya fijadas y sus columnas no cambian.

Por defecto se eliminan algunas copias simétricas. Sólo importan las parejas que todavía no tienen ninguna fila propia fijada. Los vértices de cada pareja con prefijos iguales en las filas viejas se pueden intercambiar para dejar el par de bits nuevos en orden no decreciente. Después, entre parejas futuras consecutivas con los mismos dos prefijos ordenados, se pueden permutar las parejas completas para ordenar los nuevos pares de bits según su valor binario, asignando peso uno al índice menor y dos al mayor. Ambas permutaciones preservan las filas previas, la fila actual como índice, el emparejamiento y la diagonal. No se presupone unicidad de representante. Se puede eliminar toda esta poda con la opción ALL_LABELS.

## Búsqueda de los demás colores

Para una matriz completa se buscan cinco permutaciones disjuntas en el soporte fuera de la diagonal. Al elegir $(r,j)$ en un nuevo color, se borra la columna j en las filas pendientes de ese color. En cada fila a que contiene j en el soporte original, se prohíben además todas las columnas de la fila r del soporte original. En efecto, en una columna k distinta de j el par elegido generaría un rectángulo precisamente si existen $(a,j)$ y $(r,k)$. Los dos cruces deben mirarse aun si ya se usaron en otros colores, de ahí que se use el soporte original para esa prueba. Se elige la fila pendiente de menos opciones y se recorren todos sus valores restantes, sin descartar opciones entre colores diferentes. Al completar un color sólo se borran de manera permanente sus doce celdas del soporte pendiente. La ordenación opcional de colores exige que en la fila cero se use la columna restante más pequeña en el nuevo color, lo que es lícito porque los colores aún por hallar son intercambiables. La opción FREE_COLOURS elimina esta ordenación.

Una solución perfecta aparecería como una rama completa de cinco permutaciones. La búsqueda comprueba, en particular, que ni siquiera se alcanza una tercera permutación después de la diagonal en los soportes admitidos.

## Reproducción

Con SHA-256 del fuente 2105f6ad5e9273c0cc0793f3da404b76771e8712ecf624c1e5ab17f84d6334ca, ejecutar desde la raíz del proyecto

    c++ -O3 -std=c++17 -DALL_LABELS -DFREE_COLOURS experiments/810/independent12.cpp -o /tmp/i12all
    /tmp/i12all

Dio EXHAUSTED. Los números de prefijos con cero a doce filas son, por orden,

    1 252 31752 771120 11082960 20930400 23996160 5265792 1065600 119040 49152 41472 33792

Las cantidades de estados tras completar de cero a cinco colores adicionales, contando el soporte y la lista ordenada de permutaciones, son

    33792 23040 23040 0 0 0

Sin ninguna de las dos opciones, la versión con ambas reducciones de simetría da

    20 4 1 0 0 0

También ensayé WEAK y FREE_COLOURS juntas, permitiendo tres intersecciones en todos los pares, incluso en las parejas sin arcos, y dejando activa la reducción por prefijos. La cuenta ampliada fue

    34 40 14 0 0 0

Estas últimas dos comprobaciones no son necesarias para la exhaustividad de la primera.
