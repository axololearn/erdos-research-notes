# Una ganancia de segundo orden con módulos cuadrados de primos

**Corrección de prioridad.** El [trabajo previo de Montero Canete](frontera.md) ya anuncia una cota más fuerte. La comparación inicial con Chen y Korsky no establece novedad.

29 de diciembre de 2026 UTC. Cota inferior para [Erdős 711](fuentes.md) y para la versión con módulos primos de [Erdős 860](https://erdosproblems.ai/wiki/problems/primes/E0860/claims/2026_07_26_korsky). Se modifica el argumento de [Chen y Korsky, §5](https://arxiv.org/pdf/2607.26450v2#page=6) basado en [Green y Ruzsa, §5](https://arxiv.org/pdf/1712.02108). Se mantiene su constante principal. No se afirma haber resuelto ninguna de las dos preguntas asintóticas.

## Resultado y escala de comparación

Escribir P(n) para la longitud en número de enteros consecutivos que garantiza múltiplos distintos asignados a los primos hasta n, cualquiera que sea el inicio. Se tiene $F(n)\ge P(n)$. Sean $p_j$ los primos impares en orden creciente,
$$
 R=\max\{r:p_1\cdots p_r\le n\},\qquad
 \theta=\frac{\log(4/3)}{\log 2}=0.415037\ldots .
$$
Usamos logaritmos naturales. Para todo n suficientemente grande,
$$
 P(n)\ge n\,2^{R/2}\exp\left(
     \left(\frac{\log 2}{2\theta}+o(1)\right)
                      \frac{(\log n)^\theta}{(\log\log n)^2}\right).      \tag{1}
$$
Por el teorema de los números primos, $R\sim\log n/\log\log n$. Conviene mantener R exacto al medir la ganancia en (1). El error de sustituirlo por su equivalente puede ser mucho mayor que el exponente de la exponencial adicional.

La escala $n 2^{R/2}$ sirve de referencia aun concediendo al método original hasta R factores impares distintos y omitiendo pérdidas logarítmicas. En efecto en el [lema 5.1 y ecuaciones (12) a (17) de Chen y Korsky](https://arxiv.org/pdf/2607.26450v2#page=7) el producto de densidades $\delta$ es al menos $2^{-R}$ cuando el módulo no supera n y se toma $K\ll1/\sqrt{\delta\log n}$. Recíprocamente, eligiendo el mayor primorial impar hasta $n/8$ en el argumento del §3 de esta nota, sin cuadrados de primos, se obtendría $n 2^{R/2}\exp(-O(\log\log n))$. Así el factor de mejora de (1) frente a esa escala supera toda potencia fija de $\log n$. La comparación se refiere a dichas garantías concretas. No descarta otros análisis de esas construcciones.

## 1. Dos cifras

Para un primo impar p y $u\in\mathbb Z/p^2\mathbb Z$ escribir $u=a+pb$, con $0\le a,b<p$, y definir
$$
                  f_p(u)=a^2+p b^2\pmod{p^2}.
$$
Para **cada** entero t la imagen de $f_p(u)+tu$ tiene cardinal a lo sumo
$$
                    \frac{(p+1)(3p+5)}8.                            \tag{2}
$$
Para verlo, sea S el conjunto de cuadrados en $\mathbb F_p$, incluido el cero. Para $c\ne0$ la ecuación $r^2-s^2=c$ tiene $p-1$ soluciones ordenadas, pues $(r-s,r+s)$ es un par con producto c y dos es invertible. Cada valor común de S y $S+c$ explica a lo sumo cuatro soluciones. Por tanto $|S\cap(S+c)|\ge(p-1)/4$, y también vale para $c=0$. Dos trasladados de S ocupan en total a lo sumo $(3p+5)/4$ valores.

Reduciendo la salida módulo p se obtiene $a^2+ta$, con $(p+1)/2$ imágenes y a lo sumo dos valores de a por imagen. Fijada una imagen baja r con representante ordinario, la cifra alta para una de esas a es
$$
                (a^2+ta-r)/p+b^2+tb\pmod p .
$$
El término con división entera incluye todos los acarreos. Al variar b se obtiene un trasladado de S por completación del cuadrado. La cota para dos trasladados prueba (2).

Para un primo a primera potencia usar simplemente $u\mapsto u^2$, que tras sumar $tu$ da exactamente $(p+1)/2$ imágenes. En consecuencia se pueden usar los factores de densidad
$$
      d_1(p)=\frac{p+1}{2p},\qquad
      d_2(p)=\frac{(p+1)(3p+5)}{8p^2},\qquad
      \frac{d_2(p)}{d_1(p)}=\frac34+\frac5{4p}.                       \tag{3}
$$
Para p pequeño no se precisa mejora individual.

## 2. Ajustar el módulo sin exceder el presupuesto

Sea r el mayor índice con $p_1\cdots p_r\le n/8$. Entonces $r=R+O(1)$. Poner $x=p_r$, $y=x^\theta$. Por el teorema de los números primos, $x\sim\log n$. En las sumas siguientes p recorre sólo primos impares. Sea k el menor entero tal que
$$
                 \sum_{r-k<j\le r}\log p_j\ge\sum_{p\le y}\log p.
$$
Para n grande $k=o(r)$, porque el lado derecho es $\sim y=o(x)$ y toda fracción fija de los últimos primos aporta orden x. Por tanto $p_{r-k}\sim x$, no se eliminan primos hasta y y $k\sim y/\log x$. La desigualdad tiene holgura menor que $\log x$, de modo que
$$
             k\log x=\sum_{p\le y}\log p+o(y/\log x).                \tag{4}
$$
En efecto cada logaritmo eliminado difiere de $\log x$ en $o(1)$ uniformemente, y $\log x=o(y/\log x)$.

Tomar el módulo y el producto de densidades
$$
 Q=\left(\prod_{j\le r-k}p_j\right)\prod_{p\le y}p\le n/8,\qquad
 \delta=\left(\prod_{j\le r-k}d_1(p_j)\right)
                    \prod_{p\le y}\frac{d_2(p)}{d_1(p)}.
$$
La función $f:\mathbb Z/Q\mathbb Z\to\mathbb Z/Q\mathbb Z$ que usa las reglas de (3) en cada componente existe por el teorema chino de los restos. Para cada t el cardinal de la imagen de $f(u)+tu$ es a lo sumo $Q\delta$. Es importante que este control no requiera promediar t entre todas las clases módulo Q.

Con $J=|\{p\le y:p\text{ primo impar}\}|$, de (3) resulta
$$
                  \log(1/\delta)=(r+\theta J-k)\log2+O(\log x),
$$
pues basta acotar $\sum_{p\le x}1/p$ por la suma armónica. Por (4) e integración de la función contadora de primos impares $\pi_*(u)$,
$$
 \begin{aligned}
   (\theta J-k)\log x
      &=\sum_{p\le y}\log(y/p)+o(y/\log x)\\
      &=\int_2^y\frac{\pi_*(u)}{u}\,du+o(y/\log x)
        =(1+o(1))\frac y{\log y}.
 \end{aligned}
$$
Se usó $\log y=\theta\log x$ y el teorema de los números primos dentro de la integral. En particular,
$$
     \log(1/\delta)=R\log2+
               \left(\frac{\log 2}{\theta}+o(1)\right)
                   \frac{(\log n)^\theta}{(\log\log n)^2}.             \tag{5}
$$

## 3. Ventana completa

Elegir $K=\lfloor1/(4\sqrt{\delta\log n})\rfloor$ y $D=\lfloor n/(4K)\rfloor$. Por (5), $K\to\infty$ y $K=n^{o(1)}$. Hay un intervalo $[v,v+D)$ de D enteros en $(n/2,n]$ con al menos $D/(2\log n)$ primos. En efecto dividir la banda en intervalos disjuntos de esa longitud dejando menos de D enteros fuera y aplicar el teorema de los números primos. El resto es despreciable pues $K/\log n\to\infty$.

Para cada primo q de ese intervalo tomar el representante $b_q\in[0,Q)$ de $f(q\bmod Q)$. Se permite que sea cero. En los $Kv$ enteros desde cero su clase módulo q tiene exactamente K puntos $b_q+tq$ con $0\le t<K$. El anterior es negativo porque $Q<q$ y el siguiente es al menos $Kv$. El último elegido es menor que $Kv$ porque $Q+K D\le3n/8<v$.

Cada capa t ocupa a lo sumo $Q\delta$ residuos en un intervalo de diámetro menor que $Q+tD$. La unión de todas las capas tiene a lo sumo
$$
         \delta\left(2KQ+\frac{K(K-1)}2D\right)
                 \le 3\delta K^2D<\frac{D}{2\log n}.                   \tag{6}
$$
Aquí sólo se precisa $Q\le K D$, que se cumple pues $KD\ge n/4-K\ge n/8$. No se requiere $Q\le D$. Trasladar el intervalo por un entero positivo congruente con $-b_q$ módulo q simultáneamente para todos esos primos. Existen tales traslaciones por coprimalidad. Quedan menos múltiplos disponibles que primos exigidos, en contradicción con la condición necesaria de Hall para la asignación. Por tanto $P(n)>Kv>Kn/2$. Tomando logaritmos, las pérdidas $O(\log\log n)$ son despreciables en (5), lo que prueba (1).

## Comprobación finita

En el [ensayo modular](../../experiments/711/cuadrados_primos.py) se recorren todas las entradas y pendientes en los cuadrados de los primos impares hasta 23. Se contrastan la proyección directa y el uso de las dos cifras con acarreo, y se verifica (2). Para 23 se obtienen tamaños de 144 a 210. En los presupuestos con último primo 997, 9973 y 99991 todavía se pierde frente al ideal $2^{-r}$. En cambio para $x=9\,999\,999\,967$ y redondeando el corte de las duplicaciones por abajo a 14000, se duplican 1651 primos y se retiran 603 del extremo superior. Con estos parámetros se certifica
$$
                   1/(2^r\delta)>2^{43}.
$$
Para el certificado basta cribar los dos extremos y usar $\prod_{p\le x}(1+1/p)\le\prod_{a=1}^{x}(1+1/a)=x+1$. El cálculo contrasta el producto de densidades, sin exigir una estimación efectiva de primos en la banda de la ventana.

    python3 -I -B experiments/711/cuadrados_primos.py
