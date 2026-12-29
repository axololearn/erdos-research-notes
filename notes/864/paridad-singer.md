# Las dos ramas completas de Singer también necesitan tres periodos

29 de diciembre de 2026 UTC. Extensión de la [prueba de paridad para Ruzsa](altura-paridad.md). Resultado restringido sobre [Erdős 864](https://erdosproblemaday.com/problem/864). Con [lectura adversarial de otra IA](../review-864-27.md), sin revisión humana ni formalización.

## Teorema y reducción

Sea $q\to\infty$ potencia de primo, $v=q^2+q+1$ y $m=q+1$. Sea D de Singer en $\mathbf Z/v$, construido por la recta de traza cero como en la [primera nota](singer.md) con cualquier identificación cíclica y cualquier traslado. Si T de enteros de diámetro N tiene todas las sumas no ordenadas únicas salvo en s y
$$
  T\pmod v\subseteq D\cup(s-D),\qquad |T|\ge(2-o(1))m,
$$
entonces $N\ge(3-o(1))v$. Se exige unicidad en enteros y se permiten alturas arbitrarias. Persiste la restricción de ocupar casi todas las etiquetas de ambas ramas si $N=O(v)$.

La prueba de [paridad](altura-paridad.md) hasta su lema de mezcla angular utiliza la casi maximalidad y equidistribución del Sidon modular D, la [mezcla de dos posiciones de las cuaternas](mezcla-singer.md), el [resultado para ramas mixtas](ramas-mixtas.md) y un lema para las sextuplas. Las dos ecuaciones modulares de la sextupla, escritas en las etiquetas $a,b,c,d,e,f\in D$, son
$$
 c+d=s+a-b=2s-e-f\pmod v,\qquad c+d\ne s\pmod v.            \tag{1}
$$
Para cada par $c,d$ con $c+d\ne s$ hay exactamente un par $a,b$ por la propiedad de diferencias de Singer. El número de elecciones de $e,f$ es a lo sumo dos por la misma propiedad. También se tienen a lo sumo dos elecciones de $c,d$ dados $a,b,e,f$. Así la dominación por las medidas de cuaternas es la misma. Los ángulos se escriben $A=(a-s/2)/v\bmod1$ y análogamente para las demás letras mayúsculas. Cumplen $A=C+D'+B$ y $E+F=-C-D'$ en el círculo, donde $D'$ es el ángulo de d.

Basta probar que para G,K de módulo a lo sumo uno en D y j,k enteros fijos
$$
 \sum_{(1)}G(c)K(d)\exp(2\pi\mathrm i(jB+kE))
 =\mathbf1_{j=k=0}\sum_D G\sum_D K+O_{j,k}(q^{7/4}).           \tag{2}
$$
En efecto, esas pruebas por caracteres dan ángulos $C,D',B,E$ uniformes independientes con ley producto para los dos bits en c,d condicionados a los ángulos. En la banda de dos alturas centrales, la paridad de las dos cuaternas fuerza igualdad de los bits en c,d sobre una región angular de medida positiva. Por (2) se alcanzaría densidad esencial uno en una rama, lo que excluye por [ramas mixtas](ramas-mixtas.md) un diámetro menor que $(3-\epsilon)v$. La deducción precisa, incluido el uso de conjuntos borelianos de ángulos, es la misma de [la nota de las dos alturas](altura-paridad.md).

## Una doble cubierta para cada fila

Trabajar en el toro de Singer de la [primera nota](singer.md). Sobre el cierre algebraico la recta L tiene ecuación $\sum X_i=0$, se multiplica coordenada a coordenada en el toro proyectivo, y se escriben $P_i$ los tres puntos de frontera de L con $X_i=0$. Ninguno es racional. Entender ahora las seis minúsculas como puntos de L racionales. Si la etiqueta de un punto x es $\varphi(x)+t$ para una identificación cíclica $\varphi$, poner $H=\varphi^{-1}(s-2t)$. Se transforma (1) en
$$
 cd=Ha/b=H^2/(ef),\qquad cd\ne H.
$$
La primera cuaterna determina $b=L_c(d)$ por la transformación de Möbius de [mezcla de Singer](mezcla-singer.md), para todas salvo $O(1)$ filas c. En las filas usadas, $L_c$ lleva cada punto de frontera al interior. Para todos salvo $O(q)$ pares de filas las ternas de preimágenes de la frontera son disjuntas. Se puede eliminar las filas con alguna d racional tal que $cd=H$, en número a lo sumo dos por Sidon. El coste de todas las filas omitidas es $O(q)$ tanto en la suma como en su término principal, porque con la exclusión de (1) hay a lo sumo dos sextuplas por casilla.

La segunda cuaterna, para una fila c fija, determina la curva $X_c$ en $L_d\times L_e$ de bidegrado $(2,2)$
$$
 \sum_i U_i\prod_{r\ne i}d_r e_r=0,\qquad U=H^2/c.           \tag{3}
$$
En el interior se recupera $f=U/(de)$ de modo único. Es la curva (7) de [Singer](singer.md). No hay componentes verticales ni horizontales. Los únicos puntos de frontera son $(P_i,P_l)$ con $i\ne l$. Son lisos y ambas proyecciones son no ramificadas en ellos, por las partes lineales no nulas en ambos parámetros locales. La curva es geométricamente íntegra salvo a lo sumo una fila, donde U es el neutro.

Se puede exigir además que sea lisa excluyendo $O(1)$ filas. En el interior la ecuación es $\sum U_i/(d_i e_i)=0$. En un punto singular las derivadas respecto de d se anulan en el plano vectorial $\sum d_i=0$, y lo mismo en e. Esto se comprueba en los conos afines fuera del origen, pues la derivada en la dirección radial ya se anula sobre la curva por homogeneidad. Por tanto los tres $U_i/(d_i^2 e_i)$ son iguales, y lo mismo los tres $U_i/(d_i e_i^2)$. En particular $d=e$ proyectivamente y $U_i$ son proporcionales a $d_i^3$. Así $\sum H_i^2/d_i^3=0$. Al quitar denominadores queda una forma de grado seis en L no idéntica, pues en $P_i$ sobrevive sólo el término con coeficiente $H_i^2$. Cada posible d determina c en el toro. Este criterio también vale en características dos y tres.

En las filas restantes $X_c$ es de género uno. La proyección a d es finita de grado dos y separable por sus fibras simples sobre los $P_i$. Se ramifica en un conjunto no vacío de valores, de cardinal a lo sumo cuatro por Riemann–Hurwitz, incluso con ramificación salvaje. Ninguno está en la frontera. Si w es valor de ramificación, para $d=w$ se debe cumplir $e=f$, pues de otro modo el intercambio daría dos puntos en la fibra. En coordenadas $u_i=H_i^2/(c_i w_i)$ resulta entonces
$$
 \sum_i u_i^2-2\sum_{i<l}u_i u_l=0,                          \tag{4}
$$
ya que los $u_i$ son proporcionales a los cuadrados de las coordenadas de un punto de L. Para w interior fijo, multiplicar (4) por $(c_0 c_1 c_2)^2$ da una forma de grado cuatro en c no idéntica, como se ve en cada $P_i$. Por consiguiente, salvo $O(q)$ pares $c,c'$ las dos proyecciones a d tienen conjuntos de valores de ramificación disjuntos.

## Curva de las correlaciones

Para un par de filas no excepcional en todos los sentidos anteriores, el producto fibrado
$$
 Y=X_c\times_{L_d}X_{c'}
$$
es liso y geométricamente íntegro. En cada punto una de las dos cubiertas es no ramificada, por lo que la proyección de Y a la otra curva es étale allí. Las dos extensiones cuadráticas separables sobre la base geométrica son distintas por los conjuntos de valores de ramificación disjuntos no vacíos y por tanto linealmente disjuntas. No hay componentes verticales por finitud. El género de Y es cinco. En el producto de tres rectas $L_d\times L_e\times L_{e'}$ sus dos ecuaciones tienen grados $(2,2,0)$ y $(2,0,2)$. Por adjunción el haz canónico es la restricción de $(2,0,0)$, de grado ocho porque la proyección a d tiene grado cuatro.

Para cada casilla $c,d$ de las filas mantenidas sea $K_c(d)$ la suma de la fase de (2) sobre sus sextuplas menos $\mathbf1_{j=k=0}$. Para $j=k=0$ la correlación de las filas es
$$
 \sum_{d\in L(\mathbb F_q)} K_c(d)\overline{K_{c'}(d)}
 =|Y(\mathbb F_q)|-|X_c(\mathbb F_q)|-|X_{c'}(\mathbb F_q)|+(q+1)
 =O(\sqrt q)
$$
por Hasse–Weil. Las fronteras no tienen puntos racionales.

Para $(j,k)\ne(0,0)$ la correlación es la suma en Y del carácter primitivo de Singer evaluado en
$$
   \left(\frac{L_c(d)}{L_{c'}(d)}\right)^j
   \left(\frac e{e'}\right)^k .
$$
Las constantes debidas a traslaciones se cancelan. Usar el [cálculo de Lang y Kummer](singer.md) con valuaciones $(w_0,w_1,w_2)=(-q,-1,q+1)$ en la frontera, salvo un mismo factor unidad módulo v.

* Si $k\ne0$, tomar $d=P_i$, $e=P_l$, $e'=P_n$ para $i,l,n$ distintos. Las partes de las dos fases de Möbius son interiores y ambas variables e y $e'$ tocan la frontera con orden uno. La valuación es $k(w_l-w_n)$, no nula módulo v para q grande, porque la diferencia es un entero no nulo de tamaño $O(q)$.
* Si $k=0$ y $j\ne0$, tomar d en una preimagen de $P_i$ por $L_c$ y cualquier punto geométrico encima en Y. La otra transformación es interior por disjunción. La valuación es $r j w_i$ con r el índice de ramificación de Y sobre la recta de d en el punto elegido, entre uno y cuatro. El número $w_i$ es una unidad módulo v, por lo que de nuevo la valuación no se anula para q grande.

Se retiran sólo un número acotado de puntos, pues las proyecciones a d,e y $e'$ tienen grado cuatro cada una. El carácter tiene orden primo a la característica, así que su ramificación sigue siendo moderada en la curva lisa Y aun cuando una proyección sea salvaje. La [cota de sumas sobre curvas](acarreos.md) da en ambos casos correlación $O_{j,k}(\sqrt q)$. Se aplican las [mismas referencias que para las cuaternas](mezcla-singer.md), con género acotado por cinco.

Las entradas tienen módulo a lo sumo tres y se permiten $O(q)$ pares de filas con la cota trivial $O(q)$ para la correlación. Cauchy en d acota el cuadrado de la suma ponderada de $K_c(d)$ por $O_{j,k}(q(q^2\sqrt q+q^2))$, lo que prueba (2) y concluye la demostración.
