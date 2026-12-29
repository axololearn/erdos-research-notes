# Máximos con dos ternas disjuntas y sin tres

29 de diciembre de 2026 UTC. Cuestión auxiliar que apareció en [el estudio del 19](ternas.md). Seguimos la notación de [Stinson](https://arxiv.org/abs/2007.11033). El teorema 1.2 de [Gyárfás, Ruszinkó y Sárközy](https://web.cs.wpi.edu/~gsarkozy/Cikkek/92.pdf) da el régimen grande para números de Turán lineales de emparejamientos, con hipótesis $v>16(k-1)^2+1$ para excluir k ternas disjuntas. Consideramos el caso k igual a tres, donde allí se pide $v>65$. El umbral de [Maximum parallel classes in 3-packings](https://www.sciencedirect.com/science/article/pii/S0012365X22001534) cubre ya $v\ge34$. En [Stinson, teorema 1.2](https://arxiv.org/pdf/2007.11033#page=3) consta el valor de siete. Varias entradas pequeñas se deducen también de sistemas de Steiner clásicos. El interés es cerrar los huecos de la tabla y dar una prueba independiente del orden a partir de catorce. No se atribuye novedad a todas las entradas.

**Proposición.** Si $\beta(2,v)$ es el número máximo de ternas en un sistema parcial de Steiner de v puntos con emparejamiento máximo de tamaño exactamente dos, entonces

| v | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14, 15, 16 | a partir de 17 |
|---|---|---|---|---|---|---|---|---|---|---|
| $\beta(2,v)$ | 2 | 5 | 8 | 9 | 11 | 13 | 13 | 14 | 15 | $v-2$ |

Se permiten puntos aislados. Para el máximo bajo la condición de que no haya tres disjuntas, sin exigir dos, sustituir los dos primeros valores por 4 y 7, usando cuatro ternas de las seis intersecciones de cuatro rectas en posición general y el plano de Fano. El resto de la fila no varía pues las ternas mutuamente secantes son a lo sumo $\max(7,\lfloor(v-1)/2\rfloor)$ como en la primera nota. En seis puntos, el grado es a lo sumo dos y hay a lo sumo cuatro ternas.

## Grado grande

Si hay un punto de grado al menos siete, las ternas que lo evitan se cortan dos a dos pues dos disjuntas no pueden tocar siete ramas distintas del punto. Hay a lo sumo $\max(7,\lfloor(v-2)/2\rfloor)$ de ellas. Sumando $\lfloor(v-1)/2\rfloor$ se obtiene a lo sumo $v-2$ para $v\ge16$ y a lo sumo 14 para $v=15$.

Para v par construir dos estrellas con centros a y b y dos emparejamientos perfectos sin aristas comunes en los demás puntos, uno por estrella. Para v impar retirar primero un tercer punto c, hacer lo mismo y agregar $\{a,b,c\}$. Esto da $v-2$ ternas para todo $v\ge17$ y hay dos disjuntas. Se pueden tomar los dos emparejamientos alternados de un ciclo.

## Grados de hasta seis

En este caso hay a lo sumo 15 ternas, independientemente de v. Damos una prueba finita sin fijar un límite al número de puntos. Si hay al menos 16 ternas basta conservar 16 de ellas, incluidas dos disjuntas A,B. Usar la notación X,Y,U de [ternas, §1](ternas.md). Llamar soporte de X a los puntos de U que usa, y análogamente para Y.

Si X tiene una etiqueta con tres o más parejas, sólo hay esa etiqueta y se tienen de tres a cinco parejas disjuntas. El máximo cinco se debe a que el centro también pertenece a A. En los demás casos X usa a lo sumo cuatro puntos. En efecto, si una etiqueta tiene dos parejas cada otra pareja las corta a ambas. Si ninguna tiene dos, hay a lo sumo tres parejas secantes dos a dos.

Podemos descartar el caso en que ambos soportes tengan al menos seis puntos y uno al menos ocho. Son dos emparejamientos de tamaños al menos tres y cuatro con centros x,y. Toda terna transversal debe pasar por x o por y. En otro caso, si z es su elemento de U, elegir una pareja del primer emparejamiento que evite z. El segundo tiene una pareja que evita aquellos tres puntos. Se obtienen así tres ternas disjuntas. Pero si todas pasan por x o y, hay a lo sumo doce ternas por el límite de grado.

El [programa de comprobación](../../experiments/19/fifteen.py) implementa estos pasos.

1. La función types usa [families](../../experiments/19/triples.py) sobre cuatro puntos y añade los tres emparejamientos más largos. Puede cambiar los nombres de los puntos de U usados por cada familia por separado antes de combinarlas, y las etiquetas en A y B. Se conserva un representante por cada forma generada, permitiendo repeticiones si quedan huecos entre los índices. Se obtienen 14 formas.
2. Considerar todas las parejas de formas con repetición. Como hay a lo sumo nueve transversales exigimos $|X|+|Y|\ge5$. Tras el descarte analítico quedan 79 parejas. Para cada una, merge elige el subconjunto de los índices de la segunda que se identifican con algunos de la primera y cualquier inyección entre ellos. Da índices consecutivos nuevos a los demás. Si se repite una pareja, descartar.
3. Las dos anclas se codifican con las primeras seis posiciones. El resto empieza en el índice seis. Para cada una de las nueve casillas se consideran los puntos ya disponibles y un solo punto nuevo. No hay condición que distinga los puntos aún no utilizados. Si un punto nuevo se emplea se abre otro nuevo para el próximo paso. Se omiten casillas que ni siquiera admiten una elección frente a las ternas iniciales. Un punto añadido más tarde era intercambiable con el nuevo en esa prueba.
4. Al agregar una terna, valid verifica la linealidad, el límite de grado en los puntos afectados y la ausencia de tres disjuntas usando todas las ternas anteriores que la evitan. Estos filtros sólo eliminan violaciones ya presentes. Se contempla omitir cada casilla, y se corta cuando ni ocupando las restantes se llegaría a 16. La [ejecución completa](../../experiments/19/fifteen.txt) concluye sin alcanzar 16.

## Los órdenes más pequeños

Para v desde seis hasta trece se comprueba la cota de la tabla con la enumeración exhaustiva para U de tamaño $v-6$ de [ternas, §1](ternas.md). La función small comprueba también los testigos inferiores para cada v hasta 14. En el último se usaron quince etiquetas, de las que una no aparece. Los mismos bloques son válidos con quince y dieciséis puntos. Los experimentos son parte de la prueba, fuera del núcleo de Lean.
