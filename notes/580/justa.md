# Una región con exactamente los altos de la clase menor

29 de diciembre de 2026. Refinamiento del método de [una región](region.md), en la misma [búsqueda previa](frontera.md). Separamos la asignación de los vértices de grado grande en vez de cargarlos todos sobre los altos.

**Lema.** Supongamos que $a\le b$ son los tamaños de las clases A y B de un árbol T de k vértices, $q\ge1$, $a\ge64q^2$ y $\Delta(T)\le a-3q$. En un grafo J de $k+q+1$ puntos bastan a vértices de grado al menos k para insertar T. No se presupone ningún grado mínimo en los demás.

Fijar a altos U, escribir $Y=V(J)\setminus U$ y recordar que cada alto carece de a lo sumo q vecinos distintos de sí mismo. Si hay menos de q hojas, se aplica el mismo mecanismo de [región §2](region.md) sin F. Detallamos los cambios. El grado máximo es menor que q y $q^2\le b/4$. A lo sumo $4q$ puntos de Y se pierden al menos $a/4$ vecinos de U. Tras excluir los $q+1$ peores grados en U, el i-ésimo de los difíciles restantes, de menor a mayor, tiene al menos $a(i+1)/(q+i+1)\ge2i$ vecinos en U. Se asignan a esos puntos los centros de caminos disjuntos de longitud dos con extremos en A, disponibles por el mismo recuento de región §2. Las imágenes de los extremos se completan a una biyección de A a U sin otras restricciones. En el Hall final $j\ge b-4q$, cada punto pendiente pierde a lo sumo $q^2\le b/4$ plazas y cada plaza bloquea a lo sumo $a/2+q$ puntos. Como $j-b/4\ge a/2+q$ se completa la prueba de este caso.

## 1. Selección de imágenes

Supongamos ahora que hay al menos q hojas. Posponer q cualesquiera. Escribimos $A'$ para los puntos restantes de A. Sea P el conjunto de los padres en B de las hojas pospuestas de A. Así $|A'|\le a-|P|$. Sea F la unión de P con los puntos en B de grado superior a $b/(4q)$. Como en región §1, $|F|\le6q$. Ninguno de estos puntos se ha pospuesto.

Se asignan los puntos de P a U, y los de $F-P$ a Y. Para $z\in V(J)$ sea $D(z)$ el conjunto de altos en U distintos de z que no ven a z. Exigimos $|D(z)|\le2q$ para toda imagen elegida. Si F no es vacío, se escoge primero un $v_0\in F$ con el máximo número de vecinos en $A'$. Exigimos además que los $D(z)$ de todas las demás imágenes sean disjuntos del $D(z_0)$ de su imagen. No hace falta disjunción mutua de los demás.

Es posible porque U entero cumple el límite individual y al menos $|Y|/2$ puntos de Y también, por haber a lo sumo aq incidencias ausentes hacia U y $|Y|=b+q+1$. Tras la primera elección cada alto de $D(z_0)$ prohíbe como máximo q ubicaciones adicionales por esa exigencia de disjunción. En ambos conjuntos quedan más de $6q$ puntos admisibles pues $a/2-2q^2>6q$. Se eligen imágenes distintas.

## 2. Hall en los altos

Sea $U'$ el conjunto de los $a-|P|$ altos libres. Queremos inyectar $A'$ allí, exigiendo sólo las aristas hacia F. Si F es vacío ya está. Si falla Hall para $Q\subseteq A'$, existen más de $|U'|-|Q|$ altos libres inutilizables para todos los puntos de Q. Cada uno de esos altos ve mal al menos una imagen de F, de modo que hay a lo sumo $12q^2$ de ellos. De aquí
\[
 |Q|>a-q-12q^2>|F|.
\]
Todo punto de Q tiene algún vecino en F. Hay a lo sumo $|F|-1$ puntos con dos o más vecinos en F, por contar aristas en el bosque inducido por $Q\cup F$. Existe así algún punto de Q con vecino único en F, y entonces los altos inutilizables están todos entre los $2q$ o menos que pierde la imagen de ese vecino. Se deduce
\[
 |Q|>a-3q.
\]

Algún punto de Q tiene como único vecino en F al propio $v_0$. Si no, $v_0$ toca en Q a lo sumo $|F|-1$ puntos y en $A'-Q$ a lo sumo $3q$. Por maximalidad cada vértice de F tendría menos de $9q$ vecinos en $A'$, de modo que $|Q|\le54q^2$, imposible. Ahora todo alto inutilizable pertenece a $D(z_0)$ y por tanto **ve todas las otras imágenes** de F. Como no sirve para ningún punto de Q, obliga a $Q\subseteq N_T(v_0)$. Esto contradice el grado máximo.

## 3. Hall en las plazas restantes

Una vez insertados $A'$ y F, quedan j puntos no pospuestos de B de grado a lo sumo $b/(4q)$, con $j\ge b-7q$, y $j+2q+1$ plazas. Todos sus vecinos ya están en U. Quedan al menos $j+2q+1-b/4\ge b/2$ opciones por punto. Todo conjunto de más de $b/2$ de estos puntos tiene alguno de grado como mucho dos por suma de excesos. Éste dispone de más de j plazas. Hall y la restitución de las hojas pospuestas en altos prueban el lema.

## 4. Aplicación a cortes

Supongamos ahora que $s\ge2$, $k\ge128s^2+16s$ y que algún lado de un corte de s vértices entre altos del 580 contiene al menos a altos fuera del separador. Siempre se puede tomar ese lado si el separador no contiene altos y se elige el lado que más tiene. Con $\Delta(T)\le a-3s$ se inserta T. En efecto, si algún lado Z tiene al menos $a+7q_Z$ altos, basta región, con $q_Z=|Z|+s-k-1\le s-2$. En otro caso $k-s<2a+7(s-2)$ y por tanto $a\ge64s^2$. Se aplica el lema al lado elegido, que tiene $q_Z>0$.

También se puede quitar **la condición sobre el grado de T** si además $k\ge 10000000s+1$. Para verlo en el caso restante $\Delta(T)>a-3s$ usamos [Liu, teoremas 1.2 y 1.3](https://hexagonmath.org/2612.05424v1). Si falta T, el primero, tras añadir una hoja en la clase mayor a un padre no hoja de la menor como en [órdenes](ordenes.md), obliga a $\ell\le a-4$. Como antes $b-a<8s$. Tomar un vértice z de grado máximo d. De las d ramas en z, a lo sumo $\ell-d$ tienen más de una hoja. Los puntos a distancia impar de z que no son vecinos suman a lo sumo $b-d<11s$. El número de puntos a distancia par al menos cuatro es a lo sumo el de estos últimos puntos más $\ell-d$, contando a sus hijos, porque la suma de los excesos de hijos sobre uno en los no terminales distintos de z es $\ell-d$.

Hay por tanto al menos $a-1-(b-d)-(\ell-d)$ puntos a distancia dos. Al agruparlos por padre perdemos a lo sumo otros $\ell-d$. Al descartar ramas con más de una hoja y las que tengan vértices a distancia tres perdemos a lo sumo $\ell-d+b-d$ adicionales. Quedan al menos
\[
 P\ge a-1-2(b-d)-3(\ell-d)>a-1-31s
\]
ramas de longitud dos puras. Se tiene $k-2P<70s+2\le10^{-5}(k-1)$. El teorema 1.3 para el árbol de $k-1$ aristas y el huésped mediano da la contradicción.
