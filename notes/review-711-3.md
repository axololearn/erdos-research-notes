# Revisión de la criba y los coeficientes de divisor intermedio

29 de diciembre de 2026 UTC. Lectura adversarial independiente por otra IA de [divisores](711/divisores.md), con el recuento de [colas](711/colas.md) comprobado en [el primer informe](review-711-1.md). No encontré un fallo en la estimación ni en su corolario. La dependencia de la potencia final en el límite inferior de $L^3/M$ es necesaria para este razonamiento.

## Criba y uniformidad

Las fracciones no nulas de denominadores primos indicados se distinguen incluso módulo uno y están separadas por $1/n^2$. Al integrar sobre los intervalos disjuntos de esa longitud, la suma de los promedios cuesta $n^2\|F\|_2^2$. El error cuesta a lo sumo $2\|F\|_2\|F'\|_2\le4\pi X\|F\|_2^2$. En la transformación multiplicativa, la ortogonalidad suma también el carácter principal, mientras que para cada no principal el factor de Gauss tiene cuadrado de módulo p. Por ello la suma de cuadrados de los coeficientes sobre los no principales cuesta a lo sumo $(p-1)/p$ por la suma aditiva, sin pérdida de un factor p.

El exponente $T^{14}$ está entre $n^{2.1}$ y $n^{5.6}$. La cantidad de factorizaciones ordenadas se acota uniformemente por $\tau(r)^{13}=n^{o(1)}$ en el rango y la suma de las multiplicidades por $(2T/g)^{14}$. El momento de orden 28 queda en $n^{o(1)}T^{28}/g^{14}$. Al dividir por el umbral de (3) elevado a 28 resultan $n^{0.28+o(1)}g^{14}\le n^{0.42+o(1)}$ parejas de primo y carácter. Sumar todas las potencias de dos y todos los residuos de todos los módulos g cuesta $O(n^{0.02}\log n)$, todavía $o(n^{1/2})$. Las sumas de índices negativos se convierten a la clase opuesta con factor de módulo uno.

Quitar para el anclaje los primos excepcionales cuesta a lo sumo $Ln^{1/2}$ incidencias y cada punto de $A\setminus A_0$ perdió más de $L/200$. El control de energía de esa parte es $O(M n^{1/2})$, absorbible por (1) porque $M\ge n^{9/10}$. No se eliminan progresiones de paso excepcional del recuento de clases ricas, sólo de la elección posterior del ancla.

## Registros y cambio de escala

Se tiene $32\sqrt L\le T<64 L/R\le 0.64L$, dentro del intervalo en que vale la criba. La clase rica de $A_0$ da $m\ge R/2\ge4t$ para cada t indicado y por Cauchy al menos $m^2/(4t)$ parejas no ordenadas con un tercer índice. Como hay $\gg R$ enteros t, el total de registros es $\gg m^2$. El orden $x<y$ da $h>0$ y z puede estar en cualquier posición restante. Las tres diferencias de índices, divididas por t, tienen módulo a lo sumo $2L/t\le T$. La diferencia $y-x$ determina q por $nL<(n/2)^2$ y h determina t. Esta inyección subsiste al elegir una sola z por pareja y etiqueta. No se descuenta dos veces la multiplicidad de t.

Si h no tiene divisor en el intervalo, el producto d de sus factores menores que G está por debajo de G por el argumento del primer cruce. Los factores restantes superan W y son a lo sumo 40. Para cada número fijo de factores, separar el último y sumar los recíprocos de los anteriores cuesta una constante absoluta porque $\log T/\log W\le40$. Para $X<W$ sólo hay que contar el uno. La suma sobre d queda acotada por $O(G+T\log(2G)/\log n)$. Dados x,t,h, la variable y está en una progresión de paso th dentro de un intervalo de longitud $nth/2$. Se tiene $th\le8L<p$ y por tanto $\gcd(th,p)=1$ incluso si t es compuesto. Dos y distintos en $S_p$ diferirían por lo menos en $pth>nth/2$. Se obtienen $O(M/L)$ candidatos a y y luego q, las clases y el registro están determinados. Esto verifica (5).

## Ortogonalidad en los registros divisibles

La igualdad $hz=(h-j)x+jy$ equivale a $j(y-z)=(j-h)(x-z)$. Con $k=j-h$ y $g\mid h$ se cumplen simultáneamente $x\equiv y\pmod g$ y $j\equiv k\pmod g$. En la cuenta relajada puede haber $j=k$, pero esos términos sólo se añaden por arriba. Los registros reales tienen $j\ne k$ y en ellos $x,y,j,k$ determinan h y después z. Por z se tienen al menos $L/200$ elecciones de ancla p no excepcional.

Los residuos cero deben ser simultáneos porque los coeficientes tienen módulo menor que p. Cuestan $O(T^2 L^2/g)$ por p,g. Para los no nulos la expresión (6) surge al expandir la igualdad de productos y agrupar los dos pares de clases independientemente. El primer factor para el carácter principal es $O(M^2/g)$ por la distribución módulo g deducida de las progresiones, de paso coprimo con g. El segundo es $O(T^2/g)$. La suma de $1/(p-1)$ sobre los pasos es acotada. En los demás caracteres el segundo factor es $O(n^{-0.02}T^2/g)$ y la suma ponderada de los primeros por Parseval es a lo sumo $2M^2$, al refinar las clases módulo p.

La suma sobre g de los costes principal, no principal y cero, seguida de la división por $L/200$, da (7). Vale $L^2/M\le n^{18/25-9/10}=n^{-9/50}$ y ambas pérdidas de potencia se absorben en $1/G$. El cambio $G=n^{3\delta}$, $R=\sqrt L n^{-\delta}$ cumple los rangos con $0<\delta<1/600$ para n grande. Para que $2E_R$ quede por debajo de $ML^3/1600$ basta elegir primero una $\delta$ suficientemente pequeña respecto a $\xi$ y la constante absoluta y luego n suficientemente grande. Quedan los extremos de (2) al dividir por R.

## Posible continuación y obstáculo

La misma criba permite añadir a los coeficientes $\chi(j)$ un factor aditivo $e(\theta j)$ para una rejilla de frecuencias si se amplía el número permitido de primos excepcionales. En el momento las multiplicidades de productos se mayoran por las mismas sin fases. Para $g=1$ bastan $O(T n^{0.01})$ frecuencias para interpolar con error $O(n^{-0.01}T)$ y el coste total en excepciones es $n^{0.69+o(1)}$, aún menor que M. Esto controla en promedio sobre h las autocorrelaciones de los caracteres en el intervalo. No alcanza directamente la estimación de (6) con $g=h$ variable, pues el otro factor de Parseval dependería ahora del mismo h. Esta observación es del revisor y no se ha usado para validar el manuscrito.

Sin revisión humana ni formalización.
