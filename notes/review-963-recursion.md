# 963 · Lectura del intervalo con huecos

30 diciembre UTC. En [diámetro](963/diametro.md) §§1–2 no encuentro un fallo. En la consecuencia entiendo minimalidad en d y el resultado de la dimensión anterior para enteros positivos.

El grupo de cinco usa como máximo el desplazamiento en índices $8u-1$, y los desplazamientos de grupos diferentes son incongruentes módulo u. Las sumas de dos índices distintos son $1,2,3,4,5,6,7,8,9,11$. Con cinco elementos toda dependencia ternaria de suma de coeficientes cero equipara uno o dos términos de cada bando tras cancelaciones. El argumento de Kraft sirve con la partición por bloques de bits altos seguida de consulta de los bits bajos de menor a mayor. Las bifurcaciones equivalen exactamente a las valoraciones disponibles en el bloque. Si falta un nivel en la raíz se pierde de la cuenta un índice ya contabilizado en la primera poda o se descuenta una unidad en (2). No hace falta que las dos pérdidas sean disjuntas.

Para $u>1$ las distancias dan la suma geométrica anunciada, porque en un bloque de longitud $2^r$ no hay dos posiciones separadas por un múltiplo de $2^j$ superior a $2^r-2^j$. El promedio de R sirve también para $u=1$ tomando las sumas vacías. En el umbral el término 3 en la suma de los márgenes asegura la desigualdad estricta. Al sustraer b es esencial que la suma de coeficientes se anule, garantizado por la paridad y el control estricto de la distancia. En una relación con algún acompañante, la valoración mínima de los términos desplazados no nulos aparece una sola vez. En §2 los impares nuevos son distintos de los pares y entre sí. Ambos tienen que participar con coeficientes no nulos por paridad y disociación de T. La semisuma domina la semidiferencia absoluta y se deduce (3), también si $u/3$ no es entero.

## Refuerzo del mismo argumento

Sirve $H\le u/2$. Denotar por $H_j$ el número de huecos en la fila j y permitir pivote $j=0,1,2$. Los posibles índices completos con acompañantes en la fila escogida son al menos $g=u-H-H_j$. El gasto R en esa fila suma como máximo $uH_j$. La cantidad $2j+\sum_{i\in J}|i-j|$ es 13 en la fila 1 y 14 en las otras dos. Así los márgenes que han de exceder R suman al menos $g(u+H-H_j+3)$ en la fila 1 y $g(H-H_j+3)$ en las otras, seleccionando los g índices menos favorables.

Si $H_1\le H/2$ basta la fila 1, por $(1-3h/2)(1+h/2)>h/2$ para $0\le h=H/u\le1/2$. En otro caso alguna de las otras dos tiene $H_j<H/4$ y $(1-5h/4)(3h/4)>h/4$ para $0<h\le1/2$. El resto de la demostración no cambia.

## Adenda al refuerzo de 32 filas

El §3 pasa. Las 35 sumas distintas excluyen también coincidencias de parejas por adición de un índice exterior a ambas. Para cualquier opción la negación de la extracción con el coste geométrico $v-1+R_p(s)$ da, si B es cero, $R/v\ge61+2H/v-G+4/v$, suficiente para la fila. Si no hay opción el gasto exigido es cero. No se necesita que los acompañantes elegidos en diferentes ensayos sean disjuntos. La desigualdad estricta con H positivo proviene ya de $\sum_{l=1}^{\log_2 v-1}2^l<v$. Los cocientes de la tabla son $44/15>2$, $75/20>7/2$ y $108/27=4$.

Leí y repetí [tables.cpp](../experiments/963/tables.cpp) en C++20 con optimización. Salieron exactamente 44, 75, 108. La generación tiene $a\le n-7+i$, el mínimo de costes permite descartar sin perder opciones de ganancia positiva y el orden por coste deja el primer mínimo compatible. La generación de máscaras usa un entero sin signo de 64 bits y se sale del intervalo antes de desbordarlo. El corte de suma es legítimo al ser todos los términos no negativos. Esto cubre las instancias de §3.

Si $H\ge 4v$ se admiten 36 filas y $t=69$ para todas las columnas, $t=70$ al menos cuando $s\le v/2$. Con $b=6$ y $c=14$ el programa da 87 y 90 respectivamente. Su media dividida por 21 es $59/14$, así que también funciona hasta $H\le59v/14$.
