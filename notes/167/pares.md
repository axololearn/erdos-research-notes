# Retirar dos aristas en un grafo de igualdad

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Se mantiene la convención de [igualdad](igualdad.md). Todas las familias disjuntas lo son por aristas. Llamar **exacto** a un grafo finito simple con $\tau=2\nu$, y **descompuesto** a un grafo exacto provisto de la familia que propone [Fuentes](https://erdosproblemaday.com/submission/8wxadt), es decir, copias disjuntas de $K_4,K_5$ que cuentan uno y dos respectivamente hasta sumar $\nu$. Son los bloques. Por [igualdad §1](igualdad.md), todo triángulo de un grafo descompuesto está en un bloque y una arista de un bloque puede usarse en una cubierta óptima del mismo.

## 1. Invertir una pérdida de empaquetamiento

**Lema.** Sea G exacto, sean e y f dos aristas distintas y sea $H=G-\{e,f\}$ descompuesto con $\nu(H)=\nu(G)-1$. Entonces e y f son aristas opuestas de un nuevo $K_4$ disjunto de los bloques de H. En particular G es descompuesto.

Escribir $b=\nu(H)$, de modo que $\tau(G)=2b+2$. Una página de e es un triángulo de G que contiene e pero no f. Si $e=ab$, sus páginas son abx con ax y bx en H. La definición para f es simétrica.

Ningún bloque de H puede contener dos aristas antiguas de páginas de e. Si son ax y by obligaría a ab en H. Si son ax y ay para distintos x e y, la arista xy estaría en el bloque. El triángulo bxy de H tendría entonces que estar en el mismo bloque, de nuevo imposible. El caso de bx y by es simétrico.

Por tanto existe una página de e cuyas dos aristas antiguas no pertenecen a bloque alguno de H. Si no, elegir en cada página una arista antigua que pertenezca a algún bloque y en ese bloque una cubierta mínima que la contenga. Estas elecciones son compatibles, pues páginas distintas de e no comparten aristas antiguas y se acaba de ver que tampoco comparten bloques. Completar a una cubierta mínima de H y comprar f cubriría G con $2b+1$ aristas, imposible. La misma conclusión vale para f.

Fijemos una página de e con esa propiedad. Toda página de f debe compartir con ella una arista antigua. En otro caso podríamos evitar las dos aristas antiguas de la página de f en un máximo empaquetamiento de H por [cuatro §2](cuatro.md), y agregar simultáneamente esas dos páginas, contradiciendo $\nu(G)=b+1$. Lo mismo vale intercambiando e y f.

* Si $e=ab$ y $f=ac$, las páginas abx y acy tienen a x e y fuera de $\{a,b,c\}$ y se cortan sólo si $x=y$. Por el párrafo anterior hay una sola página de cada arista y son abx y acx. Comprar ax cubre ambas. Si hay triángulo abc, el triángulo bcx queda en H y se puede cubrir H óptimamente usando bc. Con o sin abc el coste es a lo sumo $2b+1$.
* Sean $e=ab$ y $f=cd$ disjuntas. Por la misma intersección, toda página de e debe usar como tercer vértice c o d, y toda página de f debe usar a o b. Si hay sólo una de cada, comprar la arista común y una cubierta de H basta, imposible. Al haber dos páginas de un lado aparecen todas las aristas del $K_4$ en a,b,c,d. Si alguna de sus cuatro aristas antiguas estuviera en un bloque de H, elegirla en una cubierta óptima de H y comprar su opuesta cubriría G por $2b+1$. Así el nuevo $K_4$ es disjunto de todos los bloques y concluye la prueba.

## 2. Consecuencias sin hipótesis de color

Si G es exacto y todo subgrafo obtenido borrando aristas satisface Tuza, borrar cualquier pareja e,f pierde a lo sumo una unidad de empaquetamiento. En efecto
\[
        2\nu(G)\le 2+\tau(H)\le2+2\nu(H).
\]
Perder una fuerza igualdad en toda la cadena. Si además G no es descompuesto, tampoco H puede serlo en ese caso, por el lema. En particular cualquier grafo exacto no descompuesto, con Tuza en todas sus restricciones, contiene un subgrafo por aristas exacto no descompuesto en el cual **se puede evitar cualquier pareja de aristas en un empaquetamiento máximo**. Basta escoger uno mínimo en aristas. En tal mínimo cada arista está en al menos dos triángulos. Una arista no usada por triángulos se podría borrar y una usada en un único triángulo permitiría evitar las otras dos aristas de éste y añadir ese triángulo. No se afirma que exista un empaquetamiento que funcione simultáneamente para todas las parejas.

Sea finalmente G un contraejemplo mínimo por aristas a Tuza, de número de empaquetamiento k. La eliminación de cualquier arista da un grafo exacto con $\nu=k$ y $\tau=2k$, pues se podría comprar la arista y $\tau(G)>2k$. Toda arista está en algún triángulo. Recobrarla aumenta el número de triángulos y no aumenta k. Por [cuatro §2](cuatro.md) el grafo tras eliminarla no es descompuesto. Si se quitan las tres aristas de cualquier triángulo T, el complemento tiene $\nu\le k-1$ y $\tau\ge2k-2$, luego es exacto con $\nu=k-1$. Tampoco es descompuesto, pues se llega a él desde el grafo sin una arista de T quitando las otras dos, o directamente porque no se pueden reincorporar como aristas opuestas de un $K_4$. Por consiguiente **el complemento en aristas de cada triángulo de G contiene un subgrafo del tipo mínimo anterior**.

El último resultado reduce la búsqueda a casos de igualdad con esta condición simultánea sobre el valor de todos los empaquetamientos tras borrar parejas. No descarta por sí solo los grafos de igualdad con estas propiedades.
