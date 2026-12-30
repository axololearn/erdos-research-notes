# Hexágonos con y sin bipartición

30 de diciembre de 2026 UTC. [Fuentes](frontera-giros.md). Del [teorema 2 de Gebendorfer](https://doi.org/10.5281/zenodo.22666267) usamos la regla alterna y las longitudes de los giros de hexágono. Interesa quitar la condición de paridad con un control de las colisiones de dos parejas de regresos.

## 1. Longitudes y caso bipartito

Partimos de un grafo simple finito no vacío con un 2-factor de hexágonos. Contraer esos hexágonos en un multigrafo Q conservando en cada pieza los seis puntos como puertos. Llamaremos giro d al paso entre puertos a distancia d en el hexágono. En un ciclo de piezas distintas, incluidas dos aristas paralelas, un giro permite las siguientes longitudes contando la arista exterior de salida.
$$
 \begin{array}{c|cccc}
 d&0&1&2&3\\ \hline
 \text{costes}&1&2,6&3,5&4
 \end{array}
$$
Al no repetirse piezas, toda suma elegida da un ciclo simple. Para dos aristas paralelas y dos giros cero se violaría la simplicidad. Si hay algún giro 2 se realizan todos los números de la paridad correspondiente entre mínimo I y máximo U. Basta dividir por dos los incrementos, que son unos y doses con al menos un uno disponible. En particular para paridad par, $I\ge4$ y $U\ge2I-4$ basta tomar la primera potencia de dos al menos I.

**Proposición.** Todo grafo simple finito bipartito no vacío de grado mínimo tres con un 2-factor de hexágonos tiene un ciclo de longitud potencia de dos de tamaño a lo sumo cinco sextos del orden cuando tiene al menos dos hexágonos en el factor. También vale la existencia si sólo tiene uno. No se exige que sean los únicos hexágonos.

Una cuerda tiene que unir puertos opuestos, lo que da cuatro. Si no, cada puerto dispone de al menos una conexión exterior. Recorrer piezas distintas desde cualquier arista exterior alternando giros 1 y 2, con dos puertos de salida posibles para cada ensayo. Un regreso de m piezas prescribe $m-1$ giros alternos más el giro libre de llegada. Con $m=2$ y ensayo 2 la paridad impone giro final 0 o 2, dando cuatro u ocho. Con ensayo 1 sólo queda el giro final 3 si no hay cuadrado. Las dos opciones no pueden volver así, pues usarían el mismo puerto opuesto en el hexágono anterior y los dos puertos a distancia dos entre sí en el actual, lo cual da un cuadrado.

Para $m\ge3$ hay un giro 2. El argumento de Gebendorfer da $U\ge2I-4$ incluso con giro libre cero. En efecto cada 1 aporta 2 y cada 2 aporta $-1$ a $U-2I$. Entre los giros alternos hay al menos uno de cada tipo y no hay más doses que unos más uno. El giro libre aporta al menos $-4$. Con paridad par el mínimo es al menos cuatro y $I\le (5m+4)/2$. Luego hay una potencia a lo sumo $5m$. Como el número de piezas es finito ha de surgir un regreso o un cuadrado al intentar prolongar el camino.

## 2. Sin bipartición

**Teorema.** Sea G un grafo simple finito cúbico no vacío con un 2-factor de hexágonos. Si Q es simple y tiene cintura al menos cinco, entonces G tiene un ciclo de longitud potencia de dos. No se exige que G sea bipartito ni que Q sea bipartito. La hipótesis sobre Q excluye cuerdas y conexiones paralelas.

En Q un ciclo de piezas tiene paridad definida como la de cualquier levantamiento. Equivale al número de giros de tipo 2 módulo dos. Es lineal bajo diferencia simétrica cuando ésta es un ciclo. En efecto colorear alternadamente cada hexágono con dos colores y asignar a cada arista exterior el bit uno si sus puertos tienen el mismo color y cero en caso contrario. Cualquier ciclo tiene tantos cambios de color como un número par, por lo que su longitud módulo dos es la suma de los bits de las aristas exteriores.

Recorrer un camino de piezas distintas $V_0,\ldots,V_t$ desde cualquier arista exterior. Un paso en $V_t$, para $t\ge1$, es de tipo 1 o 2. Cada tipo ofrece exactamente dos salidas. Un tipo está **bloqueado** si ambas salidas vuelven a piezas anteriores.

Usar normalmente el tipo 1, excepto después de dos pasos consecutivos de tipo 1, cuando se prefiere 2. Si el preferido está bloqueado se ensaya el otro, considerando esto un cambio. Se demostrará que los cambios nunca son consecutivos y que se puede seguir siempre.

Mientras no haya cambios consecutivos, todo tramo de n giros usados, incluso el ensayo final si cumple la misma condición, tiene un número b de giros 2 tal que
$$
             \lfloor n/4\rfloor\le b,\qquad 2b\le n+2.             \tag{1}
$$
No hay cuatro unos seguidos porque requerirían dos cambios consecutivos al final. No hay tres doses seguidos. Toda pareja 22 exige que el primero sea normal, pues el segundo ya es cambio, por lo que dicha pareja está precedida por 11. Para la cota superior, agrupar cada pareja 22 con los dos unos anteriores. En la parte restante, cada 2 aislado se puede emparejar con su 1 anterior sin utilizar una posición de los grupos de cuatro. En el extremo izquierdo de un tramo pueden faltar a lo sumo dos pagos.

## 3. Tabla de paridad par

Suponer que no hay potencia. La tabla indica valores necesarios de $n+1$ en un ciclo de Q de paridad par en que n giros son unos y doses que cumplen (1) y los demás están indicados en la segunda columna. Un asterisco es cualquier letra 1, 2 o 3. No se exige un orden.

| Uso | Otros giros | Valores posibles de $n+1$ |
|---|---|---|
| Un regreso | $*$ | Ninguno |
| Dos regresos del mismo tipo | $2,*,*$ | 4, 10 |
| Dos tipos en una pieza | $d,*,*$ con $d=1,3$ | 3, 4, 10 |
| Dos piezas consecutivas | $d,e,*,*$ con $d=1,3$ y $e=1,2$ | 2, 3, 4, 9, 21 |

Para $n\ge24$ hay giro 2 y
$$
               U-2I\ge 2n-3b-13\ge n/2-16\ge-4,
$$
usando que el peor coste de los giros adicionales es $-4-1-4-4$. Para $0\le n<24$, descartar todo total de menos de cinco piezas por la cintura de Q. Recorrer b según (1) con $b\le n$. Descartar los totales impares de giros 2. Si las cantidades de 1, 2 y 3 son A, B y C, probar las sumas
$$
        2A+3B+4C+4i+2j,\qquad 0\le i\le A,\quad 0\le j\le B.
$$
El [comprobador](../../experiments/64/hexagonos.py) hace estos cálculos por suma de las listas y también la cuenta final del apartado siguiente.

## 4. Dos bloqueos incompatibles

Todo regreso de un tipo que se ensaye legalmente, en el sentido de que aún no se producen cambios consecutivos, tiene paridad impar por la primera fila. El tramo de giros prescritos se toma desde justo después del destino hasta el propio ensayo.

Si un tipo se bloquea en $V_t$, sean i y j los índices distintos a los que vuelve. Formar el ciclo de ambas aristas y el tramo del camino entre los destinos. Es par por suma de los dos regresos impares. Hay $|i-j|-1$ giros interiores entre ambos destinos. En $V_t$ el giro entre las dos opciones de un mismo tipo vale 2 y en los destinos los dos giros son libres. Por la segunda fila
$$
                            |i-j|\in\{4,10\}.                        \tag{2}
$$

Si se bloquean los dos tipos en una misma pieza, ambos legalmente ensayables, combinar un regreso de cada uno. Los destinos son distintos por simplicidad y en la pieza el giro entre puertos de tipos distintos es 1 o 3. Todas las distancias entre índices de pares diferentes quedan en $\{3,4,10\}$ por la tercera fila.

Si se bloquea el preferido en dos pasos consecutivos t y $t+1$, se había avanzado en t por el otro tipo. Combinar un regreso bloqueado en t con uno bloqueado en $t+1$. Ningún destino puede ser $V_t$ o $V_{t+1}$ y tampoco pueden coincidir por la exclusión de triángulos en Q. La diferencia simétrica da el tramo entre destinos, las dos aristas de regreso y la arista de t a $t+1$. En t el giro con la salida realmente usada es 1 o 3. En $t+1$ es el del ensayo, 1 o 2. Ahora todas las distancias cruzadas están en $\{2,3,4,9,21\}$ por la última fila.

Ambos casos son imposibles por (2). En efecto, trasladar los pares a $\{0,x\}$ y $\{r,r+y\}$ con $x,y\in\{4,10\}$. Si D es la lista de distancias cruzadas permitidas, probar $r=\pm z$ con $z\in D$. En ninguna de las 24 y 40 opciones respectivas se cumple
$$
            \{|r|,|r+y|,|x-r|,|x-r-y|\}\subseteq D .
$$
Esto termina la inducción. Si el paso anterior fue un cambio, el preferido debe avanzar por el segundo caso. Si no lo fue, ambos tipos son legales y al menos uno avanza por el primer caso. El camino se prolongaría indefinidamente en un grafo finito.

## 5. Sin la hipótesis cúbica

**Ampliación del teorema de §2.** Basta el grado mínimo tres si el multigrafo completo Q sigue siendo simple y de cintura al menos cinco. Esta ampliación surgió en la revisión de los pares de regresos.

En cada puerto fijar al comenzar una de las conexiones exteriores incidentes. Se puede entrar sin restricción por cualquier conexión. Para salir en un ensayo sólo se toma la fijada en cada uno de los dos puertos candidatos. Su distancia al puerto de entrada es 1 o 2 y por tanto esa arista no es la de entrada. Todos los argumentos de destinos distintos siguen vigentes. Sólo en los giros libres pueden coincidir los puertos. En ese caso se toma el único coste 1 y se cuenta un bit de paridad como en un giro 2. Si hay Z de estos giros se añade Z a la expresión de §3 y se exige que B+Z sea par. Su aporte a U−2I es −1. El [mismo programa](../../experiments/64/hexagonos.py) da una única diferencia en las cuatro filas al permitir el cero. La tercera lista pasa a ser $\{3,4,5,10\}$. Entre sus 32 opciones para dos pares sigue sin haber caso compatible. Se obtiene de nuevo la contradicción de §4.
