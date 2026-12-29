# La única clase de tamaño mínimo en orden once

**[Corrección de atribución](frontera.md).** El mínimo de 21 fue anunciado previamente por Joaquim Manji-Jung. Aquí se estudia la equivalencia proyectiva de todos los ejemplos de ese tamaño.

29 de diciembre de 2026 UTC. Extensión de [la búsqueda de tamaño mínimo](once.md). El [informe de referencia](https://www.erdosproblemaday.com/day/1159-klein-blocks-pg2-11-and-the-q13-question) ya identifica como configuración de Klein dos soluciones de tamaño 21. Aquí se comprueba la exhaustividad para ese tamaño.

**Teorema.** Todo conjunto de 21 puntos que corta cada recta de $\mathrm{PG}(2,11)$ en uno a cuatro puntos es proyectivamente equivalente al conjunto de todas las permutaciones de coordenadas de los puntos
$$
              [1:0:0],\qquad [1:\pm1:0],\qquad[1:\pm1:\pm6],
$$
con signos independientes.

## Reducción

Por [once](once.md) no hay subconjunto bloqueador propio y por tanto cada punto admite al menos una tangente. En las mismas notaciones, para $n=21$ se tiene $t=28$, $21\le f\le30$, $A=105-f$. Cada punto tiene $1\le a\le5$. Si $a\le3$ entonces $d\le\lfloor(8+a)/2\rfloor\le5$, mientras que si $a=5$ se tiene $d\ge6$. Por tanto $(a-4)(d-5)\ge0$, de donde
$$
     fT\ge 5A+16f-20n=105+11f>14f .
$$
Hay una 4-secante con suma de tangentes al menos 15 en sus cuatro puntos. Reducir esa suma a 15 conservando cada entrada entre uno y cinco, ordenarlas y aplicar la misma normalización de [once, §2](once.md#2-coordenadas-y-reducción-exacta). Se obtienen cinco perfiles posibles.

## Enumeración

El [programa all21.cpp](../../experiments/1159/all21.cpp) conserva la búsqueda anterior, cambiando los perfiles y exigiendo al menos 17 candidatos afines con profundidad máxima 17. Al cubrir las rectas obligatorias se comprueba por aserción que se ha llegado a esa profundidad y se conserva el par de pendiente $\lambda$ y máscara de puntos afines. Se continúa la búsqueda en las ramas restantes. No hay que prolongar ningún nodo ya cubierto, pues el resultado previo exige al menos 17 puntos afines. El [registro completo](../../experiments/1159/all21.txt) incluye los nodos indicados.

| Perfil | Pares normalizados | Raíces | Pasan cobertura y tamaño | Nodos de búsqueda |
|---|---:|---:|---:|---:|
| 5541 |188|6 141 960|95 296|675 112|
| 5532 |188|15 354 900|341 788|2 460 748|
| 5442 |136|22 215 600|639 370|4 700 660|
| 5433 |136|33 323 400|1 158 444|8 565 918|
| 4443 |100|49 005 000|2 151 931|16 134 167|

Quedan seis pares distintos. El [verificador](../../experiments/1159/klein.py) comprueba directamente el espectro de Klein en coordenadas homogéneas y para cada par busca una transformación de la forma
$$
                 (x,y)\mapsto (a x+b y+u,\ c x+d y+v)
$$
que lleve el conjunto de Klein a ese resultado, incluidos los puntos del infinito mediante la parte lineal. Los coeficientes en el orden del registro son

| $\lambda$ | a | b | u | c | d | v |
|---|---|---|---|---|---|---|
|2|0|3|2|3|3|9|
|2|2|2|7|0|4|6|
|6|0|3|2|4|7|3|
|6|2|2|7|0|2|8|
|10|2|2|7|2|9|7|
|10|0|3|2|3|0|2|

Todos los determinantes $ad-bc$ son no nulos. La igualdad de los conjuntos transformados con las seis salidas concluye la clasificación. $\square$

Desde la raíz del repositorio puede reproducirse con Clang y Python 3.8 o superior.

~~~sh
clang++ -std=c++17 -O3 -Wall -Wextra experiments/1159/all21.cpp -o /tmp/erdos1159all21
/tmp/erdos1159all21 > /tmp/erdos1159all21.txt
cmp /tmp/erdos1159all21.txt experiments/1159/all21.txt
python3 experiments/1159/klein.py
~~~
