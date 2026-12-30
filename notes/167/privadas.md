# Límite de las cubiertas mínimas y sus testigos privados

29 de diciembre de 2026 UTC. Problema 167. [Literatura consultada](frontera.md). Para una cubierta de aristas C de los triángulos de G, un triángulo es **privado** si contiene una sola arista de C. Se denota por $\nu_1(C)$ el máximo número de triángulos privados disjuntos por aristas. Si se pudiera elegir siempre una cubierta mínima C con $2\nu_1(C)\ge |C|$, se tendría Tuza. Al tomar las aristas de C por colores y las restantes por vértices de un auxiliar, el empaquetamiento privado es un emparejamiento de colores distintos.

**Obstrucción.** Hay grafos conexos de grado mínimo y conectividad por vértices arbitrariamente grandes en que $\tau/(2\nu)$ tiende a uno y
\[
          \max_{C\ {\rm mínima}}\nu_1(C)/\nu\ \longrightarrow\ 0.
\]
El ejemplo es un join de los de Puleo. Satisface Tuza. Interesa aquí qué se pierde al exigir que sea **mínima** la cubierta que marca los colores.

## 1. La descripción de las cubiertas

Sea H un grafo sin triángulos sobre n puntos y sea G el resultado de añadir d puntos independientes adyacentes a todos los vértices de H. Para una cubierta mínima C, poner $S=C\cap E(H)$ y para cada punto añadido i, llamar $U_i$ al conjunto de v de H con $iv\notin C$. Entonces $S=\bigcup_i E(H[U_i])$ por la descripción de los triángulos y la minimalidad. En particular
\[
 |C|=dn-\sum_i |U_i|+|S|
   \ \ge\ dn-\max_{U\subseteq V(H)}(d|U|-|E(H[U])|).
\]
Se sigue tomando el mayor $|U_i|$ y cargando sólo sus aristas. La igualdad óptima se alcanza eligiendo todos los conjuntos iguales a un maximizador. Así cada cubierta mínima tiene todos los $|U_i|$ iguales y *cada* $U_i$ maximiza la expresión. Ésta es la fórmula de Puleo, con el detalle de la igualdad simultánea explicitado.

Al borrar un punto de un maximizador no mejora el valor, de modo que $\Delta(H[U_i])\le d$. Por coloración voraz $|U_i|\le(d+1)\alpha(H)$. Todo triángulo privado usa al menos una arista $iv$ con $v\in U_i$, pues tiene dos aristas incidentes con i. Por tanto
\[
       \nu_1(C)\le d(d+1)\alpha(H),\qquad
       \tau\ge d(n-(d+1)\alpha(H)).
\]

## 2. Parámetros

Tomar grafos sin triángulos con $\alpha=o(n)$, como los utilizados en [HKT, página 2](https://kostochk.web.illinois.edu/docs/accepted/frac-ht.pdf#page=2) para la variante con un solo vértice añadido. Tomar $d\to\infty$ con $d\alpha=o(n)$. Quitar menos de d vértices conserva conexión porque quedan vértices en ambos lados. Todo punto tiene grado al menos d.

Por cada punto añadido elegir un emparejamiento maximal en H después de quitar los elegidos con los puntos anteriores. El conjunto sin emparejar induce en H un grafo de grado máximo a lo sumo $d-1$ y tiene por tanto tamaño a lo sumo $d\alpha$. Se obtienen
\[
          d(n-d\alpha)/2\le\nu\le dn/2,
\]
donde la cota superior cuenta las aristas incidentes en el lado añadido. Esto y $\tau\le dn$ prueban el límite y la pérdida para todos los mínimos. Se podría marcar todo $E(H)$ y obtener todos los triángulos privados simultáneamente. No se impone entonces que la cubierta elegida sea mínima.

## 3. Cálculo que sugirió la prueba

En [privadas.cpp](../../experiments/167/privadas.cpp) enumeré cubiertas mínimas por la primera arista elegida de cada triángulo aún sin cubrir. Para evitar duplicados se prohíben en ramas posteriores las opciones anteriores de ese mismo triángulo. El mínimo se determina subiendo el presupuesto desde cero. Para cada cubierta óptima se intenta empacar al menos $\lceil\tau/2\rceil$ testigos y, además, se pregunta si la subfamilia privada por sí sola tiene el mismo número de cubierta. Un segundo modo añade los triángulos con dos aristas de la cubierta.

En todos los grafos conexos hasta orden nueve cada cubierta mínima permite empacar al menos $\lceil\tau/2\rceil$ testigos privados. Sin embargo, en [orden nueve](../../experiments/167/privadas9.txt) aparece un único grafo donde ninguna cubierta mínima conserva el mismo número de cubierta para la subfamilia privada. Es el cono sobre la escalera de Möbius de orden ocho. La obstrucción asintótica de §§1–2 no usa el censo.

Para repetir desde la raíz con nauty instalado en la ruta local,

~~~sh
mkdir -p work/167
c++ -std=c++17 -O3 experiments/167/privadas.cpp -o work/167/priv
for n in 3 4 5 6 7 8 9
do work/nauty2_8_9/geng -cq "$n" | work/167/priv
done
~~~
