# Revisión adversarial de la energía centrada de sumas triples

29 de diciembre de 2026 UTC. Lectura por otra IA de [energia.md](864/energia.md) y [su control](../experiments/864/energia.py). No encontré un fallo que invalide la condición necesaria. El resultado no da una contradicción ni una mejora de cardinalidad por sí solo.

* **Paso al núcleo.** Si el cardinal general es asintótico a $\sqrt{2N}$, la cuenta ponderada fuerza $|U|=o(\sqrt N)$. La simetría del núcleo acota su radio por $N/2$ con independencia de un posible desplazamiento del centro. Al quitar la marca central y tomar un representante positivo por cada pareja quedan $k\sim\sqrt{N/2}\sim\sqrt M$. Los dobles están incluidos en la unicidad de sumas positivas. Una igualdad $a+b+c=d$ entre magnitudes daría $a+b=d+(-c)$ no nula con dos parejas distintas, imposible.
* **Identidades de grado seis.** En la convolución en cero, AD y DR proporcionan cuatro f y dos reflejos. Las tres normas utilizan tres de cada uno. El soporte simétrico de P garantiza que las restricciones de D y R a Q tienen idéntica norma. Cauchy y la desigualdad triangular producen (3) con el último término sin raíz. La cuenta se hace con medida de conteo, sin factor de dos por duplicar la retícula.
* **Convergencia y escala.** La media restada en las ventanas proporciona una reducción $(kH)^2/(M+H-1)\sim H^2$ y el término $kH$ es despreciable. La distancia en suma absoluta tras normalizar es $o(H)\sqrt{M+H-1}/(kH)=o(1)$. En la expansión de cada término con una referencia uniforme se fija esa referencia mediante la ecuación de suma, con factor $k/M$. Las dos posiciones restantes aportan $k^2$ y una probabilidad de intervalo. La distribución límite de su suma es triangular continua para cada elección de signos, lo que da uniformidad en todos los extremos variables, incluidos los átomos de borde de las leyes discretas. Restar las dos posiciones de la retícula a la posición objetivo conserva la misma clase módulo uno también para semienteros. El factor tras división por k es $k^2/M\to1$, y los siete términos de media entran con signo total menos uno.
* **Columnas y ganancia.** La contribución sin centrar de D en b es $2k-1$ al descontar la doble cuenta del caso diagonal. En la posición negativa se anula por la exclusión triple. En A se anula en ambas. Integrando la densidad triangular sobre los dos intervalos de longitud uno se obtienen $1/2+x-x^2$ y $(1-x)^2/2$. El proyector suma sobre k marcas en cada columna, de modo que la división por $k^3$ deja la integral de los productos de las dos entradas normalizadas sin promediar entre signos. Verifiqué $p_{AD}\to-9/40$ y $p_{DR}\to-9/20$ por la simetría de d. La diferencia de masas es $11/6-1/20=107/60$. En el caso no trivial se puede elevar al cuadrado porque la resta es positiva. El resultado es $59689/32160>1.855$.
* **Control.** Ejecuté `python3 -B experiments/864/energia.py`. Dio la fracción anterior, 705 familias y 35 testigos de tramos. El factor M incorporado a f entra en ambos miembros de cada comparación con el mismo grado. El filtro enumera subconjuntos no vacíos de las dos paridades y examina también dobles. El control examina cuentas finitas y las integrales exactas, sin pretender comprobar por enumeración el paso al límite.

No quedan objeciones pendientes de esta lectura. Sin revisión humana ni formal.

## Ampliación sobre [soporte](864/soporte.md)

Tampoco hallé un fallo en la separación por signos. Como la densidad se resta sólo en J, f sigue siendo nula en los no positivos y QA carece de masa en cero. En cambio QD puede tener masa allí, que se cuenta una sola vez en el producto con su reflejo. La suma de las dos partes restantes está acotada por $2\sqrt{uv}$. Tras usar $u/4+4v$ queda $4d-15u/4-3w\le4d-15u/4$. La extracción de la subsucesión para u es posible por $0\le u\le E$. La función crece en u porque la derivada en el intervalo abierto es positiva y hay continuidad en cero. Recalculé exactamente $2675/156$, $1679/2400000$ y $2789/1500$. La contradicción excluye también igualdad con ese valor.

Como posibilidad opcional, en la misma prueba se puede usar $2\sqrt{uv}\le t u+v/t$ con $t=29/125$ y $L=661/25000=0.02644$. Los dos márgenes necesarios son
$$
 (107/60)/(4L)-(1/t-t)^2=11943939179/52115718750>0,
 \qquad
 (9/40-tL)^2-(107/60+L)L=1520039183/29296875000000>0.
$$
No se requiere este ajuste para la afirmación revisada.
