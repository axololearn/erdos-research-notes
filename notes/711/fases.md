# Dos incidencias independientes y la criba de las fases

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 711](fuentes.md). Se aplican simultáneamente las fases de todos los pasos. En el régimen crítico, para predecir la suma o diferencia de dos incidencias independientes se pueden rellenar las filas con todos los enteros intermedios, con error pequeño en variación total. Para cuatro incidencias se obtiene un error uniforme por valor, inferior en orden de magnitud a la masa media. También se permite escoger las filas por subconjuntos.

## 1. Rellenar una progresión

Tomar un entero $2\le L<n/4$ y M primos distintos $q\in(n/2,n]$, $M\ge1$, con progresiones de pasos q y longitud L dentro de una ventana común de diámetro $nL$. Escribir $x_{q,i}=b_q+iq$ para el índice $0\le i<L$ y U para la unión. Usar pesos complejos $w_{q,i}$ con
$$
       |w_{q,0}|+\sum_{i=1}^{L-1}|w_{q,i}-w_{q,i-1}|\le1
$$
en cada fila por separado. Así $|w_{q,i}|\le1$. Definir dos medidas en los enteros
$$
  \mu=\frac{1}{ML}\sum_{q,i}w_{q,i}\,\delta_{x_{q,i}},\qquad
  \nu=\frac{1}{ML}\sum_{q,i}\frac{w_{q,i}}q
                                \sum_{a=0}^{q-1}\delta_{x_{q,i}+a}.
$$
Con todos los pesos uno, la primera elige una fila uniforme y luego uno de sus términos, y la segunda elige una fila uniforme y un entero uniforme de $[b_q,b_q+Lq)$. Siempre las normas de variación son a lo sumo uno. Escribir $N=nL$ y
$$
      B=\min\left(1,\frac{n\log(2L)}{ML}\right),\qquad
      H=\frac1{ML}+\frac{\min(|U|,ML)}{M L^3}
                       +\frac{\min(|U|,ML)^2}{M^2L^3}.
$$

**Lema.** Con $e(t)=\exp(2\pi\mathrm i t)$ y $\widehat \mu(\theta)=\sum_x\mu(x)e(x\theta)$ se tiene
$$
  \|\widehat\mu-\widehat\nu\|_\infty\ll B,\qquad
  \sum_x|\mu(x)|^2\ll H,\qquad
  \sum_x|\nu(x)|^2\le 2/N.                                           \tag{1}
$$
En H se puede sustituir toda la expresión por $1/(ML)+1/L^2$ sin exigir nada sobre U. Si $|U|\le M$ se toma $1/(ML)+2/L^3$.

**Prueba de la fase.** Por sumación parcial, la contribución de la fila q a la diferencia de transformadas es a lo sumo una constante absoluta por
$$
    \frac1M\min(1,n\|\theta\|)\min\left(1,\frac1{L\|q\theta\|}\right).
$$
El primer factor de mínimo acota el cambio producido al promediar sobre el bloque de q enteros, y el segundo proviene de las sumas geométricas en i. Una distancia cero en el denominador da mínimo uno.

Tomar $0\le\theta\le1/2$ cambiando el signo del argumento en la cota si hace falta. Sea $a_q$ un entero más cercano a $q\theta$. Para $a_q=0$ el producto de mínimos es $O(1/L)$, pues $q>n/2$. Los demás $a_q/q$ son fracciones distintas de denominador primo reducido y están separadas al menos $n^{-2}$. Si $\|q\theta\|\le t$ entonces $|a_q/q-\theta|\le2t/n$. Por ello hay a lo sumo $1+4nt$ filas con $a_q\ne0$ y esa distancia al entero a lo sumo t. Para $t=1/L$ y después las franjas diádicas hasta $1/2$, la suma de los segundos mínimos, restringida a $a_q\ne0$, está acotada por $O(n\log(2L)/L)$. Dividir por M y usar también la cota trivial demuestra el primer resultado. En esta criba es esencial separar el numerador cero antes de usar el espaciamiento de fracciones.

**Prueba de los cuadrados.** Para la medida rellenada la cota puntual es $2/N$ por la longitud de cada intervalo y el máximo de los pesos. Para la otra medida usar los grados D sin peso de las posiciones. Se tiene
$$
     \sum_x D(x)^2\ll ML+\frac{M|U|+|U|^2}L.
