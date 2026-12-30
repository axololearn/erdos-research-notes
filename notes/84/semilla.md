# Generar el espectro con una arista variable cada vez

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Segunda vía de la segunda vuelta al 84. Se permiten vértices distinguidos con vecindades arbitrarias, sin exigencias de paridad, separación ni orden.

## 1. Enunciado

Fijar h. Para todo grafo simple sobre n vértices que se reduce a un bosque lineal al borrar h vértices distinguidos, hay un subgrafo B con las siguientes propiedades.

* Contiene todas las aristas del bosque lineal y las internas a los vértices distinguidos.
* De las demás aristas, llamadas contactos, contiene sólo $o_h(n)$.
* Toda longitud de ciclo simple del grafo original se obtiene en B o añadiendo a B **un solo contacto**.

Se permite cualquier número de componentes en el bosque, incluso puntos aislados. El error dividido por n tiende a cero uniformemente para h fijo. No se exige que B contenga pocos ciclos. En grafos en que retirar cualquier contacto modifica el espectro, cada contacto fuera de B tiene entonces una longitud privada realizada al añadirlo a B. Es privada en el sentido de que todas las realizaciones de esa longitud en el grafo original usan ese contacto, y pueden elegirse longitudes distintas para todos los contactos exteriores.

Una consecuencia de recuento es la siguiente. Para un bosque lineal dado y h fijo hay $2^{o_h(n)}$ elecciones de B. Los espectros son uniones de una lista fija de longitudes y subfamilias de los conjuntos de longitudes ganadas por cada contacto individual para alguna de esas elecciones. Esto sólo da una **cobertura**. Una unión arbitraria de esas contribuciones podría no ser el espectro al añadir los contactos juntos. La reducción no estima por sí sola el número de espectros del problema.

## 2. Una colección de sumas con umbral

Sean A, D conjuntos de enteros en $[-Cn,Cn]$ con C constante. Asociarles funciones reales arbitrarias $L(a),R(d)$. Admitir las parejas con $L(a)<R(d)$. Para toda tolerancia fija $\epsilon>0$ y n suficientemente grande se pueden marcar a lo sumo $\epsilon n$ **elementos en total**, contando con listas separadas los de A, D y $A+D$, de forma que se cumple la siguiente disyuntiva de cuatro alternativas. Para cada pareja admisible ocurre al menos una de las cuatro posibilidades.

1. Está marcado a.
2. Está marcado d.
3. Está marcado $a+d$ en la tercera lista.
4. $a+d$ tiene una representación admisible **con ambos sumandos marcados**.

Demostraremos la afirmación con las cuatro alternativas. Llamar popular a una suma con al menos $\gamma n$ representaciones admisibles para una constante $\gamma>0$ que se fijará. Para cubrir cada suma popular con dos sumandos marcados basta marcar al azar sendas fracciones pequeñas de las listas de A y D. En detalle, tomar independientemente cada elemento con probabilidad $\epsilon/(100(C+1))$ para $\epsilon<1$. Las representaciones de cada suma son disjuntas en ambas listas. La probabilidad de no cubrir alguna suma popular tiende a cero por unión sobre $O_C(n)$ sumas, y hay probabilidad positiva de que se marquen menos de $\epsilon n/2$ elementos por la cota de la media.

Sobre las ternas $(a,d,a+d)$ admisibles de suma no popular, tomar una familia maximal sin repetir un valor en ninguna de las tres listas. Si tiene al menos $\epsilon n/6$ miembros, ordenarla por $L(a)$ no decreciente. Para $j<k$ la suma $a_j+d_k$ es admisible porque $L(a_j)\le L(a_k)<R(d_k)$. Por [triangular §4](triangular.md) hay al menos $c_{\epsilon,C}n^2$ parejas de ese tipo cuya suma pertenece a la tercera lista de la familia. Se aplica en un grupo cíclico de tamaño mayor que $4Cn$ y $O_C(n)$, de modo que ninguna relación modular es falsa en enteros. Esas sumas, todas no populares, admiten juntas a lo sumo $(4Cn+1)\gamma n$ representaciones admisibles. Eligiendo $\gamma$ suficientemente pequeña se obtiene contradicción. Marcar las tres entradas de cada terna de la familia maximal y usar maximalidad prueba la afirmación.

## 3. Palabras de contactos

Concatenar los caminos del bosque en una sola línea para numerar sus vértices, sin añadir aristas al grafo. Un ciclo simple que use algún vértice distinguido se descompone en aristas internas a los distinguidos y segmentos de camino que unen dos contactos a través del bosque. Cada segmento consiste en un intervalo de un mismo camino, posiblemente un punto si ambos contactos usan el mismo vértice del bosque. Hay a lo sumo h segmentos, y son disjuntos en vértices.

Fijar el tipo de recorrido. Indicar el orden cíclico de los distinguidos visitados, las aristas internas, la permutación que ordena los segmentos en la línea, la orientación de cada uno y cuáles son puntos. Hay un número acotado de tipos según h. El tipo excluye repeticiones de una arista en los casos degenerados. El ciclo queda descrito por los extremos en orden estrictamente creciente en la línea, usando una sola posición si el segmento es puntual. Sólo hay que exigir en cada posición los contactos especificados y que los dos extremos de un mismo segmento estén en la misma componente. En efecto segmentos distintos son disjuntos y los distinguidos ya han quedado fijados sin repeticiones. La longitud es una constante del tipo más la suma de las diferencias de los extremos en los segmentos no puntuales.

### 3.1. Separar segmentos completos

