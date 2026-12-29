# Dispersión uniforme hasta grado raíz de p

29 de diciembre de 2026 UTC. Se precisan las dependencias de grado en [Jordan](jordan.md), [ramificación](ramificacion.md) y [curvas](curvas.md). Dos observaciones de las revisiones contribuyen a esta versión. La cuenta afinada de las plazas excepcionales procede del [dictamen 17](../review-1159-17.md), y el [dictamen 18](../review-1159-18.md) señala un primer rango de crecimiento del grado cuando p está sujeto a una congruencia.

## Teorema

Sean p primo suficientemente grande y $q=p^{p-1}$. Tomar cualquiera de los planos de André sobre $\mathbf F_q^2$ en los que las clases de norma a $\mathbf F_p^*$ se asignan biyectivamente a las torsiones. Si S tiene tope C en sus rectas y $1\le D\le\sqrt p$, para todo polinomio no nulo de grado total D y todo par de enteros no negativos a y b,
$$
       |\{(x,y)\in S\cap\mathbf F_q^2:F(x^{p^a},y^{p^b})=0\}|
                      \le (2+o(1))\frac{CDq}{p}.                       \tag{1}
$$
El error es uniforme en todos los parámetros. No hay restricción de congruencia sobre p.

En particular, si C es fijo y se quiere contener un bloqueador de ese tope, con la posible excepción de $o(q)$ puntos, en una colección de curvas de grados individuales a lo sumo $\sqrt p$, la **suma** de los grados debe ser al menos $(1-o(1))p/(2C)$, incluso permitiendo distintas potencias de Frobenius para cada curva. No se aporta una cota superior para los grados necesarios para cubrir un bloqueador arbitrario.

## 1. Escoger la torsión tras mirar las simetrías