$$
En efecto se sigue la [cuenta de paseo, (3)](paseo.md#grados-y-extremos-separados-por-tres). Para cada par ordenado de pasos distintos p,q por u se elige en la segunda fila un w distinto de u de índice de la misma paridad y se pone $z=(u+w)/2$. Para $L\ge4$ hay $\gg L$ elecciones. Se recuperan u,q de p,z,w, pues $u=2z-w$ y $q$ es el único primo de la banda que divide $w-u$. Además $w\equiv2z-b_p\pmod p$. Para cada p, Cauchy acota el número de z,w compatibles por la suma de cuadrados de las ocupaciones de U módulo p. En la suma sobre p las parejas iguales cuestan $M|U|$ y cada pareja distinta aparece a lo sumo una vez porque $N<(n/2)^2$. Para $L=2,3$ y también para la cota alternativa a todo L, usar directamente $\sum_xD(x)^2\le ML+M^2$ por la unicidad del encuentro entre dos filas. Dividir por $(ML)^2$ termina la prueba. Para L acotado cada grado vale a lo sumo $|U|$, pues distintas filas por un punto aportan posiciones adicionales distintas. Así $\sum_xD(x)^2\le ML|U|\ll M|U|/L$ cuando $2\le L\le3$. $\square$

## 2. De dos a varias convoluciones

Para cada factor elegir sus propios pesos, y reflejar simultáneamente $\mu_i,\nu_i$ en el origen si se desea cambiar un signo. Para $s\ge2$ escribir
$$
          D_s=\mu_1*\cdots*\mu_s-\nu_1*\cdots*\nu_s .
$$
Entonces
$$
  \begin{aligned}
      \|D_s\|_1&\ll_s (NH)^{1/2} B^{s-1}+B,\\
      N\|D_s\|_\infty&\ll_s NH B^{s-2}+B\log(2N).                    \tag{2}
  \end{aligned}
$$
En efecto $H\ge 1/N$ porque $M\le n$. Expandir el producto de transformadas escribiendo $\widehat\mu_i=\widehat\nu_i+E_i$. Sólo quedan términos con al menos un factor E. El término donde todos son E tiene norma dos $O_s(\sqrt H B^{s-1})$ por (1), usando Plancherel en un factor y el máximo en los demás. Su norma uno en el círculo es $O_s(H B^{s-2})$ por Cauchy en dos factores y el máximo en los demás.

En los términos mixtos tomar el máximo $O(B)$ de un E y usar otro factor de tipo $\widehat\nu$. Éste tiene norma dos a lo sumo $\sqrt{2/N}$ y norma uno en el círculo $O(\log(2N)/N)$, pues por la variación acotada de los pesos en el intervalo rellenado se estima puntualmente por $O(\min(1,1/(N\|\theta\|)))$. En los factores restantes basta la cota por una constante. Esto da para los términos mixtos norma dos $O_s(B/\sqrt N)$ y norma uno en el círculo $O_s(B\log(2N)/N)$. Invertir Fourier para la cota puntual. Para la cota en suma usar Plancherel seguido de Cauchy, ya que el soporte de la diferencia de convoluciones tiene $O_s(N)$ enteros por la ventana común.

## 3. Efecto a la altura crítica

Bajo $|U|\le M$, $M=L^{3+o(1)}$ y $n=L^{3+o(1)}$ con $L\to\infty$, se tiene $NH=L^{1+o(1)}$ y $B=L^{-1+o(1)}$. Por tanto
$$
      \|D_2\|_1\le L^{-1/2+o(1)},\qquad
                 N\|D_4\|_\infty\le L^{-1+o(1)}.                     \tag{3}
$$
Con pesos uno y dos factores se controla así toda probabilidad de que la suma o diferencia de dos incidencias independientes esté en un conjunto de enteros, aun elegido a la vista de los inicios. Si se restringen los pasos en cada factor a una proporción fija positiva, basta tomar sus indicadores y renormalizar. También se permiten intervalos de índices dependientes del paso ajustando por una constante el presupuesto de variación y suponiendo que se conserva masa positiva fija.

Para cualquier $L\ge n^\epsilon$ y $M=n^{1-o(1)}$ la segunda cota de (2) da $o(1)$ para $s>1/\epsilon$ fijo bajo Hall, pues $NH\ll n/M+n/L^2$ y $B\le L^{-1}n^{o(1)}$. Sin hipótesis sobre U basta $s>1+1/\epsilon$.

Hay asimismo una consecuencia sobre huecos. Para $0\le b_q<q$ y pasos en la banda indicada, las filas rellenadas contienen enteros de $[n,N/2]$. En los supuestos de (3), para todo $\delta>0$ fijo, $U+U$ contiene todos salvo $O_\delta(NL^{-1+o(1)})$ de los enteros de $[\delta N,(1-\delta)N]$. En efecto, cada uno de esos enteros tiene $\gg_\delta N$ representaciones por pares de $[n,N/2]$, y la masa rellenada en cada sumando es al menos $1/N$. En un hueco el error es por tanto $\gg_\delta 1/N$. La prueba de (2) da $\sum_x|D_2(x)|^2\ll HB^2$, de donde la cuenta. Del mismo modo $U+U+U+U$ contiene **todos** los enteros de $[\delta N,(2-\delta)N]$ para n grande por la cota puntual y las $\gg_\delta N^3$ representaciones de cada entero en ese intervalo. Se obtienen estas representaciones eligiendo los tres primeros sumandos a distancia a lo sumo $\delta N/100$ de un cuarto del objetivo y completando el cuarto.

Estas estimaciones no sirven directamente para dos incidencias obligadas a compartir su paso ni para tres incidencias con una dependencia afín concreta. En particular no se deduce que el soporte U sea demasiado grande para una obstrucción. El ahorro se refiere a sus convoluciones.
