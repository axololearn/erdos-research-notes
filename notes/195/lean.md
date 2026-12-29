# Alcance de la formalización del 195 en Lean 4

29 de diciembre de 2026 UTC. El [problema completo](https://erdosproblemaday.com/problem/195) no se ha formalizado como teorema demostrado. Los resultados verificados son obstrucciones o construcciones parciales. Una [Listing](../../lean/Erdos/P195Listing.lean) lleva una aplicación de los naturales a los enteros y su inversa. La propiedad `hasAP` usa cuatro tiempos estrictamente crecientes y cualquier paso entero no nulo. El lema `ap_iff` la identifica con las comparaciones de los valores de una progresión.

## Resultados

* [Prefijo mixto](mixto.md) y [lectura independiente](../review-195-lean.md). En [P195Short](../../lean/Erdos/P195Short.lean) el teorema `short_prefix` obtiene dos exigencias contradictorias en un nodo para todo soporte acotado que contenga de −136 a 135, con cualquier orientación comparable de las parejas distintas. `Listing.short_break` descarta las dos restricciones binarias opuestas en las etiquetas restantes de una enumeración sin cuaternas después de tal prefijo. `Listing.cover` garantiza que esa cobertura acaba ocurriendo. No se impone que una enumeración arbitraria deba respetar tales restricciones.
* [Dos centros](dos-centros.md) y [lectura independiente](../review-195-centros.md). En [P195Threshold](../../lean/Erdos/P195Threshold.lean), `two_centers_iff` demuestra el umbral finito exacto de 40. En [P195Centers](../../lean/Erdos/P195Centers.lean) basta el patrón 20, 2, 20 en una enumeración, por `Listing.central`, pues se pueden emplear posiciones exteriores.
* [Varios centros](varios-centros.md). Para tres intervalos consecutivos de tamaños n,m,n que aparecen en orden inverso al espacial, se permite cualquier orden interno. [P195Triple](../../lean/Erdos/P195Triple.lean) establece `triple_equal`, la construcción finita para $n=m\ge1$, y `nineteen_force`, la obstrucción con centro de 19 y márgenes. [P195Margins](../../lean/Erdos/P195Margins.lean) transporta las dos obstrucciones a centros de longitud variable, con `triple_small`, `triple_large`, `Listing.small_middle` y `Listing.large_middle`. El módulo [P195Disjoint](../../lean/Erdos/P195Disjoint.lean) fuerza una inversión en cada fase admisible mediante `Listing.phase`, y en cada una de d clases diferentes para $m=19d$, $n\ge28d$, por `Listing.disjoint`. El recuento cuadrático a partir de esas inversiones se desarrolla por escrito.

## Reproducción

Desde la raíz de investigación, con el entorno local instalado, se comprobó lo siguiente.

~~~sh
cd lean
lake build Erdos.P195Short Erdos.P195Threshold Erdos.P195Disjoint
~~~

En una sesión con esos tres módulos importados, `#print axioms` para los resultados principales da sólo `propext`, `Classical.choice` y `Quot.sound` o un subconjunto de éstos. El testigo finito y las posiciones relativas de las seis partes se comprueban con `decide +kernel`. La búsqueda con Z3 no interviene en la validación por el núcleo. El código fuente incluye todas las deducciones finitas. Para reproducir los módulos generados desde la raíz sin solucionador se puede usar

~~~sh
python3 -B experiments/195/centros_lean.py | cmp - lean/Erdos/P195Forty.lean
python3 -B experiments/195/centros_lean.py varios | cmp - lean/Erdos/P195Nineteen.lean
~~~

El generador usa los dos archivos de texto `centros.chain` y `varios.chain`, así como `centros.py` y `alas.py` de la misma carpeta. No requiere la red. Las revisiones de la argumentación por otros agentes de IA son distintas de la comprobación de Lean y de una lectura humana.
