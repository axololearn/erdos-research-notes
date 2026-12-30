# Revisión de la compresión y las filas

30 de diciembre de 2026. [Orden §§1 y 2](719/orden.md). Sin objeción. Repetí el [control](../experiments/719/orden.py) de las tres tablas. No reaudité la referencia de Martini para el rango externo.

Si $x<\min E$, la fila $E\cup\{x\}$ existe exactamente cuando todas las sustituciones existen. Su cara sin el mínimo es única. Las D parejas fallidas consumen cada una al menos una inversión distinta, pues conservan E y x. El código de suma módulo n da una empaquetadura en cada clase, aun cuando dos filas de distintas clases compartan una cara. El coeficiente $r/n$ en (2) queda en la dirección necesaria. Al borrar una posición externa hay exactamente t elecciones menores que el mínimo, y $n(n-r-1)\le(n-1)(n-r)$. Condicionado en la posición borrada, el conjunto renumerado es uniforme. Jensen se aplica antes de promediar sobre el conjunto.

La lista de ternas da 15, 48, 145 y para cada terna ampliada hay una resta válida que sale del conjunto. La prueba para más colores de vértices en la fila usa las tres sumas distintas. Con dos colores basta una resta que deje un solo color o la diferencia de una unidad entre los dos conteos del color menor. La probabilidad de descarte adicional en un tipo bicolor es $1/3$ al descontar el primer filtro. La cota escrita sigue con margen.

**Refuerzo.** Puede usarse $1/29$ en vez de $1/120$. Verifiqué las esperanzas independientemente con $\sum_t\binom{n-1-t}{r-1}(n-rt)_+/(nN)$. Para $r\ge6$ usar $S_{6,18}=37/68$, margen $1723/49572$. Para $r=4,5$ sobre $S_{4,12}=91/165$ queda al menos $61/1485$. Para $r=3,n\ge12$ usar $S_{3,12}=91/176$, margen $61/1584$. Para $n=10,11$ emplear la misma lista de tres colores con tamaños equilibrados $a,b,c$ en orden creciente. La densidad es $(abc+a\binom c2+b\binom a2+c\binom b2)/N$ y los márgenes son $19/240$ y $157/1815$. Todos superan $1/29$.

## Adenda §3 y Lean

Las clases equilibradas en orden inverso del publicado arriba conservan los mismos números de caras por haber dos tamaños iguales. Los márgenes coinciden. [P719Order](../lean/Erdos/P719Order.lean) corresponde a [la nota de alcance](719/lean.md). En la comparación de borrado el producto del caso lineal tiene holgura $r^2t$, con $1\le r<n$ y $0\le t\le n-r$. En $t=0$ aparece una evaluación en $-1$ de peso cero. El signo de los denominadores es positivo. Para la estimación se usan $m=\nu$, $U$ la capa completa y la cota modular $\sum t\le n\nu+D$ como entrada. El margen final escrito es justamente el estricto de §3 después de multiplicar por $29n$. No repetí la compilación.
