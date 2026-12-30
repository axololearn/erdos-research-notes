# Revisión de las bases de comparaciones locales

29 de diciembre de 2026 UTC. [Rango](982/rango.md), §§1–3. La prueba recibida con constante 24 en (3) se sostiene. Incluyo un ajuste de la matriz que da 16.

La pérdida al borrar p es la fila completa y el número de apariciones como único blanco de una longitud en las otras filas. La condición estricta aporta la fila de margen necesaria en el conteo. Incluso si las direcciones son rectas sin orientación, las cuerdas paralelas en un círculo no pueden compartir extremo. Para n par se pierde a lo sumo h en la clase mayor y para n impar a lo sumo $h+1$, dejando siempre h direcciones fuera. La regla de contraponer mitades respeta las clases contiguas, y si una clase alcanza h se usa la otra rama. En una pareja de puntos hay a lo sumo cuatro comparaciones con un centro en ellos y dos externas por la mediatriz.

El escalado sólo requiere una cota inferior, que los pares de determinante no nulo dan aunque otros sumandos se anulen. El término de regularización produce gradiente tendente a cero y no cambia el rango en cada etapa. La constante seis en Cauchy de bloques se duplica por contar ambos sentidos. La cota de la suma de los tres productos divide por tres, y $\sum w_i^2\le6n/h$. El paso a dimensión usa la traza en rango $2n-t$ antes del límite. Las semejanzas dan cuatro parámetros independientes en los dos puntos marcados. Las derivaciones tienen valores en el cuerpo generado por las coordenadas y su independencia real tras evaluarlas se certifica al aplicar la regla de la cadena a las expresiones racionales de la base de trascendencia. La elección del subconjunto mínimo para la suma estricta usa su propio orden y da justamente el borrado estricto. No se transfiere una restricción de cada fila a ese subconjunto.

## Mejora por promediar los caminos

Poner en M todas las comparaciones de cada grupo de j blancos, $j\ge2$. No cambia el espacio de soluciones. Escoger un camino por orden uniforme de cada grupo. Para cada punto que aparece como blanco en un grupo no trivial elegir uniformemente una arista incidente del camino. Ejecutar ahora la selección original de h bases por punto, permitiendo cualquier desempate fijo. Usar como $w_i$ la esperanza de su peso. Cauchy–Binet se aplica con la misma matriz ampliada para cada elección y se promedian las cotas inferiores de los logaritmos. Por simetría, una fila de un grupo de j blancos aparece en el camino con probabilidad $2/j$ y es la escogida por un blanco dado de la fila con probabilidad $1/(j-1)$. Así
$$
        w_i\le C_j/h,\qquad C_j=2/j+2/(j-1).
$$

Tras el escalado, sea $\alpha_i=a_i+b_i+c_i=w_i+o(1)>0$, con a procedente del centro. Al aplicar Cauchy a cada bloque no diagonal usar pesos $\lambda_i=\alpha_i/((j-1)C_j)$ cuando la pareja sea centro y blanco, y $\lambda_i=\alpha_i/C_j$ cuando sean dos blancos. El cuadrado de la norma del bloque se acota por la suma de los pesos de sus filas multiplicada por la suma de los productos de las dos contribuciones divididos por sus pesos. La primera suma es a lo sumo $4/h+o(1)$, pues por cada centro de la pareja hay $j-1$ filas en el grupo relevante y como blancos hay a lo sumo dos centros externos. Se mantiene n fijo al tomar el límite.

La segunda suma, agregada sobre bloques no ordenados, recibe de la fila i
$$
 C_j\frac{(j-1)a_i(b_i+c_i)+b_ic_i}{\alpha_i}\le\alpha_i.
$$
En efecto, con $x=(b_i+c_i)/\alpha_i$ la razón respecto de $\alpha_i$ es a lo sumo
$$
 (4-2/j)\left(x(1-x)+\frac{x^2}{4(j-1)}\right)
 \le \frac{4-2/j}{4-1/(j-1)}\le 1.
$$
Por tanto la norma cuadrada fuera de la diagonal es a lo sumo $2(4/h+o(1))\sum\alpha_i=16n/h+o(1)$. La misma cuenta de la traza da
$$
                 t\le\frac{16n}{h+8}<32 .
$$

Como simplifica el coordinador, se pueden tomar pesos $1/(j-1)$ y 1 en el mismo orden. Entonces la primera suma es a lo sumo cuatro y la segunda recibe por fila a lo sumo $\alpha_i^2/C_j\le(1/h+o(1))\alpha_i$, con el mismo resultado.
