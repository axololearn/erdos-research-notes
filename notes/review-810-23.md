# Torneos con un color común en la diagonal

29 de diciembre de 2026 UTC. Examiné [torneos](810/torneos.md) y la reducción de [mitad](810/mitad.md). No hallé una objeción invalidante. Hay una cuenta intermedia en la inserción que conviene dar de forma explícita.

## Discrepancia

La pieza M para el color c es un emparejamiento. Las elecciones de los dos lados en D no tienen que ser disjuntas. Cada rectángulo tiene lados en filas y columnas distintas entre sí, en el sentido de que cada índice aparece a lo sumo una vez por lado. Una columna y sólo puede pertenecer al lado derecho para colores con una celda en $P\times\{y\}$, a lo sumo a. Para la variable X que cuenta cuántos de esos colores sobreviven al muestreo, se tiene $\mathbb EX\le1$ y $\mathbb E[X(X-1)]\le (ar/n)^2\le1$ por muestreo sin reemplazo, con n mayor que uno. La suma H está acotada en valor absoluto por X celda a celda. Los promedios W y W' son proyecciones ortogonales anidadas, y H pertenece al espacio de la nueva partición porque las columnas se mantienen individualizadas. Cauchy en el espacio de matrices aleatorias da el incremento esperado al menos $\xi^2n^2/8$, estricto si falla (2). El hecho de que la selección óptima de rectángulos y los valores de $p_P$ varíen al refinar no reduce la ganancia de energía ya obtenida. Las cotas de las cuatro familias descartadas suman $7\delta n^2/8$ y dan (4). El denominador $\sigma^2$ en la pérdida relativa de (5) es suficiente sin regularidad adicional.

## Inserción y colores

La pérdida grosera $k\sigma m$ no se debe restar directamente del mínimo global $\rho^{k-1}m/(2k)$ para k arbitrariamente grande. A j fijo hay sólo $k-j-1$ bloques distintos del que se elige pendientes de comprobar. Con $d=k-j$ resulta
$$
 (k-j-1)\sigma=(d-1)\rho^d \frac{\rho^j}{16k}
          \le \frac{\rho^j}{4k}
$$
por $0<\rho\le1/8$. De ahí las opciones requeridas. Esto resuelve la duda sin cambiar parámetros. Los candidatos mantienen tamaño al menos $\sigma m$, y una dirección entrante se prueba aplicando la misma (5) a los subconjuntos en orden inverso. La diagonal no aparece en las extensiones por la disjunción de bloques.

Dos arcos tienen pares de extremos subyacentes distintos, de ahí que uno de los extremos del primero se pueda variar dejando intacto el segundo. Dada la columna o fila fija, un color prescribe a lo sumo una elección de extremo libre. Se pierden $O(k^4m^{k-1})$ inyecciones con constante uno suficiente. Que un arco reutilice c es imposible por la diagonal. No hay que sumar las pérdidas sobre los torneos para concluir que una misma pieza sirve para todos ellos. El recuento global tampoco sobrecuenta, pues las piezas de la partición son disjuntas en sus entradas. El paso a las entradas excepcionales usa la monotonía de los requisitos de presencia. En B la ausencia de las opuestas se verifica en la matriz original con la misma diagonal c. La partición para aplicar la afirmación global a las entradas excepcionales puede cambiar por completo. Los factores exponenciales de $k^2$ no afectan la estimación de logaritmos iterados, y la cota de iteraciones de (3) es $\exp(O_\delta(k))$.

## Alcance y refuerzo posible

La traducción a tres partes sólo usa la implicación de que las opuestas darían cuatro ternas sobre a lo sumo siete puntos. Usar cualquiera de las partes como colores da tres afirmaciones separadas. La eliminación de las repeticiones incidentes en [mitad](810/mitad.md) conserva una matriz propia de densidad positiva si la doble cubierta original la tiene. No se deduce que no existan coloraciones B a densidad positiva.

Para $\delta,\gamma>0$ fijos se puede permitir $k\le c_{\delta,\gamma}\log(\log^* n)$ dejando a lo sumo $\gamma n^2$ entradas sin garantía de servir como primer vértice de **todos** los torneos. Tomar $\delta'=\min(\delta,\gamma,1)$ en (2)–(5), y reservar k bloques disjuntos de tamaño $\lfloor m/k\rfloor$ en cada pieza. Por cada bloque hay menos de $\sigma m$ entradas de M que envían menos de una fracción $\rho$ de arcos al bloque en la matriz con diagonal, y menos de $\sigma m$ en el sentido contrario, por (5). Descartar esas entradas como posibles raíces, conservándolas como destinos. Se descartan menos de $2k\sigma m\le \delta'm/8$ en total por pieza. Junto con los cuatro descartes anteriores esto es suficiente. Para cada raíz que queda, usar los otros $k-1$ bloques distintos del que la contiene o cualesquiera $k-1$ si estaba entre los sobrantes. La primera elección ya satisface los dos sentidos a todos esos bloques. Desde $j=1$ se repite la inserción. De los extremos de dos arcos distintos en su diferencia simétrica, al menos uno es distinto de la raíz fija. Por tanto el descuento por colores es ahora a lo sumo $k^4m^{k-2}$ frente a por lo menos $(\rho^k m/(4k))^{k-1}$ candidatos. El mismo umbral de m de §3 alcanza. En particular se puede escoger una raíz y exigir todos los torneos con esa raíz, y para k fijo esto da también la última afirmación con $b'_{\gamma,k}$ independiente de la densidad si se usa sólo $\min(\gamma,1)$ para los descartes.

Comprobación posterior. La versión de §3 con d incorporada durante la revisión ya contiene la cuenta indicada.
