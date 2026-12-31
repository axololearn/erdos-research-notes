# Momentos unilaterales con residuos fijados o con paso arbitrario

31 diciembre UTC. Se desarrolla [precio](precio.md), siguiendo la [transferencia de momentos de DotCSV §§3–5](https://erdosproblemaday.com/submission/5y8ej9). El centro de cada bloque será una cota superior obtenida de las clases fijadas. Para evitar expansión alrededor de un centro variable se usan momentos **sin centrar** de orden mayor en los bloques alejados de ambos extremos.

## 1. Enunciado

Sea $Y\ge3$, $k\ge2$ entero, $c=e^{-\gamma}$. En el modelo de [precio](precio.md) con P fijado y los otros residuos uniformes independientes, definir
$$
    g_Y(P)=c\log\log Y+(2-c)\sum_{\substack{p\in P\\p\le Y}}\frac1p.
$$
Se cumple con constante absoluta
$$
 \left\|\left(M_Y-g_Y(P)-(2-c)\log\log(2k)\right)_+\right\|_k\ll1.   \tag{1}
$$
Para n uniforme en $n_0+Qj,\ 1\le j\le H$, $Q\ge1,\ H\ge3$, con $P=\{p:p\mid Q\}$, se cumple
$$
 \left\|\left(M_Y(n)-g_Y(P)-(2-c)
       \left(\log\log(2k)+\log^+\frac{k\log Y}{\log H}\right)
          \right)_+\right\|_k\ll1,                                \tag{2}
$$
usando $\log^+t=\max(0,\log t)$. La convención es truncar en Y aunque n sea mayor, menor o negativo. Siempre se usan las clases de ese mismo n. Para $Q=1$ y H del orden de Y la estimación tiene los mismos exponentes que la de DotCSV.


## 2. Condicionar al principio de un bloque

Sea $v\ge C\log(2k)$ con C grande, $J=(e^{v/2},e^v]$, $B=\sum_{d\in J}I_d/d$ con los indicadores de precio §4. Se tiene $B\ll1$ para toda lista de clases por (5) de precio con todos los primos fijados. En el modelo de (1), poner $w=(2k)^4 e^{\sqrt v}$ y condicionar a todos los residuos hasta w, quedando fijado el conjunto $P'=P\cup[2,w]$ de primos. Si $U_P$ denota U de precio §3, la esperanza condicional está acotada por
$$
          a_v=c\int_{v/2}^v U_P(s)\frac{ds}s
                    +C_0\left(\frac1{\sqrt v}+\frac{\log(2k)}v\right)       \tag{3}
$$
para una constante absoluta $C_0$ suficientemente grande.

En efecto, con $U_{P'}$ se obtiene el primer término más $O(\log v/v)$ por (5) de precio y sumación parcial, descartando la contribución negativa del extremo izquierdo y pagando $O(1/v)$ por el derecho. Al añadir cada primo $p\le w$ que falte a P, el aumento de $\log U_P(s)$ es
$$
                        \ll\frac{\log p+\log v}{pv}
                         \qquad(v/2\le s\le v).
$$
Para verlo se usa la fórmula del multiplicador de precio §3 con E formado por los primos ya fijados hasta $e^s$, **incluso los mayores que p**, y (2) de precio con parámetro de corte $a=s$ y extremos $s/2-\log p,\ s/2$.

El corte en (2) de precio puede ser real con idéntica prueba por Mertens. El extremo inferior supera $s/4$ para C grande. La suma de las cotas de los aumentos es $\ll(\log w+(\log v)^2)/v$ y ambas U están acotadas por una constante. Esto prueba (3).

Para los residuos restantes, cambiar la clase de un p sólo puede modificar B en $O(v/p)$, por la suma de recíprocos en dos progresiones con $d\ge p$, como en DotCSV. La suma de los cuadrados de estas cotas es $O(v^2/w)$. Por la desigualdad de diferencias acotadas, al integrar la cota gaussiana, la norma de orden r del error respecto a la esperanza condicional es $\ll v\sqrt{r/w}$. Así, sin condicionar,
$$
             \|B\|_r\le a_v + O(e^{-\sqrt v/4})
              \quad (k\le r\le k e^{\sqrt v/4}).                       \tag{4}
$$

## 3. Transferencia a la progresión

Sea A la constante de [DotCSV (6)](https://erdosproblemaday.com/submission/5y8ej9) y exigir en (2) que $v\le\log H/(Ak)$ al aplicar el argumento del bloque. Usar el entero
$$
             r=\left\lfloor\min(k e^{\sqrt v/4},\log H/(Av))\right\rfloor ,
$$
omitiendo el segundo límite en el modelo independiente. Al expandir $B^r$, cada r-tupla de distancias incompatible con las clases de Q desaparece en ambos modelos. Las restantes prohíben a lo sumo r clases por primo hasta $e^v$ en la variable j, exactamente tantas como en el modelo donde se fijan sólo los primos de Q, por invertibilidad del cambio afín fuera de Q.

La comparación relativa de DotCSV y los coeficientes no negativos dan en el modelo de progresión la cota (4) más $O(1/r)$ tras extraer raíz. La comparación admite $P=0$ en su notación de producto, pues entonces alguna obstrucción es exacta.

En cualquiera de los casos, de $\|B\|_r\le b$ se deduce
$\|(B-b)_+\|_k\le b k/r$. Basta usar $(x-1)_+\le(k/r)x^{r/k}$ para $x\ge0$, por convexidad, y tratar $b=0$ directamente. Como $a_v\ll1$, en los dos modelos se tiene
$$
                 \|(B-a_v)_+\|_k\ll e^{-\sqrt v/4}
                         +Akv/\log H,                            \tag{5}
$$
con el último sumando sólo en progresiones.

## 4. Conclusión

Partir la suma de $I_d/d$ en bloques con $v=\log Y,(\log Y)/2,\ldots$ y $v\ge2$, dejando una porción inicial de coste absoluto. La suma de los segundos términos de (3) en los bloques válidos es acotada, y lo mismo vale para los errores de (5) al sumar las series geométricas y usar la cota en v. Aplicar Minkowski.

Los bloques demasiado pequeños cuestan a lo sumo dos veces su longitud en $\log v$, más un error total acotado, usando todos los primos fijados en (5) de precio. Lo mismo sucede en los demasiado grandes, si los hay. Su longitud total en $\log v$ no supera
$$
              \log\log(2k)+\log^+\frac{k\log Y}{\log H}+O(1),
$$
omitiendo el segundo término en (1). Aquí se incluyen los bloques que se salen parcialmente por las fronteras.

Como $U_P\ge1$, ya se paga c veces esa longitud en $c\int_1^{\log Y}U_P(s)\,ds/s$ y sólo se añade $2-c$ veces la longitud. El resto queda incluido precisamente por el primer término de (3). Aplicar (4) de precio a la integral total y su §4 para el paso al máximo. Esto demuestra los dos enunciados.

En particular, en cualquier progresión como en (2) con $\sum_{p\mid Q}1/p\le K$ fijo y
$$
                   H\ge\exp((\log Y)^{1/(2-c)}),
$$
se tiene
$$
 \Pr\big\{M_Y(n)>\log\log Y+t\big\}\ll_K
                         \exp(-b_K e^{t/(2-c)}/t),\quad t\ge1 .
$$
Basta usar $k$ entero de orden $\epsilon_K e^{t/(2-c)}/t$ con constante pequeña para que el umbral deje más del doble del coste absoluto en (2), y después Markov. Cuando esto da $k<2$ se ajusta la constante exterior. La progresión puede estar muy alejada del origen. Esta conclusión aún admite puntos excepcionales.
