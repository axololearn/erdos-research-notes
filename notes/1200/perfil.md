# Coincidencias y perfiles de los puntos cubiertos varias veces

30 de diciembre UTC. [Enunciado y antecedentes](frontera.md). Se investiga una posible cubierta de coste próximo a uno. El control de la masa por debajo de la raíz cúbica que da Plasma AI deja intacta la franja entre la raíz cúbica y la raíz cuadrada. En esta franja obtenemos una condición de proporcionalidad simultánea sobre los puntos de coincidencia y una cota del número de testigos de cada coincidencia.

## 1. Un balance de varianzas

Se eligen primos distintos hasta N y una clase para cada uno. Sea K su coste, Z el número de posiciones no cubiertas entre 1 y N, y M la multiplicidad de cobertura de una posición uniforme. Poner
$$
   E=K-1+Z/N+\pi(N)/N.
$$
Se tiene $\mathbb E(M-1)_+\le E$ contando todas las clases, con un error por primo para los redondeos. En particular $E\ge0$.

Sea S cualquier subconjunto no vacío de primos usados hasta $\sqrt N$, W el número de sus clases sobre esa posición y $m=\sum_{p\in S}1/p$. Para cada p de S se da un vector real $v_p$ de norma a lo sumo uno en cualquier espacio euclídeo. Con $I_p$ indicador de la clase de p, escribir
$$
  \overline v=m^{-1}\sum_{p\in S}v_p/p,\qquad
  F=\sum_{p\in S}I_p(v_p-\overline v).
$$
Entonces
$$
  \mathbb E[\mathbf1_{W\ge2}\|F\|^2]\le8E+4|S|^2/N.                 \tag{1}
$$

En efecto, los productos cruzados de dos indicadores distintos se anulan al restringir a $W<2$. Sin esa restricción tienen esperanza $1/(pq)+O(1/N)$ por el teorema chino, con constante uno. Los términos principales de los productos cruzados suman
$$
   -\sum_{p\in S}\|v_p-\overline v\|^2/p^2\le0
$$
porque la media ya fue restada. Cada error cuesta a lo sumo $4/N$. Las diagonales restringidas a $W\ge2$ cuestan en media a lo sumo $4\mathbb E[W\mathbf1_{W\ge2}]\le8E$.

## 2. Ley de una coincidencia

Supongamos a partir de aquí $N\to\infty$, $K\to1$, $Z=o(N)$. Tomar para S todos los primos elegidos hasta la raíz. Se tiene $m\ge1-\log2-o(1)$ por Mertens, y (1) es uniforme con error $o(1)$. Tomando para los vectores los vectores de una base ortonormal, la suma diagonal descartada en la prueba de (1) es también $o(1)$. En particular, el menor primo elegido tiende a infinito si $m-1/p$ queda separado de cero para ese primo p. Incluso si toda la masa m se concentrase en p fijo, las otras clases, restringidas al complemento de su clase, cubrirían allí a lo sumo $(1-1/p)(1-1/p+o(1))N$ posiciones. Esto es imposible. Aquí cada primo restante cuesta en redondeos a lo sumo dos posiciones.

Elegir uniformemente una terna $(n,p,q)$ donde $1\le n\le N$, $p\ne q$ son de S y sus dos clases pasan por n. Denotemos esta ley por $\mathbb P_*$. El número de ternas dividido por N vale
$$
    \mathbb E W(W-1)=m^2-\sum_{p\in S}p^{-2}+O(|S|^2/N)=m^2+o(1).
$$
En particular está separado de cero. Por (1) resulta
$$
    \mathbb E_*\left\|\frac1W\sum_{p\in S} I_p v_p-\overline v\right\|^2
             \le\frac{8E+4|S|^2/N}{\mathbb E W(W-1)}.             \tag{2}
$$
Para toda constante A la probabilidad de $W\le A$ bajo esta ley es $o(1)$ porque $W(W-1)\le A(W-1)_+$ en ese suceso.

Así casi toda coincidencia tiene muchos testigos y éstos se reparten entre intervalos como las masas recíprocas. Más precisamente, para cualquier partición de S asignar un vector unitario distinto de una base ortonormal a cada parte. La suma de los errores cuadráticos de las proporciones tiende a cero en media, aun cuando la partición dependa de las clases y su talla crezca. La partición debe elegirse antes de tomar la terna aleatoria.

## 3. Tamaño permitido de las concentraciones

