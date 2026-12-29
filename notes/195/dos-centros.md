# El umbral de dos centros consecutivos es 40

29 de diciembre de 2026 UTC. Resultado parcial del [problema 195](https://erdosproblemaday.com/problem/195). En la [construcción con un centro](rangos-origen.md) se puede situar todo un lado antes del origen y el otro después, con cualquier longitud. Al pasar de uno a dos centros hay una obstrucción finita sin hipótesis sobre árboles binarios. El argumento se refiere al orden inducido en una progresión finita. Los índices de aparición de sus términos pueden estar separados.

## Enunciado

Dividir la lista espacial de posiciones de 0 a $2n+1$ en tres intervalos
$$
 L=[0,n-1],\qquad C=\{n,n+1\},\qquad D=[n+2,2n+1].
$$
Exigir en el orden de aparición que D preceda a C y C preceda a L. Dentro de cada parte se puede elegir cualquier permutación. Se admite asimismo la orientación espacial contraria, por reflexión.

**Teorema.** Hay tal orden sin progresión aritmética monótona de cuatro términos de paso distinto de cero si y sólo si $0\le n\le39$. En particular, en cualquier enumeración de los enteros, si las 82 etiquetas $x+ih$ para $0\le i<82$, $h\ne0$, satisfacen el requisito de los tres intervalos con $n=40$, la enumeración contiene una cuaterna aritmética en orden.

## Por qué intervienen las dos posiciones centrales

Para $n=40$ usar $\prec$ para la aparición. Si $b$ es uno de 40 y 41, y $x>b$ está en D con $y=2b-x$ en L, tenemos $x\prec b\prec y$. Por tanto, si $z=3b-2x$ sigue en L debe ocurrir $z\prec y$. Si $w=2x-b$ sigue en D debe ocurrir $x\prec w$. Así se obtienen comparaciones en ambos intervalos exteriores, con dos posibles centros de reflexión. Por ejemplo, $42\prec40\prec38$ impone $36\prec38$, mientras que $44\prec41\prec38$ impone $35\prec38$. No se debe aplicar esta regla si la reflexión cae en C. De hecho $42\prec41\prec40\prec39$ está prohibida, de modo que $40\prec41$.

Para completar la prueba se combinan también progresiones sin centros. La verificación finita exacta se incluye en [Lean](../../lean/Erdos/P195Forty.lean). Describimos el certificado para poder comprobarlo sin confiar en el programa de búsqueda.

## Contradicción en 82 posiciones

Sea $R(i,j)$ la proposición $i\prec j$. Emplear las reglas siguientes sobre las 82 posiciones.

1. Para posiciones distintas, si $R(j,i)$ lleva a contradicción, se puede deducir $R(i,j)$.
2. Un sentido que invierte el orden exigido entre dos partes distintas da contradicción.
3. Un ciclo dirigido de tres posiciones da contradicción.
4. Para $i+k=2j$, $j+l=2k$, $i\ne j$, las relaciones $R(i,j),R(j,k),R(k,l)$ dan contradicción.

La [lista explícita de deducciones](../../lean/Erdos/P195Forty.lean) prueba 39 incompatibilidades sucesivas y termina con una contradicción sin premisas de comparación adicionales. Cada paso que introduce una comparación temporal usa la regla 1, suponiendo el sentido contrario y aplicando una de las reglas 2 a 4 o una incompatibilidad ya demostrada. La primera incompatibilidad es precisamente la de $R(38,36)$ descrita arriba. Los índices y las igualdades enteras se verifican en cada aplicación. Las [reglas](../../lean/Erdos/P195Cuts.lean) se obtienen del orden estricto dado por tiempos distintos, como demuestra [force_four](../../lean/Erdos/P195Centers.lean). Por tanto el requisito sobre las tres partes fuerza una progresión en 82 posiciones. La transformación $i\mapsto x+ih$ conserva las dos igualdades y es inyectiva por $h\ne0$. La prueba de `Listing.centers` transporta la conclusión a las posiciones estrictamente crecientes de la enumeración.

## Ejemplo en 80 posiciones

Para $n=39$, leer en el orden indicado
~~~
42 44 49 59 41 43 47 54 55 71 48 57 45 58 51 63 46 53 79 78
56 50 76 52 77 67 70 73 72 75 74 65 64 68 69 60 66 62 61 39
40 18 14 11 15  6  9  5  8 24 12 27  7  2  3 23 21 13 10  4
25  1 32  0 20 26 33 17 36 30 22 16 31 35 38 28 19 29 34 37
~~~
El [testigo en Lean](../../lean/Erdos/P195ThirtyNine.lean) da la tabla inversa de tiempos. Comprueba las partes y la inyectividad, y para $i=0,\ldots,79$ y $d=0,\ldots,26$ con $i+3d<80$ excluye las dos cadenas estrictas de tiempos. Toda cuaterna en estas 80 posiciones queda cubierta leyendo desde su extremo espacial menor.

Recortar la misma cantidad por ambos extremos espaciales y trasladar los índices da el caso de cualquier n menor. Si fuera posible para n mayor o igual a 40, recortar hasta 40 daría la contradicción ya demostrada. Esta equivalencia es el [teorema two_centers_iff](../../lean/Erdos/P195Threshold.lean).

## Reproducción y alcance

En `lean/`, ejecutar `lake build Erdos.P195Threshold`. Las consultas `#print axioms Erdos.P195.two_centers_iff` y `#print axioms Erdos.P195.Listing.centers` devolvieron únicamente `propext`, `Classical.choice` y `Quot.sound`. Se usó `decide +kernel` en las dos pruebas finitas del testigo. Ningún paso necesita ejecutar un solucionador externo para aceptar la prueba.

La [búsqueda](../../experiments/195/centros.py) usó Z3 en formato DIMACS. Para la guía se extrajeron cadenas con [resolve.cpp](../../experiments/195/resolve.cpp) como en el [ensayo de semirrectas](../../experiments/195/SEARCH.md), reordenando y recortando cláusulas. La [guía de 40 cadenas](../../experiments/195/centros.chain) selecciona 362 cláusulas iniciales de la fórmula. Desde la raíz de la investigación, `python3 -B experiments/195/centros_lean.py` reconstruye el módulo de deducciones por la salida estándar. El testigo puede variar si cambia el solucionador.

No se sabe forzar esos tres intervalos en toda biyección de los naturales a los enteros. La afirmación de optimalidad es para el orden inducido en un intervalo finito. El ejemplo de 80 posiciones no acredita la posibilidad de prolongarlo a todos los enteros.

## Refuerzo de la revisión independiente

La [lectura adversarial](../review-195-centros.md) detectó que los usos de la regla 2 se limitan a los índices de 20 a 61. Se incorporó la restricción a `Cuts` y se verificó `force_central` con la misma lista de deducciones. Así, en una enumeración de todos los enteros basta una progresión de 42 etiquetas con bloques de tamaños 20, 2, 20 en el orden requerido. Para comprobarlo se prolonga la progresión 20 posiciones por cada extremo sin imponer comparación alguna en esos márgenes, como demuestra `Listing.central`. La cuaterna puede usar las posiciones exteriores. El 40 exacto corresponde al problema finito que se resuelve sin esas posiciones adicionales. El 20 es una cota suficiente cuando se dispone de los márgenes.

La [variante de varios centros](varios-centros.md) extiende esta diferencia entre hipótesis finitas y globales a un intervalo central de longitud arbitraria.
