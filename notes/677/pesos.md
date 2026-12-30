# Altura efectiva directa mediante diferencias de logaritmos

30 de diciembre de 2026 UTC. Con las letras de [la cota general](criticos.md) presentamos una deducción diferente, sin construir un polinomio de Belyi. Se usa la condición de que sean iguales los mcm y no sólo la ecuación de la curva. Para k impar, o para $k+1$ cuadrado impar, siempre con $k\ge5$, toda igualdad de [677](frontera.md) exige
$$
              n<\max\big\{ k^{2^{22} k^5},\,3^{H(\eta)}\big\},
              \qquad \eta=1/(2^{k+3} k).                         \tag{1}
$$
H es el umbral del [enunciado de abc efectivo](https://math.mit.edu/~drew/abc/logs/EffectiveABC.lean) usado en críticos §1. Sigue siendo enorme. El interés de (1) es no tener parámetros auxiliares dependientes del cociente ni de coeficientes de un recubrimiento.

## 1. Un criterio por multiplicidades de pesos

Supondremos $X=\log_k n\ge 2^{22}k^5$. Entonces $m+k\le n^2$, pues $P_k(m)\le L_k P_k(n)\le k^k(n+k)^k$. Tomaremos enteros $w_1,\dots,w_k$ con $\sum|w_i|\le 2^{k-1}$ y
$$
    h(x)=\sum_{i=1}^k w_i\log(x+i)
$$
estrictamente creciente, negativo y con $|h(n)|\le 2k! / n^r$ para cierto $r\ge2$. Sea $S=\{(i,j):w_i=w_j\}$ y $s=|S|$. Bastará comprobar
$$
                         s>k(k-r).                               \tag{2}
$$
Escribir $\exp(h(m)-h(n))=A/B$ en enteros coprimos positivos. Se tiene $A>B$,
$$
       \log A\le 2^k\log n,\qquad
       1\le A-B\le A(h(m)-h(n))\le 2k!\,A/n^r.                  \tag{3}
$$
La primera cota resulta tomando el numerador antes de reducir y la segunda de $1-e^{-t}\le t$ para $t>0$.

Por [la rejilla de excesos](frontera.md), todo primo $p>k$ del numerador o denominador reducido proviene de una única celda $(i,j)$. Su orden en el cociente es $(w_j-w_i)$ por su orden en el mcm. Por tanto
$$
 \operatorname{rad}(AB)\le L_k\prod_{(i,j)\notin S} u_{ij}
    =M(n,k)\Big/\prod_{(i,j)\in S}u_{ij}.
$$
Aquí se han pagado todos los primos pequeños aunque se cancelasen. Por [la cota de energía](energia.md) y Cauchy,
$$
       \sum_{(i,j)\in S}\log_k u_{ij}\ge s X/k-64k\sqrt{s X}.
$$
Usando $M(n,k)\le(2n)^k$ y (3),
$$
 \log_k \operatorname{rad}(AB(A-B))
     \le \log_k A +(k-r-s/k)X+64k^2\sqrt X+3k
     \le \log_k A-X/(2k).
$$
La última desigualdad se sigue de (2), la integridad y el umbral de X. Si $\log A\ge H(\eta)$, aplicar abc a $B+(A-B)=A$. Se necesitaría $\eta \log_k A>X/(2k)$, imposible por (3). Si $\log A<H(\eta)$ entonces $n\le A$ por (3) y el tamaño inicial, de donde (1).

## 2. Dos familias de filas

Para r par positivo tomar
$$
   h_r(x)=\sum_{i=0}^r(-1)^i\binom ri\log(x+1+i)
          =-(r-1)!\int_{[0,1]^r}
                     (x+1+t_1+\dots+t_r)^{-r}\,dt_1\dots dt_r .
$$
Es la diferencia de orden r por integración repetida. Cada una de estas funciones es negativa y estrictamente creciente.

* Si k es impar tomar $r=k-1$, $h=h_r$. Por la simetría de los pesos se tienen $s\ge2k-1>k$.
* Si $k+1=l^2$ con l impar, $l\ge3$, tomar $r=k-2$, $h(x)=h_r(x)+h_r(x+1)$. Por Pascal
$$
 w_i=(-1)^{i-1}\binom{k-1}{i-1}\frac{k+1-2i}{k-1}.
$$
Estos pesos son simétricos, así que $s\ge 2k$. Hay otra coincidencia entre $i=(k-1-l)/2$ e $i+2$, posiciones distintas de la mitad izquierda. En efecto poniendo $d=k+1-2i$ la igualdad es
$$
 (d-4)(k-i)(k-i-1)=d\,i(i+1).
$$
La diferencia de los miembros es $(k-1)((d-2)^2-k-1)$, nula por elección de i. Esto da (2).

En ambos casos se cumplen las cotas de norma y tamaño por el binomio y la integral. Para k par sin repeticiones adicionales, la sola simetría del segundo caso da exactamente el umbral de (2) y falta una ganancia estricta. Para esas longitudes sigue disponible [el argumento por valores críticos](criticos.md).
