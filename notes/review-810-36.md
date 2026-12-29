# Revisión de ternarias

29 de diciembre de 2026 UTC. [Texto](810/ternarias.md). Revisión de IA sin formalización. No hallo un fallo invalidante.

## Construcción

Para signos b se tiene $y_i=c_i-b=a+b$ en característica tres. Con $a\ne y_i$ resultan $b=y_i-a$ y $c_i=y_i+b=a-b$. La columna de cada entrada del color en una terna omite la otra fila activa, luego las dos cruzadas faltan. Para ternas distintas se cubre exactamente una porque $E_{ij}=-E_{ji}$ y los dos signos son no nulos. Una coincidencia de columnas contradiría esas exclusiones.

El cociente de las diferencias finitas recorre todos los valores salvo uno porque la homografía es inyectiva fuera del polo. Su suma de caracteres es menos uno y el término infinito compensa. La fila infinita suma 11, las finitas menos uno. Módulo tres se tiene $KJ=-J$ y $JK=J$ por antisimetría. Esto da $E^2=I$ incluso sin ninguna condición de producto para F. Las nulidades de $E-I$ y $E+I$ son iguales por trasposición. Su suma es k por diagonalización. La restricción general de rango sale de la subaditividad en $V+V^\top$. Para palabras en un conjunto común no vacío, el cierre por cada una de las dos traslaciones exige al menos una clase lateral completa de W.

Comprobé además k igual a doce generando W desde cero y ampliando con cada fila y ambos signos. Obtuve 729 palabras, 17496 celdas distintas y 201204 pares de entradas del mismo color, todos con columnas distintas y al menos una cruzada ausente. En el paso a (1), $3k< m+36$ y $k/2<m/6+6$, de modo que aun el redondeo peor conserva $3^{k/2}=o(n)$. El recorte en filas es admisible gracias a la densidad de cada una.

## Patrones arbitrarios

Entre dos ternas de un mismo color, cada una de las cuatro entradas puede explicar a lo sumo una de las cuatro incompatibilidades. Debe explicar exactamente una y las dos dirigidas desde la misma terna han de apuntar a filas diferentes. Así para cada color que ve una de las dos filas, exactamente una de sus entradas de esas filas queda en columna común. La suma en b da $4(1-p)=3-p$ al compartir las marginales. Esto usa otra terna distinta, de ahí la excepción k igual a uno. No se usa la distinción entre columnas con patrón igual.

El producto escalar de las leyes de pares vale $1/9-2\sum\eta_{ab}^2$, por la independencia de las elecciones de color y columna. Las coincidencias tienen covarianza no positiva y varianza de la suma a lo sumo $2k/9$. Las $2k$ columnas de un color son distintas por la condición propia. En ellas sólo puede coincidir la terna de la entrada y en al menos k ni ésa. El argumento usa $t\ge1$, por lo que $t^2\ge(t-1)^2$. La división de $k(2k^2+2k+5)$ por $2(k+2)$ da (2). Para k igual a uno la cota es 3/2 y se necesitan al menos dos columnas. Con la restricción extra dos no bastan porque cada color aparece en cada columna y las marginales coinciden.

## Refuerzo aritmético

Para $k\ge2$ y $a\ge1$ entero sustituir el cuadrado por $(R-a)(R-a-1)\ge0$. En R igual a cero vale $a(a+1)$, y en uno vale $a(a-1)$. Así
$$
 \frac{2ka^2}{n}\le\mathbb E[(R-a)(R-a-1)]\le
 \frac{2k+(k-3a)(k-3a-3)}9 .
$$
Con la condición adicional el numerador de la izquierda es $2ka(a+1)$. Tomando $a=\lceil k/3\rceil$ se obtienen los límites siguientes, por residuo de k.

| Residuo | General | Adicional |
| --- | --- | --- |
| 0 | $k^2$ | $k(k+3)$ |
| 1 | $k(k-1)+9k/(k+5)$ | $k(k+2)$ |
| 2 | $k(k+1)^2/(k+2)$ | $k(k+1)(k+4)/(k+2)$ |

Además $3\mid n$ por las marginales, luego se puede redondear hacia arriba al múltiplo de tres. Ninguno de estos refuerzos cierra la separación de escalas.
