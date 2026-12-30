# Un mismo corte con progresiones reflejadas antes y huecos después en las dos semirrectas

30 de diciembre de 2026 UTC. [195](https://erdosproblemaday.com/problem/195). Se acoplan dos aplicaciones de la regla de [inversión simultánea](relevo.md), conservando dos parámetros para que el segundo paso no pierda la cantidad cuadrática. Se usa el [lema de la semirrecta](semirrecta.md) de 301 posiciones.

## 1. Resultado

En una enumeración unilateral de los enteros sin cuaternas en orden, para cada N suficientemente grande hay una etiqueta $e\in\{-2,-1,0,1,2\}$ y un corte temporal t con al menos $cN$ puntos todavía no visitados en **cada** una de las franjas $[N,3N]$ y $[-3N,-N]$. Hay una constante absoluta $c>0$ tal que se cumple además al menos una de estas dos alternativas.

* Para $cN^2$ o más parejas $x,z\ge cN$ se tiene $2x+z\prec x$ y $-(2z+x)\prec-z$, con los cuatro puntos entre $-7N$ y $7N$.
* Para $cN$ o más enteros $d\in[cN,N/3]$ se visitaron **ambos** puntos $e-2d,e+2d$ antes del corte o en él.

En la segunda opción se pueden exigir simultáneamente progresiones de cualquier longitud fija m en los índices d, con $\gg_m N^2$ elecciones de inicio y paso, y paso $\gg_m N$. Se sigue de la forma de Varnavides del teorema de Szemerédi en el intervalo de índices, reduciendo la constante si es necesario. La afirmación central sobre puntos reflejados sólo usa Szemerédi para progresiones de cuatro además de los resultados previos indicados.

## 2. El corte con huecos

Aplicar [tres anclas](tres-anclas.md) en el lado positivo con $0,1,2$ y en el reflejado con $0,-1,-2$. Las dos hipótesis de orden se cumplen para todo N suficientemente grande, por finitud de los predecesores de las cinco etiquetas. En cada lado existe una de sus tres anclas con al menos $3\delta N$ centros en la franja cuyo doble respecto del ancla llega antes que el centro. Se fija $\delta>0$ absoluta. Sea t el primer tiempo en que alguna de las seis cuentas, restringida a los centros visitados, alcanza $\lceil\delta N\rceil$. A lo sumo se ha contado esa cantidad en cada una, pues cada llegada aumenta en como máximo uno cada contador. Quedan al menos $\delta N$ agujeros en cada franja por los testigos de $3\delta N$ respectivos. Reflejar si es preciso para que el contador que alcanzó el umbral sea positivo, con ancla $e\in\{0,1,2\}$. Así tenemos en [la notación de relevo](relevo.md) un conjunto $I=I_e(t,N)$ de tamaño al menos $\delta N$.

## 3. Varias diferencias a la vez

Sea $F=601$. Tomar L suficientemente grande según $\delta,F$ para que toda parte de $\{0,\ldots,L\}$ de densidad al menos $(\delta/4)^F/2$ contenga una progresión de cuatro términos. Para cualesquiera F enteros $d_f$ con $2\le d_f\le N/(3L)$, existe un entero $1\le s\le L$ tal que **para cada f** hay $\gg N$ progresiones de cuatro en I con paso $s d_f$.

En efecto, elegir independientemente $b_f$ uniformes entre 0 y $3N$. Para cada $0\le l\le L$, la probabilidad de que todos los $b_f+l d_f$ pertenezcan a I es al menos $(\delta/4)^F$, pues para cada punto de I el traslado inverso queda en el intervalo de muestreo. Para una proporción positiva de las tuplas b, el conjunto de l acertados tiene densidad al menos la mitad de esa cantidad. Una misma progresión de cuatro índices l, de paso s, funciona para una proporción positiva, al ser L fijo. La proyección de este conjunto de tuplas a cada coordenada tiene tamaño $\gg N$. Se obtiene la afirmación.

## 4. Dos parámetros independientes

Tomar $B=\lfloor N/(20000L)\rfloor$ y recorrer todos los enteros
$$
                10B\le h\le11B,\qquad B\le k\le2B.
$$
Usar el apartado anterior con los $d_f=k$ y $d_f=ih\pm k$ para $1\le i\le300$. El mayor es a lo sumo $3302B$ y el menor al menos $B$. Para cada pareja elegir un s que funciona. Por [relevo §2](relevo.md), para cada f se ha visitado ya
$$
                         e-2s d_f                                  \tag{1}
$$
o hay $\gg N$ inversiones simultáneas distintas con centro negativo (1) y centro positivo en I. Los dos centros tienen magnitud $\gg N$ y los extremos magnitud $\le7N$.

Si para la mitad o más de las parejas falta alguna de las etiquetas (1) al corte, se obtienen $\gg N$ etiquetas ausentes distintas de ese tipo. En efecto fijados f y s, cada etiqueta deja a lo sumo $O(N)$ parejas, y el número de elecciones de f y s es constante. Esto da la primera opción del enunciado.

En caso contrario para $\gg N^2$ parejas todos los puntos (1) son tempranos. Considerar los 301 de la forma
$$
                     u_i=e-2s(ih+k),\qquad 0\le i\le300.
$$
Por el lema de la semirrecta hay $0\le i<j\le300$ con $j>7i/2$ y $u_j\prec u_i$. Escribir
$$
                d=s((j-2i)h-k),\qquad x=e+2d=2u_i-u_j.
$$
Como $j-2i\ge1$, $d\gg N$, y $d\le N/3$ por la cota de los desplazamientos. El punto $e-2d$ ya está visitado por (1). Si x aún falta, la terna $u_j\prec u_i\prec x$ obliga a colocar $2x-u_i$ antes de x. Así se obtiene una inversión simultánea en $x,z=-u_i$. Ambos centros tienen magnitud $\gg N$ y los extremos se mantienen dentro del intervalo requerido. Nótese que también vale si $i=0$ gracias a k.

Si x falta en $\gg N^2$ de las parejas consideradas, éstas producen $\gg N^2$ inversiones simultáneas distintas. Fijados $i,j,s$, los centros determinan $ih+k$ y $(j-2i)h-k$. El determinante de estas dos formas lineales es $i-j\ne0$. Sólo hay una cantidad acotada de elecciones de $i,j,s$. Ésta es la razón de no usar sólo múltiplos de h en la prueba.

De lo contrario, en al menos la mitad de las parejas con todos los puntos (1) tempranos también x ha sido visitado al corte. Para cada d hay a lo sumo $O(N)$ parejas pues $i,j,s$ admiten una cantidad acotada de valores. Así queda probada la segunda opción. Basta tomar para c el mínimo de las constantes positivas de las distintas ramas.

El segundo caso no resulta incompatible por sí solo con el retraso de otros puntos de la franja. La reflexión al elegir la semirrecta del primer contador preserva ambas alternativas y puede cambiar el signo de e.

## 5. Muchas cadenas alternadas en el mismo corte

En el segundo caso se puede exigir más, reduciendo c si hace falta. Tras orientar como en §2 hay $\gg N^3$ ternas distintas $(x,z,y)$ de enteros positivos, todos de orden N, tales que
$$
 x\prec-z\prec y,\qquad T(y)\le t,\qquad x>1.08z,\qquad
 -(2z+x)\prec-z,\qquad 2y+z\prec y.                                \tag{2}
$$
Se conserva la presencia temprana de $2e-x$ en estas ternas. Si se invirtieron los signos en §2, se invierten en toda la afirmación.

En efecto, para cada desplazamiento de §4 no basta ahora pedir la llegada de (1) antes del corte. Pedir que preceda a $\gg N$ de los centros y obtenidos en el descenso de [relevo §2](relevo.md), para los que $2y+z\prec y$ con $-z$ igual a (1). Se logra para al menos la mitad de esos centros o resulta la primera alternativa para ese desplazamiento, en el sentido de que hay $\gg N$ inversiones simultáneas con este z. Basta separar según el orden de $-z$ e y. Repetir el recuento de desplazamientos, eligiendo la primera opción del teorema si para al menos la mitad de las parejas falla algún desplazamiento.

En cada pareja superviviente elegir $i,j$ como antes. Si $u_i\prec x$, aunque x fuese temprano, se obtiene la inversión simultánea de §4. Si esto ocurre en la mitad o más de las parejas supervivientes se llega a la primera opción por el mismo determinante. Quedan en el otro caso $\gg N^2$ pares distintos $(x,z)$ con $x\prec u_i=-z$, cada uno con $\gg N$ centros y posteriores a $u_i$ dentro del corte. Además $u_j=-(2z+x)$ y $2e-x=e-2d$ es temprano por la elección de desplazamientos.

Para $i\ge1$, $j>7i/2$ y $k/h\le1/5$ dan
$$
 \frac{x}{z}\ge\frac{(j-2i)h-k}{ih+k}>
 \frac{1.5i-.2}{i+.2}\ge\frac{13}{12}>1.08.
$$
Para $i=0$ el cociente es al menos cuatro. El recuento cúbico sólo multiplica por los y de cada par, sin exigir que todos los pares sirvan para los mismos y. Aumentar el cociente mínimo h/k a una constante fija mayor y reducir B proporcionalmente permite sustituir 1.08 por cualquier número menor que $3/2$, con constantes ajustadas.

La [revisión independiente](../review-195-espejo.md) advierte una holgura adicional. Para $i\ge1$ se tiene $i\le85$ y $2j-7i\ge1$, luego $j/i\ge298/85$. En consecuencia se obtiene cualquier cociente menor que $128/85$ eligiendo k/h suficientemente pequeño. En particular $k/h\le1/6$ basta para la desigualdad estricta $2x>3z$ porque $(2j-7i)h>5k$, también cuando $i=0$.
