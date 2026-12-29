# Bases con restricciones de coste y transversales en un orden fijo

29 de diciembre de 2026 UTC. Resultado parcial para la segunda pregunta de [Erdős 644](https://erdosproblemaday.com/problem/644). Extensión del método de [bases de matroides de Plasma AI](https://erdosproblems.ai/wiki/research/erdos_644/matroid_base_families) mediante las [secuencias que alcanzan transversales nuevas](secuencias.md). Las familias restringidas aquí no tienen por qué ser familias de todas las bases de un matroide. Los conjuntos base y los sistemas son finitos.

## Una desigualdad para un matroide auxiliar cualquiera

Fijar $r\ge3$. Sea $\lambda_r$ la menor de las cargas máximas de las coordenadas de $[r]$ entre distribuciones sobre una colección dos a dos intersectante de subconjuntos no vacíos de $[r]$. La carga de i es la probabilidad de que el subconjunto contenga i. Como en el trabajo citado, poner $c_r=\lambda_r/(1-\lambda_r)$. Se tiene $0<\lambda_r<1$ por no vacuidad y por el ejemplo de los complementos de los puntos de $[r]$. El mínimo se alcanza con una distribución racional, pues hay un número finito de programas lineales racionales acotados. Podemos aumentar las cargas añadiendo índices a algunas máscaras de un multiconjunto, sin perder la intersección. Tomar así m máscaras de omisión, contando repeticiones, con exactamente a omisiones y $d=m-a$ permisos por fila, donde $a/m=\lambda_r$. Fijarlas una vez para cada r.

Sea H cualquier familia no vacía de conjuntos no vacíos de V tal que toda selección de a lo sumo r miembros tiene transversal de tamaño a lo sumo dos. Sea M **cualquier** matroide de rango $s\ge1$ sobre V y fijar un orden lineal $<$. Para cada transversal minimal T de H contar
$$
   b(T)=\left|\{v\in T:v\in\operatorname{cl}_M(\{u\notin T:u<v\})\}\right|.
$$
Es decir, se cuenta un punto de T si pertenece al cierre de los puntos anteriores exteriores a T. Entonces existe una transversal minimal T con
$$
             |T|-b(T)\ \le\ c_r(s-1)+2^{r-1}a.                      \tag{1}
$$
Para $r=7$ el segundo miembro puede sustituirse por
$$
                    \left\lfloor 3s/4\right\rfloor+4.             \tag{2}
$$

**Prueba.** Recorrer V en orden, con r conjuntos aceptados inicialmente vacíos. Declarar una fila activa en v si añadirlo aumenta el rango de su conjunto aceptado. Elegir una máscara de omisión de entre las m y aceptar v exactamente en las filas activas no omitidas. Para cada conjunto de filas activas distinto usar una cuenta cíclica independiente en el mismo catálogo de m máscaras. Así, si en un prefijo una fila tiene P aceptaciones y N omisiones activas,
$$
                        N\le (a/d)P+2^{r-1}a.
$$
En efecto, para cada uno de los $2^{r-1}$ conjuntos posibles de filas activas que la contienen, los ciclos completos tienen la proporción exacta y el resto aporta como máximo a omisiones.

Dos puntos no pueden alcanzar las r filas aceptadas, porque hay una posición común en sus máscaras de omisión. Si todas las filas contuvieran un miembro de H, los r miembros escogidos, con eventuales repeticiones, contradirían la propiedad local. Fijar una fila final sin miembro de H. Su complemento contiene una transversal minimal T. Cada $v\in T$ que no contribuye a $b(T)$ aumenta el rango respecto a todos los puntos anteriores exteriores a T y por ello también respecto al subconjunto aceptado en esa fila antes de procesarlo. Todos esos puntos fueron omitidos en pasos activos. Si no hay ninguno la conclusión es inmediata. En caso contrario, al procesar el último de ellos hubo a lo sumo $s-1$ aceptaciones, pues cada una aumentó el rango y aún era posible aumentarlo en ese último paso. Esto da (1). Para siete, usar en vez de los ciclos por conjunto activo la regla intercalada de [las dos cuentas](secuencias.md#cuando-los-pasos-completos-y-parciales-se-pueden-intercalar), que garantiza $4N-3P\le19$ en cada prefijo. La misma evaluación y el redondeo dan (2). $\square$

La conclusión admite otras aplicaciones si se obtiene una cota para $b(T)$, incluso si H no consta de bases de M. Es suficiente que todas las transversales minimales tengan a lo sumo h puntos contados para añadir h al límite superior de $\tau(H)$ en (1) o (2).

## Familias cerradas bajo intercambios preferentes

Sea ahora M de rango k y sea H una subfamilia no vacía de sus bases. Imponer sólo la regla siguiente para el orden elegido. Si $E\in H$, $v\in E$, $u\notin E$, $u<v$ y $E-v+u$ es una base, entonces esa base pertenece a H. No se pide que las propias bases permitidas satisfagan el axioma de intercambio de matroides.

Para toda transversal minimal T y $v\in T$, elegir una base permitida E que corte T sólo en v, posible por minimalidad. El hiperplano $\operatorname{cl}_M(E\setminus\{v\})$ no contiene a v. Si algún punto anterior exterior a T estuviese fuera de ese hiperplano, sustituir v por tal punto daría otra base de H disjunta de T. Por tanto todos los puntos anteriores exteriores a T están en ese hiperplano, de modo que $b(T)=0$.

Entre las aplicaciones están las bases de coste total acotado por un presupuesto, ordenando los elementos por coste creciente con desempate arbitrario. También se permiten sumas directas de matroides, con costes dentro de cada componente y una condición conjunta arbitraria sobre el vector de costes que se preserve al bajar cualquiera de sus coordenadas. Basta elegir un orden que respete los órdenes internos. Un intercambio de un solo elemento entre componentes distintas nunca es una base de la suma directa. El argumento vale igualmente con una cota h para el número de puntos de T sin la propiedad de intercambio usada en la demostración.

**Corolario.** Para todo r fijo, el máximo de $\tau$ en la clase descrita, satisfaciendo la propiedad local de r filas y cerrada bajo esos intercambios, es
$$
                           c_r k+O_r(1).
$$
En particular se obtiene el límite $3/4$ para siete dentro de esta clase, por el valor $\lambda_7=3/7$ del trabajo citado. También se ve directamente. Si el soporte contiene una máscara de tamaño uno o dos, la carga total sobre sus coordenadas es al menos uno y alguna carga es al menos $1/2$. En otro caso las siete cargas suman al menos tres. Las líneas uniformes de Fano alcanzan $3/7$. Para comprobar la cota inferior general basta la familia de todos los conjuntos de tamaño k de un suelo de tamaño $n=\lceil k/(1-\lambda_r)\rceil-1$. Su transversal mínima tiene tamaño $n-k+1$. De haber r conjuntos sin transversal de dos puntos, asignar a cada punto el conjunto de filas en que se omite. Todas esas máscaras son no vacías e intersectan dos a dos, pues una pareja con máscaras disjuntas sería transversal. La distribución empírica da carga $(n-k)/n<\lambda_r$ en cada fila, imposible. La familia es la de todas las bases del matroide uniforme. Para la convención de exactamente r miembros se añade el caso trivial $\tau\le r-1$ si hay menos de r.

## Un ejemplo con muchas opciones que no se intercambian

Sean $m\ge1$ y $L\ge3m+1$. Elegir todos los conjuntos de $4m$ puntos de un núcleo de tamaño $7m-1$. Adjuntar a cada uno exactamente un punto de cada una de las listas disjuntas y exteriores $a_1,\ldots,a_L$ y $b_1,\ldots,b_L$. Se permiten precisamente las parejas $a_i,b_j$ con $i\le j$. Es una condición de presupuesto para una suma directa, con costes i y $L-j$ y presupuesto L, y con coste cero en el núcleo.

El núcleo ya asegura la propiedad de siete. Su transversal mínima es $3m$. Menos de $3m$ puntos dejan libres tanto un conjunto del núcleo como alguna pareja diagonal. Por tanto la nueva transversal mínima vale $3m$ con rango $4m+2$. Hay una cara de codimensión uno con extensión única, al tomar el conjunto del núcleo y $a_L$. Los dos miembros con núcleo común y parejas $a_1,b_1$ y $a_L,b_L$ contradicen el axioma de intercambio al retirar $a_1$ del primero. Además el parámetro g sin orden de [la primera nota](secuencias.md) es al menos L. Usar $a_L,a_{L-1},\ldots,a_1$ con las transversales minimales
$$
                      \{a_1,\ldots,a_i\}\cup\{b_{i+1},\ldots,b_L\}.
$$
Son minimales porque cada elemento seleccionado es el único punto que corta la pareja diagonal de su índice, y cada pareja permitida las encuentra. Así L puede crecer sin relación con k. Este ejemplo ilustra la separación de parámetros. Su cota de transversal se obtiene también del núcleo.

## Límite de la reducción

En (1) hay que elegir el mismo matroide y el mismo orden antes de conocer T. Para una subfamilia arbitraria de bases, un intercambio que genere una base podría salir de H. No se ha mostrado que siempre se puedan limitar las cantidades $b(T)$ en una familia de rango k, ni que una familia extremal se pueda modificar para satisfacer este criterio.
