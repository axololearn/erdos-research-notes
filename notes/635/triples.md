# Por qué no basta repartir peso en ternas

Para cada impar z se puede repartir una unidad de peso entre las ternas $\{z-d,z,z+d\}\cap[1,N]$ con $d\mid z$ impar, $d\ge t$. Cada terna es una clique del grafo de [la pregunta](frontera.md), ya que $2d\mid z+d$ por ser impar $z/d$. Si todos los pares de parte impar al menos t recibieran una unidad, la independencia fuera de los pares de parte impar menor que t quedaría acotada por la cantidad de impares. [Ensayo de programación lineal](../../experiments/635/triples.py), Python 3.12, NumPy y SciPy 1.18.1. La [salida](../../experiments/635/triples.txt) es de punto flotante. La restricción dyadic toma sólo los enlaces que usan la parte impar completa. Prime añade las potencias de primo. All conserva las ternas completas.

El caso $t=20,N=10000$ dio una obstrucción que se redujo a los siguientes 21 pares.
$$
168,196,216,252,264,280,308,312,324,336,360,364,408,432,440,476,520,528,612,624,680.
$$
Para cualquier $N\ge765$ sólo tocan veinte impares, también si no hay truncación. En ninguna terna de la clase propuesta entran dos de los veintiuno. En total sólo pueden recibir veinte unidades. Por lo tanto no basta este reparto ni en el interior, para un umbral fijo, aunque se disponga de todos los divisores impares admisibles.

El conjunto tiene 27 conflictos de otro tipo, entre ellos 168 y 196. **No es un contraejemplo al problema ni a la desigualdad de vecinos para conjuntos independientes.** Se comprueba con el [control entero](../../experiments/635/certificate.py) y su [salida](../../experiments/635/certificate.txt). [P635Triple](../../lean/Erdos/P635Triple.lean) comprueba las longitudes de las listas, la paridad, la ausencia de repeticiones, la inclusión de todos los vecinos en la lista de veinte, la exclusión de dos centros de una misma terna y el conflicto 168–196. El argumento de pesos está en papel.
