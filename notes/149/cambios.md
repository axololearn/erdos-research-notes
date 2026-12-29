# Criterio de pesos que utilizamos

Seguimos el argumento de [Davis y Codex para 31 colores](https://itsdavis.com/solved-conjectures/results/erdos-nesetril/degree-five-31/), que emplea los cambios de [Liu, Wang y Shao](https://arxiv.org/abs/2612.33441). Escribimos su especialización con el color impar disponible en todo el grafo, dejando libre el número de pares de colores, y también la versión par. La técnica de cambios y la cuenta por subárboles son suyas.

Sea H simple y finito, $k=2q+a$, con $a\in\{0,1\}$, $q\ge1$. Considerar sólo los vértices de grado $d_x\ge k$ en H. Sean
$$
         w_x=\frac{1-\tau_x}{3q+a-1/3-d_x}.
$$
Exigir denominador positivo, $0\le\tau_x\le w_x$ y $\sum_{z\in N_H[x],\,d_z\ge k}\tau_z\le a$. Si toda clique de los vértices considerados tiene peso total a lo sumo dos, se puede colorear H con k colores.

## Particiones y cambios

Si falla, tomar un subgrafo inducido mínimo F no coloreable. Su grado mínimo es k o mayor y los grados en H siguen siendo cotas superiores. Omitir un vértice y repartir los demás en q partes bipartitas y, si $a=1$, una parte independiente I. Existe tal partición por minimalidad. Entre todas las particiones y omisiones maximizar la cantidad de componentes de orden impar en las partes bipartitas, después minimizar el número total de aristas de dichas partes. Usar siempre los subgrafos inducidos de F.

El omitido x tiene al menos dos vecinos en cada parte bipartita. Cuando tiene dos, añadirlo cierra un ciclo impar pues en otro caso se completa la partición. Sus dos vecinos están en un componente común. El componente obtenido es exactamente un ciclo impar. En efecto, de haber un vértice de grado al menos tres, elegir el más próximo a x. Está en todos los ciclos por x, pues hasta él hay grado dos, y los demás ciclos eran pares. Al omitirlo se restaura la bipartición. El componente original tenía el mismo orden que la unión de los que lo reemplazan, así que no se pierden componentes impares y se usan menos aristas. Es imposible. Por tanto el componente original era un camino de orden par. Se puede cambiar la omisión a cualquier vértice del ciclo. Cuando hay I, x tiene algún vecino en I y, si tiene uno solo, se puede cambiar la omisión a éste.

## Árbol

Etiquetar cada camino de orden par que sea componente de una parte bipartita inicial y cada elemento inicial de I por separado. A partir del omitido inicial como raíz, mantener para cada nodo de vértice su propia partición en que está omitido. Cada tal x visita todas las etiquetas a las que puede cambiarse por las dos reglas anteriores. Al visitar por primera vez una etiqueta, añadirla como hija de x y añadir como hijos de la etiqueta todos sus vértices en la partición de x. Dar a cada uno la partición después de cambiar a él la omisión. El nuevo camino o elemento de I hereda la etiqueta. Las visitas posteriores no cambian el árbol. Una etiqueta no visitada nunca cambió, así que sólo se añaden vértices nuevos. El proceso es finito. Sean U los nodos de vértice y m las etiquetas visitadas de I. En cualquier partición guardada las etiquetas visitadas llevan precisamente los elementos de U salvo el omitido. Dos versiones de una misma etiqueta difieren como máximo en un vértice por lado, al no poder cambiar dos veces en una rama.

Para una etiqueta de camino sea $t_0,t_1,\ldots,t_b$ el primer ciclo en orden, con primer visitante $t_0$ y b par. Cada visitante encuentra el ciclo sin algún $t_i$. Agruparlos en clases $D_i$ según este índice. Para $i>0$ los de $D_i$ están bajo el hijo $t_i$ de la etiqueta. Cada visitante ve sólo los dos extremos del camino en esa parte.

Dos clases consecutivas juntas forman una clique, incluidos los índices cíclicos. Si $x\in D_i$ y $z\in D_i\cup D_{i+1}$ son distintos y no adyacentes, en la partición de x cambiar la omisión a $t_{i+1}$. De los vértices originales que quedan en el camino, z ve un solo extremo del segmento $t_{i+2},\ldots,t_{i-1}$, que puede ser puntual. En efecto z veía sólo los extremos en su propia visita, y no puede ser un vértice del camino de x. Los únicos visitantes posibles del ciclo en estas clases son $t_i,t_{i+1}$, y x ve a $t_{i+1}$. Por esa vecindad z tampoco estaba en otro componente de la misma parte. El camino nuevo añade x, no vecino de z. En cualquier otro componente de la parte z ve a lo sumo un vértice, ya que no veía ninguno en su visita y sólo las etiquetas de camino pueden cambiar. Todos los componentes que toca son de orden par. Mover z a esa parte los une en un componente bipartito impar. Su salida de otra parte bipartita quita un vértice de un camino par, y su salida de I tampoco pierde un componente impar. Esto contradice la elección.

## Presupuesto

Sea W la suma de pesos de visitantes del camino y $M_i$ la masa de nodos de vértice bajo $t_i$, incluyéndolo a él. Para $f(x)=\min(1,x)$ se tiene
$$
           3(W-b)_+\le \sum_{i=1}^b f(M_i)- f\left(\sum_{i=1}^b M_i\right).
$$
Si $b=2$ todos los visitantes forman una clique. En otro caso, para $e=W-b>0$, emparejar las clases consecutivas salvo una muestra que cada clase pesa al menos e y por tanto a lo sumo $2-e$. También $e\le1$. Si algún $M_i\ge1$, los otros $b-1\ge3$ aportan al menos $3e$. Si todos son menores que uno, suman al menos $W-(2-e)\ge 2+2e$, que basta.

Para etiquetas de I el miembro derecho es cero. Al sumar, el total de miembros derechos no supera $\sum_{x\in U}w_x$. En cada nodo de vértice la masa truncada de su subárbol menos la suma de las masas truncadas de los subárboles hijos es a lo sumo su propio peso por subaditividad y al sumar aún hay que descontar la masa truncada de la raíz. Así el peso cobrado por los caminos no supera
$$
             |U|-1-m+\tfrac13\sum_{x\in U}w_x .
$$

Sea T el conjunto de quienes visitaron una etiqueta de I y sea Y el conjunto de los m elementos iniciales de I cuyas etiquetas se visitaron. Entonces T está contenido en las vecindades cerradas de Y. Todo visitante fuera de Y era inicialmente la raíz o estaba en un camino par y veía al menos un elemento inicial de I, o bien se podría completar la partición o aumentar el número de componentes impares. Un elemento inicial de I ajeno a Y nunca se mueve, así que si fuera vecino del visitante su etiqueta sería visitada al ser el vecino único. Por ello $\sum_{x\in T}\tau_x\le m$.

Cada parte bipartita sin visita cuesta al menos tres vecinos. El número de visitas a caminos desde x es al menos $3q+2a-d_x-{\bf1}_{x\in T}$. Al multiplicar por $w_x$ da al menos $1+w_x/3$ si x está fuera de T, usando $aw_x\ge\tau_x$, y al menos $1+w_x/3-\tau_x$ dentro. Se cobra en total al menos $|U|-m+\tfrac13\sum_{x\in U}w_x$, contradicción.
