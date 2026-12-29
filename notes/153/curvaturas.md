# Cuando las ramas tienen otra curvatura que la de referencia

29 de diciembre de 2026 UTC. Demostración complementaria de (2) de [la nota sobre ramas](ramas.md). Se mantiene su notación y se supone $a_i\ne a$ para cada $1\le i\le m$. Se permiten coeficientes $a_i$ iguales entre sí, pero todos son no nulos. Las ramas $f_i$ son distintas como polinomios. No se excluyen tangencias ni se restringe la elección de las marcas dentro de una rama.

## Una cuenta en cubiertas cuadráticas

Sea t una variable y sean $P_1,\ldots,P_s$ polinomios no nulos de grado uno o dos sobre el cuerpo primo F, con clases independientes módulo cuadrados sobre $\overline F(t)$. Considerar para cada t racional todas las tuplas de raíces racionales $y_i^2=P_i(t)$, contando una sola vez la raíz cero. La cantidad total de tuplas al recorrer t es
$$
 p+O((s+1)2^s\sqrt p).
$$
La suma sobre esas tuplas de
$$
 e_p\big(L(t)+\textstyle\sum_i h_i y_i\big)
$$
es $O((s+1)2^s\sqrt p)$ si L es afín y algún coeficiente $h_i\in F$ es no nulo.

En efecto, tras normalizar y completar, el cuerpo de funciones obtenido al adjuntar todas las raíces da una curva geométricamente conexa de grado $2^s$ sobre la recta de t. La independencia geométrica de las clases da los $2^s$ cambios de signo independientes y evita extensiones de constantes. La ramificación es moderada y sólo puede estar sobre los ceros y el infinito. Por Riemann–Hurwitz el género es $O((s+1)2^s)$. Fuera de esas fibras las tuplas racionales corresponden exactamente a los puntos racionales de la curva, y las excepciones cuestan $O((s+1)2^s)$. Esto da el primer recuento por Hasse–Weil.

