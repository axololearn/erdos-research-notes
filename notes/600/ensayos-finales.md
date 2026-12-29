# Controles finitos de soportes y cambios sobre una misma base

29 de diciembre de 2026 UTC. Desde la raíz del proyecto basta ejecutar

    python3 -I -B experiments/600/check_witness.py

El [programa](../../experiments/600/check_witness.py) usa la biblioteca estándar y aserciones. Los ensayos no verifican los pasos asintóticos de concentración ni la optimalidad de ningún grafo para Erdős 600.

## Familias de conjuntos

Para diez puntos se generan los ejemplos de la [sección 3 del lema de pétalos](petalos.md#3-ejemplos-para-la-potencia) con $1\le r\le g\le3$, $1\le k\le10$. Se recorre cada subconjunto de puntos borrados. Por programación dinámica se lleva para cada unión de residuos el mayor número de residuos disjuntos que la forman. Los 61440 casos satisfacen el límite $g+|D|$ y el recuento por las dos clases de miembros.

## Supresión de triángulos e inserciones en el producto ternario

Tomar palabras de m letras de $\{0,1,2\}$, unidas cuando difieren en todas las coordenadas. Cada arista tiene por único testigo el vector de terceras letras. La vecindad U de $y=0^m$ es $\{1,2\}^m$ y tiene tamaño $d=2^m$. Para m impar, $m\ge5$, efectuamos la siguiente elección explícita en la notación de [cinco testigos](cinco.md).

* Retirar los $d/2$ triángulos por y.
* En cada $x\in U$ con cantidad par de doses, para cada coordenada i tomar el vecino a de x que es cero salvo por la otra letra no nula en i. Eliminar el triángulo por la arista xa. Son $md/2$ triángulos distintos. Los otros dos puntos de cada triángulo tienen uno y $m-1$ lugares no nulos, así que ninguno está en U y se distinguen tanto x como i.
* Para cada pareja de U con exactamente dos coordenadas iguales i,j, insertar su arista. Esas parejas tienen cuatro testigos en el producto. Los testigos son y, los dos vecinos anteriores de soportes individuales y el vecino de soporte $\{i,j\}$ formado por las otras letras no nulas de esas coordenadas. La diferencia de las dos palabras tiene peso de Hamming $m-2$ impar, de modo que exactamente una tiene cantidad par de doses. Se eliminan así el testigo y y los dos soportes individuales por las supresiones. El de dos lugares no se afecta porque el otro extremo de un triángulo suprimido en esa posición tenía $m-1$ lugares no nulos.

La arista insertada retiene un único testigo. Para cada extremo el soporte de dos lugares determina la otra palabra, que coincide en esos dos lugares y se invierte en todos los demás. Así ninguna arista de huella superviviente se usa dos veces. Las aristas nuevas cruzan la partición por paridad y en U no hay antiguas. El resultado tiene uno o dos testigos por arista. Las ternas de marcas en cada x son lineales, pues en el emparejamiento se identifican los soportes complementarios y una pareja de lugares determina una marca diferente de las de un solo lugar y de todas las demás parejas si $m\ge5$.

El saldo exacto es $d(\binom m2-3(m+1))/2$. El programa contrasta todas las huellas y los testigos locales, generando los triángulos borrados mediante las terceras letras. No necesita formar las demás aristas del grafo.

| m | Aristas retiradas | Insertadas | Saldo |
|---|---:|---:|---:|
| 5 | 288 | 160 | −128 |
| 7 | 1536 | 1344 | −192 |
| 9 | 7680 | 9216 | 1536 |

Estos productos admiten también adiciones más sencillas y no se presentan como grafos saturados.

## Una sustitución finita alternativa entre tres fibras

Construir tres partes de quince posiciones cada una. En cada parte etiquetar por las parejas de un conjunto de seis puntos, en orden lexicográfico. Unir entre partes etiquetas disjuntas. Hay seis vecinos en cada otra parte y la pareja restante es el único testigo de cada arista. En una no arista **entre partes** hay tres testigos si las etiquetas se cortan en un solo punto y seis si coinciden.

Para la variante, usar etiquetas consecutivas de 0 a 14 en cada parte y sustituciones cíclicas. Para las partes consecutivas usar los conjuntos de diferencias $A=\{0,1,2,4,5,7,9\}$ y $B=\{0,2,3,6,7,8,10\}$. Para la primera y la tercera usar $C=\{1,3,5,6,13,14\}$. Siempre se resta la etiqueta izquierda de la derecha, módulo 15. Los conjuntos se hallaron explorando diferencias de tamaños 7,7,6 y probando la ecuación $a+b=c$. El programa verifica las matrices completas, de forma que esas listas bastan para reproducir el ejemplo.

Resultado inicial de 270 aristas, todas en un triángulo. Resultado final de 300, de ellas 240 con dos testigos y 60 con uno. En esa numeración se retiraron 152 aristas y se pusieron 182. El primer control esperaba al menos tres testigos en **todas** las no aristas originales. El programa detectó 135 excepciones con dos, correspondientes a dos etiquetas disjuntas de una misma parte. Se corrigió la aserción para distinguir el interior de la fibra y las parejas entre partes. Esto no afecta las construcciones de [eficiencia](eficiencia.md), donde la garantía global de no adyacencia usa las otras fibras de la base.

## Cota en un bloque de orden par grande

Para $z=2^{127}-1$ y $A=12z^3$ se verifican las desigualdades de volumen para $l=15,16,17,18$, tomando como b la mayor potencia de dos que cumple $(2b)^l\le A/8$. El número de vectores garantizado por la media sobre las normas cuadradas excede $4z^2$ en los cuatro casos. Son cálculos enteros sobre la cota garantizada, sin enumerar esos vectores ni usar la primalidad de z.
