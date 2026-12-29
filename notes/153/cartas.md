# Una coordenada por recta para todos los recortes de norma de Fourier pequeña

29 de diciembre de 2026 UTC. Extensión de [las rectas proyectivas](rectas.md) para [Erdős 153](https://erdosproblemaday.com/problem/153). Se emplean los grupos F,E,K,G, las rectas $U_a$ de $q+1$ puntos con $a\in F^*$ y el periodo $L=q^3+q^2+q+1$ definidos allí. En particular q es una potencia de primo impar. No se presupone que la unión de todas las fibras completas sea Sidon. La afirmación es condicional sobre las uniones que sí lo sean tras levantar los residuos a enteros.

## Dos afirmaciones

Se puede fijar **una carta proyectiva** $\lambda_a:U_a\longrightarrow\mathbb P^1(F)$ por cada a, antes de elegir qué rectas o qué porciones de ellas se van a conservar. Cada carta es una identificación proyectiva con la recta de coordenadas $F\cup\{\infty\}$. Las cartas pueden depender de q y de los parámetros del modelo. Para un conjunto $X\subseteq F$ escribimos
$$
 \mathcal A(X)=\sum_{\xi\in F}\left|q^{-1}\sum_{x\in X}\psi(-\xi x)\right|,
 \quad\psi(t)=\exp\big(2\pi i\operatorname{Tr}_{F/\mathbb F_p}(t)/p\big),
$$
donde p es la característica. Sea $0<\alpha\le1$ fija y $1\le B=B(q)=o(q^{1/12})$. Elegir $1\le m\le q-1$ etiquetas distintas y, en cada una, un conjunto $X_a\subseteq F$ con
$$
 |X_a|\ge\alpha q,\qquad \mathcal A(X_a)\le B.
$$

1. En cada recta elegida tomar cualquier conjunto de puntos que contenga $\lambda_a^{-1}(X_a)$. Los demás puntos de esa recta son opcionales.
2. En la versión aleatoria, antes de las elecciones de etiquetas y conjuntos, muestrear cada punto de todas las rectas con probabilidad $\rho=\rho(q)\in(0,1]$, de manera independiente. Se exige luego en cada recta elegida sólo la parte muestreada de $\lambda_a^{-1}(X_a)$. Los demás puntos de esa recta vuelven a ser opcionales. Suponer que
$$
 \rho^6 q/(B^2\log^2 q)\longrightarrow\infty.
$$

En las dos versiones se permite cualquier identificación común de G con los residuos módulo L y una traslación modular común. Para cada recta elegir un corte propio de L enteros consecutivos y representar en él todos los residuos tomados de esa recta. No se añaden marcas ajenas a las rectas elegidas. Si la unión A es Sidon de enteros, entonces
$$
 Q(A)\gg_\alpha (q/m)^2(1+\log m)\gg_\alpha\log q.
$$
La garantía es simultánea para todas las elecciones posteriores, siempre en la primera versión y con probabilidad que tiende a uno en la segunda, para q suficientemente grande. Los umbrales asintóticos pueden depender de las funciones B y $\rho$. Las cartas son las mismas en ambas versiones y no dependen de $\alpha,B,\rho$.

En particular, para q primo sirven todos los intervalos de al menos $\alpha q$ coordenadas consecutivas en $\mathbb Z/q\mathbb Z$, incluso después de transformaciones afines invertibles de la coordenada. En efecto, por la suma geométrica, para $0<|j|\le q/2$ el coeficiente de Fourier normalizado del intervalo tiene módulo a lo sumo $1/(2|j|)$, y la transformación afín permuta los módulos de los coeficientes. Entonces $B=O(\log q)$ y en la segunda versión basta $\rho=q^{-1/6+\varepsilon}$ con $0<\varepsilon<1/6$ fija.

## Las seis posiciones en una curva

Para cada pareja de etiquetas distintas no opuestas, fijar el orden a,b que da la intersección de género uno de [la nota previa](rectas.md#una-curva-de-género-uno). Sea C su modelo liso proyectivo sobre F. Hay $q+1+O(\sqrt q)$ puntos racionales. Cada uno representa la misma clase de cociente de tres maneras, de tipos $aa,ab,ba$. Los tres numeradores y los tres denominadores son las seis posiciones. Una marca fija aparece a lo sumo dos veces en una posición fija al variar el punto de C, por la intersección con una recta en la nota previa.

Necesitamos que las seis posiciones sean funciones de C a las correspondientes rectas proyectivas, de grado a lo sumo dos. He aquí los detalles geométricos de esta afirmación. Llamar $V_i$ al subespacio vectorial cuya proyectivización es $U_i$, y escribir $\xi$ para el representante en K del punto de cociente. Para el tipo ij el denominador es el núcleo proyectivizado de la aplicación F-lineal
$$
 V_j\longrightarrow K/V_i,\qquad w\mapsto \xi w\bmod V_i.
$$
En cada punto racional de la curva esa matriz tiene rango uno. El determinante se anula por (1) de la nota previa. Para que el rango fuese cero tendrían que anularse los dos coeficientes de la ecuación de z anterior al desarrollo (2) de esa nota. Esto daría $y=0$ y por (3) $x=0$, imposible. La igualdad de determinante cero es algebraica y se mantiene sobre el cierre, como se ve también tomando el determinante de $z\mapsto Az-Bz^q$ en una base de E sobre F, que es $N(A)-N(B)$. Por tanto el núcleo determina un mapa racional, regular en los puntos racionales por el rango uno. El numerador se obtiene multiplicando por $\xi$. Ambos mapas se extienden en la curva lisa y no son constantes para q grande, por la cota de dos apariciones.

Sobre el cierre algebraico, la intersección proyectiva dada por las dos cuadráticas (3) de la nota previa no contiene ninguna recta. La parte $s=1$ es irreducible y tiene modelo liso de género uno. En $s=0$ hay sólo un número finito de puntos, pues $N(z)=0$ deja dos direcciones geométricas y para cada una hay a lo sumo dos valores proyectivos de r tras normalizar la dirección. El caso $z=0$ no deja punto. Para el valor genérico w del denominador, multiplicar por w es invertible en el álgebra de dimensión cuatro tras extender escalares. Su determinante no es idénticamente nulo porque en cada punto racional no nulo sí es invertible. Así $\xi$ yace en la recta $V_i/w$ sobre el cuerpo de funciones del parámetro w. Al menos una de las cuadráticas se restringe a un polinomio no nulo de grado a lo sumo dos en el parámetro de esa recta. Esto prueba que la extensión de cuerpos de funciones sobre el parámetro w tiene grado a lo sumo dos, pues las coordenadas de $\xi$ generan el cuerpo de C. Para los numeradores, invertir $\xi$ intercambia los papeles de los dos subespacios. La inversión es birracional en C, pues está definida en el abierto de elementos invertibles, no vacío por los puntos racionales, y preserva las dos cuadráticas de pertenencia. En efecto, en ese abierto intercambia ij con ji, que dan la misma condición por (2) de la nota previa. Esto da la misma cota de grado.

## Elección de las cartas

Para cada pareja no opuesta reunir en una sola posición los mapas idénticos a una misma recta. Se pediría pertenencia al mismo conjunto en todas esas posiciones. Quedan a lo sumo seis mapas no constantes de grado a lo sumo dos. Para cada etiqueta se escoge el punto racional de su recta que debe ir a infinito. Queremos que los mapas seguidos de sus cartas no compartan polos geométricos. Se admiten excepciones.

* Dos mapas distintos a una misma recta coinciden en a lo sumo cuatro puntos geométricos de C, por la suma de sus grados. En efecto, el divisor de coincidencia se obtiene de la diagonal de bidegrado $(1,1)$. En una pareja de etiquetas hay como máximo 15 parejas de mapas. Para una etiqueta fija, una pareja de etiquetas impide por este motivo a lo sumo 60 elecciones de su infinito. Al promediar sobre los $q+1$ puntos posibles, al menos la mitad de ellos producen a lo sumo 120 compañeras malas por esta causa en esa etiqueta. Reservar esos puntos como candidatos.
* Si los dos mapas van a rectas distintas, una vez fijado el infinito de la primera, la preimagen tiene a lo sumo dos puntos geométricos. Cada uno impide a lo sumo una elección de infinito de la segunda. Para una pareja de etiquetas esto impide a lo sumo 30 elecciones. Recorrer las etiquetas en cualquier orden. Al escoger entre los candidatos de la etiqueta actual, la media del número de conflictos de este tipo con etiquetas anteriores es a lo sumo 60. Escoger un candidato con a lo sumo esa cantidad.

Fijar cualquier carta con el infinito elegido en cada recta. Llamar excepcionales las parejas con algún conflicto y las parejas de opuestos. Entre cualesquiera l etiquetas hay a lo sumo $181l$ parejas excepcionales, sumando los dos cargos anteriores y los opuestos. En particular un conjunto con todas sus parejas excepcionales tiene tamaño a lo sumo 363.

## Mezcla y colisiones

En una pareja no excepcional escribir $f_1,\ldots,f_e$ para los mapas reducidos seguidos de las cartas, con $e\le6$. Para un vector no nulo $\zeta\in F^e$, la función $\sum_j\zeta_j f_j$ tiene algún polo de orden uno o dos, pues los divisores polares tienen soportes disjuntos. La característica es impar y la función no puede ser de la forma $h^p-h$ sobre el cierre, pues todo polo de esa expresión tiene orden múltiplo de p. Por el [teorema de Bombieri para sumas sobre curvas, teorema 5 en esta referencia](https://drops.dagstuhl.de/storage/00lipics/lipics-vol374-icalp2026/html/LIPIcs.ICALP.2026.68/LIPIcs.ICALP.2026.68.html), la suma de $\psi(\sum_j\zeta_j f_j)$ sobre C racional fuera de todos los polos es $O(\sqrt q)$. El género es uno y la suma de grados polares a lo sumo doce. Excluir también los polos de los mapas de coeficiente cero cuesta a lo sumo doce términos.

Al desarrollar los indicadores de los $X_i$ de las etiquetas correspondientes mediante Fourier, el número de testigos cuyas seis posiciones están dentro de los recortes es
$$
 (q+O(\sqrt q))\prod_{j=1}^e\frac{|X_{i(j)}|}{q}+O(B^e\sqrt q)
 \ge \tfrac12\alpha^6 q
$$
para q suficientemente grande. Se excluyen los polos, el término del vector cero usa la cuenta de C y el resto usa la suma de módulos de los coeficientes de Fourier. Se tiene $B^6\sqrt q=o(q)$.

Por la propiedad de sumas triples en [rectas](rectas.md#cortes-distintos-y-huecos), un arco de longitud $\eta L$ contiene a lo sumo $(18\eta L+6)^{1/3}$ puntos de cada recta. Fijar $\eta>0$ suficientemente pequeña según $\alpha$ para que esto no supere $\alpha^6 q/100$ para q grande. Si dos inicios de cortes distan a lo sumo $\eta L$, la restricción a la ventana común pierde a lo sumo esa cantidad por recta. En cada una de las seis posiciones se pierden como máximo dos testigos por marca de la etiqueta correspondiente. Quedan al menos $\alpha^6 q/4$ testigos de tres representaciones. En la primera versión ya es una contradicción a la unicidad entera. En la segunda, cada testigo comparte alguna marca con a lo sumo 72 testigos, incluyéndose a sí mismo, porque cada marca está en a lo sumo doce y hay seis posiciones. Por elección sucesiva de testigos con soportes disjuntos se obtienen $\gg_\alpha q$ que sobreviven a la muestra con probabilidades independientes de al menos $\rho^6$. La probabilidad de que fallen todos es a lo sumo $\exp(-c_\alpha q\rho^6)$.

## Uniformidad tras el muestreo

Hay a lo sumo $\exp(O(B^2\log^2 q))$ conjuntos X con $\mathcal A(X)\le B$. Para verlo, escribir su indicador como esperanza de una variable aleatoria que es una función de x. Cada valor posible es cero o $2B$ por un carácter multiplicado por uno de $1,-1,i,-i$. Basta repartir las partes reales e imaginarias de los coeficientes de Fourier entre esos cuatro signos con probabilidades proporcionales a sus módulos divididos por $2B$, pues la suma de esas probabilidades es a lo sumo uno. Promediar $O(B^2\log q)$ copias independientes. Por Hoeffding para la parte real y la unión sobre los q puntos, con probabilidad positiva el error real es menor que $1/3$ en todos los puntos, eligiendo la constante suficientemente grande. El umbral $1/2$ recupera X. Contar las listas de las $4q+1$ opciones da la cota.

Basta tomar la unión de los malos sucesos de parejas sobre los recortes respectivos y $q^{O(1)}$ elecciones adicionales. En efecto, hay a lo sumo $q^2$ parejas, $L^2$ identificaciones con traslación y $O(L^2)$ elecciones de los dos inicios cercanos salvo traslación común múltiplo de L. La hipótesis de $\rho$ hace que la probabilidad total tienda a cero. Asimismo, en toda etiqueta, cualquier recorte admisible conserva una marca de la muestra fuera de cada arco de longitud $\eta L$, con alta probabilidad simultánea. Antes de muestrear hay al menos $\alpha q/2$ marcas del recorte fuera, cada fallo cuesta $\exp(-\alpha q\rho/2)$ o menos y basta unir sobre los recortes y una cantidad polinómica de arcos con extremos en sitios enteros y demás decisiones. En la primera versión esto se cumple directamente por el tamaño del recorte.

De este modo en cada tramo de longitud $\eta L$ hay a lo sumo 363 inicios de cortes y cada recta elegida aporta marcas de diámetro mayor que $\eta L$. Se deduce $D=\operatorname{diam} A\gg_\alpha m L$ y en cada intervalo de longitud $W\ge L$ hay $O_\alpha(W/q^2)$ marcas. Se repite el recorte de huecos de [la nota previa](rectas.md#cortes-distintos-y-huecos), usando únicamente $|A|\le m(q+1)$ y las cotas anteriores, para obtener el resultado.

No se concluye la divergencia para recortes arbitrarios de densidad positiva. La restricción de Fourier se aplica al recorte obligado antes del muestreo en las cartas que se eligieron. No se demuestra que todas las cartas sirvan ni que se permitan traslaciones modulares independientes por recta.
