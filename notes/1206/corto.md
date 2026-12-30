# Cómputo de colisiones con separación pequeña

30 de diciembre de 2026. [Fuentes](frontera.md). Usaré como entrada el cálculo aritmético de [Koch, v2, §2, hasta (1)](https://doi.org/10.5281/zenodo.25694385) con sus tres cocientes de Davis y Codex. Preciso aquí una variante para la aplicación a [listas](listas.md).

Sean $a<b<c<d$, $a^3+d^3=b^3+c^3$, $d\in[X,2X)$ y $b\le Y$, con $X^{.98}\le Y\le2X$. Si $X^{-.05}\le U\le1$, el número de estas cuaternas con $b-a\le UY$ es
$$
             \ll U^{2/3}Y^{4/3}(\log X)^2.                        \tag{1}
$$

## Primitivas

Primero contar primitivas, permitiendo en este paso $X^{.97}\le Y\le2X$, $X^{-.06}\le U\le1$. Escribir $\lambda=Y/X$. Sean $u_i/v_i$ los cocientes reducidos de [cónicas §1](conicas.md), en el mismo orden. Se tiene por Koch y Davis $v_1v_2v_3\ll X^2$, $u_1/v_1\ll\lambda^2$. Además
$$
  r=b-a-(d-c)
    =(b-a)\frac{d^2+dc+c^2-b^2-ab-a^2}{d^2+dc+c^2}
    \ll (b-a)(c-a)/X,
$$
ya que $d-a<2(c-a)$. Luego $1-u_i/v_i\ll U\lambda$ para $i=2,3$ al dividir r por $c-a$ o $b+c$ respectivamente.

Usar ahora los cortes
$$
 V_1=C X^{2/3}\lambda^{-1/3}U^{1/3},\qquad
 V_2=V_3=C X^{2/3}\lambda^{1/6}U^{-1/6}.
$$
Su producto sigue siendo $C^3 X^2$, así que se puede cargar cada cuaterna a algún $v_i\le V_i$. Para un cociente u/v la estimación de la cónica usada por Koch es
$$
 \ll \tau(uv(v^3-u^3))
       \left(1+\frac X{(uv(v^3-u^3))^{1/3}}\right).
$$
Incluso omitiendo las restricciones de proximidad en el segundo término, para cada v se tiene
$$
 \sum_{0<u<v}(uv(v^3-u^3))^{-1/3}
   \le v^{-1}\sum_{0<u<v} (u(v-u))^{-1/3}\ll v^{-2/3}.
$$
Su coste total es $X^{1+o(1)}(\max_i V_i)^{1/3}$. Como $V_i\le X^{.69}$ para X grande y $U^{2/3}Y^{4/3}\ge X^{1.25}$, es admisible.

Para el primer término los rectángulos tienen lados proporcionales a $V_1,\lambda^2 V_1$ en $(v,u)$ y $V_i,U\lambda V_i$ en $(v,v-u)$ para $i=2,3$. Ambas áreas son $\asymp U^{2/3}Y^{4/3}$. Los lados siguen en $[X^{1/9},X^{7/9}]$. No cambia la forma binaria ni la condición de que los primos congruentes a dos módulo tres tengan valoración par en u y en v. Por la misma aplicación de de la Bretèche y Tenenbaum, (1.11), y su producto de Euler de Koch §2 se paga a lo sumo el área por $O((\log X)^2)$.

## Factor común

Para un mcd $m\le X^{1/6}$ aplicar la cuenta primitiva a $X/m,Y/m,U$. Se verifican las condiciones ampliadas porque $X/m\ge X^{5/6}$ y el cociente $\lambda$ no cambia. Sumar $m^{-4/3}$. Para los restantes m basta el recuento (1) de Koch sin exigir proximidad, de coste agregado
$$
 \ll Y^{4/3}(\log X)^2 X^{-1/18}.
$$
Los cortes acotados se incluyen aumentando la constante, y esta pérdida es admisible. Queda probada (1).

Cuando X no es diádico, el uso de la cuenta global (1) de Koch admite cubrir $[X,2X)$ por dos intervalos diádicos y recortar el tope Y al extremo superior respectivo. La cuenta primitiva previa sólo depende de la magnitud de la altura.
