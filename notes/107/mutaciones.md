# Saltos entre configuraciones con un único heptágono

29 de diciembre de 2026 UTC. [Frontera](frontera.md). Búsqueda sin éxito, no prueba de inexistencia.

La base de 33 procede de añadir a la [tabla de Grenfell y colaboradores](celdas.md) el punto $(4939732816070519,848408434402313)$. Se ordenan las abscisas y se cuentan las ternas cuya orientación cambia respecto de esta base etiquetada, sobre las 5456 posibles. La cantidad mide el desplazamiento durante la búsqueda, sin minimizar sobre reetiquetados. La posibilidad de un único heptágono ya figura en la fuente.

En [flip.cpp](../../experiments/107/flip.cpp), para cada terna se guardan en una máscara de bits los puntos con los que forma una cuaterna convexa según el producto de signos. Al invertir una terna cambian de paridad sólo sus cuaternas incidentes. Por eso las ganancias y pérdidas de heptágonos se pueden evaluar enumerando sus cuatro puntos adicionales mediante intersecciones de máscaras sobre la terna, parejas y puntos individuales. Se permite una inversión si en cada cuaterna la secuencia de orientaciones al omitir sucesivamente una etiqueta tiene a lo sumo un cambio. Esto generaliza el plano y no basta para realizar la configuración.

[heights.cpp](../../experiments/107/heights.cpp) cambia ordenadas de hasta seis puntos en un paso, proponiendo saltos entre rectas de los demás. Parte de las alturas multiplicadas por 64. Los números de coma flotante intervienen en la propuesta y la temperatura de aceptación. Se evalúan los determinantes con enteros de 128 bits y se descarta la colinealidad. Los cambios de paridad se aplican en sucesión sin exigir que los estados intermedios sean geométricos. Para los registros finales se reconstruyen las máscaras y se cuenta cada heptágono una vez por cada una de sus 35 ternas.

[chains.py](../../experiments/107/chains.py) vuelve a comprobar los registros de puntuación a lo sumo uno, con la convención de que devuelve un testigo por pareja de extremos, no el número total. Fijados los extremos, basta sumar las longitudes máximas de sendas cadenas de giros opuestos y comparar con nueve.

```sh
D=work/107b
mkdir -p "$D"
cat experiments/107/treinta-dos.txt >"$D/p33"
echo '4939732816070519 848408434402313' >>"$D/p33"
clang++ -O3 -march=native -std=c++20 experiments/107/flip.cpp -o "$D/flip"
clang++ -O3 -march=native -std=c++20 experiments/107/heights.cpp -o "$D/heights"
"$D/flip" 100 1000000 1071 <"$D/p33" >"$D/big"
"$D/heights" 24 500000 1070 <"$D/p33" >"$D/hdat"
python3 experiments/107/chains.py "$D/p33" <"$D/big"
python3 experiments/107/chains.py "$D/p33" <"$D/hdat"
```

En cien millones de propuestas de signos se obtuvieron 1232 registros de puntuación uno con dos soportes distintos. La mayor distancia registrada fue 515. En doce millones de propuestas geométricas se obtuvieron 954 registros de puntuación uno, todos con el soporte $0,4,5,6,8,9,10$ en numeración desde cero. La [tabla guardada](../../experiments/107/alturas.txt) alcanza 626 cambios respecto de la base. Estos datos corresponden a una ejecución local, con posible dependencia de la biblioteca de C++ para desempates. Ninguno de los dos ensayos llegó a cero.

[distance.py](../../experiments/107/distance.py) ensaya además una codificación SAT en orden de abscisas. Se interrumpió una ejecución de esa variante al disponer de la prueba por órdenes radiales de [reemplazo](reemplazo.md). No se infiere nada de una ejecución interrumpida.
