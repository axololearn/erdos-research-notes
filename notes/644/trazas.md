# Un suelo excepcional de hasta tres cuartos de k y secciones densas

Resultado parcial para [Erdős 644](https://erdosproblemaday.com/problem/644), 29 de diciembre de 2026 UTC. El argumento reutiliza la agrupación de las siete filas en dos, dos, dos y una de [la prueba por paridades](predicados.md). Aquí basta repartir enteros y permutar puntos.

**Teorema.** Sea H una familia de k-conjuntos, $k\ge1$, en un suelo finito $T\sqcup O$, donde $|T|\le\lfloor3k/4\rfloor$. Para cada traza $X\subseteq T$ que se dé en la familia, suponer
$$
 \big|\{Z\subseteq O:X\cup Z\in H\}\big|>
 \frac67\binom{|O|}{k-|X|}.
$$
Si cualesquiera siete miembros distintos tienen una transversal de tamaño a lo sumo dos, entonces
$$
 \tau(H)\le\max\big(6,3\lceil k/4\rceil\big).
$$
No se requiere la invariancia bajo ninguna permutación de los puntos. En particular, para cada k grande pueden prescribirse sin restricción las trazas permitidas en T, siempre que se incluyan más de seis séptimos de las extensiones de cada una. También vale para la subfamilia formada por las trazas que superen el umbral, aunque haya otras.

## Elegir tres trazas

Poner $q=\lceil k/4\rceil$, $t=3q$ y $m=|O|$. Suponer $\tau(H)>\max(6,t)$. Hay al menos siete miembros y una fila evita T. Como todo conjunto de t puntos es evitado por una fila de tamaño k, el suelo tiene al menos $k+t$ puntos. Luego $m\ge k+t-\lfloor3k/4\rfloor=4q$.

Para $S\subseteq T$ hay una traza X disjunta de S con
$$
 |X|\ge \rho-|S|,\qquad \rho=k+t-m.
$$
Basta evitar S y $t-|S|$ puntos de O. La desigualdad sirve también si el lado derecho es negativo.

* Evitar $\max(0,|T|-2q)\le q$ puntos de T para obtener A de tamaño $a\le2q$.
* Evitar $\lceil a/2\rceil\le q$ puntos de A para obtener B de tamaño b.
* Evitar $A\cap B$, de tamaño a lo sumo $\lfloor a/2\rfloor$, para obtener C de tamaño c.

Se ha logrado
$$
 A\cap B\cap C=\varnothing,\qquad
 \min(a,b,c)\ge\rho-q,\qquad
 a+b+c\ge2\rho.
$$
La última cuenta sale de sumar $a$, $\rho-\lceil a/2\rceil$ y $\rho-\lfloor a/2\rfloor$.

## Siete lugares para filas

Usar como índices los enteros de 1 a 7 vistos como vectores binarios de tres coordenadas. Una etiqueta l en un punto permite que aparezca en cualquier subconjunto de las filas z con $l\cdot z=1$, con producto escalar binario. Los índices $1,5$ tendrán traza A, los índices $2,6$ traza B y $3,7$ traza C. El índice 4 tendrá traza vacía. Por la intersección triple vacía, cada punto de T está en a lo sumo dos grupos de dos. Las etiquetas 1, 2 y 3 permiten respectivamente los grupos A y C, B y C, A y B. Por tanto se pueden realizar las trazas.

En O usar q puntos de cada una de las etiquetas 4 a 7. Se permite así la fila 4 en los $4q$ puntos y cada otro índice está permitido en $2q$ puntos. Para completar las demandas exteriores de los tres grupos se necesitan respectivamente
$$
 x_A=(k-a-2q)_+,\qquad x_B=(k-b-2q)_+,\qquad x_C=(k-c-2q)_+.
$$
Quedan $M=m-4q$ puntos. Cada demanda es a lo sumo M por la cota inferior de cada traza. La suma es a lo sumo $2M$. Esto es inmediato si alguna demanda se anula. Si todas son positivas, la suma es a lo sumo
$$
 3k-6q-2\rho=2m+k-12q\le2M.
$$
Por ello repartir los M puntos entre las etiquetas 1, 2 y 3 de modo que cada grupo reciba al menos su demanda. En efecto, cada punto deja fuera exactamente un grupo y las capacidades de omisión $M-x_A,M-x_B,M-x_C$ son enteros no negativos de suma al menos M. Recortar ahora las filas en O de cualquier modo hasta que su tamaño total sea k, sin quitar puntos de T.

## Extensiones incompletas

Permutar O uniformemente en las siete filas a la vez. Para cada fila con traza X, la parte en O es uniforme entre los conjuntos de tamaño $k-|X|$. La probabilidad de que falte en H es menor que $1/7$. La cota de la unión da una permutación en que las siete pertenecen a H. Al permutar, llevar las etiquetas junto con las incidencias.

Dos puntos nunca cortan todas las filas, porque hay un índice no nulo ortogonal a sus dos etiquetas. Esto da una contradicción, también en caso de repetir filas, pues se puede ampliar a siete distintas. La prueba no controla las secciones arbitrariamente dispersas.

