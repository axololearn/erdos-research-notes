# Alcance formal del 616

30 diciembre 2026 UTC. [P616Chain](../../lean/Erdos/P616Chain.lean) compiló mediante lake build Erdos.P616Chain y las cuatro consultas de axiomas devolvieron propext, Classical.choice y Quot.sound. Erdos.P616.Chain contiene estos pasos aritméticos.

* mixed y jump reciben respectivamente las dos estimaciones de exceso de [cadena §2](cadena.md) y deducen el tamaño de la menor intersección de prueba y los dos topes de M.
* two_budgets elige j para cubrir la intersección final. Bajo las hipótesis estrictas de crecimiento de los mínimos en los niveles k y j, el lado derecho de (4) excede la cota permitida. El teorema comprueba la existencia de j y la desigualdad estricta para todo m igual o mayor que el mínimo exigido.
* star obtiene el crecimiento necesario del mínimo a partir de dos trazas de tamaño al menos $2t+1$ y de la cota sobre su unión de [estrella §1](estrella.md). En esta aplicación z es el tamaño de la intersección completa de las dos aristas.

La existencia de las respuestas a exclusiones, las estimaciones de exceso, el paso a una cadena, la construcción y su separación, así como los enunciados generales sobre familias de conjuntos siguen en papel.

[P616Double](../../lean/Erdos/P616Double.lean) compiló con lake build Erdos.P616Double, y #print axioms para las seis declaraciones sólo informó de los tres axiomas estándar mencionados. Erdos.P616.Double contiene las siguientes implicaciones escalares de [dobles](dobles.md).

* En diagonal, con $p=\rho$ y $q=\rho'$, la talla k de la intersección de los índices impide que las dos partes disjuntas aporten cada una al menos $k-p$ dentro de un único defecto de talla $d\le k+q$.
* En array, con $w=\sigma$, las condiciones de ordenación y presupuesto y la elección $k=2p+q+1$ bastan para las tres desigualdades estrictas del §3, incluida la contradicción al tamaño t por la cuenta de unión.
* En share se suponen los dos tests invertidos con la omisión compartida, el tope de x y la doble contabilización permitida j. La disyunción final comprueba que uno de los dos argumentos da (7), con g y h los tamaños de los respectivos solapamientos exteriores.
* En root y margin, $v=t-3000u$ es la holgura de la escala. La raíz de §5 se acota por $185\Delta+200s+v/4$ por cuadrados, y con esta cota sigue quedando el margen estricto respecto de $t/3$.
* En close el doble del último lado derecho del §6 es estrictamente menor que el doble de la parte entera de t/3, a partir de (2), la ordenación y la escala.

Siguen en papel los lemas de Osorio Oviedo y sus parámetros, las elecciones de conjuntos, el argumento de intercambio, la estimación probabilística de D y el paso a la cuenta de exceso. [Medida](medida.md) y [cinco](cinco.md) tampoco se formalizaron.

## Transporte entre contactos

[Archivo P616Spread](../../lean/Erdos/P616Spread.lean), para [propagación](propagacion.md). Bajo las cotas de pérdida del §2, `gain` deduce el incremento de coincidencias y `reach` construye la sucesión hasta alcanzar t coincidencias. El número de pares de pasos aparece como cualquier n con $b+n(s-c)\ge t$, lo que incluye el ahorro del §5 tomando $b\ge s-c$. `transport` suma las variaciones dirigidas en el recorrido usando la desigualdad triangular, que en la aplicación vale para $|Y'\setminus Y|$. `close` prueba el último paso aritmético de §3 dadas las dos coberturas del núcleo y la disponibilidad de su unión. Quedan en papel las deducciones de las hipótesis a partir de la hipergráfica, el paso de cobertura local a global y el uso de cadena. Se ejecutaron lake build y la inspección de los cuatro lemas con #print axioms, que devolvió sólo propext, Classical.choice y Quot.sound.

## Cota con el factor 2700

[Archivo P616Balance](../../lean/Erdos/P616Balance.lean), compilado por lake build. Las siete consultas de axiomas devolvieron sólo propext, Classical.choice y Quot.sound.

* En [equilibrio §6](equilibrio.md), selectState elige un estado uniforme para todas las reglas. Toma un minimizador de $5p+2s-2\lambda$, no negativo por la cota $\lambda\le p+s$. Demuestra la comparación para cada reemplazo tal que $p'\le\lambda'+x_i$. `triple` suma tres cotas individuales y da los dos ahorros de §§4–5 para cualquier terna de opciones. Aplicar estas desigualdades a las esperanzas sigue en papel.
* En [ajuste §2](ajuste.md), trim deduce las dos pérdidas de contar los puntos recortados de W, con $h=|H\cap W|$. La segunda conclusión se usa en §3 para la parte privada de A.
* En [último](ultimo.md), array y close son las versiones del módulo Double para los nuevos parámetros. `trial` acota los dos radicales por $300u+v/4$ y $135u+v/4$ respectivamente, con $t=2700u+v$. `margin` prueba que hay espacio para las omisiones incluso con el piso en b.

No se han formalizado las restricciones originales de la hipergráfica, el equilibrio estacionario alternativo, los costes de las listas y su redondeo, las elecciones de respuestas, los teoremas externos de comparación y compleción ni la demostración completa de la desigualdad del 616. Los resultados de esta guía sólo verifican los pasos identificados.
