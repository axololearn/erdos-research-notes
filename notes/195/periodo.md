# Pasos de cuatro copias sobre un período completo

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Aquí se trabaja con órdenes finitos. La dirección suficiente de la caracterización no produce una enumeración de los enteros.

## 1. Criterio

Para una sucesión arbitraria de enteros $D\to\infty$ son equivalentes las condiciones siguientes.

1. La mayor potencia de dos q que divide D tiende a infinito.
2. Existen órdenes de $[-4D,4D]$ sin progresiones aritméticas de cuatro términos en orden, con $o(D^2)$ inversiones simultáneas, tales que para **todo** $1\le x<D$ hay inversión simultánea con centros $x,x-D$.
3. Existen tales órdenes con $o(D^2)$ inversiones simultáneas donde la exigencia final se debilita a
$$
       T(x+D)\le T(x)+o(D),\qquad T(x-2D)\le T(x-D)+o(D)
$$
uniformemente salvo $o(D)$ valores x. Aquí T es el rango entero en la ventana.

Las inversiones simultáneas se cuentan sobre todas las progresiones con centros de signos estrictamente opuestos, ambos extremos anteriores a su centro vecino, y todas sus etiquetas en la ventana. Se cuentan una vez por progresión. La segunda condición prescribe las de paso D. Aunque sólo exige $D-1$ de ellas, para pasos poco divisibles por dos obliga a una proporción positiva del total posible.

## 2. Construcción para q grande

Ordenar primero por clases módulo q en el orden binario B de bits desde las unidades, cada vez cero antes de uno. En cada clase poner primero todas sus etiquetas de
$$
       P=\{x+D,x-2D:1\le x<D\}
$$
según B invertido y luego el resto según B, que sigue leyendo bits en todas las posiciones. Si una progresión tiene paso no divisible por q, cada comparación vecina se decide por la clase y las comparaciones alternan. Si su paso es divisible por q, los cuatro términos están en una sola clase. Una progresión que apareciera en orden debería tener una parte inicial en P, seguida por otra fuera. Tres términos consecutivos en una misma parte son imposibles por alternancia. Con dos y dos, la primera y la tercera comparación tienen el mismo sentido en B, y sólo la primera se invierte. Se excluyen así ambas orientaciones.

Cada x prescrito tiene los dos extremos en P y los dos centros fuera, todos en una clase. Cualquier inversión simultánea de la ventana debe tener paso divisible por q, pues de otro modo la primera y la tercera comparación siempre coinciden. Hay $O(D^2/q)$ de esas progresiones por simple recuento de pasos e inicios. Esto prueba que 1 implica 2, y 2 implica 3 trivialmente.

## 3. Ciclos impares

Todo orden de un grupo cíclico de cardinal impar $m\to\infty$ tiene $\gg m^2$ ternas aritméticas en orden de tres etiquetas distintas, contando ambos signos del paso.

En caso contrario tomar órdenes con $o(m^2)$ de ellas. Levantarlos periódicamente a los índices de cero a $2m$, desempatando las copias de una etiqueta arbitrariamente. Hay $o(m^2)$ ternas en orden en ese intervalo. En efecto cada terna con tres imágenes distintas da una terna cíclica y cada imagen tiene a lo sumo tres representantes. Cuando se repite una imagen, por imparidad el paso es múltiplo de m y hay sólo $O(m)$ opciones.

