# Una región de tamaño k más defecto y uno

29 de diciembre de 2026. [Comparación con Zhao y otros antecedentes](frontera.md).

**Lema.** Sean $q\ge1$ y $k\ge64q$ enteros. Sea T un árbol de k vértices con clases A y B de tamaños $a\le b$. En cualquier grafo J de $k+q+1$ vértices basta tener $a+7q$ vértices de grado al menos k para contener T.

En particular, en una separación del 580 sin conexiones de L a R, si $|L\cup S|=k+q+1$, basta que en L haya $a+7q$ altos. El caso $q=0$ basta con a por inserción directa.

## Preparación

Seleccionar un conjunto U de $a+7q$ altos en J. Cada uno se pierde a lo sumo q puntos distintos de sí mismo. Sea F el conjunto de puntos de B cuyo grado en T supera $b/(4q)$. Como $b\ge32q$ y la suma de grados menos uno en B es $a-1$,
\[
 |F|<\frac{4q(a-1)}{b-4q}\le\frac{32q}7<5q,
\]
donde para $a=1$ se toma directamente $F=\varnothing$. Denotemos por $\ell$ el número de hojas de T.

## 1. Si hay al menos q hojas

Posponer q hojas cualesquiera. Enviar a U los vértices no pospuestos de A, los de F y los padres en B de las hojas pospuestas de A. En total hay a lo sumo $a+6q$ vértices de este bosque inducido, por lo que se asignan creciendo desde una raíz de cada componente. Siempre quedan al menos $q+1$ puntos de U y el padre excluye a lo sumo q.

Quedan j puntos no pospuestos de B, con $j\ge b-6q$. Son independientes y todos sus vecinos ya están colocados en U. Entre las $j+2q+1$ plazas libres cada punto pierde a lo sumo $q d_T(v)\le b/4$. Le quedan al menos $3b/4-4q+1\ge b/2$ opciones. Para Hall sólo restan los conjuntos de tamaño $f>b/2$. Alguno de sus vértices tiene grado a lo sumo dos por la suma $a-1$ de excesos, así que tiene al menos $j+1$ opciones. Se completa la asignación. Las q hojas se añaden de una en una porque todos sus padres están en U.

## 2. Si hay menos de q hojas

Se tiene $b-a+1\le\ell$, sumando grados en B, luego $a\ge31q$. Llamar difícil a un punto de $J-U$ que carezca de al menos $a/4$ de sus posibles vecinos en U. Hay a lo sumo
\[
 4q|U|/a\le 5q
\]
difíciles. Excluimos de las plazas de inserción los $q+1$ puntos de $J-U$ de menor número de vecinos en U, deshaciendo empates a voluntad. Hay suficientes, pues $|J-U|=b-6q+1$. Ordenamos los difíciles restantes por grado creciente en U. El i-ésimo, contando desde uno, tiene al menos
\[
 |U|\frac{i+1}{q+i+1}\ge 2i
\]
vecinos en U, ya que entre él y los $q+i$ anteriores se pierden a lo sumo $q|U|$ incidencias.

Buscamos en T puntos de B de grado dos con ambos vecinos en A de grado dos, ninguno de estos últimos adyacente a F. En todo el árbol hay a lo sumo $2\ell$ puntos de grado distinto de dos, y la suma de sus grados es a lo sumo $4\ell$, pues el exceso sobre dos en los de grado alto suma $\ell-2$. Se descartan por tanto a lo sumo $2\ell$ puntos de B por su propio grado y otros $4\ell$ por el de algún vecino. Si un vecino de grado dos toca F, su otro vecino en B es único. Se pierden así a lo sumo $3\ell$ más, por la suma de grados de los vértices de F, todos de grado mayor que dos. Hay al menos $b-9\ell\ge23q$ centros disponibles. Cada elección suprime a lo sumo otros dos por compartir un vecino, de modo que se obtienen $5q$ caminos de dos aristas disjuntos por vértices.

Para cada difícil restante se elige uno de estos caminos y se envía su centro al difícil. Los extremos se colocan en U según el orden de los difíciles. Al llegar al i-ésimo se han ocupado $2i-2$ puntos y hay al menos $2i$ opciones. Los extremos colocados en A son aislados en el bosque inducido por $A\cup F$, por construcción. Se puede completar por tanto la inserción de este bosque en U igual que en §1.

Quedan j puntos de B y exactamente j plazas, pues se excluyeron $q+1$ definitivamente. En este caso $|F|\le\ell$ porque todos sus vértices tienen grado mayor que dos. Como se han ocupado fuera de U a lo sumo $5q$ plazas difíciles, se tiene $j\ge b-6q$. Cada punto de B pendiente pierde a lo sumo $b/4$ opciones ya que no está en F. En sentido inverso, cada plaza se pierde menos de $a/4$ imágenes de A, también si está en U porque entonces pierde como mucho q. Una plaza excluye pues a lo sumo $a/2+\ell$ de los j puntos por la suma de grados de las menos de $a/4$ preimágenes en A.

Por tanto cada punto dispone de al menos
\[
 j-b/4\ge3b/4-6q\ge b/2+\ell\ge a/2+\ell
\]
opciones, pues $b\ge32q$ y $\ell<q$. Todo conjunto de más puntos que esta última cota tiene en su unión todas las plazas disponibles. Por Hall se inserta el resto, como se quería.
