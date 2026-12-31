# Mover cubiertas mínimas para empaquetar sus filas privadas

31 de diciembre UTC. [Antecedentes](frontera3.md). Sea una familia finita de k-conjuntos, $k=r+1\ge3$. Las caras de una fila son sus r-subconjuntos. Escribimos $\tau$ para el mínimo número de caras que cubren todas las filas y $\nu$ para el máximo número de filas sin caras compartidas.

Los valores óptimos para todos los rangos se obtienen en §§5–6. Una prueba alternativa más corta pasa de §1 directamente a la clasificación de pares de §6 y a §7. En §8 se aplica al complemento en el problema de Erdős y Sauer.

## 1. Elección aleatoria de la cubierta

En una cubierta mínima C, una fila privada de $e\in C$ es una fila que tiene a e como única cara en C. Llamar singular a la cara de C con exactamente una fila privada, y doble a la que tiene dos. Sean $S,D$ las cantidades de caras singulares y dobles. Toda cara de C tiene alguna fila privada. En una singular se puede cambiar esa cara por cualquier otra de su fila privada. Esta última conserva el carácter privado, ahora para la nueva cara. La operación es reversible.

Tomar una **componente cualquiera** del grafo de las cubiertas mínimas bajo esos cambios, y dar igual probabilidad a sus vértices. También se puede tomar la distribución uniforme sobre todas las cubiertas mínimas. Escribir s y d para las medias de S y D. Sean Q el grafo en las singulares de una cubierta, con arista entre dos cuyas filas privadas comparten una cara, y E su número de aristas. Probaremos
$$
                   (r-1)\mathbb E E\le \min(2,r-1)d.             \tag{1}
$$

En consecuencia, poniendo $c=\min(1,2/(r-1))$, para cada entero $j\ge1$ se tiene
$$
                      \nu\ge \frac{2js-2cd}{j(j+1)}.               \tag{2}
$$
Sirve incluso como cota inferior para la media del máximo empaquetamiento formado por filas privadas de singulares. En particular $r(s-cd)\ge\tau$ basta para la desigualdad de cubiertas del 719 y, si $r=2$, para la de Tuza en la familia considerada.

## 2. Dos filas que chocan

Si las singulares e y b tienen filas privadas U y V con una cara común h, hay una fila W cuyas únicas caras de C son e y b. Si no, retirar ambas y pagar h sería más barato. Es una fila única. Como cada par de U,V,W comparte una cara distinta, se escriben, con $|R|=r-1$,
$$
          U=Rux,\qquad V=Rvx,\qquad W=Ruv,\qquad
          e=Ru,\quad b=Rv,\quad h=Rx.
$$
En efecto tomar $U=h+u$, $V=h+v$. Las caras e y b se obtienen quitando a U y V respectivamente un elemento de h. Para ser caras de una misma fila deben quitar el mismo x. Esto muestra también que en cada componente no trivial de Q todas las privadas se forman añadiendo a la singular el mismo punto x.

Fijar el orden $(e,b)$ de la arista. Para cada $a\in R$ cambiar e por $f=U-a$. En la cubierta nueva C' la cara b es doble. Sigue teniendo V, pues f contiene u. Gana W, pues f contiene x. No puede ganar otra privada porque sólo W contiene a la vez e y b.

## 3. Cuántos cambios llegan a la misma cubierta

Fijar C' y una doble b. Sean V y W sus dos privadas, de momento en un orden fijo, y escribir $V=b+x$, $W=b+u$. Cada cambio anterior que llegue con estos datos determina $v\in b$ y obliga a que
$$
                     U_v=(b-v)ux
$$
sea la fila privada de una singular f en C'. La cara f se recupera como la única de C' en $U_v$. El punto a es el que falta en f dentro de $U_v$. Se recuperan también $R=b-v$, e y la cubierta anterior. Por tanto a cada v corresponde a lo sumo una llegada.

Para dos valores distintos de v las filas $U_v$ chocan, y sus caras singulares son distintas ya que sólo tienen una privada cada una. Por §2 todas las llegadas requieren el mismo punto a, con $a\in b-v$. Por tanto hay a lo sumo $r-1$ opciones para v. Y no puede haber tres, pues la fila $(b-a)ux$ exigida por §2 para cada pareja tendría tres caras de C' en vez de exactamente dos.

Contando los dos órdenes de V y W, a cada cubierta llegan a lo sumo $2\min(2,r-1)D$ registros y salen $2(r-1)E$. La suma de entradas y salidas coincide aun dentro de una componente. Así se obtiene (1).

