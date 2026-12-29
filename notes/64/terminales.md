# De un color a una fracción de vértices fuera de triángulos puros

Propuesta del 29 de diciembre de 2026. Un triángulo puro es un triángulo cuyos tres vértices tienen grado exactamente tres. Los grafos son simples y finitos. Sea G sin ciclo de longitud potencia de dos. Sus triángulos puros son disjuntos, pues compartir sólo un vértice le daría grado al menos cuatro y compartir una arista daría un cuadrado. Se contraen a un vértice cada uno y se llama H al grafo inducido por esos vértices. Tiene grado máximo tres y no hay enlaces múltiples entre dos triángulos, pues formarían un cuadrado en G.

Sea X el conjunto de vértices de G fuera de triángulos puros. Sea b el tamaño de una familia máxima de ciclos disjuntos por vértices de H de longitudes en $\{5,9,10\}$. Afirmo que existe una constante absoluta $c>0$ tal que
\[
                         |X|+b\ge c|V(G)|. \tag{1}
\]
En particular se obtiene una fracción positiva de vértices fuera de triángulos puros si dichos ciclos no existen. En el caso cúbico X consta de los vértices cuya vecindad es independiente. La cota en general carece de restricción sobre los grados en X. Incluso se pueden elegir como puros sólo algunos triángulos cúbicos, contando como excepciones los demás vértices.

Una versión equivalente hasta constantes dice que hay linealmente muchos vértices fuera de triángulos puros, o linealmente muchas configuraciones disjuntas de 5, 9 o 10 triángulos puros enlazados cíclicamente. El caso de muchas de estas configuraciones queda abierto.

## 1. Anchura y densidad

