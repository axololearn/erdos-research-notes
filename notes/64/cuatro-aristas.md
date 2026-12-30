# Qué ocurre en la ventana cuando sólo pasan dos vías

30 de diciembre de 2026 UTC. Ampliación de [vías](vias.md) con el ajuste elemental de [peldaños](peldanos.md). [Antecedentes](frontera-bloques.md).

## 1. La condición necesaria

Fijados $\epsilon>0$ y L entero positivo, hay constantes $C,c>0$ con la siguiente propiedad. En cualquier grafo simple cúbico 3-conexo suficientemente grande, sin ciclos de longitud potencia de dos y con diámetro al menos $\epsilon n$, hay al menos cn conjuntos disjuntos de vértices de tamaño entre L y C con estas propiedades.

* Cada conjunto induce un grafo conexo F. Salen exactamente cuatro aristas, en cuatro puntos distintos, clasificados en dos izquierdos y dos derechos.
* Hay al menos un par de caminos disjuntos en vértices en F desde la izquierda a la derecha, cubriendo los cuatro puntos. Una **travesía** es cualquiera de estos pares, en cualquier emparejamiento. Su coste es la suma de longitudes.
* Todos los costes son congruentes entre sí módulo cuatro. Ninguna travesía de coste mínimo cubre todos los vértices de F.
* Las distancias entre puntos de lados distintos son al menos L, incluso medidas en el grafo entero.

## 2. Franjas repetidas

Negar la afirmación y tomar una sucesión de grafos de orden creciente de modo que para cada C fijo el máximo número de conjuntos disjuntos como los del enunciado sea $o(n)$. Se consigue tomando sucesivamente $C=j$, proporción menor que $1/j$ y orden al menos j. Repetir [vías §1](vias.md) separando las secciones al menos $L+10$ niveles. En cada ventana de R niveles se obtienen linealmente en R muchas franjas de talla acotada por una constante fija B, escogida con las cotas uniformes de aquella prueba.

Podemos exigir que la ventana no contenga ningún conjunto del enunciado de tamaño hasta B. Para R fijo hay $o(n)$ ventanas que lo contienen, porque son disjuntas. Como se descartaban $o(n)$ ventanas ya antes de elegir d suficientemente grande según R, el mismo procedimiento sirve. En detalle, R se fija después de las constantes de densidad y longitud de los cortes, de modo que su cota de masa $10CR/\rho$ (con C de vías §1) y su mínimo lineal de cortes determinan B uniformemente para todos los R grandes.

Cada componente de una franja contiene r vías completas dentro de ella y tiene $2r$ aristas exteriores. No puede ser $r=1$ por 3-conexión. Tomar un tipo fijo de franja de talla a lo sumo B que se repita linealmente como en vías §2. Si contiene una componente con al menos tres vías, el ajuste y el cierre de vías §§2–3 se aplican sin cambio. Usaban 3-conexión y la disponibilidad de tres vías en la componente elegida. Por tanto basta examinar una componente fija F de dos vías. Los cortes que la delimitan son exactamente los cuatro contactos del enunciado y las distancias entre lados están garantizadas por los niveles. En particular hay una travesía.

## 3. Un cierre de una arista

Existe una travesía con una arista directa entre los dos caminos. Elegir entre todas una que minimice la distancia entre ellos dentro de F, y un camino de enlace mínimo. Si tiene interior, al borrar sus dos extremos el interior todavía puede llegar a algún otro punto de la travesía. En efecto, por 3-conexión hay tal camino en todo el grafo y no puede dejar F sin tocar antes la travesía, que contiene todos los puertos. Por tanto existe un tramo desde el interior del enlace a otro punto de uno de los dos caminos, con interior disjunto del enlace y de ambos caminos. Reemplazar en ese camino el segmento entre el extremo del enlace y el contacto nuevo por el prefijo correspondiente del enlace y el tramo. Es una travesía y el resto del enlace acorta la distancia. Contradicción.

Si dos costes difieren en e positivo no divisible por cuatro, usar las copias impares de F como lugares de cierre mediante esa arista directa, y las pares para elegir entre esos dos costes, empezando por el menor. Fuera de esas copias se siguen las dos vías originales. Registrar z como en [vías §3](vias.md), en los cierres. Los registros crecen estrictamente, en un intervalo de talla $O(R)$ y con densidad positiva. Entre dos de ellos el ciclo tiene longitud $z_j-z_i+2$ y se puede alargar en múltiplos de e hasta al menos $(j-i)e$ unidades extra.

Retener un residuo de z módulo e y fijar h como en [peldaños §2](peldanos.md), con $2^{1+th}\equiv2\pmod e$. En un intervalo de talla B'm subdividido en B' celdas de m enteros con densidad al menos $\beta/4$ en cada una, siendo $\beta$ la densidad mínima retenida, elegir una potencia p de esa forma entre $B'm/2^{h+1}$ y $B'm/2$. Tomar $B'>1000\cdot2^h/\beta$, celdas 0 y $\lfloor p/m\rfloor-2$. Como en vías, la longitud es a lo sumo p, difiere de p en a lo sumo $4m$, tiene el residuo debido y hay más de $4m$ ajustes intermedios. Se obtiene la potencia, imposible. Así los costes son congruentes módulo cuatro.

## 4. Una travesía mínima no puede cubrir F

Suponer que una travesía de coste mínimo cubre F. No puede haber una cuerda en ninguno de los caminos, por acortamiento. Cada vértice tiene exactamente una arista disponible, incluso en los puertos al descontar la arista exterior. Resulta una escalera de permutación. Toda inversión permite intercambiar las dos salidas con el ahorro del [§2 de peldaños](peldanos.md). Si el ahorro es cero hay un cuadrado y si es positivo contradice la minimalidad del coste. Sin inversiones resulta la permutación identidad y dos peldaños consecutivos también dan un cuadrado. Esta simplificación se debe a la [lectura independiente](../review-64-ventanas.md).

Se verifican todas las exigencias del enunciado para F en la ventana seleccionada para evitar tales conjuntos. Esta contradicción termina la prueba. Queda la posibilidad de una bolsa con vértices ajenos a los dos caminos mínimos.
