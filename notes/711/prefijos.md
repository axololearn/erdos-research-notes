# Equidistribución en entropía hasta el cuadrado de la longitud

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 711](fuentes.md). [Revisión adversarial de IA](../review-711-17.md) sin objeción invalidante. Sin revisión humana ni formalización. En un posible ejemplo de unión pequeña con pasos primos e inicios que cumplen una [cadena de congruencias](bloques.md), los primeros residuos del paso deben tener entropía casi máxima. La prueba usa un recuento de intersecciones que también vale sin la cadena.

## Resultado

Con las hipótesis y la notación de [bloques](bloques.md#hipótesis), supongamos $L\ge n^\epsilon$ para $\epsilon>0$ fijo, $|U_L|\le M$, los M pasos primos y los factores de Q uniformemente $n^{o(1)}$. Tomar q uniforme en esos pasos e I uniforme en los enteros de $[K,2K)$, independientemente, con $K=\lfloor L/2\rfloor$. Poner $X=b_q+Iq$.

**Proposición.** Para todo producto inicial R de la cadena con $R\le 2K^2$ se tiene uniformemente
$$
 H(q\bmod R)\ge\log R-o(\log n),\qquad
 H(X\bmod R)\ge\log R-o(\log n).                                    \tag{1}
$$
Se puede prolongar la cadena con doses si hace falta. Las conclusiones también valen para cualquier divisor de tales R. Es una cota en escala logarítmica. No se afirma que las probabilidades de las distintas clases sean asintóticamente iguales.

## Recuento para inicios arbitrarios

Por ahora se admite cualquier regla de inicios, $1\le M\le n$, $1\le K\le n$ y pasos coprimos con un módulo R que satisface
$$
                 2K^2\le R\le K^2 n^{o(1)} .
$$
Denotar $A=q\bmod R$ y $Z=X\bmod R$. Entonces
$$
               H(Z)\ge \log K+\tfrac12 H(A)-o(\log n).               \tag{2}
$$
La ley de q es uniforme en los M pasos, pero la de A puede ser irregular y no se pide que los inicios sean funciones de A.

Para dos pasos dados con residuos a y b, las coincidencias se rigen por
$$
                ia-jb\equiv c\pmod R,\qquad K\le i,j<2K ,
$$
donde c es la diferencia de los respectivos inicios en el orden adecuado. Cualesquiera dos vectores diferencia de soluciones satisfacen la ecuación homogénea y su determinante es múltiplo de R, pues b es invertible. Su valor absoluto es estrictamente menor que $2K^2$. Por tanto todas las soluciones son colineales. Sean $D(a,b)$ la mínima norma máxima de un vector entero no nulo $(u,v)$ con $ua\equiv vb\pmod R$. Si hay más de una solución, dos cualesquiera distan al menos D en norma máxima. Proyectando sobre la coordenada de mayor variación de la recta hay a lo sumo $1+K/D$ soluciones. La misma cota vale cuando hay una o ninguna.

Supongamos primero que las masas de A están acotadas por p. Para b fijo y $1\le T\le K$,
$$
    \Pr[D(A,b)\le T]\le 4p T^2\tau(R).
$$
En efecto, u y v han de ser ambos no nulos porque a y b son unidades y $T<R$. Para cada u,v hay a lo sumo $\gcd(u,R)$ valores de a por la congruencia. La suma de $\gcd(u,R)$ para $1\le u\le T$ es a lo sumo $\sum_{d\mid R}d\lfloor T/d\rfloor\le T\tau(R)$. Integrando la cota de probabilidad truncada en uno,
$$
    \mathbb E[1/D(A,b)]\le 1/K+
             \int_0^\infty \min(1,4p\tau(R)/t^2)\,dt
      = 1/K+4\sqrt{p\tau(R)} .
$$
Aquí se usa $\Pr(1/D>t)\le1$ hasta $t=1/K$ y el recuento anterior después, con probabilidad cero para $t>1$.

Para dos copias independientes de Z, la probabilidad de coincidencia queda a lo sumo $K^{-2}(2+4K\sqrt{p\tau(R)})$. La entropía es al menos el negativo del logaritmo de esa probabilidad por concavidad. En particular, puesto que $\tau(R)=n^{o(1)}$,
$$
                H(Z)\ge 2\log K-
                  \tfrac12(2\log K+\log p)_+-o(\log n).              \tag{3}
$$
El error es uniforme en la cota de masa p, incluso cuando se usa una cota mayor que uno.

Para quitar la condición sobre p, escribir $B=-\log\Pr[A=a]$ en el resultado observado $A=a$, y $J=\lfloor B/\log 2\rfloor$. Hay $O(1+\log n)$ clases porque las masas positivas son al menos $1/M$. Dada una clase $J=j$ de probabilidad $P_j>0$, se aplica (3) con $p=2^{-j}/P_j$, pues I sigue siendo independiente y uniforme. Como $H(J)=O(\log\log n)$ para n grande se obtiene
$$
 H(Z)\ge H(Z\mid J)\ge 2\log K-
                 \tfrac12\mathbb E(2\log K-B)_+-o(\log n).
$$
Se usó $B-j\log 2<\log 2$ y $\mathbb E[-\log P_J]=H(J)$. Finalmente
$$
           \mathbb E(B-2\log K)_+\le \log(R/K^2)+1=o(\log n),
$$
pues $\Pr(B>\log R+t)\le e^{-t}$ para $t\ge0$ por la cantidad de residuos. Usando $\mathbb E B=H(A)$ resulta (2). ∎

## Cómo interviene una obstrucción a Hall

Volver a la cadena y tomar R como el primer producto que llega a $2K^2$. De ser necesario se prolonga con doses, y el exceso en el logaritmo es $o(\log n)$. Los pasos son coprimos con R porque son primos superiores a $n/2$ y sus factores se comparan con factores de R uniformemente $n^{o(1)}$.

Al prolongar la cadena hasta un producto al menos n, el residuo del paso ya lo identifica. Aplicar [(2) de bloques](bloques.md#pérdida-de-entropía-por-bloque) con bloques que se cierran al alcanzar $\sqrt K$. Hay sólo $O_\epsilon(1)$ bloques y cada término cuesta $o(\log n)$. Resulta
$$
        H(q\mid X,I)=o(\log n).
$$
Ahora $H(X)\le\log M$ por la hipótesis de unión pequeña y $H(X\mid I)=\log M-H(q\mid X,I)$. Por tanto la información mutua $\mathcal I(X;I)$ es $o(\log n)$. Puesto que Z queda determinado por el par $A,I$ usando la cadena,
$$
 H(Z)=H(Z\mid I)+\mathcal I(Z;I)
        \le H(A)+\mathcal I(X;I)\le H(A)+o(\log n).
$$
Combinando con (2) se tiene $H(A)\ge 2\log K-o(\log n)=\log R-o(\log n)$ y lo mismo para Z. Al pasar a un divisor $R'$ la entropía baja a lo sumo $\log(R/R')$, por el número de residuos que pueden tener la misma reducción. Esto da (1) para todos los productos anteriores y sus divisores. ∎

Para inicios arbitrarios el mismo razonamiento, sin la última deducción por la cadena, deja la condición necesaria
$$
 \tfrac12(2\log K-H(A))\le
      H(b_q\bmod R\mid A)+H(q\mid X,I)+o(\log n)
$$
siempre que $2K\le L$, $|U_L|\le M$ y R satisfaga las condiciones de (2). No se ha probado que esos dos costes deban ser pequeños.
