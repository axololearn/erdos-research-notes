# El piso para razón 14/9

30 de diciembre UTC. [Búsquedas y frontera](retorno.md). El [lema L212](https://erdosproblems.ai/wiki/theory/number_theory/L212_bounded_ratio_dissociated_subset) da el piso para razón 4/3 y una pérdida constante para razón 2. Uso su partición por niveles y su cómputo de Kraft. Cambio la cuenta mediante un desplazamiento del déficit en cada escala según la posición del pivote.

## 1. Enunciado

Sea P un conjunto finito no vacío de reales positivos, con $d=d(P)$ el mayor cardinal de un subconjunto disociado. Suponer que en toda relación ternaria en P la suma de coeficientes es cero o tiene módulo al menos q, con q entero positivo. Si
$$
            \frac{\max P}{\min P} \le 1+\frac{5q}9,
   \qquad\text{entonces}\qquad |P|<2^d.                          \tag{1}
$$
Tomando q igual a uno resulta la pregunta del piso del 963 para todo conjunto finito de reales cuyos valores absolutos no nulos tienen razón a lo sumo $14/9$. En efecto, las cardinalidades antes y después de pasar a valores absolutos positivos verifican $n\le2|P|+1$, y el máximo disociado no cambia. En impares se admite q igual a dos.

## 2. El coste de los pivotes completos

Se puede reducir a enteros, conservando distinción, el orden, todas las relaciones y la desigualdad de razón por ser racional su extremo. En una base racional del espacio generado hay que aproximar las imágenes reales de los elementos de la base por racionales y limpiar los denominadores. Las desigualdades estrictas se conservan por continuidad y las igualdades racionales se conservan exactamente. Las imágenes disociadas tienen preimágenes disociadas y podemos evitar también las pocas igualdades ternarias inicialmente falsas.

Sean $A=\min P$, $L=\max P-A>0$, $x_a=(a-A)/L$. Para el singleton (1) es inmediato. En cada subconjunto U no vacío de P los niveles alcanzados desde $a\in U$ son las valoraciones $v_2(b-a)$ para $b\in U\setminus\{a\}$. Escribir $h_U(a)$ por su número. Son las profundidades del árbol que corta en la primera cifra binaria variable, pues en cada hijo las valoraciones aumentan estrictamente y el otro hijo proporciona justamente una valoración. Así
$$
                         \sum_{a\in U}2^{-h_U(a)}=1.
$$
Sea $R=\{a:h_P(a)\ge d\}$. Los pivotes fuera de R gastan cada uno al menos $2/2^d$ en la identidad precedente. Poner
$$
             N=2^d,\qquad \rho=|P|/N,\qquad m=|R|/N,
       \qquad m\ge\rho-1/2.
$$
Para $0<r<1$, sea $h_a(r)$ el número de niveles realizados con $|x_b-x_a|\le r$, y poner $g_a(r)=(d-h_a(r))_+$. Para cada $a\in R$ se tiene
$$
                 \int_0^1 g_a(r)\,dr\ge q(A/L+x_a).                \tag{2}
$$
La integral es la suma de los d menores costes, tomando por cada nivel la menor distancia a $x_a$. De ser inferior bastaría tomar a y los d correspondientes puntos. Restar a en la relación da $|\sum e|a<qa$, luego $\sum e=0$, y la valoración mínima única elimina toda relación no trivial.

## 3. Descontar por posición

Suponer $\rho\ge1$, así $m\ge1/2$. Fijar r y escribir $K=\lceil1/r\rceil$. Partir $[0,1]$ en K intervalos sucesivos de longitud r salvo el último, cerrado por la derecha. Poner $J_a=1_{x_a\ge r}$. Por Kraft en cada intervalo I no vacío,
$$
                \sum_{x_a\in I}2^{d-h_a(r)}\le N.
$$
Multiplicar por uno en el primer intervalo y por $1/2$ en los demás. Los pivotes fuera de R aportan por lo menos una unidad cada uno, incluso tras la reducción de peso. De aquí
$$
 \frac1{|R|}\sum_{a\in R}2^{d-h_a(r)-J_a}
        \le 1+\frac{K+1-2\rho}{2m}\le K.                         \tag{3}
$$
Para cada entero $j\ge1$ y todo entero z se tiene
$$
                      z_+\le j-1+2^{z-j} ,
$$
por $2^u\ge u+1$ para u entero, con uso de $j-1\ge0$ si z es negativo. Y $g_a-J_a\le(d-h_a(r)-J_a)_+$. Por tanto, con $j=\lfloor\log_2 K\rfloor$ y $f(K)=j-1+K/2^j$,
$$
       \frac1{|R|}\sum_{a\in R}(g_a(r)-J_a)\le f(K).
$$
Ya que $\int_0^1 J_a\,dr=x_a$, la media del lado izquierdo integrada es al menos $qA/L$ por (2).

## 4. Integración

El mayorante da
$$
    \frac{q A}{L}\le \sum_{K=2}^\infty\frac{f(K)}{K(K-1)}
                    <\frac95 .
$$
En efecto hasta $K=255$ la suma es menor que $7/4$, comprobable por fracciones. A partir de $K=256$ agrupar en intervalos $2^j\le K<2^{j+1}$. Se tiene $f(K)\le j+1$, y $\sum 1/(K(K-1))=1/(2^j-1)-1/(2^{j+1}-1)\le(3/5)2^{-j}$ para $j\ge8$. La cola queda acotada por $ (3/5)\sum_{j\ge8}(j+1)2^{-j}=6/128$. Esto contradice la hipótesis de (1).

~~~python
from fractions import Fraction as F
def f(k):
    j=k.bit_length()-1
    return j-1+F(k,2**j)
assert sum(f(k)/k/(k-1) for k in range(2,256)) < F(7,4)
~~~

## 5. Otras constantes

Sea $u>1/2$ racional y supongamos $\rho\ge u$. Sustituir la última cota en (3) por
$$
      W_u(K)=\max\left(\frac{K}{2u-1},\frac{K+1}{2u}\right).
$$
En efecto, si $K+1\ge2\rho$ se usa $m\ge\rho-1/2$, y en el caso contrario $m\le\rho$. En ambos casos se puede después bajar $\rho$ a u. Aplicando la misma recta con $j=\max(1,\lfloor\log_2 W\rfloor)$ queda
$$
       qA/L\le \sum_{K\ge2}
         \frac{j-1+2^{-j}W_u(K)}{K(K-1)}.
$$
Se usan tres filas de u y cotas **estrictas** de la serie.

| u | Cota |
|---|---|
| $1$ | $25/14$ |
| $13/8$ | $1$ |
| $15/16$ | $2$ |

La primera da la razón $39/25$ en vez de $14/9$ en (1) para q igual a uno. Para razón dos se obtiene $|P|<(13/8)2^{d(P)}$ y, en impares, $|P|<(15/16)2^{d(P)}$. En particular para P positivo de razón dos ya vale $d(P)\ge\lfloor\log_2 |P|\rfloor$, que todavía no alcanza el piso para conjuntos de reales de ambos signos.

El cálculo usa [escalones.py](../../experiments/963/escalones.py). En $2^i\le K<2^{i+1}$ con $i\ge12$ la masa de los pesos $1/(K(K-1))$ es a lo sumo $(51/100)2^{-i}$, por la diferencia de los dos recíprocos de §4. En las primeras dos filas $W\le K$ y el mayorante vale a lo sumo $i+1$, en la tercera $W\le2K$ y vale a lo sumo $i+2$. La primera fila y el umbral 4096 proceden de la [lectura de la primera versión](../review-963-descuento.md).
