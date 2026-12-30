# Trasladar el borde sólo con la distribución de los primos

30 de diciembre de 2026 UTC. Alternativa al paso de los tres primos casi iguales de [trasladar §2](trasladar.md), bajo las mismas hipótesis. No hace falta representar un entero prescrito por un número acotado de primos.

Las diferencias entre los primos en $(.52k,.54k]$ tienen máximo común divisor dos para k suficientemente grande. Son pares. Si no fuera dos, todos esos primos estarían en una misma clase módulo $q=4$ o módulo un primo impar q. El intervalo contiene $(1+o(1)) .02k/\log k$ primos, por lo que el espaciado q forzaría $q\le 2\log k$. Para $q=3,4$ basta la distribución entre ambas clases reducidas por el teorema de los números primos en progresiones de módulo fijo. Para $q\ge5$ primo la [desigualdad de Brun y Titchmarsh](https://teorth.github.io/expdb/blueprint.pdf#page=158) de Montgomery y Vaughan da, con $y=.02k$,
$$
             \pi(.54k;q,a)-\pi(.52k;q,a)
                 \le \frac{2y}{(q-1)\log(y/q)}
                 \le (1/2+o(1))\frac{y}{\log k}
$$
uniformemente. Los redondeos de los extremos se absorben en el término pequeño. La clase es reducida pues q es menor que los primos contados.

Escribimos $h=a'-a$ como suma de diferencias de esos primos, con repeticiones, para $1\le a\le .4k$, $a'\in[.23k,.26k]$ y h par. Elegir un sumando positivo si la posición es inferior al objetivo, uno negativo si es superior y parar al alcanzarlo. El paso correspondiente existe porque los sumandos pendientes suman el desplazamiento pendiente. Cada paso mide a lo sumo $.02k$. Tras el primer cruce del objetivo la posición queda entre $.21k$ y $.28k$. Antes se mantiene entre los extremos pedidos.

Para realizar el paso $p-p'$ sobre el menor de dos índices de distancia $x,x+d$, $0\le d<.01k$, reflejar a la vez en $c=k-p$ y después en $c'=k-p'$. Los índices iniciales de cada paso tienen distancia a lo sumo $.41k$, menor que c. Las distancias intermedias son positivas y menores que $c'$ porque las finales $x+p-p'$ y $x+d+p-p'$ son positivas. Cada pareja de reflexiones restaura los lados y conserva el valor de la forma. Se obtiene el traslado exacto. Tampoco fijamos aquí un umbral efectivo de enlace.
