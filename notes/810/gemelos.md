# Toda coloración perfecta de orden 2d se levanta desde un cuadrado latino con signos

29 de diciembre de 2026 UTC. Resultado sobre [la variante perfecta](perfectas.md) de [Erdős 810](fuentes.md). La observación sobre la paridad del número de componentes del §1 procede de la [revisión 25](../review-810-25.md).

## Enunciado

Sea A la matriz de incidencia de un grafo bipartito d-regular con $2d$ vértices por lado. Suponer que hay d colores, sin repeticiones incidentes, y que cada ciclo de cuatro tiene cuatro colores distintos.

**Teorema.** Las filas se dividen en parejas de filas complementarias y lo mismo ocurre para las columnas. Todo bloque de dos filas y dos columnas dado por estas parejas contiene un único emparejamiento de tamaño dos y sus dos aristas tienen el mismo color. Por tanto los colores en los bloques forman un cuadrado latino de orden d y el sistema es del tipo de [ocho, §2](ocho.md#2-por-qué-no-basta-aumentar-el-número-de-bits), sin presuponer la hipótesis de involuciones de aquella proposición.

La equivalencia con signos se completa en el §5. En particular para $d>2$ se necesita $4\mid d$. Esto mejora a $f(d)\ge2d+1$ la [cota general](perfectas.md) cuando $d>2$ es congruente con dos módulo cuatro.

## 1. Huecos y componentes

El caso $d=1$ es inmediato. Si d es impar y mayor que uno, el orden $2d$ es imposible. En dos filas con l columnas comunes aparecen $2l$ colores distintos en esas columnas. Por tanto $l\le(d-1)/2$. Sobre las demás filas, para una fila dada los l suman $d(d-1)$, mayor que $(2d-1)(d-1)/2$. Queda el caso de d par.

Para cada color c sea $\phi_c:X\to Y$ su biyección de filas a columnas y sea $P_c$ su matriz con uno en $(x,\phi_c(x))$. Escribir $H=2A-J$ con J de unos. Al identificar las columnas con las filas por el color c obtenemos
$$
                       B_c=H P_c^\top .
$$
La diagonal es de unos. Fuera de ella cada fila y columna tiene $d-1$ unos y en posiciones opuestas no puede haber dos unos. En cada índice queda exactamente un vecino donde ambos signos son negativos. Llamar $F_c$ a la matriz de este emparejamiento de huecos en X, y $G_c=P_c^\top F_c P_c$ al correspondiente en Y. Entonces
$$
 B_c+B_c^\top=2(I-F_c),\qquad
      HH^\top=2\sum_c(I-F_c),\qquad
      H^\top H=2\sum_c(I-G_c).                                         \tag{1}
$$
La segunda identidad sale al sumar la primera por $\sum P_c=A=(H+J)/2$ y $H J=0$. La tercera es la versión transpuesta.

La multiplicidad de cada pareja de filas en la unión de los $F_c$ es par. En efecto para l vecinos comunes hay exactamente $2l$ colores que dan un uno en una de las dos posiciones cruzadas, quedando $d-2l$ huecos. Lo mismo ocurre para los $G_c$.

Escribir $\mathcal X$ y $\mathcal Y$ para las componentes conexas de estas dos uniones. Por (1), los núcleos de $H^\top$ y H son respectivamente los vectores constantes sobre cada parte de $\mathcal X$ y de $\mathcal Y$. El número de partes es el mismo. Además para $B=B_c$ los núcleos de $B^\top$ y B son iguales. En efecto un vector v de cualquiera de ellos tiene
$$
             0=v^\top Bv=v^\top(I-F_c)v,
$$
luego $F_c v=v$ y por la primera identidad también está en el otro núcleo.

**Paridad.** El núcleo de $K=(B-B^\top)/2$ es ese mismo espacio. Basta la inclusión desde el núcleo de K. Si $Kv=0$, entonces $B^\top v=(I-F_c)v$ y
$$
 2\sum_j v^\top(I-F_j)v=\|B^\top v\|^2
              =\|(I-F_c)v\|^2=2v^\top(I-F_c)v .
$$
Cada término es no negativo. Así v se mantiene constante en las parejas de todos los $F_j$ con $j\ne c$. Como toda pareja de $F_c$ se repite, $F_cv=v$, y $B^\top v=0$. La paridad del rango de una matriz antisimétrica en dimensión par implica que el número de partes es par. Hay al menos dos, pues el vector constante está en el núcleo.

## 2. Inducción y normalidad

Proceder por inducción fuerte en d. Por la igualdad de núcleos de $B_c$ y $B_c^\top$, cada $\phi_c$ envía las partes de $\mathcal X$ biyectivamente a las de $\mathcal Y$. Las clases de una partición se recuperan de su espacio de vectores constantes en las clases por igualdad de las evaluaciones. Cada fila tiene exactamente la mitad de sus unos posibles en cada parte de $\mathcal Y$, porque H mata su indicador. Y análogamente por columnas. Hay así una arista entre cada par de partes opuestas. Por el color de esa arista, ambas partes tienen el mismo tamaño. Escribir b para el tamaño común, par, y r para el número de partes por lado, con $br=2d$ y r par.

Cada bloque $X_i\times Y_j$ de estas particiones se colorea con exactamente $b/2$ colores, todos emparejamientos perfectos del bloque, pues cada color presente envía todo $X_i$ a $Y_j$. Como $b/2<d$, la hipótesis inductiva se aplica a todos los bloques, incluido el caso $b=2$. Si $H_{ij}$ es su matriz de signos, por la conclusión inductiva todas las parejas de huecos en el bloque son las mismas para los $b/2$ colores. En efecto dos filas complementarias no tienen vecino común, de modo que deben ser pareja de hueco en cada color. Escribir $D_{ij}$ y $E_{ij}$ para los emparejamientos complementarios de filas y columnas del bloque. La versión local de (1) da
$$
          H_{ij}H_{ij}^\top=b(I-D_{ij}),\qquad
          H_{ij}^\top H_{ij}=b(I-E_{ij}).                              \tag{2}
$$
En particular dentro de un bloque no hay filas iguales ni columnas iguales.

Para cada c, la matriz B que resulta de identificar columnas por c es normal. Para verlo, ordenar los bloques de manera que c esté en los bloques diagonales. Tanto $BB^\top$ como $B^\top B$ son diagonales por bloques por (1) y la correspondencia de partes. Con $B=I-F_c+K$ como antes,
$$
                BB^\top-B^\top B=2(F_cK-KF_c).                         \tag{3}
$$
La matriz $F_c$ es diagonal por bloques. En el bloque diagonal i, la diferencia de la derecha en (3) sólo depende de $F_c$ y K en ese mismo bloque. Es cero porque el bloque diagonal de B es normal por (2), ya que c identifica las parejas de huecos de los dos lados dentro de ese bloque. Así (3) es cero en todas partes.

De (3) se sigue $F_c B=B F_c$, o equivalentemente
$$
                              F_c H=H G_c .                            \tag{4}
$$

## 3. Un mismo grupo de traslaciones en todas las partes

Tanto $F_c$ como $G_c$ preservan cada parte de su lado. Al restringir (4) a un bloque y tomar productos con la transpuesta, la restricción de $F_c$ a $X_i$ conmuta con $H_{ij} H_{ij}^\top$, luego con $D_{ij}$ para **todo** j. Como cada $F_a$ se restringe a uno de esos $D_{ij}$, todas las $F_c$ conmutan. Análogamente conmutan las $G_c$.

El grupo W generado por las parejas $(F_c,G_c)$ es abeliano de exponente dos. Actúa transitivamente en cada parte por la definición de componentes. La acción en cada parte es fiel. En efecto, si una pareja $(F,G)$ del grupo es trivial en $X_i$, entonces $FH=HG$ por (4), y cada $H_{ij}$ se conserva por la permutación de columnas correspondiente a G. No tiene columnas repetidas por (2), de modo que G es trivial en todas las partes. Por el mismo razonamiento F lo es también. El caso de una parte de columnas es simétrico. Una acción abeliana transitiva y fiel es regular porque el estabilizador de un punto fija todos los demás.

Así $b=|W|=2^k$ y podemos identificar cada parte, eligiendo un origen independiente, con el mismo espacio vectorial $W=\mathbb F_2^k$. Los elementos de W actúan sumando el mismo vector en cada parte de filas y de columnas. La invariancia (4) implica que en estas coordenadas
$$
                        H_{ij}(x,y)=h_{ij}(x+y)                          \tag{5}
$$
para una función de signos sin períodos no nulos por (2). El emparejamiento $D_{ij}$ es la traslación por un vector no nulo $a_{ij}$, pues es la restricción de algún $F_c$. El mismo vector da $E_{ij}$ porque ese c en el bloque identifica las dos parejas de huecos y el generador correspondiente actúa por la misma traslación a ambos lados. Para cada i los vectores $a_{ij}$ con j variable generan W por conectividad.

## 4. Reducción del tamaño b

Si $r=2$, los dos generadores de una fila de bloques dan $k\le2$. El caso $k=2$ es imposible en (5), pues en un grupo binario de orden cuatro toda función de signos con dos unos tiene un período no nulo, la suma de los dos puntos con valor uno.

Supongamos $r\ge3$. Fijar un color c y volver a numerar las partes de columnas de modo que c ocupe los bloques diagonales, sin cambiar las coordenadas internas. Denotar por $f_i:W\to W$ la biyección de este color de la parte i a la parte i. Los bloques de B se escriben
$$
              B_{iu}(x,y)=h_{iu}(x+f_u(y)).
$$
Para $i\ne u$ se tiene $B_{iu}=-B_{ui}^\top$, pues todos los huecos de c están en bloques diagonales. Para $i=u$ se tiene la normalidad local probada antes. Por tanto para **todo** u,
$$
                      B_{iu} B_{iu}^\top=B_{ui}^\top B_{ui}.
$$
Por (2) esta igualdad implica
$$
              f_i(x+a_{iu})=f_i(x)+a_{ui}\quad\text{para todo }x .
$$
Al generar los $a_{iu}$ todo W resulta $f_i(x)=L_i x+t_i$ con $L_i$ lineal invertible. En detalle, componer las traslaciones muestra que el incremento por cualquier vector no depende de x, luego esos incrementos definen una aplicación aditiva que es biyectiva por la inyectividad de $f_i$.

Para $i\ne u$ la antisimetría entre los dos bloques se escribe
$$
       h_{iu}(x+L_u y+t_u)=-h_{ui}(y+L_i x+t_i).
$$
Sumando v a y y $L_u v$ a x se conserva la izquierda. La derecha no tiene períodos no nulos, así $L_i L_u=I$. Al haber al menos tres partes, todos los $L_i$ son iguales a una sola L y $L^2=I$.

Si $Lv=v$ y $v\ne0$, para x y $x+v$ en una misma parte las dos entradas cruzadas en $B_{ii}$ son iguales por (5), ya que
$$
                x+f_i(x+v)=x+v+f_i(x).
$$
Ambas han de ser negativas, así que $v=a_{ii}$ por unicidad del hueco. Por ello $\dim\ker(I+L)\le1$. Como $(I+L)^2=0$ en característica dos, la imagen está en el núcleo y $k\le2$. El caso de orden cuatro ya se excluyó usando (5). Sólo queda $b=2$.

Con partes de tamaño dos, cada bloque lleva un único color y obliga a que las dos filas de cada parte sean complementarias en todas las columnas. Lo mismo vale en el lado opuesto. Esto termina la inducción.

## 5. El cuadrado con signos

A cada bloque asignar signo positivo si el emparejamiento conserva el bit interno y negativo si lo intercambia. Para cada color c, sea $U_c$ la matriz de permutación con signos de orden d que retiene solamente los bloques de ese color. Sea $S=\sum_c U_c$. Los colores de bloques son un cuadrado latino. Para dos filas de bloques distintas, tomar en ellas las celdas del mismo color c. La condición de que no se puedan completar las dos cruzadas para ninguna elección de los bits de salida en las filas equivale a que el producto de los cuatro signos de bloque sea negativo. En efecto las dos condiciones para la suma binaria de los bits discrepan exactamente en tal caso. El argumento cubre también cruzadas cuyos colores son distintos entre sí. En un mismo bloque no hay posibilidad de repetir el color en un rectángulo lleno. Así la condición exacta es
$$
                 S U_c^\top+U_c S^\top=2I\quad\text{para todo c}.       \tag{6}
$$
Recíprocamente tal cuadrado y tales signos construyen la coloración B por el levantamiento descrito. Al sumar (6) resulta $S S^\top=dI$, es decir S es una matriz de Hadamard. Para $d>2$ sus tres primeras filas obligan a $4\mid d$. Normalizando la primera a unos, la segunda divide las columnas en dos mitades iguales y la tercera ha de estar equilibrada en cada mitad.

Esto no clasifica todos los cuadrados latinos con (6). En particular no se supone que las permutaciones de bloques de dos colores distintos tengan cociente de orden dos.
