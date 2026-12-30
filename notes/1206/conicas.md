# Una sola selección de densidad positiva para cocientes pequeños

30 de diciembre de 2026. [Fuentes](frontera.md).

## 1. Resultado parcial

Hay un conjunto A de enteros positivos de densidad inferior positiva con la siguiente propiedad. Si $a<b<c<d$ están en A y $a^3+d^3=b^3+c^3$, escribir $H=d/\gcd(a,b,c,d)$. Los tres cocientes
$$
           \frac{d-c}{b-a},\qquad\frac{d-b}{c-a},\qquad\frac{d+a}{b+c}
$$
tienen denominadores reducidos mayores que $(\log H)^\eta$, con $\eta=10^{-6}$. Los tres son positivos y menores que uno, porque $d-c<b-a$ al comparar los incrementos de la función cúbica.

Se trabaja con **todos** los múltiplos de las soluciones primitivas, sin cota de altura para el múltiplo. Esto aún deja fuera del método las cónicas de mayor altura de parámetro.

## 2. Cuatro formas cuadráticas por parámetro

Fijar un cociente reducido $s/t$, $1\le s<t\le R$. En cada caso se agrupan las cuatro raíces primitivas con signos, escribiendo las dos sumas como $sx,tx$ y las dos diferencias correspondientes como y,z. La igualdad de las dos sumas de cubos se escribe
$$
         Q(x,y,z)=(t^3-s^3)x^2-3sy^2+3tz^2=0,
$$
y las cuatro raíces con signos son proporcionales a
$$
                     sx\pm y,\qquad tx\pm z.                     \tag{1}
$$
Es la descomposición de Sofos y Koch. No importan los signos en las cuentas de divisibilidad.

Si la cónica tiene punto racional hay un cero entero primitivo P de norma máxima $M\ll R^3$ por la cota clásica de Cassels. Para verlo tomar P de norma mínima M y suponer $M\ge4$. Aproximar simultáneamente las dos coordenadas de $P/M$ distintas de una de módulo uno, por palomar con $\lfloor\sqrt{M-1}\rfloor$ partes por eje. Hay $1\le k<M$ y un punto entero $Y=kP/M+E$ con $\|E\|_\infty\ll M^{-1/2}$. En la coordenada principal el error es cero, así que Y no es proporcional a P por primitividad. Con T la forma bilineal de Q,
$$
 Q(Y)P-2T(P,Y)Y=Q(E)P-2T(P,E)E
$$
es un cero entero de norma $\ll R^3$. No es nulo, pues una forma no degenerada de dimensión tres no se anula en todo un plano vectorial. Esto da la cota.

Parametrizar por rectas desde P, con dirección V de coordenada principal cero y otras coordenadas u,v. El segundo punto se representa por $Q(V)P-2T(P,V)V$. Estas tres cuadráticas no tienen cero proyectivo común, por el mismo argumento sobre el cierre algebraico. El punto de tangencia también se halla por este mapa. Son linealmente independientes porque la cónica no está contenida en una recta. Sustituir en (1) da una matriz entera de cuatro filas y tres columnas sobre $(u^2,uv,v^2)$ de rango tres y entradas $\ll R^7$.

Las cuatro formas $F_i$ de la matriz son separables. Por ejemplo $y=\pm sx$ deja $(t^3-4s^3)x^2+3tz^2=0$ con dos raíces distintas y análogamente para z. El mapa de la recta a la cónica es el de Veronese seguido por un cambio de coordenadas invertible. Ningún par tiene raíz común, pues los dos signos de un mismo grupo obligarían al punto nulo y tomar uno de cada grupo implica $4(t^3-s^3)x^2=0$ y también el punto nulo.

Para u,v coprimos, el mcd de las cuatro evaluaciones divide cualquier menor no nulo de orden tres, por la matriz adjunta. Si la altura primitiva H es de $[B,2B)$, aplicar la adjunta del mismo menor y dividir por su determinante da
$$
                  \max(|u|,|v|)\ll R^7\sqrt B,                   \tag{2}
$$
ya que las entradas de la adjunta son $\ll R^{14}$. Sea D el producto, en valor absoluto, de un menor no nulo fijado, los cuatro discriminantes, los seis resultantes dos a dos y 210. Así $1\le D\ll R^{O(1)}$. Fijar una sola elección de las formas y de D por parámetro para todo B.

