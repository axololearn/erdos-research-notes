# Un margen por debajo del tercio para las parejas sin vecinos comunes

29 de diciembre de 2026 UTC. Tercer cambio del retorno a [Erdős 600](https://erdosproblemaday.com/problem/600). Trabajamos al mismo orden. La medida natural en este argumento es la de una esquina de un triángulo elegido al azar. En el caso de un solo testigo por arista coincide con la medida proporcional al grado.

## 1. Enunciado

Fijar $r\ge2$ y poner $t=r-1$. En un grafo simple G de orden n suponer que cada arista tiene entre uno y t testigos, es decir, vecinos comunes. Poner $m=e(G)$, $d=2m/n$, $g=1+F_{r+1}(n)-m$. Considerar sucesiones con $d\to\infty$ y $g=o(d)$. Escribir $\pi$ para la distribución obtenida eligiendo uniformemente un triángulo de G y luego uno de sus tres vértices al azar.

**Teorema.** Existen $\epsilon_r,\delta_r>0$ que sólo dependen de r tales que, para n suficientemente grande en cualquier sucesión así, tras suprimir **cualesquiera** $\epsilon_r d^2$ aristas o menos, dos extracciones independientes de $\pi$ tienen vecino común en el grafo restante con probabilidad al menos
$$
                          \frac23+\delta_r.
$$
La distribución se fija antes de las supresiones. Si los grafos son regulares y cada arista tiene el mismo número de testigos, la medida es uniforme. No se exige regularidad.

El argumento usa dos consecuencias de resultados anteriores. La [desigualdad de clonado](vecindades.md) y $s(x)\le td_G(x)/2$ dan
$$
  \Delta(G)\le (1+t/2)\delta(G)+O_r(g),\qquad
  d_G(x)\asymp_r d.
$$
Por tanto $\pi(x)\asymp_r1/n$, pues cada vértice pertenece a entre $d_G(x)/2$ y $td_G(x)/2$ triángulos. Además, por [expansión de cortes](diagonales.md), para todo conjunto X se tiene
$$
 \mathbb P(\text{un triángulo uniforme corta }X,X^c)
           \ge h\min(\pi(X),\pi(X^c))                              \tag{1}
$$
con $h=h_r>0$. En efecto el corte tiene al menos $c_r d\min(|X|,|X^c|)$ aristas. Cada una está en algún triángulo y cada triángulo del corte tiene exactamente dos aristas cruzadas. El número M de triángulos está entre $m/3$ y $tm/3$.

## 2. Una operación simultánea sobre emparejamientos de distintas vecindades

Sean D las aristas suprimidas y $H=G-D$. Formar el grafo R sobre los mismos vértices, uniendo las parejas distintas **no adyacentes en G** que no tienen testigo en H. Poner
$$
 b=g+(1+2t)|D|,\qquad
 W=\sum_{yz\in E(G)}|N_R(y)\cap N_R(z)|.
$$
Probaremos que
$$
                           W=O_r(b n^2/d).                         \tag{2}
$$
El coste de suprimir D y limpiar al final las aristas antiguas sin testigo está incluido en $(1+2t)|D|$, porque cada triángulo original destruido contiene una arista suprimida y sólo otras dos.

Repartir las aristas yz de H entre los n vértices, asignando cada una a un testigo original u de G, aunque alguna arista hacia u se haya suprimido. En cada $G[N_G(u)]$ el grado máximo es t. Se pueden repartir sus aristas asignadas en $C_t=1+2(t+1)t$ emparejamientos inducidos en ese grafo. En efecto, al colorear cada arista se prohíben sólo las clases de aristas que tocan algún extremo suyo o un vecino de sus extremos. Hay a lo sumo $2(t+1)t$ aristas así. Añadir clases vacías hasta tener $C_t n$ clases en total. Son emparejamientos inducidos también en G, en el sentido de que no hay aristas adicionales entre sus extremos.

Elegir ahora centros independientes. Para ello tomar un vértice v uniforme y una clase uniforme de una coloración propia con $t+1$ clases de $G[N_G(v)]$, agregando clases vacías si hace falta. Cada x entra con probabilidad $d_G(x)/(n(t+1))\gg_r d/n$. De manera independiente marcar cada vértice con una moneda justa y quedarse como centros sólo con los elegidos marcados. Asignar mediante una inyección uniforme a cada centro x uno de los $C_t n$ emparejamientos. Conservar de su clase todas las aristas yz cuyos dos extremos estén sin marcar y pertenezcan a $N_R(x)$. Insertar xy y xz por cada una.

Las aristas nuevas están entre centros y no centros, por lo que no forman triángulos por sí solas. Un triángulo con una sola arista nueva se excluye por R. Si tiene dos, su vértice común ha de ser un centro, por independencia, y las dos aristas han de venir de la misma pareja yz porque el emparejamiento es inducido. Así cada nueva arista se cubre una vez, y cada arista antigua recibe a lo sumo un testigo adicional porque las clases asignadas son distintas y disjuntas en aristas. El límite r se respeta. El número de aristas nuevas es menor que b.

Para cada triple $x,yz$ contado en W con $yz\in E(H)$, la probabilidad de usarlo es al menos una constante por $d/n^2$. En efecto, se requiere seleccionar x, que las tres monedas den una configuración concreta de probabilidad $1/8$, y que reciba la clase de yz con probabilidad $1/(C_t n)$. Los suprimidos aportan a W a lo sumo $n|D|$. Esto prueba (2).

## 3. Los triángulos de R

Poner $\eta=b/d^2$. Entonces $W/(nm)=O_r(\eta)$. Sea $\alpha$ la probabilidad de que tres vértices uniformes independientes formen un triángulo de R. Se cumple
$$
                              \alpha^8=O_r(\eta).                  \tag{3}
$$

Elegir tres vértices uniformes independientes $u,v,w$ y tomar U como el conjunto de vértices que son vecinos en R de al menos dos de ellos, contando posiciones. Dos vértices de U comparten alguna de las tres posiciones, luego
$$
                    \mathbb E\,e_G(U)\le3W/n.
$$
Por otra parte, tres vértices adicionales uniformes independientes forman un triángulo de R dentro de U con probabilidad al menos $\alpha^8$. Basta que los seis vértices formen, en sus etiquetas, una copia del tripartito completo con dos por parte, emparejando cada uno de los tres primeros con uno de los adicionales. Se permiten coincidencias dentro de cada parte. Para la cota, duplicar sucesivamente cada vértice del triángulo inicial, exigiendo del duplicado las mismas adyacencias. Condicionalmente a todos los demás la probabilidad de éxito se eleva al cuadrado si ya se cumplen las restricciones entre los demás, y si no sigue en cero. Así por Cauchy la probabilidad global en cada duplicación es al menos el cuadrado de la anterior.

Además de D suprimir todas las aristas de G dentro de U. Se puede insertar todo subgrafo de $R[U]$ con un solo triángulo por arista. No hay triángulos mixtos por la independencia de U tras la supresión y la definición de R. Como en [cargas](cargas.md), permutar uniformemente los vértices de un óptimo de $F_2(n)$ y conservar los triángulos que caigan en $R[U]$. La esperanza de aristas insertadas es al menos $\alpha^8 F_2(n)$, pues el muestreo de tres vértices distintos sólo aumenta la probabilidad de triángulo. Se concluye
$$
            \alpha^8 F_2(n)\le b+(1+2t)\,3W/n.
$$
Aquí $F_2(n)\gg_r m$. En el grafo de triángulos originales unidos por lado común, de grado máximo $3(t-1)$, tomar ávidamente triángulos a distancia mutua al menos tres. Cada elección descarta a lo sumo $1+9(t-1)^2$ triángulos incluyendo el elegido. Sus lados forman un grafo de testigo único, ya que un triángulo extra requeriría lados de al menos dos de los elegidos. Esto prueba (3).

## 4. Comparar particiones dadas por triángulos

Para dos triángulos uniformes independientes T y S de G considerar la tabla $3\times3$ de incidencias de R entre sus vértices. Llamar buena a la pareja si la tabla es una permutación y sea $\beta$ la probabilidad de que no lo sea. Poner $\rho=\mathbb P_{x,y\sim\pi}(xy\in E(R))$ con extracciones independientes. La tabla tiene en media $9\rho$ unos. La probabilidad de que haya dos unos en una misma fila o columna es $O_r(\eta)$. En efecto, una esquina uniforme de un triángulo y el lado uniforme del otro tienen probabilidad $O_r(W/(nm))$ de formar una incidencia de W, por la cota de $\pi$ y las a lo sumo t apariciones de cada arista. Hay un número absoluto de posiciones en la tabla. Sin tales repeticiones una tabla mala tiene a lo sumo dos unos. Por tanto
$$
                         9\rho\le3-\beta+O_r(\eta).                \tag{4}
$$
Para el margen estricto es esencial controlar $\beta$.

Para tres triángulos T,S,P llamar favorable al suceso de que sus tres parejas sean buenas y no haya un triángulo de R con una esquina en cada uno. Por unión y (3), la probabilidad de fallo es a lo sumo
$$
                         \xi=3\beta+O_r(\eta^{1/8}).               \tag{5}
$$
En efecto las 27 elecciones de esquinas se pueden promediar por la medida $\pi$ en cada triángulo.

Fijar T y S buenos entre sí, y etiquetar las esquinas de T por $0,1,2$ en algún orden, que dependerá sólo de T. Etiquetar las de S según su vecino en T por R. Para un vértice x que tenga un único vecino en R en cada uno de T y S, tomar la etiqueta del vecino en S menos la del vecino en T, módulo tres. Si la diferencia es uno poner x en X. Todos los demás vértices van fuera de X. Si T,S no son buenos tomar X vacío.

Cuando T,S,P son favorables, etiquetar P también por T. La permutación entre P y S según R no tiene punto fijo porque éste daría un triángulo de R con la esquina correspondiente de T. Las únicas dos posibilidades son las traslaciones $+1$ y $-1$. Llamaremos signo de S respecto de P a esa diferencia, con T como referencia. Intercambiar S y P invierte el signo. Todo P de signo positivo está en X y todo P de signo negativo está en su complemento. Así, para T,S fijos, por (1)
$$
 h\min(\pi(X),\pi(X^c))\le
         \mathbb P_P\big((T,S,P)\text{ no es favorable}\big).
$$

Tomar ahora T,S,P,Q uniformes independientes de los triángulos originales. Con probabilidad al menos $1-3\xi$ son favorables las tres ternas obtenidas con T y dos de S,P,Q. Los signos definen entonces una orientación del triángulo sobre S,P,Q. Al menos uno de los tres ve a los otros dos con signos opuestos, pues los grados de salida suman tres y no pueden ser todos pares. Por simetría, la probabilidad de que S vea signos opuestos en P y Q con ambas ternas favorables es al menos $(1-3\xi)/3$. Sin embargo, condicionando a T,S es a lo sumo $2\min(\pi(X),\pi(X^c))$, pues P y Q quedarían por entero en lados opuestos. Por la desigualdad anterior su media es a lo sumo $2\xi/h$. Resulta
$$
                       \xi\ge \frac{h}{3h+6}.
$$
Por (5) y (4), al tomar $\eta$ suficientemente pequeña en función de r se obtiene $\rho\le1/3-2\delta_r$ para alguna $\delta_r>0$.

Finalmente, la masa de las parejas iguales o aristas de G es $O_r(1/n+d/n)=o(1)$, por la cota de $\pi$ y la densidad nula de los grafos con libros acotados y cubiertos, consecuencia del lema de eliminación de triángulos. Estas parejas no se habían contado en R. Basta tomar $|D|\le\epsilon_r d^2$ con $\epsilon_r$ suficientemente pequeña y usar $g=o(d)$ para concluir.

## Alcance

Se obtiene una condición sobre todo óptimo si el salto fuera de orden menor que el grado medio. No se descarta que un grafo con muchas parejas de codegrado alto la cumpla. La cota es sobre masa de parejas y no da un mínimo de testigos para cada pareja. El tercio nace de la tabla de tres esquinas y la mejora estricta se debe a la expansión.

## 5. Mejora del margen mediante dos signos

En el argumento de la sección 4 basta tomar T fijo y dos triángulos S,P aleatorios. Para cada S elegir un signo minoritario, es decir, uno que se produzca con la menor probabilidad entre las dos orientaciones posibles de una terna favorable. Su probabilidad es a lo sumo la masa del lado menor del corte correspondiente. En efecto las probabilidades de los signos positivo y negativo están acotadas, respectivamente, por las masas de cada uno de los lados. Por (1), la probabilidad del signo minoritario no supera la probabilidad de fallo de la terna dividida por h.

Los signos minoritarios de S y P coinciden con probabilidad al menos $1/2$, dado T, pues son dos variables binarias independientes con la misma ley. Si coinciden y la terna es favorable, por antisimetría uno de S y P ve necesariamente su signo minoritario. Así
$$
                         1/2\le\xi+2\xi/h.
$$
Se obtiene $\xi\ge h/(2h+4)$. [P600Orient](../../lean/Erdos/P600Orient.lean) comprueba la desigualdad finita para una relación simétrica en una tabla cuadrada con los dos signos opuestos, siempre que se dé la cota de cada signo minoritario. El cociente racional $h=u/v$ se puede tomar positivo e inferior a la constante de expansión. También se comprueba que las permutaciones de tres letras sin puntos fijos tienen signo constante según la diferencia de etiquetas y que invertir la permutación invierte ese signo.
