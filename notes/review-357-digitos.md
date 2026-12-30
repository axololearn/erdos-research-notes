# Segunda enumeración de 42 trozos en 357

Revisé [la prolongación](357/cruces.md) y [digits.cpp](../experiments/357/digits.cpp) el 30 de diciembre de 2026 UTC. Sin objeción.

El orden por $uD_a\equiv0\bmod 12$ visita los $3+4+6=13$ candidatos una vez cada uno, con la coordenada creciente dentro de cada una de las tres listas. Cada elección introduce sólo bloques que terminan en el nuevo elemento, y el par formado por $D_a$ por la longitud y la suma de coordenadas sin origen fija su suma original cualquiera que sea el origen de la corrida. Dos claves iguales son imposibles incluso si proceden de listas diferentes. Se prescinde de choques entre claves distintas, lo que admite un superconjunto de las listas legales.

La escritura $xs[a][n]$ llega como máximo a $n=251$ porque se intenta una vez cada posición en cada rama. Las longitudes llegan a 252, la primera clave a 1512 y la suma a $0+1+\cdots+251=31626$, incluidos todos los extremos en la tabla. Al chocar en j se han escrito los sufijos de comienzos $j+1,\ldots,n$. Las restas sucesivas recuperan exactamente sus claves sin borrar la del choque. Tampoco se aumenta n. En éxito undo restaura la longitud y borra los mismos sufijos, el descenso recursivo entretanto sólo escribe tras la longitud guardada. Nunca se superponen claves vivas. Al probar el rechazo después de la inclusión basta ignorar los valores inactivos de xs.

La ganancia máxima que aún falta es up[i]. Se descarta justamente por imposibilidad de lograr $10\,\mathrm{score}>121(t+1)$, equivalente al coste acumulado estrictamente inferior a $19(t+1)/10$. Las cuentas de estado recursivo son pequeñas y el contador sin signo detecta el desborde antes de usarlo.

Desde la raíz ejecuté

~~~sh
mkdir -p work/357
c++ -std=c++17 -O3 experiments/357/digits.cpp -o work/357/ind
work/357/ind > work/357/digits.ind
diff -u experiments/357/prefix42.txt work/357/digits.ind
~~~

Salida idéntica en las 43 filas, incluido el máximo 2324803 a profundidad 19 y los finales 1028,386,0. Al retirar prefijos admisibles quedan a lo sumo 41 grupos de coste al menos $-1$ cada uno. Por tanto $14n-b-2m-u\ge1.9n-2.9\cdot41$, y (1) implica $3|A|\le34.1n+O(\sqrt n)$, coeficiente $341/720$ para N general por el redondeo indicado.