## 4. Extracción

En una permutación uniforme de las singulares tomar cada vértice que preceda a todos sus vecinos en Q. Resultan privadas sin choque y el vértice de grado h se toma con probabilidad $1/(h+1)$. Para enteros $h\ge0$, $j\ge1$,
$$
         \frac1{h+1}\ \ge\ \frac{2j-h}{j(j+1)}
$$
porque $(h-j)(h-j+1)\ge0$. Sumar y promediar da (2).

Si k es par, (1) es exacta sobre todos los k-conjuntos de un universo de $k+1$ puntos. La familia tiene $k+1$ filas y cada cara cubre exactamente dos de ellas, pudiéndose elegir cualquier pareja. La cubierta mínima es una cubierta por aristas de un completo impar, con un único vértice de grado dos y los demás de grado uno. Se tiene $S=2$, $D=(k-2)/2$, $E=1$ y $\nu=1$.

Hay casos sin singulares, incluso entre las familias con razón alta entre cubierta y empaquetamiento. Para r igual a dos los [ejemplos del 167](../167/privadas.md) impiden que baste siempre con empaquetar privadas de una cubierta mínima.

## 5. Un emparejamiento adicional para r par

Para todo $r\ge2$ se tiene en realidad
$$
                        \lfloor r/2\rfloor\,\mathbb E E\le d.        \tag{3}
$$
Por tanto en (2) podemos sustituir c por $1/\lfloor r/2\rfloor$. Y si en cada conjunto de $k+1$ puntos hay a lo sumo cuatro filas, se puede usar $c=1/(r-1)$.

Un registro del §2 es repetido si al llegar hay dos posibilidades para el índice del §3 con el orden fijado. Contar los registros repetidos con peso medio y los otros con peso uno. En cada cubierta C' llegan por tanto registros de peso total a lo sumo $2D$. Para una arista ordenada $(e,b)$ de la cubierta inicial C, veremos que entre las opciones $a\in R$ que dan registros repetidos hay a lo sumo $2\lfloor |R|/2\rfloor$. El peso que sale por esa arista ordenada es entonces al menos
$$
                  |R|-\lfloor |R|/2\rfloor=\lfloor r/2\rfloor .
$$
Sumar da (3).

En efecto, sea $Z=Ruvx$. Escribir $Z_i=Z-i$ y $Z_{ij}=Z-\{i,j\}$. El cambio por a retira $Z_{vx}$ y agrega $Z_{va}$. Las dos privadas de b son $Z_u,Z_x$ en C'. Si hay otra llegada con índice w en lugar de v, la fila $Z_w$ es privada de $Z_{wa}$ en C', con $w\in R-a$. Es el mismo a por §3. Además $Z_a$ es la fila que tiene exactamente las caras $Z_{va}$ y $Z_{wa}$ de C', por §2. Así aparecen al menos cinco filas en Z, con omisiones $u,x,v,w,a$. Esto ya prueba la mejora bajo la hipótesis de cuatro filas como máximo.

En la cubierta original C, las filas $Z_w$ y $Z_a$ son ambas privadas de $Z_{wa}$. En efecto, para volver a C se retira $Z_{va}$, que tocaba $Z_a$ pero no $Z_w$, y se repone $Z_{vx}$, ajena a ambas. Por ello todas las parejas $\{a,w\}$ así producidas con el mismo $(e,b)$ forman, al descartar repeticiones, un emparejamiento en R. Si un índice apareciese con dos socios distintos se darían dos dueños privados a su fila en la cubierta inicial. Queda probado el límite anunciado.

## 6. Constante óptima por conjunto de soporte

Para $|Z|=r+2$ sea $l$ el número de filas de la familia contenidas en Z. Contar en $E_Z$ sólo los choques de singulares cuyas privadas tienen unión Z, y en $D_Z$ sólo las dobles cuyas privadas tienen unión Z. Para $l<3$ se tiene $E_Z=0$. Lo mismo si $l=4=r+2$. En todos los demás casos
$$
          (r-1-h)\,\mathbb E E_Z\le\mathbb E D_Z,              \tag{4}
$$
donde
$$
 h=\lfloor(l-3)/2\rfloor -
    1_{\{l=r+2\ \text{y}\ l\ \text{par}\}}.
