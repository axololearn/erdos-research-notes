# Dos familias de bipartitos con relaciones de signos arbitrarias

30 de diciembre de 2026 UTC. [Fuentes](frontera-dual.md). La [reducción por codegrados](lados.md) conduce a la familia siguiente si se quita la restricción de tres componentes.

## 1. Plantillas

Partir los vértices en dos familias de grupos disjuntos, U y V, de masas $u,v>0$ con $u+v=1$. En cada grupo hay dos clases $+,-$. Dentro de una familia sólo se permiten aristas entre las clases opuestas de un mismo grupo. Fijar una matriz S de signos arbitrarios cuyas filas son los grupos de U y las columnas los de V. Entre el grupo i de U y el j de V sólo se permiten aristas si el producto de los signos de las clases es $S_{ij}$. Esto excluye todos los triángulos.

Suponer que en cada grupo la clase mayor tiene a lo sumo $(1+\eta)/2$ de la masa del grupo. Se obtiene el 128 siempre que
$$
                      (1+\eta)^2\le16/15.                          \tag{1}
$$
Para clases de igual masa en cada grupo se obtiene incluso
$$
                    \beta\le uv\frac{9-\sqrt{17}}{64}
                     \le\frac{9-\sqrt{17}}{256}<.01906.           \tag{2}
$$
No se exige igualdad de masas **entre** grupos ni de las dos familias.

## 2. Dos elecciones de una mitad

Elegir nombres para que $u\ge v$. Sean $p_i,q_j$ las masas de los grupos relativas a su propia familia, así que ambas listas suman uno. Escribir $k=\sum_i p_i^2$. El coste A dentro de U es a lo sumo $u^2k/4$ por suma de los productos de clases opuestas.

Usar la bipartición de U en los dos signos. Si una clase tiene masa al menos medio el coste buscado es cero. En caso contrario ambas clases tienen masa al menos $u-.5$. Elegir una de ellas con probabilidad proporcional a su masa y retirar masa $u-.5$ proporcionalmente de ella. Las aristas internas pierden en promedio una proporción $2(u-.5)/u$ de su peso. Por tanto
$$
                       \beta\le vA/u\le uv k/4.                     \tag{3}
$$

Ahora elegir un signo $\sigma_i$ por fila y $\tau_j$ por columna. Formar un lado con las clases elegidas y otro con las opuestas. En cualquiera de los dos sólo contribuyen las parejas con $S_{ij}\sigma_i\tau_j=1$. En cada una el coste es a lo sumo $uv(1+\eta)^2p_iq_j/4$. Elegir los $\sigma_i$ como signos aleatorios independientes, cada uno con media cero. En cada columna escoger $\tau_j$ para que $\tau_j\sum_i S_{ij}p_i\sigma_i\le0$. Por [Khintchine](https://link.springer.com/article/10.1007/s00208-023-02669-9) el valor absoluto de esa suma tiene esperanza al menos $\sqrt{k/2}$. Ponderar las columnas por $q_j$ y tomar una realización al menos tan buena como la media. Una de las dos partes tiene masa al menos medio. Usarla y recortar, con lo que
$$
                \beta\le uv\frac{(1+\eta)^2}{8}(1-\sqrt{k/2}).      \tag{4}
$$
Si $k\le.32$ aplicar (3). En otro caso (4) y (1) dan $\beta\le .08uv\le.02$. Para $\eta=0$ el máximo del mínimo entre (3) y (4) está donde coinciden, con $\sqrt{k/2}=(\sqrt{17}-1)/8$, lo que da (2).

## 3. Aplicación sin cota de componentes

Usar la notación de [lados](lados.md). Sustituir la hipótesis $a_U>1/8$ por $a_U>0$, conservando $a_U+2b_U>1$ y $a_V+4b_V>2$. Su prueba sigue dando bipartición de cada componente interior de U y una palabra de signos en cada vértice de V, con palabras opuestas sobre las aristas de V. Por tanto también las componentes interiores de V son bipartitas. Cada una tiene una palabra fija en una clase y su opuesta en la otra, por conexión. Esto da exactamente una plantilla del §1, al definir S por las palabras de los vértices positivos de V. Si en todas las componentes interiores los grados internos son constantes positivos dentro de cada componente, las dos clases tienen igual masa por doble conteo. Se aplica (2). En particular en una bisección con interiores regulares de grado a y grados cruzados constantes b, medidos sobre la masa total, basta $a>0$, $a+2b>.5$ y $a+4b>1$.
