# Estabilidad del núcleo por diferencias simétricas

31 de diciembre UTC. [Referencias](frontera2.md). Un punto es activo si pertenece a dos filas distintas. Sea $t\to\infty$. Considerar familias finitas de conjuntos finitos de transversal mayor que t en que tres filas cualesquiera se cortan. Se permiten repeticiones al usar esta última hipótesis. Se aplica en el problema 616 por [cadena §1](cadena.md).

**Proposición.** Si el máximo número de puntos activos de una fila es $2t+o(t)$, hay un conjunto K de $3t$ puntos tal que cada fila contiene al menos $2t-o(t)$ puntos de K. Se puede tomar como K, salvo $o(t)$ puntos, la unión de las partes activas de tres filas, dos de ellas elegidas como en §1.

La conclusión es uniforme entre las filas. No da la traza exacta de [capa](capa.md), y la hipótesis sobre los activos es adicional. En particular no se ha probado que un contraejemplo al valor esperado tenga las tallas presupuestas.

## 1. Reglas en el límite

Borrar los puntos no activos. Las intersecciones de dos filas distintas son transversales de la familia original, así que tienen al menos $t+1$ puntos. Para cualquier fila original y cualesquiera t puntos activos de ella, alguna otra fila omite los t puntos. Por tanto quedan al menos $2t+1$ puntos en cada fila reducida.

Trabajamos por contradicción con una sucesión de familias. En lo que sigue se dividen todas las tallas por t y se trabaja módulo $o(1)$. Es decir, los conjuntos son sucesiones de conjuntos, dos de ellos son iguales si su diferencia simétrica tiene talla $o(t)$, y contención o disjunción admiten el mismo error. Una talla escrita como c significa $ct+o(t)$. Todas las reglas que siguen admiten restricciones a subsucesiones y los argumentos usarán sólo un número finito de elecciones sucesivas. Cuando se necesite, se pasa a una subsucesión para que existan límites de las tallas normalizadas de un número finito de conjuntos.

Cada fila tiene talla 2, cada par de filas intersección al menos 1. Si A es fila y $U\subset A$ tiene talla 1, podemos pedir una fila B con $A\cap B=U$. Basta excluir la parte complementaria dentro de A, ajustándola a t puntos por cambios de $o(t)$ posiciones, y usar la intersección mínima de talla al menos 1. Si $|A\cap B|=1$, también $A\triangle B$ es fila. En efecto excluir su intersección salvo $o(t)$ puntos, con lo que para alcanzar la intersección mínima con cada una se usan completas sus dos partes exclusivas de talla 1.

Así hay tres grupos disjuntos $P_1,P_2,P_3$ de talla 1 tales que las tres uniones de dos grupos son filas. Basta empezar con A, B del párrafo anterior y tomar sus tres regiones. Sea K la unión de los tres grupos. Elegir una fila C que maximiza la talla fuera de K y tomar límite z. Si $z=0$ se tiene la conclusión ajustando K a $3t$ puntos. En caso de violación uniforme se puede presuponer $z>0$ tomando una subsucesión. Las tres tallas $p_i=|C\cap P_i|$ suman $2-z$ y cada pareja suma al menos 1. En particular
$$
               z\le p_i\le1-z,\qquad z\le1/2 .
$$

## 2. Movimientos con parte exterior fija

Escribir $Z=C\setminus K$. Se puede cambiar C por otras filas que mantengan Z. Dada cualquier fila con esa parte exterior, elegir dos grupos $P_i,P_j$ y excluir una parte de talla 1 elegida dentro de la intersección de la fila con $P_i+P_j$, donde + denota unión disjunta. Así la fila nueva contiene:

* todos los puntos de la vieja salvo los excluidos, por la cota de intersección 1,
* todos los puntos de $P_i+P_j$ salvo los excluidos, por la misma razón.

Por maximalidad, la parte exterior sigue siendo Z, y el tercer grupo tiene ahora talla ocupada $1-z$. En otro movimiento tomar ese grupo y uno distinto, quitando los $1-z$ puntos del primero y z puntos del segundo. Así se obtiene una fila que ocupa z posiciones de un grupo y $1-z$ de cada otro.

