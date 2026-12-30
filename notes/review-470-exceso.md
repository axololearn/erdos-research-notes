# Exceso dos en el caso libre de cuadrados

30 de diciembre UTC. Leí [exceso](470/exceso.md) y [el programa](../experiments/470/exceso.py), incluida la criba de ocho.py. No encontré objeción invalidante.

Para la complementación basta el hecho de que el único divisor menor o igual a dos es el uno. En la reducción, aumentar un prefijo m con q primo nuevo reemplaza el exceso anterior E por $qE+\sigma(m)$, lo que excluye prolongar prefijos ya abundantes o perfectos. Para mantener la coprimalidad al agregar p basta la prueba del programa, ya que cada primo anterior q es impar y $q+1<p$, por lo que p no divide a. Así el inverso existe en todos los nodos donde se usa. El factor dos de la congruencia se cancela exactamente y el módulo no puede ser uno cuando m es no vacío.

Para una o dos incorporaciones la abundancia exige la desigualdad estricta $rD<4m$. Con dos primos el prefijo de uno más sigue siendo deficiente, así que $Dr-a$ es positivo y no menor que su mínimo representante estrictamente positivo J. Multiplicar $s(Dr-a)=a(r+1)-2$ por r da la comparación con X. La ejecución de rank agota hasta 25 inclusivos, pues sólo llega a t dos desde 23 primos y controla ambos finales posibles más el propio nodo. Los nodos con $Dp<a-2$ se saltan correctamente porque ya tienen exceso mayor que dos, y los casos de igualdad se visitan.

En size la prueba de producto es válida aunque el primer producto provisional con razón dos exacta aún no sea abundante. Cualquier solución necesita al menos esos factores y para su número de factores el coste mínimo se logra con los primeros disponibles. Al descartar el primero y empezar de nuevo se recalculan las dos cantidades desde m,a, sin guardar una razón antigua. Las listas son crecientes y sólo se conservan dentro de un prefijo fijo. Cuando $m^2\le N$ el representante X por debajo de m no permitiría poda. No encontré truncamiento que dependa de la última entrada de la criba. El módulo ocho comprueba además que las aserciones estén activas.

Repetí el programa completo en 37 segundos. Obtuve 228708 visitas y 200535 descartes finales en rank, 6666361 visitas y 5139822 descartes por el residuo en size. Los dos certificados son lógicamente independientes.

### Refinamiento opcional, sin usar en este cálculo

Poner $r_0=(a+J)/D$. Cualquier elección factible de dos primos debe satisfacer $XJ\le r_0(a(r_0+1)-2)$. En efecto $P(u)=u(a(u+1)-2)/(Du-a)$ decrece desde $r_0$ hasta r, pues el signo de la derivada es el de $Du^2-2au-(a-2)$, creciente allí y negativo en r por $r<s$. Por tanto $X\le rs=P(r)\le P(r_0)$. Se puede aumentar $r_0$ hasta cualquier cota inferior demostrada para r, redefiniendo simultáneamente J como $Dr_0-a$.