En la segunda afirmación la función de la fase no es constante, como se ve cambiando el signo de una sola raíz con coeficiente no nulo. Sólo puede tener polos en la fibra del infinito, de órdenes a lo sumo dos. En efecto, en las series de Laurent geométricas con parámetro $1/t$, toda unidad de la parte de series formales de orden cero es cuadrado por ser p impar. Todas las raíces están pues en la extensión que adjunta $\sqrt{1/t}$. El índice de ramificación es a lo sumo dos y los grados de los polinomios son a lo sumo dos. Estos polos, de grado total a lo sumo $2\cdot2^s$, excluyen una función de Artin–Schreier $g^p-g$. Se aplica la [cota de Bombieri, teorema 5 en esta referencia](https://drops.dagstuhl.de/storage/00lipics/lipics-vol374-icalp2026/html/LIPIcs.ICALP.2026.68/LIPIcs.ICALP.2026.68.html). Las constantes implícitas son absolutas.

## Todas las raíces candidatas

Escribir $A_i=a-a_i\ne0$, $B_i=b_i/2$ y $B_0=b_0/2$. Dados d,v como en la nota previa, tomar todas las tuplas $\mathbf z$ con
$$
 A_i z_i^2+2(ad+B_0-B_i)z_i-c_i=v \qquad (1\le i\le m).
$$
Así
$$
 z_i=\frac{-(ad+B_0-B_i)+y_i}{A_i},\qquad
 y_i^2=R_i(d,v)=(ad+B_0-B_i)^2+A_i(c_i+v).
$$
Cuando $d\ne0$, la suma del lado izquierdo de (3) de la nota previa sigue siendo a lo sumo cuatro para **cada tupla**, por los mismos cuatro posibles levantamientos de las diferencias. En adelante el peso $W_C$ se suma sobre las tuplas, sin normalizar por su número. Denotar su suma por $Z_C(d,v)$, puesta a cero para $d=0$. El peso con cada centro en F se trata igual.

A d fijo, las raíces de los polinomios lineales $R_i(d,v)$ en v son
$$
 -c_i-(ad+B_0-B_i)^2/A_i.
$$
Estos polinomios en d son distintos, pues sus coeficientes recuperan sucesivamente $a_i,b_i,c_i$. Salvo $O(m^2)$ valores de d las raíces son distintas y las clases cuadráticas independientes. El recuento de cubiertas con variable v da el término principal para la frecuencia cero de $\prod h(z_i-u)$ y la cancelación para todas las frecuencias no nulas, porque para cada i el coeficiente de su raíz en $z_i$ es no nulo. En los d excepcionales se usa la cota $2^m$ por pareja d,v. Al promediar en el centro y usar que los coeficientes del producto suman uno en valor absoluto,
$$
 \mathbb E_{d,v} Z_C = \tau^m+O(m^2 2^m p^{-1/2}).            \tag{7}
$$

## Las raíces que se mueven al fijar una marca

En la rama j fijar $z_j=z$ y poner $x=z+d$. Quedan determinados d y v. Para $i\ne j$ el polinomio bajo el radical se transforma en
$$
 P_i(x,z)=(a x+B_0-a_i z-B_i)^2+(a-a_i)(f_i(z)-f_j(z)).      \tag{8}
$$
Afirmamos que, salvo $O(m^2 p)$ parejas $z,z'\in F$, los $2(m-1)$ polinomios
$$
 P_i(x,z),\quad P_i(x,z')\qquad(i\ne j)
$$
tienen clases independientes módulo cuadrados sobre $\overline F(x)$.

Primero considerar z indeterminada y poner $X=ax+B_0$. Las dos raíces en X son genéricamente simples porque $f_i\ne f_j$. Para i distintos los pares de raíces son disjuntos sobre el cierre de $\overline F(z)$. Si una cuadrática es irreducible sobre $\overline F(z)$, compartir una raíz obliga a la igualdad de las cuadráticas mónicas, y (8) recupera primero $a_i,B_i$ y después $c_i$. Sólo hay que examinar las cuadráticas que se descomponen. En ellas $f_j-f_i$ es un cuadrado salvo constante. Hay dos posibilidades.

* Si $a_i=a_j$, también $B_i=B_j$ y sólo difiere el término constante. Las dos raíces son rectas de pendiente $a_j$ con interceptos $B_j\pm\sqrt{(a-a_j)(c_j-c_i)}$. Cada intercepto recupera $c_i$.
* Si $a_i\ne a_j$, escribir $f_j-f_i=(a_j-a_i)(z-h)^2$ sobre el cierre. Las dos rectas raíz son
$$
 X=a_j z+B_j+(\ell-a_j)(z-h),\quad
 (\ell-a_i)^2=(a-a_i)(a_j-a_i).
$$
No se tiene $\ell=a_j$ porque $a\ne a_j$. Cada pendiente $\ell$ recupera $a_i$, pues
$$
 a_i(a+a_j-2\ell)=aa_j-\ell^2
$$
y, si el coeficiente de $a_i$ fuese cero, el otro lado sería $-(a-a_j)^2/4\ne0$. Luego el intercepto recupera h y queda fijada $f_i$.

Por tanto los pares de raíces de distintos i no comparten ninguna sobre la variable z. En cada par al menos una raíz es no constante en z, ya que la suma $2a_i z+2B_i$ no es constante. Quitar de cada polinomio los factores lineales en X correspondientes a raíces constantes en z, si existen, y llamar $T_i$ al factor restante. La resultante en X de $T_i(X,z)$ y la cuadrática de cualquier índice k con parámetro independiente $z'$ no se anula idénticamente. En efecto, si una raíz de $T_i$ anulara dicha cuadrática como polinomio en $z'$, anularía cada coeficiente, alguno de los cuales es un polinomio no nulo en X sobre $\overline F$. La raíz sería constante. Se incluye aquí el caso $k=i$.

Todas las resultantes y discriminantes usados tienen grados acotados absolutamente, también tras quitar factores constantes. Descartar la anulación de los discriminantes y resultados de comparación entre pares distintos para un mismo parámetro, y la de las resultantes entre $T_i$ de un parámetro y las cuadráticas del otro en ambas direcciones, cuesta $O(m^2 p)$ parejas de F por el recuento de ceros de polinomios en dos variables. En las restantes cada cuadrática tiene una raíz simple que no es raíz de ninguna otra de las $2(m-1)$ cuadráticas. Puede compartir su otra raíz. Una raíz privada por polinomio basta para la independencia de clases, como se afirmó.

## Mezcla de una posición contra recortes arbitrarios

Sea $Z_{F,j}$ la suma sobre las tuplas del peso de centro en F, multiplicado antes de sumar por $\mathbf1_{X_j}(z_j)\mathbf1_I(z_j+d)$. Vale cero para $d=0$. Probaremos
$$
 \mathbb E_{d,v} Z_{F,j}
 = \tau^m |I|\,|X_j|/p^2+O(m 2^m p^{-1/4}).                  \tag{9}
$$
El cambio de variables de $d,v,z_j$ que cumplen su ecuación a $x,z$ es biyectivo: se recuperan $d=x-z$ y v por la ecuación j. No se divide por dos en una raíz doble. Excluir $x=z$ cuesta $O(2^m/p)$ en la media, así que en la cuenta de correlaciones se permite toda la recta de x.

Al promediar en el centro sólo quedan las frecuencias $\sum_i\xi_i=0$. Para tales frecuencias definir $K_\xi(x,z)$ como la suma de
$$
 e_p\left(\xi_j z+\sum_{i\ne j}\xi_i z_i\right)
$$
sobre las raíces de las otras ramas, restando uno tras la suma cuando $\xi=0$. Aquí cada $z_i$ usa el radical de (8). Para una pareja no descartada en la sección anterior,
$$
 \left|\sum_{x\in F} K_\xi(x,z)\overline{K_\xi(x,z')}\right|
 \ll m 4^m\sqrt p.
$$
En efecto, si $\xi\ne0$ hay un $i\ne j$ de frecuencia no nula. La resta de las fases sobre la cubierta conjunta es afín en x más una combinación de las raíces con al menos un coeficiente no nulo. Se aplica la cuenta de cubiertas con $s=2(m-1)$. Para $\xi=0$ se expande el producto centrado. Las cuentas de la cubierta conjunta y de cada una de las dos subfamilias tienen término principal p, que se cancela como $p-p-p+p$. Si $m=1$ el término centrado se anula y no hay otra frecuencia.

Para las parejas descartadas se usa $O(4^m p)$. Por Cauchy en x, el cuadrado de la suma de $K_\xi$ en $I\times X_j$ es
$$
 O\big(p(m4^m p^{5/2}+m^2 4^m p^2)\big).
$$
Dividir la raíz por $p^2$, sumar con los pesos de Fourier de masa absoluta a lo sumo uno y restituir el término constante da (9).

Finalmente, (4) de la nota previa vale para cada tupla y cada j. Sumando la desigualdad (3) con sus pesos y usando (7) y (9) se obtiene
$$
 \alpha \tau^m N/p\le
 4(|C|/p)\{\tau^m+O(m^2 2^m p^{-1/2})\}
 +O(m^2 2^m p^{-1/4}).
$$
Por (1), $\tau^{m+1}\ge p^{-1/16}$ y $\tau\le1/8$, luego $m=O(\log p)$ y $2^m\le p^{1/48}$. Los errores son $o(\tau^{m+1})$. Queda demostrada (2) para todas las ramas que no tienen la curvatura de la referencia.

## Controles finitos

Desde la raíz se puede ejecutar `python3 -I -B experiments/153/check_branches.py`. El [programa](../../experiments/153/check_branches.py) recorre primos de 5 a 31. Para la referencia $x^2$ y la rama activa $2x^2$ comprueba que, entre las demás de curvatura distinta de 1, las 1435 cuadráticas de (8) que se descomponen en rectas sobre el cuerpo primo no tienen rectas compartidas. Obtiene 2815 rectas de pendiente no nula. En otro ejemplo de cuatro ramas compara las raíces de cada ecuación sin transformar y transformada, la sustitución de (8) y el soporte de (4). Recorre 3016 tuplas, de las que 1610 tienen al menos una posición en J. Finalmente prueba las excepciones de la fase en (6) para cinco ramas de igual curvatura y pendientes repetidas, con 5, 7 y 11 vectores resonantes entre 625, 2401 y 14641 vectores de suma cero respectivamente. Son ensayos de identidades finitas y no justifican las estimaciones de Bombieri ni los límites.
