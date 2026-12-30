# Casi todas las listas de impares imponen una cadena de cuerdas

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Se retira de [cuerdas](cuerdas.md) la hipótesis de representación directa. La lista Y es uniforme, no el grafo.

## 1. Enunciado

Sea $n=2m+1$, C un ciclo hamiltoniano, Y un subconjunto de $\{1,\ldots,m-1\}$ escogido con bits justos independientes. Considerar **todos** los grafos obtenidos añadiendo cuerdas a C cuyas longitudes impares sean exactamente
\[
                        \{n\}\cup\{2i+1:i\in Y\}.
\]
Toda Y tiene alguna realización por un abanico. Para cada cuerda llamar arco al de longitud par entre sus extremos, índice a la mitad de esa longitud, y S al conjunto de índices del grafo. Se tiene $S\subseteq Y$. Llamar polilogarítmica a una cota $O((\log m)^A)$ para un A absoluto, que puede aumentar en las sucesivas estimaciones.

**Teorema.** Con probabilidad $1-o(1)$ cuando m tiende a infinito, simultáneamente para todos esos grafos:

1. Fuera de una cantidad polilogarítmica de cuerdas, los arcos forman una cadena de capas por inclusión. Cada capa es un arco o dos arcos gemelos, esto es $[a,b],[a+1,b+1]$ en coordenadas enteras de C. Todos los arcos de una capa más pequeña están contenidos en todos los de una más grande.
2. Para cierto A absoluto, $|Y\setminus S|=O(\sqrt m(\log m)^A)$. En particular todo grafo considerado tiene al menos $m/2-O(\sqrt m(\log m)^A)$ cuerdas.
3. Aparecen todas las longitudes pares entre 4 y $2m-O(\sqrt m(\log m)^A)$. El número de espectros con esos impares está acotado por $2^{O(\sqrt m(\log m)^A)}$.

Sólo se prueban resultados para una proporción que tiende a uno de las listas de impares. Esto no determina el cociente del 84.

## 2. Dos exclusiones elementales

Poner $Y^*=Y\cup\{m\}$ y $u=\lceil 10\log_2 m\rceil$. Salvo probabilidad $o(1)$ se cumplen ambas propiedades.

* No hay en $Y^*$ un cubo de dimensión $u^2$, es decir todos los valores $b+\sum_{i\in I} d_i$ al recorrer los subconjuntos I de $u^2$ posiciones con incrementos enteros no nulos. Cambiando la base se hacen positivos todos los incrementos. Si hay menos de u incrementos distintos se encuentra una progresión aritmética de tamaño al menos $u+1$, descartada por la unión de a lo sumo $m^2$ posibilidades. De lo contrario tomar u incrementos positivos distintos en orden creciente. Sus sumas de subconjuntos dan al menos $1+u(u+1)/2$ valores. Al añadir el i-ésimo al total anterior o a ese total menos alguno de los i−1 términos anteriores se obtienen i valores nuevos mayores que el máximo previo. Hay a lo sumo $m^{u+1}$ opciones de base e incrementos y cada comprobación cuesta al menos $u(u+1)/2$ bits justos.
* No hay dos conjuntos de enteros en $[1,m]$ de tamaño $2u^3$ cuyas sumas, con cualquier traslación en $[-4m,4m]$ y signos fijos para cada lista, pertenezcan todas a $Y^*$. Elegir u miembros de la primera lista y después u de la segunda haciendo distintas las $u^2$ sumas. Cada elección de la segunda descarta a lo sumo $u^2$ valores. Las $O(m^{2u+1})$ elecciones de listas reducidas, signos y traslación cuestan al menos $u^2-1$ bits cada una.

Estas exclusiones son condiciones sobre Y solamente. Supondremos ambas en los apartados estructurales siguientes.

## 3. Cadenas iniciales y cruces

Tomar como conjuntos de los arcos sus aristas de C, de modo que ser disjuntos permite un vértice común. Dos arcos se cruzan propiamente si sus extremos se alternan estrictamente en C. Los complementos son los tramos impares de C.

