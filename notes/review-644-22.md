# Revisión de las secciones densas por traza

29 de diciembre de 2026 UTC. Revisión adversarial por IA de [trazas](644/trazas.md), versión con $\max(6,3\lceil k/4\rceil)$. Sin fallo invalidante. Se recupera el umbral $\lceil(3k+3)/4\rceil$ en la clase en que el redondeo era peor y se puede mejorar otra clase.

## Controles

1. La hipótesis de transversalidad en contradicción garantiza $|H|\ge7$ porque cada fila es no vacía. Garantiza también que hay una traza vacía al evitar T y que el tamaño del suelo es al menos $k+t$. La igualdad $k+3\lceil k/4\rceil-\lfloor3k/4\rfloor=4\lceil k/4\rceil$ usa todos los residuos, incluido $k\equiv0$. Es lícito evitar además de S un conjunto de $t-|S|$ puntos de O, ya que $m\ge4q\ge t$.
2. La traza A puede tener tamaño cero. Si lo tiene, ambas cantidades de puntos evitados en los pasos siguientes son cero y las cuentas de mínimos y suma todavía valen. En general $|A\cap B|\le a-\lceil a/2\rceil$ y $c\ge\rho-\lfloor a/2\rfloor$. Ello da la intersección triple vacía y $a+b+c\ge2\rho$ sin exigir que las trazas sean distintas.
3. Las etiquetas 1, 2 y 3 permiten las parejas de grupos A y C, B y C, A y B respectivamente. Si un punto sólo pertenece a un grupo o a ninguno, se retiran las incidencias sobrantes. Las etiquetas 4 a 7 permiten todas el índice 4 y cada otro índice en exactamente dos de esas cuatro etiquetas. En los puntos restantes de O cada omisión afecta a un grupo entero de dos. La condición $\sum x_i\le2M$ es suficiente por integridad y $x_i\le M$. Si alguna demanda es cero no hay que aplicar la desigualdad para las tres demandas positivas; en ese caso las otras dos individuales bastan.
4. La permutación común da marginal uniforme incluso si las trazas o las filas coinciden. La unión de siete eventos de probabilidad estrictamente menor que $1/7$ no cubre el espacio de permutaciones. La ortogonalidad sigue siendo válida tras quitar incidencias, y cualquier repetición permite completar a siete filas distintas sin restaurar la transversal. No se usa independencia.

## Ajuste de residuos

Mantener $m=|O|$, $\rho=k+t-m$ y la prueba por demandas, sustituyendo $2q$ por la capacidad garantizada para **cada** índice de un grupo y M por m menos el número de etiquetas altas.

* Para $k=4q-3$ tomar $t=3q-1=\lceil(3k+3)/4\rceil$. Como $|T|\le3q-3$, al evitar a lo sumo $q-1$ puntos se logra $a\le2q-2$. También para B y C se evitan a lo sumo $q-1$ puntos de T en cada paso. Por ello cada traza tiene tamaño al menos $\rho-q+1$ y la suma sigue siendo al menos $2\rho$. Se tiene $m\ge4q-1$. Reservar $q-1$ etiquetas 4 y q de cada una de 5, 6 y 7. Las capacidades garantizadas son $2q-1$ en los tres grupos. Con $M=m-4q+1$, cada demanda es a lo sumo M y, si las tres son positivas, la suma no supera $3k-6q+3-2\rho=2M$.
* Para $k=4u+2$ tomar $t=3u+2$, una unidad por debajo de la versión inicial. Se tiene $|T|\le3u+1$ y $m\ge k+1$. Evitar a lo sumo u puntos de T para lograr $a\le2u+1$. Para B y C se evitan a lo sumo $u+1$ cada vez, así que $a\ge\rho-u$, $b,c\ge\rho-u-1$ y la suma es al menos $2\rho$. Reservar u etiquetas de cada clase alta y dos adicionales, una de 4 y otra de 6. En A la capacidad garantizada es $2u$ y en B y C es $2u+1$, por producto escalar con los índices. Con $M=m-k$ se tiene demanda individual a lo sumo M, y si todas son positivas su suma no supera $3k-6u-2-2\rho=2M$.

En ambos casos se mantiene el máximo con seis. Los residuos 0 y 3 ya cumplen la cota deseada para k grande. Las mejoras se comunicaron al autor.
