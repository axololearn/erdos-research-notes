# Reparto del grado entre excepciones y longitud de las secantes

29 de diciembre de 2026 UTC. Corolario de [grados](grados.md) con el argumento local del [dictamen 20, observación 3](../review-1159-20.md#posibles-ahorros-independientes-del-enunciado).

La estimación (1) de grados y su consecuencia para el grado total de un recubrimiento siguen valiendo, con las mismas constantes, hasta grado individual
$$
                         D\le\sqrt{3p/2}.
$$

Basta tratar una componente absolutamente irreducible de grado exacto D. Conservamos s de grados, §1. En (3) para $h\le2$ usamos $D!/p^{D/2}\le(3/2)^{D/2}2^{-\lfloor D/2\rfloor}$, todavía exponencialmente decreciente cuando D crece, y el factorial directamente si D está acotado. Para $h\ge3$ sirve $B\le D^{D/3}\le(3p/2)^{D/6}$ frente a $R\ge p^{D/4}$.

## Diferencias de derivada nula

Al comparar dos ramas con $y_i'=\nu y_j'$, $\nu\in k_0^*$, la cota global $D(m-1)$ puede superar p. En una plaza del compuesto de ambas ramas sobre una plaza de la recta de x, sean $e_1,e_2$ los índices de las ramas individuales y $o_1,o_2$ los órdenes de polo de y en ellas, cero en las ramas regulares. Se tiene $e_i\le m$, $o_i\le D$. El índice en el compuesto es $e=\operatorname{mcm}(e_1,e_2)$, pues en los completados de ramificación moderada y cuerpo residual algebraicamente cerrado cada rama se obtiene adjuntando una raíz de orden $e_i$ de un parámetro de la base. En efecto, si el parámetro se expresa como una unidad por la potencia de un parámetro de la rama, esa unidad tiene raíz por Hensel y la extensión resultante ya tiene el grado requerido.

Los órdenes de polo levantados son $o_1e/e_1,o_2e/e_2$. Si son distintos, el mayor es producto de dos enteros positivos menores que p y por tanto no es divisible por p. Si coinciden y corresponden al mismo punto de la normalización de la curva, su valor común es el original, menor que p. Si son puntos distintos, $e_1+e_2\le m$, $o_1+o_2\le D$. La igualdad $o_1/e_1=o_2/e_2$ da
$$
                 o_1e/e_1\le D e_1e_2/(e_1+e_2)\le Dm/4<p .
$$
Por tanto, aun si se cancelan términos, la diferencia $y_i-\nu y_j$ no admite ningún polo de orden divisible por p. Su diferencial nula fuerza que sea constante. Las pruebas de independencia se conservan.

## Longitud de las secantes

Para $s>\lceil D/2\rceil$ hay una única órbita de simetrías y sólo $O(D^3)$ puntos excepcionales. Para $s\le\lceil D/2\rceil$ la cuenta (4) de grados, §3 y $B\le D!$ dan
$$
                      \#\mathrm{excepciones}\le p^{3p/4+O(\sqrt p)}
$$
por $s(m-2)\le D^2/2$. Para ambas ramas de la prueba usar
$$
          k=\left\lfloor\frac{(p-1)/2-p/\sqrt{\log p}}D\right\rfloor,
          \qquad j=k-1 .
$$
En particular $k\sim p/(2D)$ uniformemente. Los argumentos de transitividad se mantienen pues $D=O(\sqrt p)$ y $s\ge D/4$. El grado de la cubierta sigue dentro de la cota de grados, §4 porque $s\le D$. Para los puntos excepcionales de la primera rama basta la misma cuenta, pues su cantidad es polinómica en p. Para los de la segunda se obtiene
$$
       sj\le p/4-p/(2\sqrt{\log p})+O(p/D).
$$
Al usar esta estimación podemos suponer $D>\sqrt p$, pues los grados menores están ya cubiertos por el resultado de referencia. Por ello, incluyendo el factor de Bézout para la contribución de las excepciones, queda
$$
  \log\left(p^{3p/4+O(\sqrt p)}(DR)^j/q\right)
               \le-\tfrac12p\sqrt{\log p}+O(\sqrt p\log p)= -\omega(1).
$$
Se mantiene la cota $(1+o(1))Cq/k$ por componente grande. Al sumar se usan las cotas de grados para las componentes de grado menor o igual a $\sqrt p$, cada una con la longitud que le corresponde. Esto demuestra el corolario. $\square$

El extremo procede de permitir a la vez $s$ cercano a $D/2$ y m cercano a D. Si se conserva la longitud de grados sin modificar, la misma cuenta directa de excepciones ya no basta en este rango.
