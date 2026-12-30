# Frontera de dos diecisieteavos para las cinco posibilidades

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Con la notación e hipótesis de [holgura](holgura.md), **toda cota $c>2/17$** sobre el codegrado mínimo de no aristas en un grafo finito sin triángulos con masas positivas de suma uno implica la misma lista y el corte $\beta\le1/25$. La lista comprende el vértice único y las ampliaciones completas de una arista, un pentágono, la escalera de Möbius de ocho vértices y Clebsch. Basta tomar $c\le1/8$ y usar $e=1-8c$, de modo que $c>2e$.

## 1. Sin escalera

En el primer caso de holgura §1 contar simultáneamente $[u,z],[u,w_3],[u,w_4]$. El primero es disjunto de los otros dos por las aristas de z. Fuera de $X\cup R$ sólo emplean $D_2,D_5$, sin duplicaciones. Dentro, sólo pueden emplear vecinos de u, con multiplicidad a lo sumo dos. Allí son de masa a lo sumo $w(X)+r-c$ por $[w_4,2]$ y la arista de u a 2. De ahí
$$
3c\le w(D_2)+w(D_5)+2(w(X)+r-c)\le2c+2e,
$$
imposible. El segundo caso sólo necesita $c>e$. En el último, si existe alguna P, las cinco pesan al menos $c-e>e$. Ningún $W_i$ puede entonces contener aristas. Volviendo a la misma cuenta de las P, cada una pesa al menos c, imposible junto a las cinco D.

## 2. Propagación con escalera

Mantener todas las clases de holgura §§2 y 5. Cada punto de $S_i$ pierde en la unión de $A_{i-1},A_{i+1}$ a lo sumo e, pues sus vecindades comunes con las posiciones $i-2,i+2$ son disjuntas por la arista de diferencia cuatro. En consecuencia sigue excluida la arista de un fuerte con un débil opuesto por $c-r>e$. Para **todo** $x\in T_0$ se tiene como en (6)
$$
 2t_0\le c+2e-2r+r(4,7)+r(1,4)+r(x,4)\le c+2e-r.             \tag{7}
$$
Los tres gastos son disjuntos y todos exigen ver a 4.

Sea $y\in T_3$. Si y no toca $T_6$, sus vecinos comunes con la posición 7 exigen $t_0\ge c-r(y,7)>0$. Usar (7) con cualquier x de esa clase. Como y ve a 4, el gasto $r(y,7)$ es disjunto de los tres de (7). Resulta $2c\le c+2e-2r+2r$, imposible. Por simetría todo punto débil toca ambas clases a pasos de tres y si hay uno están las ocho clases.

## 3. Las pérdidas y los excesos

Si $x\in T_0$ e $y\in T_1$ fueran adyacentes, poner $d=a_3+a_6-2c\ge0$. La segunda fila de [octavo (1)](octavo.md) para x y un vecino suyo en $T_3$ contiene los pares 24 y 57, de vecindades comunes $A_3,A_6$. La misma fila para y y un vecino en $T_4$, girando un paso, contiene también 24 y 57, procedentes de 13 y 46. Así **ambas** filas dejan fuera a lo sumo $e-d$. Las pérdidas de x hacia $T_4$ y de y hacia $T_5$ son cada una a lo sumo esa cantidad. Por la misma prueba de holgura §5,
$$
 2c-2(e-d)-r(x,4)-r(y,5)\le t_3+t_6\le c+d+r(7,2).
$$
La última desigualdad resta $s_3+s_6\ge c-r(7,2)$ a $a_3+a_6$. Los tres gastos disjuntos suman a lo sumo r. Aquí hay que conservar r en el balance. Esta cuenta da $c\le2e-d+r$.

Para eliminar el término r se observa que los tres gastos están ya excluidos de al menos una de las dos filas.

* En $r(x,4)$ sólo se puede ver la posición 4 de la escalera. Se excluyen 1 y 7 por x, las posiciones 3, 5 y 0 por 4 y las posiciones 2 y 6 por pertenecer a R. Ninguna columna de la fila de x puede contener esos puntos, pues las dos columnas mixtas piden 0 o 3.
* Por rotación $r(y,5)$ queda fuera de la fila de y.
* En $r(7,2)$ se excluyen 0, 6, 3, 1 por aristas y 4, 5 por R. Sólo se ven 7 y 2. Esto excluye de la fila de x.

Ninguno de estos gastos estaba en las pérdidas de las T, pues están en R. Por tanto la suma de pérdidas en las T es a lo sumo $2(e-d)-r(x,4)-r(y,5)-r(7,2)$. Sustituir en la cuenta anterior da $c\le2e-d$, imposible. Como en holgura, dentro de las A se obtiene la plantilla completa.

## 4. Puntos del resto

Para z en R usar holgura §3. Sólo queda excluir en Clebsch que z toque un independiente maximal I de cuatro clases, viendo enteras esas cuatro. Cada clase de I pesa al menos $c-r$. No puede haber $S_i,T_i$ juntos, ya que $2(c-r)\le a_i\le c+e-r$ contradice $c>2e$.

Hasta rotación y reflexión los únicos I sin repetir índice son
$$
 (S_0,S_3,T_5,T_6),\qquad (S_0,T_3,T_4,T_5).
$$
Basta recorrer los subconjuntos de cuatro de las dieciséis etiquetas según [octavo (2)](octavo.md), exigiendo independencia y algún contacto por etiqueta restante.

En el primer tipo tomar $T_5$ y sus dos testigos exteriores $S_6,T_0$, que sólo ven esa clase entre las de I. En el segundo tomar $T_4$ y sus testigos $S_3,S_5$. Ningún vecino de z en R puede ver ambos testigos. En efecto sus cuatro clases deben ser de los mismos dos tipos y disjuntas de I. En el primer caso las opciones disjuntas, usando cifras 0 a 7 para S y 8 a 15 para T, son
$$
(1,6,11,12),(2,5,8,15),(4,7,9,10),(4,8,9,15),(5,8,9,10),(6,9,10,11),(7,10,11,12).
$$
Ninguna contiene 6 y 8. En el segundo caso no hay dos S a distancia dos en ninguno de los dos tipos. Luego sumando los codegrados de z con sendos representantes de las dos clases testigo se obtiene $2c\le2t_i+r$, contrario a (7) rotada. Así R es vacío.

El corte se mantiene por (7) con $r=0$ y las mismas cotas inferiores. Ahora $e<1/17$ y $5/16+19/289<2/5$.

## 5. Límite de la lista

En el grafo de Grötzsch tomar el pentágono de originales, una copia por original adyacente a los dos vecinos originales del mismo y el ápice adyacente a todas las copias. Dar masa $2/17$ a cada original y al ápice y $1/17$ a cada copia. Dos originales no adyacentes o una copia y un original no adyacentes tienen al menos un original común. Dos copias comparten el ápice y un original comparte con el ápice exactamente dos copias. Es un grafo sin triángulos, sin gemelos y de once puntos. Por tanto la lista no se extiende a igualdad. Este límite no impide un corte barato.

La enumeración de las dos órbitas, los testigos y la disjunción se puede repetir con [diecisiete.py](../../experiments/23/diecisiete.py).
