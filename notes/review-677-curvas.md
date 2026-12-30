# Revisión de los factores compartidos en bloques

30 de diciembre de 2026 UTC. Leí [aristas](677/aristas.md) §§1–5. No hallé objeción invalidante. Las constantes absolutas en (2) y (3) se pueden mantener al variar simultáneamente k, H y D.

## Determinante

Las filas de B, al ser independientes y en número igual al de monomios de grado menor que d, admiten los interpoladores individuales de ese grado. La suma de éstos es de hecho uno, por lo que alguno no se anula en P. Multiplicarlo por $X-i$ lo anula en todos los puntos B, conservando el valor no nulo en P porque $-n-i\ne0$ incluso para $n=0$. La fila de P eleva el rango en uno con grado a lo sumo d. Después de restar la fila de P, cada monomio tiene diferencia divisible por el correspondiente $b_{ij}$. Para el determinante se pueden extraer todos esos divisores por filas. Aquí ni siquiera hace falta que sean coprimos. La cota inferior es estricta, superior a $8(d+1)H$. Por arriba basta
$$
             (r+1)3+dr+dH\le 3(H+1)+2dH\le4dH
$$
usando $d^2\le H$, $r+1\le k^3$, $d\ge16$. El argumento funciona para un conjunto vacío de celdas o para menos de r celdas, donde la dependencia de columnas es inmediata.

## Curvas y rectas

Para factores no lineales de grado e, una componente irreducible distinta de su conjugada tiene a lo sumo $e^2$ puntos reales. En una componente real irreducible tampoco se pierde una parte singular al usar la derivada parcial. La derivada en la segunda coordenada es no nula por irreducibilidad compleja y grado al menos dos. El máximo de la primera coordenada no situado en la frontera es singular o tiene tangente vertical, justamente lo que detecta esa parcial. Se puede contar con cuadrados cerrados y asignar puntos de borde a uno de ellos. Cada recta de corte tiene a lo sumo e encuentros, incluyendo tangencias. La traslación no nula no puede fijar la componente, pues después de un cambio lineal su polinomio sería periódico en la primera coordenada, por tanto univariado. Elegir una base entera por cuadrado ocupado y emparejar los demás puntos enteros con ella no repite parejas. Con $R=(k/e)^{1/3}\ge1$, el coste $e^2R^2$ coincide en orden con $ek/R$ y domina $e^2$. Sumar las potencias $4/3$ respeta el grado total con multiplicidades.

Para una recta $Ai+Bj+C=0$, el valor en P es exactamente $-A(n+i)-B(m+j)$ en cada punto de la recta. Cuando no es cero la coprimalidad entre celdas permite cobrarlo una sola vez, con módulo a lo sumo $2k(m+k)$ usando los términos originales. La cota de Cramer excluye dos alineaciones con P. En la excepcional el cociente reducido $s/t$ excede uno porque $m+j>n+i$. En particular dos puntos difieren en una cantidad de segundas coordenadas múltiplo de $s\ge2$. El reparto en intervalos diádicos no pierde la frontera superior y deja fuera sólo la inferior estricta. El término $dH$ se absorbe por $d\le k$ y la suma de cotas geométricas es uniforme.

## Igualdad del mínimo común múltiplo

El descuento de la factorial en (4) es válido primo a primo, incluidos los primos con una sola aparición. Para cada primo mayor que k la multiplicidad máxima del segundo bloque aparece en una sola columna y se recupera por igualdad en una sola fila. La pérdida de los factores pequeños es a lo sumo $\pi(k)H$. El signo y la escala de (4) son correctos. Para $H\ge16$, $\log_k m\ge H-\log_k 2$ deja margen suficiente para $.8kH$. La alineación única no retira más de $(k+1)H/2$ y por tanto quedan $.25kH$ para k grande. Los factores externos dividen enteros distintos de cero de módulo $\le2sk$ tras restar la ecuación de un punto de E. Aun si esos enteros se repiten, el producto de los $b_{ij}$ de fuera divide el mcm hasta $2sk$ por coprimalidad. De aquí $s\gg H\log k$ y la cota de tamaño de E.

Si $H\ge256$ y k es bastante grande según c, la potencia diádica D es al menos 16 y comparable con $\min(k,\sqrt H)$ por un factor absoluto. La masa sobrante $.125kH$ dividida entre $16H/D$ produce $kD/128$. Para $3/2<H<256$ se obtiene ya una cantidad lineal de celdas usando (4) y $w_{ij}\le H$. Para $H\le3/2$, el [teorema 1 de Baker, Harman y Pintz](https://www.cs.umd.edu/~gasarch/BLOGPAPERS/BakerHarmanPintz.pdf#page=1) sí admite el exponente .525 en el intervalo que termina en $m+k$, y $1.5\cdot.525<1$. El primo resultante es estrictamente mayor que m y no puede dividir el mcm del primer bloque. Para la consecuencia asintótica de (2) basta elegir D creciendo pero $o(k)$ y usar también la cota de E.
