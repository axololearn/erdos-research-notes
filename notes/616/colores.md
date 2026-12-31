# Cambios repetidos dentro de una clase de pares

31 diciembre UTC. [Comparación bibliográfica](frontera2.md). La condición local del problema 616 pide que toda subfamilia no vacía de r-conjuntos con unión de talla a lo sumo $3r-3$ tenga un punto común. Suponemos transversal mayor que t, entero positivo, y $3r<16t$. Por [cadena §1](cadena.md), con m la menor talla de una intersección de dos filas,
$$
 m=t+s,\quad \Delta=r+2-3m-2t,\quad
 s\ge1,\quad\Delta\ge0,\quad s+\Delta<t/3.
$$
Se puede restringir a una familia finita por [medida §2](medida.md).

## 1. Regla

Partir de una pareja A,B con $P=A\cap B$, $|P|=m+x$, $0\le x\le\Delta$. Una etiqueta es una parte de P de tamaño $s+x$. Para cada etiqueta tomar una respuesta E que evite su complemento en P, posible por ser de talla t. Escribir
$$
 \lambda_E=(s+x-|E\cap P|)+(|E\cap A|-m)+(|E\cap B|-m).
$$
Las tres cantidades son no negativas. Usamos la regla de [Osorio Oviedo](frontera.md) para dos etiquetas disjuntas con respuestas E,F,
$$
 \lambda_E+\lambda_F+|(E\cap F)\setminus(A\cup B)|\le\Delta+x. \tag{1}
$$
En efecto la intersección total de A,B,E,F es vacía y la suma de las tallas menos la de la unión es a lo sumo $r+2$. Tras P, cada respuesta contribuye $2t+s-x+\lambda_E$ o la expresión análoga para F, y se añade la coincidencia exterior.

Pedir que la etiqueta evite c puntos de P y poner
$$
 h=\Delta+x,\qquad M=t-s-x-c+2,\qquad c\le t-s-x .
$$
Sobre el exterior de $A\cup B$ prescribir listas $\mathcal Z_i$ de conjuntos de tamaño $h-2i+1$, para $0\le i\le\lfloor h/2\rfloor$. Llamar admisible una respuesta si
$$
 \lambda_E\le\lfloor h/2\rfloor,\qquad
 Z\not\subseteq E\quad(Z\in\mathcal Z_i,\ i\le\lambda_E).
$$
En el grafo de las etiquetas disponibles, adyacentes por disjunción, quedan etiquetas con respuesta admisible de número cromático al menos
$$
                  M-1-\sum_i|\mathcal Z_i| .                  \tag{2}
