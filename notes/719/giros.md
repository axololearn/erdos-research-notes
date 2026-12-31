# Intercambiar dos filas del empaquetamiento y liberar sus otras caras

30 de diciembre de 2026 UTC. [Antecedentes](frontera3.md). Sea M un empaquetamiento máximo de m filas en una familia de k-conjuntos, $k\ge4$, sin repetir caras de tamaño $k-1$. Se trata de cubrir todas las filas por caras. Las km caras de M son las bases. Cada fila exterior B tiene como propietarios las filas de M con alguna cara en B.

## 1. Una prueba sobre dos propietarios

Para $F=Rxy\in M$ con $|R|=k-2$, llamar socio sobre la pareja $xy$ a $G=Rzt\in M$, distinto de F, si se pueden cambiar F y G por $Rxz,Ryt$, conservando un empaquetamiento en la familia. Se permite intercambiar z y t en la prueba. Fijar una forma válida por socio. Se detecta el cambio mirando sólo filas de **exactamente dos** propietarios. En efecto las dos nuevas filas tienen a F y G y a nadie más. Recíprocamente basta que existan esas dos filas sin propietario adicional, pues la intersección entre ellas es R.

En F marcar cada pareja que tenga al menos
$$
                              b_k=\min(k,9)
$$
socios. Declarar libre la base $F-u$ si hay alguna pareja marcada que no contiene u.

**Proposición.** Toda fila exterior tiene al menos una base no libre. En particular si $l_F$ es el número de bases libres de F,
$$
       \tau\le km-\sum_{F\in M}\min(k-1,l_F).                     \tag{1}
$$
Basta que la suma sea al menos m para la desigualdad que implica el [719](frontera.md). Una sola pareja marcada da $k-2$ unidades, dos diferentes dan $k-1$. El criterio no exige ninguna alternativa privada.

## 2. Posibles coincidencias

Supongamos que una fila exterior B tiene todas sus bases libres. Sus propietarios se escriben
$$
                  F_i=B-i+f_i,\qquad i\in I\subseteq B .
$$
Aquí $I\ne\varnothing$ por maximalidad. Los $f_i$ son distintos y exteriores, pues dos propietarios no se tocan. En cada $F_i$ escoger una pareja marcada $X_i$ que evita $f_i$, así $X_i\subseteq B-i$. En los socios de esta pareja, las parejas nuevas de puntos son disjuntas entre sí porque todos los socios contienen el mismo núcleo. A lo sumo una contiene i. Descartarla. Cada socio restante ofrece una opción con dos filas nuevas
$$
         B-\{i,d\}+\{f_i,w_{id}\},\qquad d\in X_i .             \tag{2}
$$
Los dos puntos $w_{id}$ son exteriores a B. El socio es
$$
         (B\setminus(\{i\}\cup X_i))\cup\{f_i\}\cup\{w_{id}:d\in X_i\}.
$$
No es ningún propietario pues tiene tres puntos fuera. En particular si $w_{id}=f_j$ con $j\in I$, entonces $d\ne j$ porque en caso contrario la fila (2) tocaría $F_j$.

