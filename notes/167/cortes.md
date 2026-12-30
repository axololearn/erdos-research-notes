# Pérdida inevitable de los triángulos que cruzan un corte

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Sea F un grafo finito fijo de orden h con al menos un triángulo. En una coloración de los vértices con dos colores, mantener sólo los triángulos que no son monocromáticos. Cada uno tiene una arista monocromática, que sirve de marca única para reducir el empaquetamiento conservado a un problema de emparejamientos con colores distintos.

Escribamos $\nu_\times(F,\chi),\tau_\times(F,\chi)$ para los parámetros de la subfamilia que se conserva. Para el empaquetamiento y la cubierta se usan las aristas de F como recursos. El máximo por separado de cada uno en los cortes puede ser menor que el parámetro original. En [colores.cpp](../../experiments/167/colores.cpp) no apareció ningún fallo para la cubierta entre los grafos conexos hasta orden nueve. Esto no predice el caso general.

## 1. Copias aleatorias sin triángulos transversales

Para cualquier lista finita de estadísticas reales acotadas $f_j$ de una coloración de F y para cualquier entero fijo $g\ge3$, hay grafos G con m copias disjuntas por aristas de F, donde m tiende a infinito, con las propiedades siguientes.

* No hay otras aristas ni triángulos fuera de esas copias. El hipergrafo de sus conjuntos de vértices es lineal y no tiene ciclos de Berge de longitud hasta g, esto es, secuencias cíclicas de hasta g copias distintas, con vértices distintos que unen cada pareja consecutiva.
* Para **toda** coloración de G, si p es la proporción roja de sus vértices, la media de cada $f_j$ en las copias difiere en $o(1)$ de su esperanza en F con colores rojos independientes de probabilidad p. El error es uniforme.

En N puntos elegir independientemente $M=\lfloor N^{1+1/(2g)}\rfloor$ inyecciones uniformes de los h vértices. Para una coloración fija, la media de una estadística se desvía de su esperanza en más de $\varepsilon=N^{-1/(8g)}$ con probabilidad a lo sumo $2\exp(-c\varepsilon^2 M)$ por Hoeffding, omitiendo las estadísticas constantes. Multiplicar por $2^N$ y el número fijo de estadísticas todavía da $o(1)$. Muestreo con y sin reposición sólo cambian la esperanza en $O_h(1/N)$ para estadísticas acotadas fijas, por la probabilidad de colisión.

Para $2\le r\le g$, el número esperado de ciclos de Berge de longitud r es a lo sumo $M^rN^r(h(h-1)/(N(N-1)))^r=O_h(N^{r/(2g)})$. La longitud dos incluye las parejas con dos vértices comunes. Por Markov, con probabilidad tendiente a uno hay en total menos de $N^{3/4}$ ciclos prohibidos. Retirar una copia por ciclo altera las medias en $o(1)$ uniformemente. Mantener todos los vértices para que p no cambie. Un triángulo que usara dos aristas en la misma copia y la última en otra violaría linealidad. Si usara tres copias distintas produciría un ciclo de longitud tres. Esto prueba las dos propiedades.

## 2. Transferencia de los parámetros

Se tiene $\nu(G)=m\nu(F)$ y $\tau(G)=m\tau(F)$. Para ambos parámetros de cruce $a_\times\in\{\nu_\times,\tau_\times\}$ se puede conseguir simultáneamente
\[
 \frac1m\max_\chi a_\times(G,\chi)=\max_{0\le p\le 1}\mathbb E_p a_\times(F,\chi)+o(1).
\]
En efecto son aditivos por copias y la cota superior sale de la segunda propiedad. La inferior vale incluso sin término de error, por promediar coloraciones de todo G con la probabilidad p que maximiza la esperanza correspondiente.

* Para $F=K_4$, cada bloque bicolor da uno y dos respectivamente. Si la partición es de tipo uno y tres los triángulos conservados son los tres por el punto aislado del corte y no tienen una arista común. Con dos y dos se conservan todos. La mejor esperanza como proporción es $1-(1/2)^4-(1/2)^4=7/8$. Se tiene $\tau(G)=2\nu(G)$ exactamente, pero ningún corte retiene más que $7/8+o(1)$ de ninguno de los dos parámetros. Para toda unión sin triángulos externos de bloques de cuatro se alcanza al menos $7/8$ por promedio.
* Para $F=K_3$ la proporción es $3/4$. Este último valor es la cota universal óptima de retención de **empaquetamiento** al elegir el corte, pues un corte justo independiente retiene en media tres cuartas partes de cualquier empaquetamiento fijo. No se deduce esa misma cota inferior para la cubierta mediante esa cuenta.

Por el primer apartado, una demostración de Tuza que funcionase en los grafos G de la construcción para toda plantilla F se transferiría al caso general. No se resuelve así Tuza. Tanto los cortes de vértices como las [cubiertas mínimas](privadas.md) limitan las marcas disponibles.
