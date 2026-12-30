# 1210 · Alcance formal

30 de diciembre UTC. [P1210Variance](../../lean/Erdos/P1210Variance.lean) compilado con lake. Las consultas de axiomas para las dos declaraciones siguientes sólo dan propext, Classical.choice y Quot.sound.

* En [varianza §§2 y 5](varianza.md) tomar como muestras i las parejas de primo y clase, y como nodos j los nodos diádicos o las intersecciones de nodos en la doble maximización. La función f recoge la contribución de ese nodo en la muestra, antes de sumar. En el lema nodes los conjuntos s dependen de i, por lo que sirve para prefijos escogidos por separado. La energía sobre muestras para un nodo fijo y la suma de pesos de los nodos entran como hipótesis. Se verifica el coste L por combinar hasta L nodos, además de la multiplicidad ya incorporada en B.
* En choices tomar i un primo p de la escala, n igual a p, w la ley condicional y a los módulos máximos por clase. Con $u^2=p^{b-1}$ y $v^2=p/(K\log^8(2p))$ la premisa cap es (4). El segundo factor de la conclusión es la suma en (3), el primero es $K\sum p^{-1}\log^8(2p)$.

No se formalizaron las estimaciones analíticas, la representación de los prefijos, la esperanza condicional ni el paso al límite.

## Corrigiendo la ley de las unidades

[P1210Units](../../lean/Erdos/P1210Units.lean) compilado con lake. Consultas de axiomas de las tres declaraciones con sólo propext, Classical.choice y Quot.sound. Se verifica el paso de la matriz de [unidades §2](unidades.md) a los momentos exactos, con la estimación de cada columna como entrada. En todo el módulo A es la matriz H menos la identidad.

* column estima en suma de módulos el error al aplicar H a un vector complejo.
* inverse deduce la existencia de una solución $Hx=e$ para cualquier vector e con suma de módulos uno y prueba $\sum_i|x_i-e_i|\le1/9$.
* corrected toma funciones de módulo uno f sobre una muestra finita de pesos p no negativos, con un índice o para la constante uno y cierre bajo conjugación conservando el índice trivial. Con la fórmula de la matriz de Gram y la cota de A se obtiene una densidad real w entre $8/9$ y $10/9$. Los momentos contra los pesos $p_t w_t$ dan exactamente el vector de masa uno en o, incluida así la normalización. La prueba formal toma la parte real de la solución y usa los momentos de los caracteres conjugados en vez de invocar la unicidad.

Siguen en papel la construcción de la muestra de pares, la estimación de las columnas por el lema fundamental y ortogonalidad, la identificación del momento nulo con uniformidad por caracteres y las aplicaciones.