Dos opciones de índices distintos i y j tienen conflicto cuando se tocan dos filas nuevas. Sólo hay las siguientes causas, análogas a las de las alternativas privadas de [Lopez, lema 3](https://github.com/Javilop/erdos-719-packing-bound/blob/499c46034bc4572a89bd5736bd15f2ae0b95c163/paper.pdf).

* Un punto común exterior exige las mismas dos omisiones. Entonces $j\in X_i$, $i\in X_j$ y $w_{ij}=w_{ji}$. Las coincidencias por $w_{ij}=f_j$ o $w_{ji}=f_i$ están excluidas.
* Dos puntos comunes exteriores exigen $w_{id}=f_j$ y $w_{je}=f_i$ y que las omisiones compartan un índice. Como $d\ne j$ y $e\ne i$, se tiene $d=e$.

Compartir socio siempre da conflicto. En efecto, la terna de posiciones ausentes en B debe ser la misma en ambos casos, digamos $i,j,d$. Entre los tres puntos exteriores figuran $f_i,f_j$. Al usar el de la otra posición es forzoso omitir d, así que ocurre la segunda causa. También la primera, porque el tercer punto exterior es común.

Más aún, si en la segunda causa se tiene $j\in X_i$, la nueva fila de j con omisión d toca al socio de i en $B-\{i,j,d\}+\{f_i,f_j\}$. Por validez del cambio, ese socio tiene que coincidir con el de j. Lo mismo ocurre si $i\in X_j$.

## 3. Selección simultánea

Sea L el grafo de conflictos en las opciones, con una parte por índice. Entre cada dos partes hay un emparejamiento, de tamaño a lo sumo uno salvo si los índices se eligen mutuamente en sus parejas. En efecto, cuando hay elección mutua sólo hay que contar la primera causa y los puntos exteriores de los socios de un índice son disjuntos. Sin elección mutua sólo puede intervenir la segunda causa y para usar el punto $f_j$ hay a lo sumo una opción en i, y recíprocamente.

Para $k\le9$ las listas tienen tamaño al menos $k-1$. Si $|I|<k$ tomar una opción por lista por orden, evitando las a lo sumo $k-2$ prohibidas. En caso de igualdad, al tener $k\ge4$ hay dos partes que no se eligen mutuamente. Tomarlas como primera y última. Tomar en la primera una opción que no prohíba ninguna en la última, posible pues entre ambas hay a lo sumo una arista. El mismo algoritmo concluye.

Para $k>9$ hay al menos ocho opciones en cada lista. Cada opción tiene grado a lo sumo cuatro, pues cada una de sus dos nuevas filas tiene a lo sumo un conflicto de cada clase por la unicidad del índice potencial y la disjunción de puntos ya usada. Por el [teorema de Haxell](https://doi.org/10.1002/rsa.70025) sobre transversales independientes con tamaño de parte al menos dos veces el grado máximo basta.

Por §2 los socios elegidos son todos distintos y no son propietarios. Se hacen los cambios simultáneamente, pues las nuevas filas evitan a las originales no sustituidas y no se tocan entre cambios. Queda libre B por tener cada fila nueva dos puntos fuera de B. La ampliación contradice la maximalidad en tamaño. Esto demuestra la proposición, comprando todas las bases no libres y una cualquiera por cada fila de M sin tales bases.

## 4. Mezclar alternativas privadas y cambios de pareja

Hay una versión con distintos tipos de posición. Dejar las bases habituales en las posiciones sin tratamiento. En las restantes aplicar uno de estos pagos por cada $F\in M$.

* Si una misma base tiene al menos $k+1$ alternativas privadas (filas que sólo tienen a F de propietario), pagarla y nada más.
* Si en F hay al menos tres bases con alternativas privadas, pagar $\lceil(k+1)/2\rceil$ caras que cubran el bloque de F con el único punto nuevo de tales alternativas. Se emparejan filas del bloque y se compra la cara común de cada pareja y una cara del sobrante.
* Para los giros usar el pago de (1) pero marcando sólo a partir de $k+1$ socios.

Se cubre la familia. En efecto, intentemos agregar una fila descubierta B con los mismos índices, extendiendo el [lema 3 de Lopez](frontera3.md). Primero atender simultáneamente las posiciones del segundo tipo, como allí. En cada posición las privadas se tocan dos a dos, porque en otro caso sustituyen una por dos. Dos sobre bases distintas tienen por ello el mismo punto añadido y al comparar con esas dos se deduce la unicidad del punto nuevo $y_i$. Está fuera de B pues B no fue pagada. Tenemos al menos dos alternativas de la forma (2) con $w_{id}=y_i$ fijo y d variable, descartando la omisión de $f_i$.

Los conflictos posibles son los dos de §2. Si $y_i=f_j$ e $y_j=f_i$ entre posiciones del segundo tipo, escoger de entrada omisiones distintas en esa pareja. Esas parejas son disjuntas. En cada clase de posiciones de igual $y_i$ se ha fijado a lo sumo una elección. Quitar en las restantes listas el par $\{i,d\}$ ya usado si existe. Ahora cualesquiera t listas restantes disponen en conjunto de al menos $2t-1$ incidencias admisibles con pares y cada par pertenece a lo sumo a dos listas. Por Hall se pueden elegir pares distintos y así no hay conflictos.

Considerar ahora una por una las posiciones del primer y tercer tipo. En el primero la base elegida no es la que toca B, luego está disponible una lista de filas como en (2), con d fijo y al menos k puntos exteriores distintos, excluyendo el posible punto i añadido. En el tercero se tienen al menos k opciones de giro. Frente a un índice ya elegido se pierde a lo sumo una opción. Para dos giros lo vimos en §3. Si al menos una de las alternativas es privada no hay socio compartido. Cada causa de §2 prohíbe a lo sumo una opción y no se dan las dos contra un índice fijo. En efecto, la segunda en presencia de la primera exigiría que el mismo índice que tiene omisión j pudiera usar el punto $f_j$. Para una fila privada con única omisión j en la lista esto no es posible. En un giro la fila del otro índice con los dos puntos exteriores $f_i,f_j$ tocaría al socio, imposible para una privada.

Las elecciones son suficientes pues hay a lo sumo $k-1$ índices previos. Resulta de nuevo una ampliación, contradicción.

## 5. Eliminar posiciones antes de buscar aumentos cortos

Fijar un entero $s\ge1$. Elegir posiciones de M que admitan cada una una pareja con más de  $4ks$ socios. En cada una designar una sola pareja de esas y pagar las dos bases que omiten un punto de la pareja. Sean $\mathcal H$ las filas todavía no cubiertas, P las posiciones originales no elegidas. Entonces P es un empaquetamiento en $\mathcal H$ y, para toda colección de $t\le s$ filas de $\mathcal H$ sin repetir caras, hay al menos t miembros de P tocados, contando una coincidencia como contacto.

En efecto, sea L la lista de todos los propietarios en M de las t filas, incluidas las coincidencias. Vale $|L|\le kt$. Sea W la unión de sus vértices y de los vértices de las t filas, de modo que $|W|\le 2kt$, pues cada propietario aporta a lo sumo un punto exterior a las t filas. Para cada posición de L entre las elegidas escoger ahora un giro sobre su pareja, exigiendo que los dos puntos nuevos sean exteriores a W y a todos los puntos nuevos de los giros anteriores. Cada punto prohíbe a lo sumo un socio y hay a lo sumo $4kt$ prohibiciones, dentro del margen.

Los socios no están en L, y son distintos pues el núcleo de cada giro está incluido en W. Dos filas nuevas de giros distintos tienen puntos exteriores a W distintos. Si se tocaran, sus otros $k-1$ puntos coincidirían, imposible porque éstos son bases de propietarios distintos. Las bases de las filas nuevas dentro de W son precisamente las pagadas, así que ninguna fila nueva toca las t filas. Al quitar también de M los propietarios en P, se pueden añadir las t, de donde la conclusión por optimalidad.

Se puede por ejemplo usar $s=k+1$ y aplicar a $\mathcal H$ la regla de las privadas, aun sin suponer privado en el empaquetamiento completo ningún cambio que se intente en P. P es maximal por el caso $t=1$. Las privadas de una posición en P se tocan por $t=2$. Cubrir las posiciones de primer y segundo tipo del §4 con las reglas económicas y el resto con las k bases. Si quedara una fila descubierta, tendría $l\le k$ propietarios en P, y por el argumento de §4 se podrían tomar las l alternativas privadas y la fila descubierta sin repetir caras. Esas $l+1\le s$ filas sólo tocan l posiciones de P, lo que contradice la afirmación.

La limitación es la longitud de los aumentos. Cuando s es pequeño, §5 no permite invocar una hipótesis inductiva sobre familias de menor empaquetamiento, pues no se demuestra que P sea máximo en $\mathcal H$.
