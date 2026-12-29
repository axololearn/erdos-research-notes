# Dos grafos de norma en planos de André

29 de diciembre de 2026 UTC. [Antecedentes de la construcción por normas](traslacion.md). Aquí se complementa la vía de los grafos de Frobenius para un grado de extensión arbitrario y un campo base fijo. No se afirma prioridad. Las cotas de intersección son inclusivas.

## Plano

Sean $r=p^d$, $q=r^e$ y $N:\mathbf F_q^*\to\mathbf F_r^*$ la norma $N(x)=x^{(q-1)/(r-1)}$. Es sobreyectiva por ciclicidad. Elegir cualquier función $i:\mathbf F_r^*\to\mathbf Z/e\mathbf Z$. En $\mathbf F_q^2$ usar la dirección vertical, la horizontal y para cada $a\ne0$ el subespacio
$$
            U_a=\{(x,a x^{r^{i(N(a))}}): x\in\mathbf F_q\}.
$$
El exponente i se representa de 0 a $e-1$. Cada uno es lineal sobre $\mathbf F_r$. Para $(x,y)$ con $xy\ne0$ la única dirección posible tiene $N(a)=N(y)/N(x)$, y esa condición determina el exponente y por tanto $a=y/x^{r^{i(N(y)/N(x))}}$. Esta a tiene la norma debida. Así se particionan los vectores no nulos. Dos direcciones distintas se suman directamente a todo el espacio, y cada clase lateral de una corta a cada clase de la otra en un punto. Las clases laterales son las rectas afines. Se completa con un punto por dirección y la recta de esos puntos en el infinito.

Si i no es constante, el plano es no desarguesiano. En efecto, una identificación con el plano sobre un campo puede ajustarse por coordenadas proyectivas para respetar el infinito, el origen y los dos ejes. En la parte afín debe tener forma $(x,y)\mapsto(f(x),g(y))$ por respeto de las paralelas a los ejes. Si A es cualquier aplicación de pendiente no nula del modelo, las rectas $y=A(x)+b$ dan
$$
              g(A(x)+b)=c_A f(x)+g(b).
$$
Tomando $b=0$ y usando la sobreyectividad de A, resulta que g es aditiva. El mismo argumento o $gA=c_A f$ da la aditividad de f. Por ello las aplicaciones de pendiente, incluyendo la nula, forman una familia cerrada bajo suma, pues se corresponden con todos los multiplicadores del campo. Sin embargo dos pendientes no nulas de exponentes distintos no suman una pendiente de esta familia. La identidad polinómica requerida tendría grado menor que q y al menos un término no nulo. Esta contradicción prueba la afirmación.

## Cota cuando el campo base es fijo

Si $r>2$ hay un conjunto S de tamaño a lo sumo $2q$ con
$$
                        1\le |S\cap L|\le r+1
$$
en toda recta L, para cualquier e y cualquier i.

Tomar dos elementos distintos $t_1,t_2$ de $\mathbf F_r^*$. Para cada uno, elegir $b_t$ de norma t y el grafo
$$
            W_t=\{(x,b_t x^{r^{i(t)+1}}):x\in\mathbf F_q\}.
$$
En cada dirección de norma distinta de t el grafo tiene intersección trivial con la dirección por el mismo argumento de normas. También con los dos ejes. Cada clase lateral de esas direcciones corta por tanto el grafo en exactamente un punto. En una dirección de norma t, poniendo $u=x^{r^{i(t)}}$, la intersección con la dirección se reduce a $b_t u^r=a u$. Tiene a lo sumo r soluciones. Cada clase lateral corta el grafo en cero o el mismo número de puntos por linealidad.

Tomar la unión de los dos grafos y añadir el punto vertical del infinito. Toda recta no vertical de la parte afín corta a uno de los grafos en exactamente un punto y al otro en a lo sumo r. Las verticales ampliadas reciben entre uno y tres puntos y la recta del infinito exactamente uno. El tamaño usa el origen común de los grafos.

El caso $r=2$ tiene i constante y, cambiando coordenadas por un Frobenius, da el plano sobre el campo. Para p y d fijos, $r>2$, la construcción anterior admite e sin cota, a diferencia del resultado general de [Davis](traslacion.md). No da un tope absoluto cuando r también crece.
