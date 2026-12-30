# Revisión de la parte polinómica y el resto

30 de diciembre de 2026 UTC. No detecto objeciones en [resto](677/resto.md) §§1–4, incluida la mejora por centrado.

1. A la izquierda del corte se pegan las dos ramas por la integridad de j. El polo del infinito queda cancelado al restar Q y las ramificaciones finitas tienen valores acotados. La orientación en la cara superior da el signo negativo del núcleo para $f-Q$, de ahí el positivo para E. Cambiar $v$ a $k+1-v$ invierte los k factores y cambia $\lfloor v\rfloor$ a $k-\lfloor v\rfloor$ fuera de enteros. Para la suma de dos recíprocos de potencia r, la derivada del término a la izquierda domina en valor absoluto. Para la diferencia ambas contribuciones son decrecientes. Además, donde cabe el siguiente índice, $v<(k-1)/2$, suficiente para el descenso estricto de W. Los senos negativos de cada período cancelan los positivos en idéntico orden y no hay riesgo con el último término porque se completa con peso cero. El caso $k=2$ admite la mitad de los z. Se obtiene positividad estricta para cada orden a y el control del peso inicial da los dos límites de (1).
2. Los primos ajenos a d dividen el numerador binomial con cada multiplicidad requerida por $c!$ contando por progresiones módulo cada potencia. Las partes apoyadas sobre d se controlan por el multinomial entero, también si sobra masa. En el centrado las parejas simétricas dan el cuadrado de cada desplazamiento y el desplazamiento cero de longitud impar se absorbe en $y^j$. Se limpia la misma parte polinómica por unicidad, justificando el mcd. Las dos partes de la diferencia aritmética son positivas y $BE(n)>AE(m)$ por el orden de A,B y el descenso estricto. Para el uso de los mcm se necesita el límite del numerador reducido de la razón de productos. La primera desigualdad de (2) es independiente de ese insumo.
3. En [P677Tail](../lean/Erdos/P677Tail.lean) signs aplica abel con $w_i=U_{i+1}$ para $0\le i<n$, $w_n=0$, y s las sumas iniciales desde uno. Se presupone $n>0$, válido sobre los z de contribución positiva. Para difference se toman $U=E(n),V=E(m)$, $p=Q(n),q=Q(m)$ y $f=f(n),g=f(m)$ con D entero limpiador. La hipótesis de integralidad se aporta externamente. No repetí Lean. Ejecuté [resto.py](../experiments/677/resto.py) con aserciones, reproduciendo 242 partes polinómicas y 1210 casos exactos. La recurrencia de coeficientes se lee en $d P X'=P'X$ y el control de derivada compare $Q'$ con $P^{1/d}P'/(dP)$. La raíz entera inferior para la cota superior sólo fortalece el ensayo.

## Otra limpieza del denominador

Puede tomarse además el mcd con
$$
            D''=\prod_{\ell\mid d}\ell^{\lfloor j\ell/(\ell-1)^2\rfloor}
                  \le (C\log(2d))^j
$$
con C absoluto y producto por primos. Desarrollar la serie formal de la raíz en el parámetro $z=1/x$ mediante
$$
    \exp\!\left(\sum_{i\ge1}(-1)^{i-1} z^i
                    \frac{\sum_{r=1}^k r^i}{di}\right).
$$
Para $\ell\mid d$, $e=v_\ell(k)\ge1$, la suma de potencias es múltiplo de $\ell^{e-1}$. En efecto en un bloque módulo $\ell^e$ la suma es congruente a $\ell$ veces la suma en un bloque módulo $\ell^{e-1}$, módulo $\ell^{e-1}$, y se induce desde $e=1$. Si $\ell-1\nmid i$ es múltiplo de $\ell^e$ al permutar el bloque por una unidad de orden $\ell-1$ módulo $\ell$. Para un término con $m_i$ apariciones del sumando de grado i se paga, incluyendo $v_\ell(m_i!)$, a lo sumo
$$
 m_i(1_{\ell-1\mid i}+v_\ell(i)+1/(\ell-1))
                       \le i m_i \ell/(\ell-1)^2 .
$$
Para la última comparación, con $a=v_\ell(i)$ usar $i\ge(\ell-1)\ell^a$ en el caso de divisibilidad e $i\ge\ell^a$ en el otro. Sirven $\ell^a\ge1+a(\ell-1)$ y $\ell\ge2$. Sumar $i m_i\le j$. Los demás primos ya quedan controlados por la nota. Para la estimación final separar los primos hasta $Y=\max(2,\log d)$, donde $\sum_{\ell\le Y}\ell\log\ell/(\ell-1)^2\le\log Y+O(1)$ por Mertens y convergencia de la corrección. El resto aporta $O(\log d/Y)$ antes de multiplicar por j.
