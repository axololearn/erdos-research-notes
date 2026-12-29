# Revisión del producto con familias locales arbitrarias

29 de diciembre de 2026 UTC. Lectura adversarial por IA de [sustituciones](644/sustituciones.md) y los argumentos pertinentes de [preferencias](644/preferencias.md) y [secuencias](644/secuencias.md). No encontré una objeción invalidante. Recomiendo explicitar la finitud del conjunto I si no se hizo ya. Todas las afirmaciones se entienden en el marco de matroides finitos. Sin arbitraje humano ni formalización.

## Proyección de los emparejamientos

Usar un emparejamiento maximal por inclusión es suficiente. Si su unión dejara escapar un miembro local no vacío, éste podría añadirse como un nuevo miembro disjunto. Cada índice tiene al menos una copia. Dos copias diferentes tienen conjuntos disjuntos, dentro de un mismo suelo por construcción y entre suelos por hipótesis. Así un punto que intervenga en una transversal de las uniones elegidas determina una sola copia y ese índice de copia aparece en toda base elegida cuya unión contiene el punto. Los puntos fuera de todos los conjuntos pueden olvidarse. Esto demuestra la propiedad de dos puntos para las bases de copias incluso si se eligen varias con la misma proyección.

El sistema independiente sobre copias es hereditario. Para aumentar uno menor a costa de otro mayor, el axioma en la proyección da un índice nuevo y la copia presente en el mayor lo realiza. Las bases son exactamente las elecciones de una copia por índice de una base original. El cierre preferente se conserva tanto para intercambios entre índices como para cambios internos. Los lazos nunca aparecen en una base ni en una transversal minimal.

Toda transversal minimal T tiene que tomar grupos enteros. Si dejara fuera una copia de un grupo parcialmente tomado, el testigo de minimalidad de una copia tomada podría elegir la omitida en su lugar y sería disjunto de T. No se necesita un orden de preferencia favorable para ese reemplazo, porque se admiten **todas** las elecciones de copias con la proyección dada. Si una base permitida no contuviera un grupo tomado, cualquiera de sus elevaciones evitaría T. Así la unión de los emparejamientos de los índices cuyos grupos se toman corta cada miembro global. Su tamaño es a lo sumo la suma de los pesos de las copias de T. Esto justifica la dirección de (3). Los pesos positivos permiten pasar de transversales minimales a todas las transversales en el mínimo. El coste de un conjunto independiente aceptado sí está acotado por K porque se puede extender a una base, que podría ser una de las no permitidas. Usar sólo el máximo entre las permitidas no queda justificado por esa extensión.

## Selección y cuenta ponderada

El orden sobre todas las copias y los pesos $W,K$ son inmediatos para I finito. Si se entendiera que sólo son finitas las familias permitidas y las bases son conjuntos finitos, se puede restringir el matroide a la unión de las bases permitidas y descartar el resto del suelo antes del algoritmo. Los intercambios internos a la restricción conservan su validez y los dos máximos no aumentan. Para evitar supuestos sobre bases infinitas es más sencillo indicar desde el inicio que I es finito.

En cada tipo de actividad la diferencia entre acumuladores es a lo sumo W después de cada paso porque se incrementa uno mínimo con peso en $[0,W]$. Para una fila activa fija los a acumuladores que la omiten y los d que la aceptan dan dos promedios cuya diferencia es a lo sumo W. La suma sobre los $2^{r-1}$ tipos posibles da (4), válida también en cada prefijo. La elección de máscaras garantiza que ninguna pareja alcanza todas las filas aceptadas, incluso cuando el orden de procesamiento provoca inactividad de alguna fila. La propiedad local implica entonces que alguna fila no contiene ninguna base permitida. Tomar una transversal minimal del complemento de esa fila es posible por finitud. Para cada una de sus copias, la base que toca T sólo en esa copia exhibe el hiperplano anunciado. Si una copia exterior anterior lo evitara, sería ajena a la base testigo y permitiría un intercambio preferente disjunto de T. Las aceptaciones anteriores están en el hiperplano, así la copia de T aumenta el rango y tuvo que ser omitida de forma activa.

Para siete, en las posiciones completas se tiene $4N-3P=12(N/3-P/4)\le12W$. En una posición parcial la línea elegida tiene peso activo a lo sumo un tercio porque las tres líneas por el índice inactivo reparten las demás filas. El coeficiente de dicho peso en el incremento del potencial es $q^{4u}-q^{-3u}\ge0$. Basta por tanto la desigualdad convexa del texto, cuyos extremos dan cero para $u=0$ y
$$
       (28/25)^4+2(25/28)^3-3=-12520119/4287500000<0
$$
para $u=1$. El potencial parcial sólo disminuye o se mantiene. Antes de cualquier incremento la fila está en la línea elegida y su peso a lo sumo $7/3<q^8$, luego sigue estrictamente por debajo de doce unidades. Las cuentas no dependen de que los pasos completos precedan a los parciales. Queda la constante seis en (2).

Incluso se admite $7/3<q^{15/2}$, comprobable al cuadrar. Esto reduce la suma de cuentas normalizadas a menos de $12+4+15/2=47/2$. Además, se puede truncar la cuenta en la última omisión de T en la fila elegida. Hasta ella, el peso aceptado más el de la copia omitida es a lo sumo K, pues el incremento de rango aún es posible en ese paso. Si $k_{\min}=\min_i k_i$, resulta el refuerzo opcional
$$
          \tau(\mathcal H)< 3(K-k_{\min})/4+47W/8 .
$$
Ninguna mejora es necesaria para la afirmación límite.

## Presupuesto y límite

El mínimo de carga máxima es positivo y menor que uno por no vacuidad y por las máscaras complementarias de puntos. Al igualar cargas por superconjuntos se preserva la intersección. Para el ejemplo inferior poner $n=\lceil K/(1-\lambda_r)\rceil-1$. Se tiene $n\ge K$ y $n<K/(1-\lambda_r)$. Si a lo sumo r bases uniformes no tuvieran transversal de dos puntos, se podrían repetir hasta reunir r. Las máscaras de omisión empíricas no serían vacías y se cortarían dos a dos, pues las disjuntas dan dos puntos que cubren todas las filas. Esto fuerza carga al menos $\lambda_r$, en contradicción con $(n-K)/n<\lambda_r$. La transversal de la familia de todas las bases mide $n-K+1$, comprendida entre $c_rK$ y $c_rK+1$. El ejemplo usa $W=1$ y presupuesto exactamente K.

El argumento superior vale tanto para presupuesto exacto como para uno no excedido, si la cota externa de los rangos locales es $h(K)=o(K)$ con $h(K)\ge1$. El máximo es genuino porque la clase no está vacía y los tamaños de transversal son enteros acotados. Dividir por K y encajar con el ejemplo inferior da el límite. Para una sucesión arbitraria dentro de la clase sólo se deduce la cota de límite superior. En particular una base única de K índices con opciones locales únicas tiene transversal uno, y esto no contradice la conclusión.
