# Alcance de Lean en el 317

El módulo [Erdos.P317Fixed](../../lean/Erdos/P317Fixed.lean) está compilado con Lean 4.37.0. Revisados con #print axioms los cinco teoremas, con propext, Classical.choice y Quot.sound.

* En [divisor §3](divisor.md), balance controla el número de otros puntos de un grupo en un reparto equitativo de $d+1$ puntos. En extract se usa el valor absoluto p-ádico para v y una expansión racional por pesos como la dada por interpolación. El teorema comprueba la cota ultramétrica de la extracción a partir de las cotas sobre los valores y los pesos, sin pérdidas por el número de nodos.
* En divisor §5, absolute prueba la desigualdad de segundo momento con peso doble de las clases no nulas. El dato z es la ocupación del cero, x las ocupaciones de las otras clases salvo signo. El teorema da directamente el término de la valuación mínima de la fórmula, con el término lineal r ya integrado en la desigualdad.
* En [intervalos](intervalos.md), discrete y rounded dan la cota de ocupaciones enteras por clase y sobre un conjunto finito, para cualquier q natural.

Quedan en papel la construcción de las mallas de sumas, la identidad de Lagrange, los datos p-ádicos, las estimaciones de primos y los teoremas sobre los cortes. El cálculo de las primeras quince cardinalidades usa Python.

En [Erdos.P317Slope](../../lean/Erdos/P317Slope.lean) se han compilado tres teoremas más con la misma comprobación de axiomas. Corresponden a [pendientes](pendientes.md).

* payment da la divisibilidad del cuadrado de (1). Usa valores absolutos naturales de los vectores anterior y posterior, y del cociente de mínimos comunes múltiplos. Requiere como datos la identidad de dirección, la primalidad de los factores que llegan, su presencia en el cociente y la implicación $p\mid v_n\Rightarrow p\mid u_n$.
* duration da la cuenta afín de §2 usando c para un error común en los tres pasos.
* mass da el paso numérico en la inducción sobre grupos de §6. Se toma $t=A'$, $l=C'$ y d como en el texto.

Quedan en papel la construcción del retículo, las hipótesis locales, las estimaciones de primos, la descomposición en grupos y las conclusiones de tamaño y densidad.

[El módulo P317Grid](../../lean/Erdos/P317Grid.lean) demuestra dos pasos de [local §1](local.md). El lema binary, para $2^r=2b$, representa todos los enteros entre cero y $d(2b-1)$ mediante r cifras binarias de multiplicidad a lo sumo d. Para $d=1$ sirve también para $t_p<q_p<2b$, pues las potencias por encima de $t_p$ necesariamente llevan cifra nula. El lema simultaneous prueba la congruencia simultánea una vez dadas las correcciones enteras, cada una nula en las otras coordenadas. En la aplicación son $w_p=t_p L_m/(bq_p)$ y el objetivo es $z=L_m x$. Quedan en papel la elección de las correcciones y de los denominadores, el acotamiento de los costes y el criterio global. Compilé con `lake build Erdos.P317Grid` en lean. Ambas declaraciones usan únicamente propext, Classical.choice y Quot.sound según `#print axioms`.

## Mínimos y margen de las progresiones

[Experimento de extremos](../../experiments/317/extremos.py). Construye todas las sumas de numeradores por adición de dígitos y, aparte, las listas de mínimos primarios. Para $d=1,2,3$ llega respectivamente a $n=18,13,10$. En los [41 casos](../../experiments/317/extremos.txt) comprueba el número de clases, ambos extremos de cada una, la media y la varianza por independencia, y la identidad del conteo de puntos en los intervalos. Para $(d,n)=(1,16)$ aparecen 640 puntos faltantes, a distancia máxima $1/24$ de los extremos más próximos de sus clases. Estos datos de escala finita no verifican leyes límite.

* [P317Minima](../../lean/Erdos/P317Minima.lean), tres teoremas. Se trabaja con los numeradores enteros de [borde §2](borde.md). Cada $W(p)$ es la lista de posibles contribuciones de una fila superior al numerador total, Y la del resto. Bajo la condición de que cada p divide las demás filas y el resto, reduce aísla la cifra. Suponiendo que Y contiene cero, distinct_minima obtiene el mínimo global como suma exacta de los mínimos de las listas filtradas y occupied_iff prueba la caracterización de clases no vacías. La descomposición de los denominadores que da estas hipótesis se prueba en el texto.
* [P317Margin](../../lean/Erdos/P317Margin.lean), tres teoremas. Para **todo** primo $p\ge11$ se prueba que dos inversos de índices distintos del intervalo alto cubren cada campo residual y se verifica el coste. El teorema pair_cost exige $q s p\le n<2q s p$ y entrega a la vez los dos testigos, la igualdad en $\mathbb F_p$, el tamaño de ambos denominadores y la suma a lo sumo $12/n$. Se aplica a la corrección en [recuento §2](recuento.md).

Compilados en conjunto con `lake build Erdos.P317Minima Erdos.P317Margin`. La inspección de pair_cost, distinct_minima y occupied_iff dio únicamente propext, Classical.choice y Quot.sound. No hay certificación integral en Lean de la transición de entropía, el argumento probabilístico, el ensamblaje de los dígitos ni el refinamiento de la constante por cuarto momento. Esos argumentos y el uso de resultados clásicos se sometieron a revisión sobre el texto. Véanse las lecturas de [entropía](../review-317-entropia.md), [media y colas](../review-317-borde.md) y [recuento y margen](../review-317-recuento.md).