$$
En efecto el conteo del §5 conserva Z tanto a la salida como a la entrada. Las parejas del emparejamiento usan dos filas nuevas cada una, disjuntas como índices de las tres iniciales. Si l es par y están todas las filas posibles, no pueden dejar sólo un índice t sin usar. Para cubrir $Z_t$ se necesitaría una cara $Z_{ti}$ en C. Ninguna de las otras filas $Z_i$ la admite pues o bien es privada con dueño prefijado o bien tiene exactamente dos dueños prefijados. Esto da los casos y el factor indicados.

En particular si la familia consiste en **todos los símplices** de un r-grafo, resulta
$$
                    \big(\lfloor r/2\rfloor+1_{\{r\ \text{par}\}}\big)\,\mathbb E E\le d.    \tag{5}
$$
La ganancia frente a (3) se da en r par. En efecto con una sola fila ausente falta alguna cara de ella y faltaría también la otra fila que usa esa cara dentro de Z. Así el caso $l=r+1$ queda descartado. Las uniones Z son únicas para cada choque y cada doble, luego basta sumar (4).

Para los triángulos de una gráfica simple se tiene incluso $E=0$ en **cada** cubierta mínima, porque los únicos choques posibles darían $l=3$ o $l=4$ en un conjunto de cuatro vértices. Todas las privadas de aristas singulares forman un empaquetamiento. Por ejemplo, para probar Tuza en una gráfica con esta vía basta encontrar una cubierta mínima con la mitad o más de sus aristas singulares, sin ninguna hipótesis sobre las demás. Esto deja la limitación de [privadas](../167/privadas.md).

**Optimalidad de (4).** Sea $m=2h+3$. Se pueden dejar exactamente m filas de Z a cargo de la parte variable de la cubierta. Si $m=l$ no se hace nada. Si $m=l-1$, hay un índice s con $Z_s$ ausente. Para una de las filas presentes $Z_t$ forzar $Z_{st}$. Si $m=l-3$ tomar tres filas $Z_i,Z_j,Z_t$ y forzar las dos caras $Z_{ij},Z_{jt}$. En cada caso para forzar una cara agregar $r+5$ filas formadas con ella más un punto nuevo distinto por fila, fuera de Z. Sin pagarla se gastarían al menos $r+5$ caras, más que el coste de las forzadas más una cara por fila restante. Las forzadas tienen más de dos privadas, pues cualquier mínimo que las paga completa ya su presupuesto restante al tener que cubrir al menos m filas a razón de dos por cara y poder hacerlo con $h+2$ caras. Ninguna cara adicional que incluya un punto nuevo es útil para esas m filas.

Cada cara variable cubre una o dos de las m filas. Con el coste mínimo hay sólo dos patrones.

* Se elige una fila central, dos vecinas que se cubren por sus intersecciones con la central y un emparejamiento perfecto de las $m-3$ restantes. Hay $E_Z=1$, $D_Z=h$.
* Se cubre una sola fila por una cara hacia algún índice fuera de los m y se toma un emparejamiento perfecto de las $m-1$ restantes. Hay $E_Z=0$, $D_Z=h+1$.

La razón de cantidades del segundo al primero es
$$
     \frac{(r+2-m)(m-2)}{\binom{m-1}2}
                =\frac{r+2-m}{h+1}.
$$
En efecto se elige en ambos casos una fila distinguida y la cantidad de emparejamientos perfectos se multiplica por $m-2$ al aumentar de $m-3$ a $m-1$ vértices. Para la distribución uniforme sobre todos los mínimos la razón $\mathbb E D_Z/\mathbb E E_Z$ resulta $h+(r+2-m)=r-1-h$.

La construcción se realiza además por todos los símplices de un r-grafo siempre que $l\ne r+1$. Tomar las caras de las filas descritas. En Z toda fila omitida comparte una cara ausente con otra omitida. Las caras forzadas no cambian esto pues ya estaban presentes. Cualquier símplice que utilice un punto nuevo debe usarlo con la cara forzada correspondiente, como se ve reuniendo todas sus caras incidentes al punto. No hay dobles ni choques de singulares con unión distinta de Z. En particular $l=r+2$ prueba la exactitud de (5) para $r\ge3$.

## 7. Ley exacta al fijar las caras exteriores

Hay otra prueba de (4), que da la **igualdad condicional** y sólo usa el modelo de pares del §6. Elegir la cubierta con la misma ley que en §1. Fijar Z y condicionar en todas las caras de C que **no** están contenidas en Z, en un valor de probabilidad positiva.

