# Relaciones cortas de los pasos y crecimiento de vecindades

29 de diciembre de 2026 UTC. Aplicación de [etiquetas](etiquetas.md) a [Erdős 711](fuentes.md). Se obtiene una restricción sobre los **pasos solos** de cualquier familia que incumpla Hall, sin regularidad modular o digital de los inicios.

## 1. El espacio de relaciones que se ensaya

Sean $\mathcal D$ un conjunto de M enteros distintos en $(n/2,n]$, con n entero positivo, $M\ge1$, y $0\le b_q<q$ enteros arbitrarios. Escribir
$$
            U=\{b_q+i q:q\in\mathcal D,\ 0\le i<L,\ i\in\mathbb Z\}.
$$
Fijar un entero $h\ge1$ y un primo $p\le L$ coprimo con todos los pasos. A cada paso asignar un vector $v_q$ en un espacio vectorial finito sobre $\mathbf F_p$. Exigir sólo que
$$
 \sum_{i=1}^a t_i q_i=0\ \Longrightarrow\
                    \sum_{i=1}^a t_i v_{q_i}=0
 \quad(1\le a\le 2h,\ q_i\in\mathcal D,\ t_i\in\mathbb Z,\ |t_i|<p).     \tag{1}
$$
Se permiten repeticiones. Sea N la cantidad de valores distintos de $q^{-1}v_q$ en el cuerpo y $\lambda=\log_p(2-1/p)$.

**Teorema.** Se tiene
$$
                    |U|\ \ge\ \frac L4\, N^{1-\lambda-1/h}.           \tag{2}
$$
En particular si $|U|\le M$, entonces
$$
                       N\le \frac{4M}L\, M^{\lambda+1/h}.              \tag{3}
$$
Se permite tomar simultáneamente todas las soluciones de (1), usando como $v_q$ la clase del vector de base $e_q$ en el cociente de $\mathbf F_p^{\mathcal D}$ por el espacio generado por las relaciones de (1). En ese caso dos pasos a y b tienen la misma clase normalizada precisamente cuando $b e_a-a e_b$ pertenece al espacio generado, con coeficientes en el cuerpo.

## 2. Recorte y expansión

Retener un representante de cada uno de los N valores normalizados. Si $p\le L/2$, considerar $J=\lfloor L/(2p)\rfloor$ intervalos disjuntos consecutivos de longitud np desde cero. Para cada paso, cada intervalo contiene al menos p términos de su clase y todos pertenecen a la progresión tomada. En efecto, el extremo superior excluido no supera $nL/2<Lq$ y no falta ningún término no negativo de la clase antes de $Lq$. Retener los primeros p términos por fila en un intervalo donde la unión de los retenidos tenga tamaño a lo sumo $|U|/J$. Si $p>L/2$, poner $J=1$ y usar directamente los primeros p términos de cada fila. En los dos casos $pJ\ge L/4$.

Denotar por $W(S)$ la unión de las subfilas elegidas para una colección S de las N filas. Elegir una subcolección no vacía A que minimice $\rho=|W(A)|/|A|$. Así $\rho\le |U|/(JN)$. Unir dos filas de A cuando comparten una posición de sus subfilas. Para cualquier $S\subseteq A$ denotar por $S^+$ su vecindad incluyendo S. Como $W(A\setminus S^+)$ es disjunto de $W(S)$,
$$
       |W(S)|\le |W(A)|-|W(A\setminus S^+)|\le \rho |S^+|.             \tag{4}
$$
Esto incluye el caso de complemento vacío.

Fijar una fila de A como origen y una posición suya como ancla. Para $0\le j<h$ tomar la bola $B_j$ de filas a distancia a lo sumo j del origen en ese grafo. Existe un mapa único una vez fijado el valor cero en el ancla, sobre las posiciones de $W(B_j)$, que a cada avance de diferencia $tq$ dentro de una subfila q de la bola asigna incremento $t v_q$.

