# Alcance de Lean para el 261

[Erdos.P261](../../lean/Erdos/P261.lean) contiene cuatro lemas. Los cuatro se compilaron el 30 de diciembre UTC. Las cuatro declaraciones usan sólo propext, Classical.choice y Quot.sound.

* En [ramas §2](ramas.md), flip comprueba que se mantiene la divisibilidad al invertir uno de los bits libres de posición a, dados su peso u y el factor complementario v del módulo.
* En [ramas §5](ramas.md), lift comprueba la suficiencia de la congruencia (4). Aquí $d=2^h$, $v=2^t$, b es el primer cociente y $A=\sum_a(h+a)2^a y_a$.
* survival prueba la inducción de la cota (5) a partir de hipótesis explícitas de primer momento y contracción por bloque. hit es la probabilidad acumulada de alcanzar M, mass la esperanza de Z en las ramas que aún no alcanzaron M, y stay la probabilidad de seguir en el intervalo abierto $(0,M)$ desde el inicio. En el paso inicial se cuenta a todos como aún no examinados. El paso de un bloque incluye examinar también su extremo inicial.
* En [bloques §1](bloques.md), balance comprueba que el exceso total coincide con la cantidad restada para $p=2^{m+1}$ bajo la igualdad que define n.

La construcción de los pesos, la combinatoria de sufijos, la interpretación probabilística, las sumas finitas, la programación de las familias de bloques, el certificado de 123 y las cotas asintóticas siguen en papel o en el programa enlazado.

[Erdos.P261Levels](../../lean/Erdos/P261Levels.lean) se compiló con los mismos tres axiomas en sus cuatro declaraciones. En [encuentros §1](encuentros.md), classes formaliza la reducción a tres clases de residuos para valores de v hasta siete inclusive. En §2, clip demuestra la disminución débil de la media truncada y strict_clip la disminución estricta al truncar en z para continuaciones de media z y cuenta no constante. En drift se suma sobre los puntos de truncación J y se prueba una disminución media de al menos una unidad cuando el peso de z es al menos el número de continuaciones. En la aplicación se toma C de tamaño 2^r y J desde 1 hasta M menos uno. Las razones de no constancia, la elección de pesos, el cálculo asintótico y las aplicaciones permanecen en papel.

[Erdos.P261Sweep](../../lean/Erdos/P261Sweep.lean) se compiló con los mismos tres axiomas en los siete lemas de [barrido](barrido.md). Se cubren el cambio de coordenadas (signs), la caracterización de salida inferior (exit_iff), las dos reglas para el interior (next_iff e interior_state), la simetría de estados complementarios (paired), el paso en módulo (abs_step) y el criterio del último puesto de inserción (insertion). La equivalencia por prefijos y colas, la mezcla de listas, la gestión de máscaras y los resultados de ejecución no están formalizados en Lean.

## Certificados por concatenación

[P261Blocks](../../lean/Erdos/P261Blocks.lean) compila y la consulta de axiomas da sólo propext en join, propext y Quot.sound en certify y sample, y los tres habituales en valid. Un bloque de m dígitos se registra por su entero binario $u=\sum_{i=1}^m b_i2^{m-i}$ y el momento $v=\sum_{i=1}^m i b_i2^{m-i}$, calculados por concatenación. En la definición formal Block se leen directamente la regla de un dígito y la de concatenación, sin usar suma indexada. Run es la recursión con dígitos 0 y 1 desde tiempo k, sin exigir cotas intermedias.

* join permite pegar dos recorridos consecutivos. certify obtiene un recorrido desde cualquier resto entero x hasta $2^m x-ku-v$ a partir de Block. En particular los mismos bloques ya probados se pueden compartir entre certificados con distinto instante de inicio. valid deduce las cotas de admisibilidad en el inicio si se cumplen al final, aplicable también a cada sufijo.
* sample verifica el recorrido desde el resto 2 a tiempo 2 hasta cero a tiempo 8 con la palabra 100101, que da la solución común para los índices 1 y 2.

Este mecanismo verifica con profundidad logarítmica la composición de una palabra dada como árbol equilibrado, pero el entero u sigue conteniendo todos sus bits. Sin una regla estructural que produzca los dígitos, la cadena común desde el cero en 302467994 hasta la salida ya exige 451482548 bits en codificación literal, antes de verificar el tramo de reunión de muchas trayectorias. No se generó tal certificado en Lean. Las cifras de [barrido §6](barrido.md) continúan dependiendo del programa C++.

## Fases de retornos

[P261Return](../../lean/Erdos/P261Return.lean) compila y las cinco consultas de axiomas dieron propext, Classical.choice y Quot.sound. En [retornos §3](retornos.md) las variables x, t, b, f de Lean representan la palabra W, el coeficiente $D+iH$, la fase actual y su momento F. phase representa la siguiente fase **multiplicada por c**.

* split descompone el salto en la nueva fase por B y su error.
* right_open y left_open excluyen el extremo correspondiente cuando el error supera el margen superior o queda por debajo de cero. unique concluye igualdad de dos palabras enteras cuyas nuevas fases se encuentran en un mismo intervalo semiabierto y tienen el mismo F.
* alternate prueba el cambio de signo entre el desplazamiento G y el error cuando la discrepancia en (4), multiplicada por A, es estrictamente menor que $(D+iH)|G|$ y $G\ne0$.

El control del desplazamiento, el uso de la expansión adecuada en (4), la inducción, las desigualdades asintóticas, los denominadores y la aplicación a soluciones finitas se demuestran en papel. Tampoco están formalizados los resultados de primera visita, acoplamiento y medida de Hausdorff.
