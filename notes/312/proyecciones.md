# Una familia necesaria de intervalos cortos

30 de diciembre UTC. Segundo enfoque del 312. [Antecedentes](frontera.md). Usamos como entradas dos resultados recientes sobre cuerpos convexos. La diferencia respecto de los recuentos de frecuencias por Fourier es una **condición necesaria** de independencia, con una cota superior para el radio de todos los intervalos que intervienen.

## 1. Enunciado

Sean $x\to\infty$, $x\le T\le x^2$ y $\mathcal P$ una familia de T primos distintos. Suponemos
$$
      p\ge P=c_0 T\log T,\qquad
      p>m_p\ge\max(x,p\log x/x),
$$
con $c_0>0$ fijo y $m_p$ el número de copias de $1/p$. Si no hay subsuma en $(1-e^{-x},1)$, hay enteros positivos $h_i\le e^{2x}$ y radios reales $H_i$ con
$$
 \frac{T\log x}{C x}\le H_i\le\frac{C x}{\log\log x},\qquad
                        \sum_i\frac1{H_i}\ge c.                  \tag{1}
$$
Se pueden tomar constantes absolutas $c,C>0$ para x suficientemente grande en función de $c_0$. Los vectores de cocientes más cercanos
$$
                  a_i=(\operatorname{nint}(h_i/p))_{p\in\mathcal P}
$$
son linealmente independientes sobre los reales. Cada intervalo $[h_i-H_i,h_i+H_i]$ contiene un múltiplo de p para todos los primos de la familia salvo a lo sumo $2\lceil x/\log x\rceil$ de ellos. Incluso con las excepciones se tiene
$$
               |h_i-p a_{ip}|\le H_i p/m_p \quad(p\in\mathcal P). \tag{2}
$$
La familia tiene en particular $\gg T\log x/x$ centros. Se pueden conservar $\gg T\log x/x$ centros y $T/2$ o más primos tales que cada uno de los intervalos contiene un múltiplo de cada uno de esos primos. Basta tomar al principio una constante suficientemente pequeña en la cantidad de centros conservados y unir las excepciones. La independencia se afirma sobre las T coordenadas.

## 2. De volúmenes a anchos independientes

Consideremos el cuerpo convexo
$$
   B=\left\{t\in\prod_p[0,m_p]:1-\epsilon\le\sum_p t_p/p\le1\right\},
                    \qquad \epsilon=e^{-x}.
$$
Tiene interior, como se ve repartiendo la suma $1-\epsilon/2$ uniformemente. Por hipótesis su interior no contiene puntos enteros, luego su radio de recubrimiento con la red entera es al menos uno. En efecto, dilatar con factor menor que uno alrededor de un punto interior coloca el cuerpo en dicho interior. Si el cuerpo dilatado con la red cubriera todo, contendría un punto de la red.

Sea $U_d$ el máximo de
$$
               (d!\operatorname{vol}_d(A B))^{-1/d}