Para construirlo, llegar a una posición x recorriendo un camino de a lo sumo j adyacencias de filas y terminando en una fila que contenga x. En cada adyacencia elegir una posición común. Se han hecho a lo sumo $j+1$ avances dentro de subfilas, permitiendo avances nulos, todos con $|t|<p$. Sumar los incrementos vectoriales. Dos recorridos al mismo x dan por resta una relación entera de a lo sumo $2j+2\le2h$ términos. Por (1) los valores vectoriales coinciden. Para comparar dos posiciones de una fila se puede tomar el mismo recorrido hasta dicha fila y cambiar sólo el último avance. Esto demuestra la afirmación, incluyendo las filas en la frontera.

El mapa construido es afín en el índice local de cada subfila y la pendiente respecto del **residuo de la posición** es $q^{-1}v_q$. Todas estas pendientes son distintas entre los representantes. Por [etiquetas, (6)](etiquetas.md#3-consecuencia-para-reglas-exactas) con d uno y longitud p,
$$
                      |W(B_j)|\ge p |B_j|^{1-\lambda}.
$$
Con (4) y $B_j^+=B_{j+1}$ se sigue que
$$
                 \frac{|B_{j+1}|}{|B_j|}\ge \frac p{\rho N^\lambda}.
$$
Como $|B_0|=1$ y $|B_h|\le N$, multiplicar las h cotas da $N^{1/h}\ge p/(\rho N^\lambda)$. La cota superior de $\rho$ y $pJ\ge L/4$ prueban (2).

## 3. Ejemplo de aplicación con inicios libres

Sea $g=(g_1,\ldots,g_s)$ una lista de generadores enteros con la propiedad
$$
   w\in\mathbb Z^s,\quad \|w\|_\infty\le 2h(p-1)m,\quad
                          g\cdot w=0\quad\Longrightarrow\quad w=0.      \tag{5}
$$
Suponer que los pasos elegidos tienen representaciones $q=g\cdot u(q)$ con $u(q)\in[-m,m]^s$ entero y $2m<p$. Tomar $v_q=u(q)\bmod p$. Para cada relación de (1), el vector $\sum t_i u(q_i)$ cumple (5), luego es cero y (1) es válida. No hay restricción sobre la dimensión s ni se pide que se elijan todas las palabras de la caja.

En una clase normalizada, el valor de $q\bmod p$ determina $v_q$, que a su vez determina el vector entero $u(q)$ y q. Como la clase normalizada es un vector no nulo, basta indicar una coordenada no nula de ese vector y el valor de $u(q)$ allí para recuperar $q\bmod p$. En consecuencia cada clase tiene a lo sumo $2m$ filas. Si una de las coordenadas de las palabras es siempre la misma constante no nula, cada clase tiene una sola fila. Por (3), $|U|\le M$ exige
$$
                        L\le 8m\, M^{\lambda+1/h},                     \tag{6}
$$
con $4$ en lugar de $8m$ si se dispone de la coordenada fija.

Por ejemplo, fijados $0<\epsilon,\eta<1$, si $n^\epsilon\le L\le n$, $m\le L^{1-\eta}$ y los pasos son primos mayores que L, se puede elegir un primo $L/2<p\le L$ y $h>2/(\epsilon\eta)$ fijo. Si (5) se cumple, la unión contiene más de M puntos para n suficientemente grande, pues $M^\lambda=O_\epsilon(1)$ y $M^{1/h}\le L^{\eta/2}$. En (5) bastan generadores $1,B,\ldots,B^{s-1}$ con $B>2h(p-1)m$ por reducción sucesiva módulo B. En particular se descarta una familia de pasos con cifras pequeñas y separadas, aunque sus inicios no admitan esa estructura.

La condición (1) es débil en su longitud pero puede ser muy fuerte en conjuntos densos. La asignación escalar $v_q=q\bmod p$ siempre la satisface y da una sola clase normalizada. El problema general sería forzar muchas clases o utilizar las relaciones que las igualan.
