# Volumen de una familia arbitraria de trasladados

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 153](https://erdosproblemaday.com/problem/153). En [Liu](https://leon2k2k2k.github.io/erdos153_corrected.pdf) la divergencia se obtiene para diámetro asintóticamente mínimo. [Kapoor](https://erdosproblems.ai/wiki/problems/additive_bases/E0153/claims/2026_08_14_kapoor) cuantifica ese régimen. La prueba siguiente combina la idea de desplazar un Sidon, también usada en [tangentes](tangentes.md), con un peso extra sobre una zona de interés. Sustituye el diámetro por el volumen de la unión de cualquier familia de traslaciones. La [formalización](lean.md) incluye el criterio cuantitativo. No se afirma prioridad.

## 1. Umbrales

Sea A un conjunto de Sidon de n enteros, H un conjunto de enteros, ambos finitos. Sea $Q(A)$ la suma de cuadrados de huecos entre sumas consecutivas distintas, dividida por el número de sumas, incluidos los dobles. Dado un entero $K\ge0$, escribir $d=2\cdot 2^{100K}$. Entonces $Q(A)\ge K$ si
$$
 n\ge 2d^2,\qquad |H|>2n(1+8(K+1)d^2),\qquad
 |A+H|\le(1+1/(2d))n^2.                                     \tag{1}
$$
Se pueden trasladar A y H por separado hasta situar ambos mínimos en cero. El enunciado de Lean admite cualquier cubierta B de $A+H$ en el lugar de la suma. No se impone una forma o diámetro a H.

En consecuencia $Q(A)\to\infty$ si $n\to\infty$, $|H|/n\to\infty$ y $|A+H|\le(1+o(1))n^2$. Por ejemplo se permite que A esté repartido en $o(n)$ intervalos arbitrarios de longitud total $\le(1+o(1))n^2$. Para r intervalos elegir como H los primeros $\lfloor n\sqrt{n/r}\rfloor$ enteros no negativos. El ensanchamiento añade a lo sumo $r|H|=o(n^2)$ sitios. Los intervalos pueden estar separados a cualquier distancia.

## 2. Concentración de los desplazamientos

Sean D el diámetro de A y $T=A+H$. Cauchy en los huecos da $(2D)^2\le |A+A|^2 Q(A)$. Si $D\ge(K+1)n^2$ ya se cumple lo pedido. Siempre $4D\ge n^2$ para $n\ge2$ por las $n(n+1)/2$ sumas distintas. Usaremos
$$
 m=\lfloor n/d\rfloor,\qquad u=nm,\qquad
 du\le n^2\le 2du,\qquad |T|\le n^2+u.
$$
Supongamos $D<(K+1)n^2$. Sea $q=4(K+1)d$, $k=2dn$, $h=|H|$. Entonces $2D<qu$. Hay más de k elementos de H en algún intervalo de u enteros. En efecto, con $c_x$ igual al número de parejas de $A\times H$ de suma x,
$$
 (nh)^2\le |T|\sum_x c_x^2,\qquad
 \sum_x c_x^2\le nh+\#\{(i,j)\in H^2:|i-j|\le D\}.          \tag{2}
$$
La segunda cota resulta de que dos desplazamientos distintos permiten a lo sumo una coincidencia por Sidon. Si no hubiera tal intervalo, por cada i habría a lo sumo $qk$ opciones de j. Usando $|T|\le 2n^2$ se obtendría $h\le2(n+qk)$, contra (1).

## 3. Un peso local

Retener los desplazamientos en el intervalo hallado, que empieza en s. Llamar H' al subconjunto y $b=|H'|$, con $bu\ge n^3$. Mantener T y redefinir $c_x$ con H'. Para $L\ge u$ sea $r=|A\cap[0,L)|$ y $J=T\cap[s,s+L+u)$. Se cumplen $|J|\le2L$ y $\sum_{x\in J}c_x\ge rb$. Expandiendo el cuadrado de $nc_x-b(1+1_J(x))$ y sumando en T se obtiene
$$
 2b(n^2 b+nrb)\le n^2(nb+b^2)+|T|b^2+3|J|b^2.
$$
Se usó (2) en H'. Cancelar y usar $n^3\le bu$, $|T|\le n^2+2u$ da $2nr\le 9L$. Basta $nr\le5L$.

La misma cuenta sirve si se conoce un intervalo de u desplazamientos consecutivos disponible y $u^2\ge n^3$. En particular con $D\le n^2+u$ basta tomar $H'=[0,u)$, pues $|A+H'|\le D+u$. Para el u elegido arriba, $m\ge 2d$ y $n<d(m+1)\le m^2$, de donde $u^2\ge n^3$. Esto prueba la variante de diámetro del [módulo Short](../../lean/Erdos/P153Short.lean).

## 4. Paso al coste

En cada intervalo $[L,2L)$, empezando en $L=u$ y duplicando L durante $100K$ pasos, la longitud completa está dentro de $[0,2D)$ por $2^{100K}u\le n^2/2\le2D$. Los extremos izquierdos de los huecos que lo cortan con longitud positiva son sumas menores que $2L$. Su número es a lo sumo $|A\cap[0,2L)|^2\le(10L/n)^2$. Por Cauchy, cada intervalo aporta al menos $n^2/100$ a los cuadrados de los huecos recortados. Los costes se suman como cota inferior al subdividir huecos y $|A+A|\le n^2$. Se deduce (1).

La condición de volumen puede fallar cuando D es de orden $n^2$ y la densidad de marcas no agota la capacidad en ninguna zona de trasladados. No se ha encontrado una razón general que fuerce (1).
