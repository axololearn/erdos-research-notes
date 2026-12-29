# Revisión del signo en un punto del 835

29 de diciembre de 2026 UTC. Contrasté [pfaffiano](835/pfaffiano.md) con [orientaciones](835/orientaciones.md) y [recubrimiento](835/recubrimiento.md). No encontré una objeción invalidante.

## Dos recuentos de la misma permutación

La alternancia de la diferencia de las dos transiciones y su suma K para sistemas disjuntos justifican las dos relaciones de F. Al emparejar las estrellas por complemento fuera de a y b, cambiar la exclusión de c a d intercambia exactamente las parejas con c y d separados. Hay $\binom{2k-4}{k-2}$ de ellas contando el representante que contiene c. La biyección de una estrella antes de borrar i tiene un valor de color de cada clase. Al borrar i, la paridad de la eliminación se computa por el rango de su color menos uno porque i está primero. Cada color aparece q veces y $q\binom p2=mM$ es par.

En la cuenta por j las parejas anidadas dan dos inversiones por anidación. Con $j\ne a$ los primeros representantes contienen a, lo que excluye tanto $j=a$ como $j=i$. Cada par de colores en el orden inverso da $(k-1)K$ representantes por la multiplicidad de un par de puntos en el diseño. Cuando $j=a$, complementar intercambia el orden de los colores y transforma la condición de contener b en no contenerlo. Da $M-F(i,a,b)$, con el signo declarado.

En la cuenta por colores el orden de filas no cambia el signo al tener k incidencias por fila. La transposición de las dos listas de longitudes q y k aporta $\binom q2\binom k2$ por color. Para dos grupos de q, dos enlaces se cruzan exactamente cuando sus órdenes de salida y llegada coinciden. Por eso aportan $\binom q2$ menos las inversiones. Los tres pares dentro de una terna se leen $AB,AC,BA,BC,CA,CB$ y hay dos cruces. En una cuaterna, de los tres emparejamientos sin extremo común sólo se cruza el de extremos alternados. Los coeficientes en $\binom q2$ suman $p k^2/2$, par. El signo de retorno en un triángulo es el producto de los signos de sus aristas porque la aplicación inversa tiene el mismo signo. Sobre todos los triángulos cada arista aparece $p-2$ veces, impar.

## Orden lexicográfico y paridades

En §3, al identificar la columna j con la de l, un conjunto que contenía l y ahora contiene j precedía a todos los conjuntos con ese prefijo en la columna l. Pierde al comparar tantos términos como el índice de su nueva posición, **incluyéndose a sí mismo**, pues la comparación era estricta. Cada cola de peso t aparece para exactamente t valores de j. Por columna hay $2M$ conjuntos, con $\binom{2M}2$ par. Reconté directamente las inversiones del orden de incidencias por $Z,j$ al de $j,Z$ para $k=4,6,8$ y obtuve 5112, 2030845 y 695178568, respectivamente. Evalué (3) para todos los k pares de 4 a 118 y concordó con el predicado sobre h.

En §4 la expansión módulo cuatro conserva sólo cero o una copia del término $2x$. Para las columnas pares, Vandermonde deja $\binom{2h}h$ en cada sumando auxiliar y para las impares $\binom{2h-1}h$. El último coeficiente es impar para potencias de dos de h, y multiplicarlo por h conserva sólo $h=1$. En la recurrencia de $B_a$, el término $J_a$ aparece desde $a+1$ hasta $2h$, es decir $2h-a$ veces. Para $J_{2b+1}$ la parte de índice impar vale $x(1+x^2)^b$ y la de índice par $J_b(x^2)$. En h impar sólo queda la primera, que cancela la excepción $h=1$. En h par el binomial central de h tiene valoración dos-ádica igual al número de unos de $h/2$ y es par. Aplicarle L da uno exactamente en valoración uno. El factor $q\binom p4$ aporta una sola excepción en $k=4$, restaurando $h=1$.

El cálculo es condicional a la partición completa en clases, con k par y al menos cuatro. No da existencia ni contradicción por sí solo.
