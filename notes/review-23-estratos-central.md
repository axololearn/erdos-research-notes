# Lectura del argumento de estratificación

30 de diciembre de 2026, 00:16 UTC. [Prueba revisada](23/estratos.md). [Comparación de fuentes](23/fuentes-tasa.md).

* Simetrizar el término que optimiza una capa independiente no condiciona en un corte elegido con conocimiento de las muestras. Se toma el supremo sobre todos los signos del complemento. La parte lineal de H es independiente del signo, por lo que su suma puede salir del supremo y tiene media cero.
* Un paso que podría perder la ganancia sería intentar aplicar contracción a dos módulos dependientes de un centro variable. Las últimas M coordenadas de los vectores de §2 sí controlan el salto. Si los centros difieren, la distancia entre las dos últimas partes es $\sqrt2 b_i$ y la diferencia de valores de h es a lo sumo $2b_i$. El coste de esas coordenadas involucra sólo $\sqrt{\log(2M)}$. Se puede fijar M antes de elegir la finura de los estratos.
* Después de condicionar en las muestras anteriores, el proyector puede depender sólo de la medida del complemento. La aproximación por filas de U sigue en el subespacio de ese proyector. Como las muestras de la capa activa son independientes de las anteriores, basta la dominación en media de (3) para aplicar Cauchy a las sumas de normas.
* La primera versión usaba $J=O(\log n)$ por la cola geométrica, que no se deduce al extender la conclusión a capas de raíces sumables. Comuniqué la objeción. Ahora se conservan sólo las capas de masa al menos $1/n$. La convergencia dominada de §4 prueba simultáneamente las dos cotas necesarias sobre J y sobre el coste de la masa descartada. Con ello se resuelve la objeción.

No encontré otro impedimento en esta lectura. Queda sin determinar si la constante B alcanza el valor del pentágono.
