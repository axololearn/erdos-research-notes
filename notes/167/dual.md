# Redondeo de triángulos en los que cada arista tiene carga a lo sumo dos

29 de diciembre de 2026. Tercer giro del 167. [Antecedentes](frontera.md). Grafos simples finitos. Las caras son una familia elegida de triángulos distintos. Se permiten triángulos ajenos a la familia, incluso arbitrariamente muchos por arista.

## 1. Descartar las excepciones

**Proposición.** Si G carece de $K_4$ y cada arista está en a lo sumo dos de las h caras, se pueden escoger al menos $3h/8$ de las propias caras disjuntas por aristas.

Sea D el grafo dual, con las caras por vértices y adyacencia por arista común. Es simple subcúbico. Tres caras dos a dos adyacentes usarían tres aristas de contacto distintas y serían tres caras de un $K_4$. En efecto si las dos primeras son abc, abd, la tercera necesita una arista de cada una fuera de ab. Esas dos aristas se cortan en a o en b y cierran usando cd. Así D es libre de triángulos.

Aplicamos el [teorema 7 de Cames van Batenburg, Goedgebeur y Joret](https://arxiv.org/pdf/1911.12471#page=4). Da la cota de independencia buscada con tal de excluir seis **subgrafos**, que no tienen por qué ser inducidos. Para toda subfamilia de caras la frontera, formada por las aristas de carga exactamente uno en esa subfamilia, tiene grados pares por suma módulo dos de las caras. Su cardinal es $3f-2e$ si el dual inducido tiene f vértices y e aristas. Las tres excepciones no cúbicas de su figura 1 tienen un solo vértice de grado dos y todos los otros de grado tres. Quedarían inducidas por falta de capacidad y darían frontera de una sola arista. Eso es imposible.

Las otras tres, si aparecen, son componentes cúbicas. Fijar una de ellas. Cada arista de sus caras está en exactamente dos de las mismas, sin contacto por arista con otras componentes. Para cada vértice v de G considerar el grafo de enlace con aristas xy por cada cara vxy de esta componente. Es 2-regular tras omitir aislados. Cada ciclo de este enlace da un ciclo **inducido** de D, pues dos caras distintas por v sólo pueden ser vecinas por una arista que contenga v. Dos ciclos de enlace diferentes tienen a lo sumo dos caras comunes. Si pertenecen al mismo v son disjuntos y si proceden de v y w cualquier cara común contiene vw. En este último caso, si hay alguna, están las dos caras por vw, consecutivas en ambos ciclos.

En cada cara abc hay tres esquinas del dual, entendiendo por esquina un par de aristas incidentes en ese vértice de D. Cada esquina pertenece a un único ciclo de enlace, el que corresponde al extremo común de las dos aristas de contacto en abc. Por tanto basta enumerar colecciones de ciclos inducidos en D que cubran exactamente una vez las esquinas y donde cada pareja de ciclos comparta a lo sumo dos vértices. Si dos ciclos comparten dos caras, los unimos en un grafo H cuyos vértices son los ciclos seleccionados. En una realización auténtica la aplicación de H al vértice del enlace en G induce una biyección de las aristas de H con las aristas en las caras de la componente. Puede identificar vértices, pero cada clique y cada empaquetamiento de triángulos por aristas se conservan.

## 2. Comprobación finita

Ejecutar sin optimizaciones de Python que desactiven las aserciones,

~~~sh
python3 experiments/167/dual.py
~~~

[Programa íntegro](../../experiments/167/dual.py). Para independizar la transcripción de los dibujos, comprueba que sus tres listas dan grafos simples cúbicos sin triángulos, conexos tras cada borrado de vértice, y de independencia menor que tres octavos por la recurrencia de excluir o tomar un vértice. Las dos de orden 14 tienen distinto número de pentágonos. Por el corolario 8 del mismo trabajo necesariamente son las tres excepciones cúbicas.

Se inicia cada ciclo en el menor vértice, se prolonga sin cuerdas internas y se cierra al primer regreso posible al inicial admitiendo sólo una orientación. El conjunto de vértices determina el ciclo inducido. Se ramifica por la primera esquina pendiente, probando todos los ciclos que la contienen y conservando para el futuro los que compartan como máximo dos vértices con cada elegido. Esto impide reutilizar una esquina, que tiene tres vértices. No hay un filtro topológico adicional.

| Orden | Independencia | Pentágonos | Ciclos inducidos | Colecciones | Grados en H |
|---|---:|---:|---:|---:|---|
| 14 | 5 | 7 | 44 | 1 | siete de 5 y uno de 7 |
| 14 | 5 | 8 | 43 | 0 | — |
| 22 | 8 | 11 | 222 | 1 | once de 5 y uno de 11 |

En ambas salidas H contiene un $K_4$ por examen de cuaternas. Concluye la proposición. No hace falta que todas las colecciones aceptadas correspondan a realizaciones.

## 3. Precio de permitir tetraedros

Supongamos sólo que en la familia ninguna arista tenga carga mayor que dos y no estén presentes tres caras de un mismo $K_4$. Ahora D sigue sin triángulos. En la salida de orden 22 el programa halla nueve triángulos disjuntos por aristas en H, probando las ternas de vértices de H y descartando las que comparten arista con una ya escogida. Se permite salir de la familia. En la de orden 14 la salida es $J=\overline{C_7}\vee K_1$ y admite exactamente cinco. El programa comprueba que el complemento es un ciclo de siete más un aislado. Ninguna identificación de vértices en J conserva la inyectividad en aristas, porque dos no adyacentes comparten el vecino universal. Así G debe contener de hecho una copia de J, no necesariamente inducida.

Sea q la cantidad de componentes de esta última clase. En las componentes distintas de las excepciones aplicamos el teorema 7. En las excepciones realizables se usan los empaquetamientos de H. Los conjuntos de aristas de distintas componentes son disjuntos. En conjunto se obtienen, dentro de la unión de las aristas de la familia, al menos
\[
                     \frac{3h-2q}{8}                              \tag{1}
\]
triángulos disjuntos por aristas. La pérdida de $1/4$ en J es necesaria para esta cuenta. En los siete puntos de un ciclo módulo siete tomar todas las caras $\{i,i+1,i+2\}$ y todas las $\{*,i,i+2\}$ con un ápice común. Las aristas entre puntos del ciclo tienen diferencias $\pm1,\pm2$, que tras reetiquetar dan el complemento de un ciclo. Cada arista aparece en dos caras y el dual consta de dos ciclos de siete unidos por un emparejamiento. No tiene triángulos. Todos los ocho grados de J son impares, así que un empaquetamiento deja al menos cuatro de las 21 aristas y tiene tamaño a lo sumo cinco.

## 4. Test suficiente de Tuza

Dado un empaquetamiento fraccionario semientero cualquiera, sean t los triángulos de peso uno, h los de peso medio, s las aristas de carga media y z las de carga cero. Se pueden ignorar al inicio las aristas que no participan en ningún triángulo. Borrar de la familia de medias d caras cualesquiera que dejen un dual libre de triángulos y medir q después del borrado. Si G tiene m aristas y un emparejamiento ordinario de tamaño p, entonces
\[
             4(\tau-2\nu)\ \le\ s+2z-2t+3d+2q-2p.               \tag{2}
\]
En efecto $2m=6t+3h+s+2z$ por suma de cargas. Los triángulos enteros se suman al empaquetamiento de (1), que utiliza sólo aristas de las medias no borradas. Un corte aleatorio que separa los dos extremos de cada pareja del emparejamiento, con monedas independientes para cada pareja y cada punto suelto, deja en promedio $(m-p)/2$ aristas monocromáticas. Estas siempre cubren todos los triángulos de G. Sustituyendo se obtiene (2).

Así basta que la derecha sea menor que cuatro. En particular vale Tuza para toda descomposición fraccionaria semientera de un grafo libre de $K_4$, pues entonces $s=z=d=q=0$. También cuando el soporte de medias no incluye tres caras tetraédricas, G no contiene J y $s+2z\le 2t+2p+3$. Se impone una condición a un empaquetamiento concreto. No se supone que exista siempre uno de carga total ni que el óptimo fraccionario general sea semientero.

## 5. Prueba alternativa sin enumerar colecciones en el caso sin tetraedros

Para la proposición de §1 hay también una deducción directa a partir de la figura 1 del teorema subcúbico. Sirve para evitar depender de la búsqueda de §2 si sólo interesa ese enunciado y su corolario de descomposición semientera sin tetraedros.

Un pentágono en D es un ciclo del enlace de un vértice. Esta observación para el grafo de todos los triángulos es el [Claim 5 de Haxell, Kostochka y Thomassé](https://perso.ens-lyon.fr/stephan.thomasse/liste/packplanar.pdf#page=3). Comprobamos que basta la hipótesis sobre las caras escogidas. Dos aristas de contacto consecutivas son incidentes. Si tres sucesivas no tienen un extremo común, forman un camino ab, bc, cd, pues cerrar un triángulo repetiría una cara. Dos de las caras son abc y bcd. Sus vecinas exteriores por ab y cd son abx y cdy. Ni x ni y pueden estar en abcd por distinción de caras y ausencia de tetraedro. Ahora la quinta cara ha de compartir una arista con abx y otra con cdy. Por tanto $x=y$, pero en tal caso abcx es un tetraedro. Esto prueba que en cada terna consecutiva de contactos hay un extremo común. Dicho extremo se conserva al avanzar una posición por unicidad de la intersección de dos aristas distintas. Como la carga es a lo sumo dos, el pentágono entero es una componente del enlace.

En la segunda excepción de orden catorce de la figura aparecen dos pentágonos que comparten tres vértices. Son el pentágono en torno al punto justo debajo de la cúspide y el que se inicia siguiendo su lado derecho hasta la base horizontal, la recorre, sigue la diagonal descendente a la derecha, sube hacia la derecha hasta el punto lateral y regresa por el arco exterior al extremo superior de aquel lado. En la numeración de dual.py son $(1,2,4,5,3)$ y $(3,5,4,7,9)$. Eso contradice el máximo de dos caras comunes de §1.

La primera excepción de orden catorce y la de orden veintidós consisten en vértices $A_i,B_i$ con índices módulo $l=7,11$ respectivamente y aristas $A_i A_{i+1},A_i B_i,B_i B_{i+2}$. Se lee directamente en la figura siguiendo, desde el punto justo debajo de la cúspide y hacia la izquierda, los dos ciclos indicados por las filas de A. Para hacer explícita la lectura, estas son las listas en la numeración de dual.py. Los puntos de cada fila B son los terceros vecinos de cada A fuera del ciclo.

| l | A | B |
|---|---|---|
| 7 | 1, 2, 10, 12, 13, 11, 3 | 0, 4, 8, 7, 6, 9, 5 |
| 11 | 1, 2, 6, 10, 14, 11, 16, 17, 21, 9, 3 | 0, 4, 8, 15, 18, 12, 19, 13, 20, 7, 5 |

Denotar por $z_i$ el centro del enlace que da el pentágono
\[
                   A_i,A_{i+1},A_{i+2},B_{i+2},B_i.
\]
Los tres centros de pentágonos que pasan por $A_i$ son distintos, pues dos ciclos de un mismo enlace no pueden compartir cara. Por ello la cara $A_i$ tiene vértices $z_i,z_{i-1},z_{i-2}$. La cara $B_i$ tiene vértices $z_i,z_{i-2},w_i$. El contacto entre ambas es $z_i z_{i-2}$. El contacto entre $B_i$ y $B_{i+2}$ contiene $z_i$ y es diferente del contacto anterior y del de $B_{i+2}$ con $A_{i+2}$. Así es a la vez $z_i w_i$ y $z_i w_{i+2}$. Como l es impar todos los w son un mismo vértice adyacente a todos los z. Junto con cualquier cara $A_i$ se obtiene un tetraedro, imposible.
