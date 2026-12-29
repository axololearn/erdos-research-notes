# Frecuencia de las secantes intermedias en orden primo

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 1159](fuentes.md). En esta nota el tope C se incluye. Se parte de las [identidades de incidencia](https://erdosproblems.ai/wiki/research/leads/projective_plane_bounded_blocking/identities) y de la [cota cuadrática](https://erdosproblems.ai/wiki/theory/combinatorics/L27_blocking_set_cap). A la cuenta de parejas se añade una restricción en los haces del plano dual.

## Resultado para cuatro

En $\operatorname{PG}(2,p)$, con p primo suficientemente grande, sea S un conjunto de s puntos que encuentra a cada recta en uno, dos, tres o cuatro puntos. Escribir t para el número de rectas con dos o tres puntos de S. Entonces, según el residuo $c=s-p-1$ módulo tres,
$$
 t\ge
 \begin{cases}
 (4p-1)/3& c=0,\\
 3(p+1)/2& c\ne0.
 \end{cases}                                                       \tag{1}
$$
La primera cota vale también en cualquier plano de orden p no divisible por tres, para p suficientemente grande. Si alguna posición de S no está en ninguna de esas t rectas, se tiene en todos los casos desarguesianos de orden primo
$$
                        t\ge 5p/3-O(\sqrt p).                       \tag{2}
$$

En efecto, los momentos de los tamaños de las secantes implican exactamente
$$
            (s-2p-5/2)^2=6p+9/4-2t.                                 \tag{3}
$$
En particular, para $c=0$ el lado izquierdo es a lo sumo $10p/3+35/12$, para $c\ne0$ a lo sumo $3p-3/4$, y bajo (2) a lo sumo $8p/3+O(\sqrt p)$. El cálculo que sólo exige $t\ge0$ da $6p+9/4$. No se excluye la existencia de un bloqueador con tope cuatro.

## Prueba

Dar signo positivo a las A rectas con dos puntos y negativo a las B rectas con tres. Escribir $\mathcal D$ para esta familia de $t=A+B$ rectas. En un punto P escribir $a_P,b_P$ para los dos números de rectas de la familia que pasan por él. La suma de las intersecciones con S en su haz es $s+p{\bf1}_{P\in S}$. Al restar uno por recta y reducir módulo tres queda
$$
            a_P-b_P\equiv c+p{\bf1}_{P\in S}\pmod3.                  \tag{4}
$$
La familia no puede ser vacía pues S y su complemento son no vacíos y p no es múltiplo de tres. Para (3) sumar $(j-1)(4-j)$ en las rectas según su tamaño j. La suma es $2t$, con $\sum j=(p+1)s$ y $\sum j(j-1)=s(s-1)$.

**Residuo cero.** Sea $[u]_3$ el representante entre cero y dos. Sobre una recta positiva, contar las demás positivas con peso uno y las negativas con peso dos, agrupadas por punto de intersección. En cada punto exterior a S este peso es al menos dos por (4), y en cada uno de los dos puntos de S es al menos $[p-1]_3$. Así
$$
                      A+2B\ge 2p-1+2[p-1]_3\quad(A>0).
$$
El recuento con signos intercambiados sobre una negativa da
$$
                      2A+B\ge 2p-3+3[-p-1]_3\quad(B>0).
$$
Si falta un signo, la otra desigualdad ya da $t\ge2p-3$. Si están los dos, al sumar se obtiene $3t\ge4p-1$ para $p\equiv1$ y $3t\ge4p-2$ para $p\equiv2$. En este segundo caso hace falta un ajuste para alcanzar el enunciado.

Si $p\equiv2$ y $3t=4p-2$, hay igualdad simultánea en todas las contribuciones anteriores. En un punto de S esto obliga, si $a_P>0$, a $a_P-1+2b_P=1$, y si $b_P>0$, a $2a_P+b_P-1=0$. Por (4) cada punto de S está cubierto. Las únicas opciones son $(2,0)$ y $(0,1)$. Sumando en S y contando incidencias se tendría $s=A+3B$. Pero las dos igualdades de rectas implican $A=2p/3+O(1)$ y $B=2p/3+O(1)$, contradiciendo $s=2p+O(\sqrt p)$ por (3). Esto prueba la primera línea de (1). El mismo argumento de igualdad para $p\equiv1$ impone $(1,0)$ o $(0,2)$ en S y daría $s=2A+3B/2=7p/3+O(1)$. Por tanto en ambos casos las cotas iniciales por suma son estrictas para p grande.

**Residuo no nulo.** Por (4) la familia $\mathcal D$ cubre todo punto fuera de S. Si hay puntos sin cubrir, la [proposición de los puntos no cubiertos](huecos.md) da (2), suficiente para (1). Si no los hay, $\mathcal D$ vista en el plano dual es un conjunto bloqueador. Usamos el [teorema de Blokhuis, recogido como resultado 1.2(1) por Szőnyi y Weiner](https://real.mtak.hu/10771/1/szonyiweinerstabblset4revised.pdf#page=2). Si $t<3(p+1)/2$, al tomar un subconjunto minimal quedaría una recta dual completa. Es decir, $\mathcal D$ contendría el haz completo de algún O.

En cada recta del haz hay un punto fuera de S, distinto de O y no cubierto por ninguna recta adicional de $\mathcal D$, porque fuera del haz quedan menos de $(p+1)/2$ rectas. Por (4) todas las rectas del haz tienen el mismo signo c. Una recta adicional tendría, fuera de S y de las restantes adicionales, un punto donde su signo sumado a c debería dar c. Es imposible. Por tanto sólo habría el haz. Pero en los puntos de S distintos de O su contribución sería c en lugar de $c+p$ módulo tres. Esta contradicción da la segunda línea de (1).

Finalmente, si falta un punto de S por cubrir, (4) obliga a $c\ne0$, por lo que ya se ha demostrado (2) en todos los casos. $\square$

## Alcance de los antecedentes

El argumento de momentos solo y su versión de varianza son anteriores. El [informe sobre 1159](https://www.erdosproblemaday.com/report/1159) señala también el antecedente de Bruen y Fisher para impedir el tope tres. Aquí se controla el número de secantes intermedias, sin suponer que S sea minimal. Se requiere orden primo para el uso de Blokhuis, y el argumento algebraico de los puntos no cubiertos se da en coordenadas.


## Ajuste para orden congruente a dos

La [revisión independiente](../review-1159-1.md) propone, en la rama de residuo cero con $p\equiv2\pmod3$, la mejora $3t\ge4p+4$. En efecto, tras excluir $4p-2$, basta descartar $3t=4p+1$. Si faltase un signo la cota ya valdría. Con ambos presentes los excesos de las dos desigualdades de rectas suman tres, y cada uno es múltiplo de tres por las contribuciones punto a punto. Además $A,B=2p/3+O(1)$.

Si la negativa es exacta, cada punto de S cubierto por una negativa tiene tipo $(0,1)$. En los restantes, con sólo positivas, se tiene $a_P\le5$ pues el exceso local de una positiva en tal punto es $a_P-2$. Por tanto $s\ge3B+2A/5$. Si es exacta la positiva, cada punto de S cubierto por una positiva tiene tipo $(2,0)$. Los otros son de tipo $(0,1)$ o $(0,4)$ y cada negativa tiene a lo sumo un punto del último tipo. Hay a lo sumo $B/4$ de éstos. Resulta $s\ge A+3B-3B/4$. Ambas cotas contradicen $s=2p+O(\sqrt p)$ para p grande.
