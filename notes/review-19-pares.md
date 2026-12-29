# Revisión adversarial de las parejas de grado máximo cuatro

29 de diciembre de 2026. Revisé [pares](19/pares.md), pairs.cpp, pairs.sh y pairs.txt. No encontré un grafo omitido ni un salto que invalide la proposición.

## Reducción y semiaristas

* En un camino con dos o más interiores de grado dos los colores heredados de los extremos no tienen por qué ser distintos cuando sus extremos de grado cuatro difieren. La contracción a un interior impone esa restricción adicional y aun así admite la inducción porque mantiene las listas requeridas y la simplicidad, incluso si existe ya arista directa entre las puntas. Si ambas puntas coinciden quedan al menos dos interiores por simplicidad. Borrar el ciclo reduce el grado de la punta común a dos. Las dos aristas que van a ella admiten elección sucesiva entre cuatro, y toda restante de tipo 22 ve como máximo dos colores. Los caminos que se cruzan sólo en las puntas están cubiertos por estos argumentos.
* Los vértices interiores de los caminos de D son distintos. Un ciclo de D, incluido el de dos aristas paralelas, da por tanto un ciclo simple par en G. Tras borrar sus aristas, cada antiguo vértice de grado cuatro del ciclo conserva exactamente dos incidencias y cada antiguo interior queda aislado. La inducción cumple las listas originales y el ciclo admite las listas restantes de dos. Si dos vecinas tienen listas distintas se puede empezar a un lado de esa transición con un color que no esté en la lista de la última.
* Para un bosque D puede haber un mismo par en H y D. Se conserva la arista en H y la otra se subdivide. El 2-factor de H no necesita cubrir aristas de D. La descomposición euleriana para $b\le1$ funciona con aristas paralelas porque son incidencias distintas y los dos factores son disjuntos en aristas. Uno evita la única arista de D. Contrasté el [teorema 3.1 y el lema 2.3(a) de Juvan, Mohar y Škrekovski](https://www.sfu.ca/~mohar/Reprints/1999/BM99_JGT32_Juvan_5EdgeChoosable.pdf#page=7). Las semiaristas de un mismo vértice subdivisor se emparejan entre extremos distintos. Las listas holgadas de 4 y 5 excluyen también la condición crítica cerrada.

## Recuento por un segundo método

El bosque simple tiene $2\le b\le\min(a-1,15-a)\le7$ y por tanto $a+1\le e(H)=2a-b\le2a-2$. Para $a\le3$ el extremo inferior supera $\binom a2$. Se obtiene el rango $4\le a\le13$. La opción -qD4 de geng no exige conexión ni grado mínimo. La decodificación graph6 coincide con la posición $j(j-1)/2+i$ para $i<j$. Las posiciones positivas del déficit deben ser al menos $b+1$, y el máximo no puede exceder b. En complete se permite que una arista de D coincida con una de H. No se salta una rama válida al eliminar un 2-núcleo no vacío porque un bosque es hereditario y todo ciclo sobrevive a la eliminación de hojas.

Preparé [pairs_control.cpp](../experiments/19/pairs_control.cpp) para intentar contradecir la cobertura. Usa la misma fuente de grafos simples de nauty, pero otra prueba del 2-factor, construyendo ciclos uno a uno. Elegido un inicio se prolonga un camino simple hasta cerrarlo, recursando en los vértices libres. Sólo pueden usarse para vértices nuevos los dos extremos del camino y los vértices aún sin visitar. Si un cierre inmediato no da solución y falta un vecino libre del inicio, no hay prolongación. Para contar los D etiquetados no se escogen conjuntos de vecinos ni se hace poda de ciclos. Se fija una hoja, se elimina y se elige el grado j del vecino. Hay tantas elecciones de vecino como vértices restantes de ese grado. Su grado baja en uno. Un bosque no vacío en aristas siempre tiene una hoja. Reconstruirla no crea ciclo. Se memoriza por histograma de grados, con todas las multiplicidades de etiquetas.

Repetí la generación en los diez órdenes y comparé byte a byte las primeras cinco columnas. Coinciden todas, en particular 3 580 925 grafos H y 933 219 pares H,D. Esta prueba independiente del recuento no reemplaza la evaluación de coeficientes del primer programa.

~~~sh
c++ -std=c++20 -O3 experiments/19/pairs_control.cpp -o work/pairs-control
for a in 4 5 6 7 8 9 10 11 12 13; do
  lo=$((a+1))
  if [ $((3*a-15)) -gt "$lo" ]; then lo=$((3*a-15)); fi
  work/nauty2_8_9/geng -qD4 "$a" "$lo:$((2*a-2))" | work/pairs-control
done
~~~

## Coeficientes y conclusión

En factor cada incidencia ya elegida de un punto activo se dirige a un punto retirado, de modo que las aristas aún disponibles entre activos no se han usado. En collect las ramas del recorrido de comprobación fijan por igualdad la suma de rangos de cada extremo. La simplicidad de G permite restaurar los dominios de vecinos sin interacciones entre dos aristas con el mismo vecino. Las salidas tempranas por encontrar un testigo no cuentan como cálculo del coeficiente. Al empezar la verificación se reinicializan todos los dominios y se comprueba cada exponente. Si una rama supera el límite de nodos no se acepta el coeficiente aunque se hayan encontrado sumandos no nulos. Los tamaños de tablas bastan para 15 puntos, 30 aristas y 24 permutaciones por vértice. Un residuo no nulo del coeficiente entero da no anulación sobre los racionales, donde se aplica interpolación. No se aplica un resultado de cuerpos sobre el anillo de residuos.

La consecuencia de quince puntos usa además la proposición previa de existencia para las ternas, que esta lectura no reproduce. Cada punto deja a lo sumo $14-2\cdot5=4$ incidencias de pareja y su número es par. El dominio de listas es arbitrario, de modo que se conserva toda coloración propia inicial. En otros órdenes el argumento sólo extiende una precoloración que ya exista y sólo en las condiciones por componente enunciadas.
