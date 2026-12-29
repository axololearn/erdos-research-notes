# Familias definidas por un sistema de ecuaciones de paridad

29 de diciembre de 2026 UTC. Resultado parcial sobre [Erdős 644](https://erdosproblemaday.com/problem/644). La [obstrucción para una condición suficiente](https://erdosproblems.ai/wiki/research/erdos_644/coding_refinement) y la [cota por distancias prohibidas](https://erdosproblems.ai/wiki/research/erdos_644/forbidden_distances) son antecedentes. Aquí se construyen las siete filas simultáneamente. La hipótesis adicional es que se incluyen **todas** las soluciones de peso k de las ecuaciones. El número de ecuaciones, sus dependencias y sus soportes son arbitrarios.

**Teorema.** Sea V un conjunto de n puntos, cada uno con un vector $x_v$ en un espacio vectorial binario, y sea s otro vector. Escribir $x(A)=\sum_{v\in A}x_v$. Si
$$
 k\ge 2000,\qquad n\le (7/4+1/44)k,\qquad
 H=\{A\subseteq V: |A|=k,\ x(A)=s\},
$$
y cualesquiera siete miembros distintos de H admiten una transversal de tamaño a lo sumo dos, entonces
$$
 \tau(H)\le \left\lceil(3k+3)/4\right\rceil .
$$
No se ha supuesto que cada ecuación involucre muchos puntos. No se obtiene aquí una cota para familias arbitrarias del mismo tamaño de suelo.

## Intercambios que preservan el número de puntos

Usar columnas aumentadas $y_v=(1,x_v)$ y también $y(A)=\sum_{v\in A}y_v$. Para un conjunto no vacío U, si el rango de sus columnas aumentadas es $d+1$, el espacio de las diferencias $x_v+x_u$ en U tiene dimensión d. Equivale al subespacio de primera coordenada cero en el espacio generado por las columnas aumentadas de U, al omitir esa coordenada.

**Lema.** Si $|U|\ge 2d+1$, hay d parejas disjuntas en U cuyas diferencias son independientes. Por tanto, para $d\le a\le |U|-d$, las sumas $y(A)$ de los a-subconjuntos de U recorren el espacio generado por las columnas aumentadas de U, con la restricción de que la primera coordenada sea $a\bmod 2$.

Elegir d parejas maximizando el rango de sus diferencias. Si son dependientes, tomar una dependencia no vacía, con índices I, y escribir L para el espacio ya generado. Hay un punto libre. Reemplazar un extremo de una pareja de I por cualquier punto libre conserva entre las demás parejas un sistema que genera L. Por maximalidad los extremos de I y todos los puntos libres tienen sus vectores x en una misma clase módulo L. Para una pareja de I y otra fuera de I, intercambiar un extremo de cada una. La suma de sus dos diferencias no cambia. Si el incremento común de las diferencias estuviese fuera de L, la suma de las nuevas diferencias de I sería ese incremento. El nuevo espacio contendría por tanto el incremento y todas las diferencias antiguas, lo que elevaría el rango. Así los extremos de las parejas restantes están también en la misma clase, en contradicción con $\dim L<d$. Para la segunda afirmación, tomar un extremo de cada pareja y otros $a-d$ puntos libres. Los intercambios permiten sumar cualquier combinación de la base de diferencias. Esto incluye el caso $d=0$.

## El rango que permite la cobertura

Poner $t=\lceil(3k+3)/4\rceil$ y suponer $\tau(H)>t$. Hay al menos siete filas porque una transversal puede tomar un punto de cada fila. Cada conjunto de $w=n-t$ puntos contiene una fila. En particular
$$
 w=k+j,\qquad 0\le j\le k/44.
$$
Sea $r+1$ el rango de las columnas aumentadas en V. Se tiene
$$
 r<0.18k. \tag{1}
$$
En efecto, proyectar linealmente las x de modo que el espacio de diferencias tenga dimensión $r'=\min(r,\lfloor 3k/4\rfloor)$. El lema se aplica con $a=w$, pues $w,n-w\ge r'$ y $n\ge 2r'+1$. Las sumas proyectadas de los w-subconjuntos recorren $2^{r'}$ valores. Cada uno es la suma proyectada de s y la de los j puntos borrados para llegar a una fila. Si $j=0$ se sigue $r'=0$. En otro caso,
$$
 2^{r'}\le\binom nj\le(en/j)^j\le 234^{k/44}<2^{0.18k}.
$$
En la penúltima desigualdad se usa que $(en/u)^u$ crece para $0<u\le n$, la cota de n y $e<3$. La última se comprueba por $234^{25}<2^{198}$. Esto da (1).

## Aislar las restricciones concentradas

Escoger $O\subseteq V$ que maximice $|O|-4\operatorname{rk}(O)$ con el rango de las columnas aumentadas. Es no vacío por (1). Escribir $J=V\setminus O$, $b=|J|$ y $\operatorname{rk}(O)=d+1$. Comparar con V da
$$
 b\le4(r-d).
$$
Comparar con cualquier $X\subseteq O$ da $|O\setminus X|\ge4(\operatorname{rk}(O)-\operatorname{rk}(X))$. Por el [teorema de unión de matroides](https://kostochk.web.illinois.edu/math583/matroids3.pdf#page=8), O contiene cuatro bases disjuntas de sus columnas aumentadas. En efecto, la fórmula de rango de la unión para cuatro copias da el mínimo de $4\operatorname{rk}(X)+|O\setminus X|$, que vale $4(d+1)$.

Sea P el espacio generado por las columnas de O y $S=(k\bmod 2,s)$. Como $b\le4r<0.744k<t$, hay una fila disjunta de J, luego $S\in P$. Tomar un subconjunto I de J de tamaño máximo con $y(I)\in P$. Escribir $i=|I|$, $T=J\setminus I$, $h=|T|=b-i$. Ningún subconjunto no vacío de T suma en P, pues podría añadirse a I. Por ello cualquier fila contenida en $O\cup T$ evita T.

Las imágenes de las columnas de J en el cociente por P tienen rango $r-d$. Elegir $r-d$ de ellas independientes. Se puede completar este conjunto de puntos con puntos de O hasta tamaño w, ya que $|O|=n-b\ge w$. Toda fila contenida en dicha selección evita los $r-d$ puntos. Al haber sólo j borrados resulta $r-d\le j$. La misma prueba usando T en su lugar da $h\le j$ (se tiene $h\le b<w$). En particular
$$
 b\le4j,\quad h\le j,\quad b+4d\le 4r. \tag{2}
$$

## Dos selecciones y cuatro bases

Reservar tres de las cuatro bases disjuntas en O. Poner $u=w-h$, elegir q como el menor par al menos u y $q'$ como el menor múltiplo de cuatro al menos u. Se tiene
$$
 2q+q'=4\lceil 3u/4\rceil
$$
cuando $u$ es congruente con 0, 2 o 3 módulo cuatro. Cuando $u$ es congruente con 1 esta cantidad es $3u+5$. Fuera de las tres bases reservadas queda en O un conjunto U de rango $d+1$ con
$$
 |U|-q'\ge t-b-3d-6\ge d+j+1 .
$$
La última desigualdad se sigue de (1), (2), $j\le k/44$ y $k\ge2000$. Como $q'\ge k>d$, el lema permite elegir $W'\subseteq U$ de tamaño $q'$ con $y(W')=0$. En $W'\cup T$, de tamaño al menos w, hay una fila que evita T. Denotar los puntos de $W'$ fuera de esa fila por $D'$. Así
$$
 |D'|=q'-k,\qquad y(D')=S.
$$
Ahora $|U\setminus D'|-q=|U|-q'-(q-k)\ge d$ pues $q-k\le j+1$. El espacio de diferencias de este nuevo conjunto tiene dimensión a lo sumo d. Como q es par, el lema vuelve a dar $W\subseteq U\setminus D'$ de tamaño q con $y(W)=0$, incluso si el rango ha disminuido. De una fila en $W\cup T$ se obtienen análogamente los puntos borrados D con
$$
 |D|=q-k,\qquad y(D)=S,\qquad D\cap D'=\varnothing.
$$

## Construcción de siete filas

Indexar las filas por los vectores no nulos a de $\mathbb F_2^3$. A cada punto de O se asignará una etiqueta $c\in\mathbb F_2^3$. Escribir $B_a$ para los puntos de O con $a\cdot c=1$. Fijar una base $a_1,a_2,a_4$, poner $a_3=a_1+a_2$ y llamar L al conjunto de los tres primeros índices $a_1,a_2,a_3$. Escribir $c_0$ para el único vector no nulo ortogonal a L. Se piden los siguientes tamaños $m_a$ y sumas $Y_a$ para $B_a$.

| Índices | $m_a$ | $Y_a$ |
|---|---|---|
| $a_1,a_2$ | $q$ | $0$ |
| $a_3$ | $q'$ | $0$ |
| $a\notin L$ | $k-i$ | $S+y(I)$ |

Las sumas prescritas dependen linealmente de a, pues las tres primeras son cero y las cuatro últimas son iguales. Todas están en P y su primera coordenada es la paridad del tamaño correspondiente.

Para cada etiqueta no nula c usar
$$
 \lambda_c=\frac14\left(\sum_{a\cdot c=1}m_a-\sum_{a\ne0,\ a\cdot c=0}m_a\right)
$$
puntos. La ecuación $\sum_{c:a\cdot c=1}\lambda_c=m_a$ se comprueba contando las cuatro etiquetas que dan uno en una fila y las dos que dan uno simultáneamente en dos filas distintas. La etiqueta $c_0$ tiene multiplicidad $k-i-(2q+q')/4$. Las otras seis tienen multiplicidad $(2q-q')/4$ o $q'/4$, según si dentro de L dan uno en las dos primeras filas o en otra pareja. Son enteras por la elección de $q'$. La primera es al menos $k/4-4j-(3j+5)/4>0$, las demás al menos $(k-3)/4$. Se permite la etiqueta cero en los puntos sobrantes, pues
$$
 4\sum_{c\ne0}\lambda_c=4(k-i)+2q+q'\le 4(n-b).
$$
En efecto, $4(n-b)-4(k-i)-3u=4t-3k+j-h\ge3$. Esta holgura es congruente con $-3u$ módulo cuatro. Si $u\equiv1\pmod4$, es por ello al menos cinco. En todos los casos cubre el incremento $2q+q'-3u$.

Asignar a D una etiqueta que dé uno en $a_1,a_2$ y a $D'$ una que dé uno en $a_1,a_3$. Son distintas y difieren de $c_0$. Entre las seis etiquetas distintas de cero y de $c_0$ formar tres parejas cuyas diferencias sean independientes. Por ejemplo, en coordenadas en que $c_0=111$, tomar $(010,110),(001,011),(100,101)$. Para cada pareja de etiquetas, formar un grupo disjunto de $2d+1$ puntos de O ampliando una de las bases reservadas sin usar $D\cup D'$. Hay espacio porque $b\le4j$, $|D|+|D'|\le2j+4$, $6d+3<1.08k+3$ y $n\ge7k/4$. El lema produce d parejas de puntos en cada grupo con diferencias que generan el subespacio de P de primera coordenada cero. Usar en cada pareja de puntos las dos etiquetas de su grupo. Esto gasta d unidades de cada una de las seis etiquetas, compatible con lo ya prescrito, ya que $(k-3)/4\ge d+j+3$. Completar los recuentos de cualquier modo.

Al intercambiar las dos etiquetas de una pareja de puntos $u,v$ con etiquetas $c,c'$, la suma $y(B_a)$ cambia en
$$
 (a\cdot(c+c'))(y_u+y_v).
$$
El error $a\mapsto Y_a+y(B_a)$ es lineal a valores en el subespacio de P de primera coordenada cero. Las tres diferencias de etiquetas dan una base de formas lineales en a. Los intercambios independientes en los tres grupos permiten por tanto anular todos los errores.

Por fin, de $B_{a_1},B_{a_2}$ borrar D, de $B_{a_3}$ borrar $D'$ y a las otras cuatro filas añadir I. Por la tabla y las dos selecciones, las siete filas tienen tamaño k y suma aumentada S, luego pertenecen a H. Dar a I la etiqueta $c_0$ y a T la etiqueta cero. Cada punto pertenece sólo a filas en que su etiqueta da producto uno. Para dos puntos cualesquiera existe un vector no nulo ortogonal a sus dos etiquetas, luego su fila no es cortada. Esto contradice la propiedad de siete, incluso si alguna fila se repite, por ampliación a siete miembros distintos. Queda demostrado el teorema.