## 3. El filtro en las raíces

En lo sucesivo B es diádico grande, $T=\log\log B$, $R=(\log(2B))^\eta$ y $Z=B^{1/T^2}$. Sea $S_i$ el conjunto de primos $p\le Z$ no divisores de D para los que el discriminante de $F_i$ es cuadrado módulo p. Escribir
$$
 \sigma_i=\sum_{p\in S_i}1/p,\qquad
 \omega_i(n)=\sum_{p\in S_i,\ p\mid n}1.
$$

Uniformemente en el rango considerado,
$$
          (1/2-o(1))T\le\sigma_i\le T+O(1).
$$
Para la cota inferior tomar sólo los primos mayores que $\exp((\log B)^\rho)$ para cualquier $\rho>0$ fijo pequeño. El carácter cuadrático tiene módulo a lo sumo una potencia fija de $\log B$ y D es menor que este extremo. Aplicar [Siegel–Walfisz](https://mathworld.wolfram.com/Siegel-WalfiszTheorem.html) y sumación parcial. Se obtiene al menos la mitad de la masa recíproca del intervalo salvo $o(1)$, también para discriminante cuadrado. Dejar tender ρ a cero da la cota. La superior es Mertens.

Seleccionar primero los enteros libres de cuadrados que satisfacen, para cada $B\ge B_0$ y cada parámetro considerado,
$$
                    \omega_i(n)\le\sigma_i+.01 T                   \tag{3}
$$
en los cuatro índices. El coste adicional es $o_{B_0\to\infty}(1)$ en proporción hasta cualquier N. En efecto agrupar B por $j\le T<j+1$. Sólo se consideran $O(\exp(2\eta j))$ parámetros distintos. En cada grupo para cada uno basta probar la condición con Z máximo y tolerancia $.009j$, pues por Mertens la variación de las medias es acotada y Z crece. Para el entero uniforme hasta N y $r=.005$ se tiene
$$
  \mathbb E e^{r\omega_i(n)}\le\prod_{p\in S_i}(1+(e^r-1)/p)
                          \le\exp((e^r-1)\sigma_i)
$$
al expandir y acotar por $1/f$ la probabilidad de divisibilidad por f. Como $\sigma_i\le j+O(1)$, el error de cada prueba es $O(\exp(-.00003j))$ por Markov y la suma conjunta converge.

## 4. Dos promedios

Con $\Sigma=\sum_i\sigma_i$, para los enteros u,v en el cuadrado de (2), la media del peso
$$
               \prod_{i=1}^4 2^{-\omega_i(F_i(u,v))}
$$
es $\ll\exp(-\Sigma)$. Se cuenta divisibilidad por p también en evaluaciones nulas. En efecto para cada $p\in\bigcup S_i$, si $k(p)$ es el número de listas que lo contienen, hay $2k(p)$ rectas distintas por el origen en $\mathbb F_p^2$ donde se anula una de las formas. Fuera del origen su peso local es $1/2$ y en el origen es $2^{-k(p)}$. La media del factor local es por tanto
$$
                       1-k(p)/p+O(1/p^2).
$$

Damos detalles del producto de medias, también para el siguiente uso. Escribir el peso como $\prod_p(1-g_p)$ con $0\le g_p\le1$. Truncar la expansión de inclusión y exclusión tras el menor grado par $r\ge100T$, lo que da un mayorante por Bonferroni. En cada término de módulo f, producto de a lo sumo r primos, el promedio en el cuadrado difiere del promedio en residuos por $O(f/\sqrt B)$, repartiendo cada eje en bloques completos. Hay a lo sumo $Z^r=B^{o(1)}$ productos, cada uno a lo sumo ese mismo límite. En residuos los promedios se multiplican por el teorema chino. Si $G=\sum_p\mathbb E_p g_p\le5T$, reponer la cola cuesta a lo sumo $\sum_{j>r}G^j/j!\ll e^{-100T}$. Así se obtiene la cota indicada.

Para $X\ge1$, al promediar ahora sobre enteros $1\le m\le X$, vale
$$
 \mathbb E_m\prod_i 2^{-\omega_i(m)}
 \ll (1+T)^2\exp(-15\Sigma/64)
        \left(1+\frac{\log B}{\log(2X)}\right)^{15/16}.           \tag{4}
$$
Si $X\ge e^{20T}$ usar sólo $p\le Z'=\min(Z,X^{1/(4r)})$ para mayorar el promedio. El argumento anterior tiene error de reparto $O(X^{-1/2})$ y el mismo error de truncamiento. El producto de medias es
$$
 \prod_{p\le Z'} (1-(1-2^{-k(p)})/p)
 \le\exp\left(-\frac{15}{64}\sum_{p\le Z'}k(p)/p\right),
$$
pues $1-2^{-k}\ge 15k/64$ para $0\le k\le4$. Para repasar a $\Sigma$ falta a lo sumo cuatro veces la suma de recíprocos sobre $Z'<p\le Z$. Por Mertens, el coste multiplicativo es
$$
 \ll\big(1+4r\log B/\log X\big)^{15/16}.
$$
Esto prueba (4), ya que $\Sigma\le4T+O(1)$ y ambos errores son menores. Si $X<e^{20T}$ basta la cota trivial uno, pues $\log B=e^T$ y la expresión a la derecha de (4) sin constante es entonces $\gg1$.

## 5. Borrado sin perder densidad

En un bloque B tomar una cuaterna primitiva de raíces $h_i$ de altura H y un multiplicador m que lleve los cuatro a la selección de §3 hasta N. Para cada i se tiene
$$
   \omega_i(mh_i)=\omega_i(m)+\omega_i(h_i)
                  =\omega_i(m)+\omega_i(F_i(u,v)).
$$
La primera igualdad usa la condición de libre de cuadrados, y la segunda que el factor común de las formas divide D. Por (3), cada tal elección contribuye al menos uno a
$$
  2^{\Sigma+.04T}\prod_i 2^{-\omega_i(F_i(u,v))}
                      \prod_i 2^{-\omega_i(m)}.
$$
Sumar sobre todo el cuadrado de (2) y todo $m\le X=N/B$. El número de candidatos por bloque y cociente queda así acotado por
$$
 \ll R^{14}N(1+T)^2
 \exp\big((\log 2-1-15/64)\Sigma+.04T\log 2\big)
              \left(1+\frac{\log B}{\log(2N/B)}\right)^{15/16}.
$$
Se puede contar hasta una constante de multiplicidad por los signos y las permutaciones, pues las formas determinan la cuaterna primitiva. El coeficiente de T al usar $\Sigma\ge(2-o(1))T$ es a lo sumo
$$
            2.04\log 2-2-30/64+o(1)<-1.054 .
$$
Tras sumar los $O(R^2)$ cocientes y absorber los factores en T, con $B=2^l$ y $J=\lfloor\log_2 N\rfloor$, el coste como fracción de N es
$$
             \ll l^{-1.04}\left(1+\frac l{1+J-l}\right)^{15/16}.
$$

Para $l\le J/2$ basta sumar las potencias de l. Para $l>J/2$ la suma es $O(J^{-.04})$ al sumar los inversos de potencia $15/16$ en $1+J-l$. Así se pueden borrar los elementos máximos de todas estas colisiones en los bloques diádicos $B\ge B_0$ pagando $o_{B_0\to\infty}(1)$ en proporción hasta cada N. Sólo se cobra por colisiones enteramente contenidas hasta N, precisamente por borrar el máximo. Elegir $B_0$ diádico grande deja un conjunto con proporción positiva uniforme en cada $[Y,2Y)$ grande por la densidad de los libres de cuadrados.

Para impedir toda colisión de altura primitiva menor que $B_0$, tomar los intervalos $[Y,2Y)$ con $Y=(4B_0)^j$, j natural, y en cada uno dividir en un número fijo de tramos de razón menor que $1+1/B_0$. Conservar el tramo con más supervivientes de cada intervalo y descartar el resto de los naturales. Cualquier par de puntos distintos en la misma cuaterna de altura menor que $B_0$ tiene razón, de mayor a menor, entre $1+1/B_0$ y $B_0$. Los tramos elegidos lo impiden dentro de cada uno y entre tramos distintos. Se conserva densidad inferior positiva porque la razón de los Y sucesivos es fija. Esto concluye la prueba.
