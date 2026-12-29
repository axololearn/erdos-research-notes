# Toda solución de tope cuatro en el plano de orden trece tendría estabilizador proyectivo trivial

29 de diciembre de 2026 UTC. Resultado computacional para [Erdős 1159](fuentes.md). El [estudio del caso primo](https://erdosproblems.ai/wiki/research/leads/projective_plane_bounded_blocking) incluye el descarte de la simetría de Singer de orden tres. Se repite ese descarte dentro de una búsqueda que comprende todos los subgrupos no triviales de $G=\operatorname{PGL}_3(13)$. No es una búsqueda de todos los conjuntos.

**Rectificación bibliográfica, 09:31 UTC.** La [nota de Erdős Problem a Day del 14 de octubre](https://www.erdosproblemaday.com/day/1159-klein-blocks-pg2-11-and-the-q13-question) ya excluye toda simetría proyectiva no trivial, además del caso de Singer que se había identificado primero. El cálculo de esta sesión es una reproducción independiente, sin pretensión de novedad.

## Resultado

Si S corta toda recta de $\operatorname{PG}(2,13)$ en uno a cuatro puntos, ningún elemento de G salvo la identidad fija S como conjunto. En consecuencia, si existe alguna solución, hay al menos $810534816$ soluciones etiquetadas.

## Reducción a órdenes primos

Escribir s para la cardinalidad de S. La identidad (3) de [secantes](secantes.md) da
$$
 (s-28.5)^2\le80.25,\qquad 20\le s\le37.
$$
Contando bases ordenadas y dividiendo por doce se obtiene
$$
 |G|=13^3(13^3-1)(13^2-1)=810534816.
$$
De existir una simetría proyectiva no trivial, alguna de sus potencias tendría orden primo r entre $2,3,7,13,61$. Una matriz representante M cumple $M^r=aI$ para algún a no nulo. Los argumentos siguientes permiten conjugación por G y sustitución por una potencia generadora. En particular, el cambio de base puede trasladar S pero respeta todos los límites de incidencia.

* Para r igual a siete o sesenta y uno se puede reescalar M hasta $a=1$ por coprimalidad con doce. Hay un autovalor de orden r, pues la ecuación es separable y M no es escalar. El orden de trece módulo siete es dos. Por ello para siete los dos autovalores conjugados de orden siete determinan un subespacio racional de dimensión dos, núcleo del factor cuadrático en M. La recta correspondiente no tiene punto fijo y todas sus órbitas miden siete, incompatible con el límite inferior y el superior. El orden de trece módulo sesenta y uno es tres. No hay entonces ningún punto fijo, y ninguna órbita cabe en S.
* En característica trece y para $r=13$ podemos tomar $a=1$ y $M=I+N$ con N nilpotente. Si $N^2=0$, cada punto no fijo v está en una órbita de trece puntos sobre la recta generada por v y Nv. S quedaría dentro de la recta fija y no alcanzaría el tamaño mínimo. Para $N^2\ne0$ queda la única forma de Jordan de tamaño tres, caso `u` definido abajo.
* Para $r=2$ se diagonaliza sobre la clausura. Hay dos autovalores distintos con multiplicidades uno y dos. Frobenius conserva las multiplicidades, así que ambos son racionales. Su cociente es $-1$. Se llega al caso `2`.
* Para $r=3$ y a cubo se reescala a uno. Los autovalores pertenecen a $\{1,3,9\}$. Si se repite alguno se reescala el repetido a uno y se invierte M si hace falta, caso `3`. Si son distintos queda `d`. Si a no es cubo se puede invertir y reescalar M hasta $a=2$, pues $2^4=3$ módulo trece y las clases módulo cubos tienen orden tres en conjunto. El polinomio $T^3-2$ es irreducible sobre el cuerpo, luego cualquier matriz de esa clase es conjugada a la de `s` usando una base cíclica.

## Registro del cálculo

Los puntos se dan por su último componente no nulo normalizado a uno. Los mapas de la tabla actúan en $[X:Y:Z]$. Cada columna de la matriz de búsqueda es una órbita de puntos del mapa, y para cada forma lineal no nula hasta escala se cuenta cuántos puntos de cada órbita anula. Se conservan una sola vez las filas iguales. Todas las búsquedas devolvieron ausencia de soluciones.

| Caso | Imagen | Columnas | Filas | Nodos |
|---|---|---:|---:|---:|
| `2` | $[X:Y:-Z]$ |99|99|12216595|
| `3` | $[X:Y:3Z]$ |71|71|52707|
| `d` | $[X:3Y:9Z]$ |63|63|251416|
| `s` | $[Y:Z:2X]$ |61|61|1118579|
| `u` | $[X+Y:Y+Z:Z]$ |15|15|41|

En `u` y `s` se parte sin condiciones. En `d` se exige la órbita de $[1:1:1]$. En efecto, entre las tres rectas coordenadas caben a lo sumo doce puntos de S y los reescalados diagonales conmutan con el mapa.

En `2` y `3` se decide la inclusión del centro $O=[0:0:1]$ y se fija la intersección con el eje $Z=0$. Los cambios de base en las primeras dos coordenadas conmutan con el mapa y pueden llevar cualquier terna ordenada del eje a $\infty,0,1$ en la coordenada $X/Y$. Basta tomar los dos primeros vectores como base y reescalarlos para que el tercero sea la suma. Para uno, dos o tres puntos se toma el prefijo de ese orden. Para cuatro se prueban todos los cuartos valores de dos a doce.

Fijar ahora un orden en las catorce direcciones del eje, empezando por las que no pertenecen a S. Hay puntos de S fuera del eje y de O por el límite inferior de s. Probar cada dirección $[x:y:0]$ como la primera cuya radial desde O contiene un punto así, prohibiendo todas las órbitas no fijas de las direcciones anteriores. Un escalar común de las primeras dos coordenadas lleva ese punto a $[x:y:1]$ sin mover el eje punto a punto ni cambiar direcciones ni el mapa, luego se fuerza su órbita. Si O no pertenece a S, la primera dirección tiene necesariamente un punto así para cubrir su radial y no hace falta probar las demás.

Para cada inicio se lleva en cada fila el margen hasta cuatro y se mantienen las columnas disponibles, excluyendo las que superen algún margen. Se elige una fila aún descubierta con el menor número de opciones. Cada rama añade una de ellas y prohíbe las opciones anteriores de esa fila. Toda extensión válida debe tener una primera opción y aparece en esa rama. Los márgenes sólo decrecen al añadir columnas, por lo que las exclusiones por exceso se conservan. Si no queda fila descubierta se tiene solución. Si la hay y ya se eligieron al menos 37 puntos no cabe completar. El programa usa máscaras de 128 bits tras comprobar que bastan, y sólo obtiene el índice del bit mínimo en máscaras no vacías.

## Reproducción

Desde la raíz de este repositorio, con Clang y un directorio temporal.

```sh
clang++ -std=c++17 -O3 -Wall -Wextra experiments/1159/simetria.cpp -o /tmp/erdos1159sym
for k in 2 3 d s u; do /tmp/erdos1159sym "$k"; done > /tmp/erdos1159sym.txt
cmp /tmp/erdos1159sym.txt experiments/1159/simetria.txt
```

El [programa](../../experiments/1159/simetria.cpp) dio el mismo [registro](../../experiments/1159/simetria.txt) sustituyendo la optimización por `-O2 -fsanitize=undefined -fno-sanitize-recover=all`. Repetir con esos indicadores comprueba ejecución y no reemplaza una segunda implementación independiente.
