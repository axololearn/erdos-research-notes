# Entropía de un paseo de incidencias y de sus residuos en la escala crítica

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 711](fuentes.md). [Revisión adversarial de IA](../review-711-22.md) sin objeción invalidante. Sin revisión humana ni formalización. Se admiten inicios arbitrarios. Se trabaja bajo el supuesto de una obstrucción a Hall en el extremo del lema de caminos de Chen y Korsky. No se prueba que exista tal obstrucción.

## Enunciado

Sea $n\to\infty$. Elegir M primos distintos $p\in(n/2,n]$, cada uno con una progresión de paso p, longitud entera L e inicio entero arbitrario. Todas están contenidas en una ventana de diámetro a lo sumo $nL$ y su unión U tiene a lo sumo M puntos. Suponer que
$$
                   L\ge n^\epsilon,\qquad M=L^{3+o(1)}
$$
para $\epsilon>0$ fijo. En particular $L<n/4$ para n grande, pues $M\le n$.

Formar el grafo bipartito de los M pasos y las posiciones de U, con aristas donde la progresión contiene la posición. Empezar por cualquiera de los dos lados, eligiendo un vértice con probabilidad proporcional al grado en ese lado. En cada instante pasar a un vecino uniforme, permitiendo regresar al vértice anterior. Escribir $V_i$ para el vértice en el instante i. En cada instante la ley sigue siendo proporcional al grado en su lado.

Fijar un entero $k\ge0$ y $A\subseteq\{0,\ldots,k\}$. Si $A=\{i_1<\cdots<i_s\}$ no es vacío, definir
$$
      r(A)=3+\sum_{j=2}^s\min(3,i_j-i_{j-1}),\qquad r(\varnothing)=0 .
$$
**Teorema.** Usando logaritmos naturales, se cumple
$$
                    H((V_i)_{i\in A})=(r(A)+o(1))\log L.               \tag{1}
$$
Más precisamente, hay eventos de probabilidad $1-o(1)$ en el espacio del paseo donde, tras condicionar, cada tupla de los vértices observados tiene probabilidad a lo sumo $L^{-r(A)+o(1)}$ y el número de tuplas posibles es a lo sumo $L^{r(A)+o(1)}$. Puede usarse un mismo evento para todos los subconjuntos de esos k pasos.

**Versión con residuos.** Para cada $0\le i\le k$ fijar $c_i\ge0$. Si $c_i>0$, elegir un primo $R_i$ uniforme entre $L^{c_i}$ y $2L^{c_i}$, independientemente para cada i e independientemente del paseo. Si $c_i=0$ poner $R_i=1$. Para una elección de módulos fijos medir la entropía bajo la ley del paseo. Con probabilidad $1-o(1)$ en los módulos, para todos los A a la vez,
$$
 H((V_i\bmod R_i)_{i\in A})
   =\left(\min_{B\subseteq A}\left[r(B)+\sum_{i\in A\setminus B}c_i\right]+o(1)\right)\log L.       \tag{2}
$$
La conclusión para residuos depende de la elección independiente de los módulos. No se deduce de ella la misma fórmula para un único módulo repetido en varios instantes.

Por ejemplo, para dos instantes contiguos el coste de conocer ambos vértices es $4\log L+o(\log L)$ aunque cada uno por separado cuesta $3\log L+o(\log L)$. Dos residuos independientes a escala $L^2$ bastan para recuperar la pareja con incertidumbre $o(\log L)$, con alta probabilidad en los módulos. A distancia tres, los extremos tienen información mutua $o(\log L)$ y juntos permiten recuperar los dos vértices interiores con incertidumbre $o(\log L)$. No se afirma unicidad.

## Grados y extremos separados por tres

Denotar por $D(x)$ el grado de una posición x. Se cumple
$$
                         \sum_{x\in U}D(x)^2\ll ML+M^2/L.               \tag{3}
