# Productos de dos extensiones y sus fronteras en sistemas derivados

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Ampliación de los [ensayos de orden 16](https://erdosproblemaday.com/submission/g5arey) mediante una cuenta distinta de las mismas funciones. En el [manuscrito de Bernabeu Navarrete, §1](https://github.com/josecox13/erdos-835-partial/blob/519b06477b99ba29e72c3cb4b1f82af6003f46e1/MOD25_SPLITS.md) se distinguen explícitamente el producto $w_i$ y la suma $h_i$. En la notación de esta nota son respectivamente $h_i$ y $l_i$. Su demostración usa correctamente la anulación de la frontera de las diferencias de **sumas** y las empareja con diferencias de **productos**. Aquí interesa cuánto puede fallar la propia anulación para los productos.

## 1. Borrar posiciones

En un sistema $\mathcal A=S(k-1,k,2k)$ fijar cuatro puntos X. Por cada una de sus tres particiones i en parejas P y Q, sobre los conjuntos Z de tamaño $k-2$ fuera de X poner
$$
 a_P(Z)=[Z\cup P\in\mathcal A],\qquad
 h_i(Z)=a_P(Z)a_Q(Z),\qquad l_i(Z)=a_P(Z)+a_Q(Z).
$$
Para $T$ de tamaño $k-3$ fuera de X escribir
$$
 Df(T)=\sum_{Z\supset T,\ Z\cap X=\varnothing} f(Z).
$$
Que f sea un diseño nulo de fuerza $k-3$ significa aquí $Df=0$.

Se tiene $D(l_i-l_j)=0$. En efecto completar $T\cup P$ o $T\cup Q$ siempre da exactamente un bloque por pareja. Las cuatro extensiones excluidas al añadir el tercer punto de X se cuentan una vez cada una, independientemente de i. En cambio, **en orden 16, de existir un solo sistema, se tendría $D(h_i-h_j)\ne0$ para al menos 68135 de los 107880 ensayos** formados por X y un par no ordenado de particiones. Incluso módulo cualquier entero mayor que uno ocurre lo mismo porque las diferencias de frontera son $0,\pm1$.

## 2. Cuenta desde el sistema de ternas

Para cada T fijo, los bloques que lo contienen dan tras quitarlo un sistema de Steiner de ternas en los $v=k+3$ puntos exteriores. Denotar por $b_i=Dh_i(T)$ el indicador de que las dos parejas de i se completan allí con el mismo punto. En ese caso el punto es exterior a X, pues las parejas son disjuntas. Para esta T,
$$
 \sum_{X}\sum_i b_i=v\binom{(v-1)/2}{2},\qquad
 \sum_X\sum_{i<j} b_i b_j=3P_T,                                        \tag{1}
$$
siendo $P_T$ el número de configuraciones de Pasch del sistema derivado. La primera identidad elige dos ternas incidentes en el mismo punto. Para la segunda, dos particiones exitosas dan dos puntos de terminación distintos por unicidad de la terna sobre un par. Las cuatro ternas son un Pasch. Recíprocamente en sus cuatro ternas hay tres maneras de agruparlas de dos en dos, y cada una da dos puntos de terminación y el correspondiente cuarteto X de puntos restantes. Cada testigo determina el Pasch completo. No hay que prohibir que también la tercera partición de X tenga éxito.

Para cada X con $b=\sum_i b_i$, la cantidad de pares no ordenados $i<j$ con $b_i\ne b_j$ es $b(3-b)=2(b-\binom b2)$. Al sumar, el número de fronteras no nulas para esta T es exactamente
$$
  2\left(v\binom{(v-1)/2}{2}-3P_T\right).                               \tag{2}
$$
Por el [máximo clásico de Pasch, véase Grannell y Lovegrove, pp. 1–2](https://grannell.net/Papers/maxpasch.pdf#page=2), sólo puede anularse (2) si $v+1$ es potencia de dos. Para $v=19$ la misma fuente da máximo 84, que se toma como resultado externo. Por tanto para cada T hay al menos $2(684-3\cdot84)=864$ fronteras no nulas.

## 3. Cuenta desde las particiones

Se necesita la talla constante de las tres h, hecho utilizado en el ensayo de orden 16 citado al principio. La justificamos para precisar el contraste. Para $k>4$ y X fijo, el número $M_i$ de Z con $h_i(Z)=1$ es independiente de i. En efecto sea $\tau_P$ la transposición de la pareja P. Aplicar la [identidad de transposición](https://erdosproblemaday.com/submission/8n2wrv) al sistema $\mathcal A$, a $\tau_P\mathcal A$ y a la transposición $\tau_Q$. Los bloques de $\mathcal A$ comunes con $\tau_P\mathcal A$ son precisamente los que contienen ambos puntos de P o ninguno, pues una sola sustitución produciría dos bloques vecinos. Su cantidad total y la de aquellos que contienen Q son constantes por las incidencias de hasta cuatro puntos. Se deduce que $|\mathcal A\cap\tau_Q\tau_P\mathcal A|$ es constante. Los bloques fijados se cuentan por las mismas incidencias, los movidos en una sola pareja no contribuyen y los movidos en las dos aportan $2(M_j+M_l)$ con j y l las otras particiones de X. Luego las tres tallas coinciden.

La suma de las tres es independiente de X también, por [la fórmula de dos bloques en una región no central, §4](triples.md). Se usan dos bloques que fuera de X coinciden en $k-2$ puntos y dentro de X se reparten sus cuatro puntos en dos y dos. Equivalentemente, ya el cálculo por transposiciones del párrafo anterior es uniforme en X. Para obtener la talla M se cuenta globalmente. Cada núcleo Z deja una factorización por el color dado en los $k+2$ puntos restantes, en el sentido de que las parejas que lo completan forman un emparejamiento perfecto por unicidad. Dos de esas parejas determinan X y su partición. Por tanto
$$
 3\binom{2k}{4}M=\binom{2k}{k-2}\binom{(k+2)/2}2.
$$
En orden 16 se obtiene $M=157320$. Para un X y par $i,j$ fijos hay a lo sumo $2(k-2)M$ valores de T con $D(h_i-h_j)(T)\ne0$ pues se obtiene cada T borrando un punto de un Z de alguno de los dos soportes. Por (2), el número de ensayos cuya frontera no se anula es al menos
$$
 \left\lceil\frac{864\binom{32}{13}}{28\cdot157320}\right\rceil
 =\left\lceil\frac{1294560}{19}\right\rceil=68135 .
$$

## 4. Control sin hipótesis de existencia en orden 16

[Programa](../../experiments/835/derived.py) y [salida](../../experiments/835/derived.txt). Se reutiliza el generador que verifica por cobertura exacta las incidencias en órdenes cuatro y seis. En el sistema $S(5,6,12)$, para $X=\{0,1,2,3\}$ y $T=\{4,5,9\}$, la partición $02|13$ admite como terminación común el 11 y las otras dos ninguna. Las tres sumas lineales valen dos. Hay 11880 parejas X,T con desacuerdo en las fronteras de los productos. Para k igual a cuatro, donde el sistema derivado tiene siete puntos, no hay ninguna.

Esto excluye usar la anulación de todos los contrastes de **productos** como consecuencia inmediata de la anulación de los contrastes de **sumas**. No se ha demostrado la inexistencia del sistema de orden 16 ni la invalidez de los ensayos modulares sobre funciones diferentes.
