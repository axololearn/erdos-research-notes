# Revisión del mínimo de triángulos

30 de diciembre de 2026 UTC. Revisé [los tres apartados](85/triangulos.md), sin objeción.

En §1 cada camino sin regreso de longitud dos desde x tiene un extremo distinto, quedan $q-1$ vértices incluyendo $qs_x$ vecinos sin dicho camino. Si r es adyacente a y sin cerrar triángulo, r no es adyacente ni a x ni a z. Ningún vecino de r distinto de y puede coincidir con x o con z, y si fuese adyacente a x formaría cuadrado por r,y,x. Si fuese adyacente a y o a z aparecería respectivamente triángulo sobre yr o cuadrado por r,y,z. Los restantes $q-2$ testigos de distancia dos admiten a lo sumo un vecino de r cada uno por ausencia de cuadrados. El sobrante en $D_x$ difiere con r por compartir y. Los dos lados $qs_y,qt_x$ pares dan el salto de dos en (2).

Los empates de orden no impiden que todo $s<m$ pertenezca a K. Los triángulos de $t<m$ le cargan aristas distintas y $k^2/q+\sqrt{2q}k=O(q^{11/6})$. En el emparejamiento en un y de K cada vecino en Z se usa a lo sumo una vez en ese centro, incluso si hay vértices comunes a K y los dos conjuntos de umbral. El error al dividir la mezcla por $qk$ es $O(\sqrt{n/(qk)})=O(q^{-1/6})$. En (4) un vértice en Y puede costar muchas aristas en Z, exactamente $qt_x/2$, pero las parejas se cobran sin repetición y ambas orientaciones compensan el divisor dos.

Para $b=(1-\gamma)/2$, $b^2=\gamma(1-b)$ y $b(b-\gamma)=\gamma^2$. Si $m\ge\gamma$, (4) permite reemplazar $m\alpha$ por $\gamma\alpha$ conservando el orden del error, luego usar convexidad en $[0,b]$ cuando se supera la diferencia $\gamma$. La integral de la diferencia de indicadores es $1/2-t_x$ aun con igualdad en un extremo. El máximo de $(1/2-m)_+\min(m,\gamma)$ está en $\gamma$ porque $\gamma<1/4$. Resulta $1/2-\gamma(1/2-\gamma)=0.437694101\ldots$ antes del error.

## Adenda de §§4–5

La cota sobre K se obtiene en el mismo umbral que maximiza la diferencia. Un triángulo con varios puntos que se cobran sigue dando aristas opuestas distintas. Para cargas muy bajas hay $O(q^{3/2})$ aristas disponibles. Por encima de $\delta/2$ el cargo mínimo $q/40$ permite dividir por q. Integrar tras $q^{-1/2}$ da costes $O(q^{-1/2})$ y $O(q^{-1})$. En $\delta\alpha\le\beta^2+O(q^{-1/2})$ se usa (6) como coste total de las faltas, válido para cualquier umbral.

La saturación fuerza $\delta\to\gamma$ por estricta monotonía y convergencia en integral de la diferencia. La unicidad por convexidad fuerza ambas masas y la monotonía permite recuperar cualquier punto del interior. (5) y (6) eliminan las colas. Con la frontera en medio, (2) admite a lo sumo un vértice de la primera parte por triángulo, luego sus aristas opuestas cubren la segunda parte salvo $o(nq)$ por $b^2=\gamma\ell$. Sin objeciones.

## P85Triangles

Leí la formalización sin recompilar. Regular exige exactamente orden, grado, simplicidad, simetría y unicidad del vecino común entre vértices distintos. card_leave obtiene la desigualdad de tamaño en el sentido suficiente mediante los extremos de caminos sin regreso. witness y transfer usan las dos inyecciones que justifican el coste de los vecinos no triangulados a través de otro vértice de un triángulo. paired prueba la paridad de la parte triangulada con una inducción que retira una pareja y preserva la existencia de compañero en el resto por unicidad de vecino común. El resultado triangle_load suma las dos cargas enteras trianguladas y obtiene $q+2$ con la hipótesis de q par. Esto verifica (2) antes de dividir por q. La estimación global por mezcla no entra en ese enunciado.

## Adenda de expansión

En §6 se cuentan por separado las aristas desde L hasta el otro lado en L y las que salen de H hacia L. El coste de las internas en H es $o(nq)$ y la mezcla es uniforme en los subconjuntos. Tras elegir el lado menor en L, la cota para $a\ge\gamma$ alcanza al menos $\gamma b$ salvo errores por monotonía hasta $\ell/2$. En el otro caso la expansión algebraica es $\gamma s+(b-s)a$, al menos $\gamma\min(s,b)$. La extracción de componentes es válida también si la última agregada tiene tamaño exactamente la mitad.

En §7 la identidad de cuadrados usa el vector centrado del conjunto S, cuya energía laplaciana es el tamaño del corte. En las parejas dentro de cada vecindad hay a lo sumo un vértice de L. El resto aporta como mucho todos los vecinos sin triángulo y éstos se cuentan por aristas internas orientadas más las que salen, últimas acotadas por w. Al dividir por $qs$, la pérdida de Cauchy es $\sqrt{qz/s}\le\sqrt{2z}$ en el tramo intermedio. De $\ell-1/2=\gamma/2$ se pierde como máximo $\gamma/4$ más errores pequeños. Los extremos menor y mayor quedan cubiertos por grado y (7) respectivamente. Sin objeción.

## Adenda §§8–9

Por mezcla el término en raíz de la primera comparación de §8, al dividir por $qs$, vale $\sqrt{2j/(qs)}\le\sqrt{2/q}$. En la segunda, los contactos internos hacia U por R cuestan $qj$ aun al contar orientaciones, y la raíz de la energía dividida por $qs$ cuesta $\sqrt{qz/s}$. Si z tendiera a cero la primera estimación forzaría $j/s\to0$, contradiciendo la segunda. El caso corto por grado no cambia.

Así para cada umbral fijo bajo medio la masa de Y tiene límite superior a lo sumo medio bajo falta de expansión, pues cualquier exceso permite un único $\eta$ fijo para una subsucesión. A la vez se tiene $\beta\ge\sqrt{v\alpha}$ en cualquier par límite, y extremos de la función convexa en §9 dan la cota allí escrita ya que $v<1/4$. Los límites superiores hasta v se anulan por (6), de modo que Fatou aplicado a uno menos la diferencia admite la integración. La ecuación $v=1/2-\sqrt{v/2}$ da $d=(3-\sqrt5)/4$, donde se alcanza el máximo porque el primer producto crece hasta 1/4 y el segundo decrece en el intervalo considerado. Sin objeciones.
