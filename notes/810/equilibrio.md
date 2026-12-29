# Intercambios con balance exacto en matrices latinas casi completas

29 de diciembre de 2026 UTC. Resultado parcial motivado por [Erdős 810](fuentes.md). En [tipos](tipos.md) se estudiaba una elección de representantes por símbolo. Aquí se trabaja con todas las celdas y sin hipótesis algebraica sobre el cuadrado latino.

## Enunciado

Sea E un conjunto de celdas de una matriz de orden n, con un color de entre n en cada celda de E y sin repeticiones en ninguna fila o columna. Un **intercambio** toma dos celdas distintas de igual color en E y entrega las dos cruzadas, exigiendo que también estén en E. Las dos cruzadas pueden tener colores cualesquiera. El balance se refiere a las propias celdas.

**Teorema.** Existe una constante absoluta $\delta>0$ tal que, si $n\ge2$ y $|E|\ge(1-\delta)n^2$, hay una lista no vacía de intercambios, con repeticiones permitidas, en la que cada celda se toma tantas veces como se entrega.

En particular no hay un peso de las celdas que disminuya estrictamente en cada intercambio. El resultado pide la posibilidad de equilibrar **todos** los saldos en una misma lista. La mera existencia de una pareja de igual color con sus dos cruzadas presentes no lo garantizaría.

**Aplicación.** Fijar un cuadrado latino de orden $n\ge2$. En su potencia de t coordenadas se colorea por la tupla de colores. Elegir un conjunto de celdas $B_t$ invariante por permutar simultáneamente las coordenadas de filas y columnas. Si cada rectángulo lleno de $B_t$ recibe cuatro colores distintos, entonces
$$
               \limsup_{t\to\infty}|B_t|^{1/t}\le (1-\delta)n^2 .          \tag{1}
$$
La constante es independiente de n, que se mantiene fijo en el límite. No se supone que la selección esté definida por pesos o por un solo tipo de palabra.

## 1. Un conjunto grande donde aún se reciben intercambios

Basta probar el teorema para toda sucesión con $n\to\infty$ y $|E|=n^2-o(n^2)$. En el caso completo tomar todas las parejas no ordenadas de entradas distintas de cada color. Cada celda aparece $n-1$ veces en cada lado del balance, pues cada color distinto del suyo define un intercambio que la entrega. Por tanto una contradicción al enunciado uniforme con órdenes acotados es imposible.

En esta prueba usaremos también la pareja trivial de una celda consigo misma, que se quitará al final. En las $n^2$ celdas, incluidas las vacías, relacionar $f=(x,y)$ con $g=(u,v)$ si $(x,v),(u,y)$ tienen el mismo color y están en E. Es una relación simétrica de grado a lo sumo n, contando una vez cada lazo. El grado de f es el número de colores comunes a su fila y su columna.

Elegir $\nu=o(1)$ tal que haya $o(n)$ filas, columnas y colores con menos de $(1-\nu)n$ apariciones en E. Basta tomar $\nu=\sqrt{1-|E|/n^2}+1/n$. Retirar esas filas, columnas y colores. Llamar activas a las filas y columnas que quedan. Se pierden $o(n^2)$ celdas. Las filas y columnas activas y los colores restantes conservan cada uno $n-o(n)$ celdas, uniformemente, por la propiedad de coloración propia.

Continuar las retiradas de dos formas, mientras sean posibles.

* Si alguna celda restante tiene menos de $n/4$ vecinos restantes en la relación original, quitarla.
* Si de un color no vacío quedan menos de $n/16$ celdas, retirarlas todas.

Se retiran en total $o(n^2)$ celdas. En efecto sea R el conjunto final de celdas no conservadas, incluidas las inicialmente vacías, y t el número de celdas retiradas mediante la primera regla. Cada una de éstas tiene al menos $(3/4-2\nu)n$ vecinos ya retirados, pues en la relación original tenía al menos $(1-2\nu)n$ vecinos. Cada pareja de vecinos distintos se cobra a lo sumo una vez. Así $t(3/4-2\nu)n\le n|R|/2$. Por cada color suprimido por la segunda regla ya faltaban al menos $(15/16-o(1))n$ de sus celdas originales. Estas pérdidas previas son disjuntas entre colores, así que el coste de esa regla es a lo sumo $(1/15+o(1))|R|$. Sumando con el coste inicial se obtiene $|R|=o(n^2)$.

