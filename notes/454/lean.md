# Alcance formal del 454

[El módulo P454Marks](../../lean/Erdos/P454Marks.lean) verifica cinco pasos de las marcas en [modelo](modelo.md) y [edición](edicion.md). Para el extremo izquierdo se usa wing con centro A y paso de valores −B. Para el derecho, centro A+B y paso B. Los lemas center y doubling verifican las diferencias iguales a dos, y residue garantiza que el divisor p no divide el valor de la marca cuando no divide 4t. Este último lema se usa para primos impares. La imparidad de los valores se comprueba directamente en papel.

En edición, interior prueba la existencia de un salto simétrico con diferencia negativa cuando rige la interpolación indicada, eligiendo un extremo y reflejándolo dentro del mismo segmento. Para que el índice de ese extremo sea positivo en la aplicación se usa que l lo es. aligned da la comparación de los vecinos interiores al cruzar una marca con pendientes no decrecientes. No se formalizan la construcción global, los resultados de teoría de números, la escala asintótica ni las conclusiones infinitas. Ejecuté `lake build Erdos.P454Marks` y verifiqué las cinco declaraciones mediante `#print axioms`. No se usan axiomas distintos de propext, Quot.sound y Classical.choice.

## Escalones

En el mismo módulo añadí band y distinct_costs para [pendientes](pendientes.md). El primero prueba que desde un último índice a coste hasta D, si se dispone de un salto de diferencia simétrica a lo sumo C, se realiza algún coste en el intervalo abierto por la izquierda de D hasta 2D+C. La existencia del último índice y el paso a los costes reales son entradas. El segundo verifica que dos costes naturales distintos menores que p tienen residuos distintos. El recuento por progresiones y la estimación de Mertens son externos. Recompilé y verifiqué los dos lemas adicionales con las mismas restricciones de axiomas.

## Pasos finitos de las preguntas de McNew

[El módulo P454Flat](../../lean/Erdos/P454Flat.lean) verifica los siguientes pasos locales. En [planos](planos.md), Mid define la convexidad aproximada en posiciones enteras, admitiendo la terna constante por ser el error no negativo. escape muestra que si están disponibles los dos signos del movimiento alrededor de Y y ambas reflexiones respecto de X, hay un punto de altura sobre X al menos el doble de la anterior menos dos veces el error. strip comprueba la igualdad exacta de tres enteros en abscisas equidistantes cuando están en una misma franja afín de ancho un cuarto.

En [alturas](alturas.md), good usa la desigualdad multiplicativa y que el producto de las dos distancias es menor que el primo central positivo para obtener convexidad no estricta de los tres valores negados. forbidden excluye una terna cuyo residuo central alcance un umbral t y cuyos extremos estén estrictamente por debajo. Se pasa al piso tomando t entero.

Compilado con `lake build Erdos.P454Flat` y comprobados los cuatro `#print axioms` con sólo propext, Classical.choice y Quot.sound. Quedan en papel la existencia de los movimientos, la compacidad, las subdivisiones, el paso de densidades, Roth, Fourier, la entropía, la criba y los enunciados asintóticos.

## Forma cuadrática de Selberg y oscilación

[El módulo P454Sieve](../../lean/Erdos/P454Sieve.lean) formaliza la parte algebraica del término principal de [paquetes §2](paquetes.md). Se toma como entrada una matriz finita m de incidencia de divisores, una inversa a su derecha v, y $w_d=\lambda_dq(d)$ definido por los pesos de la nota. inverted invierte las sumas, quadratic reorganiza la forma y mainTerm obtiene $1/G$ a partir del núcleo $\sum_i m_{id}m_{ie}/g_i$. La identificación del núcleo con $q([d,e])/(q(d)q(e))$, la inversión de Möbius como caso particular y todas las estimaciones quedan en papel.

En [bilateral §§3–4](bilateral.md), separation prueba la incompatibilidad de (1) con la separación de residuos por al menos D, y anchor extrae el error estricto de una etiqueta común para ambos signos, dadas las posiciones en progresión. La elección de los puntos, la descomposición en clases, las cotas de tamaño y el resultado asintótico quedan en papel.

Compilado con `lake build Erdos.P454Sieve` y comprobados los cinco `#print axioms` con sólo propext, Classical.choice y Quot.sound.

## Dos contadores y corrección

[El módulo P454Profiles](../../lean/Erdos/P454Profiles.lean) formaliza [carrera §1](carrera.md) a partir del inverso entre distancias y contadores. En race se pasa como j el número de índices anteriores al centro. El contador R incluye en cada prefijo las t posiciones derechas iniciales, así que $R(0)=0$ lo identifica con el contador usado después del vacío. Son hipótesis las dos equivalencias de rango entre las distancias l,r y los contadores L,R, que las distancias izquierdas sean positivas y que la última sea máxima.

En [resistencia §7](resistencia.md) arc es la parábola entera. arc_diff verifica su incremento, increasing el crecimiento del mínimo y capped el testigo bajo el umbral incluso si se solapan correcciones. exists_profile establece existencia por minimización finita y concluye que ningún índice desde dos es excepcional. Se usa desde cero la sucesión de enteros, poniendo en la aplicación el término auxiliar cero. La declaración trabaja bajo crecimiento estricto de a y umbrales enteros positivos no decrecientes. La cuenta (9), la aplicación y las pruebas de probabilidad quedan en papel.

Se compiló con `lake build Erdos.P454Profiles` y se revisaron los cinco `#print axioms`, sólo propext, Classical.choice y Quot.sound.
