# El número mínimo de predecesores crece exactamente como tres veces la altura

29 de diciembre de 2026 UTC. Refuerzo de [prefijos anidados](anidados.md) para [Erdős 195](https://erdosproblemaday.com/problem/195). La variante emplea módulo nueve. Ahora se pueden poner todos los puntos forzados inmediatamente después del prefijo antes de tomar una cola auxiliar.

Tomar $x_0=0$ y $x_{i+1}=x_i+9^i$. Poner $a_i=3x_i-2x_{i+1}$, $b_i=2x_i-x_{i+1}$ y
$$
 P_n=(a_0,b_0,\ldots,a_{n-1},b_{n-1}),\qquad
 Q_n=P_n\,(x_n,x_{n-1},\ldots,x_0).
$$
En el espacio de órdenes lineales de todos los enteros sin cuaternas en orden, llamar $K_n$ al cerrado de los que comienzan con $P_n$.

**Teorema.** En $K_n$ el menor número de predecesores de cero es exactamente $3n$. Hay un mismo orden auxiliar T tal que $P_n$ seguido del resto en T y $Q_n$ seguido del resto en T son admisibles para todo n. La intersección de los $K_n$ es no vacía, y en ella cero tiene infinitos predecesores que incluyen la cadena descendente $(x_i)$.

La cota inferior y la propiedad de la intersección siguen como en [anidados](anidados.md). Para la igualdad es importante justificar que se puede poner $Q_n$ entero en primer lugar aun cuando contenga algunas ternas aritméticas en orden.

## Prueba de la extensión

Usar en el nivel i la clase de $x_i$ módulo $9^i$. Si $v=x_i+9^i z$, su dígito es $z+2$ módulo nueve. Las anclas del nivel tienen dígitos 0 y 1, el valor $x_i$ tiene dígito 2 y todos los términos de niveles posteriores tienen dígito 3. La clase 3 continúa al siguiente nivel. En las otras clases se usa un orden binario sin ternas. Para comparar clases distintas en T usar
$$
                        B=(3,2,7,0,5,6,8,1,4).
$$
Como en el caso del siete, T es lineal. En cada clase terminal puede quedar a lo sumo una etiqueta del prefijo incluso para $Q_n$. Las anclas y los $x_i$ son todos distintos por el primer dígito que los distingue.

En el primer nivel donde se separa una posible progresión, los dígitos forman una progresión de paso no nulo módulo nueve. Las parejas consecutivas se separan siempre, incluso cuando el paso tiene orden tres y coinciden los dos extremos de la cuaterna módulo nueve. Antes de la cola el orden entre dígitos distintos es una subpalabra de
$$
                         A=(0,1,3,2).
$$
Sólo el 3 puede repetirse como bloque de más de una etiqueta. Para $P_n$ falta el 2, y para $Q_n$ en el último nivel i igual a n sólo queda $x_n$ de dígito 2.

* Ninguna cuaterna de paso no nulo está en orden en B. Para a entre 0 y 3 y cualquier paso h no nulo módulo nueve, las tres posiciones $a+h,a+2h,a+3h$ tampoco están en orden en B. Son 72 casos directos de inicio y paso, incluidos los de orden tres, que se reproducen con [este verificador](../../experiments/195/nueve.py). Esto excluye los casos de cero y una etiqueta del prefijo.
* Para dos etiquetas del prefijo, las parejas de dígitos $(0,1),(0,3),(0,2),(1,3),(3,2)$ exigen en B, respectivamente, $(3,2),(0,6),(6,4),(7,5),(0,1)$, siempre en ese orden. Sólo falta $(1,2)$. Ambas etiquetas son entonces $b_i,x_i$ en $Q_n$ con $i<n$. El tercer término sería precisamente $x_{i+1}$, que **ya está en el prefijo y antes de $x_i$**.
* Para tres o cuatro etiquetas iniciales, la única terna de dígitos en progresión en el orden de A es $(0,1,2)$. Son las etiquetas únicas $a_i,b_i,x_i$ para $i<n$ en $Q_n$. La cuarta sería $x_{i+1}$, otra vez anterior a $x_i$.

Si la progresión cae toda en una clase terminal antes de separarse, el orden binario de esa clase y la presencia de a lo sumo una etiqueta puesta la excluyen. Esto demuestra ambas extensiones. En la que empieza por $Q_n$ hay exactamente $3n$ etiquetas antes de cero.

En la intersección se puede tomar la lista infinita de anclas seguida por el resto en T. Cada cuaterna hipotética quedaría decidida por uno de los prefijos $P_n$ y su correspondiente cola. La conclusión sólo separa las pruebas con cota uniforme del pasado de las que permiten que la cota dependa de n. No se ha construido una enumeración por naturales de todos los enteros.

## Precisiones de la revisión

La [revisión independiente](../review-195-pasado.md) señala que para $0\le j\le n$ se consiguen simultáneamente los mínimos $3n-j$ para los predecesores de $x_j$. En efecto, en $Q_n$ los únicos predecesores son las $2n$ anclas y los $n-j$ puntos posteriores en la cadena de índices. Para $j>n$ el mínimo individual es $2n$. Basta poner $x_j$ inmediatamente después de $P_n$ y luego el resto en T. En los niveles anteriores a n se añade un punto al bloque del dígito tres, y en los posteriores queda a lo sumo una etiqueta inicial, de dígito tres o dos.

La misma revisión observa que para $x_0$ arbitrario y saltos $9^i q_i$ con $q_i$ **coprimo con nueve**, la sustitución del dígito por $2+q_i^{-1}z$ módulo nueve conserva la demostración. En tal caso $K_n$ concede el mínimo $3n$ al punto $x_0$. Al escoger las unidades por congruencias como en [anidados](anidados.md), se puede fijar el residuo de cada $x_i$ módulo cualquier entero coprimo con nueve.
