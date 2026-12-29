# Del bloqueo de toda inserción directa a un emparejamiento perfecto

29 de diciembre de 2026 UTC. Aplicación del [intercambio de componentes](componentes.md) que usa cuatro copias de una [plantilla de incidencias](plantilla.md).

## Resultado

Para $q=2^k$ suficientemente grande existen grafos de orden $20q^3+1$ con un triángulo por arista y un vértice o de grado $4q^3$ con las siguientes propiedades.

1. Toda no arista tiene al menos $q/4$ vecinos comunes. Ninguna superposición de aristas sin borrados permite una ampliación con a lo sumo dos triángulos por arista.
2. Un intercambio de componentes en la vecindad de o permite insertar de una vez un **emparejamiento perfecto de $2q^3$ aristas** entre sus vecinos. Cada arista insertada tiene a o como único testigo. Cada arista presente tras el intercambio y antes de insertar tiene uno o dos testigos en el grafo final.
3. Todos los vértices distintos de o tienen grado de orden $q^2$. Las no aristas entre estos vértices tienen codegrado de orden q. Hay otra versión con todos los grados de orden $q^2$ y todos los **codegrados positivos** de no aristas de orden q. En ella la inserción tiene tamaño $\Theta(q^2)$ y hay también codegrados cero, que no permiten añadir una arista aislada.

En particular la obstrucción a las adiciones directas en todos los pares puede coexistir con la mayor inserción posible mediante un emparejamiento en la vecindad. No se afirma que el número de aristas inicial sea extremo.

## 1. Las copias

