# Un ápice sobre árboles arbitrarios

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). En el marco de [rayos](rayos.md) quitamos la condición de paridad y permitimos todas las formas de árbol y todas las elecciones de marcas, a cambio de un exponente mayor. El total de registros de distancias positivas sobre árboles de n aristas es a lo sumo
$$
                           2^{.615 n+o(n)}.
$$
En particular se acota el número de espectros de ciclos de grafos de $n+2$ vértices con un ápice cuyo borrado deja un bosque. Para varias componentes se usa §5.

## 1. Transmisión de las excepciones

En los sitios enteros $x\in[0,d]$, con $d\le n$, sean $g_x$ alturas naturales con $\sum_x g_x\le n$. Para cada altura realmente usada $0\le g\le g_x$ se registran $s=x-g$ y $t=x+g$. Si $E$ es un conjunto de $o(n)$ posiciones t, entonces hay sólo $o(n)$ valores distintos de s procedentes de alturas emparejadas con un t en E. Lo mismo intercambiando ambos papeles.

En efecto, fijar $\epsilon>0$. Tomar los intervalos enteros $I_x=[x-g_x,x+g_x]$ con $|E\cap I_x|>\epsilon|I_x|$. Su unión tiene tamaño a lo sumo $3|E|/\epsilon$. Basta elegirlos por longitud no creciente descartando todo intervalo que toque a uno elegido. Los descartados quedan cubiertos al triplicar los elegidos alrededor del centro y éstos eran disjuntos. En cada sitio restante se usan a lo sumo $\epsilon |I_x|$ valores s de interés por inyectividad en g. La suma de las longitudes discretas es a lo sumo $3n+1$. Enviar $\epsilon$ a cero. No se afirma que el número de marcas afectadas sea sublineal.

## 2. Contenedores para todas las paridades

Usar las definiciones y la descomposición de [rayos §§2–3](rayos.md), con diámetro d, escala H y rayos conservados de longitud total R. Quedan $q=n-d-R$ aristas omitidas. Los parámetros, la estructura conservada y las distancias de tamaño a lo sumo $2H$ se guardan con $o(n)$ bits. Las listas por camino recuperan las distancias mayores, a coste adicional $o(n)$ por la separación en intervalos de centros.

Aplicar [rayos §4](rayos.md) con **todas** las posiciones y distancias, sin restricción de paridad. Sigue habiendo $O(n)$ vértices y codegrado a lo sumo uno. Fijar uno de los $2^{o(n)}$ contenedores. Las distancias fuera de su soporte de ausencias forman un conjunto F de tamaño j, todas presentes. Se obtienen tres presupuestos de bits, cada uno con error $o(n)$. Por lectura de la salida ya se tiene
$$
                               d-j .                                      \tag{1}
$$

Para las otras lecturas elegir el primer h mayor que $2H$ fuera de F con a lo sumo $n^{7/8}$ parejas admitidas en todos los caminos. Si no existe la salida ya cuesta $o(n)$ porque sólo hay $O(n^{7/8})$ distancias excepcionales. En otro caso las distancias hasta h se pagan igualmente con $o(n)$ bits. Para registrar las mayores que h, las listas restringidas de **todos los rayos salvo el diámetro** cuestan a lo sumo $R+o(n)$. En efecto, como en [rayos §5](rayos.md), en cada rayo de longitud L bastan todas las t y las s con $s\le L-h$. Trasladadas las segundas por h ambas caben en $[0,L]$, y las coincidencias en total son a lo sumo $n^{7/8}$. La reconstrucción de las distancias mayores no requiere conocer las s excluidas. En el diámetro guardaremos ambas listas completas.

## 3. Pago del diámetro

Sean U,V los soportes en el diámetro para s y t. Entre sus parejas con $t-s>2H$ hay $O(n^{7/4})$ con diferencia fuera de F por el contenedor. Eliminar de U,V cada posición que intervenga en más de $n^{7/8}$ de esas parejas, quedando $U',V'$. Son $o(n)$ eliminaciones. Para las marcas proyectadas al diámetro que pierdan alguna coordenada, guardar ambas listas de coordenadas aparte con $o(n)$ bits por §1 y la cota binomial. En efecto $g_x$ puede ser la altura máxima en los ramales omitidos del sitio x y $\sum g_x\le q$.

Las marcas restantes tienen $s\le t$, por tanto todas las s necesarias están en $U'\cap[0,\max V']$ y todas las t en $V'\cap[\min U',d]$. Si alguno es vacío no quedan estas marcas. El primer soporte restringido tiene tamaño a lo sumo $j+2H+1+n^{7/8}$ por restar cada posición de $\max V'$. Cada resta mayor que $2H$ está en F o es una excepción incidente en ese máximo. El mismo argumento vale con $\min U'$ para el segundo. Esto da el presupuesto
$$
                               R+2j .                                     \tag{2}
$$

Hay otra forma de registrar las marcas del diámetro, propuesta de forma independiente por ambos revisores. Tras separar las proyecciones de excepción como antes, guardar las marcas restantes de altura cero en el primer soporte restringido. Para cada sitio x indicar el subconjunto de alturas **positivas** restantes, ignorando multiplicidades. Con máximo g positivo hay $2^{g-1}$ opciones. La suma de esos máximos no supera q. Para cada g, la clave $s=x-g$ del máximo ha de estar en el primer soporte restringido. Hay a lo sumo $m=j+2H+1+n^{7/8}$ claves posibles, y cada pareja $(s,g)$ recupera x. Permitir claves de máximos distintos incluso para un mismo sitio sólo aumenta la cuenta. Así para $0<z<1/2$ hay a lo sumo
$$
 z^{-q}\prod_{g\ge1}(1+2^{g-1}z^g)^m
 \le z^{-q}\exp\left(\frac{mz}{1-2z}\right)
$$
opciones, suficientes para recuperar todas las proyecciones restantes por intervalos en el diámetro. Con $z=1/8$ y $1/(6\ln2)<.241$ se obtiene
$$
                     R+1.241 j+3q.                                      \tag{3}
$$

## 4. Combinación

Si $q\ge.0775 n$, tomar dos veces (1) más (2) y dividir por tres. Cuesta $(2d+R)/3\le 2(n-q)/3\le.615n$. Si $q<.0775n$, sumar (3) y 1.241 veces (1) y dividir por 2.241. Se paga a lo sumo
$$
 \frac{1.241n+1.759q}{2.241}<.615n.
$$
La suma sobre contenedores y datos auxiliares sólo añade $o(n)$.

## 5. Bosques

En un bosque de $n+1$ vértices, las distancias se toman sólo entre marcas de la misma componente. Para las componentes de tamaño a lo sumo $\sqrt n$ basta guardar su unión de distancias con $O(\sqrt n)$ bits. Hay $O(\sqrt n)$ componentes grandes y sus tamaños se guardan con $o(n)$ bits. Aplicar la cota a cada una y sumar los errores, que son uniformemente sublineales por crecer el mínimo tamaño. La unión determina exactamente el registro del bosque y las longitudes de ciclos al añadir un ápice son las distancias más dos. El argumento no da el exponente $1/2$ sin restricciones adicionales.
