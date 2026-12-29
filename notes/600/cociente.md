# El primer cociente queda estrictamente por debajo de dos

29 de diciembre de 2026 UTC. Resultado parcial sobre la pregunta del cociente en [Erdős 600](https://erdosproblemaday.com/problem/600). Escribir $F_r(n)$ para el máximo de aristas de un grafo simple de orden n con entre uno y $r-1$ triángulos por arista. El umbral original vale $e(n,r)=1+F_r(n)$.

**Teorema.** Para $n\ge3000$ se tiene
$$
                         F_3(n)\le\frac{39}{20} F_2(n).
$$
También $e(n,3)/e(n,2)\le39/20$. Queda abierta la convergencia a uno.

En un grafo dado con uno o dos triángulos por arista se puede conservar al menos la mitad de las aristas en un subgrafo con exactamente uno por arista. La constante $1/2$ de esta extracción es óptima. Para superar este obstáculo en la comparación de los máximos, primero se clasifica dónde es posible la igualdad en la extracción. Después se asignan simultáneamente nuevas multiplicidades a los vértices, con la misma suma n, y se construyen grafos distintos en las partes responsables de la igualdad.

## 1. Componentes de triángulos

Sea G un grafo en que cada arista pertenece a uno o dos triángulos. Formar su grafo auxiliar de triángulos, donde dos se unen si comparten una arista. Cada componente H de este grafo auxiliar tiene grado máximo a lo sumo tres. Llamar $G_H$ a la unión de las aristas de sus triángulos con sus extremos. Las aristas de G se reparten entre los $G_H$ y cada triángulo de G queda en un solo $G_H$. En particular
$$
             m_H=e(G_H)=3|V(H)|-e(H).
$$
En esta fórmula $e(H)$ cuenta aristas, pues cada arista usada dos veces corresponde a una adyacencia auxiliar.

Una selección de triángulos en H da por unión de sus aristas un grafo con exactamente un triángulo por arista si y sólo si los vértices seleccionados de H son independientes y ningún vértice de grado tres tiene a sus tres vecinos seleccionados. En efecto, la independencia impide reutilizar una arista. Un triángulo adicional habría de tener sus tres aristas cubiertas por los tres triángulos que lo rodean. Recíprocamente, todo subgrafo con exactamente un triángulo por arista proviene de una selección de este tipo por cada componente.

Si H contiene un triángulo auxiliar, entonces $H=K_4$ y $G_H=K_4$. En efecto, los dos primeros triángulos de G comparten una arista y el tercero comparte una arista diferente con cada uno, pues no hay tres en una misma arista. Esto completa los seis pares entre los cuatro vértices. Todas las aristas de ese $K_4$ ya tienen dos testigos, así que no hay más en la componente. En los demás casos H es libre de triángulos.

## 2. Eliminación en un grafo de grado máximo tres

En un grafo auxiliar simple de grado máximo tres designamos **activos** algunos vértices de grado tres. Pedimos un conjunto independiente que no tome los tres vecinos de ningún activo. Al principio se activan todos los de grado tres. Trabajar por separado en cada componente inicial conexa H.

En una componente actual tomar un vértice v de grado mínimo $\delta$. Si la componente actual es cúbica y tiene un vértice inactivo, elegir como v un vecino de un inactivo. Incluir v en la selección y retirar v y todos sus vecinos. Por cada vecino activo de v que tenga sus otros dos vecinos entre los supervivientes, unir estos dos por una arista si aún no están unidos. Sólo se cuentan como añadidas las aristas nuevas, una vez por pareja. Desactivar a todos los supervivientes que hayan perdido algún vecino, aunque su grado haya vuelto a tres. Las demás marcas se conservan. El grado máximo no crece por encima de tres porque cada arista añadida en un vértice compensa la pérdida de una arista distinta en él.

Cualquier selección válida para el grafo restante da una válida al reponer v. Para un activo retirado distinto de v, o bien uno de sus demás vecinos fue retirado sin seleccionarlo, o bien ambos están obligados a no elegirse juntos. Para v basta con que se retiraron todos sus vecinos. Los activos que perdieron un vecino y sobreviven perdieron al menos un vecino que no fue seleccionado, porque ninguno de los supervivientes es vecino de v. Los demás mantienen su exigencia.

Para el grafo auxiliar actual B usar la cantidad $P(B)=3|V(B)|-e(B)$. En un paso, sean M la disminución neta del número de aristas, A el número de aristas añadidas y h el número de aristas entre los vecinos de v. Definir el ahorro
$$
 S_v=6-\big(P(B)-P(B')\big)=3-3\delta+M,
 \qquad M=\sum_{w\in N_B(v)}d_B(w)-h-A,
$$
donde $B'$ es el grafo posterior. El ahorro es entero y no negativo.

* Para $\delta=0$ vale tres. Para $\delta=1$ se tiene $M\ge1$, pues sólo un vecino de grado tres puede generar una arista.
* Para $\delta=2$, si los vecinos no están unidos cada uno aporta al menos dos a M, incluso tras descontar la posible arista que genera. Si están unidos, ninguno genera arista y $M\ge3$, con igualdad sólo cuando ambos tienen grado dos. En este último caso la componente actual es un triángulo.
* Para $\delta=3$ la componente es cúbica. El ahorro es $3-h-A$. Si $h=1$ sólo puede generarse una arista, si $h=2$ ninguna. Si $h=3$ la componente es $K_4$. Con $h=0$ sólo hay ahorro cero si se añaden tres aristas, lo que requiere que los tres vecinos sean activos.

Llamar terminales a los pasos que retiran una componente actual entera isomorfa a $K_3$ o $K_4$. Ambos cuestan seis y no añaden aristas. Un paso de ahorro cero no terminal sólo puede ser el primero en H. En efecto, cada componente actual posterior tiene algún vértice inactivo. Por conexión de H, desde su conjunto de vértices sale alguna arista original de H. Su otro extremo ya fue retirado, porque nunca se borra una arista original entre dos supervivientes. Así el extremo presente perdió un vecino y está inactivo. En una componente cúbica se usa entonces la regla especial de elección de v.

## 3. Margen fuera de dos excepciones

Si el algoritmo seleccionó s vértices y el ahorro total fue S, por telescopaje
$$
                         6s=m_H+S.                                      \tag{1}
$$
Por tanto las $3s$ aristas conservadas son al menos la mitad. En lo siguiente suponer H libre de triángulos. Sean u el número de pasos con ahorro positivo, z el de pasos de ahorro cero no terminales, y $c_3,c_4$ los de pasos terminales de cada tipo. Se cumple $u\le S$, $z\le1$ y
$$
                 c_3+2c_4\le 2u+3z.                                    \tag{2}
$$
Cada triángulo terminal necesita una arista añadida y cada $K_4$ terminal al menos dos, pues al quitar una sola de sus aristas aún hay un triángulo y H era libre de triángulos. Estos gastos son disjuntos entre terminales. Cada paso positivo añade a lo sumo dos aristas por la cuenta de la sección 2, y el paso inicial de ahorro cero no terminal añade tres.

Si $z=0$, se tiene $s=u+c_3+c_4\le3S$. Si $z=1$ la componente inicial es cúbica. También entonces $s\le3S$ siempre que $S>0$. En efecto, la cantidad $3|V(B)|-2e(B)$ es cero al principio y al final. Su incremento en un paso es $2S_v+3\delta-9$, de modo que $3c_3\le2S$. Así por (2)
$$
             s=u+1+c_3+c_4\le2u+5/2+c_3/2\le 7S/3+5/2.
$$
Para H cúbico $m_H=3|V(H)|/2$ es múltiplo de tres, luego S también. Para $S\ge6$ la cota basta y para $S=3$ se usa que s es entero, de donde $s\le9$.

En todos estos casos de ahorro positivo $m_H\le 17s/3$ por (1). Por ello se conserva la fracción al menos $9/17$. Falta el caso de ahorro cero con H libre de triángulos. Necesariamente $z=1$, y como $3c_3\le2S$ no hay triángulos terminales. Sólo puede quedar un $K_4$ terminal por (2). Debe quedar uno porque un grafo cúbico simple de orden cuatro sería $K_4$. Resulta $|V(H)|=8$, $m_H=12$.

El correspondiente $G_H$ tiene entonces dos triángulos en cada arista y no contiene $K_4$. En la vecindad de cada vértice de $G_H$ se induce un grafo 2-regular sin triángulos, luego cada vértice tiene grado al menos cuatro. Con doce aristas hay a lo sumo seis vértices, y al menos seis por simplicidad. Cada grado es cuatro, lo que identifica $G_H$ como el octaedro $K_{2,2,2}$.

Hemos obtenido la fracción $9/17$ salvo cuando $G_H$ es $K_4$ o $K_{2,2,2}$. En $K_4$ sólo se puede tomar un triángulo. En el octaedro se pueden tomar dos por ejemplo usando una pareja de triángulos disjuntos. No pueden tomarse tres. Si tres triángulos son disjuntos en aristas, cada pareja de ellos comparte a lo sumo un vértice. Para que sus nueve incidencias quepan en seis vértices han de tener tres puntos distintos de intersección dos a dos. Esos puntos forman un triángulo adicional. Así la pérdida de la mitad en estos casos es exacta.

## 4. Una composición que mantiene el orden total

Tomar $k=\lceil n/100\rceil$ y $p=k/n$. Elegir dos conjuntos disjuntos de k vértices por una permutación uniforme de los n vértices. Dar multiplicidad cero a los del primero, dos a los del segundo y uno a los demás. Cada vértice de G se reemplaza por tantas posiciones independientes como indica su multiplicidad. Hay n posiciones en total.

Por cada componente auxiliar H se elige un grafo con exactamente un triángulo por arista en las posiciones de los vértices de $G_H$, usando sólo aristas que se proyecten a aristas de $G_H$. La unión mantiene la propiedad. Toda arista se proyecta a una arista de G, lo que determina la componente encargada de producirla. Todo triángulo se proyecta a un triángulo de G, pues no se admiten aristas entre posiciones de un mismo vértice. Sus tres aristas pertenecen por proyección a una misma componente y así el triángulo se controla dentro de ella. No hace falta independencia entre elecciones en distintas componentes.

Fuera de las excepciones, conservar de la selección anterior los triángulos con las tres multiplicidades positivas, usando una sola posición por vértice. Cada triángulo sobrevive con probabilidad al menos $1-3p$. Se conservan en esperanza al menos $(9/17)(1-3p)m_H$ aristas.

En las excepciones llamar g al número de vértices de $G_H$ y B al número de triángulos que se pueden conservar sin cambiar las multiplicidades. Las parejas $(g,B)$ son $(4,1)$ y $(6,2)$.

* Con a lo sumo una multiplicidad cero aún se pueden tomar B triángulos. En el octaedro con un vértice retirado se usa el otro de su parte con dos aristas disjuntas entre las otras partes.
* Si no hay ceros y hay al menos un dos, se pueden tomar $B+1$ triángulos. En $K_4$ con posiciones $x_1,x_2$ en un vértice y posiciones $a,b,c$ en los demás, usar $x_1ab$ y $x_2ac$. En el octaedro hay al menos tres posiciones en una parte y dos en cada una de las otras. Escoger tres pares distintos entre estas últimas y dar a cada uno una posición diferente de la primera parte. Cada posición de la primera parte sólo ve los dos extremos del par asignado, lo cual impide triángulos adicionales.

La probabilidad de al menos dos ceros es a lo sumo $\binom g2p^2$ por la cota de unión. La de al menos un dos sin ceros es como mínimo
$$
                 gp-\binom g2p^2-g(g-1)\frac{n}{n-1}p^2.
$$
Se usó inclusión-exclusión hasta pares para la presencia de algún dos y se restaron todas las probabilidades de un dos y un cero en posiciones originales distintas. La probabilidad de dos etiquetas iguales prescritas en el par, ambas cero o ambas dos, es $k(k-1)/(n(n-1))\le p^2$. La de etiquetas prescritas dos y cero es $k^2/(n(n-1))$.

Como $m_H=6B$, la fracción esperada de aristas es al menos
$$
 \frac12+\frac{g}{2B}p
 -\left(\frac{1+B}{2B}\binom g2+\frac{g(g-1)}{2B}\frac{n}{n-1}\right)p^2
 \ \ge\ \frac12+\frac32p-20p^2 .
$$
La última desigualdad vale en ambas excepciones para $n\ge3000$. En ese rango $1/100\le p\le31/3000$ y
$$
 \frac9{17}(1-3p)>\frac{20}{39},\qquad
 \frac12+\frac32p-20p^2\ge\frac{513}{1000}>\frac{20}{39}.
$$
Sumar las esperanzas y tomar una realización al menos tan buena como la media da un grafo con n vértices y al menos $20e(G)/39$ aristas, cada una en un único triángulo. Aplicar a un óptimo de $F_3(n)$ prueba el teorema. $\square$

## Comparación

El [informe de julio](https://www.erdosproblemaday.com/report/600) ya destaca que el octaedro impide una extracción casi sin pérdida. El [envío de Alcántara](https://erdosproblemaday.com/submission/grz42y) anuncia una cota del cociente para r grande y consigna la selección de triángulos a distancia tres para el caso general. La selección anterior exige sólo independencia y la restricción sobre tres vecinos, lo que permite calcular la barrera exacta de extracción en el primer salto y superarla al comparar máximos. La búsqueda de antecedentes no certifica prioridad. No se obtiene una cota que tienda a uno con n.
