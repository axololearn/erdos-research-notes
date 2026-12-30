# Divisibilidad en los valores y tramos de una lista arbitraria

30 de diciembre UTC. [Antecedentes](frontera.md). En este documento A es una lista de enteros positivos estrictamente creciente, finita o infinita. La condición es que ninguna suma de al menos dos elementos consecutivos pertenezca a la propia lista. Escribimos $H_X(B)=\sum_{n\in B,\ n\le X}1/n$.

## 1. Lema finito de cocientes

Sean $X\ge R$ grandes, $L=\log\log R$, $1\le q\le L$ entero. Si $B\subseteq[1,X]\cap\mathbb N$ no contiene dos valores $n,kn$ con $1<k\le R$ y $k\equiv1\pmod q$, entonces
$$
                   H_X(B)\ll q(\log X)/\sqrt L.                \tag{1}
$$

Sea $Y=R^{1/\sqrt L}$ y sea S el conjunto de primos $p\le Y$ que no dividen q. Escribir cada entero de manera única como $rD$, con r libre de los primos de S y $D=\prod_{p\in S}p^{e_p}$. Elegir los exponentes independientemente con
$$
                  \Pr(e_p=j)=(1-1/p)p^{-j},\qquad j\ge0.
$$
Así $\Pr(D=d)=Z^{-1}/d$ para d soportado en S y $Z=\prod_{p\in S}(1-1/p)^{-1}$. Se tiene
$$
    \mathbb E\log D=\sum_{p\in S}\frac{\log p}{p-1}\ll\log Y
$$
por Chebyshev y sumación parcial, de modo que $\Pr(D>R)\ll1/\sqrt L$. También $\sum_{p\in S}1/p\gg L$ por Mertens, pues $\log\log Y=L-(\log L)/2$ y quitar los primos de q cuesta $O(\log(2L))$.

