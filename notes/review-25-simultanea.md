# Lectura adversarial de [simultánea](25/simultanea.md)

31 de diciembre UTC. No encontré un obstáculo a §§1–5.

* Al fijar las coordenadas complementarias, si algún sistema no necesita p permite toda la fibra, por la existencia de una clase compatible que no lo usa. Con un único sistema activo, la mayor bola sobrevive y después de la compresión contiene a todas las menores. Para el segundo cambio importa mantener el filtro coprimo incluso cuando se rompe la exclusividad. Las elecciones permitidas con una coordenada pendiente se reducen a la unión de exigencias de un solo orden cada una. Esto sigue siendo cierto para módulos repetidos y potencias variables, incluido el éxito determinista del módulo uno. Las dos limitaciones se conservan por unión numerable creciente.
* La penalización de una pareja en (2) se compara con la activación simultánea de algún primo de sus listas y no requiere escoger testigos de modo medible antes de acotar. Las otras muestras sí son independientes de esa activación. El coste de secciones queda en los primos restantes.
* En (4) se puede conservar por comodidad el bit de actividad en los j órdenes de cada primo compartido, incluso si una lista anterior ignora ese primo. Los patrones de los otros órdenes al activarse uno de los lados no dependen del dato opuesto, forzosamente inactivo. El coeficiente local tiene cuadrado $(j-1)/((p-1)(p-j+1))$, incluso en el borde $p=j$ con coeficiente uno. En la expansión por productos cualquier factor no constante enfrentado a una constante da cero, y las actividades son las únicas direcciones centradas con correlación. Si no hay primo compartido los sucesos son independientes. Para dos familias con intersección vacía se recupera la cota escrita usando el producto de los complementos, tratando primero las masas nulas.
* Repetí copiers.py sin optimización. Los primeros recuentos dan 136, 11243, 21 y los segundos 120, 8965, 0. Los conjuntos de máscaras eliminan duplicados sin cambiar el mínimo. El recuento de tuplas independientes usa la unión real de los sucesos de elección coprima, incluyendo la casilla cero como múltiplo. Sirven los multiconjuntos porque el mínimo por asignaciones de clases y el segundo miembro de (1) son simétricos y la ley exclusiva es intercambiable.
* Consecuencia adicional. Si $\beta_j$ es el coeficiente de (4) sin los factores de varianza, $b_j\ge w^2-\beta_jw$ con $w=\sqrt{b_{j-1}\alpha_j}$. Por tanto $\sqrt{b_j}\ge w-\beta_j$ por casos $w\le\beta_j$ o $w>\beta_j$. Iterando,
$$
       \sqrt{b_s}\ge\sqrt{\prod_i\alpha_i}
                         -\sum_{j=2}^s \beta_j\prod_{i>j}\sqrt{\alpha_i}.
$$
Así una intersección vacía implica $\prod_i\alpha_i=O_s(P^{-2})$, siendo P el menor primo compartido por alguna pareja.
