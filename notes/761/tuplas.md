# Bosques por colores en grafos de desplazamientos de tuplas

29 de diciembre de 2026 UTC. Primer cambio del 761. [Antecedentes](frontera.md). Todos los logaritmos en esta nota son en base dos.

Sea $S_r(n)$ el grafo sobre las r-tuplas crecientes de $[n]$. Cada $(r+1)$-tupla creciente da una arista entre su prefijo y su sufijo de longitud r. La dirección del prefijo al sufijo se llama natural. Es acíclica pues crece el primer símbolo. Escribir $\delta$ para el máximo número dicromático sobre todas las orientaciones, y $\operatorname{va}$ para el mínimo número de clases que inducen bosques. Siempre $\delta\le\operatorname{va}\le\chi$.

Para q colores tomar el conjunto parcialmente ordenado $P_0$ de q puntos incomparables, y $P_{j+1}$ el conjunto de ideales de $P_j$, ordenados por inclusión. Se admiten el vacío y el total. Un ideal contiene con cada elemento todos los menores. Poner $M_j=|P_j|$ y $w_j$ su anchura, el mayor tamaño de una anticadena. Dar a cada color peso uno y en cada etapa siguiente a un ideal I el peso
$$
                  a(I)=\sum_{A\in\max I}a(A).                   \tag{1}
$$

## 1. Umbrales

Sean $V_r(q)$ y $N_r(q)$ los mayores n con $\operatorname{va}(S_r(n))\le q$ y $\delta(S_r(n))\le q$, respectivamente. Para $r\ge2$, $q\ge1$, poner
$$
     M=M_{r-1},\qquad L=M+\sum_{I\in P_{r-1}} a(I),
     \qquad R=q\prod_{j=1}^{r-2}((2+\sqrt2) w_j).
$$
Se tiene
$$
 \begin{aligned}
 &\chi(S_r(n))\le q\quad\Longleftrightarrow\quad n\le M,\\
 &L\le V_r(q)\le (1+2R)M,\\
 &V_r(q)\le N_r(q)\le (1+16 R\log(2N_r(q)))M .                 \tag{2}
 \end{aligned}
