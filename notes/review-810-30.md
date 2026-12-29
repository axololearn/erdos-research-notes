# Revisión 30 de Erdős 810

29 de diciembre de 2026 UTC. Revisión del recorrido de [blocks.cpp](../experiments/810/blocks.cpp) y su uso de [signed.cpp](../experiments/810/signed.cpp) para grado 28 y orden 56 por lado. No detecto poda inválida ni excepción que falte en ese grado. Utilicé las deducciones de [gemelos](810/gemelos.md), [ocho](810/ocho.md) y [las restricciones sobre las permutaciones relativas](review-810-25.md). Son afirmaciones matemáticas previas al control finito.

## Particiones y forma de los bloques

Si todas las relativas son involuciones, el argumento de anticonmutación descarta el grado 28. Elegir por tanto una relativa con algún ciclo más largo y normalizar los dos colores a I y Q. Se tiene $S=H-I$ antisimétrica, $S^2=-27I$, y para la parte $R=S-(Q-I)(Q+I)^{-1}$ se cumple $QRQ=R$. La normalización de los signos del ciclo de longitud l a todos positivos salvo el retorno $(-1)^{l+1}$ es una conjugación diagonal de signos, pues se propagan los signos por las primeras $l-1$ posiciones. El límite espectral da
$$
 l < \frac{\pi}{2\arctan(1/\sqrt{27})}
     =\frac{\pi}{2\arcsin(1/\sqrt{28})}
     <\frac{11\sqrt{28}}7 .
$$
Por ello la cota entera del código conserva todos los casos posibles. Las longitudes coinciden en valoración binaria y se dan en parejas. Para suma 14 de las medias multiplicidades las únicas listas decrecientes tras excluir las involuciones son $(7,7)$, $(6,6,2)$, $(6,2,2,2,2)$ y $(5,3,3,3)$. El filtro de múltiplo de cuatro en el número de ciclos cuando son impares es automático porque 14 es par. No se afirma exhaustividad de la modalidad con argumentos adicionales, que sólo ensaya una lista concreta.

En un ciclo Q de longitud l se cumple $(-Q)^l=-I$, por lo que $(Q+I)^{-1}=\frac12\sum_{j=0}^{l-1}(-Q)^j$. Así $(Q-I)(Q+I)^{-1}=\sum_{j=1}^{l-1}(-1)^{j+1}Q^j$, con signos alternantes arriba de la diagonal y los opuestos abajo, como en work. El bloque diagonal de R se anula porque $QRQ=R$ implica constancia en las antidiagonales interiores y por tanto simetría, mientras R es antisimétrica.

Entre ciclos de tamaños l y m, las entradas vienen de una secuencia en la suma de índices, con períodos enteros l y m y multiplicadores $(-1)^{l+1}$ y $(-1)^{m+1}$. Para $g=\gcd(l,m)$ se obtiene período g con signo positivo si g es impar, y negativo si g es par. En efecto si ambos son pares, ambos cocientes por g son impares y toda combinación de Bézout para g usa coeficientes de suma impar. El resto de la secuencia se recupera de los primeros g signos como en getbit. La parte racional de Q se anula en estos bloques, así las entradas son signos. El bloque opuesto es menos la transpuesta.

## Simetrías y recorrido

Para un bloque j distinto del primero, conjugar simultáneamente por una potencia de su ciclo Q en ese bloque y la identidad en el resto conserva la normalización de Q y de I. En el bloque de la primera fila de bloques eso realiza una rotación de la secuencia, incluida la inversión de signo al rebasar un período par. Se admite también el negativo en el bloque de conjugación. Estas acciones se pueden elegir independientemente para cada j. Las demás entradas se transforman de forma admisible porque se conservan las ecuaciones matriciales. Por tanto initial puede conservar sólo el menor representante de las rotaciones y negaciones. Los bloques de igual longitud distintos del primero se permutan todavía entre sí, de modo que se pueden ordenar esos representantes.

La poda parcial antes de completar la primera fila de un ciclo sólo cuenta discrepancias ya fijadas en las primeras columnas. No se puede disminuir su número y a lo sumo se pueden añadir tantas como posiciones restantes. En la comparación interna del ciclo se leen los bloques anteriores y el diagonal directamente y los posteriores a través de sus secuencias elegidas. Al fijar una fila completa de bloques se vuelven a comprobar todas las distancias binarias requeridas, incluidas las interiores. Los cambios de una rama a otra no reutilizan datos variables como si estuvieran fijados porque los prefijos leídos pertenecen a bloques anteriores o al diagonal. Las máscaras de 64 bits son suficientes y no hay desplazamientos de 64 en el grado examinado.

En assign, fijar la columna j en una fila r obliga a cada otra fila u a elegir columna donde el producto de los signos de r y u sea opuesto al de j. Esto excluye también la repetición de j. Ésta es la condición de dos cruzadas para el posible nuevo color. Se prueban todas las columnas disponibles para la fila de mínimo dominio. Cada selección completa es una permutación fuera de la diagonal. No se exige que los colores encontrados incluyan Q, lo que sólo puede ampliar las soluciones admitidas. En todas las hojas el número de opciones para nuevos colores es menor que 27, de modo que no llega a utilizarse el algoritmo de cobertura exacta.

## Reproducción

Compilé con C++17 y optimización tres y ejecuté el programa con el único argumento 28. También reescribí el recorrido en Python usando matrices explícitas de signos, distancias por productos escalares, generación de representantes por órbitas y candidatos por comparación directa de los productos de cuatro entradas. El recuento independiente da la misma tabla.

| Longitudes | Matrices | Una opción adicional | Ocho opciones adicionales |
|---|---:|---:|---:|
| Cuatro sietes | 28 | 14 | 14 |
| Cuatro seises y dos doses | 48 | 0 | 48 |
| Dos seises y ocho doses | 0 | 0 | 0 |
| Dos cincos y seis treses | 0 | 0 | 0 |

Las dos últimas anulaciones también se ven sin programa. Para dos cincos y seis treses, las primeras dos filas del primer ciclo coinciden en las 18 columnas de los ciclos de tres, porque los bloques cruzados son constantes. Para dos seises y ocho doses, las filas cero y dos del primer ciclo son opuestas en las 16 columnas de los ciclos de dos por el antiperíodo dos. Ninguna pareja puede quedar ortogonal. Las cuentas de matrices se entienden para las normalizaciones indicadas, sin identificarlas con cantidades de clases de isomorfismo.

El [control independiente](../experiments/810/recheck28.py) se ejecuta desde la raíz con

    python3 -I -B experiments/810/recheck28.py

La lista de cuatro casos se fija después de la enumeración teórica anterior. El programa comprueba que la distribución de las hojas por número de opciones coincide con la tabla.

## Cotejo del manuscrito

Releí [ciclos](810/ciclos.md) para el grado 28 y comparé su tabla con [la salida](../experiments/810/blocks28.txt). Coinciden las cuatro listas y los recuentos de opciones. La normalización de K y su signo en la ecuación con Q se obtienen efectivamente por conjugación. La anulación del bloque diagonal de R descrita allí también resulta de la simplicidad de cada espacio propio del ciclo y la alternancia en él. El límite $49h^2<121d$ tiene el sentido correcto, como muestra el cálculo de este dictamen. Las rotaciones de la primera fila de bloques y las negaciones se pueden imponer antes de ordenar los ciclos iguales. Para esta prueba se compila sin PREFIX_CHECK. El añadido de grado 32 con esa macro no forma parte del alcance de mi control.
