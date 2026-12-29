# Lectura de las mallas pequeñas y la excepción

29 de diciembre de 2026 UTC. Revisé [quintos §§3–5](982/quintos.md) y [grid.py](../experiments/982/grid.py), bajo las premisas de §§1–2. La verificación de los intervalos de chords figura en [la lectura anterior](review-982-chords.md). No hallé una objeción invalidante.

## 1. Intervalos y ángulos

La malla duplicada tiene 2g pasos. Medir respecto de la dirección de X fija una sola paridad para todos los puntos circulares, incluso al reducir un ángulo a la separación menor. La separación h da dos centros posibles excepto en 0 y g, y las cuerdas tienen pasos pares k positivos. Por tanto permitir todos los k y agrupar posiciones opuestas es conservador. Cuando $6k=2g$ se tiene coseno medio y las raíces son cero y dos veces el coseno de h. Si además h=k, roots quita la unidad y puede dejar un intervalo en torno a cero. Es una posible sobrecuenta y no una exclusión. La condición de extremo superior positivo mantiene cualquier radio válido.

La unión de intervalos cerrados se reinicia sólo tras una desigualdad estricta. Los máximos parciales que superan diez se auditan en cada intervalo, incluso cuando h ya fue visto, por lo que también se comprueban los extremos finales y todos los h de una componente grande. La conversión a sesentavos es exactamente $30h/g$. El uso de la parte entera de $2Q/3$ para el extremo superior es algo más exigente que la desigualdad real y el comprobador la satisface.

La lista alta tiene 13 posiciones posibles. Se pierde la dirección cero y al menos dos entre las cuatro de argumento ±4, ±6. Para la última afirmación, si los tres argumentos en el arco son $u<v<w$ con $w-u<\pi$, los dos requisitos de que la forma lineal soporte estrictamente al intermedio sitúan su normal entre $(u+v)/2$ y $(v+w)/2$ módulo una vuelta. Sigue dentro del arco en que X supera a toda la circunferencia. La lista baja tiene también 13 al contar 30 una sola vez. La normal que expone a X da valor positivo allí por interioridad de O. El arco de valores mayores incluye la dirección de X porque el radio es menor que uno, y tiene longitud superior a 15 sesentavos. Si contuviese a lo sumo dos posiciones candidatas, los tres intervalos máximos indicados serían de longitud 14, 12 y 14. Se pierden al menos tres aun si la componente certificada era un subconjunto de la lista completa.

## 2. Cómputo y eliminación de la fila final

Repetí el programa con las aserciones activas en los 212 valores pares desde 16 hasta 438. La única fila impresa como excepción es (22,6,58). Para $22\le g<110$ sólo superan nueve las mallas 60 y 84, con cotas brutas por paridad 13 y 8, 10 y 6 respectivamente. Las condiciones de bucle no omiten s grandes porque $4(s-1)<a$ implica $s<a$ en este rango.

Para a impar y una fila perfecta, la antipodal sería un blanco sin pareja, imposible. Las diferencias de los argumentos dobles de las filas perfectas pertenecen al grupo de rotaciones conservadoras y los dobles son distintos. Su cardinal queda por ello acotado por el orden del grupo, un divisor propio de a salvo en la órbita regular. En el caso regular se puede fijar g=2a. Así se justifican ambos caminos de audit. Para a par no se aplica la mejora de las filas impares.

En la excepción, (2) con J=41 da 61 y la cota de diez admite hasta 60. Por ello J≥42 y veinte filas como mínimo aportan dos entre veintidós. Una diferencia doble entre filas de la misma paridad está en 2G y pesa al menos veinte en r. Las proyecciones en la malla de tamaño g/2 pierden multiplicidad como mucho dos. Para g=84 al menos cinco pasos, incluida la identidad, llevan el total mínimo a 294, superior a 292. Para g=60 se llega a 222 y si las dos clases no superan catorce buenas la cota superior es 196. En otro caso las ocho proyecciones dentro de una clase de quince dan por diferencias el subgrupo de quince elementos completo, y la suma es al menos 302. Ninguna rama usa que las filas no buenas también tengan pérdida uno.

No se revisa aquí la obtención de (1), la elección del subgrupo o el argumento ciclotómico de §§1–2.
