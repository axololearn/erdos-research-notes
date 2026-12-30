# Tamaño óptimo del margen uniforme en las clases

30 de diciembre de 2026 UTC. Usamos los símbolos de [recuento](recuento.md) y [borde](borde.md). Para $d\ge1$ fijo, sea $\Delta_d(n)$ la máxima distancia de un **punto faltante** al extremo más próximo de su propia clase ocupada. Es decir, el máximo de
$$
          \min\{x-M(r),\,dH_n-M(r^*)-x\}
$$
para $r$ ocupada y $x\in G(r)\setminus T_d(n)$ entre los dos extremos indicados, con máximo vacío cero. Entonces
$$
 2\le\liminf_{n\to\infty}\sqrt n\log n\,\Delta_d(n)
   \le\limsup_{n\to\infty}\sqrt n\log n\,\Delta_d(n)\le4 .           \tag{1}
$$
A diferencia de la pérdida para un entero próximo a $dH_n$, ésta mide el defecto **después** de descontar los mínimos de las filas superiores impuestas. Para las clases módulo $1/Q$ con Q práctico hasta n, [Allen, teorema 2](https://hexagonmath.org/pdf/2612.10135v1) prueba que no hay huecos. La malla aquí tiene $Q=L_n/\Pi_n$ mucho mayor.

## 1. Cota inferior

En la clase cero $M(0)=0$. Su extremo superior es mayor que uno para n grande por [local](local.md). La longitud de malla es $1/D$, con $D=L_n/\Pi_n$ y
$$
        \log D=\sum_{j\ge2}\vartheta(n^{1/j})\sim\sqrt n.
$$
Usamos el teorema de los números primos para $j=2$ y $O(n^{1/3}\log n)$ para los demás términos. Fijar $0<\epsilon<1/4$ y considerar los múltiplos de $1/D$ entre
$$
 \frac{2-2\epsilon}{\sqrt n\log n}\quad\text{y}\quad
 \frac{2-\epsilon}{\sqrt n\log n}.
$$
Hay $\exp((1+o(1))\sqrt n)$ puntos. Cualquier representación de uno de ellos utiliza a lo sumo $m=\lfloor(2-\epsilon)\sqrt n/\log n\rfloor$ términos contando repeticiones, ya que cada uno es al menos $1/n$. Aun sin limitar las repeticiones, hay a lo sumo
$$
 \binom{n+m}{m}\le (e(n+m)/m)^m=\exp((1-\epsilon/2+o(1))\sqrt n)
$$
multiconjuntos posibles. Queda algún punto sin cubrir. Tomar primero el límite inferior y luego $\epsilon\downarrow0$.

## 2. Dos inversos con denominadores en un intervalo corto

Sea $0<\eta<1/4$ fijo. Sea J un intervalo de $\lfloor\eta p\rfloor$ enteros, considerado módulo un primo impar p. Si se eliminan $o(p)$ posiciones, para p suficientemente grande se puede representar todo $v\in\mathbb F_p^\times$ como
$$
                    v=i^{-1}+j^{-1}
$$
con i y j posiciones no nulas distintas de las restantes. Los errores son uniformes en el intervalo y v.

En efecto, $(vi-1)(vj-1)=1$. En $S=vJ-1$, antes de eliminar posiciones, el número de pares con producto uno es
$$
             |S|^2/p+O(p^{3/4}\log^2 p).
$$
Damos el argumento clásico para evitar requerir la cota de Weil. Sea $e_p(y)=\exp(2\pi i y/p)$, $K(a,b)=\sum_{x\ne0}e_p(ax+b/x)$. Por ortogonalidad
$$
 \sum_{a,b}|K(a,b)|^4
 =p^2\#\{x+y=z+w,\ x^{-1}+y^{-1}=z^{-1}+w^{-1}\}\le3p^4
$$
con las cuatro entradas no nulas. Para suma no nula el producto queda fijado por la segunda igualdad y hay a lo sumo dos permutaciones. Para suma cero hay $(p-1)^2$ cuádruplas. Cada valor con $(a,b)\ne(0,0)$ se repite al menos $p-1$ veces al cambiar a $(ua,b/u)$, $u\ne0$, luego es $O(p^{3/4})$ en módulo. Los coeficientes de Fourier normalizados $p^{-1}\sum_{s\in S}e_p(-as)$ tienen suma de módulos $O(\log p)$ por serie geométrica, pues la dilatación permuta frecuencias y para una frecuencia de representante centrado no nulo el módulo es $O(1/|a|)$. Expandir ambos indicadores en $\sum_{x\ne0}1_S(x)1_S(1/x)$ da la fórmula, con término principal $(p-1)|S|^2/p^2$. Es la estimación clásica de Kloosterman por cuarto momento.

Cada posición excluida arruina a lo sumo dos pares porque el producto fija la otra entrada. La posición cero se elimina también, y las diagonales corresponden a lo sumo a dos puntos con cuadrado uno. Así queda un par para p grande.

## 3. Cota superior

Volver a la corrección de [recuento §2](recuento.md), manteniendo el orden de primos descendente. Para los impares $p\le\eta\sqrt n$ usar la construcción allí dada. La contribución de sus niveles inferiores es
$$
 \le \frac{14}{n}\left(\pi(\eta\sqrt n)+O(n^{1/3}\log n)\right).
$$
Para $\eta\sqrt n<p\le\sqrt n$ sólo hay un nivel inferior, $q=p$. Elegir las últimas $\lfloor\eta p\rfloor$ posiciones hasta $\lfloor n/p\rfloor$ como intervalo J. Descartar todo i divisible por algún primo $\ell\ge p$. Como $i\le p/\eta^2$, es de la forma $k\ell$ con $k\le\eta^{-2}$. Se descartan $O_\eta(p/\log p)=o(p)$ posiciones por la cota de primos.

Las posiciones restantes permiten la corrección de §2 con denominadores $pi$, $pj$, y el objetivo cero no requiere términos. El mayor primo de cada denominador es p con exponente uno y, como en la prueba de (4) de recuento, ninguno contiene otra potencia máxima. No se altera ningún paso previo. Los denominadores son mayores que $n-\eta p^2\ge(1-\eta)n$ pues la primera posición del intervalo es $\lfloor n/p\rfloor-\lfloor\eta p\rfloor+1$. El coste por p no pasa de $2/((1-\eta)n)$.

En consecuencia el límite superior de la cantidad normalizada de (1) es a lo sumo $28\eta+4/(1-\eta)$. Pasar a $\eta\downarrow0$. Esta prueba sólo usa la caracterización de [local](local.md), la corrección elemental y el teorema de los números primos. No utiliza las estimaciones de entropía.
