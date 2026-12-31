# Una cota de información que admite predicciones dependientes de los factores menores

30 de diciembre UTC. [Antecedentes](frontera.md). Aquí no se supone que haya paletas locales. Se mantiene una sola clase en cada módulo por el 25.

## 1. Enunciado finito

Sea $\mathcal Q$ la lista de módulos, $a_q$ la clase de q, U su unión periódica en los enteros profinitos y $U_m$ la unión hasta m. Escribir $\tau_m=\mu(U\setminus U_m)$. Sean $X\ge m\ge2$ enteros y $K\ge1$. Tomar un conjunto E de enteros positivos hasta X. Para cada $n\in E$ exigir que no pertenezca a $U_m$ y que tenga un testigo elegido $q\in\mathcal Q$ con
$$
               q\le n\le Kq,\qquad n\equiv a_q\pmod q.
$$
En particular $q>m$. El testigo puede depender de n y no tiene que ser el primero.

Poner $M=\operatorname{mcm}(1,\ldots,m)$ y factorizar $q=bd$ con b la parte completa en los primos hasta m y d en los restantes. Primero considerar sólo los $n\in E$ con $b\mid M$ y llamar $E'$ a ese subconjunto. Dar peso $1/(n H_X)$ con $H_X=\sum_{j\le X}1/j$. Para cada $b\mid M$ y $0\le a<b$ escribir $p_{b,a}$ para el peso de los n en $E'$ con ese b y con $a_q\equiv a\bmod b$. Sea
$$
           v_b=\frac1b\prod_{p\le m}(1-1/p).
$$
La cantidad $v_b$ es el peso de b si se toman los órdenes exactos de un punto uniforme en esos primos. Entonces
$$
 \sum_{b\mid M}\frac{\sum_{a<b}p_{b,a}^2}{v_b}
     \ \ll\ (1+\log K)
                 \left(\tau_m+\frac{1+\log M}{H_X}\right).          \tag{1}
