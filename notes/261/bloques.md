# Intercambios con signos y una potencia 123 en la densidad

30 de diciembre UTC. [Frontera](frontera.md). El punto de partida son los intercambios de Borwein y Loring. La [lectura independiente](../review-261-martingala.md) de [ramas](ramas.md) propuso incluir también intercambios con una omisión. Usando omisiones y términos de signo opuesto conseguimos
$$
         M_t\gg t^{123},                                                \tag{1}
$$
con $M_t$ como en ramas §5, máxima multiplicidad de una suma de subconjunto de los t primeros términos. Las constantes son asintóticas. Esta cuenta no exhibe un racional fijo con infinitas representaciones.

## 1. Una progresión por cada residuo alcanzado

Fijemos un entero positivo impar D y una escritura de $D-1$ en cifras redundantes
$$
      D-1=\sum_{j\ge0} e_j2^j,\quad e_j\in\{0,1,2\},
      \qquad S=\sum_{j\ge0} j e_j 2^j .
$$
Para cada entero m suficientemente grande con $2^{m+1}\equiv 2-S\bmod D$ poner
$$
                      n=(2^{m+1}-2+S)/D-m.
$$
Es positivo y para $u_i=i/2^i$ se tiene
$$
                     u_n=\sum_{i=1}^m (1-e_{m-i})u_{n+i}.            \tag{2}
$$
En efecto, tras multiplicar por $2^{n+m}$ el exceso de la suma completa sobre $u_n$ es $2^{m+1}-n-m-2$, y lo que se quita es $(n+m)(D-1)-S$. El coeficiente negativo de (2) equivale a trasladar el término al mismo lado que $u_n$. Ambos lados corresponden a conjuntos disjuntos no vacíos de posiciones.

Llamar $\rho_D$ a la proporción de m admitidos por alguna escritura, eligiendo sólo una si hay varias. Para D igual a uno, $\rho_1=1$. Para los demás D se cuenta en un periodo de las potencias de dos, pues las congruencias sólo dependen de m módulo el orden multiplicativo. Para una lista finita de D impares distintos todos los intervalos $[n,n+m]$ de este procedimiento son disjuntos al quitar un número acotado de iniciales. En efecto el logaritmo en base dos de ambos extremos es $m+1-\log_2 D+o(1)$, y las partes fraccionarias correspondientes a D distintos son distintas. Para un mismo D los centros en esa escala están separados al menos por uno. Hasta t caben entonces
$$
                        \left(\sum_D\rho_D\right)\log_2 t+O(1)
$$
bloques enteros. Escoger un lado de cada igualdad de manera independiente prueba $M_t\gg t^{\sum_D\rho_D}$.

## 2. Cálculo finito y consecuencias

[Programa exacto](../../experiments/261/bloques.py) y [salida](../../experiments/261/bloques.txt). Para el conjunto $F(a)$ de S alcanzados al escribir a, se tiene $F(0)=\{0\}$ y
$$
     F(a)=\bigcup_{\substack{e\in\{0,1,2\},\ e\le a\\
             e\equiv a\bmod2}}\left(2F((a-e)/2)+(a-e)\right)\quad(a>0).
$$
Aquí se duplican valores individualmente y se añade el coste del cambio de posición de todas las cifras excepto la inicial. Para cada D impar desde 3 hasta 4095 contar las potencias de dos que caen en $2-F(D-1)$ módulo D, desde $2^1$ hasta el primer retorno a uno inclusive. Sumando esas fracciones y la unidad de D igual a uno se supera 123. Esto prueba (1).

Tomar $t=\lfloor(\log_2 H)/3\rfloor$ en [ramas (5)](ramas.md). El segundo sumando sigue siendo $O(\exp(-cH^{1/3}))$ para alguna constante positiva c. Así la proporción de clases de elección del §1 de esa nota es $O((2q+1)/(\log H)^{123})$. Y el número de K hasta X que son índices finales de alguna suma de al menos dos términos para algún $n/2^n$ es
$$
                      O\bigl(X/(\log\log X)^{123}\bigr).
$$

## 3. Divergencia por acarreos

La suma de densidades sobre impares **diverge**. Para
$$
       k=1+3\sum_{i=0}^a u_i64^i,\qquad u_i\in\{0,4,6,12,14\},\quad u_a>0,
       \qquad r=(k-1)/6,\qquad D=(2^k+1)/3
$$
se tiene $k\equiv1\bmod 6$ y $r\ge 2\cdot64^a>a$. La escritura binaria de $D-1=(2^k-2)/3$ tiene cifras $b_j=1$ en los índices impares de 1 a $k-2$ y cero en los demás. Su momento es
$$
 S_0=\sum_j j b_j2^j=((3k-8)2^k+10)/9
$$
por inducción de dos en dos desde $k=1$.

Para una palabra finita de acarreos $c_j\in\{0,1\}$ con $c_0=0$, tomar
$$
         e_j=b_j-c_j+2c_{j+1},\qquad C=\sum c_j2^j.
