# Una separación explícita en todos los órdenes

29 de diciembre de 2026 UTC. Segundo cambio. Esta nota usa el promedio de [radial §3](radial.md) y elige un polinomio distinto según el número de sumandos. El [teorema 4 de C. M. Hong](https://hexagonmath.org/pdf/2612.07887v1) ya prueba una separación positiva respecto de $H(2H-L)$ para todo orden fijo. Se da una dependencia explícita uniforme.

## 1. Resultado y normalización

Fijar $r\ge2$, $a=\lceil r/2\rceil$, $b=\lfloor r/2\rfloor$, $H=r!$, $L=a!b!$. Sea A una base asintótica de orden r de enteros no negativos y $R_j(n)$ el número de representaciones ordenadas de n como suma de j elementos de A, con repeticiones. Entonces
$$
 K:=\limsup_{N\to\infty}\frac1N\sum_{n\le N}R_r(n)^2
           > H(2H-L)+\frac{L^2}{17}.                               \tag{1}
$$
La cota de [radial](radial.md) es mejor para $r=3$. Esta nota no demuestra que K sea infinito.

Suponer $K/H\le2H-L+\delta$ con $\delta=L^2/(17H)$. Para $0<s\le1$ poner
$$
 x_j=(s/H)^{1/(2r)} e^{-sj/2}\quad (j\in A),\qquad
 X=\sum_{j\in A}x_j e^{ij\theta},\quad
 Z=\sum_{j\in A}(1/r-sj)x_j e^{ij\theta},\quad W=|X|^2 .
$$
Escribimos $M_k=\int W^k$ con medida angular de probabilidad, $A_s=M_1=\sum x_j^2$ y $M_0=1$. Por sumación de Abel, $M_r=(s/H)\sum R_r(n)^2e^{-sn}\le 2H-L+\delta+o(1)$. Los momentos de X y Z de orden $2r$ están acotados, para Z usando la comparación de coeficientes en el radio $s/2$ antes de aplicar Parseval como en [radial §1](radial.md). Todos los momentos mixtos de orden menor que $2r$ tienen integral $o(1)$ en el arco $I=\{|\theta|\le\sqrt s\}$. Poner $J=I^c$.

Como $A_s=O(1)$, el peso con masas $s e^{-sn}$ de los enteros con alguna representación con repetición es $O(s^{1/r})$, contando las dos posiciones iguales y usando $\sum_{j\in A}e^{-sj}=O(s^{-1/r})$. Incluso con un multiplicador polinómico fijo en $sn$ tiende a cero, por comparación con $s/2$. Así $R_r(n)\ge H$ salvo una masa despreciable y $A_s^r=(s/H)\sum R_r(n)e^{-sn}\ge1-o(1)$. Como en [radial §2](radial.md), mediante las series de prueba de coeficientes $\sqrt s\,g(sn)e^{-sn/2}$ para $g=1$ y $g(y)=(1-y)/r$,
$$
 \int_I W^r\ge H-o(1),\qquad
 \int_I W^{r-1}|Z|^2\ge H/r^2-o(1).                                \tag{2}
$$
En efecto la primera serie prueba $X^r$ y la segunda $X^{r-1}Z$. Los coeficientes de esta última potencia con una derivada son los de $X^r$ multiplicados por $g(sn)$ por promedio en las r posiciones. El producto interior con su serie de prueba es al menos $\sqrt H\int_0^\infty e^{-y}g(y)^2\,dy-o(1)$, mientras que la norma dos al cuadrado de la prueba tiende a esa integral y su parte en J tiende a cero. Las dos integrales de prueba son 1 y $1/r^2$.

## 2. Separar coincidencias entre las dos tuplas

Para $0\le j\le k\le r$ poner
$$
                 C_{k,j}=\binom kj^2(k-j)! .
$$
Es el número de emparejamientos parciales entre dos listas de k posiciones, dejando j libres a cada lado. Sea $z_j$ la parte de $M_j$ formada por dos j-tuplas de igual suma sin ningún valor común entre ellas, con los pesos producto de sus $2j$ entradas $x_i$. Tomar $z_0=1$. Se permiten repeticiones internas. Tenemos
$$
 M_k=\sum_{j\le k} C_{k,j} A_s^{k-j} z_j+o(1).
$$
En efecto, marcar todas las coincidencias emparejadas, con las posiciones libres sin valores comunes entre listas. Cada pareja de tuplas aparece al menos una vez, pues se puede emparejar la intersección de los dos multiconjuntos. La marca sólo puede ser ambigua si una entrada emparejada coincide con otra emparejada o con una libre. Para cada emparejamiento y cada elección libre, las etiquetas emparejadas se suman independientemente con pesos $x_i^2$ de masa $A_s=O(1)$ y máximo $o(1)$. Por unión sobre los pares de posiciones, el coste de ambigüedad es $o(1)$ al sumar luego las libres de coste $z_j=O(1)$.

Poner
$$
 u_j=\sum_{t\le j} C_{j,t}(A_s-1)_+^{j-t} z_t .
$$
Entonces $u_0=1$, $u_j\ge0$ y
$$
                   M_k=\sum_{j\le k} C_{k,j}u_j+o(1).                \tag{3}
$$
Se usa $A_s=1+(A_s-1)_++o(1)$ y $C_{k,j}C_{j,t}=C_{k,t}\binom{k-t}{j-t}$.

## 3. Dos polinomios de prueba

Definir $p_l=\binom al\binom bl l!$ y
$$
 U=\sum_{l=0}^b(-1)^l p_l X^{a-l}\overline X^{b-l},\qquad
 V=X^{a-1}\overline X^{b-1}|Z|^2.
$$
U es el polinomio de Wick complejo con varianza normalizada a uno. Probamos
$$
 \int |U|^2\le M_r-H+L+o(1),                                      \tag{4}
$$
y, usando los promedios logarítmicos $[\,\cdot\,]$ de [radial §3](radial.md),
$$
 \left[\int U\overline V\right]\le\frac{[M_r]-H}{r^2}+o(1).         \tag{5}
$$

En (4), por (3), el coeficiente de $u_j$ en el desarrollo es
$$
      \sum_{l,l'}(-1)^{l+l'}p_l p_{l'} C_{r-l-l',j},
$$
tomando coeficientes nulos si no hay suficientes posiciones. Por inclusión-exclusión cuenta emparejamientos de $r-j$ aristas entre dos lados de tamaño r con dos rectángulos prohibidos disjuntos en filas y columnas, de tamaños $a\times b$ y $b\times a$. En cada rectángulo se seleccionan respectivamente l y $l'$ aristas disjuntas, con $p_l p_{l'}$ elecciones. Queda libre para completar el resto un tablero cuadrado de lado $r-l-l'$. Este número es a lo sumo $C_{r,j}$ para todo j y para $j=0$ es $a!b!$ por los dos bloques permitidos. Se sigue (4) al comparar con (3) y usar $u_0=1$.

