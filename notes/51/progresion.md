# Una progresión de portadores con una proporción fija de excepciones

30 de diciembre de 2026 UTC. [Problema 51](frontera.md), $R(a)=\min_{\varphi(m)=a}m/a$. Ver [Haytoumi, teorema 2 y final de §5](https://github.com/ahaytoumi97/formal-conjectures/blob/ee7c261d68ce07395fdeed9521b50d1052386726/erdos51_consolidated.pdf#page=13). Allí se exigen a lo sumo $y/(\log y)^{36}$ excepciones en la ventana superior y masa recíproca a lo sumo $(\log y)^{-14}$ para los huecos intermedios. Sus portadores están en una parte de densidad relativa tendente a cero de la ventana y borrarlos todos es barato. Aquí se permite perder una proporción constante dentro de **una sola progresión fija** y no se exige nada sobre los exponentes de las demás clases de la ventana. Se aprovechan el intercambio de Haytoumi y su partición en bloques. La constante final es grande y no se pretende mejorar su 36 en el caso sin excepciones.

La [transferencia de los factores pequeños](traspaso.md) elimina después la exigencia de soporte completo hasta una potencia fija y da una constante independiente de W. Aquí presentamos el caso con una sola elección de d.

## 1. Enunciado

Existen constantes absolutas $\delta>0$ y $C>0$ con esta propiedad. Sea $W\ge2$ par fijo y u una clase reducida módulo W. Existe $\epsilon_W>0$ tal que, para todo y suficientemente grande en función de W, las siguientes hipótesis son suficientes. Escribir $L=\log y$, $z=y^\delta$ y $N=\prod_{p\le y}p^{e_p}$ con exponentes enteros no negativos.

1. Están presentes todos los primos hasta z y $\sum_{p\le z}e_p\le y^{1/2}$.
2. En $(z,y/2]$ los primos ausentes tienen suma recíproca a lo sumo $\epsilon_W$.
3. En $(y/2,y]$ hay a lo sumo $\epsilon_W y/L$ primos $P\equiv u\bmod W$ con $e_P\ne1$, incluidas las ausencias.

Entonces $R(\varphi(N))\le C_W$ para una constante que depende sólo de W. De hecho se puede tomar $C_W=C W/\varphi(W)$. Por ejemplo puede haber exponente uno sólo en una clase fija de la ventana y exponentes superiores arbitrarios en el resto, con el límite de la primera hipótesis en el tramo inicial. El tamaño relativo de la clase fija puede ser tan pequeño como se quiera, fijando antes W.

## 2. Elegir qué primos pequeños conservar

Usar las constantes $\delta,\xi>0$ del [lema de los cofactores](rugosos.md), con $\delta<10^{-5}$ y $0<\xi<1$. Llamar candidato a un primo de la progresión de la hipótesis 3 que esté en la ventana. Primero retiramos los que no tienen exponente uno y aquellos para los que $P-1$ tiene un factor primo ausente. Para cualquier $\theta>0$ fijo tan pequeño como se necesite en función de W y de las constantes anteriores, se puede hacer que el número de retirados sea $\le\theta y/L$.

En efecto los factores ausentes r sólo pueden estar en $(z,y/2]$. Para $r\le y^{1-\eta}$, con $0<\eta<1/4$ fijo, Brun–Titchmarsh da en total $O(\epsilon_W y/(\eta L))$ retirados. Para los demás escribir $P=1+gr$ con g par y $g\le y^\eta$. Por la [cota de parejas de Haytoumi, lema 10](https://github.com/ahaytoumi97/formal-conjectures/blob/ee7c261d68ce07395fdeed9521b50d1052386726/erdos51_consolidated.pdf#page=11), el coste total es
$$
 \ll\frac{y}{L^2}\sum_{g\le y^\eta}\frac1g\prod_{2<p\mid g}\frac{p-1}{p-2}
 \ll\frac{y}{L^2}(1+\eta L).
$$
El último paso sale al expandir el producto y usar $\prod_{p>2}(1+1/(p(p-2)))<\infty$. Los extremos del intervalo diádico se pueden incluir a coste $O(y^\eta)$. Fijar primero $\eta$ pequeño y después $\epsilon_W$ pequeño. Se obtendrá más abajo la elección de $\theta$ sin depender de estos dos parámetros.

Poner $S=y^{0.492}$. Para $\sigma=1$ o un primo $z<\sigma\le S$, y un entero $d\le z$ coprimo con W, pedir
$$
 P\equiv u\bmod W,\qquad P-1=2\sigma d c,\qquad
 p\mid c\quad\Longrightarrow\quad p\mid W\text{ o }p>z .                \tag{1}
$$
Aquí y en adelante p designa un primo. El número de candidatos que satisfacen (1) **antes** de las retiradas es al menos
$$
                   \frac{c_W y}{\sigma d\,L\log z}-E(d,\sigma),
             \qquad\sum_{d,\sigma} E(d,\sigma)\ll_W y/L^3               \tag{2}
$$
con $c_W>0$ y errores no negativos. Para verlo usar el teorema chino del resto con módulo $W d\sigma$. En efecto W incluye dos, u es impar y $d\sigma$ es impar y coprimo con W para y grande. Las condiciones sobre c se imponen por criba de los primos hasta z que no dividen W. Para un primo de criba p la densidad es $1/p$ si divide d y $1/(p-1)$ en otro caso. El producto de supervivencia es $\gg1/\log z$ uniformemente por Mertens. La condición de dimensión uno es la misma de [umbral §3](umbral.md). Aplicar criba inferior de nivel $y^{0.001}$ a la masa $\int_{y/2}^y dt/\log t$ dividida por $\varphi(Wd\sigma)$, que es $\gg_W y/(\sigma d L)$. La suma de los restos usa Bombieri–Vinogradov sobre módulos $W d\sigma l$ con $l\le y^{0.001}$, menores que $y^{0.494}$. Los residuos son reducidos. La multiplicidad de cada módulo es a lo sumo una potencia fija de su número de divisores. El peso se admite por Cauchy–Schwarz como en [umbral §5](umbral.md), con máximo sobre las clases.

**Elección simultánea.** Limitar d a los que además cumplen
$\sum_{p\mid d}1/p\le 4$. Estos tienen $\sum_d1/d\gg_W\log z$. En efecto, al sumar sin esta última restricción, con $(d,W)=1$, la media ponderada por $1/d$ de esa suma es a lo sumo $\sum_p1/p^2<1$. Basta poner $d=pk$ al contar cada primo que no divide W y mayorar la suma en k por toda la masa. La suma sin la restricción es $\sim(\varphi(W)/W)\log z$.

Llamar fallo a $(d,\sigma)$ si después de las retiradas quedan menos de $c_W y/(2\sigma d L\log z)$ candidatos en (1). Fijado un P retirado hay a lo sumo $1+1/\delta$ pares a los que puede afectar. En efecto d es exactamente la parte de $P-1$ formada con los primos hasta z que no dividen W, y sólo hay que contar los divisores primos $\sigma>z$ y la opción uno. Por (2)
$$
 \frac{c_W y}{2 L\log z}\sum_d\frac{1}{d}
                 \sum_{\sigma:\ (d,\sigma)\ {\rm fallo}}\frac1{\sigma}
      \le (1+1/\delta)\theta y/L+O_W(y/L^3).
$$
Elegir $\theta$ suficientemente pequeño en función de $W,\delta,\xi$ da algún d con masa interior inferior a $\xi$. En particular no falla el uno. Fijar ese d para **todos** los bloques. Sea E el conjunto de primos fallidos para este d. Para cada $\sigma$ que no falla tenemos más de $y^{0.505}$ opciones de P, pues $0.492+\delta<0.495$. Todos sus factores en c están presentes y, salvo divisores de W, superan z.

## 3. Pagar las multiplicidades y conservar el totiente

Sea $j=\lceil1/\delta\rceil+1$. Por el [lema de los cofactores](rugosos.md), para cada entero $1\le b\le z$, salvo $O(B/L^4)$ por intervalo diádico $[B,2B)$, hay más de $y^{0.7}$ primos distintos q en $(y,2y]$ con
$$
      q-1=2^j b n,\qquad p\mid n\ \Longrightarrow\
                                   z<p\le S,\quad p\notin E.            \tag{3}
$$
Ningún n tiene más de j factores primos contados con multiplicidad, pues $n\le y$.

Conservar todos los primos de $W d$ con sus exponentes iniciales. Para cada otro primo $p\le z$, los bloques son $p-1$ y $e_p-1$ copias de p. Si algún bloque es excepcional conservar p en lugar de usar sus bloques. La suma de recíprocos de los conservados por excepciones es $O(L^{-3})$, por suma diádica y porque $p-1$ determina p. El resto se borra con todo su exponente. Los bloques de los borrados son a lo sumo $y^{1/2}$. Para cada bloque elegir un q distinto de (3) y j portadores distintos de (1), uno por cada factor primo de n contando repeticiones y los demás para $\sigma=1$. Se pueden mantener todos los P distintos en todos los bloques porque $jy^{1/2}< y^{0.505}$ para y suficientemente grande.

Borrar también esos P, todos de exponente uno, e insertar los q con exponente uno. Por cada portador multiplicar por $dc$. Cada divisor primo de $dc$ pertenece a una base conservada, pues se han descartado los P con factores ausentes, los divisores de $Wd$ se conservan y $c<y/2$. Por bloque
$$
          b\prod_{i=1}^j(P_i-1)=(q-1)\prod_{i=1}^j(d c_i).
$$
Los bloques son exactamente los factores de φ aportados por las bases pequeñas borradas. La identidad prueba que el entero m resultante tiene el mismo totiente que N.

Por Mertens y las excepciones, se tiene
$$
    \frac{m}{\varphi(m)}
    \le (1+o(1))\frac{W}{\varphi(W)}\frac d{\varphi(d)}\frac1\delta
    \le (1+o(1))\frac{W}{\varphi(W)}\frac{e^8}\delta .
$$
Aquí $-\log(1-1/p)\le 2/p$ y los q son a lo sumo $y^{1/2}$ primos mayores que y. Esto prueba el enunciado.

La posibilidad de conservar W y un único d evita exigir que todos los predecesores de los portadores sean libres de primos pequeños salvo los solicitados. No se demuestra que cualquier subconjunto de la ventana de densidad positiva sirva como conjunto de portadores. Tampoco se permiten multiplicidades arbitrarias en el tramo inicial.
