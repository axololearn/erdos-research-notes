# Qué se verificó para el corte de exponentes

30 de diciembre de 2026 UTC. [Teorema del corte](umbral.md). Las tres revisiones de IA se repartieron la [transferencia](../review-51-umbral.md), la [ventana intermedia](../review-51-ventana.md) y la [ventana alta](../review-51-altos.md). A raíz de la primera se hizo explícita la exclusión de los múltiplos de cuadrados de primos grandes en la ventana intermedia. Acotar n por y no impide esas repeticiones cuando $Y<\sqrt y$.

## Lean

[P51Cut](../../lean/Erdos/P51Cut.lean) contiene los siguientes pasos.

* formula y exchange demuestran la igualdad de los dos totientes a partir de las identidades de productos y de los dos soportes. U es el conjunto de bases conservadas, R el de borradas, S el de insertadas, C el producto de los c y D el producto de las bases rebajadas. La hipótesis gain es la igualdad de enteros después de cruzar los cambios de exponentes. La hipótesis cost es la igualdad de las aportaciones a los dos totientes. El borrado de 2 tiene predecesor uno.
* carrier prueba la identidad para un bloque a partir de las factorizaciones de los predecesores y del producto de $2\sigma$.
* marked y overlap verifican el paso de los momentos marcados a una diferencia positiva tras restar todos los m malos. Se toma la suma sobre las tuplas interiores con v bueno, $Z=W_{I_M} Z_b$, $X=W_{I_H} Z_b$ y E la cuenta exterior con m malo. Se comprueban las constantes principales. Las estimaciones con errores $o(1)$ se insertan por continuidad y margen estricto en papel.
* levels comprueba las holguras de los exponentes de Maynard para los dos momentos, con $u=\log t/\log y$ y antes de absorber los factores absolutos. window comprueba la suma de cuatro mayorantes racionales para el extremo de la otra ventana.

No se formalizan los teoremas analíticos, las selecciones de primos, la identificación de sus soportes, los límites ni el enunciado asintótico.

## Control exacto y ensayos

Ejecutar [cut.py](../../experiments/51/cut.py) con Python 3. Los márgenes usan racionales. Para $x>1$, con $r=(x-1)/(x+1)$,
$$
  0\le \log x-2\sum_{j=0}^{m-1}\frac{r^{2j+1}}{2j+1}
        \le \frac{2r^{2m+1}}{(2m+1)(1-r^2)}.
$$
Se obtiene integrando la serie geométrica en el cuadrado de la variable. La [salida](../../experiments/51/cut.txt) incluye la cota superior racional para el descarte y el margen inferior con las constantes de los dos momentos.

Los cuatro ensayos usan y igual a 10000 y tres primos borrados además de 2. Se eligen z y e a mano, fuera de la relación asintótica, para probar la contabilidad. Cada fila informa y, Y, z, e y las cuaternas de p borrado, q insertado, n y cantidad de portadores. La última obliga a rebajar bases mayores que Y en los tres bloques. Se comprueba por separado la identidad de cada bloque, la primalidad por división de prueba, la igualdad de los totientes exactos y la disminución del entero. Estos ensayos no dan una cota efectiva para el comienzo de (1).