Para (5) usamos para $1\le k\le r$ la identidad
$$
              \left[\int W^{k-1}|Z|^2\right]=\frac{[M_k]}{rk}+o(1).
$$
Es [radial (4)](radial.md) con $\gamma=k/r$, $a_n=H^{-k/r}R_k(n)^2$ y polinomio $(1/r-y/k)^2$ de media $1/(rk)$ para la ley gamma de parámetro $k/r$. Como antes la hipótesis de crecimiento de las sumas se sigue de $M_k=O(1)$. Ahora $U\overline V$ es real y los términos son $(-1)^lp_l W^{r-l-1}|Z|^2$. Tras multiplicar la media por $r^2$, el coeficiente de $[u_j]$ es
$$
               \sum_l(-1)^l p_l \frac{r}{r-l} C_{r-l,j}.
$$
Para $j=0$ se anula. En efecto equivale a $r a!\sum_l(-1)^l\binom bl (r-l-1)!/(a-l)!$, la diferencia de orden b de un polinomio de grado $b-1$. Para $j\ge1$ dividir por $C_{r,j}$. Si $(v)_l=v(v-1)\cdots(v-l+1)$, la razón es
$$
            \sum_{l\le\min(b,r-j)}(-1)^l p_l
                \frac{(r-j)_l}{(r)_l(r-1)_l}.
$$
Es la probabilidad de evitar un rectángulo de $a\times b$ en un emparejamiento uniforme de $r-j$ aristas de un tablero de $r\times(r-1)$. Hay espacio porque $r-j\le r-1$, y cualesquiera l aristas prefijadas sin extremos comunes están presentes con probabilidad $(r-j)_l/((r)_l(r-1)_l)$. Así el coeficiente no excede $C_{r,j}$ y se obtiene (5).

## 4. La norma de V

Se tiene
$$
                         \left[\int |V|^2\right]\le 9[M_r]/r^4+o(1).
$$
En efecto $|V|^2=|X^{r-2}Z^2|^2$. A cada r-tupla de suma $n>0$ le corresponde tras promediar las dos posiciones de Z el multiplicador
$$
 r^{-2}(1-2y+\beta y^2),\qquad y=sn,\qquad
 \beta=\frac{2r}{(r-1)n^2}\sum_{i<j} n_i n_j\in[0,1].
$$
La cota usa $\sum n_i^2\ge n^2/r$. En suma cero tomar $\beta=0$. Aplicar [radial (4)](radial.md) a parejas de tuplas de suma común, con $\gamma=1$ y pesos $1/H$. El producto de dos polinomios $1-2y+\beta y^2$ tiene integral contra $e^{-y}$ a lo sumo 9 por Cauchy, pues la norma al cuadrado individual es convexa en $\beta$ y sus valores extremos son 5 y 9. Esto demuestra la cota.

## 5. Proyección fuera del arco y conclusión

Por (2) y (4), el primer término de U tiene módulo al cuadrado $W^r$ y los otros sólo afectan órdenes menores en I. En particular
$$
 \int_J |U|^2\le\delta+o(1),\qquad \int_I W^r\le H+\delta+o(1).
$$
En $U\overline V$ el primer término es $W^{r-1}|Z|^2$ y de nuevo los demás en I son despreciables. Por (2) y (5),
$$
              \left[\int_J U\overline V\right]\le -(L-\delta)/r^2+o(1).
$$
Por Cauchy en I se tiene $\int_I |V|^2\ge H^2/((H+\delta)r^4)-o(1)$, usando como otro factor $X^a\overline X^b$. Aplicamos por último Cauchy en la medida producto restringida a J. Al dejar crecer el extremo del promedio se obtiene
$$
          (L-\delta)^2\le\delta\left(9(2H-L+\delta)-\frac{H^2}{H+\delta}\right).
$$
Como $H^2/(H+\delta)\ge H-\delta$, resulta
$$
                 L^2\le\delta(17H-7L+9\delta)<17H\delta=L^2,
$$
contradicción. La desigualdad estricta usa $0<L\le H$ y $\delta=L^2/(17H)$.
