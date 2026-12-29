# Revisión de los cortes por oscilación

29 de diciembre de 2026 UTC. Lectura adversarial independiente de IA de [oscilacion.md](711/oscilacion.md). No encontré una objeción invalidante. No hay revisión humana ni formalización.

## Parejas y fronteras

Para un índice dado, dentro de cada fibra de tamaño f hay exactamente $f-1$ parejas consecutivas. Fijado un parámetro en una fibra, puede pertenecer a dos de ellas, pero sólo una podría cruzar hacia un mismo lado una frontera fija. La unicidad no supone que todas las parejas de una fibra sean disjuntas. En el nodo mínimo de longitud W, si hubiera otro hijo entre los dos ocupados, su longitud sería al menos $W/B$. La igualdad de imágenes da $s\le CW/i<W/(2B)$ y excluye ese caso aun si el hijo intermedio no contiene parámetros.

El corte está en un semientero. En caso de empate de distancias sigue cumpliéndose $s\le2a$. Para dos compañeros distintos del lado contrario, la cadena de hijos pegados al corte comienza en el hijo contiguo y termina antes de una posible hoja común porque cada hoja contiene a lo sumo un parámetro. Si su último nodo que contiene a ambos tiene hijo contiguo de longitud m, el primer entero exterior dista $m+1/2$ del corte. Por tanto incluso $m\le a-1/2$ basta cuando uno de los dos ya no está allí. Se valida la cota relajada $2Ba$ para la longitud del nodo. Si el compañero fuera el mismo, no hacen falta nodos adicionales. La separación estricta se debe a $\lfloor2BC\rfloor+1>2BC$ también cuando $2BC$ es entero. El argumento compara índices en el orden numérico, que no necesita ser el orden de la rama.

## Producto en la rama y uso de todas las capas

Dos fronteras de un nodo se separan por un hijo completo como mínimo. Para un descendiente, aun si éste linda con la frontera inicial, una frontera interior del descendiente dista al menos la longitud del primer o último hijo. Así $W'/B\le CW/i+CW'/i'$ implica $W'<2BCW/i<W$. Esto prohíbe dos asignaciones al mismo parámetro en un mismo nodo. Para la última longitud no se pierde el índice final porque $s\ge1$. Multiplicar las razones anteriores conserva las repeticiones de un mismo índice en niveles diferentes.

La elección $i_j=A(2^{j+1}-1)$ da exactamente $2i_j+A$ en el paso sucesivo. Las cotas estrictas de imagen y $A\ge5$ aseguran disjunción de capas aunque $q=n$ o $b_q=0$. El coste $\sum_j j|U_{i_j}|$ es a lo sumo $tM$ y, al trasladarlo en (2), la resta deja $t(t-1)/2$. El paso a logaritmos naturales da margen de una unidad de $\log2$ respecto de (3). Si $N=1$, necesariamente $M=1$ y la hipótesis para todas las capas impone $L\le1$, también compatible con la prueba. Ni la densidad de los parámetros ni su primalidad se usaron. La condición adicional de oscilación sigue siendo imprescindible para este argumento.