No hay $2u^2$ arcos disjuntos. Sustituir cada pareja de arcos disjuntos por sus dos cuerdas recorta una longitud par positiva del ciclo. Cualquier conjunto de sustituciones da todavía un ciclo simple impar, aun si entre dos arcos sólo queda un vértice de separación. Esto daría el cubo de §2. Tampoco hay $u^2$ complementos disjuntos, pues basta sustituir uno por cada incremento. Los complementos miden al menos tres al tratarse de cuerdas. Si se sustituyen todos los tramos de una partición del ciclo en este argumento, hay al menos tres tramos y se conserva el ciclo simple de sus uniones.

### 3.1. Los cruces de una cuerda tienen una cubierta pequeña

Para cualquier arco A, las cuerdas que lo cruzan propiamente admiten una cubierta por una cantidad polilogarítmica de vértices. En efecto, tomar un emparejamiento maximal entre esas cuerdas. Cada una tiene un extremo estrictamente interior y otro estrictamente exterior. Separarlas según cuál de esos dos extremos es el inicial de su arco par, en una orientación fija de C.

Si hubiera más de $(3u^2)^2$ miembros de una clase, ordenar por sus extremos interiores. Por la subsucesión monótona habría $3u^2$ con los otros extremos en orden monótono estricto sobre el tramo exterior. Dividir esa sublista en ternas sucesivas. En cada terna, elegir dos posiciones con distancia interior x y distancia exterior y tales que $2+y-x\ne0$. Si los dos pares consecutivos dieran cero, el extremo a extremo daría −2 por aditividad. Tomar en A el desvío por esas dos cuerdas y el tramo exterior entre ellas. Su cambio de longitud $2+y-x$ es par. En efecto, al escribir C en línea con el arco A primero, las diferencias entre las posiciones exteriores e interiores son todas pares o todas impares en una misma clase. Los desvíos en ternas distintas son disjuntos tanto en A como fuera de A. Se pueden usar en cualquier sublista, cerrando por la cuerda de A. Esto da el cubo prohibido de longitudes impares al dividir los cambios por dos. Los extremos del emparejamiento maximal son la cubierta anunciada.

### 3.2. Una partición en pocas cadenas

Los arcos se cubren por una cantidad polilogarítmica de aristas de C en el sentido de que todo arco contiene alguna de ellas. Tomar una arista cualquiera para cubrir los arcos que la contienen, cortar por ella y en la línea tomar repetidamente el extremo derecho, entendido como última arista, del intervalo que termina antes. Los intervalos que provocan una elección son disjuntos. Repetir para los complementos.

Agrupar las cuerdas por una arista común a sus arcos y otra común a sus complementos. En cada grupo se puede cortar C por esta segunda arista y los intervalos comparten la primera. En una anticadena, los extremos izquierdos crecen estrictamente en el mismo orden que los derechos, de modo que todas las cuerdas se cruzan propiamente y no repiten extremos. Por §3.1, aplicada a una de ellas, sólo hay una cantidad polilogarítmica de miembros. Por el teorema de Dilworth se tiene la partición global en una cantidad polilogarítmica de cadenas de arcos anidados.

### 3.3. No hay rectángulos grandes entre dos cadenas

Dadas dos cadenas, si todos los pares entre ellas tienen arcos disjuntos, algún lado es de tamaño polilogarítmico. En efecto dos índices i,j dan por sustitución simultánea el índice impar $m+1-i-j$. Los índices en una misma cadena son distintos. Si todos los pares tienen complementos disjuntos se obtiene análogamente el índice $i+j-m$. En ambos casos se aplica §2.