Sea a fijo con $1/e<a<1/2$. Entonces $S_a=S\cap[1,N^a]$ lleva masa al menos $1+\log a-o(1)$, pues los primos mayores disponibles tienen masa $-\log a+o(1)$. Denotar su multiplicidad por U. Al aplicar (2) con el indicador de $S_a$, con probabilidad $1-o(1)$ en la ley de coincidencias,
$$
   U\ge c_a W,\qquad c_a=(1+\log a)/2>0 .
$$
Para $T\ge4/c_a$ y $U\ge c_a W\ge c_a T$, el número $(U)_3$ de ternas ordenadas distintas es al menos $c_a^3 T W(W-1)/4$. Por el teorema chino
$$
     \mathbb E (U)_3\le K^3+\pi(N^a)^3/N .
$$
Así, para cada $\eta>0$,
$$
               \mathbb P_*(W>N^{3/e-1+\eta})=o(1) .                \tag{3}
$$
En efecto elegir primero a con $3a<3/e+\eta$. La misma prueba permite sustituir $1/e$ por cualquier a para el que $S_a$ conserve masa positiva inferior, incluyendo $a=1/3$. En ese último caso el tercer momento estaría acotado, lo que contradice la divergencia de W en probabilidad. Por tanto la masa hasta la raíz cúbica exacta tiende a cero, también deducible del antecedente por continuidad de la medida de Mertens.

## 4. Pérdida mínima por repeticiones

En **toda** cubierta, el número total de incidencias descontando una por punto es
$$
             N D:= N\mathbb E (M-1)_+ \gg N^{2-3/e}.               \tag{4}
$$
Se mide aquí la pérdida entera, aunque en la estimación del coste K el error de redondeo $\pi(N)/N$ puede superar a D. Reducirse por contradicción a una sucesión en la que $D=o(N^{1-3/e})$. Entonces $K\to1$ por el recuento de §1 en ambos sentidos. La prueba de (1) sirve con D en vez de E.

Sea $Y=e^b N^{1/e}$ con b positivo fijo. Usar $U$ para la multiplicidad hasta Y. Por Mertens, el coste hasta Y satisface
$$
    m_Y\ge 1-\pi(N)/N+\log(1/e+b/\log N)-O(1/\log N).
$$
Por tanto $m_Y\ge B/\log N$ con B tan grande como se quiera prefijándolo antes de elegir b. Sea $c=m_Y/(2m)$. Por (2) con D,
$$
    \mathbb P_*(U<cW)\le
      \frac{8D+4\pi(\sqrt N)^2/N}{c^2\mathbb E W(W-1)}.
$$
Eligiendo B suficientemente grande, esta probabilidad es menor que $1/4$ desde cierto N.

Para $T=C_b N^{3/e-1}$ con $C_b$ fijo suficientemente grande se tiene $cT\ge4$ y
$$
   \mathbb P_*(W>T,\ U\ge cW)
      \le\frac{4(K^3+\pi(Y)^3/N)}{c^3T\mathbb E W(W-1)}<1/4
$$
por el teorema de los números primos, pues $\pi(Y)^3\ll_b N^{3/e}/(\log N)^3$. Pero $\mathbb P_*(W\le T)\le TD/\mathbb E W(W-1)=o(1)$, contradicción. Si se usara sólo la subfamilia hasta Y para contar pares y ternas, el mismo argumento de tercer momento daría una pérdida de un factor $\log N$. La comparación con la franja hasta la raíz cuadrada evita esa pérdida.

## 5. Forma finita

El mismo argumento da para cualquier subfamilia no vacía R de S una desigualdad sin letras de error. Poner $U=\sum_{p\in R}I_p$, $c=(\sum_{p\in R}1/p)/(2m)$, $D'=\mathbb E(W-1)_+$ y tomar $T\ge4/c$. Entonces
$$
  (c^3T^2+8cT)D'\ge
    c^3T\left(m^2-\sum_{p\in S}1/p^2-|S|^2/N\right)
    -4cT|S|^2/N-4\left((2cm)^3+|R|^3/N\right).                  \tag{5}
$$
En efecto, en cada posición con $W\ge2$ se cumple
$$
 c^3T W(W-1)\le c^3T^2(W-1)+cT(U-2cW)^2+4(U)_3 .
$$
Basta el primer término si $W\le T$, el segundo si $U\le cW$ y el tercero en el resto de los casos, usando $U\ge 4$. Sumar, aplicar (1) con indicador de R y con $D'$ en vez de E y usar el recuento de pares y la cota de ternas da (5). La cota es útil sólo si el miembro derecho es positivo.
