# Revisión adversarial del descenso de las hojas

29 de diciembre de 2026 UTC. Lectura independiente por IA de [descenso](195/descenso.md), SHA-256 **561384cadf0fb7667448ddadb78bc453bae123d693f5c1230bca4ecf0342f869**, con el cuantificador de [empalme](195/empalme.md). Sin revisión humana ni formalización.

**Dictamen.** No encuentro un fallo en ninguno de los dos enunciados. La misma idea permite reducir el factor 160 a 35, como detallo al final. Esta mejora es una propuesta de la revisión, separada del texto examinado.

## Sólo negativos

1. La biyección $v\mapsto-1-v$ transporta todos los nodos porque respeta la congruencia y la no congruencia módulo cada potencia de dos. Cambia el signo del paso, permitido aquí. Si x e y se separan en un nodo, los cuatro términos de la progresión que comienza en uno y continúa por el otro alternan entre los dos hijos del nodo. En la primera orientación $2x-y,3x-2y<0$ en índices, sus etiquetas no negativas están libres porque P sólo contiene negativos y se comparan con preferencia inversa. La segunda orientación usa dos destinos de índice positivo. Si ambos estuviesen libres, sus etiquetas irían en el orden debido en la segunda cola. Así se obtiene (1) sin presuponer la relación de orden entre x e y dentro de P.
2. En la comparación de hojas el requisito realmente usado es $Y_j>2L$. Para el primer y y cada sustituto posterior se tiene $2x<y$ por la elección de x. Si los residuos de las dos hojas son congruentes módulo $2^h$ y distintos módulo $2^{h+1}$, entonces $2y-r\equiv r\pmod{2^{h+1}}$, así que x sigue del lado anterior. El destino $3y-2x$ se mantiene en el hijo posterior porque difiere de y en un múltiplo de $2^{h+1}$. No se necesita que permanezca en la hoja j. Puede cambiar el x al iterar, pues siempre se elige con el residuo que envía $2y-x$ a la hoja prescrita r. La cadena de segundos destinos crece estrictamente dentro del mismo conjunto finito S. Por tanto una iteración termina en un primer destino y da (2).
3. Las hojas 17 a 24 son exactamente el hijo anterior del hijo posterior de la raíz. Para un x de la otra paridad, el segundo destino difiere de y en dos módulo cuatro. Está en las hojas 25 a 32. La comparación de hojas lo excluye incluso si todas las preferencias de los nodos más profundos se invierten. Para dos hermanas, las dos y difieren en 16 módulo 32. El doble de la diferencia es 32 módulo 64, de modo que usar un único x por pareja y r suministra **las dos** prolongaciones del residuo. Cada pareja de hermanas puede usar su propio x.
4. El paso 18 a 23 tiene cinco comparaciones consecutivas y da $Y_{18}\ge32(M-L)+L\ge24M$. El paso a la paridad e de índices corresponde a las etiquetas $v=(1-e)+2j$ porque $-1-v=e+2(-1-j)$. La división por dos deja las 32 clases reducidas con un valor a lo sumo M y otro al menos $Y_{18}-(L+1)/2\ge4M$. La restricción pierde todas las etiquetas de B y por lo menos una se pierde. La hipótesis se reproduce con parámetro mayor, pero decrece la cardinalidad entera no negativa. El inicio con L igual a 32 usa correctamente los dos intervalos de 32 elementos simultáneos.

## Clase arbitraria y condición de empalme

Sea $q=a+1$, incluida la posibilidad $q=1$. Las a etiquetas no negativas usadas ocupan a lo sumo a clases, de modo que la elegida puede carecer de todas ellas. Para $0\le r<q$ se tiene $r+qj\ge0$ si y sólo si $j\ge0$. Escribiendo $q=2^h u$ con u impar, la diferencia de dos índices se multiplica por q, por lo que el primer bit de separación avanza exactamente h posiciones. La imagen de un nodo módulo $2^k$ queda en una clase módulo $2^{k+h}$ y las dos imágenes de sus hijos caen en sendas clases distintas módulo $2^{k+h+1}$. No se requiere que la imagen llene los hijos. Las preferencias se inducen en cada nodo y permanecen opuestas en las dos colas incluso para índices negativos. Cada progresión en la restricción se elevaría a una de paso q veces el local. La clase elegida usa al menos los índices negativos $-1,\ldots,-160$ si $B\ge160q$. Ello contradice el primer enunciado.

En E((0)) se puede fijar por ejemplo $A=0$. Entonces existe un H finito elegido antes de B, y todas las etiquetas no negativas de cada prefijo prolongado están entre cero y H, incluido el cero inicial. Se tiene $a\le H+1$ independientemente del orden o de la elección del árbol. Pedir $B=160(H+2)$ contradice la desigualdad estricta de la segunda parte. La conclusión concierne sólo al mecanismo de empalme de dos colas con ese orden de cuantificadores.

## Refuerzo posible a 35

Usar $Q=16$ y $L\ge1$ entero. Pedir que cada hoja tenga un elemento a lo sumo L y que **alguna** de las hojas 13 a 16 tenga un máximo estrictamente mayor que $2L$. Esa unión es una sola clase módulo cuatro. Para iniciar basta $[0,34]\subseteq S$, pues cabe tomar $L=15$ y una de las cuatro posiciones 31 a 34 cae en esa clase.

La cuenta (2) para $Y_j>2L$ obliga a que todos los máximos de las hojas 9 a 12 superen $2L$. Cada máximo de las hojas 13 a 16 es menor que cada uno de ésos. Si supera $2L$, usar la comparación, y si no, es inmediato. Como antes, para cada residuo r del hijo anterior y cualquier máximo y de las hojas 9 a 12, escoger $x\le L$ con $x\equiv2y-r\pmod{16}$. El segundo destino está en 13 a 16 y se excluye por tamaño. Así se fuerza $2y-x$.

Poner $M=Y_{11}$. Con $Y_{11},Y_{12}$, que son hermanas, y un mismo x para ambas en cada r, se obtienen las dos prolongaciones módulo 32 con índices a lo sumo $2M$. Al restringir al hijo anterior de paridad e, las 16 hojas reducidas tienen cada una un índice a lo sumo M.

Para la condición de máximo grande sólo hace falta una marca en la clase módulo cuatro correspondiente a las nuevas hojas 13 a 16. Elegir r en la paridad e que se reduzca a esa clase, esto es, $r\equiv e+2j\pmod8$ si la clase pedida en índices reducidos es j módulo cuatro. Usar únicamente $Y_9$ para ese r. El máximo reducido correspondiente es al menos
$$
 Y_9-(L+1)/2\ge4M-3L-(L+1)/2>2M,
$$
ya que $M>2L$ y L es un entero positivo. No se necesita que ambas prolongaciones tengan un máximo así. Se recupera la hipótesis con M y disminuye la cardinalidad de S. La misma contradicción prueba que el intervalo de 35 índices iniciales es imposible. El paso a prefijos mixtos da entonces $B<35(a+1)$.
