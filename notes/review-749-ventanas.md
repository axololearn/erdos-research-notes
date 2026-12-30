# Control de las traslaciones por bandas

30 de diciembre de 2026 UTC. [Criterio](749/traslados.md). Intenté invalidar la simultaneidad de las ventanas, la cuota común de traslaciones y la cota de representaciones mixtas. No encontré fallo con las hipótesis escritas.

## Escalas comunes

En el extremo alto, $(1+\theta)(1-3\theta)=1-2\theta-3\theta^2<1-\theta$. Por tanto $M/H\to\infty$ uniformemente aun redondeando. Para las elecciones de a del §2, tanto a como $t-a$ están entre $7X/16$ y $17X/16$, con espacio suficiente para descontar M. Se pueden contar intervalos enteros de longitud H completamente contenidos en las dos ventanas, con $H=o(X)$ en la primera y $H=o(M)$ en la segunda. La normalización de la suma por M en (2) es la de una variable aleatoria uniforme, no por el tamaño del grupo.

## Frecuencias

Para (4) basta tomar como centro una frecuencia del arco, o dar cota cero si no la hay. Al expandir los cuadrados, cada pareja de términos de B contribuye a lo sumo J por el número de realizaciones de su diferencia. La cota local superior aplicada a intervalos de longitud $2J$ fragmentados en longitudes H cuesta $O(J/\sqrt X)$ por a, también en los extremos. Se obtiene (4) al dividir por $J^2$. El total de los pesos w es el momento calculado con medida uniforme y (1) da el factor logarítmico al acotar dos de las cuatro potencias. El núcleo acotado por $1/(4M^2\|u\|^2)$ se integra con los pesos, cobrando el arco junto a cero por uno. Las dos sustracciones de promedios son contracciones porque los desplazamientos de ese cálculo se tomaron independientes.

## Cobertura y pegado

El cociente ocho corresponde a $P/X$. El fallo en una misma escala requiere el fallo de las R listas independientes, sin exigir independencia entre escalas. Tomar su unión es lícito porque el éxito se pidió para la cobertura por el conjunto de todas las traslaciones, aunque el grupo con norma pequeña pueda variar. Se fija primero el número de traslaciones y luego el coste del borrado. La ventana para $B_X$ corta sólo tres bloques diádicos. El término con cero da el segundo sumando sin trasladar y la ventana de cada banda lo incluye íntegramente. La última escala parcial se cobra por entera, lo que cuesta a lo sumo el factor dos en la pérdida.

En el tope, un origen de un sumando $z\ge t^{\delta/2}$ fuerza el índice de banda a un intervalo de razón acotada **en los exponentes**. Al contar las parejas de traslaciones fijadas se puede mayorar por todas las representaciones en A, pues el objetivo original se desplaza por una cantidad fija. En el caso pequeño se paga sólo por la banda del sumando grande, y el origen de éste determina el otro valor sin atender a su multiplicidad como imagen. El intervalo relevante tiene longitud $t^{\delta/2}< (t/4)^\delta$ para t grande. Así las pérdidas por fronteras se absorben en un número fijo de bloques y la condición local tras borrar sí alcanza. Queda abierta la existencia de un A de partida con esas tres propiedades.