En cada fila activa se han ido por la primera regla sólo $o(n)$ celdas. Para una fila fija x, una celda vecina $(u,v)$ determina a lo sumo una y tal que $(x,y)$ esté relacionada con ella. En efecto $(x,v)$ determina el color y éste determina y en la fila u. Por tanto las retiradas por esa regla en una fila son a lo sumo $|R|/((3/4-2\nu)n)$. Análogamente para las columnas. El número de colores retirados por la segunda regla también es $o(n)$. Así, en el conjunto final F cada fila y columna activa contiene $n-o(n)$ celdas, y todo color superviviente al menos $n/16$.

Volver a calcular la relación usando sólo celdas de F tanto para f y g como para las dos que las entregan. Cada $f\in F$ tiene ahora $d_f\ge n/5$ vecinos para n grande. En efecto, entre los al menos $n/4$ vecinos finales de la relación original, se pueden perder a lo sumo las desapariciones de su fila y su columna, $o(n)$. Escribir $p_f=d_f/n$. Además
$$
             \sum_{f\in F}(1-p_f)=o(n^2).
$$
Para verlo, las pérdidas por tener vecinos fuera de F suman a lo sumo $n|R|$ en la relación original y el resto es $o(n)$ por celda.

## 2. Asignar pesos a las parejas de cada color

Fijar $a=1/10$ y un $\epsilon>0$ suficientemente pequeño, independiente de n. Poner $b=1+\epsilon$. Considerar vectores de masas $z=(z_f)_{f\in F}$ con
$$
 a\le z_f\le b,\qquad z_f\ge p_f-4\epsilon,                              \tag{2}
$$
y cuya suma en cada fila y columna coincide con el número de celdas de F en ella. Este conjunto es compacto y convexo y contiene el vector de unos.

En cada clase de color C, de masa $Z_C=\sum_{f\in C}z_f$, queremos dar pesos simétricos a las parejas ordenadas de sus celdas, con sumas de fila z. Sólo se admiten parejas que entregan celdas de F, incluyendo todas las triviales. En cada fila de esta matriz faltan $o(n)$ parejas uniformemente, pues se pierden a lo sumo las ausencias en la fila y la columna de la celda fija en el tablero. Se tiene $Z_C\ge an/16$.

Hay pesos continuos en z tales que en cada pareja admitida
$$
                 \lambda_{fg}=\frac{z_f z_g}{Z_C}(1+o(1)),                \tag{3}
$$
uniformemente, y cero en las demás. En efecto poner $\mu_g=z_g/Z_C$ y buscar pesos de la forma dada con factor $1+u_f+u_g$ en vez de $1+o(1)$. Las ecuaciones para las filas son
$$
      \sum_{g\ \mathrm{admitida\ con}\ f}\mu_g(u_f+u_g)
                    =\sum_{g\ \mathrm{no\ admitida\ con}\ f}\mu_g .
$$
El segundo miembro tiene norma supremo $o(1)$ porque $\max\mu_g=O(1/n)$. El operador con todas las parejas es $I+\mathbf1\mu^\top$ con inverso $I-\mathbf1\mu^\top/2$, de norma supremo a lo sumo $3/2$. Omitir las parejas no admitidas lo altera en norma de operador por $o(1)$. Por la serie geométrica del inverso el sistema es invertible y su solución es continua de norma $o(1)$. Esto demuestra (3), incluidas la positividad y las sumas prescritas.

## 3. Las masas entregadas

Para cada pareja ordenada de entradas $(x,v),(u,y)$ de igual color C enviar su peso a $(x,y)$. Escribir $T_f$ para el total recibido en $f=(x,y)$. La simetría y las sumas de los pesos implican que T tiene las mismas sumas por fila y columna que z. En efecto, la primera coordenada no cambia respecto de la primera entrada y la segunda no cambia respecto de la segunda. Para $f\in F$ cada color que la entrega lo hace a través de una única pareja ordenada. En lo que sigue llamaremos $r_C,t_C$ a las masas de sus dos entradas, y $u_C=Z_C/n$. Así
$$
                T_f=\frac1n\sum_{C\ \mathrm{que\ entrega}\ f}
                           \frac{r_C t_C}{u_C}+o(1).                      \tag{4}
$$
El error es uniforme porque $u_C\ge a/16$ para los colores presentes. Hay $d_f$ sumandos y el color propio está incluido por la pareja trivial.

En la fila de f, la suma de los déficits $b-z$ es a lo sumo $\epsilon n$ y lo mismo en su columna. Usando $u_C\le b$ y
$$
       r_Ct_C\ge b^2-b((b-r_C)+(b-t_C))
