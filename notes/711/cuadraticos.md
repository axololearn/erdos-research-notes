# Constante óptima del mecanismo de inicios cuadráticos en intervalos densos de pasos

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 711](fuentes.md). [Lectura adversarial independiente de IA](../review-711-8.md) sin objeción invalidante. Sin revisión humana ni formalización. El objetivo aquí es el mecanismo que da la cota inferior de [Chen y Korsky, teorema 1.3 y sección 5](https://arxiv.org/pdf/2607.26450v2#page=6), a partir de las imágenes cuadráticas de Green y Ruzsa. Se permite un polinomio cuadrático común de coeficiente principal invertible, módulo arbitrario, sin exigir que el módulo sea libre de cuadrados, y se permite que las capas de índices distintos se solapen.

## Modelo y resultado

Sea $\Lambda(n)=\log n/\log\log n$, con logaritmos naturales. Sea $\mathcal D$ un conjunto no vacío de M pasos enteros en $(n/2,n]$, todos en algún intervalo de D enteros consecutivos, $1\le D\le n$. No se exige primalidad. Fijar un entero $1\le Q\le n/2$ y coeficientes enteros $u,v,w$ con $\gcd(u,Q)=1$, todos ellos posiblemente dependientes de n. Para $q\in\mathcal D$ y un índice i definir
$$
   b_q=(u q^2+v q+w)\bmod Q\quad\text{en }[0,Q),\qquad
   X_i(q)=b_q+i q .
$$
Así $b_q$ es también el primer elemento no negativo de una clase módulo q. Escribir $U_L=\{X_i(q):q\in\mathcal D,\ 0\le i<L\}$.

**Teorema.** Bajo la hipótesis de densidad
$$
                          D/M=\exp(o(\Lambda(n))),
$$
si $|U_L|\le M$ entonces
$$
                 \log L\le\left(\frac{\log2}{2}+o(1)\right)\Lambda(n).
                                                                      \tag{1}
$$
En términos del intervalo de múltiplos, ningún fallo de Hall de esta forma puede persistir en una longitud mayor que $n\exp(((\log2)/2+o(1))\Lambda(n))$, puesto que los primeros L puntos por paso ya están en $[0,nL)$.

Para la optimalidad basta trabajar con n impares, evitando que un primo sea exactamente n/2, extremo que la construcción original admite y que aquí está excluido. [Chen y Korsky, ecuaciones (12) a (17)](https://arxiv.org/pdf/2607.26450v2#page=7) toman $u=1,v=w=0$, Q producto de primos impares pequeños y M pasos primos en una banda de D enteros con $M\ge D/(2\log n)$. Sus inicios son los residuos de los cuadrados y la unión de las primeras L capas tiene menos de M puntos. Para cada $\eta>0$ suficientemente pequeño y fijo obtienen $\log L=((1-\eta)(\log2)/2+o(1))\Lambda(n)$. Sus residuos no son cero y su ventana contiene exactamente esas capas. Esto alcanza el coeficiente de (1) en el sentido de constantes arbitrariamente cercanas por debajo. La prueba siguiente da la otra desigualdad en esta clase, sin presuponer que su construcción sea óptima para el problema general.

## Reducción a un segundo momento

Fijar $\gamma>0$ y trabajar con
$$
         K=\lfloor\exp(\gamma\Lambda(n))\rfloor,\qquad
         \mathcal I=\{\lceil K/2\rceil,\ldots,K-1\}.
$$
En particular $K=n^{o(1)}$ y toda potencia fija de $\log n$ es $K^{o(1)}$. Sea $m_i(x)$ el número de q con $X_i(q)=x$. Se probará
$$
          \sum_x\left(\sum_{i\in\mathcal I}m_i(x)\right)^2
              \le D\big(K+\tau(Q)\big)K^{o(1)},                       \tag{2}
$$
donde $\tau$ es el número de divisores positivos. Las pérdidas $K^{o(1)}$ son uniformes en los parámetros salvo $\gamma$ fijo.

En efecto, concediendo (2), si $L\ge K$ y $|U_L|\le M$, Cauchy da
$$
         M K^2\ll D(K+\tau(Q))K^{o(1)}.
$$
Se tiene $\log\tau(Q)\le(\log2+o(1))\Lambda(n)$ uniformemente en $Q\le n$. Para comprobarlo, los primos menores que $(\log n)/(\log\log n)^3$ cuestan $o(\Lambda(n))$ en el logaritmo del número de divisores aun contando todos los enteros bajo ese límite y cobrando $O(\log\log n)$ por cada uno. Los otros factores primos con multiplicidad son a lo sumo $(1+o(1))\Lambda(n)$ y se usa $a+1\le2^a$ en cada exponente a. Bajo la hipótesis de densidad, todo $\gamma>(\log2)/2$ lleva a contradicción. Esto prueba (1).

## Coincidencias dentro de una capa

Sean $q,r\in\mathcal D$ con $X_i(q)=X_i(r)$, $q>r$ y $h=q-r$. Necesariamente
$$
 h<Q/i,\qquad Q\mid h\,[u(2q-h)+v+i].
$$
Fijado h, la segunda condición limita q a lo sumo a dos clases módulo $Q/\gcd(h,Q)$, incluso para Q par. Así el número de q es a lo sumo $2(1+D\gcd(h,Q)/Q)$. Como también $h<D$, al sumar los términos constantes sólo se paga $O(D)$. Además
$$
       \sum_{1\le h<Q/i}\gcd(h,Q)
       \le\sum_{d\mid Q}d\left\lfloor Q/(i d)\right\rfloor
       \le Q\tau(Q)/i .
$$
Con ambos órdenes y las coincidencias idénticas sale
$$
              E_*=\sum_{i\in\mathcal I,x}m_i(x)^2
                    \ll D(K+\tau(Q)).                              \tag{3}
$$

Si $D\le n/(8K)$, dos índices de diferencia al menos dos no pueden dar el mismo valor. En efecto, para $i>j$ y $i-j\ge2$ se tiene $i q-j r=(i-j)q+j(q-r)>n-KD>Q$ para cada q,r. Por ello cada x aparece en a lo sumo dos capas y (2) se sigue de $2E_*$. Esto basta para las bandas estrechas, incluso si Q supera D. En lo que sigue se puede suponer $D>n/(8K)$.

## Coincidencias entre capas diferentes

Sean $i,j\in\mathcal I$, $i\ne j$. Una coincidencia exige
$$
     |i q-j r|<Q,\qquad
     u q^2+(v+i)q\equiv u r^2+(v+j)r\bmod Q .                         \tag{4}
$$
Tomar enteros $t_i,t_j$ que representen $(v+i)u^{-1},(v+j)u^{-1}$ módulo Q, respectivamente. Para $Q=1$ se toman ambos cero. Al completar cuadrados, se obtiene la condición necesaria
$$
     A B\equiv c_{ij}\bmod Q,\quad
     A=2q+t_i-2r-t_j,\quad B=2q+t_i+2r+t_j,\quad
     c_{ij}=t_i^2-t_j^2 .
$$
Escribir $g_{ij}=\gcd(c_{ij},Q)=\gcd((i-j)(2v+i+j),Q)$. La aplicación a A,B es inyectiva en los enteros para i,j fijos. En residuos módulo Q sus fibras tienen tamaño a lo sumo 16, pues con A,B fijados se conocen $4q$ y $4r$ módulo Q.

**Suma auxiliar.** Incluyendo o no el peso $\gcd(i,j)$ se tiene
$$
    \sum_{i\ne j\in\mathcal I} \gcd(i,j)\tau(g_{ij})
                   \le K^{1+o(1)}(K+\tau(Q)).                         \tag{5}
$$
En efecto $\tau(g_{ij})\le\tau(|i-j|)\tau(\gcd(2v+i+j,Q))$, por submultiplicatividad y la desigualdad de las valoraciones en cada primo. El primer factor es $K^{o(1)}$. Fijada $l=i+j$, la suma de $\gcd(i,j)=\gcd(i,l)$ cuesta a lo sumo $K\tau(l)=K^{1+o(1)}$. Finalmente
$$
      \sum_{1\le l\le2K}\tau(\gcd(2v+l,Q))
       \le\sum_{d\mid Q}(1+2K/d)
       \ll \tau(Q)+K\log(2Q).
$$
La cota incluye $2v+l=0$.

### Cuando $Q\le D/K$

Hay a lo sumo $Q\tau(g_{ij})$ parejas de residuos A,B. En efecto para $d=\gcd(A,Q)$ se requiere $d\mid g_{ij}$. Hay a lo sumo $Q/d$ opciones para A y d para B. En cada una de las a lo sumo $16Q\tau(g_{ij})$ parejas de clases de q,r, escribir $q=q_0+Q z,\ r=r_0+Q t$. Las cantidades $b_q,b_r$ quedan fijadas. La igualdad entera $X_i(q)=X_j(r)$ fija $i z-j t$ y hay a lo sumo $1+2D\gcd(i,j)/(Q K)$ parejas en los intervalos relevantes. Multiplicar y sumar por (5) da (2) junto con (3). Esta parte no tiene error de distribución modular.

### Cuando $Q>D/K$

Ahora $Q>n/(8K^2)=n^{1-o(1)}$. Puede haber un valor excepcional de $l=i+j$ con
$$
                         \gcd(2v+l,Q)>Q^{2/3}.
$$
No hay dos, porque para dos divisores de Q de ese tamaño su máximo común divisor sería mayor que $Q^{1/3}$ y dividiría la diferencia no nula de dos valores de l, de módulo a lo sumo $2K$. Para esa suma de índices, la desigualdad $2ab\le a^2+b^2$ acota la contribución total por $E_*$, ya que j queda determinado por i y recíprocamente.

En los demás casos $g_{ij}\le K Q^{2/3}$. El cuadrado de q y r de lado D se corta por la franja $|i q-j r|<Q$ de (4). Dividir el lado de q en intervalos de longitud a lo sumo $Q/K$. Cada uno exige un intervalo de r de longitud $O(Q/K)$ porque $i,j$ están entre $K/2$ y K. Se cubre la franja por $O(1+DK/Q)$ cajas cuyos dos lados son $O(Q/K)$. En A,B cada imagen queda dentro de una caja de lados $O(Q/K)$.

El lema de abajo da, por cada caja, a lo sumo
$$
        O\left(\tau(g_{ij})\frac{Q}{K^2}\right)
                   +O\left(\tau(g_{ij})Q^{3/4+o(1)}g_{ij}^{1/4}\right)
        \ll \tau(g_{ij})\frac{Q}{K^2}
$$
puntos, porque $3/4+(2/3)/4=11/12<1$ y $K=Q^{o(1)}$. Dado que $DK>n/8$ y $Q\le n/2$, en total se obtienen $O(D\tau(g_{ij})/K)$ coincidencias por pareja i,j no excepcional. La suma (5), aun sin necesitar el peso, prueba (2).

## Lema de conteo en cajas para la hipérbola modular

Para $Q=n^{1-o(1)}$, $K=\exp(O(\Lambda(n)))$ tendiendo a infinito y $g=\gcd(c,Q)\le KQ^{2/3}$, la cantidad de pares enteros A,B en dos intervalos de longitud $O(Q/K)$ que cumplen $AB\equiv c\bmod Q$ está acotada por
$$
      O\left(\tau(g)\left(Q/K^2+Q^{3/4+o(1)}g^{1/4}\right)\right).
$$
La prueba siguiente usa sólo un cuarto momento aditivo.

Fijar $d=\gcd(A,Q)$, divisor de g, y poner $N=Q/d$. Entonces $N\ge Q^{1/3}/K$ y $A=d z$ con z unidad módulo N. Se requiere
$$
              B\equiv c' z^{-1}\bmod N,\qquad c'=c/d .
$$
El intervalo de z tiene longitud $O(N/K)$. Si $d\ge K$, para cada z hay $O(1+d/K)$ opciones de B y se obtiene $O(Q/K^2)$ directamente. Para $d<K$ se puede partir el intervalo de B en $O(1)$ intervalos de longitud inferior a N. El de z tiene ya longitud inferior a N para n grande.

Escribir $e_N(t)=\exp(2\pi i t/N)$ y considerar las sumas
$$
      S(a,b)=\sum_{z\in(\mathbb Z/N)^\times} e_N(a z+b z^{-1}).
$$
La ortogonalidad aditiva da
$$
       \sum_{a,b\bmod N}|S(a,b)|^4\le 2N^4\tau(N)^2 .
$$
En efecto, al quitar el factor $N^2$ de ortogonalidad se cuentan cuaternas de unidades con $z_1+z_2=z_3+z_4=s$ y la misma igualdad para los inversos. Esto exige
$$
                N\mid s(z_1-z_3)(s-z_1-z_3).
$$
La aplicación de $s,z_1,z_3$ a los tres factores tiene fibras de tamaño a lo sumo dos incluso para N par, pues se recuperan $s,2z_1,2z_3$ y al elegir $z_1$ queda determinado $z_3$. Hay a lo sumo $N^2\tau(N)^2$ ternas de factores con producto cero módulo N. Distribuir cada potencia prima entre los tres factores de forma que cada uno sea divisible por la parte asignada. Hay $\prod_{p^a\parallel N}\binom{a+2}2\le\tau(N)^2$ repartos y cada uno cuesta $N^2$ ternas.

Si $d_0=\gcd(a,b,N)$, la acción por unidades $u:(a,b)\mapsto(ua,u^{-1}b)$ conserva la suma y su órbita tiene $\varphi(N/d_0)$ elementos. En efecto, el estabilizador son las unidades congruentes con uno módulo $N/d_0$ y la reducción de unidades a ese divisor es sobreyectiva por el teorema chino de los restos. Como $\varphi(m)\ge m/\tau(m)$,
$$
                     |S(a,b)|\le N^{3/4+o(1)}d_0^{1/4}.            \tag{6}
$$

Expandir los indicadores de los dos intervalos en residuos módulo N por Fourier aditivo. Para la frecuencia doble cero se obtiene a lo sumo el producto de sus cantidades de enteros dividido por N, que es $O(Q/K^2)$ por las longitudes $O(N/K)$ y $O(Q/K)$. Para frecuencias a,b cualesquiera la suma correspondiente es $S(a,bc')$ salvo signos, y
$$
             \gcd(a,bc',N)\le \gcd(c',N)\gcd(a,b,N)\le g\gcd(a,b,N).
$$
Para un intervalo I de longitud inferior a N los coeficientes normalizados
$$
            \widehat I(a)=N^{-1}\sum_{v\in I\cap\mathbb Z}e_N(-a v)
$$
tienen módulo a lo sumo uno en cero y $O(1/|a|_N)$ fuera de cero por la suma geométrica, donde $|a|_N$ es el módulo del representante de menor valor absoluto. Para cada divisor e de N la suma de sus módulos en frecuencias no nulas múltiplos de e es $O(\log(2N)/e)$. Por tanto para los dos intervalos I,J,
$$
  \sum_{(a,b)\ne(0,0)}
   |\widehat I(a)\widehat J(b)|\gcd(a,b,N)^{1/4}
       \ll \sum_{e\mid N}e^{1/4}\frac{\log^2(2N)}e=N^{o(1)} .
$$
Se incluyeron los ejes de frecuencias permitiendo que uno de los dos factores corresponda a cero. Aplicar (6) da un error $O(Q^{3/4+o(1)}g^{1/4})$ por d. Hay a lo sumo $\tau(g)$ posibles d, lo que prueba el lema. ∎

## Restricciones pendientes

La condición de densidad en una banda cubre el ejemplo de Chen y Korsky. En (2) se ha sobrecontado usando todos los enteros de la banda en vez de los pasos seleccionados. Esto no descarta que una subfamilia más dispersa tenga un segundo momento mayor por paso. Tampoco se ha tratado una familia de inicios sin una regla cuadrática común. La cuenta aditiva del último lema controla las colisiones entre capas distintas y no usa el método de caracteres multiplicativos de las notas de caminos.

## Control finito posterior a la revisión

El [ensayo exacto](../../experiments/711/cuadraticos.py) compara los conteos no ordenados de colisiones con las congruencias, límites por diferencia, levantamientos, separación de capas y el mayorante de una suma fija de índices. En 2160 casos con $Q=1,\ldots,60$, $K=8$ y tres regímenes de banda se contaron 166431 colisiones de una misma capa y 201885 entre capas distintas. Se verificaron además el límite de soluciones modulares para todos los residuos c y el cuarto momento por la energía aditiva de la gráfica de inversión para $Q=1,\ldots,120$. La suma de esas energías fue 1247804. Este ejercicio finito no comprueba las estimaciones asintóticas.

    python3 -I -B experiments/711/cuadraticos.py
