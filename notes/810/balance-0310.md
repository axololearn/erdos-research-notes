# Turno de 01:50 a 03:10 UTC en el 810

30 de diciembre de 2026. El problema sigue abierto. Se requiere una densidad positiva uniforme para cada orden suficientemente grande, o la negación de ese enunciado. Las cotas siguientes no deciden ninguna de las dos. La [frontera](frontera.md) registra los antecedentes revisados y limitaciones de prioridad. Las revisiones guardadas son de agentes de IA. [Lean](lean.md) separa los lemas formalizados de los argumentos en papel.

## Resultados principales

1. **01:50.** Las [paletas](paletas.md) con discrepancia subcúbica deben concentrarse sobre componentes casi regulares. [Extremos](extremos.md), con los caminos alternativos de [centros](centros.md), da discrepancia cúbica siempre que la densidad supere un tercio por una constante fija. Véanse el [dictamen de radios](../review-810-radios.md) y [el de centros](../review-810-centros.md).
2. **02:10.** La [construcción de una corona](una-corona.md) produce para todos los órdenes suficientemente grandes
   $$
                  M(n)\gg n^2(\log n)^{11/252}\exp(-0.738\sqrt{\log n}).
   $$
   Permite una de las dos cruzadas, al contrario de una construcción por emparejamientos inducidos. En la dirección opuesta [productos](productos.md) y [acciones](acciones.md) excluyen densidad positiva captada por igualdades de grupo, incluso para una parte densa arbitraria de una matriz admisible. Véanse [radios](../review-810-radios.md), [productos](../review-810-productos.md) y [la lectura sobre la geometría](../review-810-lente.md).
3. **02:30.** La [escala vacía](escala.md) implementa una aproximación local sin redondear arbitrariamente cada producto. Da [restricciones en distancia de Hamming](hamming.md), una [pérdida cuantitativa según el error](error-metrico.md) y [relaciones cortas](relaciones.md). Para [matrices unitarias de dimensión fija](unitarios.md) basta un múltiplo fijo de la separación. Véanse [hueco](../review-810-hueco.md), [control local](../review-810-local.md), [error central](../review-810-error-central.md) y [unitarios](../review-810-unitarios.md).
4. **02:50.** Las [reflexiones](reflexiones.md) dan $f(d)\ge 2d+\Omega(d/\log^2d)$ en la variante perfecta y [sondeo](sondeo.md) excluye el tamaño exacto de $2d$ desde $d=696$. Se extiende el argumento a [colores casi perfectos](casi-perfectas.md) sin restricción de paleta y a [paletas cercanas a n/2](incidentes.md) sin exigir coloración propia. Véanse [reflexiones](../review-810-reflexiones.md), [sondeo](../review-810-sondeo.md), [Hadamard](../review-810-hadamard.md) y [umbral](../review-810-umbral.md). El programa de sondeo usa fracciones exactas y comprueba 850 grados.

## Obstáculo

Con n colores y densidad cercana a la mitad no hay aquí una razón para que muchos colores cubran casi todos los vértices. En una palabra de reflexiones restringidas a sus dominios efectivos, la parte que sobrevive a cada composición puede decrecer geométricamente. Completar todas las permutaciones de antemano tampoco controla el número de signos invertidos al actuar fuera del dominio. Sería útil una obstrucción para acciones parciales cuyo dominio permanezca grande sólo en promedio. Otro punto de partida es una mejora del recuento de matrices transformadas, ahora limitado por la necesidad de registrar un número logarítmico de imágenes de filas.
