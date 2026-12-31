# Segunda revisión de los rangos pequeños del 719

31 de diciembre UTC. Desde [la primera tanda](relevo.md) sigue pendiente $3\le r<12287$ sin hipótesis adicionales. Se escribe $k=r+1$. Hay dos metas distintas.

* Para la pregunta de Erdős y Sauer hay que controlar $|G|-r\nu$ con el número de Turán, donde se empaquetan símplices sin repetir caras.
* El principio suficiente $\tau\le r\nu$ usa una cubierta de las filas. Es más ambicioso, sobre todo si se permiten listas arbitrarias de filas. En la primera tanda se trató el rango alto y se explicaron otras regiones ya conocidas. Véanse [los antecedentes de esta tanda](frontera3.md) y el [alcance de Lean](lean3.md).

## Resultados y controles

1. [Reloj](reloj.md). Bloques de $k+1$ puntos con todas sus filas. Se admiten solapamientos regulares de multiplicidad arbitraria y pocos bloques con ciclos cortos en su vecindad. La independencia de ramas entra al calcular cómo se consume cada cara por propuestas sucesivas. [Ramas](../review-719-ramas.md), [verificación del rango finito](../review-719-reloj.md). Desde la raíz se repite con `python3 -O experiments/719/reloj.py`.
2. [Giros](giros.md). Para completar simultáneamente cada fila liberada por varios dueños basta que en ciertas posiciones haya $\min(k,9)$ socios por pareja elegida. Hay una [versión mixta](../review-719-socios.md) y una eliminación provisional que evita aumentos de tamaño limitado. No se demostró la optimalidad en lo que queda después de esa eliminación.
3. [Obstrucción local](local.md). Incluso con todos los símplices, hay empaquetamientos que pierden tamaño ante cualquier sustitución que retire entre uno y $c\log m$ originales, cuya cubierta requiere casi km caras. El máximo global es mucho mayor y estos ejemplos satisfacen $\tau\le2\nu$. [Bosque y Lean](../review-719-bosque.md), [sombra](../review-719-sombra.md) y [conteo independiente](../review-719-local-conteo.md).
4. [Huecos](huecos.md). En un óptimo directo de Erdős y Sauer, con desempate por $\nu$ mínimo, las ausencias con un solo completador se pueden intercambiar por sus ayudas conservando exactamente todas las filas. En ternas esto impone dos familias distintas de enlaces sin triángulos ni cuadrados. [Singulares](../review-719-singulares.md) y [cuñas](../review-719-cunas.md).
5. [Alternar](alternar.md). En un mínimo que viole el principio de cubierta hay una condición de bosque para las caras de multiplicidad dos que impide ciertos perfiles de grados. Si ninguna cara tiene multiplicidad baja el método no restringe. [Ciclos](../review-719-ciclo.md) y [vecinos raros](../review-719-raros.md).
6. [Órbita](orbita.md). En cada mínimo de cubierta de triángulos de una gráfica, las privadas de las aristas singulares forman un empaquetamiento. En dimensiones mayores hay una cuenta exacta para los choques de las privadas y las dobles, en media sobre una componente cualquiera de cambios de las cubiertas mínimas. La prueba más corta empieza en §1 y sigue directamente con la clasificación de pares de §6 y la ley condicionada de §7. La aplicación a la función de Erdős y Sauer está en §8. Por ejemplo, en ternas la cota $3U\le I_++D$ con U singulares, $I_+$ ayudas y D dobles se consigue sin cambiar la familia de símplices de un óptimo con el desempate de [huecos](huecos.md). [Dobles y aplicación](../review-719-dobles.md), [inversión y condicionamiento](../review-719-inversion.md).

## Punto pendiente

El primer paso de [órbita §7](orbita.md) sirve con Z de tamaño arbitrario. Toda fila exterior que requiera una cara en Z la determina de manera única. Tras pagar esas caras forzadas se obtiene un problema de cubierta mínimo sobre las filas que quedan. Si $|Z|=r+3$, las filas tienen como complementos parejas en Z y las caras tienen como complementos ternas. Haría falta clasificar cuántas caras con tres privadas puede haber en las cubiertas óptimas de esas parejas por ternas, y cómo cambia el conteo al condicionar en una componente. Las limitaciones principales son la falta de datos sobre altas multiplicidades y la imposibilidad en [ciertos ejemplos de triángulos](../167/privadas.md) de conseguir el empaquetamiento deseado con sólo las privadas de una cubierta mínima. Tampoco se obtuvo un contraejemplo a la descomposición.

## Comprobación pequeña de la ley condicionada

Ejecuté `python3 -O experiments/719/orbita.py` con [este programa](../../experiments/719/orbita.py). Para cada r forma un conjunto activo canónico de tamaño m para cada $0\le m\le r+2$, también las tallas que una estructura particular no permite. Enumera todas las elecciones mínimas de parejas que cubren esos índices y forma las componentes con los cambios interiores de una singular. Comprueba por componente la identidad (6) de órbita y los casos de paridad y talla uno. Las cantidades agregadas son

| r | patrones | componentes |
|---:|---:|---:|
| 2 | 14 | 7 |
| 3 | 48 | 8 |
| 4 | 82 | 23 |
| 5 | 416 | 24 |
| 6 | 645 | 129 |

Esto sólo comprueba el modelo de pares para esos rangos. La reducción al modelo y la prueba uniforme son independientes de esta ejecución.
