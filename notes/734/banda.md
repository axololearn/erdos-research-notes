# Qué detecta exactamente la compresión de las esquinas al permitir pequeños errores

29 de diciembre de 2026 UTC. Complemento de [medianas](medianas.md). La [revisión independiente de IA](../review-734-18.md) no encontró errores. Se trata sólo del subespacio $\mathcal U$ de sumas de funciones de fila y de columna.

## Equivalencia

Usar los parámetros de [medianas](medianas.md), con cotas fijas sobre $b/n$ y $k_L/q$. Para $H>1$ fijo y $t=k_{xy}/q$ con x e y puntos uniformes distintos, poner
$$
 \Delta_H=\inf_{a\ge0}\mathbb E\operatorname{dist}(t,[a/H,a])^2.
$$
En cualquier sucesión de diseños con n tendiendo a infinito, son equivalentes estas dos condiciones.

* $\Delta_H=o(1)$.
* Existen $\rho,\eta>0$ fijos y, para al menos $\rho n^2$ pares ordenados de rectas distintas de tamaños al menos $\eta q$, pesos por casilla $1\le w_{ij}\le H$ y matrices simétricas E con $\|E\|_F=o(n)$ uniformemente, tales que $G(w)+E$ es semidefinida positiva sobre $\mathcal U$.

No se presupone que las matrices E tengan entradas enteras o soporte pequeño. Una pérdida de $O(q)$ en la cota inferior de la forma sobre $\mathcal U$ no cambia la condición, pues basta añadir a E un múltiplo de la proyección sobre $\mathcal U$ de norma de Frobenius $O(q^{3/2})=o(n)$.

## De una banda a las ponderaciones

Elegir para cada n un minimizador $a\in[0,HK]$, intervalo suficiente al ser $0\le t\le K$. Para $t>0$ poner $w(t)=\min(H,\max(1,a/t))$. Así
$$
 |t w(t)-a|\le H\operatorname{dist}(t,[a/H,a]).
$$
Se puede tomar un umbral $\eta q$ con $\gg n$ rectas grandes, por el recuento de pares. En los rectángulos de pares de esas rectas poner $w_{ij}=w(k_{ij}/q)$.

La suma sobre **todos** esos rectángulos de los errores al cuadrado de $w_{ij}k_{ij}/q$ respecto de a es $O(q^6\Delta_H+q^5)$. Para puntos i,j ligeros, sus grados son $O(q)$, luego cada pareja de puntos se usa en $O(q^2)$ rectángulos. Para un eje con un punto pesado, contar sus $O(q^2)$ incidencias totales, multiplicar por las $O(q^2)$ opciones del otro eje y por $O(q)$ casillas por fila afectada, y repetir en la otra orientación. Los errores por casilla son acotados.

Así para $\gg n^2$ rectángulos la matriz $B'=(w_{ij}T'_{ij})$ de [pesos](pesos.md) dista de la matriz constante a en norma de Frobenius $O(q\sqrt{\Delta_H+1/q})$, usando el error al sustituir T por $T'$. Cambiar el producto exterior de $\operatorname{vec}(B')$ por el del vector constante cuesta $O(q^2\sqrt{\Delta_H+1/q})$ en Frobenius, incluso tras intercambiar esquinas. Lo que queda de dicho término es positivo. Como se justificó al final de [medianas](medianas.md), la compresión de los demás términos a $\mathcal U$ tiene norma de operador $O(q)$. Se puede compensar con un múltiplo de la proyección, lo que da $\|E\|_F=O(n\sqrt{\Delta_H+1/q})$.

## De las ponderaciones a una banda

De hecho, si la segunda condición se admite con $\|E\|_F\le\varepsilon n$, se tiene
$$
 \Delta_H\ll \varepsilon^2+q^{-1/2}.                              \tag{1}
$$
Por el argumento de rango uno de [pesos](pesos.md), salvo a lo sumo $\rho n^2/2$ excepciones, los rectángulos que cumplen la condición tienen una aproximación por factores no negativos como en (3) de [medianas](medianas.md), con error cuadrático total $O(q+\varepsilon^2 q^2)$. Sólo se utiliza $\mathcal U$ porque las dos familias de vectores de la congruencia están ahí.

Necesitamos el muestreo simultáneo de las dos colas a distintas escalas. Fijar $p_0=C_0 q^{-1/2}$ para una constante suficientemente grande. Las cuentas de cuarto momento de [medianas](medianas.md) siguen válidas para cualquier cola de masa $p\ge p_0$, ya que en esas cuentas sólo se necesita $qp\ge1$. Si en algún subrectángulo de por lo menos la mitad de las filas y la mitad de las columnas la proporción es menor que $p/2$, salvo los pares de ejes con demasiados puntos pesados, la norma de operador de la restricción centrada a los puntos ligeros debe ser $\gg p q$. En efecto los $O(1)$ puntos pesados por eje cuestan sólo $O(q)$ casillas. La suma global de cuartas potencias es $O(q^7 p^2+q^6 p)$. Por ello el número de esos pares excepcionales para la cola es
$$
 O\left(\frac{n^2}{q p^2}\right).
$$

Elegir las dos colas cerradas mínimas de masa al menos $2^j p_0$ para cada entero $j\ge0$ con $2^j p_0\le1$. Su masa efectiva puede ser mayor por los átomos, lo que no empeora la cota. La suma de excepciones es $O(n^2/C_0^2)$ y las excepciones por puntos pesados se excluyen una sola vez. Queda al menos un rectángulo que admite la aproximación y donde **toda cola** superior o inferior de masa p al menos $p_0$ ocupa una proporción al menos $p/4$ en cada subrectángulo de los indicados. Basta tomar la mayor masa diádica no superior a p y la cola mínima correspondiente, contenida en la dada por anidamiento.

Elegir a igual al producto de las dos medianas de los factores en ese rectángulo. En el cuadrante de factores menores o iguales, el error absoluto domina $(t-a)_+$. En el opuesto domina $(a-Ht)_+$. Podemos suponer $a\le HK$ recortando a ese extremo si hace falta, porque la primera expresión sería cero y la segunda sólo disminuye. Para cada una de estas variables no negativas Z aplicar al cuadrante correspondiente
$$
 \mathbb E Z^2=\int_0^{HK}2s\Pr(Z>s)\,ds.
$$
Los sucesos de la integral son colas y los que tienen masa menor que $p_0$ contribuyen $O(p_0)$ en total. Los otros quedan controlados por cuatro veces la integral empírica en el cuadrante, que es $O(q^{-1}+\varepsilon^2)$ al tener $\gg q^2$ casillas. La suma de ambos segundos momentos domina el coste de la banda. Se obtiene (1).

Así, con perturbaciones pequeñas en esta norma, el test comprimido no da más que una condición sobre la dispersión de los tamaños. El comportamiento sobre las demás funciones del rectángulo no queda determinado por esta equivalencia.
