# Revisión independiente de los radios e incidencias del 982

29 de diciembre de 2026 UTC. Revisé [chords.py](../experiments/982/chords.py), tomando como entrada condicional la exhaustividad de los 9301 patrones de orden 16 de g3. No revisé ese generador. No hallé una exclusión incorrecta del caso con al menos 16 puntos de una circunferencia.

## 1. Malla y extensiones

La verificación de que el hueco mayor es menor que media vuelta implica que el centro está en el interior de la envolvente de los puntos circulares. La intersección de cada semirrecta con la envolvente de todos los puntos sólo puede tener un punto extremo distinto del centro. Por tanto ni el radio cero ni una dirección repetida son admisibles. La distancia de un punto de radio positivo a la circunferencia, medida a diferentes vértices de la misma, sólo coincide para ángulos con cosenos iguales. Por palomar entre al menos 16 y a lo sumo 10 valores, alguna pareja simétrica determina la dirección del punto. Ésta es una de las dos bisectrices radiales opuestas y aparece en la malla duplicada aun tras dividir los huecos por el máximo común divisor. Esta deducción se repite después de cada adición. No exige que las demás direcciones estuvieran ya en la malla primitiva.

La fila propia de un nuevo punto circular es precisamente el conjunto de separaciones usado en other. En una antigua sólo se debe impedir un valor nuevo si ya tiene diez. La canonización por giros e inversión tras cada adición no puede eliminar por sí sola una posibilidad, pues el siguiente barrido es completo en las nuevas coordenadas. Se toma la circunferencia con todos sus puntos al estimar los exteriores, de modo que la raíz r=1 queda excluida.

## 2. Radios e intervalos

La ecuación de roots resulta de igualar los cuadrados de la distancia exterior–circular y de una cuerda de la fila. Los dos ángulos están entre cero y media vuelta. La identidad de Machin y la alternancia en arctan dan las dos cotas racionales verificadas. El error angular al usar PI es a lo sumo 10⁻¹⁸ y el del polinomio de grado 40 está acotado por 4⁴¹/41!. La desigualdad de cosine vale con esa suma, de modo que la parte entera, menos uno y más dos, contiene el valor escalado. En el discriminante se trata correctamente el intervalo que cruza cero antes de elevar al cuadrado. isqrt inferior truncado en cero y superior más uno permiten incluso raíz doble o intervalos que atraviesen la tangencia. Para h=k se divide directamente por r−1 y se conserva la otra raíz.

El disco de radio coseno de la mitad del mayor hueco está contenido en la envolvente de los puntos circulares por la distancia a cada lado. Un extremo exterior debe quedar al menos a ese radio. Se usa el extremo inferior certificado del coseno. Un radio común está en una sola componente de los intervalos cerrados. La unión de los identificadores p en esa componente puede sobreestimar las realizaciones pero nunca omite una. Las s mejores puntuaciones sumadas son cota superior porque las direcciones exteriores son distintas. Si hay menos de s disponibles ya no existe realización.

## 3. Incidencias y repetición

Para una fila circular agrupar los exteriores por sus distancias nuevas, con multiplicidad b por grupo. Hay a lo sumo N grupos en total. La suma de los binomiales de b sobre dos no excede s(s−1), porque la mediatriz de cada pareja exterior corta la circunferencia como máximo dos veces. El exceso b−1 es a lo sumo ese binomial y el doble del exceso es a lo sumo el binomial más uno, por (b−2)(b−3)≥0. Ambas cotas implican el mínimo de bound con el piso indicado.

Repetí la ejecución completa sobre g3. Los órdenes 16 a 21 tienen 9301, 1733, 248, 31, 3 y 1 patrones. Los mínimos de H menos la suma de cotas fueron respectivamente 6, 18, 18, 26, 31 y 21. En cada orden el mínimo se obtiene una vez y no hay extensión a 22. Repetí con una copia que usa únicamente H=as−N−s(s−1). Los seis mínimos fueron 6, 17, 18, 26, 30 y 21, todos estrictamente positivos. Así la conclusión no depende del refinamiento por el segundo binomial.

Leídos después [dieciseis §§4–5](982/dieciseis.md). Los números coinciden con el programa y la huella de g3 corresponde a la indicada en la nota. La variable N del programa es J en el texto, mientras N del texto es el número real de grupos nuevos. La dependencia de (1) respecto a ambos recuentos es monótona en la dirección usada. Sin objeción a la correspondencia.
