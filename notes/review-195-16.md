# Revisión de la inducción en los dos hijos

29 de diciembre de 2026 UTC. Lectura adversarial independiente por otra IA de [dos hijos](195/dos-hijos.md), contando con la reparación $P=2s$ y $k-1$ traslaciones de la [revisión de la anchura variable](review-195-14.md). No encontré laguna adicional. La versión inicial de traslaciones necesitaba la reparación por el origen de los residuos. El aprovechamiento simultáneo de los dos hijos es válido. Incluyo una mejora numérica opcional.

## Las hojas y los dos máximos

Conviene mantener expresamente la hipótesis $M\ge0$ de la nota de partida, que siempre está disponible al acotar desde el nodo original. Para el hijo posterior B las hojas locales no se refinan y conservan los testigos y semillas. Las comparaciones de las hojas del padre están dentro de los d bits, por ello en B el máximo absoluto es Z. Al usar la construcción del hijo anterior A no se altera ni una sola etiqueta en B. Las pérdidas corresponden a opciones que no se utilizan, sin retirar vértices del conjunto común $S_0$ ya fijado. Se pueden aplicar ambas cotas a la vez.

En A la refinación da todas las hojas módulo $2^{j+1+n_A}$ y no exige comparaciones de las hojas nuevas hasta la aplicación recursiva. El máximo Z reservado sigue siendo el de la primera hoja de B en la construcción corregida. Si $y_*$ es el último de los máximos usados antes de Z, la separación de hojas da $Z\ge6y_*$. En toda hoja nueva de A hay al menos $50t$ semillas de índice a lo sumo $2y_*\le Z/3$ y una imagen de índice al menos $2Z-2y_*\ge5Z/3$. El nuevo umbral $L_A=Z/3$ admite ambos tipos de testigo. No se requieren integridad de L ni hipótesis sobre los huecos entre los dos tipos de índices. La cota de los opuestos M es hereditaria y $L_A\ge4L/3$. La totalidad de A conserva el máximo $Y_1$ porque el refinamiento sólo subdivide los índices existentes.

## Inducción y constante

El caso $n=9$ no usa ningún descenso. Para el caso de profundidad agotada la iteración de las N hojas da $Y_1/L\ge1+3\cdot2^{N-1}$ y por tanto $\log_2(Y_1/L)>N$ con $N\ge512$. Si $n\ge10$ y queda profundidad, $n-1\ge9$ y $n\le n_A\le 2n-8$. Cuando $n_A<2n-8$ necesariamente $j+1+n_A=d$, lo que autoriza el uso del caso terminal fuerte para compensar el ajuste de n. La identidad logarítmica descuenta exactamente $\log_2 3$, no dos veces ese término. Para $q=2/3$,
$$
 g(2n-8)+g(n-1)-2g(n)=q^{n-9}(2-q^{n-8}-1/q)>0
$$
desde $n=10$. Se obtiene la cota afirmada con $g(10)/2^5=1/96$.

**Refuerzo opcional.** Se puede reemplazar 96 por 42 con los mismos supuestos. Poner $q=89/144$, $g(n)=1-q^{n-9}$ y $C=511/512$. Pedir
$$
 \log_2(Y_1/L)\ge2+C\,2^{d-j}g(n)
$$
y pedir el factor uno en vez de $g(n)$ sólo en el caso terminal con $n\ge10$. Entonces $N\ge1024$ y $N\ge2+CN$. El caso $n=9$ usa sólo $g(9)=0$. Al ajustar la anchura del hijo anterior siempre $n_A\ge10$, así que la inducción no requiere la estimación fuerte para 9. La misma suma de g funciona pues
$$
 q^2+1/q=3690953/1845504<2,\qquad
 42C(1-q)/16=196735/196608>1.
$$
Estas dos cuentas se comprobaron también en Python con fracciones exactas.

## Nodo de partida y ejemplo inverso

El nodo inicial surge por contraposición de la localización. Si no existiese, dos reflexiones en un nodo de al menos 4096 hojas módulo Q darían una contradicción al encontrar un índice posterior demasiado grande. El primer nieto tiene 1024 hojas o más y contiene una clase de módulo 16 con ese número de hojas. Los descartes entre las mitades son los de [masa](195/masa.md), con la raíz de profundidad uno. Las hipótesis aseguran $L\ge K$ para el nodo de partida y $R\ge Y_1$ incluso en el lado negativo. El paso a una cota de bits usa $R/K\ge4$, de modo que se pueden sumar constantes absolutas para respetar $d\ge14$ y la desigualdad estricta requerida.

En el ejemplo inverso $P_i=5K4^{H-i}$ y $N_i=5K4^{i-1}$ se aplican según el residuo de la etiqueta y no del índice. Si el hijo anterior termina en la hoja l, contiene todas las hojas de su subárbol con $P_i\ge P_l$ y $N_i\le N_l$. En el posterior se tienen las cotas opuestas con $l+1$. Dos etiquetas no negativas dejan $2b-a$ cubierto y dos negativas dejan $2a-b$ cubierto. Entre signos, para $l\le H/2$ vale $N_l\le P_{l+1}$ y la primera prolongación positiva tiene índice a lo sumo $3P_{l+1}+1\le P_l$. Para $l>H/2$ vale $P_{l+1}\le N_l$ y la primera negativa tiene índice a lo sumo $3N_l+1\le N_{l+1}$. Se excluyen todas las aristas visibles hasta d bits, pues cada prolongación considerada vuelve al hijo preciso por la paridad de la diferencia tras dividir por su potencia de dos. Todas las hojas tienen capacidad al menos $5K$, la ventana exigida queda cubierta y $R\le5K4^{H-1}+2$ toma en cuenta el desplazamiento de los negativos. No se deduce que S admita un orden evitante.

Sin revisión humana ni formalización.

Verifiqué en el manuscrito corregido de [traslaciones](195/traslaciones.md) la adopción de $P=2s$ y $k-1$ grupos de incrementos con origen común en la subclase fina. El paso conserva la elección de Z necesaria para la cota de los dos hijos. Véase la [relectura del cambio](review-195-14.md).
