# Revisión adversarial de dobles en 600

29 de diciembre de 2026 UTC. Contrasté [dobles](600/dobles.md) con [supresión](600/supresion.md), [prioridad](600/prioridad.md) y la composición de [cociente](600/cociente.md). No encuentro una objeción invalidante al $23/12$.

## Piezas ordinarias

* De $e(H)\ge b-1$ resulta $m\le2b+1$ y de $e(H)<9m/20$ resulta $3b<29m/20$. Ello exige $m<30$. Para m no múltiplo de once, $3\lceil 2m/11\rceil\ge 3(2m+1)/11$, suficiente hasta $m=27$ inclusive. Para 28 y 29 son seis triángulos. Con 22 el intervalo $[10.5,638/60)$ no contiene un entero. Con 11 hay cinco vértices y cuatro aristas, en un árbol subcúbico. Si no es un camino, hay un vértice de grado tres, otro de grado dos y tres hojas. Las tres hojas son independientes y sólo dos tocan al de grado tres. En el camino las posiciones impares son admisibles.
* Al retirar ceros una pieza ordinaria no puede generar una pieza excepcional. Las aristas de ésta ya tendrían dos testigos y no hay modo de conectar otra parte de la componente auxiliar por arista compartida. Una arista con dos testigos se pierde sólo si se retira un extremo o ambos testigos. La corrección por los dos extremos cancelada por la probabilidad de retirar ambos testigos da el límite superior $2p$. Así la pérdida media es a lo sumo $(3-x)p\le 51p/20$ en el segundo régimen.
* Para cada triángulo extraído después de ver los ceros, los duplicados tienen ley uniforme en los h vértices restantes. Los tres eventos de doble par cuentan tres veces la triple coincidencia. La corrección indicada es exacta y $(50/51)(3-2\cdot0.018)>2.8$. Se multiplican esperanzas por condicionamiento sin presuponer independencia de triángulos. El emparejamiento duplicado produce dos triángulos que pueden compartir la tercera posición sin compartir aristas. Si esa posición participa en más ternas, un triángulo extra se proyectaría sobre las tres aristas de una única terna original seleccionada, imposible en el diseño interno.

## Excepciones

* En el octaedro, dos dobles en la misma parte permiten asignar cuatro posiciones a los cuatro pares entre las demás partes. Con tamaños 3,3,2 las aristas $(1,1),(2,2)$ no tienen ninguna arista del segundo emparejamiento dentro de sus cuatro extremos. Las aristas $(1,3),(3,2)$ tampoco tienen una del primero dentro de sus cuatro extremos. Por tanto cada vértice de la parte de tamaño dos soporta exactamente sus dos triángulos y cada arista entre las dos primeras partes aparece exactamente en uno. Las posiciones sobrantes se pueden ignorar.
* Para $Z=2$ perder dos triángulos sólo es posible con los ceros en una misma parte. Para $Z\ge3$ la estimación por pares supera ya dos. Hay quince pares y tres pares especiales. La contribución de $DZ$ usa treinta pares ordenados de vértices distintos y la de $\binom D3$ usa veinte ternas. La cota $D-\binom D3\le\min(D,2)$ vale hasta $D=6$ y si hay ceros la resta adicional de DZ deja el resultado no positivo. La normalización de la pieza es tres aristas por triángulo sobre doce. El coeficiente de $p^2$ es $(18+30n/(n-1))/4<12.01$. En $K_4$ es $6+6n/(n-1)<13$ para la cota anterior.

## Márgenes

Para $n\ge3000$ se tiene $k\ge51$, $p\le169/10000+1/3000<0.01725$. Verifiqué con fracciones exactas los márgenes de las cuatro estimaciones sobre $12/23$ en los extremos desfavorables, en el orden del texto.

| Régimen | Margen |
|---|---|
| Pocas aristas con dos testigos | $839/165600$ |
| Demás piezas ordinarias | $352302565203/2530000000000000$ |
| Cuatro vértices | $19200261/2300000000$ |
| Octaedro | $720173333/4600000000000$ |

Las dos funciones de las excepciones tienen derivada positiva en el intervalo. Usar simultáneamente las posiciones de varias piezas no crea un triángulo con proyección en piezas diferentes. Se mantienen las n posiciones globales y se puede pasar a máximos y después a los umbrales que suman uno.
