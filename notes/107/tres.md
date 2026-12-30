# Dos inserciones en cualquier realización del tipo de treinta

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Resultado computacional fuera de Lean.

**Proposición.** Sea P cualquier realización del tipo de orden de [la tabla A de cambio](cambio.md). Al añadir dos puntos en posición general hay al menos tres heptágonos convexos. No se exige simetría, fijar coordenadas ni preservar el orden de abscisas.

Por tanto el tamaño máximo de una extensión de **ese tipo de orden** sin heptágonos convexos es exactamente 31, alcanzado en A con el centro. En cualquier conjunto de 32 puntos o más que lo contenga, cada pareja de puntos adicionales da al menos tres heptágonos. Para r puntos adicionales y $r\ge2$ la suma de estas cotas implica al menos $3r/2$ heptágonos distintos pues uno que use un único punto adicional aparece $r-1$ veces y uno que use dos aparece una sola vez. No afirmamos que tres sea el mínimo alcanzable para una pareja.

## Verificación

[extend.py](../../experiments/107/extend.py) usa las reglas de orientaciones y órdenes radiales demostradas en [reemplazo](reemplazo.md). Se conservan los 30 antiguos con abscisas iniciales distintas, todas las variables omit se fuerzan falsas y hay dos nuevos. Para cada grupo de siete formado por un subconjunto convexo antiguo de cinco o seis puntos completado con los nuevos, se introduce una variable z distinta por grupo. La cláusula exige z o alguna cuaterna mixta no convexa. Se cubren todos los heptágonos porque la subtabla antigua no contiene ninguno y todos los subconjuntos de un polígono convexo son convexos.

Para numerar los grupos desde cero, el literal de prefijo $(i,j)$ se interpreta como la existencia de al menos j indicadores z verdaderos hasta i inclusive, para j igual a uno o dos. Un z activa el primer nivel. Cada nivel se propaga y con el nuevo z se fuerza el siguiente, salvo si ya había dos, cuando se prohíbe el nuevo z. Es suficiente codificar las implicaciones en este sentido. Si sólo hubiera dos heptágonos o menos, activar exactamente sus indicadores y los prefijos verdaderos junto con los signos geométricos satisfaría la fórmula.

Con Python 3.11 o posterior, CaDiCaL 3.0.1 y aserciones activas ejecutar las órdenes siguientes desde la raíz. El solucionador devuelve 20 al detectar insatisfacibilidad.

```sh
D=work/107b
mkdir -p "$D"
python3 experiments/107/extend.py >"$D/m322.cnf"
work/lean-4.37.0-darwin_aarch64/bin/cadical -q --lrat --no-binary "$D/m322.cnf" "$D/m322.lrat"
sed 's/n<100000 /n<200000 /' experiments/107/rup.cpp >"$D/rup2.cpp"
clang++ -std=c++17 -O3 "$D/rup2.cpp" -o "$D/rup2"
"$D/rup2" "$D/m322.cnf" "$D/m322.lrat"
```

La modificación al verificador sólo eleva el límite de variables aceptadas. Sus marcas se reservan dinámicamente en un vector de $2n+1$ entradas. Obtuve 180 505 variables, 610 051 cláusulas y `RUP, empty clause at 1572189`. Las huellas SHA-256 de esta ejecución, con `-t 45` para acotar el tiempo del solucionador, fueron

```text
d74aff87cc68689118917b5e685ce05be70cde5fd60c45983471ee9d15a0840e  m322.cnf
c852191372727d8f211fbfde2885bbc06cc45cca84dd8ed4ddb4f06ad3bb4265  m322.lrat
```