Llamar clase de intervalos a los grafos sencillos J en los que cada ciclo de longitud s cumple que
\[
                         [As,Bs]
\]
no contiene una potencia de dos, con $A,B$ enteros positivos fijos, $B/A\ge4/3$ y $A\ge2$. La cota de anchura de árbol es $O(\log^K(n+1))$ para algún exponente absoluto, uniforme en A y B, con n el orden del grafo. Doy el argumento para esta versión sin orientaciones de [Martínez, parte II](https://erdosproblemaday.com/submission/m645zy).

Supongamos que hay una cuadrícula cuadrada como menor, de lado r múltiplo de cuatro, $r\ge4$. El modelo consiste en árboles disjuntos, uno por vértice de la cuadrícula, con un camino no vacío en aristas por cada enlace entre ellos, disjunto en su interior de todos los demás caminos y de todos los árboles. Inicialmente se toma una arista por enlace. Recortar cada árbol a la unión de los caminos entre sus puntos de conexión, permitiendo el árbol puntual. Sea L el máximo número de aristas de un árbol o camino y W el total de aristas del modelo. Cada ciclo simple de cuadrícula se realiza como un ciclo simple usando los caminos únicos dentro de los árboles.

Cada ciclo de la cuadrícula puede alcanzarse desde una cara unitaria por cambios de una cara, pasando siempre por ciclos simples. Para verlo, considerar las celdas interiores y su complemento en la retícula infinita. Ambos son conexos por lados, trazando caminos que eviten esquinas dentro y fuera del polígono simple. Con más de una celda interior, quitar una expuesta que no desconecte el interior. Existe porque si hay vértices de corte en el grafo de celdas interiores se puede tomar una componente mínima entre las obtenidas al borrar uno de ellos, digamos v. Ninguna celda de esa componente es de corte, pues de serlo al borrarla habría una componente menor separada de v. La más occidental o la más oriental de las celdas de la componente está expuesta, ya que sus respectivos vecinos al oeste y al este no pueden ser ambos v. Si no había corte basta una celda expuesta cualquiera. El exterior sigue conexo. La frontera es aún un ciclo simple. En efecto, tiene grados pares y contiene algún ciclo simple. Las dos clases de celdas, conexas por lados, quedan cada una a un lado de dicho ciclo, pues sus centros se unen sin cruzarlo. Ambos lados contienen celdas. Así toda arista separadora debe pertenecer al ciclo.

La longitud realizada de una cara es a lo sumo $8L$. En un cambio aumenta a lo sumo $8L$ porque sólo intervienen los cuatro enlaces y los cuatro árboles de la cara. Elegir potencia Q en $[32AL,64AL)$. Si alguna realización llegara a longitud $48L$ o más, tomar el primer ciclo de su secuencia con longitud $s\ge3Q/(4A)$. Tendría $s\le 3Q/(4A)+8L\le Q/A$ y $Bs\ge Q$, imposible. Toda realización mide menos de $48L$.

Para ver $W<288L$ cubrimos el modelo con seis ciclos de la cuadrícula. Numerar filas y columnas de 1 a r.

* Barrer las columnas de 2 a r a lo largo de cada fila en sentidos alternos, descendiendo al final de cada fila. Cerrar por la primera columna entre los extremos, ambos en la segunda. Tomar también su reflexión horizontal que reserva la última columna y las traspuestas de las dos rutas.
* Volver a reservar la primera columna. En cada pareja consecutiva de filas barrer las mismas columnas atravesando la arista vertical de la pareja en cada columna y pasando horizontalmente a la siguiente. Comenzar arriba en la columna 2, salir abajo en la r pues $r-1$ es impar y bajar para la siguiente pareja, ahora en sentido inverso. Al haber un número par de parejas, se termina en la columna 2 y se cierra por la primera. Tomar también la reflexión que reserva la última columna.

Las cuatro primeras rutas cubren todos los enlaces. En cada vértice interior aparecen los dos pasos rectos y con las dos últimas rutas al menos un giro, pues una bajada entre parejas sólo interfiere en columnas 2 o r, y en la reflexión 1 o $r-1$. En el borde hay paso recto por el borde y giro hacia dentro por la cobertura, salvo en las esquinas donde hay un único paso posible. Por tanto las transiciones conectan las direcciones incidentes en cada vértice. Sus recorridos en cada árbol unen todos los puntos de conexión, y por minimalidad cubren todas sus aristas.

Si $r\ge8$ borrar cuatro filas y cuatro columnas, eligiendo la fila de un enlace horizontal máximo, o la columna para uno vertical, o ambas coordenadas si un árbol alcanza L. Basta una sola pieza de longitud L. Seguir las filas y columnas conservadas uniendo cruces sucesivos por los antiguos caminos y recorridos dentro de los árboles intermedios. Los nuevos enlaces horizontales pasan por columnas borradas en filas conservadas, y los verticales al revés, de modo que forman un modelo válido. Recortar de nuevo. No sobrevive ninguna de las L aristas elegidas y W cae en un factor a lo sumo $287/288$. Inicialmente $W\le n^2$ y al final queda al menos una arista. Esto acota r por $O(\log(n+1))$, también para cualquier lado por redondeo hacia abajo. El [teorema de menor de cuadrícula de Chuzhoy y Tan](https://arxiv.org/abs/1901.07944) da la afirmación de anchura.

De aquí se deducen dos consecuencias para todo grafo de esta clase, incluidos sus subgrafos.

1. Se pueden partir sus vértices en conjuntos de órdenes $a,b\in[n/3,2n/3]$ de modo que todas las aristas cruzadas toquen una bolsa S de tamaño polilogarítmico, para n grande. Asignar el peso de cada vértice a una de las bolsas de una descomposición arbórea. Una bolsa central deja a lo sumo la mitad del peso en cada rama, desplazándose mientras alguna tenga más de la mitad. Cada componente del grafo tras borrar la bolsa queda en una rama, por conexidad de las bolsas de un vértice y la bolsa común de cada arista. Agrupar componentes y vértices individuales de la bolsa, tomando una parte si tiene tamaño en el intervalo o acumulando hasta alcanzar un tercio.
2. Hay una constante absoluta C con $e(J)\le C(n-\sqrt n/2)$ para $n\ge1$, sin cota del grado. Para n grande, en la partición anterior duplicar S añadiéndola íntegra a ambos lados, quedando órdenes $a',b'<n$ cuya suma es $n+|S|$. Todas las aristas quedan dentro de algún lado. Como $\sqrt{a'}+\sqrt{b'}-\sqrt n\ge(2/\sqrt3-1)\sqrt n>2|S|$ desde un umbral absoluto, sumar las dos cotas inductivas prueba la de n. Elegir C inicialmente para todos los órdenes hasta el umbral usando simplicidad.

## 2. Subdivisión en piezas acotadas

Quitar de H los vértices de los b ciclos de una familia máxima. Queda un grafo U de orden n sin ciclos de 5, 9, 10. Para un ciclo de s triángulos en H hay ciclos de G de todas las longitudes de $2s$ a $3s$, usando en cada triángulo uno o dos pasos internos entre sus dos vértices de conexión. Luego H y U están en la clase de intervalos con $A=2,B=3$. En particular sus longitudes de ciclo satisfacen $P<s<4P/3$ para alguna potencia P de dos, y en U son al menos 17. Si $n=0$ entonces $|V(G)|\le |X|+30b$, suficiente para (1). Suponer en adelante $n>0$.

Para U elegir constante M suficientemente grande y dividir recursivamente por §1.1 mientras el tamaño de la parte supere M. Se obtiene una partición en piezas de tamaños $1\le n_i\le M$. En cada partición intermedia de orden m se cortan a lo sumo $3|S|$ aristas, por el grado máximo tres. Eligiendo M grande, el número de extremos de esas aristas es a lo sumo
\[
              \tfrac1{20}(\sqrt a+\sqrt b-\sqrt m)
\]
en cada corte, pues $6|S|$ es polilogarítmico en m. Los incrementos se cancelan salvo en las hojas y la raíz. El total de huecos creados por los cortes es por tanto a lo sumo $\sum_i\sqrt{n_i}/20$.

Cada vértice de U representa un triángulo de tres conexiones en G. En una pieza, los huecos no empleados por aristas internas se clasifican como sigue.

* Son **marcados** los que conectan a X en G. El vértice de X da el color del hueco.
* Son **libres** los de aristas cortadas y los que iban a ciclos retirados. Estos últimos son a lo sumo $30b$ en total, pues se retiraron a lo sumo $10b$ vértices de grado máximo tres.

Llamar activa a una pieza que contenga un camino simple de longitud d entre dos huecos marcados distintos, posiblemente en el mismo vértice, tal que $[2d+3,3d+4]$ contiene una potencia. En toda pieza inactiva se puede ignorar el color y [bandas](bandas.md) da al menos $\sqrt{n_i}/10$ huecos libres. Así, con R el número de piezas activas,
\[
        \tfrac1{10}\left(\sum_i\sqrt{n_i}-R\sqrt M\right)
        \le 30b+\tfrac1{20}\sum_i\sqrt{n_i},
   \qquad
        n\le \sqrt M\sum_i\sqrt{n_i}\le 600\sqrt M b+2MR. \tag{2}
\]

## 3. Pegar los dos colores

Elegir un camino testigo por pieza activa. Por cada longitud $0\le d<M$ formar un grafo en X con una arista por testigo de esa longitud entre sus dos colores. En G cada testigo da recorridos entre los dos colores de todas las longitudes del intervalo
\[
                       [2d+3,3d+4].
\]
En efecto hay $d+1$ triángulos con elecciones independientes de uno o dos pasos internos, d enlaces entre ellos y dos enlaces a X. Esto también cubre $d=0$, donde los dos huecos usan distintos vértices del triángulo. Los recorridos son simples salvo posible igualdad de los dos extremos, y sus interiores son disjuntos entre testigos.

No hay lazos pues cerrarían un ciclo de longitud potencia de dos. No hay dos aristas entre los mismos colores para el mismo d, pues se podría realizar la misma potencia en los dos caminos, obteniendo un ciclo del doble de esa longitud. Y cada ciclo de longitud s en este grafo da en G todas las longitudes entre $s(2d+3)$ y $s(3d+4)$ por independencia de los caminos. Como $3(3d+4)\ge4(2d+3)$, es un grafo simple de la clase de §1. Por §1.2 tiene a lo sumo $C|X|$ aristas, trivial también si X es vacío. Sumando,
\[
                        R\le MC|X|.
\]
Sustituir en (2) y usar $|V(G)|\le |X|+3n+30b$ prueba (1).

Esta transferencia distingue los colores únicamente por sus vértices de X. No necesita controlar cuántos huecos comparten uno. Para eliminar b con el mismo argumento bastaría extender la cota local de [bandas](bandas.md) a ciclos breves con cualquier potencia positiva del tamaño de la pieza como cota inferior, cambiando también el exponente de la suma telescópica en §2.

## 4. Formulación del paso independiente del cálculo local

Sea $\mathcal H$ una familia hereditaria de grafos subcúbicos de la clase de intervalos con $A=2,B=3$. Suponer que hay $\eta>0$ y $0<\alpha<1$ con la siguiente propiedad para **todo** miembro de orden m positivo y **toda** elección de marcas en sus huecos. Si para cada par de huecos marcados distintos, todos los caminos simples entre ellos tienen longitud d con $[2d+3,3d+4]$ libre de potencias, hay al menos $\eta m^\alpha$ huecos libres. La restricción incluye el camino trivial entre huecos diferentes del mismo vértice.

Sea U cualquier miembro de orden n y asígnese a cada hueco un color de un conjunto finito X o la indicación de libre. Sean f los libres. Exigir que el grafo obtenido al sustituir sus vértices por triángulos, conectar los huecos internos mediante las aristas de U y realizar cada hueco coloreado por una arista a su color en X carezca de ciclos de longitud potencia de dos. Los tres lugares por vértice son distintos, uno por vértice del triángulo. Entonces existe $D=D(\eta,\alpha)$ tal que
\[
                             n\le D(f+|X|).
\]
No se limita la multiplicidad de un color ni se imponen aristas en X. En efecto, en §2 sustituir el coste del corte por $\eta(a^\alpha+b^\alpha-m^\alpha)/2$. El paréntesis domina un múltiplo positivo de $m^\alpha$, por concavidad estricta y las proporciones entre un tercio y dos tercios. Existe un umbral M uniforme. Ignorar la distinción entre los colores en cada pieza inactiva y aplicar la premisa local. Queda
\[
      \tfrac{\eta}{2}\sum_i n_i^\alpha\le f+\eta M^\alpha R,\qquad
      n\le (2/\eta)M^{1-\alpha} f+2MR .
\]
La cuenta de §3 no cambió y $R\le MC|X|$. En el caso que nos ocupa $\alpha=1/2$, $\eta=1/10$ y $f\le30b$. Esta formulación distingue el alcance de la transferencia del problema local aún pendiente para la familia sin limitaciones sobre los tres tamaños breves.
