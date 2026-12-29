# La cota sin límite en el número de bloques

29 de diciembre de 2026 UTC. Consecuencia de [los cuatro techos](cuatro.md) para [Erdős 644](https://erdosproblemaday.com/problem/644).

Sean H una familia completa de perfiles con $P_7$ y rango a lo sumo k. Sean $m$ y $b_0$ el máximo y el mínimo de los tamaños de sus bloques no vacíos. Supóngase que en cada bloque todo miembro usa como máximo cuatro quintos de los puntos disponibles y $b_0\ge10$. Entonces
$$
              \tau(H)\le \tfrac34 k+m +\frac{18k}{b_0-1}.             \tag{1}
$$
En particular se obtiene el coeficiente conjeturado si $m=o(k)$ y $b_0\to\infty$. Tanto el número de bloques como el número de coordenadas positivas por miembro pueden crecer arbitrariamente dentro de estas condiciones. El alcance está limitado a perfiles completos y a la hipótesis de cuatro quintos.

En cada bloque de n puntos se trabaja otra vez con $N=n-1$ y $H_0=h/N$. Se tiene $H_0\le 8/9$ y $z=1-H_0\ge1/9$. En este caso no es preciso excluir el punto previo de cada bloque de forma automática. Toda demanda ya es a lo sumo N. Si el techo es gratuito, no se paga nada. Si no lo es, el costo vuelve a estar acotado por $Np+3/2$.

Sean d y a las dos primeras demandas normalizadas, de modo que $d+2a\le 2$. Para ello la elección de a sólo compra cuando $d/2>z$. En cualquiera de las elecciones de la prueba de [cuatro techos](cuatro.md), tanto esa compra como una compra posterior requieren
$$
                        a+d>2z\ge2/9.
$$
Para la segunda elección basta mirar d. Para las cuatro finales, si $d\le2z$, el único precio posible requiere $a+d/2>2z$. Cuando $d>2z$ ya está comprobado. El número de bloques con $a+d>2z$ es a lo sumo $9k/(b_0-1)$, pues $\sum_i N_i(a_i+d_i)\le2k$. La segunda elección, antes de conocer a, cuenta sus compras con el mismo límite usando sólo d.

En los bloques sin compra el precio es cero y no se necesita el suplemento de la parte positiva en (4) de aquella nota. En cada bloque con compra entre las cuatro filas se puede añadir medio punto al precio medio multiplicado por N, ya que $5h-4N\le4$. El equilibrado por parejas sigue teniendo error a lo sumo m. Sumando los $3/2$ de redondeo por compra se obtiene
$$
                  \tau(H)\le \tfrac34 k+m+18k/(b_0-1),
$$
que es (1). La reconstrucción final y la reducción al absurdo son las mismas del argumento de cuatro techos. ∎

La [revisión](../review-644-3.md) también examina un ajuste de la constante mediante costos enteros. El enunciado de esta nota utiliza la cota demostrada directamente aquí.
