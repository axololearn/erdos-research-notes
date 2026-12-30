# Máximo por cardinal y por suma

30 diciembre UTC. [Bosque](963/bosque.md) §§1–4. Sin objeción a la candidata. Lo refutado es la garantía de bosque para la base de suma máxima elegida tras maximizar el cardinal.

Los signos originales de las variables a y b se pueden reponer antes de leer la coordenada de w y las de $u_{ij}$. Que todos los coeficientes en los b tengan a lo sumo un signo no nulo y sumen cero ya basta. Esto también descarta coincidencias. Los 34 borrados pueden inutilizar 68 filas, pero nunca afectan a las tres restantes. Al sumar sólo las filas intactas, cada intersección de dos se cancela y cada arista de frontera se usa una sola vez. Se mantiene el alfabeto de coeficientes.

La lectura de H módulo tres distingue el signo menos en una representación de $c+sx$. Con el signo opuesto al esperado en x, el resto forzado sobre F excede el máximo de suma o está estrictamente entre el máximo y el siguiente valor posible. La unicidad de $-h$ en $2h,3h$ se ve directamente. El recuento de 19 y 16 y la separación en magnitud de los 35 valores funcionan.

Con un borrado externo a las cuatro x basta dependencia en dimensión $t+1$, con la primera coordenada para forzar cardinal par. Sin ese borrado la dependencia en dimensión t deja el caso impar. Con un solo término la paridad cero en las coordenadas perdidas fuerza la anulación efectiva. Con tres o cinco términos se eligen signos de suma tres porque aún está $3h$. El exceso siete sólo podría ser impar y por tanto trae consigo la x disponible. En ningún caso se usa dos veces una posición del conjunto. Todas las representaciones de colores quedan entre los dos tipos de vértices de subsumas indicados. Invertir la diferencia sólo intercambia las listas, y 35 aristas sobre a lo sumo 32 puntos obligan a ciclo. El paso a racionales respeta las construcciones lineales.

## Reducción opcional

Se pueden usar 35 filas en cada bloque en vez de 71. Si entran al menos 18 colores, elegir 18. Sus sumas de nueve vectores s deben repetirse porque hay $\binom{18}9=48620$ selecciones y las imágenes quedan en $[-9,9]^4$ con suma de coordenadas entre −9 y cero. El número de puntos enteros ahí es 41365, por suma directa o inclusión y exclusión. Restar los dos subconjuntos de igual talla e imagen da la relación sin consumir el bloque. Si entran a lo sumo 17 colores hay a lo sumo 16 borrados, luego 35 filas bastan.

## §5

La ampliación pasa. La perturbación total respecto a $7.5$ en la capa de suma cero es menor que $.01+.25$. Las ponderaciones positivas de filas conservan la anulación por signos en la coordenada de w. Para las potencias de dos el máximo acumulado $2^L-1$ cubre el objetivo. La desigualdad $\log_2(r^2+1)\le 1+r/2$ da $(r+1)\log_2(r^2+1)<r^2$ desde dieciséis. El alfabeto real de cada coordenada de las subsumas ocupa a lo sumo n más uno valores porque los signos se fijan antes. En el caso de daño, $(b+1)L\le e/4+L\le e/2$, estrictamente menos de n al añadir t. No hacen falta reservas en ninguna coordenada dañada. Los casos de e pequeño requieren sólo un resto de módulo a lo sumo $r+4$ tras dar signos a lo sumo $r+2$ términos, lo que cabe en el presupuesto.

Puede bajarse la dimensión a $O(rL^4/\log^2 L)$ para L grande usando $16L$ filas de cada peso $L^j$ para $0\le j\le\lceil\log_L(r^2)\rceil$. Siguen disponibles al menos $8L$ filas de cada peso tras perder menos de $8L$ filas, cantidad suficiente para cifras de base L.

## §6 y P963Forest

En el último nivel los signos son compatibles entre sí y con todos los del inmediatamente anterior, por las aristas de esas cliques y entre ambas. Los pesos contrarios tienen suma estrictamente menor que un peso del último porque $16L=2B<B(B-1)$ desde el rango declarado. La reserva de más de B copias de cada potencia sí cubre todas las cifras hasta $r^2$, incluida la última en caso de potencia exacta. Con sólo $O(L^2)$ aristas por nivel se obtiene el tamaño indicado.

Leí P963Forest. La identidad de combinación usa entradas orientadas, así que la cancelación para dos filas elegidas es exacta. La garantía de reserve de al menos un extremo habilitado por cada coeficiente de arista no nulo basta tras descartar por fuera las entradas nulas de la matriz. independent pide el diámetro sobre todos los pares, sólo aplicable a los bloques completos como indica lean.md. En charge el coeficiente de H interviene con −10 y el de x con 15. fixed recibe el cálculo de coordenadas ya hecho por separado del cálculo de magnitudes enteras, pues la especialización racional por sí sola no separaría coordenadas. El presupuesto estricto recibido como close es el necesario. Los pasos de reserva de §6 y el control del rango siguen fuera. Sin objeción.
