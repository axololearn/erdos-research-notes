# Balance del problema 107

29 de diciembre de 2026 UTC. [Frontera bibliográfica](frontera.md). El problema sigue abierto aquí. Se cuentan subconjuntos en posición convexa, con otros puntos interiores permitidos.

* [Dos polígonos](dos.md) deriva una construcción con sólo dos n-gonos en $2^{n-2}+2$ puntos, para cada $n\ge5$.
* [Celdas](celdas.md) determina el mínimo en las ampliaciones por r puntos de las coordenadas de la tabla 2 de Grenfell y colaboradores. Para r entre uno y cuatro los mínimos son 1, 2, 9 y 20. Para r al menos cuatro se obtiene la cota inferior $11r-24$.
* [Cortes separados](separados.md) da mínimos 1, 2, $n+2$ y $2n+2$ para las cuatro primeras ampliaciones por encima de la potencia de dos en esa clase, con $5\le n\le11$. Las cotas superiores valen para todo $n\ge5$.

Las construcciones, los cálculos finitos y los argumentos de esta primera etapa están en papel y en programas de C++ y Python. Ninguno se ha certificado en Lean.

* [Triángulo ponderado](triangulo.md) da el máximo exacto de catorce interiores cuando las tres esquinas pesan dos, cada interior pesa uno y ningún conjunto convexo pesa siete o más. Se excluye la masa de 33 en este caso del modelo de Davis. Prueba en papel con SAT, lector independiente de la traza y testigo entero de optimalidad, fuera de Lean.
* [Pares extremos](pares.md) convierte el teorema ponderado en una restricción para configuraciones ordinarias con tres parejas de soporte y establece una cota de diecinueve puntos ordinarios en las obstrucciones mínimas del caso del heptágono. Fuera de Lean.
* [Prolongaciones](prolongaciones.md) caracteriza la ausencia de polígonos mixtos de tamaño m+2 en una copa de m vértices con todas sus prolongaciones y da una construcción inversa suficiente por desigualdades de pendientes. En papel.
* [Perfil exacto](perfil.md) obtiene $2^m-m$ prolongaciones si el conjunto de prolongaciones admite cortes recursivos con extremos opuestos. En concreto se pueden conseguir 27 para una copa de cinco sin formar heptágonos. [Mapa de Lean](lean.md) con el árbol numérico de este último caso y las dependencias que quedan en papel.
* [Oreja](oreja.md) identifica las configuraciones de una copa común mediante una diagonal de la envolvente. Para 33 puntos y hexágono exterior con 27 interiores en una sola oreja, la ausencia de heptágonos fuerza un patrón de tres interiores para cada lado exterior de esa oreja, por SAT con comprobación RUP.
* [Lado](lado.md) da límites óptimos de 32 y 64 puntos con dos orejas y exclusión de otro patrón, para heptágonos y octágonos respectivamente. Las partes internas pueden carecer de cortes. En papel.
* [Cantidad de ternas](lado.md) exige al menos doce o dieciocho ternas del segundo patrón en sendos contraejemplos de 33 o 65 puntos con dos orejas. La prueba es en papel. El programa de la nota comprueba las construcciones enteras de 32 y 64 puntos. El punto de retorno es controlar las componentes no completas de las parejas de interiores cuyas rectas cortan el lado.

## Lecturas de contraste

* [Celdas](../review-107-celdas.md), [cortes y construcción de dos polígonos](../review-107-separados.md).
* [Triángulo ponderado](../review-107-triangulo.md), [lector de la traza](../review-107-rup.md), [pares de soporte](../review-107-pares.md).
* [Criterio de prolongación](../review-107-prolongaciones.md), [perfil y módulo de Lean](../review-107-perfil.md).
* [Geometría de orejas](../review-107-oreja-geometria.md) y [comprobación del cálculo](../review-107-oreja.md), con lectura de la tabla de ideales de dos orejas.

Son comprobaciones internas independientes del primer desarrollo, sin arbitraje externo. Los casos generales del problema no quedan resueltos.

## Reproducción de los tres certificados

Con Python 3, C++17 y CaDiCaL 3.0.1 se pueden ejecutar juntos los cálculos con el [control de los tres certificados](../../experiments/107/certificates.py) mediante `python3 experiments/107/certificates.py`. El único argumento opcional es la ruta del ejecutable de CaDiCaL. Este control vuelve a generar las tres fórmulas, compara sus huellas y exige una cláusula vacía verificada por el lector RUP. Las trazas se crean en un directorio temporal. Las explicaciones geométricas de la reducción y las comprobaciones de optimalidad están en [triángulo](triangulo.md) y [oreja](oreja.md).