Para una terna de conjuntos $S_i\subset P_i$ de talla z, llamar **realizada** a la terna si es fila
$$
        Z+ S_i+(P_j\setminus S_j)+(P_l\setminus S_l)              \tag{1}
$$
para alguna ordenación $i,j,l$ de $1,2,3$. Entonces lo es para todas, por diferencia simétrica con $P_i+P_j$ y con $P_i+P_l$, respectivamente, usando la intersección de talla 1. El párrafo anterior produce una terna realizada.

Usaremos dos propiedades.

1. Para dos ternas realizadas S y R poner $d_i=z-|S_i\cap R_i|$. Se tiene $d_l\le d_i+d_j$. En efecto comparar la fila con índice pequeño i en S y la de índice pequeño j en R. Su intersección mide $z+d_i+d_j+(1-z-d_l)$ y es al menos 1. En particular dos coordenadas fijan la tercera y, al fijar una sola, las otras dos tienen distancias idénticas.
2. Desde una terna realizada se puede mantener $S_j$ y cambiar $S_l$ a **cualquier** parte de talla z disjunta de ella, completando de nuevo una terna realizada. Usar la fila con índice pequeño i en (1). Excluir en $P_j+P_l$ todos los $1-z$ puntos ocupados en $P_j$ y la parte pedida en $P_l$. La fila nueva tiene índice pequeño j, la parte omitida pedida en $P_l$ y talla ocupada $1-z$ en $P_i$.

## 3. Exclusión de $0<z<1/2$

Por la segunda propiedad se pueden prescribir dos coordenadas arbitrarias. En efecto fijada la primera, podemos llegar a cualquier elección de la segunda por un número acotado en función de z de cambios por disjunción. Para ello sustituir en tandas de a lo sumo $(1-2z)/2$ posiciones y entre dos elecciones consecutivas insertar un conjunto de talla z disjunto de ambas. Después mantener la segunda para ajustar la primera.

Fijar dos partes disjuntas de talla z en el primer grupo. Para cada parte V de talla z en el tercero completar la terna con la primera opción en el primer grupo. Mantener la segunda coordenada resultante y pasar a la otra opción en el primer grupo, llamando F(V) a la nueva tercera coordenada. Por la primera propiedad,
$$
              F(V)\cap V=\varnothing,\qquad
              |F(V)\cap F(W)|=|V\cap W|.
$$
En efecto el primer cambio tiene distancia z en la tercera coordenada, y para comparar dos V,W la distancia inicial en la tercera pasa a la segunda y de nuevo a la tercera. Basta aplicar F a un número finito de conjuntos, con nuevas entradas que pueden depender de salidas ya conocidas.

Fijar V y poner $U=F(V)$. Elegir $0<\delta<\min(z/2,1-2z)$ y quitar de V una parte D de talla δ. Para A de talla δ en U, por las dos identidades anteriores
$$
              F((V\setminus D)+A)=(U\setminus A)+Z_A,
                        \quad Z_A\cap U=\varnothing,\quad |Z_A|=\delta.
$$
Para dos elecciones A,B el primer sumando de la imagen ya da toda la distancia entre las entradas. Por tanto $Z_A=Z_B$.

