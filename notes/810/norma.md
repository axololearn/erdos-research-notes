# Crecimiento de la longitud y cota del exponente de una potencia prima

29 de diciembre de 2026 UTC. Consecuencia de [multiplicadores](multiplicadores.md) e [impares](impares.md). Se incluye cada primo entre las potencias de primo.

**Proposición.** Sean $m=4q-1=f(2q-1)$ con $q>36$, y L impar mayor o igual a cinco tal que el número de ciclos de huecos de longitud divisible por L sea impar. Si L no es potencia de primo, entonces
$$
                         4q\le 50000^{\varphi(L)/4}.                    \tag{1}
$$
En particular, para todo primo p y todo entero $e\ge p$ con $p^e>36$ se tiene
$$
                         f(2p^e-1)\ge4p^e.                             \tag{2}
$$
Para cada base prima fija sólo quedan finitos exponentes por examinar.

## Un polinomio que toma un valor cuadrado

Sea $\zeta$ una raíz primitiva de orden L y $a=1-\zeta-\zeta^{-1}$. De [la prueba por determinante](impares.md#3-un-test-por-reducción-módulo-un-primo) en $\mathbb Q(\zeta)$ tenemos $y^2=a^2-4q$ con y imaginario puro. Sólo se necesita que el número de ciclos indicado sea impar, como observa la [lectura independiente](../review-810-12.md). El cociente $y/(\zeta-\zeta^{-1})$ está en el subcuerpo real $F=\mathbb Q(\zeta+\zeta^{-1})$. La norma a los racionales en F de $-(\zeta-\zeta^{-1})^2$ es el producto de $1-\zeta^{2j}$ sobre todas las clases invertibles j módulo L, es decir $\Phi_L(1)=1$. En efecto, para $k>1$ se tiene $\prod_{r\mid k,r>1}\Phi_r(1)=k$, y las potencias de primos divisoras de k ya aportan producto k por la fórmula de sus polinomios. Los demás factores son enteros positivos.

El grado de F es $2h=\varphi(L)/2$, número par porque dos primos impares distintos dividen L. Escribir $a_j$ para las imágenes de a bajo las $2h$ inmersiones reales. Son distintas porque a genera F. También sus cuadrados son distintos. Si dos imágenes fueran opuestas, una conjugación que lleve la primera a un valor mayor que uno llevaría la segunda a un valor menor que menos uno. Esto es imposible ya que $-1\le a_j\le3$ y la potencia $(L-1)/2$ de una raíz de argumento $2\pi/L$ da valor mayor que uno. Aquí se usa que el cuerpo ciclotómico es normal.

El polinomio mónico $P(T)=\prod_j(T-a_j^2)$ es entero por conjugación e integridad y carece de raíces múltiples. Tomando normas en la igualdad
$$
               4q-a^2=-(\zeta-\zeta^{-1})^2
                   \left(\frac y{\zeta-\zeta^{-1}}\right)^2
$$
vemos que $P(4q)$ es el cuadrado de un racional y por tanto de un entero.

## Cota elemental

Tomar la serie alrededor de cero
$$
  \sqrt{\prod_j(1-a_j^2 Z)}=\sum_{i\ge0} b_i Z^i,\qquad b_0=1,
  \qquad Q(T)=\sum_{i=0}^h b_i T^{h-i}.
$$
Se tiene $4^i b_i\in\mathbb Z$ por expansión binomial de la raíz de un polinomio entero de término independiente uno. En efecto, $4^j\binom{1/2}j$ para $j\ge1$ es $2(-1)^{j-1}$ por el número de Catalan de índice $j-1$. En el círculo $|Z|=1/18$ el módulo de la raíz analítica es a lo sumo $(3/2)^h\le2^h$. Por Cauchy $|b_i|\le2^h18^i$.

Supongamos $T=4q>50000^h$. La raíz positiva satisface
$$
         |\sqrt{P(T)}-Q(T)|
         \le \frac{2^h18^{h+1}}{T(1-18/T)} < 4^{-h}.
$$
Como la raíz es entera y $4^h Q(T)$ es entero, coinciden exactamente la raíz y Q en ese argumento. Por tanto T es raíz de
$$
                    E(X)=16^h(P(X)-Q(X)^2)\in\mathbb Z[X].
$$
No es idénticamente nulo porque P tiene raíces simples. Cada coeficiente de P tiene valor absoluto a lo sumo $10^{2h}$ usando $|a_j|\le3$. Cada coeficiente de $Q^2$ se acota por $(h+1)4^h18^{2h}$. Los coeficientes de E no superan en valor absoluto
$$
            16^h\left(100^h+2^h4^h18^{2h}\right)
                   =1600^h+41472^h\le50000^h.
$$
Al dividir E por la mayor potencia de X que lo divide, toda raíz entera no nula debe dividir el nuevo término independiente. Esto contradice la suposición y prueba (1).

Si hubiera igualdad con $q=p^e$, [multiplicadores](multiplicadores.md) proporciona L con las condiciones de la proposición y $L\mid p-1$. L es impar y tiene al menos dos divisores primos distintos, así que $L\ge15$ y $p\ge31$. Por tanto
$$
           4p^e\le50000^{\varphi(L)/4}\le50000^{(p-1)/4}<p^{p-1}
$$
por $31^4>50000$. La contradicción para $e\ge p$ prueba (2).
