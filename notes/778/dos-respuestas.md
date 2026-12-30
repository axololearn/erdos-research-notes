# Cruce de las respuestas adyacente y disjunta en el juego de grados

30 de diciembre de 2026 UTC. [Erdős 778 (iii)](frontera2.md). Para el pago $F=\max+\min$ de las puntuaciones roja menos azul se usan los valores V y W de [intervalos](intervalos.md), según empiece rojo o azul. El objetivo de Alice es $F>0$, necesariamente $F\ge2$ en una posición real del completo por paridad.

Supongamos que en n gana Alice pero en $n-4$ Bob, con $n\ge8$. En particular, esto es necesario para el menor contraejemplo desde ocho si se han cubierto los órdenes anteriores desde cuatro. Para fijar las hipótesis no se necesita usar el cálculo publicado sobre los órdenes hasta veinte.

**Dicotomía de respuestas.** O bien Alice tiene una respuesta ganadora en forma de camino rojo, rojo, azul o en forma de dos aristas adyacentes de distinto color y una roja aislada, o bien tiene **a la vez** una respuesta triangular y una respuesta de dos rojas adyacentes y azul aislada o una respuesta con tres aristas disjuntas. Las tres aristas se describen sin orden temporal. En la primera alternativa una misma forma sirve tanto con primera azul adyacente a la primera roja como con primera azul disjunta.

## 1. Reducción

Para que una forma sirva basta que el valor W sea positivo tras el prefijo rojo, azul, rojo. El estado sólo depende de las aristas usadas y de la suma de sus vectores de incidencia con signo. Por tanto se pueden invertir los papeles de las rojas en la secuencia, aunque no se pueda imponer una misma continuación de Alice con información anticipada. Cada roja puede ser apertura por simetría del completo.

Se excluyen dos formas.

* Si las tres aristas son una estrella con dos hojas rojas y una azul, Bob une con azul las hojas rojas. Agrupar el centro con la hoja azul y agrupar las dos hojas rojas entre sí. Ambas parejas suman cero y las dos aristas internas están jugadas. Entre las parejas quedan exactamente dos aristas libres.
* Si las dos rojas son disjuntas y la azul las une, Bob cierra un ciclo de cuatro en azul. Todos los vértices de ese ciclo han quedado con puntuación cero. Agrupar según las dos aristas rojas. Entre las parejas quedan exactamente dos aristas libres.

En ambos casos emparejar las dos aristas libres entre grupos y, para cada vértice externo, emparejar sus dos aristas hacia cada grupo. Jugar la defensa de Bob del completo de $n-4$ sobre las demás aristas. Si Alice abre un par de aristas, Bob lo cierra. Si terminada la partida pequeña le corresponde abrir un par a Bob, mantener al menos una azul en cada par como en [la reducción de ficha](ficha.md). Ninguna suma de grupo supera cero y en los demás vértices se puede usar la comparación dentro del completo menor. Esto excluye la victoria de Alice en ambas formas.

Si la azul se encuentra con una roja y evita la otra, se tienen precisamente las dos formas de la primera alternativa. Si se encuentra con las dos, sólo quedan el triángulo tras las exclusiones. Si evita las dos, quedan las dos formas de la segunda alternativa para la primera azul disjunta. Alice necesita tener respuesta a los dos tipos de primera azul. Esto prueba la dicotomía.

## 2. Dos pruebas más para cada una de las respuestas mixtas

Si hay respuesta en camino rojo, rojo, azul, retirar de $K_n$ un ciclo de cuatro. Sean a y b dos vértices opuestos. Con puntuación $2\delta_a-2\delta_b$ en ese tablero se tiene necesariamente
$$
                         V=2,\qquad W=-2.                            \tag{1}
$$
En efecto, tomar las dos rojas desde a y una azul desde b en ese ciclo. Bob puede completar el ciclo desde b, dejando a rojo la primera jugada interior al tablero descrito. El intercambio de a,b es automorfismo y cambia el signo del vector. El margen máximo de cuatro de [intervalos (2)](intervalos.md) fuerza (1). La cuenta no supone que Bob tenga que completar ese ciclo.

Si hay respuesta de dos aristas incidentes de colores opuestos y una roja aislada, retirar las aristas $az,bz,uv$ sobre cinco vértices distintos. En el tablero restante, para **cada** vector t con
$$
             |t_i-t_u|, |t_i-t_v|\le1\quad(i\notin\{u,v\}),
$$
se tiene
$$
        V(\delta_a-\delta_b+t)=W(\delta_a-\delta_b+t)=t_u+t_v.        \tag{2}
$$
En efecto, tras la roja az y la azul bz, puede abrir rojo en uv y garantizar dos. Por intercambio de a,b y de colores puede abrir azul en la misma uv y garantizar menos dos. Aplicar [intervalos (3)](intervalos.md). En particular el tablero retirado tiene ambos valores cero si se elige de antemano cualquiera de los dos signos en cada uno de los pares $a,b$ y $u,v$ con puntajes opuestos de magnitud uno en cada par y cero en el resto. Esta última afirmación usa $t=\pm(\delta_u-\delta_v)$ y la simetría entre a y b.

El caso triangular da las identidades especiales de [triangular](triangular.md). Las restantes posibilidades no se han excluido. La prueba sugiere analizar (1) utilizando que ambos vértices con puntuación no nula siguen unidos por una arista libre, y (2) permitiendo fijar los signos en instantes distintos.

La [lectura adversarial interna](../review-778-respuestas.md) cubre las formas al retirar tres aristas y las dos comparaciones de valores.
