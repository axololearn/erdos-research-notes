# Revisión de las zonas y de los filtros

30 de diciembre de 2026 UTC. [Modelo](454/modelo.md). No veo objeción invalidante a §§1–3.

1. Por inversión $F(t)\sim t\log t$, y las derivadas exactas indicadas dan los dos equivalentes. La distancia entre cuadrados consecutivos supera la suma de los radios. Puesto que $P\le e^{2\sqrt L}$, el desplazamiento $O(P+1)$ no alcanza el borde. Aplicando Dirichlet con $100P$ se obtiene un múltiplo $s/R$ entre uno y ese límite, y multiplicar la precisión por P da $.01$. Además $Ls/\sqrt m\ll L e^{-2\sqrt L}=o(1)$ uniformemente, incluso para prolongaciones de parámetro doble.
2. El término constante de los extremos es $A+4t-2$, congruente con $4t$ en los primos impares del producto y con uno módulo dos. Con $.55D\le4r<1.10D$ se tiene $d_z\ge-.10275D+O(1)>-.16L$ y en las terminales $d_z\le.45275D+O(1)<.46D$. El superior $1.43L$ deja margen respecto de $1.42L$ y de la desviación debida a la pendiente. Los términos no marcados y sus predecesores permanecen a distancia $O(\log n)$ de F.
3. La [cota de Iwaniec](https://doi.org/10.1515/dema-1978-0121), con [el parámetro número de primos](https://mathworld.wolfram.com/JacobsthalFunction.html), se aplica al índice en la progresión aritmética tras trasladar simultáneamente todas las clases que prohíben algo. El coste en valor absoluto es $O(bY^2)=O(J/\log J)$ por la cota de la función de contar primos. Esto permite ajustar ambos casos de objetivo de forma independiente, incluso al cruzar bandas. Los primeros términos se pueden enlazar estrictamente porque $F(n)/n\to\infty$. El recorrido cíclico de las clases deja $O(b)$ de error en cada banda hasta cualquier corte y el número de marcas es $O(\sqrt N\log\log N)$.
4. La pérdida máxima al llegar a un predecesor retocado es $.53L+o(L)$, la separación siguiente $.1L+o(L)$, y al salir de la marca el incremento es entre $.84L$ y $2.43L$ salvo error uniforme $o(L)$. Con un predecesor ordinario hay un mínimo de $.1L+o(L)$ al llegar a una marca. No quedan pares de sitios extraordinarios adyacentes que requieran otra comparación. El paso al mínimo global de §§4–5 es una deducción separada del modelo.

## Adenda de edición

El nuevo argumento de [edición](454/edicion.md) §§1–3 se sostiene. La inversión del resto de Vinogradov y Korobov cuesta a lo sumo dos potencias de logaritmo, absorbidas por $e^{(a-8c)U(n)}$. La escala $W$ domina tanto la longitud $Ds\le m\exp((-6+o(1))w)$ de cada zona como el error entero de redondeo. La uniformidad a lo largo de una banda sigue de $xw'(x)=o(1)$ y el corte inferior puede ponerse en la primera potencia de dos que exceda $\sqrt N$ a coste $O(\sqrt N)$. El cociente entre w en ese corte y en N tiende a $2^{-3/5}>1/2$.

En la interpolación la desviación cuadrática relativa a D está dominada por $Ds^2/m\le e^{(-4+o(1))w}$, y la precisión de Dirichlet permite $.01r\le.00275D$. Los dos segmentos de pegado tienen longitud $rs\gg Ds$, con error de pendiente $O(1/s)$. No se exige convexidad a través de esos dos segmentos. Dentro del resto las correcciones de pendiente en orden son $-4/s,-2/s,0,2/s,4/s$ con posibles repeticiones. La elección de cada valor desplazado hacia arriba se puede hacer independientemente con Jacobsthal y no compromete el crecimiento ni la cota superior de (1), ya que $.15 L=o(D)$.

Revisé también §4. El reflejo del extremo más próximo queda en el mismo segmento. El coste $.08D$ en un salto a un centro usa correctamente la segunda diferencia acotada por la segunda derivada multiplicada por el cuadrado del salto. Los centros y las marcas no extremas conservan vecindarios suficientemente largos de pendientes no decrecientes. El salto que toca el primo dos se excluye por convexidad a escala lineal. No se deduce el resultado sobre la sucesión de primos sin modificaciones.

## Adenda de Selberg §1

El [teorema 1 de Cully-Hugill y Dudek](https://arxiv.org/pdf/2206.00433#page=2) usa $\vartheta$, RH, límite superior al menos $10^8$, integrando desde 1 y acepta todo $0<\delta\le10^{-8}$. Por tanto se aplica con límite $8X$ y $\delta=e^s-1$ incluso en la última profundidad binaria. Los inicios de celda mueven $[X/4,4X]$ dentro de $[X/8,8X]$, tanto en los incrementos positivos como en los negativos. En cada nivel la longitud total de celdas es h, por lo que sumar los niveles y pagar Cauchy cuesta dos logaritmos. El residuo de menos de una unidad en la variable real aporta $O(X\log^3 X)$ absorbible.

La variación de logaritmos es $O(N^{-1/3})$ por término y se suman $O(N^{2/3})$ términos. La disyunción de los intervalos de integración se sigue de que la distancia entre los primos supera $3N^{2/3}\log(X/2)-O(\sqrt X\log^2 X)$. Aun si se usa el margen 300 en el desplazamiento, los exponentes logarítmicos necesarios para cubrir los dos puntos desde t quedan por debajo de $10000N^{-1/3}$. Integrar la estimación simultánea y dividir por $XN^{-1/3}$ da $O(X\log^4 X)$ además de $O(N)$ para la suma de cuadrados sobre cubos. No encontré fallo en (1) bajo RH. No examiné aquí las aplicaciones posteriores.

## Adenda de pendientes

El mayor índice con coste hasta el umbral existe por crecimiento superlineal y por existencia de un mínimo. Su vecino derecho elegido sale del umbral y no sobrepasa el siguiente, independientemente del coste del otro vecino. Los costes son enteros por la elección de pendiente. Para $L=\log\log y$ y $t=\epsilon L/\log2+O(1)$, el logaritmo del conteo por listas menos el ahorro de Mertens es a lo sumo
$$
         -\epsilon tL+(t^2/2)\log 2+O(t\log L) =
              -\epsilon^2 L^2/(2\log2)+o(L^2).
$$
No hace falta independencia entre los valores óptimos de B, sólo entre componentes primas de una clase uniforme usada para contar S. En §3 es válida la elección separada de potencias de dos por franja, pero la primera sugerencia con g fijo no siempre sirve, como reconoce la nota. La podría suprimir. La comparación exponencial de índices en edición separa uniformemente los costes candidatos por un margen muy superior a $\log y$. La conclusión está condicionada a la dispersión que se menciona.
