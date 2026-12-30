# Cuántos colores pueden cubrir casi todos los índices

30 de diciembre de 2026 UTC. Extensión de [reflexiones](reflexiones.md). Se mantiene la propiedad de que cada rectángulo ocupado ve cuatro colores distintos y que la coloración es propia. La matriz es cuadrada de orden $n\ge2$, con e entradas. El número total de colores es libre.

## 1. Resultado

Fijar un entero $a\in[0,n/2]$. Si hay $m\ge1$ colores con al menos $n-a$ entradas cada uno, entonces
$$
   m^2\ll n g(\log n)^2,\qquad g=n+2+4a-2e/n.                          \tag{1}
$$
La constante es absoluta. En particular para $m\ge\epsilon n$ y $a=o(n/\log^2 n)$ resulta $e\le n^2/2-\Omega_\epsilon(n^2/\log^2 n)$. A diferencia de la versión perfecta la separación vale aquí incluso si se permite asignar colores privados al resto de las entradas.

Completar los m emparejamientos seleccionados arbitrariamente a permutaciones. Sólo importan sus posiciones originales al contabilizar los signos de un color. Con la notación de [reflexiones §1](reflexiones.md) se tiene $d_H(S,R_i S)\le ng$ para la distancia de Hamming **total**. En efecto, sean t el tamaño original del color y b el total de entradas ocupadas en el producto de sus filas por sus columnas. En ese producto hay t cambios en posiciones del color, y $t(t-1)-2(b-t)$ cambios por parejas de cruzadas vacías. Sumando el exterior el total es a lo sumo
$$
                 n^2+2t-2b\le n^2+2n-2e+4an.
$$
Además $e\le n^2-t^2+t(t+1)/2$ implica $g\ge 2a+1$. También $m\le2n$. Por tanto si $a>n/1024$ la afirmación ya es inmediata.

## 2. Palabras y número de líneas que cabe perder

Suponer $a\le n/1024$. Tomar
$$
                L=\lfloor m/(4096 g)\rfloor,\qquad h=Lg\le m/4096.
$$
Si $L=0$, se deduce (1) por $m\le 2n$, así que tomar $L>0$. Toda palabra de longitud a lo sumo L transforma S en una matriz que difiere de S en a lo sumo nh entradas en total.

Como en [reflexiones §2](reflexiones.md) construir palabras de derecha a izquierda. Al anteponer una letra pedir que en las posiciones originales de ese color la matriz previa conserve al menos $3n/4$ positivos. Cada letra rechazada pierde más de $n/8$ positivos porque su tamaño es al menos $n-a$. Hay al menos $(m-8h)^L$ palabras. En todo paso la primera letra del trozo restante tiene al menos $3n/4$ negativos en sus posiciones, antes de deshacerla.

Si cualesquiera dos resultados de una familia coinciden salvo en la unión de a lo sumo $n/4$ líneas (filas o columnas, variables con la pareja), la familia contiene a lo sumo $(2h)^L$ de esas palabras. En efecto, fijar en cada rama un representante $B_0$ de la rama. Tras deshacer en paralelo un prefijo común las discrepancias siguen dentro del mismo número de líneas. Éstas tocan como máximo $n/4$ posiciones de un color, así que cada primera letra posible debe tener al menos $n/2$ negativos en sus posiciones en la matriz procedente de $B_0$. El representante reducido difiere de S en a lo sumo nh posiciones y hay como máximo $2h$ posibilidades en el paso. Repetir en cada rama.

## 3. Recuperación salvo pocas líneas

En S, llamar regular a una fila que ve al menos $3m/4$ de los m colores seleccionados, y lo mismo para columnas. En cada orilla hay a lo sumo $4a$ índices irregulares por el total de ausencias. Dos filas regulares tienen distancia al menos $m/2$. En efecto, hay al menos $m/2$ colores presentes en ambas. Cada uno exige una cruzada ausente, lo que da una coordenada de desacuerdo. Una coordenada de desacuerdo sólo puede provenir de la única entrada ocupada en ella entre las dos filas. Lo mismo vale para las columnas.

Para cada palabra obtenida fijar su representación $B(x,y)=(-1)^L S_*(u(x),v(y))$ como en [reflexiones §3](reflexiones.md). Decir que una fila x es buena en esa representación si $u(x)$ es regular en $S_*$ y la fila de B difiere de la de S en a lo sumo $m/16$ lugares. Hay a lo sumo $4a+16nh/m\le n/128$ filas que no son buenas, e igual para las columnas con v.

Tomar dos muestras públicas independientes con reemplazo de $k=\lceil 256(n/m)\log n\rceil$ índices, una en cada orilla. Registrar las imágenes por u de las filas de la muestra y por v de las columnas de la muestra. Para cada fila x comparar S en las k columnas de la muestra con las filas regulares de $(-1)^L S_*$ en las imágenes registradas de esas columnas. Si x es buena, la correcta tiene probabilidad de discrepancia a lo sumo $m/(16n)$, y cada rival al menos $7m/(16n)$, por la separación y la biyectividad de v. Aceptar únicamente si la fracción observada es menor que $m/(4n)$. El mismo procedimiento recupera las columnas buenas con la otra muestra.

Por comparación con una binomial en cada extremo, la probabilidad de cada error es a lo sumo $\exp(-km/(32n))$. En efecto para la cola superior con parámetro $m/(16n)$ usar Markov con $2^X$ sobre el número X de discrepancias. Se obtiene el exponente $(1/16-\log(2)/4)km/n$. Para la inferior con $7m/(16n)$ usar $2^{-X}$ y se obtiene $(\log(2)/4-7/32)km/n$. Por tanto con probabilidad al menos $1-2n^2 n^{-8}\ge1/2$ se recuperan todas las imágenes buenas, sin tener que indicar cuáles son. Se puede usar una salida de fallo cuando no haya candidato único.

Fijar muestras que funcionen en al menos la mitad de las palabras. Dos de esas palabras con idéntico registro tienen las mismas imágenes en todas sus líneas buenas comunes, y sus resultados coinciden salvo en a lo sumo $4n/128$ líneas. El §2 con su condición por parejas da
$$
                        (m-8h)^L/2\le n^{2k}(2h)^L .
$$
Como $(m-8h)/(2h)\ge3$, se sigue $L\ll (n/m)\log^2 n$. Esto demuestra (1).