$$
para matrices enteras $d\times T$ que llevan $\mathbb Z^T$ sobre $\mathbb Z^d$. Es el cociente $R_d/(d!)^{1/d}$ del [teorema 1.2 de Wang y Xue](https://arxiv.org/pdf/2612.28987#page=3). Se toma la proyección ortogonal sobre el espacio de las filas y después coordenadas de red para la imagen. Recíprocamente una proyección de su definición seguida de coordenadas de red tiene matriz de ese tipo. Su estimación da
$$
                   1\le 2\sum_{j=1}^T\max_{d\ge j}U_d .        \tag{3}
$$

Sea $\lambda_i$ el i-ésimo mínimo sucesivo de los anchos de B en direcciones enteras, es decir el menor umbral para el cual hay i formas linealmente independientes de ancho a lo sumo el umbral. Los anchos de $AB$ corresponden a los de B en direcciones $A^\top u$, por lo que sus mínimos sólo pueden ser mayores. El [corolario 3.1 (3.2) de Lian y Xue](https://arxiv.org/pdf/2610.34396#page=4), aplicado a $AB$, implica
$$
            U_d\le 2\left(\prod_{i=1}^d 1/\lambda_i\right)^{1/d}. \tag{4}
$$
El dos viene de que su simetral central es medio cuerpo de diferencias. El lado derecho decrece en d. La suma de (4) hasta j es a lo sumo $4e\sum_{i\le j}1/\lambda_i$. Basta aplicar media geométrica y aritmética a $i/\lambda_i$ para los primeros d índices y usar $(d!)^{1/d}\ge d/e$ y $\sum_{d\ge i}d^{-2}\le2/i$.

## 3. El coste de las proyecciones grandes

Pongamos $s=\lceil x/\log x\rceil$. Para cualquier matriz A de §2 y $1\le d\le T$, elegir d columnas linealmente independientes con índices I. En las coordenadas $w_p=t_p/p$ tomar como centro
$$
   z_p=(1-\epsilon/2-da)/T + a\,1_{p\in I},\qquad a=1/(8(s+d)).
$$
Permitir incrementos en $[-a,a]$ en las d coordenadas de I, con suma de incrementos de módulo a lo sumo $\epsilon/2$. Se respetan los límites de B porque $1/T+2a\le1/s$ para x grande.

La fracción retenida de la caja es $\gg\epsilon$. La densidad de la suma de d variables uniformes en $[-a,a]$ es simétrica y no creciente en el semieje positivo, por inducción ya que el promedio sobre un intervalo centrado en t se comporta de esa forma para una función así. El soporte está en $[-da,da]$ con $da<1$, y el promedio en el tramo retenido no es inferior al de $[-1,1]$. El cambio a la imagen por A multiplica el volumen por el valor absoluto de un determinante entero no nulo y por $\prod_{p\in I} p$. Por tanto
$$
              U_d\ll\frac{1+s/d}{P}e^{x/d}.                    \tag{5}
$$
Si $d\ge J=\lceil4x/\log\log x\rceil$, (5) es $O((\log x)^{1/4}/P)$. En (3) la contribución de los índices $j\ge J$ es entonces $O(T(\log x)^{1/4}/P)=o(1)$. Usando (4) en el resto, incluido el máximo sobre dimensiones, resulta
$$
                         \sum_{i<J}1/\lambda_i\gg1.
$$
Descartar los índices con $\lambda_i>C_1 J$, con $C_1$ absoluto grande, cuesta a lo sumo $1/C_1$. Así se conservan índices de suma inversa al menos c para cierta constante absoluta positiva c.

## 4. Leer una dirección como intervalo

Elegir formas independientes que realicen los mínimos sucesivos hasta el último índice conservado, añadiendo una dirección entera cada vez que sea independiente de las anteriores. Para una de ellas a, de ancho H, ordenar los números $r_p=p a_p$. Elegir como h uno de sus valores medianos. Podemos cambiar el signo de la forma para que $h\ge0$.

Las medias de los s menores y de los s mayores son valores de la forma en B, tomando pesos $1/s$ en esas coordenadas. Su diferencia es a lo sumo H. En consecuencia, salvo los s primeros y los s últimos, todo $r_p$ dista a lo sumo H de h. Como también podemos multiplicar por $1-\epsilon$ los pesos de cada media, su valor absoluto es a lo sumo $H/\epsilon$, lo que da $h\le e^{2x}$.

Para cada p con $r_p>h$ tomar pesos de suma uno sobre los índices con $r_q\le h$. Esto se puede hacer porque hay al menos $T/2$ de ellos y cada uno admite $1/s$. Trasladar de esos pesos una masa $m_p/p$ a esa coordenada. La forma crece en al menos $(m_p/p)(r_p-h)$, y análogamente si $r_p<h$. Esto da (2). Como $H\le C_1J=o(x)$ y $m_p\ge x$, los $a_p$ son los enteros más próximos a $h/p$, sin empates. No puede darse $h=0$ pues la forma sería nula. Tampoco $h\le H$, pues $P\gg x\log x$ y todos los enteros más próximos volverían a ser cero.

El intervalo contiene por tanto únicamente enteros positivos, menores que $e^{3x}$. Cada uno tiene a lo sumo $3x/\log x$ factores primos distintos mayores que x. En consecuencia $T-2s\le(2H+1)3x/\log x$, que da la cota inferior de (1) para x grande. El resto se sigue de la selección del §3.

## 5. Consecuencia para el enunciado original

Si el 312 falla, hay ejemplos con masa M tendiendo a infinito y $x=\log(1/\Delta)=o(M)$, donde $\Delta$ es el déficit óptimo. Basta negar sucesivamente exponentes $1/j$ y usar $K<M$. El déficit a K acotado es $\le1/2$ por la primera suma parcial que alcance un medio, así K debe crecer. También $x\to\infty$ por las cotas previas.

Tras [la reducción de Davis](https://itsdavis.com/solved-conjectures/results/erdos-312-unit-fractions/frequency-count/), la masa de los primos con $p>m_p>p\log p/x$ es $M-O(x)$. Entre estos se pueden retirar los de $m_p<x$ perdiendo $O(x)$, pues entonces $p\log p<x^2$, cada primo menor que x aporta menos de uno y $\sum_{x\le p<x^2}x/p=O(x)$ por Mertens. Se pueden también retirar los de $\log p\ge x^{1/3}(\log x)^{8/3}$ con [masa §5](masa.md) si se aceptan las entradas de ese argumento. El corte superior de p es opcional.

Quedan $\gg M$ primos, en total $O((x/\log x)^2)$ por [Davis](https://itsdavis.com/solved-conjectures/results/erdos-312-unit-fractions/heavy-primes/). De ellos tomar la mitad de mayor tamaño, redondeando hacia abajo, de cardinal T. Por el teorema de los números primos todos estos son $\ge c_0T\log T$ con $c_0$ absoluto. Las hipótesis de §1 se cumplen porque $T/x\to\infty$ y cada subsuma se levanta al original. Aquí **no** se necesita que la mitad elegida conserve masa comparable a M. Concluimos que el fracaso general exigiría las familias de intervalos y los cocientes independientes de (1) y (2) para $T/x\to\infty$. En particular habría un número de intervalos dividido entre $\log x$ tendiendo a infinito, cada uno de longitud $O(x/\log\log x)$, con un conjunto común de $\gg M$ primos cubiertos.

Estos cocientes imponen además una restricción de separación. Para cualquier familia no nula de enteros $b_i$ con $R=\sum_i |b_i|H_i\le x/4$, alguna coordenada de $\sum_i b_i a_i$ es un entero no nulo. En esa coordenada, por (2),
$$
            \left|\sum_i b_i h_i\right|\ge p-pR/m_p\ge3P/4 .
$$
Las combinaciones con presupuesto $x/8$ quedan separadas entre sí por esa distancia y con residuos de módulo a lo sumo $x/8$ en los primos comunes si se combinan sólo los centros conservados para ellos. No se excluye que las familias anteriores existan, ni se ha obtenido una subsuma con el error pedido en general.
