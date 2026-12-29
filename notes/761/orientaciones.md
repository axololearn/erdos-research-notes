# Coste de una clase y constante principal de las paletas fijas

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Como en [Davis y Codex](https://itsdavis.com/solved-conjectures/results/erdos-761-orientations/fixed-palette-order-bound/), denotar por $u_q(G)$ menos el logaritmo natural de la probabilidad de que una orientación independiente uniforme de G admita una partición en q clases acíclicas, permitiendo clases vacías. Escribir $\tau_K(G)$ para el mínimo de vértices a suprimir con el fin de que G sea ordinariamente K-coloreable. Sean $L_1(t)=\ln t$ y $L_{j+1}(t)=\ln L_j(t)$ donde se definan.

**Proposición.** Hay una constante absoluta B tal que
$$
                         \tau_3(G)\le B u_1(G).                    \tag{1}
$$
El tres no se puede sustituir por dos. Para todo entero fijo $q\ge2$ hay $B_q$ tal que para K grande y todo grafo simple finito de orden n
$$
 \tau_K(G)\le n\exp\left[-\left(\frac1{3q!}-o(1)\right)
                 K L_{q-1}(K)\right]+B_q u_q(G).                  \tag{2}
$$
El error tiende a cero con K uniformemente en G. Para los grafos en que **toda** orientación se puede partir en q clases acíclicas,
$$
             \chi(G)\le(3q!+o(1))\frac{\ln n}{L_q(n)}.            \tag{3}
$$
La escala de (2) y (3) y el procedimiento inductivo son de Davis y Codex. Con su base de seis colores y la misma contabilidad de abajo se obtendría $6q!$ en (3). No se afirma que la constante de (3) sea óptima, ni se resuelve el umbral independiente de n del 761.

## 1. Ciclos y orientación

El número de orientaciones acíclicas de un grafo H es a lo sumo el número de sus bosques generadores, contando todas las elecciones de aristas sin ciclo incluidos los vértices aislados. En efecto, fijar una dirección de referencia por arista y representar cada orientación por sus bits. Una familia de vectores binarios tiene cardinal a lo sumo la cantidad de conjuntos de coordenadas sobre los que realiza todos los patrones. Para comprobarlo separar en dos familias sobre las demás coordenadas según el último bit. Los conjuntos realizados completamente por alguna de las dos lo están en la familia original. Los realizados por ambas también admiten agregar la última coordenada. Por inducción en el número de coordenadas y la fórmula de unión e intersección se concluye, con el caso de cero coordenadas inmediato para las dos familias posibles. Si un conjunto de coordenadas contiene un ciclo, se puede orientar éste cíclicamente y el patrón se hace imposible. Esto prueba la cota.

Para H 4-crítico con $t\ge5$ vértices, [Kostochka y Yancey](https://arxiv.org/abs/1209.1173) dan $|E(H)|\ge(5t-2)/3$. Por tanto el grado medio es al menos $46/15>3$. Aplicar [bosques (1)](bosques.md) con $p=1/2$ y $d=46/15$. Se sigue que $u_1(H)\ge c t$ para una constante positiva absoluta. Ajustarla permite incluir el único caso de cuatro vértices, el completo, que tiene una orientación con ciclo.

Tomar una familia maximal por inclusión de subgrafos 4-críticos de G disjuntos en vértices. Las restricciones de la orientación son independientes, de modo que $u_1(G)$ domina la suma de los costes de esos subgrafos. Al retirar sus vértices queda un grafo 3-coloreable por maximalidad, porque todo grafo no 3-coloreable contiene un subgrafo minimal con esa propiedad. Esto prueba (1). En un ciclo impar de orden t se tiene $\tau_2=1$ y $u_1=-\log(1-2^{1-t})\to0$.

## 2. El paso de registro

Reproducimos la reducción de [Davis y Codex](https://itsdavis.com/solved-conjectures/results/erdos-761-orientations/fixed-palette-order-bound/) para precisar qué constantes se consumen. Suponer $\tau_k(J)\le f_{q-1}(k)|V(J)|+B_{q-1}u_{q-1}(J)$ para todos los grafos J. Tomar $B_{q-1}\ge1$. Para todo grafo P de v vértices y grado mínimo al menos D grande, se puede retirar W tal que $P-W$ admite qk colores ordinarios y
$$
 |W|\le\left[f_{q-1}(k)+O_q\left(\frac{\ln^2D}D\right)\right]v
                       +B_{q-1}u_q(P).                          \tag{4}
$$

Para una asignación fija de q colores con e aristas monocromáticas la probabilidad de que las clases sean acíclicas es a lo sumo $(1+2e/v)^v2^{-e}$. En efecto, una orientación acíclica se determina por los grados de entrada, pues las aristas en desacuerdo de dos realizaciones tendrían entrada y salida iguales en cada vértice, forzando un ciclo si hubiese desacuerdo. Multiplicar las cantidades de elecciones por vértice y aplicar media aritmético-geométrica da la cota. Así, para una constante $a=a(q)$ suficientemente grande, la unión sobre las asignaciones con $e>av$ tiene probabilidad a lo sumo $\exp(-2v)$, usando que $(1+2x)2^{-x}$ es decreciente para x grande. Si $u_q(P)\ge v$ tomar $W=V(P)$. En otro caso hay probabilidad al menos $\exp(-u_q(P))/2$ de éxito con $e\le av$.

Para cada asignación de este último tipo existe un conjunto S y una lista X de excepciones de tamaño total $O_q(v\ln D/D)$ tales que todo vértice fuera de X tiene vecino en S y ninguno de sus vecinos en S es de su propio color. Muestrear con tasa $2\ln D/D$ da a lo sumo $v/D^2$ vértices sin vecino en media. Contar las dos orientaciones de las e aristas monocromáticas da como máximo $4av\ln D/D$ infracciones esperadas del segundo tipo. Registrar S, sus colores y X requiere $O_q(v\ln^2D/D)$ bits por la cota binomial. Asignar cada vértice fuera de X al grupo definido por el color de su primer vecino en S, según un orden fijo. Dentro de cada grupo se usaron a lo sumo $q-1$ colores.

La unión sobre registros implica que algún registro fijo da probabilidad de éxito en todos esos grupos con $q-1$ colores al menos $\exp(-u_q(P)-O_q(v\ln^2D/D))$. Las probabilidades se multiplican por tratarse de grupos fijos disjuntos, sin condicionar en la asignación previa. Al sumar la hipótesis inductiva para los grupos y agregar X se obtiene (4), empleando paletas disjuntas.

## 3. Conservar el coeficiente principal

Para $q=2$ usar $k=3$ y $f_1(3)=0$. Para $q\ge3$ fijar $\eta>0$ y tomar
$$
           k=\left\lceil (1+\eta)3(q-1)!\frac{\ln K}{L_{q-1}(K)}
                       \right\rceil.
$$
Entonces $L_{q-2}(k)\sim L_{q-1}(K)$ y por (2) para $q-1$, $f_{q-1}(k)\le1/K$ para K suficiente en función de $q,\eta$. Poner $D_0=\lceil K/\ln K\rceil$ y
$$
                    t=\left\lfloor\frac{K-D_0}{qk}\right\rfloor.
$$
En la etapa $i=0,\ldots,t-1$ quedan $K_i=K-iqk$ colores ordinarios. Pelar sucesivamente los vértices de grado menor que $K_i$, aplicar (4) al núcleo con $D=K_i$ y continuar en el grafo inducido por W. Si el núcleo es vacío se toma W vacío. Al final, descartar la región restante basta, pues se reconstruyen en orden inverso la coloración en paletas disjuntas y luego cada vértice pelado con uno de los $K_i$ colores.

Cada núcleo es subgrafo de G, así que su coste es a lo sumo $u_q(G)$. El coeficiente de v en (4) es como máximo $\rho=C_q\ln^3K/K<1/2$ para K grande. Sumando la progresión geométrica, la última región tiene tamaño a lo sumo
$$
                  n\rho^t+2B_{q-1}u_q(G).
$$
Como $-\ln\rho\sim\ln K$ y $t\sim K/(qk)$, se obtiene (2) para dos colores directamente. Para los demás se obtiene cualquier constante menor que $1/(3q!)$ al tomar $\eta$ tan pequeño como se quiera. La elección $B_q=2B_{q-1}$ no depende de $\eta$. Esto da la uniformidad afirmada.

Finalmente, si $u_q(G)=0$, tomar $K=\lceil(3q!+\epsilon)\ln n/L_q(n)\rceil$ con $\epsilon>0$ fijo. Se cumple $L_{q-1}(K)\sim L_q(n)$, así que la cota de (2) es menor que uno. Esto demuestra (3).