Usar cuatro copias con cuatro partes propias cada una, $P_0,P_1,L_0,L_1$, y $4q^3$ centros comunes. Cada clase $H_{ij}$ de centros, de tamaño $q^3$, participa en la incidencia con $P_i,L_j$ de [la plantilla](plantilla.md#una-incidencia). En característica dos se usa el plano $\mathbb F_{q^2}$ sobre $\mathbb F_q$ y $Q(u)=u^{q+1}$. Las fibras no nulas tienen tamaño $q+1$ por ciclicidad del grupo multiplicativo. El único cero es el origen. La forma polar $B(u,v)=u^q v+uv^q$ es no degenerada porque para $u\ne0$ se puede elegir $v/u$ fuera del cuerpo base. Siguen valiendo las ecuaciones de la plantilla, incluido completar el cuadrado usando la identidad de polarización y la biyectividad de $v\mapsto B(v,\cdot)$.

En una incidencia, cada punto, plano o centro tiene $q^2$ vecinos en cada una de las otras partes. Dos vértices de partes distintas tienen un testigo si son adyacentes y $q+1$ si no. Dentro de cada parte, dos parámetros iniciales diferentes dan q vecinos comunes en **cada** parte restante. En efecto, la comparación de dos puntos de coordenadas distintas impone una ecuación lineal no trivial a la pendiente del plano o del centro. Para comparar planos se procede igual con el punto, y para el centro se igualan dos traslaciones de Q usando la inversa de B. Para comparar centros se igualan dos gráficas o dos listas de tangentes por la misma diferencia de traslaciones. Con el mismo parámetro inicial y distinta última coordenada ambas intersecciones son vacías.

Escoger la doble parametrización de cada parte propia según [cuatro incidencias](plantilla.md#cuatro-incidencias-en-una-copia). Se puede pedir a la vez que toda intersección entre dos vecindades procedentes de incidencias distintas en una parte propia tenga tamaño de $q/2$ a $2q$. La media es q y se usan sumas de muestras hipergeométricas independientes. Para la cola inferior sirve la cota de la nota. Para la superior se usa el mismo promedio de productos con valores 1 y 2 y se obtiene $\mathbb E 2^X\le e^q$, suficiente al dividir por $2^{2q}$. Hay $O(q^6)$ comparaciones. De aquí se tienen, antes de unir centros, las cotas siguientes.

* En una misma copia, entre dos vértices propios distintos no adyacentes, y entre un centro y un vértice propio no adyacente, el codegrado está entre $q/2$ y $8q$. Dentro de una parte propia los parámetros iniciales difieren en al menos una de sus dos parametrizaciones. Para un centro ajeno a la incidencia de un vértice propio se compara en la única parte contraria común.
* Dos centros distintos dan entre $q/2$ y $2q$ vecinos propios comunes en una copia salvo en dos casos de intersección vacía. Son las clases opuestas, que difieren en ambos bits, y la misma clase con la misma forma lineal p y distinto r.

## 2. Grupos de cuatro centros

Identificar los $q^3$ grupos con las palabras binarias g de longitud $3k$. En cada grupo hay cuatro centros $(g,t,s)$ con t y s bits. Para cada t llamamos pareja a los dos valores de s. Las clases de los centros en las cuatro copias son, con sumas módulo dos,
$$
   (a,b),\qquad (a+b,c),\qquad (s,s+d),\qquad (s+t,s+t+f),
$$
donde $a,b,c,d,f$ son cinco bits distintos de g, por ejemplo los cinco primeros. Cada clase tiene el tamaño requerido. Además cualquier bit de clase y cualquier otro de otra copia son formas lineales no nulas y distintas. Por lo tanto dos partes propias de copias distintas tienen exactamente $q^3$ centros disponibles en común antes de asignar p y r.

En las dos primeras copias todo un grupo tendrá la misma forma p dentro de su clase. Además grupos distintos deben distinguirse, en al menos una de estas copias, por un solo bit de clase o por formas p distintas dentro de la misma clase. Para conseguirlo, en cada terna $(a,b,c)$ hay $q^3/8$ grupos. Repartir las $q^2$ formas de cada clase de la primera copia en mitades según c, y las de cada clase de la segunda en mitades según a. Para cada terna usar un bipartito simple entre las mitades correspondientes de $q^2/2$ formas por lado, regular de grado $q/4$. Sirven los desplazamientos $0,\ldots,q/4-1$ en índices cíclicos. Asignar sus $q^3/8$ aristas biyectivamente a los grupos de la terna y tomar como formas las puntas. Cada forma de una clase recibe exactamente q centros. Para ternas iguales la simplicidad distingue grupos distintos en una de las formas. Para primeras clases opuestas, la segunda clase tiene el mismo primer bit y, si coincide su segundo bit, las formas están en mitades disjuntas por a. Para primeras clases iguales pero c distinto, difiere un solo bit de la segunda clase. Esto prueba la separación.

En las dos últimas copias distribuir arbitrariamente las formas p, con q centros por forma en cada clase. Para un mismo grupo, las dos posiciones de una pareja están en clases opuestas en ambas copias. Entre parejas distintas del grupo, dos posiciones tienen exactamente una de las últimas dos copias con clase coincidente y la otra con clases opuestas. Exigir en cada clase que los dos centros coincidentes del grupo tengan formas distintas. Es posible porque la clase consta de $q^3/2$ dúos, que se pueden enumerar consecutivamente asignando a las posiciones sucesivas formas cíclicas de periodo $q^2$.

Falta elegir los r. Cada bloque de q centros en cada clase y forma recibe los q valores por una biyección uniforme independiente. Para un vértice propio y un bloque disponible, exactamente uno de esos valores da adyacencia, tanto para puntos como para planos. Por consiguiente, para dos vértices propios de copias distintas, el número de vecinos comunes es una suma de coincidencias de dos listas de elecciones uniformes por bloque.

Revelar las elecciones de la primera lista. El número Y de centros elegidos disponibles para la segunda tiene media $q^3/q=q^2$, por la cuenta de bits, y es suma de indicadores independientes. Condicionando en la primera lista, el número X de coincidencias es suma de indicadores independientes con media $Y/q$, pues si en un bloque de la segunda lista hay z centros elegidos por la primera, la probabilidad de acierto es $z/q$. Así, con probabilidad $1-\exp(-\Omega(q))$, se tiene $q^2/2\le Y\le 2q^2$ y $q/4\le X\le 4q$, usando los mismos momentos que en el apartado 1. Fijar elecciones válidas para las $O(q^6)$ parejas.

## 3. Inserción

Hasta aquí todo triángulo se encuentra en una incidencia, y las únicas no aristas sin testigos son las parejas dentro de cada grupo. Añadir un nuevo vértice o unido a todos los centros y la arista de cada pareja. Esas aristas carecían de testigos y forman un emparejamiento. Sus únicos triángulos nuevos son los de o. Las demás no aristas entre centros ganan un testigo a través de o y una no arista de centro a vértice propio gana a lo sumo uno a través del compañero. Entre o y cada vértice propio hay $2q^2$ testigos. Los grados de los vértices propios y de los centros son $4q^2$ y $8q^2+2$ respectivamente.

Para la inserción, **intercambiar solamente en la tercera copia** todos los centros de las parejas de $t=1$ con sus compañeros. Es una elección de componentes válida porque los exteriores a la vecindad, salvo o, son partes propias y no hay aristas entre copias. Insertar para cada g y s la arista
$$
                 (g,0,s)\ (g,1,s).
$$
En las primeras dos copias no hay testigo por igualdad de clase y de p. En la tercera ya son opuestas las clases que se consultan, y en la cuarta lo eran desde el principio. No falla cláusula alguna. El [criterio de componentes](componentes.md) se aplica incluso al usar los dos miembros de cada pareja. Esto prueba la ganancia de $2q^3$.

Para la variante, elegir cada grupo independientemente con probabilidad $1/q$. Unir o sólo a los grupos elegidos y añadir sólo sus aristas de pareja. Con probabilidad tendente a uno hay $\Theta(q^2)$ grupos elegidos y cada vértice propio ve entre q y $4q$ centros elegidos. Para lo segundo, cada grupo contribuye un número fijo entre cero y cuatro de sus centros si resulta elegido y la media de la suma es $2q$. Dividiendo por cuatro se aplican los momentos anteriores, ya que $2^{\pm z}\le 1+(2^{\pm1}-1)z$ para $0\le z\le1$. Se puede sumar el error sobre los $16q^3$ vértices propios. Quedan codegrados cero de o a los centros restantes y dentro de las parejas de los grupos no elegidos. En el soporte exterior de cada pareja elegida no aparece ningún centro no elegido. El mismo intercambio se puede ejecutar sobre todos los grupos elegidos. Esta variante sólo bloquea por sí misma la adición de una arista aislada. ∎