Sucede lo mismo si todos los cruces son propios. Cortar C por una arista exterior a los dos arcos máximos, que existe porque se cruzan propiamente. En la línea así obtenida, los intervalos de una cadena comienzan siempre primero. En efecto, fijado un intervalo de una de las cadenas, los de la otra lo cruzan todos por el mismo lado, por estar anidados. Tomando una cuerda fija de cada lado y aplicando §3.1, cada cadena tiene una cubierta de tamaño polilogarítmico por vértices. Retener de cada una un subgrupo con el mismo extremo inicial o el mismo extremo final, perdiendo un factor polilogarítmico. Sus puntos medios son entonces $\alpha\pm i$ y $\beta\pm j$ con signos fijos. Si la primera cadena comienza primero, el ciclo que usa las dos cuerdas, el solapamiento y el tramo exterior tiene índice impar
\[
                       m+1-(\beta\pm j)+(\alpha\pm i).
\]
Esto se ve sumando los dos tramos y dos unidades. Se vuelve a aplicar §2, ya que la traslación tiene módulo a lo sumo $4m$.

## 4. De varias cadenas a una

Sea p una cota polilogarítmica común para el menor lado de los tres tipos de rectángulos del §3.3. En cada pareja de cadenas distintas quitar los extremos de un emparejamiento maximal de **pares de cuerdas** con arcos disjuntos. Aquí los extremos del emparejamiento son cuerdas, no vértices de C. El emparejamiento tiene a lo sumo $2p+1$ pares. En efecto, si se ordenan por tamaño creciente en la primera cadena, los miembros de la primera mitad de esa cadena son disjuntos de todas las parejas de la segunda mitad en la otra cadena. Proceder igual con los complementos. Tras una cantidad polilogarítmica de bajas todas las parejas no comparables son cruces propios. Para comprobarlo, dos arcos no anidados con intersección en aristas y con una arista común exterior se ven como intervalos tras cortar por esa arista.

En cada pareja de cadenas restantes tomar un emparejamiento maximal de cruces propios **no gemelos**. Ordenar por arcos decrecientes en la primera cadena. Si en la segunda hay una subsucesión creciente, todos los cruces entre los dos lados de esa subsucesión son propios. En efecto, para $A_i\supset A_j$ y $B_i\subset B_j$ las contenciones $A_i\subseteq B_j$ o $B_j\subseteq A_i$ contradicen los cruces de alguna de las dos parejas, y lo mismo para $A_j,B_i$. Así esta subsucesión tiene a lo sumo p miembros.

En una subsucesión con ambas cadenas decrecientes, si $j-i\ge 2p+2$ en la numeración de la subsucesión se tiene
\[
                        A_j\cup B_j\subseteq A_i\cap B_i.
\]
En efecto si $A_j$ no está incluido en $B_i$, para $i\le v<w\le j$ el arco $A_w$ no cabe en $B_v$ y $B_v$ no cabe en $A_w$ por el cruce de $B_w$ con $A_w$. Las dos mitades darían un rectángulo de cruces demasiado grande. Intercambiar A y B para la otra inclusión.

