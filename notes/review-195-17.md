# Revisión de la distancia de Kendall por ternas

29 de diciembre de 2026 UTC. Revisión independiente de IA de [Kendall](195/kendall.md). No detecté fallo invalidante. Se revisa el argumento reproducido en la nota, sin atribuir novedad a los componentes cualitativos ni verificar una prioridad bibliográfica.

## Paridad exacta y separación

En la terna de paso impar mínimo d que contradice la preferencia de los vecinos, los puntos interiores de paridad opuesta a la del centro tienen reflejo y distancia menor que d. Todos quedan del lado prescrito respecto del centro. Ambos extremos quedan del otro lado. Por ello, leídas de izquierda a derecha, la primera y última comparación a distancia dos entre los puntos de paridad de los extremos tienen signo contrario. El número de esas comparaciones es d, impar, y la alternancia exige el mismo signo. El caso d igual a uno sólo fija la preferencia y no entra en esta contradicción.

En el argumento asintótico, si el último de los primeros pares siguiera al primero de los últimos impares, cortar inmediatamente antes de aquél deja menos del tamaño de un grupo de pares a la izquierda y a lo sumo un grupo de impares a la derecha. La cuenta es menor que $\eta m$ para m grande. Lo mismo vale con los signos intercambiados. Así las cuatro poblaciones exigidas realmente contradicen una separación por paridad dentro de una sola clase que las alcance.

Comprobé la identificación de las fracciones en la suma de varianzas. Para denominador reducido l hay a lo sumo $Q/l+1$ múltiplos y cada peso es a lo sumo $1/Q$, por lo que el peso total es a lo sumo $3/l$ para $l\le2Q$. Los arcos para un bloque de denominadores son disjuntos salvo fronteras de medida nula. La integral de la derivada absoluta de $|G|^2$ es a lo sumo $4\pi m|D|$ por Cauchy y Parseval. Así la suma geométrica da el lado derecho de (3). Los residuos perdidos por los cuatro grupos son $O_\eta(Q^2/Y)$ frente a $\gg Q^2/Y^{1/3}$. Se fija Y antes de tender m a infinito. Una terna de paso h elimina sólo $O_Y(1)$ clases, pues cada cociente entero $h/q\le m/Q$ determina q y el primer término determina su residuo. Los pasos en índices de la clase usados en el argumento exacto son impares o dos, de modo que todos los pasos prohibidos se contaron.

## Cuantificación de las excepciones

En la aplicación a las dos paridades de $[0,6m]$, el doble del máximo índice se representa dentro de $[0,12m]$ incluso al sumar el desplazamiento uno de los impares. Las operaciones sólo usan pasos de valoraciones cero, uno o dos.

La multiplicidad en la prueba de etiquetas pesadas está acotada absolutamente. Para cada etiqueta se pierde a lo sumo $4|E|$ valores de v en las dos direcciones combinadas. En una terna cargada a los tres primeros términos, u es uno de los dos iniciales y v el otro. Si se carga a los tres últimos, u es su primer término y el valor v se recupera por reflexión. La pérdida del factor m al pasar de ternas a etiquetas queda compensada en el último paso por la cuenta de parejas en los tres puestos de una terna. La regla del hijo anterior o posterior se usa en la dirección correcta. Si y precede a los dos extremos tarde, todos los miembros del otro hijo que sigan al extremo anterior están también después de y. El caso contrario invierte todos los signos.

## Niveles y corolario

Las comparaciones de cada nodo son independientes de las de sus descendientes, por lo que se obtiene un único árbol que cumple las cotas simultáneas. El extremo $r+12qm$ no excede $12N$, y no se vuelve a cobrar una misma terna dentro de un nivel. En la otra dirección una pareja puede estar en a lo sumo dos posiciones consecutivas de ternas con ese paso. Las cuentas del corolario sirven ya con $m=1$ y dan al menos $mN/8$ comparaciones erróneas para cualquiera de las dos preferencias. La obligación de ternas no resuelve la extensión en orden a cuatro términos.

Sin verificación humana ni formalización.
