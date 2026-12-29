# La traza parcial del defecto de cuarto momento tendría que ser no acotada

29 de diciembre de 2026 UTC. Condición necesaria para cualquier contraejemplo a [Erdős 153](https://erdosproblemaday.com/problem/153) y obstrucción a un modelo de fases independientes. No se supone ninguna rama algebraica. La obstrucción a ese modelo no implica el enunciado general.

## Perfil de un contraejemplo

Supongamos que $n=|A|\to\infty$, A de Sidon y $Q(A)\le C$ uniformemente. Trasladar el mínimo a cero. Cauchy en todos los huecos de $A+A$ da $\max A\le Ln^2$ con L fijo, y por diferencias distintas $\max A\ge n(n-1)/2$. Extraer una subsucesión con
$$
 n^{-1}\sum_{a\in A}\delta_{a/n^2}\ \longrightarrow\ \mu
$$
débilmente sobre $[0,L]$. La medida de diferencias $\mu*\widetilde\mu$ está dominada por Lebesgue. En efecto las diferencias no nulas tienen multiplicidad uno y las diagonales masa total $1/n$, por lo que se puede comparar toda función continua no negativa con su suma de Riemann. Esto implica $d\mu=f(x)dx$ con $\int f^2\le1$. Para verlo, convolucionar $\mu$ con una aproximación continua no negativa de la identidad $\phi_\epsilon$ de integral uno. Su norma cuadrática al cuadrado es la integral de $\phi_\epsilon*\widetilde\phi_\epsilon$ contra la medida de diferencias y no supera uno. Pasar al límite débil en $L^2$ identifica la densidad.

Esta f no está esencialmente acotada. De estarlo por M, en cada escala fija $\delta=2^{-j}$ con $j\ge3$ habría a lo sumo $(M+1)\delta n$ marcas hasta $\delta n^2$ para n grande. Recortar los huecos de las sumas por $[\delta n^2/2,\delta n^2]$ produce entonces a lo sumo $1+(M+1)^2\delta^2 n^2$ tramos que cubren esa longitud. Por Cauchy cuestan $\gg_M n^2$ en cuadrados. Usar cualquier número fijo de esas escalas disjuntas antes de pasar al límite contradice $Q\le C$.

## Momentos de las subfamilias

Para funciones continuas complejas h en $[0,L]$ poner
$$
 X_h(\theta)=n^{-1/2}\sum_{a\in A} h(a/n^2)e^{2\pi i a\theta},
 \quad \theta\in[-1/2,1/2],\qquad
 F_h(t)=\int h(x)e^{2\pi i tx}\,d\mu(x).
$$
Usar la norma y producto escalar de $L^2(\mu)$. Por ortogonalidad la media de $X_h\overline{X_g}$ converge a $\langle h,g\rangle$. La media de $|X_h|^2|X_g|^2$ converge a
$$
 W(h,g)=\|h\|^2\|g\|^2+|\langle h,g\rangle|^2
$$
porque en una igualdad de dos sumas sólo hay dos emparejamientos y el doble conteo diagonal es $O_{h,g}(1/n)$.

Denotar por $M(h,g)$ el límite de la integral de $|X_h|^2|X_g|^2$ sobre $|\theta|>T/n^2$, primero al crecer n y después al crecer T. En el arco retirado poner $\theta=t/n^2$. Se tiene $X_h(t/n^2)/\sqrt n\to F_h(t)$ y basta convergencia dominada para cada T fijo. El segundo momento retirado tiende a cero para T fijo. Se deduce
$$
 D(h,g):=W(h,g)-M(h,g)=\int_{\mathbb R}|F_h(t)|^2|F_g(t)|^2\,dt.      \tag{1}
$$
Los límites iterados no afirman que alguna ley límite realice los cuartos momentos sin pérdida adicional de masa.

Sea $(g_j)$ una base ortonormal de $L^2(\mu)$ de funciones continuas, por ejemplo obtenida por ortogonalización de polinomios. Por Parseval, $\sum_j|F_{g_j}(t)|^2=\mu([0,L])=1$. Por convergencia monótona y Plancherel, la traza parcial de (1) es
$$
 \sum_j D(h,g_j)=\int |F_h(t)|^2\,dt
 =\int |h(x)|^2 f(x)\,d\mu(x).                              \tag{2}
$$
Es una forma no acotada respecto de la norma de $L^2(\mu)$. En efecto, cualquier cota por $K\|h\|^2$ para todas las funciones continuas daría $f\,d\mu\le Kd\mu$ por ensayo con raíces de funciones continuas no negativas. Esto implicaría $f\le K$ casi en todas partes para Lebesgue, ya excluido. Por tanto para cualquier K hay una prueba **finita**, con h continua unitaria y una lista finita de las $g_j$, en la que la suma parcial supera K.

## Qué modelo queda excluido

Considerar un modelo en cualquier subespacio de dimensión finita que contiene las funciones ensayadas. Tras una elección posiblemente aleatoria de vectores $u_r$ en el subespacio que satisfacen
$$
 \sum_r |\langle h,u_r\rangle|^2=\|h\|^2
$$
para todo h, tomar variables $Y_h=\sum_r\langle h,u_r\rangle\zeta_r$ con fases $\zeta_r$ independientes uniformes del círculo, independientes de los vectores. Se permiten listas finitas o numerables. El desarrollo de los cuartos momentos para listas finitas da
$$
 W(h,g)-\mathbb E |Y_h|^2 |Y_g|^2
 =\mathbb E\sum_r |\langle h,u_r\rangle|^2|\langle g,u_r\rangle|^2.
$$
En efecto hay dos emparejamientos y se resta la diagonal una vez. Para listas numerables se pasa al límite en cuarto momento porque el cuarto momento de una cola condicionada está acotado por dos veces el cuadrado de su varianza, que tiende a cero y está acotada por $\|h\|^2$. Para cualquier lista ortonormal de g, sumar el defecto sobre ella da a lo sumo
$$
 \mathbb E\sum_r |\langle h,u_r\rangle|^2\|u_r\|^2\le \|h\|^2,
$$
por Bessel y $\|u_r\|\le1$. Contradice (2) ya con K igual a uno. Tampoco existe aproximación arbitraria de todos esos momentos finitos mediante tales modelos.

El punto pendiente es que una frecuencia aleatoria de una suma exponencial entera no produce fases independientes. La traza parcial sólo estaría acotada por este argumento si se justificase alguna representación adicional. La pregunta siguiente es qué trazas admite la condición de positividad de todos los polinomios de cuarto grado, más allá de los cuadrados de formas cuadráticas.