Como en [curvas, §1](curvas.md#1-coordenadas-y-reducción), tratar primero una curva absolutamente irreducible sobre $\mathbf F_q$ y cambiar las dos coordenadas. En el resto de la prueba D es su grado exacto. Las rectas y las hipérbolas trasladadas ya satisfacen la cota, con estimaciones uniformes. En los demás casos podemos tomar $2\le m=\deg(x)\le D$ y $1\le\deg(y)\le D$ en la normalización, tras permutar coordenadas si es preciso.

Escribir $k_0=\overline{\mathbf F}_p$, y M para el cuerpo de descomposición sobre $k_0(x)$ de la ecuación en y. Sea $\Gamma$ el grupo de transformaciones afines de la variable y con coeficientes en $k_0$ que permutan las m raíces. Poner $h=|\Gamma|$. Como se comprobó en [Jordan, §1](jordan.md#1-pendientes-y-multiplicadores), la acción es libre y $h\mid m$. Las permutaciones de Galois conmutan con esta acción por fijar las constantes. Por consiguiente, para $B=[M:k_0(x)]$,
$$
                     B\le m!,\qquad B\le m^{m/h}.                      \tag{2}
$$
La segunda cota sale eligiendo una raíz en cada órbita de $\Gamma$ y observando que sus imágenes determinan todas las demás.

Sea $u=1$ si $h=1$ y $u=\operatorname{ord}_h(p)$ en otro caso. Elegir s como el mayor múltiplo de u que no exceda $\lceil D/2\rceil$, si lo hay. Si no, tomar $s=u$. Entonces
$$
     D/4\le s\le D,\qquad R=p^s,\qquad h\mid R-1 .
$$
En efecto, si u no supera la mitad de $\lceil D/2\rceil$, el redondeo hacia abajo pierde menos de esa mitad. Si la supera basta ya u. Si $s>\lceil D/2\rceil$ necesariamente $h=m$, pues de otro modo $u\le h\le m/2\le D/2$. Las torsiones s están disponibles por $s<p-1$.

## 2. Grados y proporcionalidad de las ramas

Se verifica uniformemente que
$$
                            D^2 B=o(R).                               \tag{3}
$$
Si $h\le2$, $u=1$ y $s=\lceil D/2\rceil$. En este caso
$$
           B\le D!\le D^D 2^{-\lfloor D/2\rfloor}
                    \le p^{D/2}2^{-\lfloor D/2\rfloor}.
$$
Así el cociente de (3) tiende a cero para grados crecientes y también para grados acotados por la cota factorial original. Para $h\ge3$ sirve $B\le D^{D/3}\le p^{D/6}$ por (2), mientras que $s\ge D/4$.

Los grados de x y de las raíces $y_i$ en M son a lo sumo $D B$. Las derivadas $y_i'$ y sus cocientes tienen grados $O(D^2 B)$ por la ecuación implícita. Por (3), una razón no constante de derivadas no puede ser una potencia de orden $R-1$ en M.

El otro uso de las derivadas en [ramificación, §2](ramificacion.md#2-independencia-en-el-cuerpo-de-funciones) requiere comparar con p y no con R. Si $y_i'=\nu y_j'$ para $\nu\ne0$ constante e índices diferentes, considerar la diferencia $y_i-\nu y_j$ en el subcuerpo $k_0(x,y_i,y_j)$. La extensión sobre la rama individual tiene grado a lo sumo $m-1$ porque una raíz ya está dada. En ese subcuerpo cada una de las dos funciones y tiene grado a lo sumo $D(m-1)<p$. En cualquier plaza el orden de polo de la diferencia no supera el máximo de los dos órdenes, por lo que también es menor que p. La derivada respecto de x es cero y el subcuerpo es separable sobre $k_0(x)$. Un polo de una función de diferencial nula tendría orden divisible por p. Al carecer de polos, la diferencia es constante.

Así se mantienen los dos pasos de independencia sobre $\mathbf F_R$ de [Jordan, §1](jordan.md#1-pendientes-y-multiplicadores). En el primero basta $h\mid R-1$ porque los multiplicadores de todas las simetrías pertenecen a $\mathbf F_R^*$. La prueba posterior por vectores propios no necesita que el número de raíces sea fijo.

## 3. Número de puntos excepcionales

Las exclusiones básicas de fibras cuestan $O(D^3)$ puntos P, pues el género de la normalización es $O(D^2)$, los grados de las proyecciones son a lo sumo D y la ramificación de ambas es moderada por $D<p$. Los puntos sobre el infinito se acotan por D contando ramas por su intersección con la recta del infinito. Los puntos singulares planos pueden acotarse por $O(D^2)$ vía Bézout y las fibras tienen tamaño a lo sumo D.

Si $s\le\lceil D/2\rceil$, usar el control de [ramificación, §3](ramificacion.md#3-especialización) en la forma siguiente. Sea J el cuerpo que adjunta a M las raíces $\beta_i^{R-1}=y'_i$ de todas las ramas salvo la distinguida de índice cero. Cada combinación no trivial sobre $\mathbf F_R$ de los $(y_i-y_0)/\beta_i^R$ tiene a lo sumo $O(D^3 B[J:M])$ ceros, por los grados anteriores y $R/(R-1)\le2$. Basta ensayar coeficientes proyectivos y por ello hay a lo sumo $2R^{m-2}$ combinaciones. En una plaza de M sobre una fibra admisible todos los $y'_i$ son unidades. Cada ecuación de las raíces se descompone en el completado, pues el cuerpo residual es algebraicamente cerrado y $R-1$ es primo con p. Por tanto hay $[J:M]$ plazas sobre ella. Si en la primera se pierde la independencia, se pierde en todas, ya que las elecciones de las raíces sólo modifican los escalares por factores en $\mathbf F_R^*$. Dividiendo el total de ceros por $[J:M]$ y multiplicando, incluso con holgura, por D para pasar de valores de x a puntos, se obtiene el límite
$$
                      O(D^3+D^4 B R^{m-2}).                            \tag{4}
$$

Si $s>\lceil D/2\rceil$, se sabe que $h=m$. No hace falta entonces pagar el segundo término de (4). Todas las raíces son imágenes afines de $y_0$ mediante simetrías del grupo. El grupo tiene un punto fijo constante c, obtenido promediando la órbita de cero porque $p>h$. Por tanto $y_i-y_0=(\nu_i-1)(y_0-c)$ y $y'_i=\nu_i y'_0$, con $\nu_i$ distintos en $\mathbf F_R^*$. Tras especializar en una fibra admisible $y_0-c\ne0$, pues en caso contrario coincidirían todas las raíces. Tomar una raíz $\beta_0^{R-1}=y'_0$, y $\beta_i=\mu_i\beta_0$ con $\mu_i^{R-1}=\nu_i$. Los escalares de las otras ramas son un factor común no nulo por $(\nu_i-1)\mu_i^{-R}$. Son independientes sobre $\mathbf F_R$ ya que los $\mu_i^{-R}$ tienen valores propios distintos $\nu_i^{-1}$ bajo la potencia R. Basta por ello la exclusión básica.

En ambos casos la cantidad de excepciones es a lo sumo
$$
                           p^{p/2+O(\sqrt p)} .                        \tag{5}
$$
En efecto, al usar el segundo término de (4), $s(m-2)\le(D+1)(D-2)/2\le p/2$ y $B\le D!\le p^{D/2}$.

## 4. Uniformidad de las acciones y del recuento

En [Jordan, §2](jordan.md#2-un-grupo-de-traslaciones-con-soporte-de-tamaño-r) la traza del uno sigue siendo no nula porque $s<p$. Para fijar individualmente las ramas de los polos pequeños, en vez de elevar a $D!$ elevar al producto de sus índices de ramificación, o a uno si no hay ninguno. Su suma es $L\le D$, luego el producto es a lo sumo $2^D$. El multiplicador conserva orden al menos $(R-1)/2^D>p^{s/2}-1$ para p grande uniformemente por $s\ge D/4$. Así no pertenece a un subcampo propio. En la prueba de primitividad las cotas $O(D^2)$ para la ramificación en valores finitos no nulos son $o(R)$ y $m+D/R<p$. En el paso inductivo $L\le D\le\sqrt p$ garantiza todavía que en el rango $1\le j\le p/2$ la congruencia $j\equiv L-1\pmod p$ sólo permite $j=L-1$. La prueba de transitividad se aplica sin otros cambios.

Elegir
$$
      k=\left\lfloor \frac{(p-1)/2-p/\sqrt{\log p}}s\right\rfloor,
      \qquad j=k-1 .
$$
Entonces $k\sim p/(2s)$ uniformemente porque $s\le\sqrt p$. En la prueba de [curvas, §3](curvas.md#3-género-de-la-cubierta-y-conteo), el grado final M de la cubierta es a lo sumo $p(DR+D)^j$, su género a lo sumo $D(j+1)M$ y el número de valores de la base por retirar es $O(D^3+DR)$ por Riemann–Hurwitz y las ramas sobre singularidades. De $\log(2D)/s=O(1)$ se deduce
$$
      \log(M/\sqrt q)\le -p\sqrt{\log p}+O(p).
$$
El coste relativo total $O((D(j+1)+D^3+DR)M/\sqrt q)$ sigue siendo $o(1)$, pues $\log R=O(\sqrt p\log p)$. Para los puntos excepcionales de (5), incluidos los singulares si hace falta, la cota de Bézout por recta torcida es DR. Su contribución relativa al total de pesos queda acotada por
$$
      p^{p/2+O(\sqrt p)}(DR)^j/q
          \le\exp(-p\sqrt{\log p}+O(p+\sqrt p\log p))=o(1).
$$
La estimación de Hasse–Weil para la curva inicial también es uniforme, con error $O(D^2\sqrt q+D^3)$ frente a q. Repitiendo el recuento por rectas se obtiene $(1+o(1))Cq/k\le(2+o(1))CDq/p$ para cada componente absolutamente irreducible de grado D definida sobre el cuerpo base.

Sumar usando el grado individual en cada componente conserva (1). Las componentes no definidas sobre $\mathbf F_q$ sólo aportan puntos comunes con una componente conjugada distinta, en total $O(D^2)$ por Bézout. Esta pérdida queda absorbida por el término de error si $C\ge1$, y si $C=0$ el resultado es inmediato. Esto concluye la prueba. $\square$