$$
se deduce
$$
                       T_f\ge b p_f-2\epsilon-o(1).
$$
Para $\epsilon$ pequeño y n suficientemente grande esto implica las dos cotas inferiores de (2).

Para la cota superior, extender $r_C,t_C$ a los n colores usando en cada caso la masa de la entrada correspondiente en la fila y en la columna de f si existe, y uno si falta. Cada lista tiene media uno y valores en $[a,b]$. Definir $u_C=0$ para los colores ausentes. La media de $u_C$ es $|F|/n^2=1-o(1)$. Por (2) y la cota de la suma de $1-p_f$, para cada $\epsilon$ fijo todos salvo $o(n)$ colores tienen
$$
                       1-5\epsilon\le u_C\le1+\epsilon .
$$
En efecto, para todos salvo $o(n)$ colores la suma de $p_f$ en el color es al menos $(1-\epsilon)n$. Los colores excepcionales aportan $o(1)$ al promedio en (4), por el mínimo de $u_C$ en los colores presentes. Se puede por tanto acotar (4) por arriba sumando sobre todos los colores no excepcionales, aunque no entreguen f.

Usar medias sobre los n colores. Para los no excepcionales
$$
                1/u_C=1+(1-u_C)+O(\epsilon^2)
$$
con constante absoluta para $0<\epsilon<1/10$. La media de $1-u_C$ es $o(1)$ y la de $|r_Ct_C-1|$ es $O(\epsilon)$ porque ambas listas tienen media uno y máximo $1+\epsilon$. En consecuencia
$$
                     T_f\le \mathbb E_C r_Ct_C+O(\epsilon^2)+o(1).
$$
En este paso el término de primer orden se separa como $1-u_C$ más $(r_Ct_C-1)(1-u_C)$ en los colores no excepcionales. La parte de la media de $1-u_C$ omitida es $o(1)$.

Finalmente, $0\le b-r_C,b-t_C\le b-a$ y cada una de esas dos listas de déficits tiene media $\epsilon$. Por tanto
$$
   \mathbb E_C r_Ct_C
   \le b^2-2b\epsilon+(b-a)\epsilon
   =1+(1-a)\epsilon .
$$
Primero elegir $\epsilon$ suficientemente pequeño para que $O(\epsilon^2)\le a\epsilon/2$ y después n grande. Se obtiene $T_f\le1+\epsilon$, como se quería.

## 4. Balance y composición

El mapa $z\mapsto T$ es continuo y lleva el conjunto compacto convexo de (2) y las sumas prescritas a sí mismo. El teorema de punto fijo de Brouwer da un punto fijo. Para cada pareja no ordenada admisible dar al intercambio su peso común en las dos orientaciones. En la igualdad de masas de cada celda las parejas triviales se cancelan. Todo color presente tiene al menos $n/16$ entradas y se pierden $o(n)$ parejas por entrada, de modo que existe un intercambio no trivial con peso positivo. Normalizar los pesos no triviales para que sumen uno. El balance significa que el origen pertenece a la envolvente convexa de los vectores que suman las dos celdas tomadas y restan las dos entregadas, en la base de celdas de F. Como en [tipos, §2](tipos.md#2-consecuencia-para-productos-sin-pesos-dados), una representación mínima es racional y se convierte en una lista de intercambios con multiplicidades enteras positivas. Esto prueba el teorema.

Para (1), usar cada intercambio de la lista en dos posiciones, colocando primero sus entradas en una y otra palabra y después en orden inverso en la posición siguiente. En cada posición las entradas tienen el mismo color. Las dos palabras de celdas resultantes son distintas en las filas y en las columnas, y ambas tienen la misma composición que las dos palabras cruzadas por el balance de la lista.

A orden n fijo hay un número finito de cuadrados y subconjuntos, así que una constante $C(n)$ acota la longitud en posiciones necesaria para todo soporte de al menos $(1-\delta)n^2$ celdas. Si una palabra elegida tiene esa cantidad de símbolos de celda distintos que aparecen al menos $C(n)$ veces cada uno, realizar la construcción con esos símbolos. Rellenar los puestos restantes con las mismas celdas en las dos palabras hasta obtener las frecuencias dadas. Las cuatro palabras están seleccionadas por invariancia bajo permutaciones. El rectángulo completo tiene una repetición en la diagonal, contradicción. Así, fuera de a lo sumo $n^2 C(n)$ posiciones cada palabra usa menos de $(1-\delta)n^2$ símbolos. El número de formas de seleccionar y rellenar las excepciones crece polinómicamente en t para n fijo. Esto da (1).
