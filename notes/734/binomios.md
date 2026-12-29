# Cocientes internos y externos por dos monomios y dos columnas de excepción

29 de diciembre de 2026 UTC. Construcción exacta que finalmente resulta equivalente a restringir un plano afín. No alcanza la multiplicidad pedida en 734. El interés es disponer de una asignación inicial explícita de los cocientes, incluso los internos.

## Asignación por filas

Sea H el grupo multiplicativo de un cuerpo de q elementos de característica dos, $h=q-1$. Los puntos son $m h$ pares $(i,z)$ con $z\in H$, $2\le m\le h$ y $m\asymp h$. Para cada columna c escoger conjuntos de posiciones $S_{ic}\subset H$. La semilla es el conjunto de puntos con $z\in S_{ic}$. Desarrollarla significa multiplicar simultáneamente todas las posiciones por cada elemento de H, omitiendo bloques con menos de dos puntos.

La condición exacta consiste en que, para todo par ordenado de filas i,j, los cocientes $y/x$ con $x\in S_{ic},\, y\in S_{jc}$, tomados sobre todas las columnas c, cubran H una sola vez. Si las filas coinciden se exige sólo $H\setminus\{1\}$, omitiendo los términos $x=y$. En efecto, un cociente y la posición absoluta del primer punto determinan la traslación que envía al representante a la pareja solicitada. Esta condición es más general que el modelo de palabras disjuntas, pues no se pide que los conjuntos de posiciones de una fila sean disjuntos.

Tomar exponentes e,d tales que e,d y $e-d$ sean invertibles módulo h. Así se puede usar, por ejemplo, $e=1,d=-1$. Elegir pares $a_i,b_i\in H$ con los $a_i^d/b_i^e$ distintos, lo cual se logra con $b_i=1$ y $a_i$ distintos. Usar q columnas principales c indexadas por el cuerpo, donde
$$
 z\in S_{ic}\quad\Longleftrightarrow\quad a_i z^e+b_i z^d=c.
$$
En dos columnas adicionales usar por fila una sola posición, $a_i^{-1/e}$ y $b_i^{-1/d}$ respectivamente, con exponentes leídos módulo h.

El cociente t exige en las columnas principales
$$
 (a_i-a_j t^e)x^{e-d}=b_j t^d-b_i.
$$
Si $i=j$ y $t\ne1$ hay una solución única porque ambos miembros tienen coeficientes no nulos. Para filas distintas hay una solución salvo en los dos cocientes $(a_i/a_j)^{1/e}$ y $(b_i/b_j)^{1/d}$. Son distintos por la condición sobre los coeficientes. En cada uno falla exactamente un coeficiente y no hay solución. Las dos columnas adicionales dan precisamente esos dos cocientes sin consumir diferencias interiores. Se tiene pues la cobertura exacta.

## Identificación y pérdida de dispersión

El cambio $(i,z)\mapsto(a_i z^e,b_i z^d)$ es inyectivo por los invariantes $a_i^d/b_i^e$ y la invertibilidad de e. Una columna c trasladada por u queda en la recta
$$
 u^{-e} X+u^{-d}Y=c.
$$
Como $e-d$ es invertible, las direcciones no axiales aparecen una vez cada una. Las dos columnas de corrección dan las rectas verticales y horizontales no vacías, pues sus coordenadas constantes son $u^e$ y $u^d$. Esto identifica el diseño completo con una restricción de un plano afín.

Directamente, si $k_c=\sum_i |S_{ic}|$ en las q columnas principales, se tiene
$$
 \sum_c k_c=mh,\qquad
 \sum_c k_c^2=m(2h-1)+m(m-1)(h-2),\qquad
 \sum_c (k_c-m)^2=m(h+1-m).
$$
La primera identidad cuenta posiciones, la segunda añade las posiciones idénticas a los cocientes que se cubren en columnas principales. Así al menos la mitad de las columnas principales tiene tamaños en un intervalo de longitud $O(\sqrt h)$ alrededor de m. Para h grande estas columnas sobreviven al descarte de clases vacías o unitarias. Cada una genera h bloques distintos, luego algún tamaño se repite $\gg h^{3/2}$ veces.

El [programa](../../experiments/734/binomios.py) comprueba por enumeración cada cociente y la identidad de la suma de cuadrados para 20 instancias, con $q=8,16,32,64$. Los pares de exponentes incluyen $(2,3)$ si $3\nmid h$. Ejecutar desde la raíz de la investigación Python 3.8 o superior con la opción -B y el archivo indicado para reproducir [la salida](../../experiments/734/binomios.txt).

**Qué no basta.** Variar los exponentes manteniendo la condición de permutación o variar los coeficientes no cambia la cuenta de segundos momentos. Hace falta modificar la proporción entre la cantidad de posiciones por fila y la cantidad de columnas.
