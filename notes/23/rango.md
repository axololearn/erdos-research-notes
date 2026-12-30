# Segunda variación de las cargas de cortes óptimos

29 de diciembre de 2026 UTC. [Frontera](frontera.md). Sea G un grafo simple finito con masas no negativas $w_i$ de suma uno. Para cualquier vector real v y corte C, sea $Q_C(v)$ la suma de $v_i v_j$ sobre aristas sin cortar, contando cada arista una vez. Escribir $\beta(w)=\min_C Q_C(w)$. Esta sección no requiere excluir triángulos.

## 1. La condición simultánea

En la plantilla fija maximizar $\beta$ y en caso de empate maximizar $\sum_i w_i^2$. Hay máximo por compacidad. Restringir al soporte y trabajar sólo allí. Para los cortes activos, es decir los que logran el mínimo en w, poner
$$
 b^C_i=\sum_{j:ij\text{ sin cortar en }C}w_j,
 \qquad B_i=(b^C_i)_{C\text{ activo}}.
$$
Si $v\ne0$, $\sum_i v_i=0$ y $\sum_i v_i B_i=0$, existe un corte activo C con $Q_C(v)<0$.

En efecto, por expansión
$$ Q_C(w+tv)=Q_C(w)+t\sum_i b^C_i v_i+t^2Q_C(v). $$
Si todos los coeficientes cuadráticos activos fuesen no negativos, para t de ambos signos y suficientemente pequeño tendríamos coste al menos $\beta(w)$ en todos los cortes. Para los inactivos basta la brecha estricta y su finitud. Sigue habiendo masas positivas en el soporte. Pero la media de las normas al cuadrado para ambos signos aumenta estrictamente, contradicción.

## 2. Consecuencias

Sea F la unión de las aristas no cortadas por algún corte activo. Si U y V son dos conjuntos disjuntos no vacíos sin aristas de F entre ellos, las envolventes convexas de los $B_i$ para U y para V son disjuntas. De lo contrario, restar las dos combinaciones convexas produce un vector como el de §1, con productos no negativos en todas las aristas de F.

En particular los vectores de un conjunto independiente de F son afínmente independientes, separando signos en una dependencia. Si hay m cortes activos distintos salvo intercambio global de lados, esto exige
$$
                    m\ge\alpha(F)\ge\alpha(G[\operatorname{supp}w]).
$$
En efecto, por la primera variación de [Davis y Codex](frontera.md) una combinación convexa de las filas $b^C$ es constante. También se ve separando el origen de la envolvente convexa de sus proyecciones ortogonales al espacio de suma cero. Si el origen quedase fuera, una dirección daría primera variación estrictamente positiva en todos los cortes activos. Por tanto los $B_i$ están en un hiperplano de dimensión $m-1$. La condición de §1 sólo es necesaria para un máximo elegido con el segundo criterio.