Cada exponente se puede generar reservando probabilidad $2(1-1/p)/p$ para un bit uniforme con resultados 0 y 1. La masa restante es no negativa en cada resultado. Se fijan las posiciones reservadas y los resultados en las demás. El número m de bits libres tiene esperanza $\gg L$ y varianza no mayor que su esperanza. Salvo con probabilidad $O(1/L)$ se tiene $m\gg L$. Fijados r y una clase de D módulo q, los valores de los bits con $D\le R$ y $rD\in B$ forman una anticadena de subconjuntos de las m posiciones. En efecto, dos comparables distintos tendrían cociente entero $k\in(1,R]$, de resto 1 porque D es una unidad módulo q. Por [Sperner](https://mathworld.wolfram.com/SpernersTheorem.html) la probabilidad condicional de esa familia es $O(1/\sqrt m)$ **antes de condicionar en el residuo**. Sumando las clases, incorporando las excepciones y la cola se obtiene
$$
                   \Pr(rD\in B)\ll q/\sqrt L.
$$

Finalmente
$$
      Z\sum_{r\le X}\frac1r\le
      2Z\sum_{r\le X}\frac{\Pr(D\le R)}r
      \le 2\sum_{n\le XR}\frac1n\ll\log X,
$$
donde ambas sumas en r son sólo sobre los cofactores permitidos y se usó la factorización única. Multiplicar la cota de probabilidad por $Z/r$ y sumar en r da (1). La demostración no necesita la distribución de primos en progresiones aritméticas.

## 2. Sumas centradas que dan un cambio afín

Fijados $q\le L$ y un entero b, considerar los índices i con $a_i\le X$ donde
$$
  \sum_{t=-(k-1)/2}^{(k-1)/2} a_{i+t}
          =k a_i+(k-1)b/q                                 \tag{2}
$$
para cada $1<k\le R$ con $k\equiv1\pmod q$, exigiendo también que existan los sumandos. Usamos q par. Restringirse a $a_i>|b|$. Los números $qa_i+b$ son positivos y no superan $(q+1)X$. Si dos de ellos fueran $n,kn$ para uno de los k indicados, el término de A que corresponde a $kn$ sería la suma (2) del primer centro. Por admisibilidad se puede aplicar (1). Como $1/a_i\le(q+1)/(qa_i+b)$, estos centros aportan a $H_X(A)$ a lo sumo
$$
                        O(q^2\log X/\sqrt L).               \tag{3}
$$
No se requiere que los intervalos que certifican (2) sean disjuntos.

## 3. Frecuencia de tramos periódicos

Para $1\le d\le R$ decimos que una posición i tiene período local d a radio R si existen los términos con índices en $[i-R,i+R]$, y en este intervalo las diferencias de términos adyacentes se repiten con período d. Equivale a pedir que $a_{t+d}-a_t$ sea una constante T para todos los t con ambos índices en ese intervalo.

Para d igual a uno se obtiene (2) con $q=2,b=0$. Para d cualquiera, poner
$$
           b=\sum_{j=1}^d (a_{i+j}+a_{i-j}-2a_i).
$$
La sucesión de los sumandos tiene período d mientras los índices se mantengan en el intervalo, y $|b|\le d T$. En consecuencia (2) se cumple con $q=2d$, pues se usan $(k-1)/(2d)$ grupos de d parejas reflejadas.

Sea $P_{B,R}$ el conjunto de valores $a_i$ con algún período local $d\le B$ a radio R. Para $1\le B\le L^{1/10}$ entero se obtiene
$$
           H_X(P_{B,R})\ll B^{5/2} L^{-1/4}\log X.            \tag{4}
$$
Para $B=1$ vale la cota mejor $O(L^{-1/2}\log X)$ por (3).

Para probar (4) tomar $U=L^{1/4}/B^{3/2}\ge B$. Si $T>U$, entonces $a_{i+B}-a_i>U$. Cada intervalo de valores de longitud U contiene a lo sumo B términos iniciales de tales pares. En los intervalos $[jU,(j+1)U)$ para $j\ge1$ el cargo total es $O((B/U)\log X)$. Descontar una sola vez todos los $a_i\le BU$ cuesta $O(\log(2BU))$. Si $T\le U$ quedan para cada d a lo sumo $2dU+1$ posibilidades enteras para b. Por (3), sumando sobre d, esto cuesta $O(UB^4 L^{-1/2}\log X)$, lo que da (4).

Por tanto, en toda lista admisible, finita o infinita, los centros con períodos locales acotados y radios que crecen arbitrariamente despacio aportan densidad logarítmica superior nula. Para cada R fijo basta descartar primero los finitos centros donde el radio asignado sea menor, tomar el límite superior en X y luego hacer crecer R. Incluso se admiten períodos $o((\log\log R)^{1/10})$ si R es un radio común a los centros contados en cada muestra y tiende a infinito con X.

## 4. Aprovechar la clase del numerador

Mejora observada por Órdenes tras revisar §§1–3. En (3) sea $g=\gcd(q,b)$ y considerar ahora los enteros $n'=(qa_i+b)/g$. La condición prohibida de cocientes sigue siendo $k\equiv1\pmod q$. Estos enteros ocupan una sola clase de unidades módulo $q/g$. En la prueba de (1), si $rD=n'$, el cofactor r también ha de ser unidad módulo $q/g$, y para cada r sólo hay una opción de D módulo $q/g$. Esto deja a lo sumo g clases módulo q, incluyendo el caso $q/g=1$. El cargo de la cola no cambia y la probabilidad resulta $O(g/\sqrt L)$. Dado que $1/a_i\le(q+1)/(gn')$, queda
$$
                  O(q\log X/\sqrt L)
$$
en lugar de (3). Por tanto en (4) se puede tomar $U=L^{1/4}/B$ y obtener
$$
           H_X(P_{B,R})\ll B^2 L^{-1/4}\log X
                  \qquad(1\le B\le L^{1/8}).                \tag{5}
$$
La suma sobre $b,d$ cuesta ahora $O(UB^3 L^{-1/2}\log X)$ y el resto sigue igual.
