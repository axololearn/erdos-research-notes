# Control del giro sobre tres posiciones

29 de diciembre de 2026 UTC. [Tres sitios](580/tres-sitios.md), §§1–3. Sin objeciones al umbral $5k/7$.

La minimalidad de F se aplica tanto al borrar una hoja como al borrar la familia de t. Si se podría trasladar a la plaza elegida un ocupante vecino en G del padre de la primera hoja, éste nunca es el padre mismo. La suma de excesos positivos de grados sobre dos es s menos dos. Los extremos de un diámetro dan penúltimos distintos incluso en diámetro tres y las dos familias de hojas son disjuntas.

En el segundo intento la cuenta de ausencias incluye la propia posición y, al estar z ocupada, sus pérdidas sobre Z son adicionales. El ocupante y existe por la cuenta de posiciones en todo G. Si fuera libre se podría retirar z de su sitio, colocarlo allí y conservar al menos t posiciones aptas como hijos. p queda fuera por la falta de lazo. En el tercer sitio u el segundo requisito es vacío si u es libre. En ese caso la prueba consume una sola de las posiciones de Z y la nueva posición y de z retiene al menos t. Si u está ocupada el veto a vecinos de y y a p garantiza que las tres comprobaciones de aristas se hacen frente a posiciones que no cambian. Por (1), $4D-\ell-t\le7D-k-2-t<k$.

Pequeña holgura. En el descuento de cinco sitios los vecinos de y ya fallan la primera condición por la ausencia de lazos. Basta restar tres y la misma cuenta del final gana dos unidades.

## Adenda de las dos plazas

[Dos libres](580/dos-libres.md) se sostiene. La condición para el paso previo es efectivamente $3D\le k$ antes del último gasto. La inexistencia de arista libre dejaría al menos $\ell+1$ ausencias en Z para cualquier plaza libre. La posición p está en ambas W por la imposibilidad de colocar la hoja y nunca en B, de modo que el caso $w=p$ se puede descontar separadamente.

Si y tiene un único vecino w bloqueante para z y el resto de los contactos de w admite $z'$, ambas posiciones pueden moverse simultáneamente porque la arista entre ellas se restituye. Cuando j coincide con el grado se necesitan dos vecinos de w en la segunda lista incluso para j pequeño, lo cual excluye j uno de grado uno. Con un vecino fuera de los j basta uno. El descuento de dos para p cubre el máximo valor posible de j menos exceso. Las incidencias son dirigidas y la cota superior de una reserva por extremo no exige disjunción entre W y su segunda lista. Sustituir L da $3b\le5D+3s-9$ y de ahí (2). La suma de tres veces (1) y una vez (2) da el margen de 12.

## Adenda de varios libres

[La nueva prueba](580/varios-libres.md) se sostiene a $9k/13$. Al despejar, $2m\ge k-3D+2|Z|-s+2\ge s+4$ y las incidencias sobrantes satisfacen $L\le s-4$. Para cada y que no exige el desplazamiento de p se perdería el bloqueo si hubiera tantas plazas compatibles como obstáculos. Los obstáculos son vecinos de y, independientes entre sí, y se colocan en plazas distintas de z. El promedio permite una plaza con a lo sumo una excepción. El recuento de asignaciones no necesita la unicidad del vecino elegido, sólo la existencia de otro vecino que vete la plaza en cuestión. Los y enviados a p se incluyen con el descuento de dos. Al comparar ambas cuentas de incidencias obtuve $2b+4\le3D+2s$, que da la cota escrita.

En Erdos.P580Together, S es el conjunto ocupado con z añadido en el papel de la hoja pendiente, y la W local representa $A_y$, no todas las posiciones que fallan con z. Asimismo P es el subconjunto de plazas compatibles con todos los puntos a mover. La hipótesis hnext tiene precisamente ese alcance. El mapa de colocación da y a la hoja, z al antiguo ocupante de y e inyecta los obstáculos en las nuevas plazas. Las hipótesis de no solapamiento, independencia y contactos se deducen en la aplicación de la definición de las tres colecciones y de la elección de y sin p entre sus obstáculos. El lema cubre el traslado simultáneo, sin formalizar por sí solo el recuento que fuerza las plazas. Lectura de código sin recompilación adicional.