Para un corte entre segmentos, cada subpalabra a izquierda o derecha tiene un valor, la suma de sus diferencias. Para cada posible valor a de la izquierda elegir un representante con última posición $L(a)$ mínima. Para cada valor d de la derecha elegir uno con primera posición $R(d)$ máxima. Dos valores se pueden reunir exactamente cuando $L(a)<R(d)$. Los representantes se eligen entre subpalabras que respetan sus exigencias locales de contactos, orden y componentes. No importa que no todas se prolonguen.

Aplicar §2. Guardar en B todos los contactos de los representantes marcados a izquierda o derecha. Para cada suma marcada que corresponda a una longitud efectiva, guardar también un ciclo de esa longitud. De este modo si la longitud no aparece ya en B, **en toda realización** de ese tipo, bien está marcado el valor de la izquierda o bien el de la derecha. La cuarta alternativa ya produciría la longitud en B.

### 3.2. Separar los dos extremos de un segmento

Aquí hay una restricción extra porque ambos extremos han de estar en una misma componente. Para resolverla, separar antes las componentes grandes y las pequeñas como se especifica en §4. Si sólo hay una componente, el argumento anterior funciona literalmente en cada corte de la lista de posiciones, incluso si corta un segmento por dentro. Contar entonces el extremo izquierdo con signo negativo y el derecho con signo positivo. El valor de cada subpalabra está en $[-2hn,2hn]$.

## 4. Conservación de la componente

Fijar $\eta>0$ como tolerancia final de contactos divididos por n. Elegir primero $\tau>0$ pequeña según h y $\eta$. Ordenar las componentes por tamaño decreciente, y llamar $n_i$ al tamaño de la i-ésima, cero tras la última. Para algún $k\le K(\tau)$ se tiene
\[
                        (k+1)n_{k+1}\le\tau n.
\]
En caso contrario se violaría $\sum n_i\le n$ por la divergencia de la serie armónica. Llamar grandes las k primeras y dejarlas consecutivas en la numeración lineal, con todas las pequeñas reunidas después.

Antes de las aplicaciones de §2, guardar para las pequeñas un representante por tipo local y por valor de la suma de las diferencias de los segmentos en ellas. El tipo local sólo registra una lista de hasta h segmentos con sus contactos, dirección y degeneración en punto, en el orden de la línea. La suma recorre de cero a $h n_{k+1}$. Se guarda por tanto un total $O_h(1+\tau n)$ de contactos, que se hace menor que $\eta n/2$. Para cada valor se elige un representante que respeta todas las condiciones locales dentro de las pequeñas, sin fijar en cuáles de ellas se sitúa cada segmento.

Ampliar el tipo de §3 indicando para cada segmento en las grandes qué componente le corresponde, y el sufijo de segmentos que usan las pequeñas. Las elecciones son acotadas en función de h y $\tau$. Tratar todo el sufijo pequeño, si existe, como una única posición final ficticia, con los valores anteriores y siempre después de todas las demás posiciones. En las grandes sólo se permite a cada extremo estar en la componente fijada. Por tanto no hay más impedimento para usar §3.2 en todas las separaciones entre posiciones. Entre una grande y el sufijo pequeño el orden es automático y todos los representantes del sufijo tienen la misma posición ficticia. No se necesita separar nada dentro de ese sufijo.

## 5. Una posición libre

Usar la tolerancia de §2 suficientemente pequeña en cada tipo ampliado y cada separación para que todas las anotaciones de representantes y ciclos cuesten a lo sumo $\eta n/2$ contactos adicionales. Esto es posible pues hay un número acotado de usos una vez fijados h y $\tau$, y cada representante usa a lo sumo $2h$ contactos. Formar B guardando también todas las aristas no consideradas contactos.

Fijar una longitud no realizada en B y una palabra efectiva que la da. En el corte 0 se considera marcada la izquierda vacía y en el último corte la izquierda completa se considera no marcada y la derecha vacía marcada. Tomar el primer corte i con la izquierda no marcada. En el corte anterior hay representante marcado a izquierda y en el corte i hay representante marcado a derecha, por §3.1 y la elección de longitud. Se pueden sustituir simultáneamente la parte anterior a la posición i y la posterior a ella por esos representantes guardados. La primera termina como muy tarde donde terminaba la original y la segunda empieza como muy pronto donde empezaba la original. Las dos conservan su valor. Así sólo queda por añadir la posición i. Ésta no puede ser el sufijo pequeño, pues todos sus valores están guardados. Si se trata de un segmento puntual, habría que añadir **dos** contactos en su misma posición. A continuación se trata ese caso.

Al guardar los representantes de la izquierda de cada corte, incluido el inicial vacío, hacer lo siguiente cuando la posición inmediata sea puntual. Si es posible, guardar también los dos contactos de la primera posición puntual compatible con el representante a su izquierda y con la componente prescrita. Este coste adicional por representante se incluye desde el comienzo en la elección de la tolerancia. Si i fuera puntual, esa primera posición existiría por la realización elegida y sería a lo sumo la original. Su contribución a la suma es cero cualquiera que sea, así que también permitiría la sustitución simultánea. La longitud ya estaría en B, contradicción.

Por tanto i aporta un único contacto, como se quería. Si no hay posiciones el ciclo es interno al grupo distinguido y ya se guardó al principio. El argumento da para cada $\eta>0$ la cota $\eta n$ para n suficientemente grande, que equivale a la afirmación asintótica.

Para la consecuencia de recuento hay a lo sumo $hn$ contactos disponibles en el huésped completo con bosque fijado. Escoger $o_h(n)$ de ellos y las aristas entre los h distinguidos cuesta $o_h(n)$ bits. Los tipos de bosque lineal sin etiquetar también cuestan $o(n)$ bits, pues basta una partición entera de su tamaño. Esto se ve incluso anotando las multiplicidades hasta tamaño $\sqrt n$ y enumerando las longitudes restantes.
