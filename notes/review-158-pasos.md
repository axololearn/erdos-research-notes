# Revisión de anclas y diferencias

30 de diciembre de 2026 UTC. Leí [anclas](158/anclas.md) §§1–4 de forma independiente. No vi defecto.

Dado que A es infinito, $g\ge2$ y $C>0$. La suma de cuadrados de las diferencias positivas es a lo sumo $(g-1)m^2/2$, acotada por $C\binom m2$ también para $m=2$. Al sumar por bloques se aplica Cauchy con las $w(d)$ contribuciones activas, de modo que el número mínimo de diferencias distintas es $(E/2)^2/(BCE)=E/(4BC)$.

Incluso descontando un entero en el límite superior semiabierto de cada corona, para R grande se consigue la cuenta inferior por la cota de $A(X)$ del extremo izquierdo. Los bloques son completos. El error por los términos lineales se absorbe simultáneamente para las coronas fijadas. Cada mayoría garantiza que los dos elementos de cada pareja tienen el mismo color, aunque al pasar a otros bloques haya que seleccionar otra mayoría. Quedan $R_{b'}(k)$ candidatos tras las dos selecciones por color y por residuo. La separación entre bloques de ese residuo da distancias estrictamente mayores que LH.

La selección de Ramsey se realiza antes de uniformizar ambos colores en la lista de diferencias. Un s contiene ambos $x_i$ y $x_i+d$ entre los primeros sumandos de sus representaciones ordenadas. Hay a lo sumo $g^2$ diferencias de estos primeros sumandos, de modo que la poda codiciosa retiene la fracción indicada. Cuando $g=4$ las dos representaciones producidas ya ocupan las cuatro plazas, y un par diagonal adicional daría otros dos órdenes distintos por la separación.

Con $H=\lfloor X/(2M)\rfloor$ todas las sumas están hasta X. La disjunción entre listas y $k\ge2$ retienen densidad inferior positiva. La forma finita de Szemerédi se aplica para cada horizonte a la lista ya podada con ambos colores fijados. Los testigos pueden cambiar con H.

P158Cells.retained corresponde al alcance de Lean. La entrada de f cuenta los pares en cada celda activa, una por bloque y diferencia con peso positivo. Las dos sumas de cuadrados de las celdas se acotan conjuntamente por $CE$ al sumar la energía sobre bloques, y las dos cardinalidades por $KH$ y $BT$. Cauchy sobre esos dos conjuntos en lugar de por columna da los mismos dos límites y basta $E>0$ para cancelar. Lectura sin recompilar.