Retener una pareja cada $2p+2$ posiciones. En una de ellas escribir los extremos en orden $a<b<a'<b'$ en un tramo común, con arcos $[a,a']$ y $[b,b']$. Esto se consigue cortando fuera de la pareja exterior. Sustituir los dos tramos $[a,b]$ y $[a',b']$ por las dos cuerdas. Se recortan
\[
                         b-a+b'-a'-2
\]
unidades, número par y positivo precisamente porque la pareja no es gemela. Estas sustituciones se pueden hacer en **cualquier** sublista dando un solo ciclo simple. Procesar de dentro hacia fuera. Dentro de $[b,a']$ ya hay un camino simple entre b y $a'$ con todos los atajos interiores. Usarlo al revés entre las dos cuerdas para dar un camino simple de a a $b'$. En las capas no modificadas conservar los dos tramos laterales, y al final cerrar por el exterior. La descripción sigue siendo válida si dos capas comparten extremos. El cubo de §2 impide retener $u^2$ parejas. Así la longitud de toda subsucesión decreciente es polilogarítmica, y por la subsucesión monótona también el tamaño del emparejamiento.

Retirar sus extremos en todas las parejas de cadenas. La lista P de todas las cuerdas retiradas tiene tamaño polilogarítmico. En el resto sólo queda la inclusión o el cruce gemelo. Este último conserva el índice. No puede haber tres cuerdas de un mismo índice, pues tendrían que estar por parejas desplazadas una posición alrededor de C. Esto prueba la afirmación 1.

## 5. Codificación

**Afirmación.** Dados S y una cantidad polilogarítmica de bits auxiliares se recupera Y. Basta que se cumplan las dos exclusiones de §2. De hecho se recuperan todas las longitudes salvo, a lo sumo, el bit de cuatro.

Para cada cuerda de P elegir la cubierta de §3.1 y guardar la unión T de todas esas cubiertas, de tamaño polilogarítmico. Fuera de P toda cuerda cruzada propiamente por P toca T. Guardar por sus extremos todas las cuerdas de P.

Los arcos restantes se leen en línea cortando fuera de la capa mayor, en la que queda una arista exterior aun si es gemela. Guardar el corte. En las capas gemelas, los dos extremos izquierdos son consecutivos y lo mismo ocurre con los dos derechos. Cada vértice pertenece como extremo a lo sumo a cuatro capas gemelas, pues entre capas sucesivas las parejas de izquierdos tienen interiores disjuntos en la línea, y lo mismo las parejas de derechos. Así las capas gemelas en las que hay algún cruce con P son sólo una cantidad polilogarítmica. Guardar ambas cuerdas de todas ellas y añadirlas a P. No crean cruces nuevos con cuerdas restantes porque sólo cruzaban a su gemela y eventualmente a la P inicial.

### 5.1. Quitar una gemela

En cada otra capa gemela suprimir una de las dos cuerdas. No cambia el espectro salvo quizá el cuatro. Para verlo, con gemelas $[a,b],[a+1,b+1]$, partir los vértices entre el tramo interior $[a+1,b]$ y el exterior $[b+1,a]$ en C. Las únicas aristas entre las partes son las dos de C y las dos cuerdas, que forman un $K_{2,2}$. En efecto otra cuerda entre partes sin ser una de esas cuatro aristas cruzaría propiamente al menos una de las gemelas.

Todo ciclo que atraviesa ambas partes usa dos o cuatro aristas entre ellas. Con cuatro sólo da el cuadrado. Si usa dos con los cuatro extremos distintos, se pueden elegir en su lugar las dos de C, uniendo de cualquier modo los dos caminos interiores a las partes. Si usa dos con un extremo común, el resto del ciclo está contenido en la parte opuesta a ese extremo. Se puede elegir como extremo común cualquiera de los dos disponibles, por lo que basta una diagonal y la arista de C incidente en el mismo punto. Así se conserva cada longitud distinta de cuatro. La supresión no cambia S y se puede repetir.

### 5.2. Las posiciones que hay que guardar

Ahora hay una sola cadena de arcos fuera de P. Sus índices son S salvo las bajas de índices que aparecen únicamente en P, que se especifican aparte con un coste polilogarítmico. Conocer los índices da el orden de inclusión. Para cada punto de T indicar el intervalo de la lista que lo usa como extremo izquierdo y el que lo usa como derecho, permitiendo intervalos vacíos. Son intervalos por monotonía. Para esos arcos se conocen entonces ambos extremos por la longitud. Con esto se recobran **todas** las cuerdas de la cadena cruzadas por P, pues cada una toca T y es posible probar geométricamente si cruza a P. Llamaremos especiales a éstas y a las de P.

El resto de la cadena consta de cuerdas que no cruzan propiamente a ninguna otra. Usarlas para dividir C en bandas sucesivas, en orden de inclusión, conservando cada una de esas cuerdas como arista frontera en las dos piezas contiguas. Cada corte parte los vértices en dos intervalos cerrados con sólo los dos terminales comunes y ninguna arista de interior a interior. Las cuerdas especiales se distribuyen por las bandas. Ninguna se puede asignar a dos bandas, pues no coincide con una frontera. Las cuerdas que se cruzan propiamente están en la misma banda, porque en lados distintos de un corte sus extremos no pueden alternar. Por tanto toda banda con cuerdas especiales contiene alguna de P. Guardar para cada cuerda de P el número de su banda y para cada una de esas bandas las posiciones reales de sus fronteras. Las demás cuerdas especiales se asignan a la banda de cualquiera de sus cruces con P. Esto da la geometría completa de esas bandas, incluidos los sectores extremos cuando les corresponda. Sin fronteras hay una sola pieza y se conocen todas las cuerdas.

### 5.3. Por qué alcanzan esas posiciones

Cada banda interior sin especiales es un ciclo cuya longitud es la diferencia de las longitudes de los arcos de frontera más dos. Cada banda extrema sin especiales es un ciclo formado por su frontera y el tramo de C de ese lado. Las longitudes se conocen sin guardar la posición de la frontera. Si no hay ninguna cuerda el espectro es sólo el de C.

Procesar las bandas desde la menor. Mantener el conjunto de longitudes de ciclos y el de longitudes de caminos simples entre los extremos de la última frontera, **incluida la arista**. Al adjuntar la pieza siguiente por esa frontera, los ciclos del lado anterior permanecen. Para los restantes usar ciclos simples de la nueva pieza sustituyendo, si se usa la arista común, esa arista por cualquiera de los caminos anteriores. Esta descripción es exacta pues sólo se puede entrar y salir por los dos terminales, sin repetirlos. La misma regla sirve para los caminos entre extremos de la frontera siguiente. Incluso si las dos aristas de frontera comparten un extremo, los dos extremos de la siguiente no están ambos en la parte ya procesada y la regla sigue siendo válida.

En una banda con especiales se conoce el grafo para esa operación. En un ciclo simple con dos aristas de frontera distintas lo único necesario es la longitud del ciclo. Para la nueva frontera hay su arista o el camino por el resto del ciclo, que siempre usa la arista anterior. Esto termina la recuperación de las longitudes. Cada posición, índice, intervalo o asignación de banda requiere $O(\log m)$ bits, y se hicieron sólo polilogarítmicamente muchas anotaciones. Guardando además un bit para el cuatro se obtiene el espectro entero.

## 6. Recuento

Sea $b=O((\log m)^B)$ una cota para los bits auxiliares, rellenando hasta esa longitud. Entre las listas Y que cumplen §2, el número de espectros totales es a lo sumo $2^{m-1+b}$ por §5. Para Y uniforme, salvo probabilidad $o(1)$ se tiene
\[
                  |Y|=(m-1)/2+O(\sqrt m\log m).
\]
Para toda realización de esas listas, salvo otro suceso de probabilidad $o(1)$, se tiene
\[
                  |S|\ge (m-1)/2-\sqrt m\,(b+\log m).
\]
En efecto el número de listas Y que tienen una realización con menos índices queda acotado por el número de subconjuntos S de ese tamaño o menor, multiplicado por $2^b$. Al dividir por $2^{m-1}$ la cota binomial da $2^b\exp(-2(b+\log m)^2)$ o menos. Esto prueba la afirmación 2. En particular se podría ya contar las listas S obtenidas por tan pocas supresiones y los bits auxiliares para acotar los espectros con Y fijo.

Para la afirmación 3, para cada $1\le d<m$ hay $m-1-d$ pares potenciales $i,i+d$ en $[1,m-1]$. Si $m-d\ge(\log m)^2$, salvo probabilidad $o(1)$ simultáneamente en d hay $\Omega(m-d)$ de esos pares en Y con extremos disjuntos. Se toma ávidamente al menos un tercio de los potenciales y se aplica una cola binomial al acierto de probabilidad un cuarto. En la cadena que queda tras §5.1 sólo se han perdido $O(\sqrt m(\log m)^A)$ índices de Y. Para $m-d$ mayor que un múltiplo adecuado de esa cota queda una pareja en la cadena. Los dos arcos son anidados y dan la longitud $2d+2$. Esto termina la prueba.

## 7. Dependencia cuantitativa de las exclusiones

Se pueden leer las cuentas con un parámetro real t suficientemente grande, redondeado a entero, en vez del polilogaritmo de §§2–6. Rechazar las listas que contienen un cubo de dimensión t o un rectángulo del segundo tipo de §2 con ambos lados de tamaño $2\lceil\sqrt t\rceil^3$. Para $t\gg (\log m)^2$ con constante suficientemente grande y $t\le m$, se rechaza a lo sumo una proporción $\exp(-\Omega(t))$.

Para el rectángulo tomar $\lceil\sqrt t\rceil$ elementos por lado como en §2. Para el cubo, si hay al menos $\lceil 2\sqrt t\rceil$ incrementos distintos, elegir ese número de ellos, lo cual obliga al menos $2t$ bits por la cuenta de sumas. De lo contrario basta describir la base, los incrementos distintos y sus multiplicidades hasta t. Son $O(\sqrt t\log m)$ bits de descripción y se obligan al menos t bits por las sumas parciales estrictamente crecientes. Esto demuestra la probabilidad afirmada.

El coste auxiliar en §5 es entonces $O(t^{11}\log m)$ bits. Detallamos los ahorros sobre las estimaciones anteriores.

* Si las cuerdas que cruzan A ya son una cadena o un grupo de intervalos con extremos crecientes en el mismo orden y solapamiento común, el emparejamiento de §3.1 tiene $O(t)$ miembros. En efecto los dos órdenes de sus extremos son monótonos uno respecto del otro en la línea dada, estrictamente al elegir un emparejamiento. Al cortar C por un extremo de A, separar en dos clases según el extremo izquierdo o derecho que está dentro de A y, si hace falta, partir en los saltos de orden al cambiar el corte. Cada secuencia monótona sufre a lo sumo un salto al rotar el origen, por lo que bastan tres tramos comunes. En cada clase linealmente ordenada se aplican directamente las ternas sin extraer una subsucesión cuadrática. En la cadena se toma inicialmente un corte exterior al mayor y en la anticadena el corte común de §3.2.
* En §3.2 basta formar $O(t)$ grupos en vez del producto de las dos listas. Para arcos de longitud a lo sumo m usar una arista de la primera cubierta. La arista desplazada m lugares queda fuera de todos los arcos del grupo. Para arcos mayores aplicar lo mismo al complemento con la otra cubierta. La anticadena de un grupo tiene $O(t)$ miembros por el punto anterior. Hay por tanto $O(t^2)$ cadenas en total.
* En §3.3 las cubiertas de cada cadena en un rectángulo de cruces tienen tamaño $O(t)$ por el primer punto. Se puede tomar $p=O(t^{5/2})$. En §4 cada emparejamiento de cruces propios no gemelos tiene tamaño $O(p^2t)=O(t^6)$ por el producto de las cotas de las dos subsucesiones. Así se retiran $O(t^{10})$ cuerdas, sumando las parejas de cadenas.
* Para construir T en §5 basta cubrir, para cada cuerda de P, sólo las cuerdas restantes que la cruzan. Esas cuerdas se reparten en dos cadenas eligiendo una cuerda por capa y dejando las segundas de las capas gemelas en la otra cadena. Por tanto basta $|T|=O(t^{11})$. Las bajas posteriores y todas las anotaciones son de esa misma magnitud en número de enteros acotados por $O(m)$.

En particular para $t=\lfloor m^\delta\rfloor$, $0<\delta<1/11$, queda una familia de listas excepcionales de proporción $\exp(-\Omega(m^\delta))$ como máximo, y todas las restantes juntas producen a lo sumo $2^{m+O(m^{11\delta}\log m)}$ espectros hamiltonianos. Este argumento no acota el número de espectros que generan las listas excepcionales.
