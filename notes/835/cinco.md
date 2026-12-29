# Cinco clases en orden dieciséis

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). En la notación de [conectividad](conectividad.md) fijar $k=16$ y $s=5$. Si las cinco clases admiten un corte de componentes, en **cada** enlace no constante de diecinueve puntos se cumplen las siguientes restricciones.

1. Los vértices con seis vecinos azules forman un conjunto independiente en el grafo azul. Análogamente para el rojo.
2. Hay por lo menos un vértice puro.

Para la primera, supongamos que x e y son vecinos azules, ambos de grado azul seis. Cada arista azul necesita cinco vecinos comunes de su marca, por los terceros puntos en las cinco descomposiciones en triángulos. Por tanto x y sus seis vecinos forman una clique azul y es el mismo vecindario cerrado para y.

Al mirar los triángulos de cada una de las cinco clases por x se obtiene una factorización del completo sobre sus seis vecinos en cinco emparejamientos perfectos. Al hacer lo mismo por y, identificar en la segunda lista el vértice x con el vértice y de la primera. Los otros cinco puntos conservan sus etiquetas. Para cada z entre los cinco puntos, el factor que contiene la arista yz en la primera lista corresponde a la misma clase que el que contiene xz en la segunda, por el triángulo xyz.

Dos factorizaciones del completo en seis puntos siempre tienen un factor común. Recordamos una cuenta del [hecho clásico](https://linear.pugetsound.edu/eagts/section-19.html). Hay quince emparejamientos perfectos. Cada uno es disjunto de ocho de los demás, pues cada una de sus tres aristas participa en otros dos emparejamientos, todos distintos. Dos emparejamientos disjuntos forman un hexágono y el grafo restante es un prisma triangular. Para completar la factorización, cada factor adicional debe usar una de las tres aristas entre las bases del prisma y una de cada triángulo. En efecto debe usar al menos una entre las bases y sólo hay tres para tres factores. Esto determina los tres factores y todos sirven. Así hay $15\cdot8/(2\cdot10)=6$ factorizaciones y cada factor aparece en dos. Dada una factorización, los otros cinco ejemplares de sus cinco factores deben aparecer en cinco factorizaciones distintas, pues un par de factores ya determina la factorización.

Por consiguiente uno de los factores coincide en ambas listas. La arista que incluye la etiqueta identificada muestra que es de la misma clase en ambas. Cualquiera de sus dos aristas restantes pertenece entonces a dos triángulos distintos de una misma clase, imposible.

Para la segunda afirmación, si todos los vértices son mixtos entonces $b+r=18$ y los grados posibles son $6,8,10,12$ por la paridad de las descomposiciones. En la desigualdad (2) de [conectividad §2](conectividad.md), con $u=0$, el aporte de un vértice a la derecha menos la izquierda es $b(b-6)+r(r-6)-br$. Vale cero en los dos extremos y es negativo en los grados interiores. Por tanto cada vértice es de grado seis en exactamente una marca. Si hay a vértices de grado seis azul y $19-a$ de grado seis rojo, cada uno de los seis vecinos de esa marca está en el otro tipo. Las aristas entre tipos se contabilizan exactamente una vez por su extremo de grado seis de la marca correspondiente. Debería cumplirse
$$
                        a(19-a)=6\cdot19,
$$
imposible pues $a(19-a)\le90$.

La segunda propiedad equivale a que todo conjunto de trece puntos se extiende a un núcleo no mixto de catorce. No se concluye que todos los núcleos sean no mixtos y la conectividad para cinco clases sigue pendiente.

La [adenda de revisión](../review-835-doce.md) cubre el caso de cinco clases. El [programa](../../experiments/835/links.py) comprueba la intersección de las seis factorizaciones del completo de orden seis y las desigualdades de los dos grados.
