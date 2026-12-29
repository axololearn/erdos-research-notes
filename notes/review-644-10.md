# Revisión independiente del límite 77/100 para la propiedad (8,2)

29 de diciembre de 2026 UTC. Lectura adversarial por IA del [manuscrito](644/limite77.md), [programa](../experiments/644/band77.py) y [datos](../experiments/644/band77_masks.json). No encontré defecto invalidante. La afirmación es una cota superior para ocho miembros. No da la existencia del límite ni resuelve siete. No verifiqué prioridad bibliográfica. Sin arbitraje humano ni formalización.

## Elección de la tercera fila y prueba negativa

En $0.390\le d\le0.450$, los dos tamaños de prohibición, antes del redondeo y en unidades de k, son $0.61-d$ y $0.16$. Ambos están entre 0 y $1-d$. Como $(1-d)k$ es entero, los techos también caben. Incluida la intersección inicial, el coste es a lo sumo $0.77k+2$ y no queda punto triple. Las dos nuevas intersecciones, en el orden original, miden a lo sumo $0.39$ y $0.84-d$. Esta última cota baja hasta exactamente $0.39$, por lo que después de ordenar basta garantizar el máximo a lo sumo $0.84-d$ y el mínimo a lo sumo $0.39$. En las otras etapas el máximo es a lo sumo $(1.23-d)/2$. En ambos casos la elección se hace antes de ordenar, sin exigir que d sea el mayor.

Como intento de detectar cobertura espuria, al cambiar sólo esta etapa por la elección simétrica sí apareció un punto no cubierto. En efecto $(x,y,z)=(243,235,235)/600$ con $d=x$ cumple $2y+d\le1.23$ y todas las medidas exceden 0.39. En cada una de las 26 regiones fijas, el máximo de $243a+235b+235c+600e$ sobre sus cortes es positivo, con mínimo de dichos máximos igual a 100. No hay pruebas adaptativas en esta etapa. El cambio asimétrico excluye este punto porque las tres coordenadas exceden 0.39. Esto demuestra que el cambio de elección sí importa en el catálogo dado.

## Segunda codificación

Guardé el [verificador autónomo](../experiments/644/recheck_band77.py). Ambos programas requieren Python 3.10 o posterior con z3-solver. Desde la raíz, sin optimización, ejecuté

    python3 -B experiments/644/band77.py
    python3 -B experiments/644/recheck_band77.py

Huellas SHA-256 de la versión revisada, por orden del manuscrito, programa original, archivo de datos y programa de contraste

    67f92ddadd9abf5311fe9e84aa46400724392c82da00837a23f337121cdf201b
    5c423dfef0f587d8d2f0956165fc3b791d56941e56899de77537c58234fdbe38
    0ea0516beb01995dfdfafdf18c8aec9f52397be91119ea8a4267da270077f6fb
    c14468a7ea15fa405200d7a08f63aa37b70ac437eaa26bb169348a84cff74765

Recalculé por eliminación de Gauss racional todos los vértices de las 26 regiones. Los tamaños fueron 4, 6, 8, 8, 9, 10, 8, 8, 13, 11, 11, 12, 9, 9, 13, 12, 15, 13, 10, 11, 8, 16, 15, 18, 12 y 22, en total 291 con multiplicidad. Verifiqué las máscaras de P, generé las de Q completas, sin descartar superconjuntos, y planteé el dual del reparto fijo. Cinco precios no negativos de suma uno y seis variables de coste acotadas superiormente por el precio de cada máscara de su clase no permiten exceder el coste ponderado 77/100 en ningún vértice. Es equivalente a la factibilidad por separación de los vectores de carga más el ortante. La interpolación en cada región conserva masas y cotas de carga. En la verificación original, descartar superconjuntos es válido porque tomar una submáscara dentro de la lista no añade carga ni rompe la propiedad de corte ni introduce un bit prohibido.

Para cuatro precios generé las direcciones primitivas con entradas de 0 a 4 cuya familia de normales ternarias perpendiculares tiene rango al menos tres. La caja basta porque un rayo está dado por menores de tres por tres y el valor absoluto de cada menor no excede cuatro. En efecto, por multilinealidad basta mirar matrices de signos. Al restar la primera fila a las demás, el determinante resulta múltiplo de cuatro y por Hadamard tiene módulo menor que seis. La enumeración da 101 direcciones, incluidas las de frontera pues las paredes coordenadas están entre las ternarias. Dentro de cada cono de comparaciones, todos los costes mínimos son lineales. El fracaso es una desigualdad estricta para algún precio o una subclase positiva sin máscara disponible. En las masas interiores se prohíbe el bit bajo y en las exteriores se ignora su precio.

Codifiqué las seis posibles asignaciones de las tres coordenadas a d y a las dos intersecciones sin ordenar. Usé complementos de celdas cerradas, ausencia sólo de la banda abierta previa y una única respuesta por prioridad con implicaciones de masa positiva para los prefijos. El segundo programa no importa el primero ni usa otros catálogos. Obtuve las seis respuestas de insatisfacibilidad con 5, 0, 6, 7, 4 y 2 pruebas. En ambos verificadores se confía en el decisor de Z3, sin prueba independiente de su corrección.

## Elecciones pendientes y cierre

Cada una de las tres prioridades contiene una fila entera. El prefijo pedido tiene a lo sumo k puntos y deja en cada clase a lo sumo la parte positiva del prefijo inclusivo menos T. Las respuestas pueden ser distintas para las diferentes prioridades, pero cada una se utiliza de nuevo para todos sus ensayos. El último paso tiene $u\le0.345$, de modo que $x=d$ y $y,z\le0.15$. Se cumple $0.77-0.595+0.245-0.30=0.12>0$ y $0.77-0.54+0.245=0.475<1$. Caben los dos techos y la masa residual de $Q_1$ es como máximo $1+x-0.245-T$.

Una pareja que corta las tres primeras filas sin punto triple necesita dos puntos de las seis clases según las combinaciones indicadas. La intersección de sus máscaras la destruye en al menos una de las cinco filas añadidas. Si una solución fraccionaria está en un vértice, su soporte tiene tamaño a lo sumo el número de masas positivas más las posiciones libres por el argumento de perturbación en ambos sentidos. Tras redondear hacia abajo, las unidades pendientes en una subclase son estrictamente menos que su número de variables positivas. Se añaden a lo sumo cinco puntos de coste por petición, dentro del presupuesto. La posible repetición de filas se resuelve ampliando a ocho miembros distintos. Menos de ocho miembros admiten transversal de tamaño a lo sumo siete.

Al final, $0.45+1/4=0.70<0.77$ y dividir la cuarta fila en cuatro partes sólo requiere cuatro filas adicionales. Para intersecciones de medida al menos $0.04$ en la zona pequeña, el máximo $0.595$ está incluido en la banda ya excluida. Por tanto las pequeñas miden estrictamente menos de $0.04$. La transitividad usa $2(0.595)-1=0.19>0.15$. Ampliar la intersección de dos representantes hasta $\lfloor0.405k\rfloor+1$ en la segunda fila corta todas las clases salvo, posiblemente, la primera. Así el umbral residual supera $0.365k+6$, suficiente para evitar cada tercio y después dos trazas de coste total menor que $0.32k$. Una traza vacía ya contradice la existencia de una pareja en la unión de las cuatro primeras filas. La comparación numérica con $7/9$ da exactamente $7/900$.
