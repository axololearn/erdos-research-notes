# Veintiún puntos son necesarios para el tope cuatro en orden once

**[Corrección de atribución](frontera.md).** Joaquim Manji-Jung ya anunció el mínimo de 21 en diciembre. Esta búsqueda aporta una vía alternativa.

29 de diciembre de 2026 UTC. Candidata de IA con búsqueda finita. Resultado parcial para [Erdős 1159](fuentes.md).

**Teorema.** En $\mathrm{PG}(2,11)$ el tamaño mínimo de un conjunto de puntos que corta cada recta en uno a cuatro puntos es 21.

La existencia a tamaño 21 es anterior. La [nota del 14 de octubre, actualizada el 24 de octubre](https://www.erdosproblemaday.com/day/1159-klein-blocks-pg2-11-and-the-q13-question) identifica la configuración de Klein, registra un testigo anterior de Illés y Pisinger y deja expresamente pendiente si el mínimo es 19, 20 o 21. Aquí se excluyen los tamaños menores sin invocar clasificaciones de bloqueadores pequeños. Es un resultado sobre el tamaño en orden once. El tope óptimo en ese plano ya se conocía y el problema general sigue abierto.

## 1. Cuatro haces simultáneos

Suponer que el conjunto existe con a lo sumo 20 puntos y tomar un subconjunto minimal para la propiedad de cortar todas las rectas. Conserva el tope cuatro. Escribir n para su tamaño. Por minimalidad cada uno de sus puntos está en una tangente, es decir, una recta que lo corta sólo en ese punto.

Llamar A, B, C y f a las cantidades de rectas de tamaños uno, dos, tres y cuatro. Por las cuentas de rectas, incidencias y parejas ordenadas,
$$
 A+B+C+f=133,\quad A+2B+3C+4f=12n,\quad 2B+6C+12f=n(n-1).
$$
Por tanto $t=B+C=(-n^2+49n-532)/2\ge0$, así que $17\le n\le20$. En particular

| n | t | f mínimo por $B\ge0$ | f máximo por $C\ge0$ |
|---|---|---|---|
| 17 | 6 |20|21|
| 18 |13 |19|23|
| 19 |19 |19|25|
| 20 |24 |20|27|

Se usan $B=133+2t+3f-12n$ y $C=t-B$. Para cada punto P del conjunto, escribir a y d para el número de tangentes y de 4-secantes por él. Si por P pasan además b rectas de dos y c de tres, entonces $a+b+c+d=12$ y $b+2c+3d=n-1$. En particular
$$
     1\le a\le \lfloor(37-n)/3\rfloor,\qquad
            n-25+2a\le d\le\lfloor(n-13+a)/2\rfloor .
$$
Sumar a sobre los cuatro puntos de cada 4-secante y escoger una que maximice esta suma T. Entonces
$$
             f T\ge \sum_{P}a(P)d(P),\qquad
         \sum_P a(P)=A=133-t-f,\qquad \sum_P d(P)=4f.                 \tag{1}
$$

* Si $n\le19$ entonces $a\le6$ y cuando $a\le5$ se tiene $d\le5$. Por ello $(a-6)(d-5)\ge0$. En (1) resulta $fT\ge5A+24f-30n\ge19f$, usando $t\le19$.
* Si $n=20$ entonces $a\le5$. Para $a\le3$ se tiene $d\le5$ y para $a=5$ se tiene $d\ge5$. Así $(a-4)(d-5)\ge0$ y $fT\ge5A+16f-20n=145+11f>16f$ por $f\le27$. Luego $T\ge17$.

Ordenar de mayor a menor los cuatro números de tangentes en la 4-secante elegida. Podemos escoger subconjuntos de tangentes de uno de los cuatro perfiles siguientes, en ese orden:
$$
                (5,5,5,2),\quad (5,5,4,3),\quad(5,4,4,4),
                                      \quad (6,6,5,1).                \tag{2}
$$
En efecto, con cuatro entradas entre uno y cinco que sumen al menos 17 se puede reducir la suma a 17 y reordenar. Los tres primeros perfiles son todas esas particiones. Para $n\le19$ se puede truncar cada entrada en cinco, perdiendo a lo sumo dos de las 19 salvo que haya al menos tres seises, caso que permite el último perfil. No se presupone que los haces carezcan de otras tangentes.

## 2. Coordenadas y reducción exacta

Llevar la 4-secante al infinito por una transformación proyectiva y sus cuatro puntos, en el orden elegido, a las direcciones $\infty,0,1,\lambda$ con $2\le\lambda\le10$. Para ello basta tomar los vectores de las primeras dos direcciones como base y reescalarlos para que su suma dé la tercera. En el plano afín las rectas verticales son $x=j$ y las demás $y-tx=j$. En cada dirección especial prohibir los interceptos j de las tangentes escogidas. Quedan a lo sumo 16 puntos afines por elegir, al menos 13 por el límite inferior para n. Sólo pueden estar en la intersección de los cuatro conjuntos permitidos. Por cada recta de las cuatro direcciones se permiten de cero a tres puntos afines, por cada recta de las otras ocho se exigen de uno a cuatro.

Codificar cada subconjunto de interceptos por una máscara de once bits, con bit j de valor $2^j$. Para las dos primeras máscaras se toma sólo el par lexicográficamente mínimo bajo
$$
                  (x,y)\mapsto (u x+v,u y+w),\qquad u\ne0 .
$$
Esta acción fija todas las direcciones. Para cada u se pueden minimizar por separado las traslaciones de las dos máscaras y luego minimizar el par sobre u. Las dos máscaras restantes se recorren íntegramente con sus tamaños prescritos, lo cual incluye sus imágenes por la transformación elegida. No se exige simetría al conjunto de puntos.

## 3. Cálculo

El [programa once.cpp](../../experiments/1159/once.cpp) construye las 132 rectas afines y representa los 121 puntos y las 88 rectas obligatorias mediante sendas máscaras sin signo de 128 bits. Las 44 rectas restantes se gestionan también en arreglos ordinarios. Para cada elección de $\lambda$ y tangentes normalizadas se forma el conjunto de candidatos afines. Descartar si hay menos de 13 puntos o si alguna obligatoria no tiene ninguno.

En cada nodo se llevan las rectas obligatorias no cubiertas, los puntos disponibles y los conteos de los puntos elegidos en las 132 rectas. Terminar con testigo al cubrir las obligatorias. Si no, descartar al tener 16 puntos afines o si hay alguna obligatoria pendiente sin candidato. Elegir una pendiente con el menor número de candidatos. Se ramifica sobre su primer punto elegido en el orden de índices $11x+y$, excluyendo en cada rama los anteriores de esa recta. Eliminar asimismo todos los candidatos en cualquier recta que alcance su tope al incluir el punto. Al volver se deshace el incremento de los doce conteos. Toda solución que extienda el nodo tiene un primer punto sobre la recta escogida, y las exclusiones por saturación son obligatorias. Esto demuestra la exhaustividad.

Resultados del [registro](../../experiments/1159/once.txt). La columna de cobertura sólo exige que el soporte inicial toque las 88 obligatorias.

| Perfil | Pares normalizados | Raíces | Al menos 13 candidatos | Pasan cobertura | Nodos de búsqueda |
|---|---:|---:|---:|---:|---:|
| 5552 |188|42 993 720|42 167 992|5 910|39 137|
| 5543 |188|92 129 400|91 212 271|23 284|153 559|
| 5444 |136|133 293 600|132 401 694|49 538|335 703|
| 6651 |188|8 598 744|4 094 865|16|101|

Ningún testigo. Los descartes en (2) prueban la cota inferior. Desde la raíz del repositorio, con Clang y su extensión entera de 128 bits, se reproduce así.

~~~sh
clang++ -std=c++17 -O3 -Wall -Wextra experiments/1159/once.cpp -o /tmp/erdos1159once
/tmp/erdos1159once > /tmp/erdos1159once.txt
cmp /tmp/erdos1159once.txt experiments/1159/once.txt
~~~

## 4. Control positivo

Ejecutar el mismo binario con argumento 21 fija el perfil $(4,4,4,4)$ y permite hasta 17 puntos afines. Al encontrar testigo el programa lo imprime y sale con código uno. Se obtiene $\lambda=2$ y los índices afines
$$
         83,118,48,74,92,98,68,120,46,80,109,61,57,47,119,86,105 .
$$
El siguiente control independiente usa ecuaciones homogéneas en vez de pendientes. Da 84 tangentes, 28 rectas de tres puntos y 21 de cuatro. Esto prueba también la cota superior. $\square$

~~~python
from collections import Counter
ids = [83,118,48,74,92,98,68,120,46,80,109,61,57,47,119,86,105]
S = [divmod(i,11)+(1,) for i in ids]
S += [(0,1,0),(1,0,0),(1,1,0),(1,2,0)]
lines = [(a,b,1) for a in range(11) for b in range(11)]
lines += [(a,1,0) for a in range(11)] + [(1,0,0)]
assert len(set(S)) == 21
hist = Counter(sum((a*x+b*y+c*z)%11 == 0 for x,y,z in S)
               for a,b,c in lines)
assert hist == {1:84, 3:28, 4:21}
~~~