$$
El primer resultado es la descripción clásica por ideales iterados, equivalente al problema de caminos monótonos de dos aristas de [Moshkovitz y Shapira](https://arxiv.org/abs/1206.4001). Para $r=2$ las cotas restantes son inferiores a las de [ToskElCalcetin](https://erdosproblemaday.com/submission/xk7dcq). El interés está en $r\ge3$. Para las orientaciones se parte de la idea de paletas frecuentes de [Davis y Codex](https://itsdavis.com/solved-conjectures/docs/erdos-neumann-lara-research/). Aquí se mantienen ordenadas por inclusión en todas las etapas y se acota cuántas violaciones sobreviven al pasar de una longitud a la anterior.

## 2. Construcción por repeticiones

Asignar a los L símbolos los ideales de $P_{r-1}$ en orden decreciente de cardinal, rompiendo empates una vez, cada I en un bloque de $1+a(I)$ repeticiones. La etiqueta de una t-tupla pertenecerá a $P_{r-t}$. Para una de longitud t llamar entrantes a las $(t+1)$-tuplas que la tienen de sufijo y salientes a las que la tienen de prefijo.

Mantendremos al pasar de longitud t a $t+1$ las dos reglas siguientes.

* Toda etiqueta saliente pertenece a la etiqueta I de la t-tupla.
* Las etiquetas entrantes que pertenecen a I son elementos maximales de I. Cada maximal A se usa a lo sumo $a(A)$ veces entre ellas.

Para producir las etiquetas de longitud $t+1$, mirar las etiquetas I y J de prefijo y sufijo. Si $I\not\subseteq J$, elegir un elemento cualquiera de $I\setminus J$. Si $I\subseteq J$, se tendrá $I=J$, y para cada sufijo común las ocasiones de este tipo serán a lo sumo $a(J)$. Se pueden por tanto distribuir entre los maximales de J con las capacidades de (1). Estas decisiones se toman independientemente para cada sufijo y verifican ambas reglas.

Justificar la afirmación usada. Para $t=1$ se sigue del orden de los bloques y del número de copias previas. Si $t\ge2$, el prefijo y el sufijo proceden de una entrada y una salida en la misma $(t-1)$-tupla central de etiqueta H. Luego $J\in H$. Si $I\subseteq J$, también $I\in H$, de modo que I es maximal en H por la segunda regla previa. Esto obliga $I=J$. Para un sufijo fijo se fija también H y la segunda regla previa acota el número de tales entradas por $a(J)$.

Las etiquetas de longitud r son colores. En cada $(r-1)$-tupla central, si un color aparece en una salida, aparece a lo sumo una vez en las entradas. Por tanto cada vértice tiene a lo sumo una arista monocromática que entra en la dirección natural. En cualquier ciclo no dirigido, el último vértice en orden lexicográfico tendría dos entradas del ciclo. Así toda clase induce un bosque. Si se parte de una sola copia de cada I, no hay excepciones de igualdad al principio ni después y la coloración es propia. El paso inverso para $\chi$ se da a continuación.

## 3. Pérdidas al descender una longitud

Supongamos etiquetadas las t-tuplas con elementos de un orden P de anchura w, $t\ge2$. Llamar mala a una arista natural si la etiqueta inicial es menor o igual que la final. Suponer que se ha cargado cada arista mala a uno de sus extremos, con a lo sumo D cargos por vértice. Las $(t-1)$-tuplas admiten entonces etiquetas por ideales de P con a lo sumo $(2+\sqrt2) wD$ cargos por vértice bajo la misma regla.

Para cada $(t-1)$-tupla central Y considerar el grafo bipartito de aristas malas entre entradas y salidas. En un emparejamiento de tamaño b ordenar las etiquetas de los extremos de entrada en w cadenas, por el teorema de Dilworth, incluyendo todas las copias de una misma etiqueta en la misma cadena. En una de ellas con k entradas emparejadas, ordenar por etiqueta creciente. Para $i\le j$ la entrada i tiene etiqueta menor o igual que la de la salida emparejada con la entrada j. Esas aristas malas dan
$$
                         k(k+1)/2\le2kD .
$$
Se puede mejorar el factor cuatro como observó la [revisión](../review-761-tuplas.md). Si $k\ge1$, tomar las primeras $h=\lceil k/\sqrt2\rceil$ entradas de esa cadena y las últimas h salidas ordenadas por la posición de su pareja. Inducen al menos $h^2-\binom{2h-k}2$ malas. Se tiene
$$
 h^2-\binom{2h-k}2-2hk(1-1/\sqrt2)
 = (2h-k)/2-(h-k/\sqrt2)^2\ge0,
$$
pues $2h-k\ge2$ para $k\ge3$ y los dos casos menores son directos. Al haber a lo sumo $2hD$ cargos se obtiene $k\le(2+\sqrt2)D$ y por tanto $b\le(2+\sqrt2)wD$. El teorema de König da un recubrimiento por vértices de ese tamaño a lo sumo. Marcar esas entradas y salidas en Y.

Etiquetar Y con el ideal generado por las etiquetas de sus salidas sin marcar. Ninguna entrada sin marcar tiene etiqueta en ese ideal. Así cada t-tupla que no esté marcada en ninguno de sus dos extremos de longitud $t-1$ proporciona un elemento del ideal de su prefijo ausente del de su sufijo. Las nuevas aristas malas se cargan en un extremo que las marcó, dentro del presupuesto afirmado. Si $D=0$ el argumento da el paso sin excepciones. Iterarlo desde una coloración propia obliga a que los n ideales de longitud uno sean distintos. Esto termina el bicondicional de (2).

## 4. Inicio y final de la cota superior

Para una partición en q bosques y cada $(r-1)$-tupla, cada color aparece a lo sumo una vez en alguno de los dos lados, pues cuatro apariciones, dos a cada lado, darían un ciclo de cuatro. Más generalmente supongamos que en algún lado hay a lo sumo $T-1$ apariciones por color. Asignar a cada $(r-1)$-tupla el conjunto de colores que aparecen al menos T veces a la salida. Para cada r-tupla cuyo color no esté en la paleta de su prefijo, cargarla allí. Si está y también pertenece a la paleta de su sufijo, cargarla en este último. Para cada color y vértice sólo puede recibir cargos uno de los dos lados, y en total hay a lo sumo $q(T-1)$ cargos por vértice. Esto cubre todas las aristas malas entre paletas. En el caso de los bosques usar $T=2$.

Para las orientaciones usar $T=\lceil8\log(2n)\rceil$. Hay una orientación de $K_{n,n}$ en que cualesquiera T vértices de cada lado inducen un ciclo dirigido. Si $T\le n$, basta orientar al azar, pues la probabilidad de algún fallo es a lo sumo
$$
 n^{2T}(2T)! 2^{-T^2}\le 2^{T(4\log(2n)-T)}<1
$$
por ordenación topológica y $T\le n$. Si $T>n$ es vacío el requisito. Aplicar la misma plantilla en cada centro de longitud $r-1$, pues las aristas del grafo se reparten sin solapamiento entre los bicliques. En un biclique orientado, si hay ciclo dirigido hay uno de longitud cuatro, por una cuerda de un ciclo mínimo. Así basta que una coloración evite estos últimos ciclos monocromáticos para que se cumpla la condición de T.

Desde las etiquetas de longitud $r-1$ aplicar §3 hasta llegar a longitud uno con capacidad $(T-1)R$. Si un ideal final se repite b veces, las $\binom b2$ aristas entre las copias son malas y caben en $b(T-1)R$ cargos. Esto da $n\le M(1+2(T-1)R)$, prueba que los umbrales son finitos y concluye (2).

## 5. Diferencia de cero o un color

Para $r\ge3$, cuando $q\to\infty$, poner $j=r-1$ y $A=M_{j-1}$. Uniformemente en esas longitudes se tiene
$$
 \begin{aligned}
 V_r(q)&=M_j A^{1+o(1)},\\
 V_r(q)\le N_r(q)&\le M_j A^{2+o(1)}<M_j(q+1).                \tag{3}
 \end{aligned}
$$
Aquí $M_j(q+1)$ es el número de ideales correspondiente a un color adicional. En particular para $\chi(S_r(n))$ suficientemente grande, con umbral absoluto,
$$
         \chi-1\le\delta\le\operatorname{va}\le\chi .
$$
Entre $M_j(q)<n\le L$ se tiene exactamente $\delta=\operatorname{va}=\chi-1$ y para $N_r(q)<n\le M_j(q+1)$ se tiene exactamente $\delta=\operatorname{va}=\chi$. Ambos intervalos son no vacíos para q grande.

Para probarlo usaremos la estimación clásica de Dedekind $\log M_2(q)\sim W_q=\binom q{\lfloor q/2\rfloor}$, véase §6. En todos los niveles $i\ge1$,
$$
 \frac{M_i}{M_{i-1}+1}\le w_i\le\log M_{i+1}\le M_i.           \tag{4}
$$
Para la primera desigualdad separar por tamaño. Para la segunda, toda parte de una anticadena genera un ideal distinto. Dado cualquier entero $B\ge4$, para q suficientemente grande según B se tiene $M_i\ge(M_{i-1}+1)^B$ para todo $i\ge1$. Se inicia con $M_1=2^q$ y se propaga pues $\log M_{i+1}\ge M_i^{1-1/B}$. En particular $\log M_j=A^{1+o(1)}$. La suma de los logaritmos de $M_0,\dots,M_{j-1}$ es a lo sumo $\log A/(1-1/B)$, y $(j-1)/\log A=o(1)$ uniformemente por ese mismo crecimiento. Así $R\le A^{1+o(1)}$. Por (2), $N=N_r(q)\le17 M_j R\log(2N)$ implica $\log(2N)=O(\log(M_j R))=O(A)$, absorbiendo $\log\log(2N)$ en la mitad de $\log(2N)$ para N grande. Se obtienen ambas cotas superiores de (3).

Para la inferior, sea $z_i$ el número de elementos de peso cero en $P_i$. Se tiene $z_0=0$ y $z_{i+1}\le2^{z_i}$ pues un ideal de peso cero se determina por sus maximales de peso cero. Por inducción $z_i\le\sqrt{M_i}$, usando (4) y el crecimiento anterior con $B=4$. Tomar
$$
             h=\left\lfloor\frac{\log M_j}{2\log(A+1)}\right\rfloor
                       =A^{1+o(1)}.
$$
A lo sumo $(A+1)^h\le\sqrt{M_j}$ ideales tienen a lo sumo h maximales, escribiendo sus maximales en orden fijo con relleno. Todos los demás tienen peso al menos $h-\sqrt A=A^{1+o(1)}$. Esto prueba la estimación de V.

Queda comparar el cambio de paleta con las pérdidas. Poner $a_i=M_i(q)$ y $b_i=M_i(q+1)$. Para todo $i\ge2$ y q suficientemente grande se tiene $b_i\ge a_i^{3/2}$. En $i=2$ se sigue de $W_{q+1}/W_q\to2$ y la estimación de Dedekind. Inductivamente por (4) y el crecimiento con $B=6$,
$$
       \log b_{i+1}\ge b_i^{5/6}\ge a_i^{5/4}
                   \ge (3/2)\log a_{i+1}.
$$
Así $A^{2+o(1)}<M_j^{1/2}$ da la última desigualdad de (3). Para la diferencia de colores aplicar (3) a $q=\chi-2$ y la caracterización ordinaria de (2). Las identidades en los intervalos se siguen usando además el resultado de la misma comparación para $q-1$ y la monotonía en n.

## 6. Las ternas y el número de Dedekind

Para $r=3$ resulta la escala más precisa
$$
 \left(\frac14-o(1)\right) q W_q M_2(q)
       \le V_3(q)\le (4+2\sqrt2+o(1))q W_q M_2(q),
 \qquad N_3(q)=O(q W_q^2 M_2(q)).                              \tag{5}
$$
En particular los tres parámetros de coloración valen
$$
          \log^{(2)} n+\tfrac12\log^{(3)} n+O(1).
$$
En efecto $w_1=W_q$ por Sperner y $\log M_2(q)\sim W_q$. Para invertir el umbral ordinario basta $\log W_q=q-\frac12\log q+O(1)$ por Stirling. Para la cota inferior de (5) basta que, entre los ideales del retículo booleano, la media del peso de sus maximales sea $(1/4+o(1))qW_q$. El peso de un conjunto en $P_1$ es su cardinal.

Incluimos el detalle como aplicación de la técnica usual de contenedores para anticadenas, véase [Dedekind por contenedores](https://www.extremalcombinatorics.com/notes/sec_randomSpernerDedekind.html) y [resultados más precisos](https://arxiv.org/abs/2411.03400). Dejar aparte las capas con $||A|-q/2|>q^{2/3}$. Hay $o(W_q)$ elementos en ellas por la cola binomial. En las demás capas, para toda familia de m elementos, el grafo de comparabilidad tiene al menos $(q/4)(m-W_q)$ aristas. En efecto tomar una partición en $W_q$ cadenas por Dilworth y permutar uniformemente las coordenadas. Dos elementos comparables fijos de tamaños $a<b$ de las capas consideradas quedan en una misma cadena con probabilidad a lo sumo $\binom{q-a}{b-a}^{-1}\le4/q$ para q grande. Por simetría dado el elemento menor, todas sus extensiones de tamaño b tienen la misma probabilidad y una cadena contiene a lo sumo una. En cada partición las parejas de la familia en una misma cadena son al menos $m-W_q$. Tomar esperanzas da el recuento.

Mientras el número de elementos restantes supere $(1+q^{-1/4})W_q$, elegir el vértice de grado máximo con desempate fijo. Si pertenece a la anticadena buscada, registrarlo y borrar todo su entorno cerrado. En otro caso borrarlo solo. Cada registro elimina al menos $c q^{3/4}$ elementos. Hay a lo sumo $O(2^q/q^{3/4})=O(W_q q^{-1/4})$ registros. Su conjunto basta para reproducir las decisiones y tiene $2^{o(W_q)}$ posibilidades por la cota binomial. Quedan a lo sumo $(1+o(1))W_q$ sitios disponibles más los previamente apartados. Esto prueba $\log M_2(q)\sim W_q$, al contar también las $2^{W_q}$ subfamilias de una capa central. Por la misma cuenta, para cada $\epsilon>0$ sólo $o(M_2(q))$ anticadenas tienen tamaño fuera de $(1/2\pm\epsilon)W_q$. Basta completar las listas de sitios a tamaño común $(1+o(1))W_q$ y usar la cola binomial, pues los registros son $o(W_q)$. Salvo $o(W_q)$ elementos cada tamaño de conjunto es $q/2+o(q)$, y el peso total de cualquier anticadena es a lo sumo $q W_q$. Esto prueba la media requerida.

## 7. Mejor constante para ternas

En (5) se puede reemplazar $4+2\sqrt2$ por dos. Para la orientación también se mejora la constante en el equivalente de la cota superior. Más precisamente,
$$
 V_3(q)\le (2+o(1))qW_qM_2(q),\qquad
 N_3(q)\le(4+o(1))qW_q^2M_2(q).                               \tag{6}
$$
Para lo segundo se usa $T=\lceil 2\log n+4\log\log n\rceil$ para n grande, valor permitido por la primera estimación de probabilidad de §4, pues $2\log n+2\log(2T)-T\to-\infty$.

Para una terna de paletas el único paso con emparejamiento es sobre el retículo booleano. Fijar un centro de longitud uno como en §3. Sea un emparejamiento de tamaño b con paletas emparejadas $A_i\subseteq B_i$ para $1\le i\le b$. La entrada i puede recibir en este centro a lo sumo $(q-|A_i|)(T-1)$ cargos, porque sólo se le cargan salidas de colores fuera de su paleta. La salida i puede recibir a lo sumo $|B_i|(T-1)$ cargos. Para cualquier subemparejamiento de tamaño k vale por tanto
$$
 \#\{(i,j):A_i\subseteq B_j\}
 \le (T-1)\sum_{i=1}^k(q-|A_i|+|B_i|).                          \tag{7}
$$
Cada valor de $A_i$ ocurre a lo sumo $2q(T-1)$ veces porque si se repite t veces induce $t^2$ incidencias en (7). Igual para $B_i$. Podemos desechar $o(q(T-1)W_q)$ parejas para que ambas etiquetas estén en las capas centrales de §6. El lado derecho de (7) es ahora a lo sumo $(1+o(1))q(T-1)k$.

Distribuir las k etiquetas de entrada, con sus repeticiones, en $W_q$ cadenas permutadas al azar como en §6. Por Cauchy hay al menos $k^2/W_q$ pares ordenados de índices dentro de una misma cadena, incluyendo la diagonal. Si $A_i=A_j$ se cuentan en (7). Si $A_i\ne A_j$, para contribuir deben ser comparables, la probabilidad de contribuir es a lo sumo $4/q$ y al menos una de las dos direcciones figura en (7) por transitividad. La esperanza es por tanto como máximo $1+8/q$ veces el lado izquierdo de (7). Esto prueba $b\le(1+o(1))q(T-1)W_q$ al restaurar las parejas descartadas. La cuenta terminal de §4 y $\log N_3(q)\sim W_q$ por (3) demuestran (6).

## 8. Rangos explícitos y tuplas de longitud al menos seis

Se puede quitar totalmente la condición de tamaño para $r\ge6$. Concretamente,
$$
 \chi(S_r(n))-\delta(S_r(n))\le1\quad\text{si}\quad
 \begin{cases}
     r=3,\quad\chi\ge8,\quad\text{o}\\
     4\le r\le5,\quad\chi\ge5,\quad\text{o}\\
     r\ge6 .
 \end{cases}                                                    \tag{8}
$$
De hecho puede reemplazarse $\delta$ por el máximo sobre orientaciones del mínimo número de colores para evitar ciclos dirigidos monocromáticos de longitud cuatro, pues para la cota superior de N sólo se usó esa condición. Los [controles enteros](../../experiments/761/umbrales.py) usan [A000372](https://oeis.org/A000372) y las capas de los primeros ideales.

Escribamos $j=r-1$. Basta probar $N_r(q)\le M_j(q+1)$ en los rangos correspondientes para $q=\chi-2$. Para cromaticidad hasta dos no hace falta argumento. Para $q=1$ basta observar que $n\ge r+3$ da un biclique de dos por dos en torno a una $(r-1)$-tupla con dos símbolos menores y dos mayores. Luego $N_r(1)\le r+2\le2r=M_j(2)$. Aquí $P_i(2)$ consta de dos puntos incomparables con una cadena de i elementos por debajo y otra de i por encima. Se comprueba directamente al tomar ideales, empezando en $i=0$.

Usaremos una comparación aritmética. Si $b\ge4$ y
$$
                      M_j(q)(1+16R\log(2b))<b,                  \tag{9}
$$
entonces $N_r(q)<b$ por (2), ya que el cociente del miembro izquierdo entre b decrece para $b\ge4$.

**Ternas.** Denotar $D_q=M_2(q)$. Para $q=6,7,8$ se verifica (9) con $b=D_{q+1}$ y para $q=9$ con $b=2^{252}\le D_{10}$, usando $R<(7/2)qW_q$. Para $q\ge10$,
$$
                      D_{q+1}\ge 2^{3q+3}D_q.                   \tag{10}
$$
En efecto un ideal en el retículo de $q+1$ símbolos equivale a una pareja de ideales anidados en el de q, separando por presencia del último símbolo. Si el mayor tiene al menos $3q+4$ maximales, borrando subconjuntos de éstos hay al menos $2^{3q+4}$ opciones del menor. Al menos la mitad de los ideales cumplen esto. Para $q=10$, los de hasta 33 maximales son a lo sumo $\sum_{i\le33}\binom{1024}i<2^{207}$ frente a $D_{10}\ge2^{252}$. Desde $q=11$, basta
$$
          (2^q+1)^{3q+3}\le 2^{(q+1)(3q+3)}<2^{W_q-1}.
$$
Se verifica en once y se conserva al crecer $W_q$ por un factor de al menos $3/2$. Así se prueba (10). Da (9) para $b=D_{q+1}$ por $\log(2b)\le 1+2^{q+1}$, $R\le4q2^q$ y $1+64q2^q(1+2^{q+1})<2^{3q+3}$ para $q\ge10$.

**Dos colores y $j\ge5$.** Se tiene $M_j(2)=2j+2$ y $R\le2\cdot8^{j-1}$. Tomar $b=2^{6j+4}$. En (9) basta
$$
       (2j+2)(1+32\cdot8^{j-1}(6j+5))<2^{6j+4},
$$
cierta en cinco y conservada al multiplicarse el lado izquierdo por menos de 32. Se tiene $w_3(3)\ge7$, por los siete ideales de tamaño ocho en el conjunto de veinte puntos $P_2(3)$. El programa enumera sus maximales en tamaño decreciente, agregando cada vez todos los menores y omitiendo los ya incluidos. Obtiene 84 ideales en total. En cada nivel hay una copia del retículo booleano de $w_i$ símbolos en $P_{i+1}$, generando ideales por subfamilias de una anticadena máxima. Por tanto
$$
                 w_{i+1}\ge\binom{w_i}{\lfloor w_i/2\rfloor}.
$$
En particular $w_4(3)\ge35$ y $w_{j-1}(3)\ge6j+4$ desde $j=5$ por inducción. Esto da $b\le M_j(3)$.

**Al menos tres colores y $j\ge3$.** Tomar $E_2=D_q$, $E_{i+1}=2^{E_i}$. Se tiene $M_i(q)\le E_i$ para $i\ge2$. Si $q\ge4$, se tiene $w_2(q+1)\ge2E_2$. Para q igual a cuatro se usan los 621 ideales de tamaño 16 en $P_2(5)$, comprobados en el programa. La primera versión de este paso usaba incorrectamente el cociente $7581/33$, que sólo supera 229. La [revisión](../review-761-tuplas.md) detectó la insuficiencia de esa cota para llegar a 336. Para $5\le q\le9$ basta $2^{W_{q+1}}/(2^{q+1}+1)>2D_q$ por la tabla. Para $q\ge10$ se usa (10) con (4). La cota $w_i(q+1)\ge2E_i$ se propaga por el coeficiente central anterior pues $\binom{2u}u\ge 2^{2u}/(2u+1)>2^{u+1}$ para $u\ge20$. Si $q=3$ se inicia en $i=3$. En efecto $P_2(4)$ contiene 24 ideales de tamaño ocho y $\binom{24}{12}>2\cdot2^{20}$. Resulta $M_j(q+1)\ge E_j^2$ para $j\ge3$ cuando $q\ge4$, y para $j\ge4$ cuando $q=3$.

En estos rangos se tiene $R\le\sqrt{E_j}$. Para $q\ge4$ en $j=3$ basta $16q2^q D_q\le16D_q^3\le2^{D_q/2}$ por $D_q\ge168$. Para $q=3$ en $j=4$ basta $64\cdot3\cdot8\cdot20\cdot2^{20}<2^{2^{20}/2}$. El paso siguiente multiplica R a lo sumo por $4E_j$, con $4E_j^{3/2}<2^{E_j/2}$. En consecuencia $b=E_j^2$ verifica (9), pues $1+16\sqrt x(1+2\log x)<x$ para $x\ge2^{20}$ y $E_j\ge2^{20}$. En el único caso restante $q=3,j=3$ se puede tomar $b=2^{24}$ porque $w_2(4)\ge24$. Se tiene $M_3(3)=84$ como antes, $w_2(3)\le4$ por partición explícita en cadenas del programa, $R\le36(2+\sqrt2)^2<420$ y $84(1+16\cdot420\cdot25)<2^{24}$. Queda probado (8).