Elegir ahora C de talla δ en el tercer grupo fuera de U y V. Su imagen con el mismo prefijo es
$$
              F((V\setminus D)+C)=(U\setminus A')+Z',
$$
con $A'$ de talla δ en U y $Z'$ de talla δ fuera. Comparar con A disjunto de $A'$ en U. De nuevo el primer sumando da toda la distancia, así $Z'=Z_A$. Aplicar después la fórmula con $A'$ en vez de A. Las imágenes de las entradas con $A'$ y C coinciden pese a que las entradas tienen distancia δ. Es imposible.

## 4. Los siete bloques de talla media

Supongamos ahora $z=1/2$. En esta sección multiplicar las tallas normalizadas por cuatro, para usar enteros. Los tres grupos se denotan $ab,cd,ef$, escribiendo la yuxtaposición para la unión disjunta de bloques. Cada bloque tiene talla dos, y g es el exterior Z, también de talla dos. Podemos nombrar los bloques para que además de
$$
                   abcd,\quad abef,\quad cdef
$$
tengamos las filas
$$
                   aceg,\quad bdeg,\quad adfg,\quad bcfg.
$$
En efecto se eligen las mitades según C y se toman las diferencias simétricas con las tres primeras filas. Toda pareja de filas se corta en al menos cuatro puntos en estas unidades.

Para cualquier parte U de talla cuatro de abcd pedir una fila de traza U en abcd. Su parte exterior V tiene talla cuatro y por diferencia simétrica también sirve con la traza complementaria. Por ello para dos elecciones $(U,V),(U',V')$ se tiene
$$
                     |V\cap V'|\ge|U\cap U'|.                     \tag{2}
$$
Basta enfrentar la unión de V y el complemento de U dentro de abcd con $U'V'$.

Usar como U tres formas, con $a_1,b_1,c_1,d_1$ partes arbitrarias de talla uno de cada bloque:
$$
           a b_1 c_1,\quad b a_1 c_1,\quad a b_1 d_1 .
$$
Para la primera forma V tiene al menos 3 en ef, al menos 3 en eg y al menos 2 en fg. En efecto se compara con abef y cdef, con aceg y bdeg, y con adfg y bcfg, tomando el menor cruce en abcd de cada pareja. Así los tres mínimos suman ocho y son exactos por $|V|=4$. Resulta $V=e f_1 g_1$ con partes de talla uno en f y g. En la segunda y la tercera formas se intercambian los papeles de e y f, dando $V=f e_2 g_2$ y $V=f e_3 g_3$ respectivamente.

El cruce en abcd de la primera con la segunda es tres, y lo mismo para la primera con la tercera. Por (2) se fuerza $g_1=g_2=g_3$. En particular el punto de g usado para la primera forma no cambia ni al variar $b_1$ manteniendo $c_1$ (por la segunda) ni al variar $c_1$ manteniendo $b_1$ (por la tercera). Esto sólo requiere un número finito de comparaciones, también si las filas pedidas no son únicas.

Finalmente la primera fila $a b_1 c_1 e f_1 g_1$ corta en cuatro a adfg. Así su diferencia simétrica
$$
                   b_1 c_1 d e(f\setminus f_1)(g\setminus g_1)
$$
es fila. Pedir otra de primera forma con las mitades complementarias en b y c. Mantiene $g_1$ por lo anterior y su cruce con la diferencia simétrica está contenido en $e(f\setminus f_1)$, de talla tres. Es la contradicción final.

## 5. Margen lineal y filas recortadas

Se conserva en realidad un error de orden lineal en el margen inicial. Damos una versión que permite escoger las partes de las filas que se guardan.

Sea $c\ge1$ real. Admitir una familia finita no vacía G de conjuntos de tamaño a lo sumo $2t+c$, en que toda pareja se corte en al menos $t-c$ puntos y que cumpla la propiedad siguiente. En cada A de G se pueden excluir cualesquiera t puntos de A mediante otra fila de G disjunta de ellos. Si $|A|<t$ se exige esto para A entero. Entonces, si $c/t$ es menor que una constante absoluta positiva, existe K de talla $3t$, permitiendo añadir puntos aislados al universo, tal que cada fila de G tiene fuera de K a lo sumo $O(c)$ puntos. Además **toda** fila externa E con $|E\cap A|\ge t-c$ para cada A de G tiene
$$
                        |E\cap K|\ge2t-O(c).                    \tag{3}
$$
Las constantes son absolutas. Puede tomarse G formada por partes elegidas de las filas originales, siempre que se comprueben las dos condiciones de intersección y de exclusión. En particular vale para los activos, usando $c\ge1$ con $2t+c$ cota de las tallas activas.

En efecto, si fallase la primera conclusión con todas las elecciones de constantes, habría ejemplos con $c/t\to0$ y con la menor pérdida máxima, sobre los K de talla $3t$, dividida por c tendiendo a infinito. Cada fila de G tiene entre $2t-c$ y $2t+c$ puntos al pedir que otra omita t de ellos. Construir el triángulo del §1 con errores $O(c)$ en las tallas e igualdades, y ajustar las tres regiones a t puntos cada una. En particular existen al menos $3t-O(c)$ puntos y se pueden completar con puntos extra sin incidencia.

Poner z igual al máximo número de puntos fuera de esa K dividido por t. Por construcción $c/t=o(z)$. Tras tomar límite sólo queda por estudiar $z\to0$, pues de lo contrario §§1–4 dan contradicción. Usar ahora z como cantidad variable en §§1–3 y tolerar sólo errores normalizados $o(z)$ en vez de $o(1)$. Esto es legítimo en cada paso:

* Ajustar las exclusiones con cambios de $o(zt)$ posiciones permite saturar la intersección mínima hasta $o(zt)$ puntos. Las contenciones forzadas y los complementos en §2 sólo suman errores y la maximalidad de z sigue siendo exacta. Toda selección de un tamaño indicado dentro de alguna región se puede hacer con ese margen de error por redondeo, pues $zt\to\infty$.
* Para prescribir una coordenada en §3 se puede intercalar directamente una z-parte disjunta de dos dadas, pues $3z<1$. Así el número de pasos necesarios queda acotado. Tomar $\delta=z/4$. Las dos entradas finales tienen distancia normalizada $z/4+o(z)$, pero sus imágenes coinciden salvo $o(z)$, imposible.

Esto da la primera conclusión. Para (3), cada t-parte T de K puede realizarse, con error $O(c)$, como el complemento en K de una fila de G. Partir del complemento de cualquier fila, ajustado a tamaño t, y pasar a cualquier t-parte disjunta del anterior. En efecto ésta cabe salvo $O(c)$ puntos en la fila recién usada. Excluirla salvo ese error y la nueva fila tendrá a lo sumo $O(c)$ puntos fuera de K y tamaño al menos $2t-c$, como se quería. Bastan dos saltos porque dos t-partes de K siempre tienen una t-parte disjunta de ambas. Ahora pedir T que cubra tantos puntos de $E\cap K$ como sea posible. Su fila correspondiente encuentra a E en a lo sumo $(|E\cap K|-t)_++O(c)$ puntos, lo que prueba (3).

## 6. Aplicación al rango de 616

Si se dispone de $|K|=3t$ con todas las filas originales conteniendo al menos $2t-b$ puntos de K, $b\ge0$, entonces
$$
                        r\ge 16t/3-6b-3 .                      \tag{4}
$$
En particular si todas las filas tienen a lo sumo $2t+c$ puntos activos, $c\ge1$, se obtiene $3r\ge16t-O(c)$ con constante absoluta por §5, incluyendo $c/t$ grande por trivialidad. También basta tener una subfamilia de transversal mayor que t con esa cota de activos respecto de la propia subfamilia. Es una cota con el coeficiente principal de la construcción cuando $c=o(t)$.

Para (4) suponer $3r<16t$ y poner $l=\lfloor(t-1)/3\rfloor$. Como en [medida §2](medida.md), excluir prefijos de una lista de l puntos de K y denotar por $m_i$ el mínimo de intersección entre dos filas que evitan los primeros i. Por contar en K,
$$
                 m_i\ge t+i-2b .
$$
Si $m_l\le 2(t-l)$ la prueba con dos respuestas de [medida (4)](medida.md) da $r+2\ge3m_l+2(t-l)\ge5t+l-6b$ y se concluye. Si hay un primer salto $m_h>2(t-h)$ con $h\le l$, usar [medida (5)](medida.md), válida pues $8(t-h)-r-2\ge3t-9l-2\ge1$. Así $t+h-1-2b\le m_{h-1}\le r-6(t-h)$ y $r\ge7t-5h-1-2b$, suficiente.
