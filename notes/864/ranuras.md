# Las tres clases de suma de una plantilla determinista impiden ganar por acarreos

29 de diciembre de 2026 UTC. Intento de construir una familia infinita para [Erdős 864](https://erdosproblemaday.com/problem/864). La siguiente obstrucción es independiente de Fourier y de las parametrizaciones de curvas. Se refiere a códigos que garantizan la separación de las tres clases de sumas ya en sus etiquetas, antes de seleccionar las marcas finales. El caso discreto tiene una pérdida de borde exactamente alcanzable.

## Tres clases disjuntas

Sea K un grupo abeliano finito de orden m. Sean A y B no vacíos en $I\times K$, donde I es un intervalo real de longitud L, o un intervalo de L enteros. En el primer caso las secciones deben ser medibles. Usamos para $|\cdot|$ la medida de Lebesgue en la coordenada real, o el conteo en la entera, multiplicada por la medida uniforme de K. Por tanto $|I\times K|=L$. Si los tres conjuntos
$$
 A+A,\qquad A+B,\qquad B+B
$$
son dos a dos disjuntos en el producto del grupo ambiente de I con K, entonces
$$
 |A|+|B|\le \begin{cases}
 2L/3 &\text{en el caso real},\\
 2(L+1)/3 &\text{en el caso entero}.
 \end{cases}                                                \tag{1}
$$
No se hace pasar el primer componente al cociente módulo L. Se incluyen parejas de un elemento consigo mismo. En efecto, se puede tomar $A=[0,L/3)\times K$ y $B=(2L/3,L]\times K$ para alcanzar la cota real. Para $L=3h-1$, $A=\{0,\ldots,h-1\}\times K$ y $B=\{2h-1,\ldots,3h-2\}\times K$ alcanzan la cota discreta.

## Demostración

Sea $\delta$ la distancia ínfima entre las proyecciones de A y B a la primera coordenada, ignorando las etiquetas en K. Dados $a\in A$ y $b\in B$ con distancia de proyecciones t, los tres traslados $A+a,A+b,B+b$ son disjuntos y caben en un intervalo de longitud $L+t$ con todas las etiquetas. Lo mismo vale para $A+a,B+a,B+b$. Por tanto, con $U=|A|+|B|$,
$$
 3U\le 2(L+\delta).
$$
Esto basta si $\delta=0$, y en el caso entero también si $\delta=1$.

En los demás casos, ordenar las dos proyecciones en la recta y agrupar posiciones consecutivas de una misma procedencia. Más explícitamente, dos posiciones de la misma procedencia pertenecen al mismo bloque si no hay una de la otra procedencia estrictamente entre ellas. Es una relación de equivalencia y los bloques alternan. Como la distancia entre las dos proyecciones es positiva hay un número finito $k\ge2$ de bloques. Denotemos por $l_j$ las longitudes de sus envolventes, usando el diámetro en el caso real y el diámetro más uno en el entero. En el caso real las envolventes de un punto tienen longitud cero. Los huecos entre envolventes cuestan cada uno al menos $\delta$ de longitud real o $\delta-1$ posiciones enteras.

Para cada bloque C, formado por todos los elementos de A o de B sobre las posiciones del bloque, los traslados $C+a$ y $C+b$ son disjuntos. Sus primeras coordenadas caben en una ventana de longitud $l_j+t$. Tomando el ínfimo sobre a,b, se obtiene $2|C|\le l_j+\delta$, además de $|C|\le l_j$. En el caso real esto da
$$
 U\le L-(k-1)\delta,\qquad 2U\le L+\delta.
$$
Al sumar, $3U\le2L-(k-2)\delta\le2L$. En el entero,
$$
 U\le L-(k-1)(\delta-1),\qquad 2U\le L+\delta+k-1.
$$
Al sumar, $3U\le2L+2-(k-2)(\delta-2)\le2L+2$, pues ahora $\delta\ge2$. Esto prueba (1).

Para $\delta>0$ en el caso real, la igualdad con $U=2L/3$ obliga a $k=2$, $\delta=L/3$ y a ocupar las dos envolventes enteras con todas las etiquetas salvo conjuntos de medida cero. Cada longitud es como máximo $\delta$ por la cota de los dos traslados y la ocupación plena. Por tanto ambas son $L/3$ y las envolventes llegan a los extremos. No se concluye esa rigidez si $\delta=0$, como muestran dos clases distintas en $K=\mathbb Z/3$ ocupadas durante todo el intervalo.

## Consecuencia para una estrategia de amplificación

Supongamos que se construyen enteros de dos tipos en un intervalo de longitud $N\sim\lambda v$ a partir de un parámetro $v\to\infty$, con $\lambda>0$ fija. Sean A,B plantillas medibles en una ventana real de longitud $\lambda$ por K que separan las tres clases de sumas como arriba. Pueden representar, por ejemplo, las posiciones reales divididas por v junto con una etiqueta aditiva de clase. Para estas plantillas supongamos las dos cotas de disponibilidad, en unidades de $\sqrt v$,
$$
 |T_A|/\sqrt v\le\min(1,|A|)+o(1),\qquad
 |T_B|/\sqrt v\le\min(1,|B|)+o(1).
$$
La primera parte de cada mínimo aparece si cada tipo admite un candidato por parámetro salvo un número despreciable de repeticiones, con $(1+o(1))\sqrt v$ parámetros. La segunda parte aparece si los candidatos antes del recorte se equidistribuyen frente a las plantillas fijas con ese factor de escala. Son condiciones de la estrategia y no propiedades de todo conjunto admisible.

Cuando ambas plantillas son no vacías, (1) da
$$
 |T_A\cup T_B|/\sqrt v\le\min(2,2\lambda/3)+o(1)
   \le (2/\sqrt3)\sqrt\lambda+o(1).
$$
Si una es vacía basta $\min(1,\lambda)\le\sqrt\lambda$. Así, incluso permitiendo etiquetas auxiliares arbitrarias y sin presuponer equilibrio entre signos, esta estrategia no mejora la constante. Una discretización por franjas que garantiza separación para todos los valores en el interior de cada franja está cubierta por el caso real.

**Límite.** El cociente de tamaños en (1) se mide respecto de la ventana y las etiquetas. Aplicarlo directamente a los propios enteros elegidos sólo daría orden N, insuficiente en el problema de Erdős. No hay aquí una ampliación de cualquier conjunto disperso a una plantilla densa con ocupación controlada. Una construcción útil puede permitir colisiones potenciales entre etiquetas y eliminarlas por dependencias entre los parámetros concretos.
