# Revisión del experimento de Helly y contracción

29 de diciembre de 2026 UTC. Ejecuté `python3 -I -B experiments/644/helly.py` desde la raíz del proyecto y leí [el programa](../experiments/644/helly.py) junto a [la prueba de contracción](644/contraccion.md). El experimento es coherente con las propiedades finitas que comprueba. No verifica la parte asintótica, ni el proceso de minimización y selección de pruebas de entropía.

## Recálculo independiente

Volví a enumerar las familias sobre cuatro puntos con las palabras binarias de longitud 15 salvo la nula. Para las anticadenas sobre cinco puntos usé una ramificación por el máximo elemento aún disponible. Si se toma, se retiran todos sus subconjuntos y superconjuntos, y si no se toma se retira sólo él. Omití la familia vacía. Para comprobar Helly busqué directamente los conjuntos de a lo sumo m complementos que cubren el suelo y en los cuales cada complemento contiene un punto privado. Basta ese límite porque los puntos privados son distintos. Si no hay cubierta se toma la convención de valor uno del programa. Calculé las transversales buscando máscaras en orden de peso. Para la propiedad de siete se examinan las selecciones del mínimo entre siete y el número total de filas.

| Suelo | Familias | Con contracción, $b\ge2$ | Locales hasta siete | Locales con $b\ge3$ |
|---|---:|---:|---:|---:|
| 4 | 32767 | 31826 | 15327 | 0 |
| 5 | 7579 | 6893 | 6140 | 11 con $(b,h)=(3,4)$ |
| 12, ciclo | 1 | 1 | 1 | 1 con $(b,h)=(3,2)$ |

Los valores coinciden con la salida. El campo impreso como P7 comprueba la condición **hasta** siete, que para familias más cortas es más fuerte que la convención de siete exactas. El campo de contracción se calcula incluso para familias que luego no son locales.

## Ciclo y triples

Enumeré las palabras binarias circulares de longitud nueve sin dos unos consecutivos y sin tres ceros consecutivos. Son exactamente los independientes maximales de $C_9$, pues la primera condición da independencia y la segunda, maximalidad. Hay tres de peso tres y nueve de peso cuatro, con $3\cdot3+9\cdot4=45$ incidencias. Cada una de las nueve filas tiene peso cinco por simetría. La prueba de máscaras del programa incluye el par de extremos del ciclo, mediante el desplazamiento a la derecha en ocho lugares. Las nueve filas tienen intersección común en una subfamilia si y sólo si sus vértices forman un independiente. En caso contrario dos vértices consecutivos dan ya el testigo. Así $h=2$. La transversal equivale a colorear el ciclo, que necesita tres colores pero dos bastan para todo subconjunto propio. Para los diez triples sobre cinco puntos, cada pareja evita un único triple, su complemento. Las diez filas son por tanto necesarias para impedir dos puntos. El número de Helly es cuatro porque una cubierta minimal por parejas tiene a lo sumo cuatro miembros sobre cinco puntos y la estrella de cuatro parejas lo alcanza.

## Qué se ejercitó

En la contracción el código toma siempre la fila que minimiza la intersección restante. La comprobación usa la comparación entera $h|I'|\le(h-1)|I|$ y se detiene al llegar a $2|I|\le b$, verificando que existe una fila que evita I. El límite de iteraciones usa logaritmo en coma flotante, pero la aserción final de tamaño es exacta. Mi recálculo cambió el orden de desempate para las anticadenas. La variable de filas permitidas contiene toda la familia a lo largo de ese ensayo. No se comprueba la exclusión de filas por pruebas de entropía ni se ensayan todas las secuencias posibles de elecciones.

El programa comprueba el número de Helly en trazas no vacías de las familias locales. Para $h\le3$ controla la intersección de las trazas pequeñas en el sentido de que **las filas originales** de traza pequeña se intersectan. Si tres o menos no se intersectaran, la unión de sus trazas ocuparía menos de $b-1$ puntos y las filas que evitaran esa unión necesitarían al menos dos puntos, dando una segunda obstrucción de tamaño a lo sumo tres incompatible con la propiedad local.

## Rama no alcanzada en la corrida inicial

La segunda rama de la extracción de constantes cinco no se ejecutó ninguna vez en la enumeración inicial. Todas las familias locales ensayadas tienen $b\le3$, y la propia base forma parte de las filas grandes, por lo que $5\tau(\text{grandes})\ge b$. No debe atribuirse a la ejecución de esas aserciones una prueba de la rama restante.

Como control específico por simetría se pueden usar $B=\{0,1\}$, $C=\{0\}$ y las $\binom{25}4=12650$ filas de 21 puntos en $V=\{2,\ldots,26\}$. La familia de V necesita cinco puntos y cada seis de sus filas tienen intersección no vacía. Con C y B se tiene $b=6$ y la propiedad de siete. Si se eligen siete filas en V, un punto basta para seis de ellas y queda un punto para la séptima. Si aparece B o C se puede tomar cero y un punto común de las restantes. Sobre la base B sólo la propia B es grande. Las otras filas incluyen el testigo vacío C junto a cualquiera de V. Sus trazas ocupan $\{0\}$ y, tras excluir las filas que lo cortan, queda la familia de V de transversal cinco. Este control no presupone una enumeración exhaustiva de las subfamilias del ejemplo.

## Actualización del programa con la segunda rama y T igual a siete

Volví a ejecutar el programa tras la adición de `test_second_branch()`. Las tres filas de la tabla siguen iguales y se añade

    T=7, second branch with an empty pair, 169911 surviving rows

La nueva prueba específica emplea $V=\{2,\ldots,32\}$ y la familia de todos sus 26-subconjuntos, además de B y C como antes. La máscara $2^{33}-4$ contiene exactamente los 31 puntos de V. El bucle sobre ausencias tiene $\binom{31}{5}=169911$ opciones, cada una evita precisamente esos cinco puntos dentro de V y cada 26-subconjunto aparece una vez. Los puntos del 2 al 7 inclusive dan una transversal de seis, y la enumeración de ausencias impide una de cinco. C obliga a incluir cero y éste ya corta B, por lo que $T=7$. Como $6\cdot5<31$, seis filas de V se intersectan. El argumento de siete de la sección anterior se aplica literalmente. Sólo B alcanza el umbral de traza $7/5$. La unión de las trazas de C y cualquier fila de V es C y todas las 169911 filas en V sobreviven, con transversal seis y cada intersección por parejas de al menos $31-10=21$ puntos. El control verifica así un ejemplo que usa la segunda alternativa. Su comprobación por máscaras y simetría es independiente de la rutina general de enumeración, que sigue sin pasar por esa rama. No encontré fallo.
