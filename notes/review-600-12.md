# Revisión de la extracción con doble regularidad

29 de diciembre de 2026 UTC. Lectura independiente de [doble regularidad](600/doble-regularidad.md), incluida la [cota de comparación por arriba](600/extraccion.md#7-reducciones-de-más-de-una-unidad). No encontré una objeción invalidante. Dictamen de IA sin revisión humana ni formalización.

## Tipos y multiplicidades

La complementación simultánea en el segundo bloque permite cambiar el bit de la posición distinguida sin dejar de preservar X e Y. Con las permutaciones que fijan esa posición se obtiene transitividad en X. El cambio simultáneo del bit distinguido en los dos lados intercambia las familias y respeta la relación. Ambas acciones descienden a las parejas de complementarios. Cambiar a un solo representante tampoco altera la compatibilidad, por ser exactamente mitad de coincidencias en cada bloque. El vecino propuesto para la positividad de D existe porque en el segundo bloque quedan al menos p unos y p ceros tras quitar la posición distinguida. Incluso sin Stirling, en la suma de Vandermonde para $\binom{4p}{2p}$ basta el término central y los dos contiguos para obtener
$$
 D/w\le 1/(1+2(p/(p+1))^2)\le8/17\qquad (p\ge3).
$$

No se exige que w divida a r. La cantidad de réplicas de cada tipo es s o $s-1$, en ambos casos al menos b. En cada destino compatible el rango cíclico de q residuos da entre $q-1$ y q vecinos. La misma cuenta en sentido inverso resta el rango al índice. Como $h\le Db/4\le r/8$, se tiene $m\le9r/8$. Para b grande, $Dq/h\le (b/4+2)/(b/4-1)<3/2$, por lo que el total prescrito cabe en $2rh$. El grafo completo de compatibilidades aporta al menos $mDb\ge4mh$ aristas y su grado máximo es $Ds\le(m+w)/2<r$ para r grande. Añadir aristas suyas arbitrarias hasta llegar al total no hace peligrar ninguno de los límites de grado. El recorrido cíclico recibe $fr$ asignaciones por cada lado repartidas por igual y ninguna fila repite un destino. La compatibilidad con los rellenos sale del cambio en la posición distinguida que lleva Y a X. No se necesita compatibilidad entre rellenos.

Cada pareja de palabras adyacente a otra da cuatro aristas entre vértices separados, aun si varias copias llevan la misma palabra. El grado central por palabra es $2r$ y se divide exactamente en r vecinos de cada bit por posición. Para la tercera parte $t_2\equiv1\pmod{t_1}$ permite escoger $1\le u_2\le t_1$, incluso para residuo nulo. El entero $u_1$ queda positivo por $t_1t_2<r$. El recuento por posiciones y bits da el orden, los grados y el número r de triángulos tanto en aristas centrales como exteriores. Por suma de grados se recupera $24r^2$.

## Marcas y prohibición de distancia

Un borrado hacia la tercera parte marca a lo sumo una posición del núcleo. No se cobra una vez por triángulo ni se necesitan los pesos de las posiciones. Al restringir a $i,k<b$ todos los tipos siguen presentes. Para d fijo, el mapa entre x y el complemento con cambio en d es inyectivo y llega a Y porque los bits originalmente opuestos se vuelven a equilibrar al cambiar también el distinguido. En la suma sobre d cada marca de la posición d se paga una vez a lo sumo, y las palabras con demasiadas marcas cuestan a lo sumo $1000\sigma W$ por d. El promedio restante por d, dividido por W, es al menos
$$
 (2p+1)/(4p+1)-2\sigma-1000\sigma>1/3.
$$
Fijar los valores opuestos pierde un factor dos y la permutación se logra por promedio con probabilidad $1/C$ por palabra. Con esa permutación cada primer bloque determina la palabra completa. La desigualdad $W\ge C^2$ es inmediata por el crecimiento de los coeficientes centrales.

La semidistancia es $2p-z\cdot z'$ para peso $2p$. Con primer bit fijo no puede ser $2p$, y para palabras distintas tampoco cero. Si no es p, no se anula en el cuerpo primo y el polinomio de la nota da cero fuera de la diagonal y uno en la diagonal. La reducción multilineal sobre puntos binarios conserva todas las evaluaciones y el grado total no supera $p-1$. El número de monomios se acota usando peso $1/3$ en el binomio, y el número de grupos usando peso $1/200$ para las marcas y dos elecciones por bit marcado. El producto de bases sin el factor exterior dos es menor que $1.8$. Esto contradice $C/6\ge2^l/(6(l+1))$ para l grande.

Las marcas se comparan en dos palabras de X pero la arista utilizada termina en Y. La proyección de todas las marcas de cada pareja al mismo conjunto R y la coincidencia de los bits allí impiden que cualquiera de esas posiciones proyectadas sea una coincidencia entre x e $y(x',d)$. La posición distinguida tampoco coincide y d sí coincide, sin marca en ninguno de los extremos por las condiciones de selección. Quedan $2p$ y $2p+1$ posiciones comunes, por lo que se trata de una arista central prescrita y sus r testigos conservan ambas aristas exteriores. Debe haberse eliminado la central. Los pares de índices diferentes exigen aristas distintas aunque se repitan palabras como etiquetas. La cuenta de pares inicial es $\lfloor b/2\rfloor\lfloor b/4\rfloor$ y al retirar los malos se pierden a lo sumo $2b^2/100$, suficiente para quedar por encima de $b^2/20$. Esto supera el presupuesto por $b/(Wl)\to\infty$.

## Uniformidad y constante

El argumento con números de triángulos da al menos $je(G)/3$ triángulos destruidos y cada arista borrada estaba en r inicialmente. El máximo de las dos cotas de pérdida domina la mitad de su suma. El ejemplo de líneas del cubo tiene tres partes de cuatro vértices, un testigo por arista y grado cuatro, y la ampliación uniforme por r preserva los recuentos pedidos. Se puede reducir la constante una sola vez para todos los j y todos los r restantes. La cota superior invocada vale incluso si además se prohíben las aristas supervivientes sin testigo.

Como comprobación adicional, los márgenes admiten $c=10^{-11}$ con logaritmo natural. Para $R=\log_2 r\ge65536$ se tiene $R/32<l\le R/16$, $W\le4r^{1/8}$, $b\ge r/W\ge r^{7/8}/4$ y $b/(Wl)\ge r^{3/4}/R$. Así se satisfacen las desigualdades anteriores y $12(l+1)(0.9)^l<1$. La fracción de (2) es al menos $10^{-7}R/(32\cdot24r)$, que aun dividida por dos cubre el término logarítmico. Para $R<65536$ basta $j/(3r)$, usando $j\ge1$.