Toda fila no contenida en Z admite a lo sumo una cara dentro de Z. Por ello las filas exteriores aún descubiertas fuerzan una lista fija de caras interiores. Sea m la cantidad de filas interiores que quedan al margen de esas caras forzadas. Para $m\ge3$ impar se tiene, con medias bajo el condicionamiento indicado,
$$
      \mathbb E D_Z=\big(r-1-(m-3)/2\big)\,\mathbb E E_Z.          \tag{6}
$$
Para m par se tiene $D_Z=m/2$, $E_Z=0$, y para $m=1$ ambas cantidades son cero.

En efecto, las caras forzadas tienen una privada exterior independientemente de las demás elecciones en Z. Luego nunca aportan a $D_Z$ ni a $E_Z$, pues en estas cuentas se requieren todas sus privadas dentro de Z. Las caras interiores no forzadas tampoco tendrán nunca privadas exteriores. Se trata por tanto de cubrir los m índices exactamente al coste mínimo de $\lceil m/2\rceil$ pares de índices en Z. Pagar más permitiría mejorar la cubierta y toda elección de esos pares que cubra los m índices es válida. Si m es par se obtiene un emparejamiento perfecto y si vale uno hay una sola elección por cubierta, de una cara singular. En los demás casos son los dos patrones del §6 con $h'=(m-3)/2$ en lugar de h.

Para admitir la restricción a una sola componente, contar los cambios de un patrón al otro dentro del condicionamiento. Desde el primero hay dos filas vecinas de la central. Se puede cambiar su cara destinada a la central por la que va a cualquier índice fuera de los m. Se obtienen $2(r+2-m)$ movimientos. Desde el segundo se puede cambiar la cara de la única fila que apunta al exterior de los m por la que va a cualquiera de las $m-1$ restantes. Las operaciones son inversas y son de las admitidas en §1, por ser singulares las caras retiradas. Así se conserva la razón indicada en §6. En el primer patrón se tienen un choque y $h'$ dobles, en el segundo ningún choque y $h'+1$ dobles. Se sigue (6). Finalmente $m\le l$ y si $l=r+2$ no puede valer $m=l-1$ porque cada cara forzada alcanza dos de las filas de Z. Esto prueba (4) de nuevo.

## 8. Aplicación a la función del 719

Para $r\ge3$ conservar los dos criterios de optimalidad de [huecos](huecos.md). Para **cada familia de símplices que alcanza ambos óptimos** se puede elegir un representante con
$$
        U\le\frac{I_+}{r}+\frac{D}{r\big(\lfloor r/2\rfloor+
                                1_{\{r\ \text{par}\}}\big)}.       \tag{7}
$$
Aquí U cuenta las ausencias de completador único, D las de dos e $I_+$ las caras distintas que ayudan a completar las de uno. Mejora el coeficiente de D de [huecos §5](huecos.md), con una elección del representante que no requiere minimizar U.

Sea G uno de esos óptimos. Para esta aplicación la familia que cubrimos es la de todos los k-conjuntos que **no son símplices de G**. Las caras ausentes forman una cubierta mínima C porque una cubierta más pequeña daría un r-grafo más grande sin aumentar el máximo empaquetamiento. Las privadas son las completaciones, por lo que $S=U$. Todo cambio del §1 es de los admitidos en [huecos §2](huecos.md), pues ninguna ayuda de una singular pertenece a un símplice de G. Conserva por tanto exactamente los símplices y los dos óptimos. Tomar la componente de C.

Todo Z que contribuya un choque tiene $l=r+2$. En efecto un símplice dentro de Z compartiría con la privada de una singular una de sus ayudas. Por tanto rige (5), aunque la familia de esta aplicación no se supuso inducida. De hecho también para cualquier Z con $D_Z>0$ deben estar las $r+2$ filas en la familia. Si hubiese un símplice en Z, al quitar sus caras se perderían simultáneamente las dos completaciones de la ausencia correspondiente, pues ambas comparten una cara con él. Reponer entonces esa ausencia contradice [huecos (1)](huecos.md).

Finalmente, si $s_e$ cuenta cuántas singulares tienen a la cara e como ayuda, entonces
$$
         rU-I_+=\sum_{e:s_e>0}(s_e-1)\le\sum_e\binom{s_e}2=E
$$
en cada estado. Promediando y usando (5) resulta (7) en media y por ello para algún representante. En ternas, por ejemplo, toda componente admite uno con $3U\le I_++D$. Las ausencias de tres o más completadores quedan fuera de este argumento.