$$
La constante es absoluta. Además,
$$
                  \frac1{H_X}\sum_{n\in E\setminus E'}\frac1n
                 \ll (1+\log K)m^{-1/2}.                           \tag{2}
$$

## 2. Demostración por dos muestras

Para un entero d con todos sus factores en $(m,X]$ poner
$$
              w_d=\frac1d\prod_{m<p\le X}(1-1/p).
$$
Es una ley de probabilidad en esos enteros sin cota de tamaño. Para cada $(b,a)$ sea $D_{b,a}$ el conjunto de d que aparecen en $E'$ con ese par. Por un único q las posiciones son $a_q+tq$ con $1\le t\le K$ usando el representante entre 0 y $q-1$. Por Mertens,
$$
          p_{b,a}\le \frac{1+\log K}{H_X b}
                        \sum_{d\in D_{b,a}}1/d
          \ll (1+\log K)v_b w(D_{b,a}).                            \tag{3}
$$
La misma suma antes de descomponer, para módulos que contienen $p^{e_p}$ con $p\le m$ y $e_p=\lfloor\log_p m\rfloor+1$, cuesta a lo sumo $(1+\log K)\sum_{p\le m}p^{-e_p}$. Los primos hasta $\sqrt m$ pagan a lo sumo $1/m$ cada uno y los restantes se acotan por cola de cuadrados. Esto prueba (2).

Para un residuo y módulo M unir los $D_{b,a}$ con $y\equiv a\bmod b$ y llamar $D(y)$ al resultado. Tomar $D(y)$ vacío si y está en $U_m$. Se tiene
$$
                        \frac1M\sum_{y\bmod M} w(D(y))\le \tau_m.   \tag{4}
$$
En efecto, fijar y fuera de $U_m$. Toda clase de $E'$ compatible con y prescribe en la fibra un solo residuo módulo d, pues $b\mid M$ y $d$ es coprimo con M. Reemplazarlos todos por cero sólo puede reducir la medida de su unión. Basta hacerlo primo a primo en las coordenadas mayores que m. En cada sección las clases no vacías quedan anidadas con los mismos tamaños individuales. La nueva unión contiene todos los puntos con órdenes en $(m,X]$ dados exactamente por algún d de $D(y)$. Integrando en y se obtiene (4).

La muestra armónica de $n\le X$ módulo M da para toda función $0\le f\le1$ a lo sumo su media uniforme más $O((1+\log M)/H_X)$. Basta pagar los primeros M enteros por su peso total y usar $1/(jM)$ en cada bloque $jM<n\le(j+1)M$, $j\ge1$, completando el último para la mayoración. Con $f(y)=w(D(y))$, cada $n\in E'$ con datos b,a tiene $D_{b,a}\subset D(n\bmod M)$. Resulta
$$
               \sum_{b\mid M,\ a<b} p_{b,a}w(D_{b,a})
                     \le \tau_m+O((1+\log M)/H_X).
$$
Combinar con (3) prueba (1).

## 3. Predicción e información

Si después de ver b se propone una lista $L_b$ de a posibles, el peso de los aciertos sobre $E'$ no supera
$$
           \left(\sum_{b\mid M}v_b|L_b|\right)^{1/2}
            \left(\sum_{b\mid M}\sum_{a<b}p_{b,a}^2/v_b\right)^{1/2}
$$
por Cauchy. En particular la predicción puede variar arbitrariamente con b y se permite un tamaño medio acotado con respecto a v. Si los testigos tienen a lo sumo un número fijo de prescripciones bajas por cada b para cortes m arbitrariamente grandes, se obtiene nulidad logarítmica de los **primeros** borrados de cociente acotado. Para cada corte fijo se omiten los primeros $mK$ enteros, tras lo cual un primer módulo en esa zona supera m. Se aplican (1) y (2), primero haciendo $X\to\infty$ y después tomando los cortes m. En particular se recupera el caso de [prefijos crecientes](prefijos.md) aunque las posibles continuaciones altas de las prescripciones de b sean arbitrarias.

Más generalmente, con K fijo y una sucesión $m\to\infty$ y $X\ge m$ tal que $\log M=o(H_X)$, si el peso total de E se mantiene por encima de c positivo, la ley sobre $E'$ normalizada a uno verifica
$$
            I(A;D\mid B)=H(A\mid B)\ \longrightarrow\ \infty.      \tag{5}
$$
Aquí B y D son las variables b y d y A la prescripción baja a. Los logaritmos son naturales. En efecto la mejor probabilidad de acierto al proponer un único residuo tras ver B es
$$
  \frac{\sum_{b\mid M}\max_a p_{b,a}}{\sum p_{b,a}}
       \ll_c \sqrt{(1+\log K)(\tau_m+(1+\log M)/H_X)} .
$$
La entropía condicional es al menos el logaritmo del recíproco de esa probabilidad por la cota en cada b y Jensen. La igualdad en (5) usa que dados B y D se conoce q y por unicidad también A. Una anomalía de cociente acotado en el 25, incluso sobre una subsucesión, exige esta divergencia. Para aplicarlo a primeros borrados basta por ejemplo $m=\lfloor\sqrt{\log X}\rfloor$, ya que $M\le m^m$ y las posiciones $n\le mK$ tienen peso despreciable.

## 4. Una consecuencia sin restringir el cociente

Se toma ahora E sin más condición sobre el tamaño de q que $q\le n$ y se permiten todos los b. Para $b\mid M$ poner
$$
      h_{b,a}=\frac1{H_X}
           \sum_{\substack{q\in\mathcal Q,\ m<q\le X\\
                        q_{\le m}=b,\ a_q\equiv a\bmod b}}\frac1q .
$$
El símbolo $q_{\le m}$ denota la parte completa de q en los primos hasta m. En la definición de $D_{b,a}$ se admiten **todos** los q de esta suma, aunque no aparezcan como testigos en E. El cálculo de (4) y la transferencia a enteros no cambian y ahora $h_{b,a}\ll v_bw(D_{b,a})$ directamente. Por tanto
$$
           \sum_{b\mid M,\ a<b}\frac{p_{b,a} h_{b,a}}{v_b}
               \ll \tau_m+(1+\log M)/H_X.                         \tag{6}
$$
La definición de $p_{b,a}$ sigue contando sólo los testigos con $b\mid M$. Si un testigo tiene b que no divide M, el argumento de (2) ya no permite despreciarlo en general. Tampoco (6) impide que la mayor parte del peso se apoye en prescripciones escasas para la ley de los módulos. Estos son dos motivos por los que este resultado es parcial.

### Eliminar el problema de las potencias y pasar a todos los módulos

Se puede perder la primera de estas dos dificultades. En (6) reemplazar M por
$$
                  M'=\prod_{p\le m}p^{\lfloor\log Z/\log p\rfloor},
                 \qquad Z\ge m .
$$
Sustituir la condición $b\mid M$ por $b\mid M'$ en todo ese cálculo, lo que no afecta los factores $v_b$ ni $w_d$. El error en los testigos con potencias mayores es ahora
$$
         O(H_X m/Z),
$$
pues la masa de una clase con activación en q hasta X no supera $1/q$ una vez normalizada, y por cada primo queda la suma recíproca de los múltiplos de una potencia mayor que Z. Por ejemplo, con $m=\lfloor\sqrt{\log X}\rfloor$ y $Z=(\log X)^3$ este coste y $(1+\log M')/H_X$ tienden a cero.

De hecho, en vez de $h_{b,a}/v_b$ se puede usar directamente
$$
       \kappa_m(b,a)=\mu\left(\bigcup_{\substack{q\in\mathcal Q,\ q>m\\
                 q_{\le m}=b,\ a_q\equiv a\bmod b}}
                            [0]_{q/b}\right).
$$
Es una unión de **todos** los múltiplos indicados, sin corte en X. Para verlo usar en (4) la medida de la unión de esos múltiplos en cada fibra exterior, en vez de la ley de órdenes exactos. Comprimir familias finitas y pasar al límite por continuidad creciente. La cota para la media armónica de la función de y sigue siendo la misma. Como $\kappa_m\le 1$ se concluye para todos los testigos de E, sin excepción,
$$
 \frac1{H_X}\sum_{n\in E}\frac{\kappa_m(q_{\le m},a_q\bmod q_{\le m})}{n}
      \le \tau_m +O\left(\frac{1+m\log Z}{H_X}+\frac{H_Xm}{Z}\right).  \tag{7}
$$
En (7) sólo aparece el valor de q elegido para ese n. Incluso se puede usar el máximo sobre los testigos si se elige el que maximiza. Por ejemplo, si en ciertos cortes crecientes $m=m(X)$ todos los módulos testigo posibles tienen $\kappa_m$ uniformemente positivo y los errores de (7) tienden a cero, hay densidad logarítmica en el 25 para tal familia. La unión inicial hasta m cuesta como mucho $\mu(U_m)+O((1+\log M')/H_X)$ y cada prefijo fijo da la cota inferior. Si sólo se supone una única prescripción por b, sin cota inferior para estas uniones de múltiplos, el problema subsiste.

En [anticipación §5](anticipacion.md) se prueba la versión maximal de (7) y en [Lean](lean.md) se delimita la parte formal. El control [fibers.py](../../experiments/25/fibers.py) enumera 54000 casos de compresión en una fibra y 1920 comparaciones con peso binario para [paleta](paleta.md). El control es finito.