$$
Usar la [cuenta por punto medio](colas.md#caminos-y-extremos-distintos) sin descartar posiciones de grado bajo. Para cada u y cada pareja ordenada de pasos distintos p,q que pasan por u, elegir w en la progresión de q distinta de u y de índice de la misma paridad, de al menos $L/2-1$ maneras salvo redondeo, en todo caso $\gg L$. El punto $z=(u+w)/2$ pertenece a U. Dados p,z,w se recuperan u y q, pues $w-u$ tiene un único factor primo mayor que $n/2$, por la longitud de la progresión. Además $w\equiv2z-a_p\pmod p$ con $a_p$ el inicio. Para p fijo la cantidad de tales z,w es a lo sumo $\sum_c m_p(c)^2$ por Cauchy, con $m_p(c)$ las ocupaciones de U módulo p. Al sumar en p la diagonal cuesta $M|U|$ y cada par distinto de puntos se cuenta a lo sumo una vez, pues $nL<(n/2)^2$. Esto controla $L\sum_u D(u)(D(u)-1)$ y da (3).

Por tanto, para cada $\delta>0$ fijo, en cualquier instante i del paseo,
$$
         \Pr[L^{1-\delta}\le\deg(V_i)\le L^{1+\delta}]=1-o(1).           \tag{4}
$$
En los pasos el grado es L. En posiciones la masa por debajo se acota por $|U| L^{1-\delta}/(ML)$ y por encima por (3) dividido por $ML^{2+\delta}$.

Usaremos también la siguiente consecuencia de [distribución de extremos](distribucion.md). Si F es un conjunto de parejas del paso inicial y la posición final de una trayectoria de longitud tres, entonces para cada $\delta>0$ fijo
$$
           |F|\le M^2 L^{-\delta}\quad\Longrightarrow\quad
                      \Pr[(V_0,V_3)\in F]=o(1).                         \tag{5}
$$
Se permite la orientación inversa por reversibilidad. Precisamos dos ajustes a aquella prueba, pues aquí el paseo no excluye repeticiones ni grados pequeños y L puede ser menor que $n^{1/4}$.

* Escribir el segmento como $p,u,q,w$. Su arista central $(q,u)$ es uniforme entre las ML incidencias y, dada ésta, p y w son vecinos independientes de u y de q respectivamente. La masa con $D(u)<L/C$ es a lo sumo $1/C$ para todo C fijo mayor que 100. En el resto, el regreso $p=q$ o $u=w$ cuesta a lo sumo $(C+1)/L$. Para acotar la masa restante de F se puede excluir esos regresos después de elegir la arista central. Dada ésta, la probabilidad original con exclusiones no supera la probabilidad de F con las dos elecciones ya restringidas. Se obtiene así la ley de la nota citada con el umbral $L/C$. La prueba allí usa entonces al menos $(1-1/C)ML$ incidencias y el peso de cada terna es a lo sumo $2C/L$. Para cada C fijo el resultado cualitativo es el mismo. Al final se hace C arbitrariamente grande.
* Elegir $0<\beta<\min(1/10,\epsilon,\epsilon\delta)$, de modo que $|F|\le M^2 n^{-\beta}$. En la [prueba por divisores de los índices](distribucion.md#primeras-reducciones) tomar $0<\gamma<\beta/8$ fijo. Se mantienen $n^\gamma=o(L)$ y $2n^{\beta/4}<L$, y los enteros sin divisor en la banda aportan $O_\beta(\gamma)+o(1)$ a la probabilidad por el mismo recuento. Para los restantes, una masa positiva daría en una escala $n^\gamma\le T\le2n^{\beta/4}$ al menos $\gg_C ML^3 T/(\log n)^2$ registros, con constante dependiente también de la masa. El [momento de cocientes](distribucion.md#momento-de-cocientes) con $s=\lceil2/\gamma\rceil$ usa $T^s\ge n$ y acota los registros por $M^2T n^{-\beta\gamma/8+o(1)}$. Son incompatibles porque $L^3/M=n^{o(1)}$. Los cálculos de esa prueba usan $T\le L$, $nL<(n/2)^2$, $n^\gamma=o(L)$ y la comparación de $L^3/M$ con la potencia indicada, todas válidas aquí. Tomando primero n grande y después $\gamma$ arbitrariamente pequeño se obtiene (5).

## Un evento del paseo que sirve para todos los subconjuntos

Sea $\mu_i$ la ley marginal en el instante i y sea $P_3(v,w)$ la probabilidad de llegar de v a w en tres pasos. Para $\delta>0$ fijo, los pares con probabilidad conjunta mayor que $L^\delta/M^2$ en cada segmento de tres pasos forman un conjunto de a lo sumo $M^2 L^{-\delta}$ parejas. Por (5) es despreciable que el segmento caiga en ese conjunto. Exigir también (4) en cada instante y excluir todos los retrocesos inmediatos. Estos últimos tienen probabilidad $o(1)$ por (4) con $\delta<1$. Hay sólo una cantidad fija de condiciones. En el evento restante se tiene, para cada segmento observado de tres pasos,
$$
             P_3(V_i,V_{i+3})\le L^{2\delta}/M ,
$$
porque $\mu_i(V_i)\ge L^{-\delta}/M$. Se puede elegir $\delta=\delta(n)\downarrow0$ suficientemente despacio, aplicando estas conclusiones sucesivamente a cada $\delta=1/j$ fijo con $j\ge2$. Denotar el evento por G.

Para una tupla prescrita en A, la probabilidad antes de condicionar de verla y estar en G es a lo sumo $L^{-r(A)+o(1)}$. En efecto el primer vértice prescrito tiene masa a lo sumo $L^{\delta}/M$. Dado cualquier historial hasta el vértice prescrito anterior, se acota la probabilidad de la llegada siguiente junto con las restricciones de G **internas a ese tramo**.

* Para un paso, la probabilidad de un vecino prescrito es a lo sumo $L^{-1+\delta}$.
* Para dos, los extremos son distintos por la exclusión del regreso. Dos pasos primos distintos sólo comparten una posición a lo sumo por la longitud de la ventana. Dos posiciones distintas sólo pueden compartir un paso por la misma divisibilidad. Hay por tanto a lo sumo un vértice intermedio. Las dos transiciones cuestan juntas a lo sumo $L^{-2+2\delta}$.
* Para tres o más, revelar libremente el tramo hasta que queden tres transiciones. Retener la condición sobre el par de extremos de esas tres da a lo sumo $L^{2\delta}/M$ para el vértice final. Si el par no la satisface no se admite ninguna realización.

Se multiplican estas cotas para los sucesivos tramos por la propiedad de Markov. No se presupone que el paseo siga siendo markoviano condicionado en G. Dividir al final por $\Pr(G)=1-o(1)$ mantiene el límite. Para contar el soporte en G se puede empezar con M opciones y dar a lo sumo $\min(M,L^{h(1+\delta)})$ opciones tras un hueco de longitud h por la cota superior de grado. Se obtienen los dos límites del teorema y, por las cotas de entropía por la mayor masa y por el soporte, (1) bajo G. Quitar el condicionamiento cambia la entropía en $o(\log L)$ por la regla de la cadena con el indicador de G y el tamaño de todo el espacio $\le M^{k+1}$.

## Módulos independientes

Trabajar primero bajo G. La cota superior de (2) vale para cualquier elección de los módulos. Para cada $B\subseteq A$ revelar los vértices completos en B y los residuos restantes. Para la inferior, tomar dos copias independientes del paseo en G. Fijados sus valores, si dos vértices en el instante i son distintos, su diferencia tiene módulo a lo sumo $nL$ y un número acotado de divisores primos de tamaño al menos $L^{c_i}$ para $c_i>0$. Por el teorema de los números primos la probabilidad de coincidir en el residuo al elegir el módulo es a lo sumo $L^{-c_i+o(1)}$. Para $c_i=0$ la cota uno es inmediata.

Separar por el conjunto exacto B de instantes de A en que las dos copias coinciden como enteros. Su probabilidad es a lo sumo $L^{-r(B)+o(1)}$ por la cota de la mayor masa aplicada a una copia dados los valores de la otra. En las demás coordenadas se multiplican los límites por independencia de los módulos. La probabilidad de colisión en los residuos, promediada en los módulos, es por tanto a lo sumo
$$
         \sum_{B\subseteq A} L^{-r(B)-\sum_{i\in A\setminus B}c_i+o(1)}.
$$
Como hay sólo una cantidad fija de subconjuntos, la desigualdad de Markov da la misma cota a escala de exponentes con probabilidad $1-o(1)$ sobre los módulos, simultáneamente para todos los A. Basta multiplicar la esperanza por $\log L$ para absorber la excepción. La entropía es al menos el negativo del logaritmo de la probabilidad de colisión. Quitar G como antes concluye (2). ∎

## Alcance

La fórmula para un camino no trata un recorrido obligado a cerrar un ciclo. Tampoco garantiza independencia conjunta en un módulo compartido. Una contradicción en ese régimen exigiría imponer restricciones geométricas o aritméticas adicionales que no estén ya recogidas por los tamaños de los soportes y la unicidad a distancia dos.