En cada uno de los cinco intervalos largos que usaremos basta una versión local. Poner $b=\lfloor m/4\rfloor$. Para $j=0,\ldots,4$ tomar la ventana de $jb$ a $jb+4b$ y su primera mitad cerrada de $jb$ a $jb+2b$. Por [separación cualitativa](kendall.md#2-la-separación-cualitativa-que-se-usa), en la primera mitad una paridad de índices precede por completo a la otra tras quitar $o(m)$ índices. Las preferencias en índices absolutos son comunes a las cinco mitades, pues las consecutivas se solapan en $b+1$ puntos. Pero en la primera y en la última mitad existen $\gg m$ etiquetas representadas en ambas por i e $i+m$, con i de cada una de las paridades, incluso tras los descartes. Esas parejas de representantes tienen paridad cambiada. Elegir una de cada paridad en la primera mitad da dos etiquetas distintas con órdenes opuestos en las dos mitades. Contradicción.

## 4. Los tres acarreos

Suponer 3 y pasar a una subsucesión de q acotada. Por [compresión §§1–3](compresion.md), para todos salvo $o(D)$ valores x los cuatro rangos de $x+D,x,x-D,x-2D$ distan entre sí $o(D)$ uniformemente. En efecto las cuaternas son disjuntas.

Considerar en $\mathbb Z/D\mathbb Z$ el orden de los representantes $1,\ldots,D-1$ dado por T, insertando cero en cualquier sitio. Si hubiera $\gg D^2$ ternas distintas en orden $u\prec v\prec w$ de tres etiquetas diferentes con $u+w\equiv2v\pmod D$, descartar las que tocan cero, las que usan etiquetas excepcionales y aquellas en que una diferencia consecutiva de rangos de representantes es menor o igual al doble del error uniforme. Se pierden $o(D^2)$ porque dos posiciones consecutivas determinan la terna cíclica. Para las excepciones en la posición media también se puede fijar un extremo y para la posición final fijar la media.

Quedan $\gg D^2$ ternas cuyos representantes se pueden cambiar por cualquiera de las cuatro copias sin modificar el orden. Con $h=(u+w-2v)/D$ usar estas elecciones.

| h | primera | segunda | tercera |
|---|---|---|---|
| 0 | $u+D$ | $v$ | $w-D$ |
| 1 | $u$ | $v$ | $w-D$ |
| −1 | $u-D$ | $v-D$ | $w$ |

Son los tres casos posibles. En cada fila se tiene una terna aritmética en orden como enteros con los dos primeros del mismo signo estricto y el último del contrario. El cuarto término está en la ventana pues los dos últimos tienen magnitud menor que D. Para evitar una cuaterna en orden el cuarto debe preceder al tercero, luego resulta una inversión simultánea. Una misma inversión sirve para a lo sumo dos ternas por las dos orientaciones y por reducción módulo D. Esto contradice 3.

Pero el subgrupo de múltiplos de q es cíclico de orden impar $m=D/q$. Al estar q acotado y D tender a infinito, §3 da $\gg D^2$ ternas como las que se acaban de excluir. Así 3 implica 1.

## 5. Orden de magnitud ajustado

Para todo $D\ge2$ el mínimo número total de inversiones simultáneas en la ventana entre los órdenes sin cuaternas que contienen las $D-1$ prescritas es
$$
                              \Theta(D^2/q)
$$
con constantes absolutas. Incluso para la cota inferior basta exigir, salvo $cD$ excepciones, las dos desigualdades del punto 3 de §1 con márgenes $cD/q$, para una constante absoluta $c>0$ suficientemente pequeña.

La construcción de §2 ya da la cota superior. Sea $m=D/q$, impar. La prueba para q igual a uno en §§3–4 funciona en $[-3m,3m]$. Los cuatro términos iniciales están en esa ventana y también el resultado del cálculo del cuarto término tras escoger las copias. Por contradicción con una sucesión de constantes tendiendo a cero, existen $c_0>0$ y $m_0$ tales que para todo impar $m\ge m_0$, si salvo $c_0m$ excepciones entre 1 y $m-1$ se cumplen las dos desigualdades con margen $c_0 m$ en el orden de esa ventana sin cuaternas, hay al menos $c_0m^2$ inversiones simultáneas.

Para $m\ge m_0$ aplicar este resultado en cada progresión de etiquetas $r+qj$ con $0\le r<q$ y $-3m\le j\le3m$. Está en la ventana inicial y respeta los signos de los índices j no nulos. Para $1\le j<m$, el valor $x=r+qj$ está entre 1 y $D-1$, y las cuatro copias en esa progresión corresponden a la exigencia global de paso D. Al restringir un orden los aumentos positivos de rango no crecen. Con $c\le c_0/2$, en al menos la mitad de los residuos hay a lo sumo $c_0m$ excepciones. Sumar las inversiones simultáneas de cada uno, que son distintas. Esto da $\gg qm^2=D^2/q$.

Si $m<m_0$, imponer además $c<1/m_0$ y $c\le1/4$. El margen en los rangos originales es menor que uno. Cada pareja no excepcional da una inversión simultánea exacta, luego hay al menos $D-1-D/4\ge D/4\gg D^2/q$. Esto incluye $m=1$. Esta prueba también recupera el sentido necesario de §1 para cualquier subsucesión con q acotado sin usar el último párrafo de §4.

El [comprobador de ventanas](../../experiments/195/periodo.py) ejecutado con `python3 experiments/195/periodo.py` recorre D desde 2 hasta 64, los tres cambios de representante, las dos orientaciones de las cuaternas en la construcción y las inversiones prescritas. La lista impresa es el coste total en orden de D. Por ejemplo, para $D=61,62,63,64$ da $1847,956,1975,63$. Son recuentos de la construcción y no afirman optimalidad de su constante. [Revisión](../review-195-ternas.md) y [alcance formal](lean.md).

La [segunda lectura](../review-195-periodo.md) incluye el recuento ajustado de §5 para cada D.
