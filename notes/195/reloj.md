# Dos etiquetas tempranas obligan a invertir un doble en cada franja

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 195](https://erdosproblemaday.com/problem/195). Usamos $T(i)$ para el tiempo de la etiqueta i, medido desde cero. En cualquier progresión de paso no nulo podemos reemplazar i por $a+ih$ y conservar el mismo argumento.

**Lema.** Sea $N\ge2$ entero. Sean distintos todos los tiempos en $[0,8N]$. Supongamos que 0 y 1 aparecen antes de todas las etiquetas de $[N,4N]$. Si no hay una progresión de cuatro términos en orden, entonces
$$
       T(2y-e)<T(y)
       \qquad \text{para algunos }e\in\{0,1\},\quad N\le y\le4N.
$$
Basta excluir las cuaternas que empiezan en una de las dos anclas y tienen segundo término en esa franja.

**Demostración.** En ausencia de la inversión se tendría
$$
 T(y)<T(2y-e),\qquad T(3y-2e)<T(2y-e)
$$
para cada elección, usando la segunda desigualdad sólo si $3y-2e\le8N$. Si fallase ésta aparecería en orden la progresión que empieza en e y sigue por y. Por tanto hay dos movimientos que aumentan el tiempo.

* Expandir x a $2x-e$ si $N\le x\le4N$.
* Contraer x a $(2x+e)/3$ si $3N\le x\le8N$ y $x\equiv e\bmod 3$. Se usa $y=(x+2e)/3$.

Escoger x de tiempo máximo en $[2N,4N]$. En todos los casos se llega a la misma franja, en tiempo estrictamente posterior.

1. Para $x<3N$ escoger e de modo que el resto f de $2x-e$ módulo tres sea cero o uno. Expandir y contraer. El resultado $(4x-2e+f)/3$ está entre $2N$ y $4N$.
2. Si $x\ge3N$ y el resto es cero o uno se contrae directamente.
3. Si $x\ge3N$ y el resto es dos, expandir con e y contraer con $1-e$. Se obtiene $z=(4x+1)/3-e$. Las dos posibles z son consecutivas, así que una admite otra contracción. Está entre $3N$ y $8N$, y tras contraer se queda entre $2N$ y $4N$.

Ésta es la contradicción. El [ensayo de palabras](../../experiments/195/caminos.py) con dos contracciones sugirió los casos. La prueba se verificó en [P195Clock](../../lean/Erdos/P195Clock.lean) y [P195Double](../../lean/Erdos/P195Double.lean), incluidos los extremos.

**En una lista infinita.** Fijar dos etiquetas distintas a y b. Aplicar lo anterior a los tiempos en $a+i(b-a)$. Sólo hay un número finito de etiquetas hasta la aparición más tardía de a y b. Para cada N bastante grande, una de las dos anclas genera una inversión en la franja indicada. El orden de las dos anclas es libre. Cambiándolas de lugar se obtiene el otro sentido. Esto es `Listing.eventual_pair_turn`.

El [ensayo previo](../../experiments/195/minimos.py) de excluir cuatro patrones de comparación alrededor de la primera etiqueta no interviene en la demostración. La obstrucción usa el tiempo máximo **dentro de la franja**, que no tiene por qué ser un récord en la lista completa.
