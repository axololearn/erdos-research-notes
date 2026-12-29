# Intervalos pares y cobertura de aristas con déficit lineal

Giro de 20:56 UTC del 29 de diciembre de 2026. Candidata para el problema 64, condicionada a los argumentos citados de [Ra Fangtang](https://hexagonmath.org/pdf/2612.07229v1), en particular a las secciones 7 a 9 de su demostración. Los [antecedentes](frontera.md) incluyen el resultado de Nostos para ciclos cortos y el teorema 1.2 de Fangtang con otro umbral. No se afirma resolver la conjetura.

Todos los grafos son simples y finitos, las longitudes se miden en aristas y los logaritmos tienen base dos. Escribimos
\[
  \beta_G(v)=(3-d_G(v))_+,\qquad
  b_G(U)=\sum_{v\in U}\beta_{G[U]}(v),\qquad
  b(G)=b_G(V(G)).
\]
En particular, el exceso de grado en un vértice no paga el déficit en otro.

**Propuesta.** Existen constantes absolutas $\eta=2^{-210}$ y $g_*$ tales que si un grafo no vacío G de orden N y cintura al menos $g_*$ cumple $b(G)\le\eta N$, entonces para algún entero $L\le\lceil\log N\rceil$ contiene ciclos simples de todas las longitudes pares en
\[
                             [2L^{15},4L^{15}]. \tag{1}
\]
De hecho se puede exigir $L\ge\lceil\log g_*\rceil$. No hay cota superior de grado.

El cambio respecto al [teorema 1.2 de Fangtang](https://hexagonmath.org/pdf/2612.07229v1#page=2) es que un déficit lineal puede bloquear su estimación de que se retiran $o(n)$ vértices al limpiar conjuntos pequeños. Conservaremos en cambio el déficit **de los vértices que quedan**, aunque su número sea una fracción que podría tender a cero. Para las demás partes de esa demostración basta encontrar un árbol dentro de los supervivientes. La expansión principal se sigue usando en un grafo mucho mayor.

## 1. El conjunto mínimo y la expansión

Elegir un conjunto no vacío W de cardinalidad mínima con
\[
 b_G(W)\le |W|\left(\eta+\frac1{100\log(2|W|)}\right).
\]
Existe porque sirve el conjunto de todos los vértices. Sea $J=G[W]$, $n=|W|$ y $f(u)=3-\eta-1/(100\log(2u))$. Con $c(U)=3|U|-b_G(U)$ esto dice $c(W)\ge nf(n)$, mientras $c(U)<|U|f(|U|)$ en todo subconjunto propio no vacío de W.

Se conserva la prueba del [lema 3.1 de Fangtang](https://hexagonmath.org/pdf/2612.07229v1#page=4). Como $f>2$ y es creciente, un singleton no sirve y eliminar un vértice de grado cero o uno perdería a lo sumo dos unidades de c, imposible por minimalidad. Por ello $\delta(J)\ge2$, J contiene un ciclo y $n\ge g_*$. Se elegirá $g_*$ suficientemente grande para todas las desigualdades asintóticas y al menos 487. Usar $L=\lceil\log n\rceil$ y $\lambda=\log L$.

Si $S\subset W$ tiene tamaño $1\le x\le n/2$ y su vecindad externa Y tiene tamaño $y\le x/2$, se cumple $c(W)\le c(S\cup Y)+c(W\setminus S)$. Basta sumar la subaditividad de truncar en tres en los vértices repetidos de Y. Ambos conjuntos son propios, de modo que
\[
  3y> x(f(n)-f(x+y))\ge
  \frac{x\log(4/3)}{100\log^2(4x)}.
\]
La constante $\eta$ se cancela. Así, también si $y>x/2$, vale la expansión exigida en aquel lema, con $\alpha=1/(1000(L+2)^2)$.

## 2. Una cuenta de los vértices retirados

Fijar cualquier $Q\subset W$ con $|Q|\le L^{130}$. Como en el [lema 5.1](https://hexagonmath.org/pdf/2612.07229v1#page=6), empezar en $J-Q$ y retirar sucesivamente conjuntos $S_i$ con
\[
       2^{28}\le s_i=|S_i|\le M=L^3,\qquad |Y_i|\le K=100,
\]
donde $Y_i$ es la vecindad externa en el grafo restante justo antes del paso i. Parar cuando ya no se pueda. Sean m el número de pasos, $S=\bigcup S_i$, $s=|S|$ y $R=W\setminus(Q\cup S)$. Todo subconjunto de R con tamaño en el intervalo indicado tiene más de K vecinos externos en R.

Para cada i sea $C_i$ el conjunto de los vértices de $S_i$ adyacentes a algún conjunto retirado antes. Cada vértice de $C_i$ perteneció a un $Y_j$ con $j<i$. Por la misma razón los vértices de R adyacentes a S pertenecieron a algún $Y_j$. Estos conjuntos son mutuamente disjuntos, luego
\[
  \sum_i |C_i|+|N_J(S)\cap R|\le Km.
\]
Asignar
\[
 d_i=\sum_{v\in S_i}\beta_J(v)+3|C_i|,\quad
 A=\lceil\sqrt L\rceil,\quad
 w(u)=\begin{cases}
 u/(1000\log(16u))&u<A,\\
 u/(10^6\lambda)&u\ge A .
 \end{cases}
\]
El grado se mide en J. Para cada vértice de $S_i\setminus C_i$ escoger $\min(3,d_J(v))$ vecinos distintos. Todos están en $S_i\cup Y_i\cup Q$. Sea $Q_i$ el conjunto de vértices de Q escogidos en ese paso. Así $|Q_i|\le3s_i$. El coste de un vértice de grado dos que conserva sus vecinos elegidos es sólo uno, detalle decisivo al sumar.

**Afirmación.** Salvo a lo sumo
\[
                 E=2A(L^{130}+1)^{3A}+L^{132}=n^{o(1)}
\]
índices, se cumple $d_i\ge\eta s_i+w(s_i)$.

Si tres excepciones pequeñas tienen el mismo tamaño $u<A$ e idéntico $Q_i=Q'$, tomar U igual a la unión de sus $S_i$, sus $Y_i$ y $Q'$. Cada vértice de $Q'$ tiene un vecino en cada uno de los tres conjuntos disjuntos, luego no aporta déficit en U. Fuera de los $C_i$ se conservan las elecciones y cada vértice adicional de los $Y_i$ cuesta a lo sumo tres. Por tanto $3u\le|U|\le6u+3K\le7u<n$ y
\[
 b_G(U)\le\sum_i(d_i+3K)
 <3\eta u+3w(u)+9K
 <3\eta u+\frac{3u}{100\log(16u)}.
\]
La última desigualdad vale porque $u\ge2^{28}$ da $w(u)>8000$. Se contradice la minimalidad de W. Hay menos de A posibles tamaños y a lo sumo $(|Q|+1)^{3A}$ elecciones de $Q'$, codificables con relleno.

Si hay $L^{132}$ excepciones grandes, tomar exactamente esas y sumar sus tamaños, obteniendo $L^{132}\le t\le L^{135}$. Incluir en U los conjuntos retirados seleccionados, sus vecindades posteriores y todo Q. Ahora $t\le |U|\le 2L^{135}<n$ para n grande, pues cada tamaño es al menos A y $|Q|\le L^{130}$. Así
\[
 b_G(U)\le3|Q|+\sum_i(d_i+3K)
 <\eta t+\frac{t}{10^6\lambda}+\frac{3Kt}{A}+\frac{3t}{L^2}
 <\eta t+\frac{t}{14000\lambda}.
\]
Se usó $\lambda/A\to0$. Como $\log(2|U|)\le140\lambda$, vuelve a contradecirse la minimalidad. Finalmente $\log E=O(\sqrt L\log L)=o(L)$, como se quería.

## 3. Contabilidad sobre los supervivientes

Para n suficientemente grande y en todo el intervalo de tamaños,
\[
 w(u)\ge 14K,\qquad w(u)\ge u/(10^6\lambda).
\]
En el primer tramo se usa la monotonía de $u/\log(16u)$ y en el segundo $A/\lambda\to\infty$. En particular $w(u)\ge7K+u/(2\cdot10^6\lambda)$. Sumando la afirmación anterior, y descontando como máximo $O(EM)=n^{o(1)}$ por las excepciones, resulta
\[
 \sum_{v\in S}\beta_J(v)+3Km\ge\sum_i d_i\ge
     \eta s+7Km+\frac{s}{2\cdot10^6\lambda}-O(EM).
\]
Como $b(J)\le \eta n+n/(100\log(2n))$, se deduce
\[
 \sum_{v\in R}\beta_J(v)+4Km
 \le \eta |R|+\eta |Q|+\frac{n}{100\log(2n)}
             -\frac{s}{2\cdot10^6\lambda}+O(EM). \tag{2}
\]
La diferencia con acotar el coste de cada vértice deficiente por tres está en que el término $\eta s$ ha cancelado íntegramente el de los retirados.

Mantener las marcas y los umbrales de los [lemas 6.1 y 6.3](https://hexagonmath.org/pdf/2612.07229v1#page=9). Un vértice de R se marca si es vecino de Q. Es especial si tiene exactamente un vecino en Q y no hay otra marca a distancia a lo sumo 241 en $J[R]$. Por la cintura al menos 487 hay a lo sumo $L^{260}$ marcas no especiales, argumento del lema 6.1 que sólo usa $|Q|$ y la cintura. Poner umbral dos en los especiales y tres en el resto. Partiendo de R retirar síncronamente en cada ronda los vértices de grado inferior a su umbral. La primera ronda $B_0$ cumple
\[
 |B_0|\le\sum_{v\in R}\beta_J(v)+Km+L^{260}.
\]
En efecto, fuera de los tres conjuntos contados quedan vértices de grado original al menos tres sin vecinos en S, que o bien no ven Q o bien sólo pierden un vecino y son especiales.

Si $s\ge n/2$, en (2) el término negativo domina estrictamente $\eta |Q|+n/(100\log(2n))+O(EM)+L^{260}$. Así $R\ne\varnothing$ y $|B_0|<\eta|R|$. Si $s<n/2$, se tiene $|R|\ge n/3$ para n grande y $|B_0|\le(\eta+o(1))|R|$. En ambos casos $|B_0|<2^{-201}|R|$. En cada ronda los vértices que salen tienen a lo sumo dos vecinos aún presentes. Cada vértice de la siguiente ronda perdió al menos un vecino en la actual. Luego el tamaño de las rondas como máximo se duplica y, tras 200 rondas, todavía queda algún vértice.

## 4. Uso del resultado externo

Esto restituye la conclusión del lema 6.3, sin afirmar las partes (ii) y (iii) de 5.1 ni la cota $|R|>n/2$. Para justificar (1) usamos la demostración externa en el alcance siguiente.

* El lema 4.1 sólo exige la expansión de §1 y los parámetros asintóticos. Se mantienen sus grafos $E(P)$ y el crecimiento del lema 4.2. Las escalas del lema 2.1 se pueden exigir aumentando $g_*$.
* La proposición 6.4 usa la supervivencia tras 200 rondas y la cintura para encontrar dentro de R el árbol inducido de profundidad 60 con cinco subárboles de 16 vértices. Su construcción no presupone una fracción de supervivientes respecto de W.
* Las reservas de §7 se eligen en W mediante los grafos $E(P)$. En §8, el conjunto $Q=W\setminus V(E_0)$ cumple la cota $L^{130}$, de modo que se dispone de R y del árbol. El crecimiento inicial en R usa la parte (i) de 5.1, preservada en §2. El encaminamiento posterior tiene disponibles los vértices retirados en la limpieza. En particular el grafo de vértices ordinarios de §8.1 no se restringe a R. La expansión a gran escala sigue ocurriendo en los grafos de §4.
* Con esos datos la proposición 8.2 y el ensamblado de §9 dan todos los pares del intervalo $[2D^3,4D^3]$, $D=L^5$. Esto da (1).

Estos pasos finales remiten al [manuscrito de Fangtang](https://hexagonmath.org/pdf/2612.07229v1#page=10), no a una aplicación literal de su teorema 1.2, cuya hipótesis original se ha modificado. La modificación no hereda automáticamente ninguna formalización de aquel manuscrito.

## 5. Empaquetado y multiplicidades

Supongamos $b(G)\le\eta N/2$ y cintura al menos $g_*$. Fijar cualquier conjunto T de longitudes pares que corte cada intervalo $[2L^{15},4L^{15}]$ para $\lceil\log g_*\rceil\le L\le\lceil\log N\rceil$. Sirven en particular las potencias de dos, pues en $[x,2x]$ hay una potencia de dos para todo $x\ge1$.

**Corolario.** Existe una familia de ciclos disjuntos por aristas de longitudes en T y a lo sumo $4\lceil\log N\rceil^{15}$ que cubre más de $\eta N/4$ aristas. Es posible elegir en cada paso un T distinto sujeto a la misma condición.

Mientras se hayan usado a lo sumo $\eta N/4$ aristas, eliminarlas preserva la cintura, mantiene los N vértices y eleva el déficit en a lo sumo dos por arista. Por (1) se puede tomar un nuevo ciclo de la longitud solicitada. Como el grafo tiene un número finito de aristas, el proceso supera el umbral. En particular hay más de $\eta N/(16\lceil\log N\rceil^{15})$ ciclos.

Si el grado máximo es $\Delta$, también se pueden exigir ciclos disjuntos por vértices que cubran más de $\eta N/(4\Delta)$ vértices. En la misma construcción suprimir todas las aristas incidentes con vértices de ciclos anteriores. Eliminar a lo sumo $\Delta$ aristas por vértice usado mantiene el déficit dentro del margen hasta superar esa cantidad de vértices. Cada vértice usado queda aislado, por lo que no participa de nuevo. Más generalmente, sin grado máximo, el mismo argumento da una familia disjunta por vértices cuyo conjunto de vértices tiene suma de grados originales mayor que $\eta N/4$.

## 6. Límite de la versión por vértices

No se puede pedir uniformemente cobertura de una fracción positiva de **vértices** por ciclos disjuntos por vértices sin cota de grado, ni siquiera con déficit cero. Se da un argumento por selección aleatoria.

Fijar una cintura entera $g\ge g_*$ y dos partes de tamaños m y $r=\lfloor m^{1+1/g}\rfloor$. Cada vértice de la segunda elige de manera independiente una terna uniforme de vecinos distintos en la primera. El número esperado de ciclos de longitud $2j<g$, $j\ge2$, es a lo sumo
\[
 m^j r^j\left(\frac6{m(m-1)}\right)^j=O_g(m^{j/g}).
\]
Se ordenaron los vértices distintos de cada parte alrededor del ciclo y se exigieron dos incidencias en cada terna. Sumando, la esperanza es $O_g(\sqrt m)$, luego en alguna realización basta retirar ese orden de vértices de la segunda parte para romper todos los ciclos de longitud inferior a g. Ahora, mientras haya vértices de grado menor que tres en la primera parte, retirarlos junto con sus vecinos actuales. En total se pierden así a lo sumo $2m$ vértices adicionales de la segunda parte. Los restantes siguen teniendo sus tres vecinos.

Queda un grafo de grado mínimo tres y orden $N\sim m^{1+1/g}$. Cada ciclo usa tantos vértices de la primera parte como de la segunda. Por ello cualquier familia disjunta por vértices, con longitudes arbitrarias, cubre a lo sumo $2m=o(N)$ vértices. Esta simplificación procede de [la revisión independiente](../review-64-intervalos.md). Este ejemplo no impugna el enunciado de [Nostos](https://doi.org/10.5281/zenodo.24635956), donde se parte de la ausencia de toda potencia de dos y se buscan ciclos cortos sin prescribir sus longitudes.
