# Qué se verificó en la caja de exponentes

30 de diciembre UTC. [Proposición y barrera](caja.md). Lecturas independientes de [las omisiones y el recuento](../review-51-caja.md) y de [las consecuencias sobre primos](../review-51-lisura.md). Ambas consideran preimágenes no libres de cuadrados y el factor dos. La posibilidad de evitar un conjunto finito prefijado de primos impares en el predecesor también se deduce del argumento anterior de Haytoumi, sin la nueva tasa. Son revisiones internas de IA.

## Parte formal

En [P51Box](../../lean/Erdos/P51Box.lean), las letras n y m representan enteros positivos con el mismo totiente. No se presupone que sean coprimos.

* valuation deduce la fórmula de la valoración del totiente con el indicador de pertenencia al soporte en la izquierda. cut separa los factores comunes.
* missing demuestra (2) con $t_p=v_p(n)-1$ para todo primo ausente y los predecesores como sumas de valoraciones. cost concluye que la suma de costes de las bases nuevas no supera el número de bases ausentes si n es impar y cada predecesor de n tiene valoración binaria uno. La base dos, si aparece a la derecha, aporta cero. No se requiere la cota del candidato mínimo.
* rounding acota la suma de los restos para una coordenada sobre un conjunto finito. Para aplicarlo se descarta la base dos y se incluyen también las bases impares con vectores redondeados nulos.
* bits y lists dan una segunda cuenta de las listas, incluyendo la vacía. Si $L(j)$ es su número con presupuesto j, separar la vacía y clasificar por coste $j-i$ del primer vector da $L(j)\le1+\sum_{0\le i<j}U_{j-i}L(i)$. El lema recibe esa recurrencia y $U_h\le U^h$ con $U\ge1$, y demuestra $L(j)\le(2U)^j$. Para aplicarlo se pueden poner $U_h=0$ con $h>s$.

Permanecen en papel la construcción de la caja y su cobertura, la estimación de los coeficientes binomiales y de las series, los pasos en x y las consecuencias analíticas.

## Experimento

Ejecutar `python3 experiments/51/box.py` desde la raíz. El [programa](../../experiments/51/box.py) genera los primos por divisores de cada objetivo y división de prueba hasta la raíz, y recorre todos los soportes en orden creciente con cada potencia permitida. Para los primeros 400 enteros coteja la presencia y unicidad del entero de partida mediante la definición de φ. En seis cajas comprueba para cada preimagen la identidad de totientes por productos, el coste total, (2), la pertenencia a la lista para cada D y los márgenes de redondeo. Verifica (1) con enteros para la fracción más amplia de omisiones.

Las columnas de la [salida](../../experiments/51/box.txt) son, en orden, P, T, D, cantidad de semillas, número total de preimágenes, semillas abaratadas, semillas con al menos una omisión, primos disponibles antes de discretizar y recuentos por coste al discretizar. Por ejemplo, con $P=\{3,7\}$ y $T=4$ se pueden abaratar las dieciséis semillas, aunque en las dos cajas de un solo primo ensayadas sólo se puede abaratar una de cada caja. La escasez que necesitaría el criterio final no se observa en los ejemplos de varios primos. Estos datos no se extrapolan.
