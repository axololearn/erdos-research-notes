# Desviaciones obligatorias a primos superiores a la cuarta raíz

30 de diciembre UTC. [Antecedentes](frontera.md). [Cinna Davis](https://itsdavis.com/solved-conjectures/docs/erdos-ruzsa-research/) excluye que todas las clases correspondientes a los primos superiores a $N^\theta$ se elijan con un centro común de altura $O(N)$ si $\theta<1/4$. Aquí se admite un rango adicional, sin restringir las clases por debajo del corte. Usaremos su estimación de distribución (3), que a su vez aplica [Granville y Shao, teorema 1.6](https://arxiv.org/pdf/1703.06865#page=7).

## 1. Enunciado

Fijar constantes $A,K>0$, $J\ge0$ y
$$
       0<\theta<\min\left(\frac12,
                      \frac1{4-4(e^\gamma-1)e^{-J}}\right).         \tag{1}
$$
Sea h un entero cualquiera con $|h|\le AN$. Elegir una clase $b_p$ para cada primo de una selección hasta N con $\sum 1/p\le K$. Denotar por Q los primos elegidos hasta $N^\theta$ con $b_p\not\equiv h\pmod p$. Suponer
$$
                              \sum_{p\in Q}1/p\le J .
$$
Entonces existe $\kappa>0$ sólo dependiente de los parámetros fijos tal que, si
$$
         \sum_{\substack{p>N^\theta\ \text{elegido}\\
                    b_p\not\equiv h\pmod p}}1/p\le\kappa,            \tag{2}
$$
quedan sin cubrir al menos $\kappa N$ posiciones de $[1,N]$ para todo N suficientemente grande.

En particular siempre se puede tomar $J=K$ y elegir $\theta>1/4$ admisible. En toda cobertura completa, simultáneamente para cada entero h en el rango indicado, el coste en (2) debe superar una constante fija positiva.

Para J suficientemente grande se puede usar en lugar de (1)
$$
                 0<\theta<\frac1{4-4e^{-J}+C e^{-1.46J}}              \tag{3}
$$
con C absoluta. En particular sirve $\theta=1/4+c e^{-K}$ si $J=K$ es suficientemente grande en función de la constante $0<c<1/4$.

## 2. Los enteros de prueba

Retirar primero los primos de (2). Elegir el lado más largo de $n>h$ y $n<h$ en $[1,N]$ y escribir $m=|n-h|$. Así m recorre un intervalo $(M,Y]$ con $Y-M\ge(N-1)/2$ e $Y\le(A+1)N$. En este intervalo las clases de los primos de Q son residuos no nulos y las restantes son cero. La traslación y la reflexión no modifican los costes.

Para un exponente fijo $0<d<1/2$ poner $D=N^d$ y elegir $\delta,\epsilon>0$ con $d<1/2-\delta$ y $\epsilon<\min(\delta,1/10)$. La función multiplicativa completa $\psi(m)$ vale uno si m es $N^{\epsilon/2}$-liso y evita todas las clases cero restantes, y cero en otro caso. Se usa exactamente la elección de [Davis, apartado de criba inferior](https://itsdavis.com/solved-conjectures/docs/erdos-ruzsa-research/), sin imponer $2\theta<d$ en esta etapa.

La suma de recíprocos de los primos excluidos hasta Y está acotada por $K+O_{A,\epsilon}(1)$ por Mertens. Por el [teorema 1 de Erdős y Ruzsa](https://combinatorica.hu/~p_erdos/1980-29.pdf) y (1) de Davis para las medias a escalas comparables se tiene
$$
                    Z=\sum_{M<m\le Y}\psi(m)\gg_{K,A,\epsilon}N .
$$
Si $M<Y/\log^2 Y$, basta en el extremo inferior la cota trivial.

Para $\mathcal D$ los productos libres de cuadrados de primos de Q se cumple
$$
 \sum_{j\in\mathcal D,\ j\le D}
      \max_{(b,j)=1}\left|
       \sum_{\substack{M<m\le Y\\ m\equiv b\bmod j}}\psi(m)
                 -\frac Zj\right|=o(N).
$$
En efecto aplicar (3) de Davis en $x=Y$ y en $x=M$ si $M\ge Y/\log^2 Y$. En ambos casos $N^{\epsilon/2}\le x^\epsilon$, los primos de Q hasta $\sqrt{\log x}$ tienen valor uno bajo $\psi$ y $D\le x^{1/2-\delta}$. En el caso de M pequeño su error se estima por $2M\prod_{p\in Q}(1+1/p)+D=o(N)$. Este paso usa el máximo de residuos reducidos para cada módulo. No hay que inmovilizar h ni las clases al variar N.

## 3. Aplicar la criba de sucesos

Usar la ley uniforme sobre los Z enteros de prueba y los sucesos de recibir las clases de los primos de Q. Cada intersección corresponde a una clase reducida por el teorema chino. La última suma dividida por Z es el control requerido en (1) de [sucesos](sucesos.md) con $X=N^\theta$, $a=e^{-J}$ y $u=d/\theta$.

Bajo (1) se puede elegir $d<1/2$ con
$$
                  u>\max(1,\,2-2(e^\gamma-1)a).
$$
Por (2) de sucesos la probabilidad de evitar todos los aciertos tiene límite inferior positivo, pues $V(Q)\ge e^{-2J}$ y f es positiva por encima de dos.

Bajo (3) para J fijo grande elegir $d<1/2$ con $u>2-2a+(C/2)a^{1.46}$. Se tiene $u>1.9999$ si J es suficientemente grande y, para C absoluta suficientemente grande, el miembro inferior de (3) de sucesos es estrictamente positivo por monotonía y $f'(2+)=e^\gamma$.

En ambos casos se obtienen al menos $3\kappa N$ supervivientes para algún $\kappa>0$ uniforme, según los parámetros fijados, por la cota de Z y por aplicación a toda sucesión de elecciones. Cada primo retirado al principio cubre a lo sumo $N/p+1\le2N/p$ posiciones. Por (2) quedan al menos $\kappa N$, como se quería. La argumentación sigue dejando abiertas las elecciones con coste significativo fuera de todo centro por encima del nuevo corte.