$$
En efecto el grafo completo de opciones tiene número cromático M por el [teorema de Lovász](https://arxiv.org/pdf/math/0208072). Las respuestas de coste excesivo sólo consumen un color por (1). Por cada Z del nivel i, las que lo contienen y tienen coste al menos i consumen también un único color, pues $2i+|Z|>h$. Se aplica subaditividad, aun si hay varias razones de exclusión. Si $h=0$ se puede suprimir el descuento de un color por coste, ya que toda etiqueta tiene una disjunta y por (1) toda respuesta tiene coste nulo.

## 2. Dos recorridos

Para un primer recorrido conservar los pares con $x\le d=\lfloor\Delta/3\rfloor$. Hay al menos una transición desde cada etiqueta con respuesta admisible hacia un par de esa misma clase. Usar la pareja A,E o B,E de menor intersección. En efecto su parámetro nuevo es a lo sumo
$$
     \left\lfloor\frac{\Delta+x}{4}\right\rfloor\le d.
$$
Más aún, si se aplica este paso desde fuera de la clase, mientras $d<x\le\Delta$, el parámetro disminuye estrictamente. El número (2) se aplica en cada turno, con listas elegidas según la historia. Incluso para escoger de antemano cuál de A o B se va a conservar, una de las dos opciones retiene un número cromático de etiquetas de al menos la mitad de (2), por subaditividad. Para una pareja y una respuesta del primer recorrido no se garantiza que se puedan conservar a voluntad A o B.

En el segundo recorrido imponer $x\le d'=\max(0,\Delta-1)$. Ahora **ambos** pares A,E y B,E cumplen el mismo límite, por $\lfloor(\Delta+d')/2\rfloor\le d'$. En particular se puede iniciar una terna desde una pareja mínima y en adelante reemplazar en cualquier orden una fila de la terna por una respuesta sobre la pareja de las dos fijas. Se puede pedir siempre intersección vacía de las cuatro filas, prohibiendo en la etiqueta la anterior intersección triple. Esto cuesta a lo sumo $s+d'$ puntos, pues la terna anterior nació de una respuesta. Sigue siendo aplicable (2) con
$$
                    M\ge t-2(s+d')+2 .
$$
La pareja fija puede cambiar en cada turno. La estimación es para cada historia de las elecciones admitidas, sin exigir una ley estacionaria ni seleccionar la terna inicial según las listas.

## 3. Exteriores que se mantienen vedados

Con $\Delta=0$, partir de cualquier pareja mínima. Un conjunto fijo Z exterior a la unión, de talla a lo sumo $t-s+1$, se puede mantener excluido en las nuevas parejas de un recorrido de cualquier longitud. Basta pedir en cada paso que se excluya cada punto de Z. Si se desean ternas sucesivas con cuádruplas de intersección vacía como al final del §2, basta $|Z|\le t-2s+1$. En ese caso toda fila obtenida tiene intersección m con cada una de las dos conservadas y las ternas tienen intersección s. La restricción de todos los miembros de la familia a los que omiten Z sigue admitiendo tales cambios desde **cada** pareja mínima restante. Con sólo la cota del máximo número de etiquetas disjuntas se podría vetar en el primer paso menos de $\lfloor m/s\rfloor$ puntos, que puede ser mucho menor.

Con $\Delta=1$, también se conservan los tres contactos mínimos y la intersección s. Se pueden prohibir hasta $t-2s$ pares de puntos exteriores en cada cambio. Por ejemplo, en una ventana previa elegida arbitrariamente, conservar de los puntos exteriores a las dos filas fijas una lista de parejas que han aparecido juntas. Si la lista tiene la talla indicada, se puede escoger una respuesta que no contenga ninguna de ellas. Para prohibir que la nueva fila recupere dos de z puntos cualesquiera, exteriores en ese paso, basta $\binom z2\le t-2s$. No se concluye la ausencia simultánea de todos esos puntos.

## 4. Límite exacto si sólo se pide respuesta sobre P

El número de puntos para $\Delta=0$ es óptimo incluso suponiendo la condición local sobre toda la familia y que cada t-parte de P se puede omitir. Aquí se retira la hipótesis de poder omitir otras t-partes. Esto distingue la barrera de una refutación.

Fijar $r=5t+3s-2$ con $s\ge1$ y $3s-2<t/3$. Tomar A,B de talla r con intersección P de talla m, y partes de t puntos Y y Z de $A\setminus B$ y $B\setminus A$ respectivamente. Para cada s-parte R de P añadir una fila formada por $R+Y+Z$, un punto exterior por el color de R y relleno privado hasta r. Para etiquetas que evitan c posiciones dadas con $0\le c\le t-s$, usar M colores, el primero de los $M-1$ puntos iniciales del conjunto de posiciones permitidas que aparece en R, o un último color si no hay ninguno. Ese último color sólo usa $2s-1$ posiciones. Para las demás etiquetas dar colores nuevos individuales. Por tanto los M puntos exteriores bastan para bloquear toda respuesta a las etiquetas permitidas.

Una subfamilia de intersección vacía contiene A,B y al menos dos filas nuevas, digamos q. Si q vale dos, las etiquetas son disjuntas y los colores distintos, con exceso $m+2(2t+s)=r+2$. Para $q\ge3$ el exceso es a lo sumo
$$
 m+q(2t+s)+q-1\le(q-1)r+2
$$
por sustitución en tres y comparación de incrementos. Además m es la mínima intersección pues dos filas añadidas comparten Y y Z. La transversal sigue siendo a lo sumo dos, eligiendo un punto en Y y otro en Z.

## 5. También con holgura

El ejemplo se extiende al caso $h>0$ con sólo la lista $\mathcal Z_0$. Se agota exactamente el número $M-1$ de conjuntos requerido para excluir todas las respuestas de coste bajo. Fijar ahora los parámetros de §1, con $|P|=m+x$. Usar sus etiquetas R de tamaño $s+x$. Como en §4 se obtiene una coloración propia de las etiquetas disponibles en M colores (quedan $2(s+x)-1$ posiciones en el último color). Conservar también los colores nuevos para las no disponibles.

Tomar esta vez Y y Z de talla $t-x$. Cada fila añadida contiene $R+Y+Z$. Para un solo color de los M, añadir h puntos de A fuera de P e Y. Para cada uno de los demás colores, incluidas las etiquetas no disponibles, usar un bloque propio de $h+1$ puntos exteriores, disjunto de los demás bloques, común a todas las filas del color. Completar con puntos privados. Las primeras filas tienen coste h, y basta vetar los bloques de los otros $M-1$ colores disponibles para excluir las restantes.

En efecto hay espacio porque $2t+s-x+h+1=2t+s+\Delta+1<r$. Toda pareja tiene al menos m puntos comunes pues $2(t-x)\ge m$, y cada nueva fila corta en m a B. Como en §4, una intersección vacía implica que aparecen A y B y $q\ge2$ filas nuevas. Para $q=2$ las etiquetas son disjuntas, así que no hay coincidencia exterior y a lo sumo una de las dos filas usa el coste h. El exceso vale a lo sumo
$$
      m+x+2(2t+s-x)+h=r+2 .
$$
Para $q\ge3$ basta la desigualdad
$$
 m+x+q(2t+s-x+h)+(q-1)(h+1)\le(q-1)r+2.
$$
En tres el margen es $3t+2s-3x-3\Delta-4>0$, y cada incremento añade menos de r. De nuevo la transversal es sólo dos. Esta familia muestra que la sola relación en una pareja, incluso con la propiedad local completa, no mejora el presupuesto al descartar colores. No descarta una mejora al recurrir a exclusiones no contenidas en P.