$$
Si las cifras e están entre cero y dos, representan otra vez $D-1$ y el nuevo momento es $S=S_0-C$, por cambio de índice. En nuestro rango valen todas las palabras que constan de r bloques de seis bits, cada uno de valor 0, 2, 8, 10 o 14, opcionalmente aumentado en 32, y ceros después. En efecto los unos de cada bloque ocupan las posiciones locales $\varnothing$, $\{1\}$, $\{3\}$, $\{1,3\}$ o $\{1,2,3\}$, con 5 optativo. Cada racha comienza y acaba en posición impar. En los ascensos de c se tiene $b_j=0$, en los descensos $b_j=1$, y donde no cambia no hay restricción.

Ahora
$$
     C_0=(D-k)/3 =14\sum_{i=0}^{r-1}64^i-\sum_{i=0}^{a}u_i64^i
$$
es de este tipo sin la opción 5, y
$$
             2-S_0+C_0=(3-k)D .
$$
En efecto $9(2-S_0)=3k-3D(3k-8)$. Tomar $C=C_0+2^{6i+5}$ para cada $0\le i<r$. Se obtiene
$$
               2-S\equiv 2^{6i+5}\pmod D .
$$
Como $2^{2k}\equiv1\bmod D$, basta que $m+1$ caiga en una de estas r clases distintas módulo $2k$. Así $\rho_D\ge r/(2k)\ge 1/13$ para todo k elegido. El ejemplo más pequeño es $k=13$, $D=2731$.

## 4. Cota uniforme

Poner $\gamma=\log_{64}5$. Hay $\gg (\log t)^\gamma$ enteros k del tipo anterior hasta $(\log_2 t)/8$, tomando todas las combinaciones hasta el mayor a con $1+42\sum_{i=0}^a64^i\le(\log_2 t)/8$. Para cada uno usar sólo m tales que
$$
              t^{1/2}\le 2^{m+1}/D\le t^{3/4}.
$$
La longitud del intervalo de m es $(\log_2 t)/4\ge2k$. Los periodos completos contenidos en la lista de enteros consecutivos cubren al menos la mitad de esta longitud salvo una unidad. En consecuencia se obtienen $\gg\log t$ bloques por k con constante absoluta.

Todos estos m son mayores que k, y $0\le S\le k(D-1)$. Los extremos de los intervalos del §1 quedan a distancia $O(\log t)$ de sus respectivos centros $2^{m+1}/D$. Para dos centros distintos, con $m\le m'$, la diferencia absoluta es
$$
          \frac{2^{m+1}}D\frac{|D'-2^{m'-m}D|}{D'}
          \ \ge\ t^{1/2-1/8}.
$$
La imparidad asegura que los centros no coinciden para dos pares distintos. Así todos los bloques son disjuntos y están dentro de los t primeros términos para t suficientemente grande. Con las mismas elecciones de t y H de [ramas §5](ramas.md) queda, para constantes positivas absolutas,
$$
\begin{aligned}
 M_t&\ge\exp(c(\log t)^{1+\gamma}),\\
 \mathbb P(Z_H>0)&\ll\exp(-c'(\log\log H)^{1+\gamma}).
\end{aligned}
$$
Al pasar a los posibles últimos índices hasta X se obtiene
$$
                 O\left(X\exp(-c''(\log\log\log X)^{1+\gamma})\right).
$$
La contribución de $K<\sqrt X$ y la de los periodos incompletos quedan absorbidas. Estas cotas reemplazan asintóticamente a todo exponente fijo en el §2, sin requerir su cálculo.

## 5. Exponente de Fibonacci

En §4 se puede tomar
$$
                  \gamma=\log_2\bigl((1+\sqrt5)/2\bigr).
$$
Para a grande usar todas las palabras en posiciones 0 a $6a-1$, con $c_0=0$ y cada racha de unos empezando y terminando en una posición impar. Si el entero representado es V, tomar
$$
               k=1+3\left(14\sum_{i=0}^a64^i-V\right).
$$
Se tiene $V<64^a$ par, $k\equiv1\bmod6$ y $k\asymp64^a$. De nuevo $C_0=(D-k)/3$, ahora formado por V, un bloque vacío y bloques de valor 14 en las posiciones de bloque $a+1,\ldots,r-1$. Sigue siendo una palabra de acarreos válida. Añadir el bit $6i+5$ para un índice $a+1\le i<r$ mantiene esa propiedad y prueba la misma congruencia del §3. Todavía quedan $\gg k$ clases admisibles módulo $2k$.

Para contar V, partir de la posición par cero en estado cero. Pasar de una posición par a la siguiente par admite la matriz de cuentas
$$
                 \begin{pmatrix}2&1\\1&1\end{pmatrix}
$$
en estados cero y uno. En efecto la transición hacia impar no puede descender y la siguiente no puede ascender. Se exige terminar en estado cero en la posición $6a$ (ya fuera de la palabra). El elemento superior izquierdo de la potencia $3a$ es $\gg ((3+\sqrt5)/2)^{3a}$ por diagonalización, con proyección no nula del primer vector sobre el vector propio dominante. Cada V da un k distinto. Al tomar el mayor a con $1+42\sum_{i=0}^a64^i\le(\log_2 t)/8$, esto da el nuevo exponente en §4.
