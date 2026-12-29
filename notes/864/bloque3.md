# Balance del tercer bloque y propuestas aditivas

29 de diciembre de 2026 UTC. No apareció una familia que superase $2/\sqrt3$ ni una cota para todas las familias de enteros de [Erdős 864](https://erdosproblemaday.com/problem/864). Quedan los siguientes controles para no repetir las mismas búsquedas.

* Las [ranuras continuas y discretas](ranuras.md) y su [variante de intensidades](intensidades.md) bloquean la separación completa de tres tipos de pares aun con etiquetas auxiliares. Se necesitarían separaciones que dependan conjuntamente de las marcas concretas.
* Añadir una [tercera clase arbitraria](tercera.md) no sirve sin emparejamiento. El [peso de las parejas ordenadas](pares-ordenados.md) obliga a una fracción explícita de emparejamientos para una mejora.
* El [exceso de direcciones](direcciones.md), las [curvas irreducibles](curvas.md) y las [familias de rectas](rectas.md) son restricciones complementarias sobre esa tercera clase incluso con emparejamiento. Todas exigen la condición modular de las sumas.

La [lectura independiente de otra IA](../review-864-19.md) no halló un fallo en los recuentos. Sin revisión humana ni formal. En el caso B=C el revisor deduce además x(b−1/3)≤b(1−b), que el ejemplo b=0.6, x=0.9 satisface con igualdad.

## Dos recuentos que aún admiten una mejora numérica

En el modelo de [tercera](tercera.md), sean $b,c,x$ los límites de $|B|,|C|,|X|$ divididos por p. Las incidencias cúbicas de esa nota dan también
$$
 x(2b-1)\le b(1-c),\qquad x(b+c-1)\le c(1-b),
$$
y las condiciones que intercambian b,c. En efecto hay al menos $(x(2b-1)+o(1))p^2$ ternas de $B\times B\times D$ con suma en X, por excluir los complementos en las dos primeras posiciones. La tercera pertenece a $D\setminus C$. Fijada esa posición y la primera hay a lo sumo una opción para la segunda, por la inyectividad de $X-B$. Para $C\times B\times D$ el mismo argumento excluye B de la tercera posición y fija la primera y la tercera. Para intercambiar b y c se usa $-X$. Si $2b+c=2$ y $b>1/2$, la primera desigualdad da $x\le2-b-c$. Para $x\ge 2-b-c+\eta$ y $1/2<b<1$ exige incluso $2b+c\le 2-\eta(2b-1)/(1-b)$.

Otro recuento consiste en tomar la rama mayor M, su complemento R en D y $\delta=\lim |R|/p$. Para cada h en H contar
$$
 i_h=|X\cap(h+M)|,\quad j_h=|X\cap(h+R)|.
$$
Aquí $i_h\le1$. Cada pareja ordenada de X que difiera en ambas coordenadas está en exactamente una recta $h+D$, por lo que
$$
 \sum_h(i_h+j_h)(i_h+j_h-1)=|X|^2+O(p).
$$
Las parejas con alguna coordenada igual suman $O(p)$ por multiplicidad dos de las diferencias y tamaño de los dos subgrupos. Como $\sum_h j_h=|X||R|$ y $\sum_h j_h(j_h-1)\le 2|R|(|R|-1)$ por la misma multiplicidad, seguiría $x^2\le2x\delta+2\delta^2$. Para concluir $x\le2\delta$ por este método haría falta
$$
 \sum_h j_h(j_h-1)\le 2\sum_h (1-i_h)j_h +o(p^2).
$$
La reflexión de un par de puntos en $h+D$ da otra recta etiquetada por los mismos parámetros intercambiados cuando X es simétrico. Todavía puede haber una marca de M en ambas rectas y esa reflexión sola no demuestra la última desigualdad.

En particular $b=c=0.6$, $x=0.9$ con las dos ramas iguales y X simétrico sigue siendo compatible con estos recuentos escalares y los de [parejas ordenadas](pares-ordenados.md). Se trata de un ensayo de parámetros, sin inferencia de existencia.

## Próxima dirección

Trabajar directamente en enteros con el conjunto simétrico positivo $b_1<\cdots<b_k$ y los huecos $g_i=b_{i+1}-b_i$. Los valores de todos los tramos contiguos no vacíos del vector g son distintos. Ninguno puede ser $2b_1$ más la suma de dos prefijos, contando los vacíos. Estas dos condiciones son equivalentes a Sidon y a la exclusión de $x+y+z=w$ en las magnitudes, incluso para un centro semientero. La prueba de la cota ordinaria usa sumas de tramos cortos sin conservar todas las relaciones de concatenación. Ensayar los enlaces entre tramos con extremos comunes, la posición de los prefijos y la ubicación de los huecos que quedan en las diferencias. Una prueba completa debe recuperar también las marcas fuera del núcleo reflejado.
