# Coste cuadrático exacto para el criterio de bloques finitos

30 de diciembre de 2026 UTC. [195](https://erdosproblemaday.com/problem/195). Una palabra finita es aceptable si cada terna aritmética de paso no nulo en orden tiene su cuarto punto antes del tercero y si su grafo de obligaciones externas es acíclico. Son las dos condiciones de [8qc3x6](https://erdosproblemaday.com/submission/8qc3x6), necesarias para ser prefijo de una enumeración sin cuaternas. Una prolongación a otra palabra aceptable es una etapa de aquel criterio, sin presuponer que el proceso pueda continuar indefinidamente.

**Resultado.** Para $n=4^k$ con $k\ge1$, hay una palabra aceptable P de longitud $O(n)$ con $|D_P(0)|=O(n)$, de profundidad siete desde cero. Entre las extensiones aceptables que llegan al cero, el mínimo número de puntos antes del cero y fuera de $P\cup D_P(0)$ es exactamente
$$
                     7^k+16^k .
$$
A diferencia de [proyecciones](proyecciones.md), aquí queda por construir la prolongación a un orden total auxiliar. En particular no se deduce una espera cuadrática para prefijos que tengan esa propiedad más fuerte.

## Construcción

Usar vectores de seis marcadores y k dígitos. Cada vector se lee en base 10000, con marcadores en las seis primeras posiciones. Todas las relaciones utilizadas se leen coordenada a coordenada. En efecto cada coordenada de una etiqueta de la palabra tiene módulo menor que 100 y los coeficientes de una comparación de orígenes o destinos de flechas suman en módulo a lo sumo diez. Los marcadores $x,y,u,m,v,g$ son los seis vectores unidad. Escribir $r=2x-y$, $l=2v-r$. Las mayúsculas designan los siguientes conjuntos con el marcador correspondiente.

* En X los dígitos son independientes en $0,1,2,3$. En Y son el doble de esos dígitos. Los marcadores $u,m,g$ designan también etiquetas únicas con dígitos nulos.
* En V los dígitos son $0,4$. En L son $0,2,4,6$. En R son el doble de los enteros de $-3$ a 3. En S usar marcador $2l-v$ y dígitos $0,4,8,12$.
* Finalmente $H=2Y-X$ tiene $16^k$ etiquetas, por los valores distintos $4b-a$ con $a,b$ entre cero y tres.

Considerar la lista de conjuntos
$$
   (\{0\},Y,\{u\},X,\{m\},V,\{g\},L).
$$
Por cada pareja consecutiva $I,J$ añadir a P los dos bloques $3I-2J,2I-J$, en ese orden. Una de las partes es unitaria, luego cada bloque tiene a lo sumo n puntos. Añadir al final de P el bloque S. Para formar Q prolongar P con
$$
                 R,L,\{g\},V,\{m\},H,X,\{u\},Y,\{0\}.
$$
Ordenar cada bloque por el primer bit distinto desde las unidades, cero primero. Los marcadores de los 25 bloques son distintos.

## Control del cono y de las obligaciones

[El programa](../../experiments/195/dos-pasos.py) comprueba las siguientes afirmaciones exclusivamente sobre los 25 marcadores. Las posiciones se numeran desde cero. Entre parejas de bloques distintos de P, únicamente las siete parejas de anclas creadas por la lista emiten flechas desde marcadores de la lista. Dentro de un mismo bloque de P el origen conserva su marcador, que está fuera de la lista.

Para la pareja de anclas de $I,J$ con I unitaria, un origen en I requiere usar el mismo punto de J en ambas anclas y el destino es ese punto. Si J es unitario, un origen en I exige $4i'-3i\in I$ para dos puntos de I. En cada coordenada, tras quitar el factor común, cuatro veces un dígito menos tres veces otro sólo cae de nuevo en el intervalo si ambos coinciden. Se obtienen todas las flechas de cada I al J siguiente y ninguna más desde la lista. Esto da exactamente el cono afirmado.

En toda extensión aceptable hasta cero, cada destino debe estar antes de su origen por la regla de ternas. En particular L precede entero a V, y éste a X, que precede a Y. Para cada pareja $l'\in L,v'\in V$ con $2l'-v'\in S$, forzar $2v'-l'$ antes de $v'$ mediante la terna que comienza en S. Así se exige todo R porque $4b-a$ con $0\le a\le3$, $0\le b\le1$ y $a\ge b$ recorre $-3,\ldots,3$. Ahora $2X-Y=R$ y la terna que comienza en R obliga a colocar todo H antes del cero. Se obtiene la cota inferior.

## Verificación de las dos palabras

En un bloque único no hay ternas en orden, por los bits alternantes. Dos marcadores iguales consecutivos en una progresión de marcadores fuerzan todos iguales. En tres bloques distintos el programa da exactamente las siete ternas formadas por las dos anclas y el origen de cada etapa, además de $(S,L,V)$ y $(R,X,Y)$. En ninguna hay tres bloques de P. En Q todas tienen su cuarto punto en una posición anterior al tercero, por los mismos cálculos.

Para cada palabra el programa forma sobre marcadores todas las flechas originadas por pares de bloques distintos, aun cuando sus extremos sean marcadores utilizados. Suprime repetidamente las flechas a sumideros y no queda ninguna. Una eventual vuelta en el grafo exterior de enteros sólo podría entonces usar flechas de parejas internas de bloques. En cada una, el origen y el destino están en el mismo orden binario que la pareja que los genera, por alternancia del primer bit diferente. Eso excluye la vuelta y termina la prueba.

La fórmula es exacta para una etapa, incluso si se permite seguir añadiendo puntos después de cero. La comprobación finita no implica que Q sea prolongable a todos los enteros.
