# Densidad exacta de las sumas de tres dilataciones

29 de diciembre de 2026 UTC. Con la notación e hipótesis de [dilataciones](dilataciones.md), considerar una lista de un solo grupo de homotecia y pesos geométricos $a,b,c$. Para $D\ge1$ escribir
$$
                         f_D(z)=\sum_{j=0}^D(-z)^j/j!.
$$
La proporción omitida es el valor de la tabla más $O(q^{-1/2})$. El error es uniforme. Se distinguen las curvas por los pesos módulo signo.

| Pesos | Condición adicional | Proporción principal omitida |
|---|---|---|
| Todos iguales | | $5/6$ |
| Dos iguales, normalizados a $1,1,c$ | $c^2=4$ | $f_5(1/2)$ |
| Dos iguales, normalizados a $1,1,c$ | $c^2\ne4$ | $f_6(1/2)$ |
| Todos distintos | Alguna suma firmada es cero | $f_{13}(1)$ |
| Todos distintos | Ninguna suma firmada es cero | $f_{15}(1)$ |

Para pesos distintos el grupo calculado en [dilataciones §4](dilataciones.md) ya actúa sobre tuplas con posiciones ordenadas. Una hoja racional fuera del lugar excepcional es necesaria y suficiente para dar representación. La fracción de permutaciones sin punto fijo es $f_D(1)$. El primer caso de la tabla es [impares](impares.md).

## El intercambio de un solo par

Queda el caso $(1,1,c)$ con $c^2\ne1$. Trabajar sobre la clausura algebraica. Por [dilataciones §4](dilataciones.md), sobre los parámetros de blanco $(s,u,v)$ el cociente por permutaciones de las dos primeras posiciones está dado por las D raíces z de
$$
 F(z)=9w(cz^5-v)-w^6+5w^3U+5U^2,\qquad
 w=s-cz,\quad U=u-cz^3.
$$
Se obtiene la pareja ordenada resolviendo la cuadrática de suma w y producto $(w^3-U)/(3w)$, de discriminante
$$
                        \Delta(z)=\frac{4U-w^3}{3w}.
$$
La acción geométrica sobre las hojas ordenadas se proyecta sobre $S_D$ con $D=5$ o 6. Mostramos que contiene una sola inversión dentro de un par.

Fijar s y v genéricos y usar como parámetro local $\epsilon=u-s^3/c^2$. En la especialización $\epsilon=0$, $U=(s^3-(s-w)^3)/c^2$ es divisible por w. Por tanto
$$
                       F(z)=w(R(w)-9v),
$$
donde R tiene grado $D-1$ por los coeficientes principales de §4, independientes de u. La raíz $w=0$ es simple y las demás son simples por genericidad de v y grado menor que p. Además en las demás no se anula $4U-w^3$, que en la especialización es un polinomio no nulo independiente de v. Esta cubierta de D raíces es pues no ramificada allí.

Sobre la rama que se especializa a $w=0$, el término independiente de F como polinomio en w es $5\epsilon^2$ y el coeficiente lineal es unidad. Así w tiene orden dos y U, que es $\epsilon$ más un múltiplo de w, tiene orden uno. El discriminante tiene orden menos uno en esa rama y cero en todas las otras. Tras henselización estricta su raíz cuadrada ramifica sólo en esa rama. La inercia intercambia sólo sus dos hojas, como se quería.

Por conjugación se obtienen todos los intercambios independientes. El grupo geométrico es por tanto $(C_2)^D\rtimes S_D$ y el aritmético también, ya que las parejas se definieron al identificar las dos posiciones de curvas iguales sobre el cuerpo de base. En una permutación uniforme de este grupo, para que un par fijo del cociente no proporcione hoja fija debe invertirse. Por inclusión-exclusión sobre los j pares que quedan fijos sin invertirse, la probabilidad de no tener hoja fija es
$$
                 \sum_{j=0}^D (-1)^j\binom Dj\frac{(D-j)!}{D!}2^{-j}
                 = f_D(1/2).
$$
Esto prueba la tabla por [mixtas §6](mixtas.md) aplicada a las acciones ordenadas, excluyendo un conjunto de $O(q^2)$ blancos por los grados acotados de los polinomios eliminados.

## Contraste finito

El [programa](../../experiments/1192/dilataciones.py) calcula la fracción exacta omitida. Para los pesos elegidos en el campo primo, una dilatación simultánea de los tres parámetros identifica todas las fibras de primera coordenada no nula. Se cuentan por separado las fibras cero y uno recorriendo los dos primeros parámetros y despejando el tercero. Proporciones observadas redondeadas a ocho decimales.

| Pesos | p = 331 | p = 503 | Principal |
|---|---:|---:|---:|
| 1, 1, 1 | 0.83332573 | 0.83333004 | 0.83333333 |
| 1, 1, 2 | 0.60746967 | 0.60764931 | 0.60651042 |
| 1, 1, 3 | 0.60908761 | 0.60572041 | 0.60653212 |
| 1, 2, 3 | 0.37180226 | 0.36804424 | 0.36787944 |
| 1, 2, 4 | 0.37022618 | 0.36817047 | 0.36787944 |

Los dos últimos términos principales son distintos aunque coincidan después de redondear. Estas muestras no distinguen con precisión los grados cercanos y no sustituyen la prueba. El mismo programa comprueba en característica 331 la separación de las seis etiquetas y las identidades de recuperación para todas las ternas de pesos no nulos distintos módulo signo. Véase [alcance Lean](lean.md).
