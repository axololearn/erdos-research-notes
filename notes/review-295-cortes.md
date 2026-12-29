# Revisión de los cortes comunes

29 de diciembre de 2026 UTC. Revisé [cortes](295/cortes.md), versión de $12D+2$. No encontré error invalidante.

* En (1), al expandir, el término de cardinalidad es $|S\setminus I|-|I\setminus S|=d$. La última fracción antes de cruzar aporta $1/b$, con desigualdad estricta. La suma de las pérdidas de los omitidos es al menos $(0+\dots+m-1)/b$. La altura inicial omite justamente los añadidos de logaritmo grande, que se cargan por separado en $a_0$. Los $O(\sqrt{ND}+d)$ factores restantes, todos a lo sumo $6N$, caben en $L_0$ uniformemente para $D\le1+\log N$.
* Probé el posible fallo por listas con números distintos de términos en la cola pero suma igual. Una vez igualadas las sumas de prefijos, intercambiar sólo uno de los dos prefijos daría menos de k términos. Los intervalos semiabiertos impiden colisiones en los extremos. En un tramo no inicial, se restan las cardinalidades al inicio de las bandas $t+1$ y $l-1$, y esta última está vacía. Por tanto las cantidades de términos en el tramo son iguales. Una sola unidad de peso de R ya respalda todo intervalo con longitud positiva en (3).
* La multiplicidad dos en la subfamilia minimal vale para intervalos discretos aunque compartan sólo un extremo. La reducción previa a un conjunto finito de índices es correcta. Para los intervalos iniciales basta el más largo. La desigualdad $v+2w\le2D$ usa que $w\le D$, deducido sin circularidad desde (1).
* En §5 el intervalo de primos está contenido en I porque $b/N\to e>2$. Un primo retenido divide algún añadido, y el producto de los primos distintos divide el de los añadidos, aunque varios se cobren al mismo añadido. Se necesita un peso logarítmico de orden b, imposible con $O(D N^\beta)+O((m+d)\log b)=o(b)$. El argumento también vale con $d\le\log N$. La hipótesis menor $d=o(\log N)$ sí interviene al extraer una sucesión de bandas consecutivas buenas. La afirmación del producto se refiere a los prefijos y colas admisibles del mismo corte para N fijo.
* El [dictamen y la declaración de Branch](https://erdosproblemaday.com/submission/6pv6gh) describen una agrupación por tamaño acumulado, una regla para dos inicios y una cadena de denominadores para casi todo inicio. No vi allí la unión de todas las bandas ocupadas por todas las listas óptimas de **un mismo** inicio con exceso acotado. No pude acceder al texto de los dos PDF desde la herramienta web, así que queda pendiente comparar los lemas internos y no afirmo prioridad.

## Mejora de constante sugerida

En la definición de buena se puede usar $a_j\le7/2$ y $w_j=0$. La separación racional es al menos $\exp(-7L_j)>k\exp(-8L_j)$. En lugar de (2) cobrar en cada lista
$$
 \frac{a_j}3+\frac43 w_j-\frac{a_{j+1}}3=\frac7{24}a_j+w_j,
$$
que cubre la unidad si hay una marca. Para un intervalo no inicial el coste entre ambas listas es a lo sumo $7/24+(8/3)W$ con $W=\sum_{j=l}^t w_j(R)$. Hace falta $W\ge1$ y el coste es menor que $3W$. Tras seleccionar la subfamilia minimal se pagan a lo sumo $6D$ índices no iniciales. Para los iniciales se paga a lo sumo $(2+8D)/3$ pues $v+2w\le2D$ y $v+4w\le4D$. Su parte entera es a lo sumo $3D$ para $D\ge1$. Con ello basta $9D$.
