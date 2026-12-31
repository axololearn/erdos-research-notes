# Redondeo exacto por dos cambios de fila

31 de diciembre UTC. [Antecedentes](frontera2.md). En la familia r-uniforme de 616 suponer $\tau>t\ge1$. Poner
$$
 m=t+s=\min_{A,B}|A\cap B|,\qquad \Delta=r+2-3m-2t .
$$
Se puede suponer la familia finita tomando la subfamilia de [medida §2](medida.md) y calculando en ella los parámetros. Basta satisfacer el criterio en una subfamilia de transversal mayor que t.

Llamar próximos a dos miembros distintos con intersección de talla a lo sumo $m+\Delta$. Escribir
$$
          L_A=\bigcup_{B\text{ próximo a }A}(A\cap B).
$$

**Teorema.** Si para alguna pareja A,B con intersección m y cierto entero $c\ge0$ se cumple
$$
        2s\ge 17c+2,\qquad |L_C|\le 2t+s+c
         \quad(C\text{ próximo a }A\text{ o a }B),
        \tag{1}
$$
entonces $3r\ge16t$. La condición incluye a A y B. En particular basta la cota sobre el número de activos de cada fila, pero aquí pueden tener muchos más activos. Frente a [propagación §5](propagacion.md) se paga también por los próximos de B y se evita la pérdida del orden de $t/s$ en el margen. Esto permite llegar a valores de c del orden de s incluso si $s=o(t)$.

## 1. Regla de simultaneidad

Suponer $3r<16t$. Por [cadena §1](cadena.md), $s\ge1$, $\Delta\ge0$ y $s+\Delta<t/3$, luego $t>3s$ y $s\ge 2c+1$. Llamar buenas a las filas próximas a A o a B.

Sean C,D cualesquiera y H una fila que evita una t-parte S de $C\cap D$. Si $q=|C\cap D\cap H|\le t$, entonces H es próxima a C y D. En efecto, como en [propagación §1](propagacion.md), añadir tras las tres una fila que evite una t-parte de $C\cap H$ que contenga la intersección triple. La aportación de la cuarta al exceso es al menos $2m-|C\cap H|+t$. Resulta
$$
      |D\cap(C\cup H)|\le r+2-2m-t=2t+s+\Delta
$$
y $|D\cap H|\le m+\Delta$ al descontar S. La otra cota sale por simetría. Esta regla se aplica en particular si C,D son próximos pues $|C\cap D|<2t$.

Para toda C buena tenemos las siguientes propiedades por [propagación §2](propagacion.md), donde sólo se pide $c<s$ y que C tenga un próximo.

* $|L_C|=2t+s+e_C$ con $0\le e_C\le c$. Toda fila D cumple $|L_C\cap D|\ge m$.
* Para cualquier parte W de $L_C$ de talla $t+c$ se puede encontrar una t-parte S de W contenida en la intersección con un próximo de C. Por tanto cualquier H que evita S es próxima a C.

**Lema.** Si C es buena y $|L_C\cap D|\le 2t$, entonces
$$
     |(L_C\cap D)\setminus L_D|\le c,\qquad |L_C\cap L_D|\ge m-c. \tag{2}
$$
Más precisamente para cualquier W de $t+c$ puntos en $L_C\cap D$ se puede escoger S como arriba, de modo que toda H que la evite es simultáneamente próxima a C y D.

En efecto ya es próxima a C y por tanto $C\cap H\subseteq L_C$. Así $q\le |L_C\cap D|-t\le t$ y se aplica la regla del comienzo. Si hubiese $c+1$ puntos de $L_C\cap D$ no incluidos en $L_D$, elegir W sin ninguno de ellos, posible pues $m\ge t+2c+1$. Una respuesta H que evita S tampoco puede contenerlos por ser próxima a D, dejando menos de m puntos de $L_C$ disponibles para H. Esto prueba (2).

## 2. Una cota superior por la posición en la base

Poner $P=A\cap B$, $X=L_A\setminus P$, $Y=L_B\setminus P$, $K=P+X+Y$, donde + indica unión disjunta. Se tiene $X\cap B=Y\cap A=\varnothing$ y $|X|=t+e_A$, $|Y|=t+e_B$. Para C buena sean
$$
 p_C,x_C,y_C,z_C
