# Un obstáculo para mensajes recuperables en una raíz

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md) de la vía de los contactos. El enunciado siguiente presupone que se pueden leer bits por longitudes privadas, una condición mayor que la mera inyectividad del espectro.

Tomar un árbol K de raíz o y un camino de longitud m que se adjunta a o por uno de sus extremos. Hay n vértices en total. Seleccionar h vértices de K distintos de o, llamados sitios. Los contactos posibles que vamos a utilizar unen un sitio b a una posición y del camino, $1\le y\le m$. Cada contacto e por sí solo crea la longitud $\ell(e)=1+y+d(o,b)$. Llamar privada a ésta si en el grafo con todos los contactos de la familia cada ciclo de dicha longitud utiliza e. Suponer privadas todas las longitudes, de modo que son distintas. Sea S su conjunto.

## 1. Obstrucción a los pares a distancia dos

Tomar $q=\lceil\sqrt n\rceil+4$. Salvo $O_h(\sqrt n)$ excepciones, todo contacto e con $\ell(e)+2\in S$ satisface lo siguiente. Todo sitio a que ya tiene al menos q contactos en posiciones anteriores a la de e pertenece a la ruta de o al sitio de e.

En efecto fijar un sitio a y sus q primeros contactos en posiciones X. Sea L el conjunto de longitudes que incumplen esa condición por a. Cada una de ellas tiene un contacto testigo situado estrictamente después de X. Quitar de L las longitudes cuyo sucesor a distancia dos es uno de los q contactos elegidos, a lo sumo q bajas. Si en lo que queda hay $\ell_2>\ell_1$ con $\ell_2-\ell_1=x_2-x_1>2$ para dos posiciones de X, en el ciclo de $\ell_2$ sustituir el tramo entre ambas posiciones por dos aristas por a. El nuevo ciclo es simple porque a no estaba en la ruta de ese contacto. Su longitud es $\ell_1+2$ y no utiliza el contacto privado correspondiente, contradicción. Elegir del resto una sublista de tamaño al menos un tercio con separaciones al menos tres. Sus sumas con X son distintas por lo anterior y caben en $[1,2n]$. Quedan así a lo sumo $6n/q$ longitudes antes de tomar la sublista. Sumar sobre los h sitios demuestra la afirmación.

## 2. Caso de lectura monótona

Si además el orden de las longitudes es compatible con el de las posiciones, en el sentido de que $\ell(e)<\ell(f)$ implica $y(e)\le y(f)$, se tiene
$$
                              |S|\le n/2+O_h(\sqrt n).
$$
Tomar la mayor longitud L con sucesor a distancia dos y que satisface la propiedad de §1. Por encima de L sólo hay $O_h(\sqrt n)$ pares de diferencia dos. En cada paridad se puede quitar un extremo de cada par para que queden elementos no consecutivos en esa paridad, dando a lo sumo $(n-L)/2+O_h(\sqrt n)$ elementos por encima de L en total. Sin tal L se aplica lo mismo a todo S.

Por debajo de L se permiten h contactos en la misma posición final y a lo sumo $hq$ contactos anteriores en los sitios poco utilizados. Para los demás contactos de longitud z inferior a L la posición es anterior y el sitio está en la ruta del de L. Al usar los dos contactos se obtiene por el tramo del camino y el del árbol un ciclo de longitud $L-z+2$, incluso si el sitio coincide y el tramo de árbol es nulo. Ésta no puede pertenecer a S salvo si coincide con z o L, por privacidad. La segunda igualdad daría $z=2$ y la primera sólo una excepción. Al emparejar los enteros de $[3,L-1]$ por esta reflexión se obtienen a lo sumo $L/2+O_h(\sqrt n)$ elementos inferiores a L, como se quería.

La condición de monotonía sólo se necesita en §2. Una posición posterior puede tener longitud menor si su sitio está cerca de la raíz. En ese caso el ciclo con el contacto de longitud L no da la longitud reflejada, pues la diferencia de profundidades y la de posiciones se suman con otros signos. El argumento no cubre esos cruces, ni restringe suficientemente las desviaciones de orden logarítmico que bastarían para la divergencia.
