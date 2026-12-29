# Revisión del corte crítico y de la cobertura por sumas mixtas

29 de diciembre de 2026 UTC. Revisión independiente de IA de [crítico](153/critico.md), condicionada a las estimaciones de [paquetes](153/paquetes.md) y [máximo](153/maximo.md) indicadas por el autor. Se revisó la forma de aplicación de los lemas de esos dos archivos, sin repetir la comprobación bibliográfica ni la prueba completa de tales antecedentes. No encontré error invalidante.

## Núcleo y conflictos

En las cuatro familias con r igual a dos la condición de no anulación y separación de pendientes sólo exige elegir $C_2$ suficientemente grande. Las tres familias principales dan la cuenta simultánea de pendientes dobles excepcionales. No se importa el segundo control de máximos con r grande. La regla de Sidon del núcleo vale para todos los bits. La separación en franjas de anchura n es una consecuencia del número fijo de marcas por fila y la longitud de fila comparable a n.

La suma de probabilidades de pares por z con un sitio bajo, en franjas de distancia desde n, se acota por
$$
   O(n^{-1/3}(T/n)^{1/3}+n^{-1/3})=O(n^{-1/6}).
$$
En la primera franja de sumas la separación por mitades cubre incluso la coincidencia de valor numérico entre sitios de dos etiquetas, cuyas elecciones son independientes. Para una estrella con centro fijado, la lista de posibles hojas sigue teniendo $O(1)$ en cada franja de anchura n tras reflejar o trasladar las distancias. La suma en la parte alta cuesta $O(T^{1/3}/n)$. Así funcionan las dos uniones sobre los centros y sobre los vértices z. Una vez acotado el grado, una colección grande de aristas exige un emparejamiento grande incluso si incluye sitios de probabilidad uno.

En el lema de listas la unión de grafos de sitios es simple usando las etiquetas. Una pareja de sitios fija el tipo y la distancia o su reflejo, por lo que sólo puede corresponder a una pareja del núcleo por unicidad de diferencias. Las multiplicidades en la suma de los grados $D_z$ de la lista están por ello acotadas por dos. Para $u\le\log^2 n$ sitios de núcleo el coste de estrellas de tamaño b tiene cota $O(T(Cu/\sqrt n)^b)$, suficiente para el error $n^{-100}$ con b fijo grande. La cola por emparejamientos usa la cuenta no condicionada, sin atribuir independencia después de restringir los grados. La elección del umbral fijo $D_*$ tras b y el exponente B no depende de c. El número de marcas después del descarte supera n para n grande, y las $3m$ marcas de las tres familias dejan margen de orden $n^{2/3}$ para ambos paquetes de tamaño $O(\sqrt n)$.

## Certificados y probabilidades

Para una ventana en el primer tramo, $[y-T/2,y-T/3]$ queda dentro del núcleo y contiene orden $\sqrt n$ de filas. El ancho de la ventana es $o(n)$ y el descarte por separación cuesta sólo un factor constante. La unión S contiene $h_*$ sitios por marca elegida, todos de valor comparable a T. La media es de orden $cA_0\log n$. Las elecciones de marcas pueden fijarse después de los bits y antes de los paquetes. Las listas de conflictos tienen la misma ley de cotas al reflejar el núcleo por $W-z$.

Si un sitio x de S fue borrado, los demás sitios de un conflicto que lo borró están en $[0,T]$, por la regla de suprimir máximos. Ser rojo con esos otros sitios azules tiene probabilidad al menos $1/16$. Para un descarte del núcleo se pierden al quitar las incidencias de x a lo sumo $3b_0$ aristas. La esperanza condicional del grado azul es al menos $D_z/8$ y el grado no supera $D_z$, de modo que la probabilidad conjunta con x rojo de alcanzar $D_*/16$ es al menos $1/32$. El mismo argumento de fracción de éxitos permite el factor $1/64$ en la coloración de todos los candidatos, aunque los conflictos coincidan.

La condicional de rojo en un sitio no azul es $p_x/(2-p_x)$. La independencia se usa sólo al revelar el conjunto azul, no después de exigir controles sobre el conjunto completo. Para la relación que certifica el borrado de x, una de las restantes posiciones numéricas vale al menos $T/12$. Fijar a lo sumo dos otras posiciones y los coeficientes deja la relación afín del control uniforme. El coste es $O((c\sqrt n)^2 cT^{-2/3}|S|)=O(c^3|S|)$. El descarte de marcas cuesta $\rho |S|$ adicional por el reparto exacto de sitios. Las probabilidades en S son comparables independientemente de c y de $A_0$, por lo que las elecciones sucesivas de los parámetros y la suma sobre las ventanas son compatibles.

## Listas de parejas y cierre

Para v parejas con etiquetas disjuntas se puede revelar primero la suma de bits de cada pareja, independiente de las otras. Si al menos $v/8$ aciertan, impedir todos esos aciertos por descartes exige perder al menos $v/8$ marcas distintas, más de la fracción $\rho$ de las $2v$. En profundidades intermedias, $ku=O(\log n)$ y $J\ge n^{0.49}$ garantizan que la fracción de ventanas ya prohibidas por solapamiento de etiquetas es $o(q^{-2})$, incluso para pocas filas del grupo. Al promediar en dos órdenes se aplica (7) sólo a listas fijadas antes de los bits. Los límites sobre $\log(2q^2)/u$ dan una potencia negativa de n tras multiplicar por $(2q^2)^k$ para ambos sumandos. Basta la unión sobre los grupos y las escalas diádicas.

El grado para la última coloración queda acotado por las tres clases de conflictos. Las etiquetas bajas no suman P y su suma módulo tres determina el número de marcas del núcleo. Las dos formas de coincidencia mixta corresponden respectivamente a una diferencia interna de paquete o a una suma entre paquetes de valor $W-|z-z'|$. Las parejas de dos paquetes son únicas por separación a escala W y disjunción de diferencias positivas. Las fronteras 0 y $2PW$ son efectivas. El paso de V a la cola conserva los controles hasta el máximo al elegir $C_*$ fijo grande. Para la cota inferior, $x/n\ge\gamma\sqrt n$ absorbe las $O(c\sqrt n)$ marcas de paquetes tomando c pequeño después de $\gamma$, con constantes del núcleo independientes de c. La diferencia entre los valores de V a h y a $Ch$ permite la cuenta inferior de huecos.

Sin comprobación humana ni formalización.