$$
las tallas de $L_C$ en P,X,Y y fuera de K. Escribir $w_C=z_C-e_C$.

Afirmamos que
$$
                        \min(p_C,t)\le t+2c-w_C.                         \tag{3}
$$
Por simetría suponer C próxima a A. Entonces
$$
             m\le |A\cap C|=p_C+x_C,\qquad y_C\le t-w_C.
$$
Si $p_C<s+2c$, entonces $|B\cap L_C|\le p_C+t+c\le2t$, pues B omite X y $|L_C\setminus A|\le t+c$. Por (2) se tiene $p_C+y_C\ge m-c$, luego $w_C\le p_C-s+c<3c$. Esto da (3) por $t>3s$ y $s\ge2c+1$.

Si $p_C\ge s+2c$, elegir D que omita t puntos de P escogiendo tantos de C como sea posible. D es próxima a A y B, corta a P en a lo sumo s y sus dos intersecciones con X e Y tienen al menos t puntos cada una. De hecho
$$
      |L_D\cap K|\ge 2m-|D\cap P|\ge2t+s,\qquad z_D\le c.
$$
Además
$$
 |L_C\cap D|\le |L_C|-\min(t,p_C)\le2t.
$$
Ahora por (2)
$$
          m-c\le|L_C\cap L_D|\le(p_C-t)_++x_C+y_C+c.
$$
Al sustituir $p_C+x_C+y_C=2t+s-w_C$ resulta $\min(p_C,t)\le t+2c-w_C$. Para $p_C>t$ esto sólo informa $w_C\le2c$.

## 3. Dos pivotes

Sea $z=\max_{C\text{ buena}} z_C$. Veremos que $z\le5c$. En caso contrario elegir C que realice z y por simetría sea próxima a A.

Primero elegir E que evita t puntos en $A\cap C$. Es próxima a A y a C. Conserva todos los puntos de $L_C$ salvo los t pedidos y a lo sumo $e_C$ más, pues su cruce con C ocurre en $L_C\cap L_E$. Lo mismo para A. Así
$$
      z_E\ge z-e_C,\qquad p_E+x_E\le m+e_A,\qquad
      y_E\ge t+e_E-e_A-z .
$$
Como $w_E\ge z-2c>3c$, (3) da $p_E<t-c$. Luego $|L_E\cap B|\le p_E+t+c\le2t$ y por (2) tenemos $|L_E\cap L_B|\ge m-c\ge t+c$.

Segundo, tomar $t+c$ puntos en $L_E\cap L_B$ escogiendo tantos de Y como sea posible. Por el lema del §1 podemos escoger t de ellos y una respuesta F que los omite y es próxima a E y B. Los t quedan dentro de K y hay a lo sumo $\max(0,t+c-y_E)$ en P. Por la misma cuenta de conservación aplicada a E y B,
$$
\begin{aligned}
 z_F&\ge z-e_C-e_E,\\
 p_F&\ge m-e_B-\max(0,t+c-y_E)
        \ge m-e_B-c-e_A-z+e_E.
\end{aligned}
$$
Pero $w_F\ge z-e_C-e_E-e_F>2c$ fuerza por (3)
$$
      p_F\le t+2c-z+e_C+e_E+e_F.
$$
Se deduce $s\le 3c+e_A+e_B+e_C+e_F\le7c$, contra (1).

## 4. Todas las filas

Para G arbitraria, $|L_A\cap G|\ge m$. El §1 permite hallar una C próxima a A que omita t puntos de ese conjunto. Así
$$
         m\le|G\cap L_C|\le|G\cap K|-t+5c.
$$
Por tanto
$$
 3|G\cap K|-|K|\ge 3(2t+s-5c)-(3t+s+2c)
                   =3t+2s-17c\ge 3t+2 .
$$
Contradicción por el [teorema 2 de López](https://erdosproblemaday.com/submission/j52tcg), también [medida §1](medida.md). No se ha probado que exista alguna pareja que satisfaga (1).
