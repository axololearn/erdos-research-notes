# Compresión y orientaciones de los intercambios

30 diciembre 2026 UTC. [Fuentes y enunciado](frontera.md). Sea $r\ge3$, $n>3r$, $N=\binom nr$. Numerar los vértices de G de 0 a $n-1$. Una inversión es una arista E, un vértice $y\in E$ y un vértice $x\notin E$ con $x<y$ tales que $E-y+x$ esté ausente. Sea I su número. Sin inversiones se tiene una familia desplazada.

**Criterio.** Si alguna numeración satisface
$$
                         I\le nN/(120r),                    \tag{1}
$$
se cumple la descomposición del 719. Vale también sustituyendo I por el menor conteo D de parejas $(E,x)$ con $x<\min E$ y al menos un fallo $E-y+x$ en dicha arista. Para órdenes $n\le3r$ cabe usar directamente [Martini](https://erdosproblemaday.com/submission/wek5mz) sin hipótesis adicionales.

## 1. Efecto sobre el número de filas

Cada fila se cuenta una sola vez añadiendo su menor elemento a una arista. En consecuencia su número es $\sum_{E\in G}\min E-D$. Numerar las filas por la suma de sus elementos módulo n da en cada residuo un empaquetamiento, pues dos filas que comparten una cara difieren en un solo vértice. Así
$$
 |G|-r\nu\le N S_{r,n}+rD/n,\quad
 S_{r,n}=\mathbb E(1-r\min E/n)_+ ,                        \tag{2}
$$
tomando E uniforme entre los N conjuntos, ya que al sumar $1-r\min E/n$ para las aristas basta retener los valores positivos de toda la población.

Para r fijo la esperanza decrece al crecer n. En efecto, borrar una posición uniforme fuera del conjunto y renumerar deja un r-conjunto uniforme sobre $n-1$ posiciones, por simetría del muestreo condicionado en la posición borrada. Si el mínimo era t, el mínimo nuevo tiene media $t(1-1/(n-r))$. Dividir por $n-1$ da a lo sumo $t/n$, y la convexidad y monotonía decreciente de $(1-ru)_+$ dan la comparación.

Para $r=3$ basta $S_{3,10}=131/240$. Para $r\ge4$ usamos
$$
 S_{r,3r}=1-\tfrac13\left[\tfrac23+
   \tfrac23\tfrac{2r-1}{3r-1}+
   \tfrac23\tfrac{2r-1}{3r-1}\tfrac{2r-2}{3r-2}\right]
       \le S_{4,12}=91/165.
$$
El corchete suma las probabilidades de que el mínimo llegue a 1, 2 y 3, y sus factores crecen o se mantienen con r.

## 2. Densidades de comparación

Para $r=3,4,5$ colorear independientemente con tres colores uniformes y conservar los conjuntos cuyos números de vértices por color estén en la lista respectiva.

| r | ternas | densidad |
|---|---|---|
|3|021, 102, 111, 210|15/27|
|4|103, 112, 121, 130, 211, 310|48/81|
|5|104, 113, 122, 131, 140, 221, 302, 311, 410|145/243|

El numerador suma los coeficientes multinomiales. En cada terna de suma $r+1$, alguna de las formas de restar una unidad de una coordenada positiva deja la lista. [Control de la tabla](../../experiments/719/orden.py). Por tanto estas densidades en esperanza son inferiores o iguales a $T_r(n)/N$.

Para $r\ge6$ usar los colores $0,1,2$. Descartar todos los conjuntos cuya suma de colores módulo tres coincida con un objetivo uniforme global independiente. Entre los que quedan, descartar los monocromos y para cada pareja de colores conservar los conjuntos con exactamente ambos colores sólo si la cantidad del color menor tiene una paridad elegida al azar, uniforme y común para esa pareja. Si una fila tiene los tres colores, sus caras realizan todas las sumas. Si usa dos, al quitar uno u otro color se llega a un monocromo o se producen ambas paridades. Por tanto tampoco aquí sobrevive ninguna fila. La densidad esperada es
$$
 2/3-(2/3)3/3^r-(1/3)3(2^r-2)/3^r=2/3-(2/3)^r.
$$
Es mayor que $91/165+1/120$ desde $r=6$. Para $r=4,5$ la tabla supera asimismo este umbral, y para $r=3$ se tiene $15/27>131/240+1/120$. Queda probado el criterio por (2), incluso con desigualdad estricta.

## 3. Mejora del margen

Como señaló [la lectura independiente](../review-719-orden.md), se puede sustituir 120 en (1) por **29**, también para D. Para $r\ge6$ se tiene $S_{r,n}\le S_{6,18}=37/68$, y
$$
2/3-(2/3)^6-37/68=1723/49572>1/29.
$$
Para $r=4,5$ bastan las comparaciones de §2. Para $r=3$ desde $n=12$ usamos $S_{3,n}\le91/176$ y $5/9-91/176>1/29$. En $n=10,11$ tomar las clases de la tabla con tamaños $(4,3,3)$ y $(4,4,3)$ respectivamente. Se conservan 75 y 102 ternas, dando los márgenes $19/240$ y $157/1815$ frente a $S_{3,n}$.
