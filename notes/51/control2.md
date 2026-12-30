# Comprobación de la transferencia

30 de diciembre de 2026 UTC. [Resultado de soporte variable](traspaso.md), [variante de una elección](progresion.md), [lema de cofactores](rugosos.md).

## Lecturas internas

* [Criba y potencias](../review-51-rugosos.md), [elección de d y cuantificadores](../review-51-progresion.md) y [compatibilidad](../review-51-reserva.md). Se detectó que para y real el primo inmediatamente por encima puede satisfacer $q-1<y$. En todo el argumento se amplió el segundo intervalo desde $16M/17$ hasta $15M/16$ por la izquierda. Es suficiente porque $16(1-1/y)/17\ge15/16$ para $y\ge256$.
* Las dos primeras lecturas incluyen después el control de la lista de elecciones en [traspaso §3](traspaso.md), con ahorro de cualquier potencia fija en la masa de las excepciones. Las revisiones son internas con IA.

## Lean

[P51Transfer](../../lean/Erdos/P51Transfer.lean) verifica los niveles del promedio en progresiones en levels, la corrección para y real en endpoints y el margen de la sustracción en marked. En este último tomar P como la cuenta inferior de tuplas, E como el error por uso, cost como el coste principal en pares y loss como la pérdida de tuplas. Las suposiciones se satisfacen para y suficientemente grande tras fijar los parámetros.

En grouped se toma A como el conjunto de pares de una lista y un bloque con producto excepcional k, B como conjunto de módulos excepcionales, key como k, $w(k)=1/\sqrt k$ y $d(k)=d_{j+1}(k)$. El lema reagrupa, utiliza la hipótesis de cota de multiplicidad y aplica Cauchy–Schwarz. En select el conjunto D es ahora el de listas, w el peso de cada lista y f su suma recíproca de bloques fallidos. El lema transfer verifica la identidad de cada bloque antes de la aplicación de [P51Cut.exchange](../../lean/Erdos/P51Cut.lean).

No se formalizan las cotas de distribución, los resultados de criba, la estimación de las factorizaciones ordenadas, la construcción de los conjuntos ni el teorema asintótico.

## Dos ejemplos finitos

Ejecutar desde la raíz `python3 -BO experiments/51/transfer.py`. El [programa](../../experiments/51/transfer.py) y la [salida](../../experiments/51/transfer.txt) comprueban primero la agrupación de listas, incluidas las repetidas. Construyen después dos intercambios con $j=3$, $W=g=6$, $d_1=5,d_2=7,d_3=1$. Faltan tres y cinco en los dos enteros iniciales. En el primero se borra el dos de exponente tres, en el segundo ni siquiera se parte del dos. Se comprueba la igualdad exacta de los totientes en ambos casos mediante las factorizaciones. Los tamaños y límites se eligieron para inspeccionar las identidades y no son umbrales efectivos para la criba. Estos cálculos tampoco certifican minimalidad.
