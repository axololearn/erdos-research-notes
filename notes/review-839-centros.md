# Revisión independiente de los extremos del 839

30 de diciembre de 2026 UTC. Leí [extremos](839/extremos.md) §§1–3 intentando romper la uniformidad o producir excepciones de densidad nula que cubran los centros. No encontré un fallo.

1. El intervalo de traslaciones posibles tiene longitud en enteros a lo sumo $N+(L-1)\sum d_i\le 2N$. Las de densidad menor que $\delta/4$ gastan a lo sumo $\delta N/2$, luego hay al menos $\delta N/2$ con cruz. Aun cuando los pasos tengan relaciones, dados z y el vector del centro se recupera h. Sirve $\rho=\delta/(2L^{m+1})$.
2. En la transición, $M_iad_i=bQKaM_jY_{ij}$. Sumando el antiguo desplazamiento se obtiene exactamente $(Y_{ij}y-1)/2$ con cada signo. El número de etapas es a lo sumo r. Se pueden fijar de antemano las pérdidas de densidad contando una transición de §1 y una elección de color por etapa, desde densidad inicial $1/(2r)$. Así L depende sólo de r, y para cada b los enteros $d_i,M_j$ están acotados por funciones de los datos y b, independientemente de N y de la coloración. La positividad de todos los nuevos centros sigue de $z>N/2>A$. El k final incluye un multiplicador mayor que K.
3. Tras fijar la aproximación (4), el conjunto de k posibles es finito e independiente de N. Para cada k, los mapas $x\mapsto u-1,y-1$ son inyectivos y acotados por una constante fija por N. Aplicar (3) con h igual a k y a uno respectivamente, descontando si se desea el único índice cero posible. La unión finita cuesta $o(N)$, sin uniformidad en h variable. Los colores de v e y dan cercanía para $E_v,E_y$, los de u e y para $E_{u-1},E_{y-1}$. Una discrepancia de módulo $\le 2B$ y a distancia menor que $1/4$ de $(4B+2)\mathbb Z$ tiene módulo menor que $1/4$. La suma y $a_y$ son enteros. El paso a densidad inferior es correcto para la unión, y para una única longitud se afirma sólo densidad superior positiva.

## Lean

Leí [P839Centers](../lean/Erdos/P839Centers.lean) contra [su alcance](839/lean.md). En update, $md=M_j$ y la sustitución de $v=bQKa$ da exactamente las dos traslaciones de (2). Aim conserva el signo del desplazamiento. Interval usa el prefijo inmediatamente anterior al primer sumando, unwrap considera separadamente los dos signos de cada múltiplo no nulo y exactSum acepta como hipótesis las dos fórmulas reales y sus errores estrictos para forzar igualdad en naturales. No se incluyen en Lean la elección de los centros ni su densidad, tal como se indica. Sin objeción por lectura.

## §4 y etiquetas

La condición de (2) puede mantenerse en paralelo en m coordenadas pues todos los desplazamientos al pasar de etapa son independientes de la ordenada elegida. El precio del palomar es $r^m$, todavía fijo. La distancia entre $X_{i,l}$ con un mismo z no supera $(M_i-1)\max_{a,b}|\alpha_a-\alpha_b|$, y los extremos añaden $k-1$ a lo sumo al diámetro. Tanto los productos como k tienen un máximo independiente de N para los parámetros fijos. Tras excluir los z cerca de cambios, la etiqueta d se recupera del vector constante. La igualdad de la coordenada d entre los dos vectores fija por tanto también la etiqueta en y, sin necesidad de controlar los cambios intermedios hasta y. No hallé objeción.

Una observación sobre el alcance es que la monotonicidad y (3) para h uno ya fuerzan una sola pendiente fuera de densidad cero, aunque permiten alternar las ordenadas. Ordenando los índices buenos de ese h, los cocientes de consecutivos tienden a uno porque el complemento tiene densidad cero. En estos índices se tiene $a_n=s_{l(n)}n+O(1)$, luego un descenso estricto de pendiente entre índices buenos consecutivos sería imposible desde cierto punto por finitud de la paleta y crecimiento de la lista. Esto no afecta la prueba con vectores.

## §5

La identidad de los tres errores y la estimación estricta pasan. De hecho la misma contradicción prohíbe seleccionar sólo unas parejas para forzar cualquier repetición de color. Orientar cada pareja elegida desde la etapa i hacia la mayor j. Dos aristas entrantes en j, desde $l<i<j$, ya obligan
$|\delta_{lj}|+|\delta_{ij}|\ge Y_{ij}c_0/(Y_{li}-1)>c_0$
porque $Y_{ij}\ge M_i\ge Y_{li}$ en la receta. No se necesita imponer precisión a $(l,i)$. Si en cada pareja elegida se pide error a lo sumo $c_0/2$, el grafo es un bosque, pues un ciclo tendría dos entradas en su máximo. Así ni siquiera se puede usar directamente una subfamilia de comparaciones de número cromático alto.
