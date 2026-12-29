# Cuatro respuestas con techos permutables en el plano de Fano

29 de diciembre de 2026 UTC. Resultado parcial para la primera parte de [Erdős 644](https://erdosproblemaday.com/problem/644). Usamos el modelo de perfiles completos de [la nota sobre ampliaciones](amplificacion.md). Para comparar hipótesis, [el resultado de Osorio Oviedo](https://erdosproblemaday.com/submission/5gekhw) trata entradas de hasta 67/100 sin límite sobre el tamaño del mayor bloque. El argumento siguiente admite hasta 4/5 e incurre en un término que depende del mayor bloque. Usamos la [descripción fraccionaria de los complementos de rectas](https://erdosproblems.ai/wiki/research/erdos_644/fano_cap_covering). Incluimos una prueba corta de esa descripción.

## Resultado

Sean H una familia de perfiles completos de rango a lo sumo k con $P_7$, $b$ el número de bloques, $n_i$ sus tamaños y $m=\max n_i$. Sea $h_i$ la mayor demanda que se hace en el bloque i. Entonces
$$
    \tau(H)\le \frac34 k + m + 2b
             +\frac18\sum_i (5h_i-4n_i)_+.                         \tag{1}
$$
Aquí $x_+=\max(0,x)$. En particular si $h_i\le4n_i/5$ para todo i y tanto $b$ como m son $o(k)$, se obtiene el coeficiente 3/4. No hay límite al número de perfiles. El error por el equilibrio de las cuatro filas se cuenta una sola vez.

## Realizaciones locales

Designar las siete filas por los vectores no nulos sobre el cuerpo de dos elementos en dimensión tres. Una recta son tres vectores distintos de suma cero. Los siete complementos de rectas son los conjuntos $C_x=\{j:x\cdot j=1\}$ para x no nulo. Admitir en cada punto cualquier subconjunto de uno de estos complementos como conjunto de filas que lo usan. Dos puntos no pueden cubrir todas las filas porque hay un funcional no nulo que se anula en ambos índices x. Esta regla funciona aun si distintos bloques usan distintas elecciones.

Para presupuestos fraccionarios sobre una unidad de masa, una lista $y_j$ de siete demandas no negativas cabe bajo esta regla si y sólo si
$$
   y_j\le1,\qquad \sum_{j\in\ell} y_j\le2\quad\text{en cada recta }\ell,
        \qquad \sum_j y_j\le4.                                    \tag{2}
$$
La necesidad es directa. Para la suficiencia maximizar el total aumentando las demandas dentro de (2). En un óptimo de suma menor que cuatro, las rectas de suma dos tienen que cubrir todos los puntos de demanda menor que uno. Tres rectas de suma dos concurrentes darían total al menos cuatro porque cada punto tiene demanda a lo sumo uno. Si hay tres no concurrentes, sus seis puntos tienen suma al menos tres. El séptimo no puede estar en una cuarta recta de suma dos sin que aparezcan tres concurrentes, o bien hay cuatro rectas sin tres concurrentes. En este último caso cada recta tiene tres puntos de intersección con las otras y su unión sigue siendo de seis puntos. Por tanto el séptimo tendría demanda uno, imposible con total menor que cuatro. Con sólo dos rectas de suma dos, su unión de cinco puntos tiene masa al menos tres y los otros dos tendrían demanda uno. Con una o ninguna el total también sería excesivo.

Así se alcanzan demandas z de suma cuatro. Dar al complemento $C_x$ masa
$$
        w_x=\tfrac12\sum_{j\in C_x} z_j-1 .
$$
Por las desigualdades de rectas estas masas son no negativas. Suman uno porque cada punto está en cuatro complementos. Cada pareja de puntos está en dos complementos, de donde $\sum_{x:j\in C_x}w_x=z_j$. Esto prueba (2).

**Redondeo entero.** El [dictamen independiente](../review-644-2.md) aporta la siguiente mejora. En un bloque de tamaño $n>1$ usar $N=n-1$. Si las demandas enteras divididas por N cumplen (2), aumentar las demandas enteras de una en una hasta suma $4N$. En efecto, con cantidades enteras toda holgura positiva en la versión de (2) multiplicada por N es al menos uno. El mismo argumento sobre las rectas tensas excluye un paro anterior. Sean $Z_j$ las demandas así aumentadas. Los números $W_x=\tfrac12\sum_{j\in C_x}Z_j-N$ son semienteros no negativos de suma N y dan exactamente la cobertura $Z_j$.

Poner $u=\sum_j (Z_j\bmod2)j$ como vector binario. Los índices x con $W_x$ no entero son precisamente aquellos con $x\cdot u=1$. Si u es cero, todo es entero. En otro caso son cuatro índices. Redondear tres hacia arriba y uno hacia abajo. La cobertura de cada fila cambia en una suma de dos o cuatro ajustes de medio punto, con a lo sumo uno negativo. El total pasa a $N+1=n$. En ambos casos se recortan las presencias sobrantes y se completa el bloque con puntos no usados si hace falta.

## Una recta elegida y cuatro filas nuevas

En un bloque fijar un techo común $H_0\in[0,1]$ para la demanda normalizada de cada fila. Escribir $z=1-H_0$. Suponer que en una recta las tres filas ya elegidas tienen demandas $d,a,a$, con $d+2a\le2$. Las cuatro filas restantes son los vértices de un grafo completo. Las rectas que pasan por d dan un emparejamiento perfecto en ese grafo, digamos 12 y 34. Las otras cuatro parejas van con una de las filas de demanda a.

Asignamos a las cuatro filas techos $1-p_j$ con $z\le p_j\le1$. Un techo con $p_j=z$ sale gratis, ya que es automático. En otro caso computar como precio $p_j$. Para (2) basta
$$
 p_1+p_2,\ p_3+p_4\ \ge d,\qquad
 p_j+p_l\ge a\quad(j\in\{1,2\},\ l\in\{3,4\}),\qquad
 \sum_j p_j\ge d+2a.                                              \tag{3}
$$
Usar las siguientes elecciones.

* Si $d\le 2z$, tomar $p_1=p_2=z$ y $p_3=p_4=\max(z,a+d/2-z)$. La segunda cantidad no supera uno porque $a+d/2\le1$. La condición (3) resulta de $d\le2z$ y de $p_3+z\ge a+d/2$.
* Si $d>2z$ y $a\ge d/2$, tomar $(z,d-z,a,a)$. Se cumple (3) por $2a\ge d$.
* Si $d>2z$ y $a<d/2$, tomar $(z,d-z,v,d-v)$ con $v=\max(z,a-z)$. Los mínimos de ambas parejas son z y v porque $v\le d/2$. Dan $z+v\ge a$ y el total es $2d>d+2a$.

En los tres casos se pueden permutar libremente los extremos de cada pareja y permutar las parejas. El precio medio de las cuatro filas es a lo sumo
$$
              \frac38(d+a)+\frac18(5H_0-4)_+.                    \tag{4}
$$
En el primer caso, si hay que pagar, la diferencia entre el precio medio y $3(d+a)/8$ es $(a-d-4z)/8$ a lo sumo. En el segundo es a lo sumo $(a-d-2z)/8$. En el tercero, si $v=z$ es a lo sumo $(d-3a-4z)/8$, y si $v>z$ es a lo sumo $(d-3a-2z)/8$, con $a>2z$. En todos los casos basta usar $H_0-4z=5H_0-4$.

## Equilibrio entre bloques

La elección de las permutaciones permite que el precio de cada fila, sumando precios multiplicados por el N del bloque, no supere la suma de los precios medios multiplicados por N más m. Para verlo, mantener equilibrados primero los totales de los dos pares de filas. En cada bloque dar a la pareja con menor total acumulado la pareja de precios con mayor suma. La nueva diferencia absoluta no supera el máximo entre la anterior y la diferencia de las dos sumas del bloque, que es a lo sumo $2m$. Dentro de cada pareja dar el precio mayor a la fila que llevaba menos. La diferencia de cargas de sus extremos nunca supera m. La desviación de cada fila sobre la media global es así a lo sumo $2m/4+m/2=m$. Las etiquetas de filas son fijas, lo que se elige es el techo de cada fila en cada bloque.

## Final de la prueba

Suponer que τ supera la derecha de (1). Primero pagar la eliminación de todos los bloques con $n_i\le1$. En los bloques restantes prohibir un punto en todas las elecciones y usar $N_i=n_i-1$ y $H_0=\min(h_i,N_i)/N_i$. Para un techo $1-p$ que se tenga que pagar, prohibir $n_i-\lfloor N_i(1-p)\rfloor$ puntos del bloque. Todos los productos de $N_i$ por $a,d,z$ son enteros. Los productos por los p elegidos y por $d/2$ son enteros o semienteros. Por tanto, en el caso de pago, se gastan $1+\lceil N_ip\rceil\le N_ip+3/2$ puntos, con el punto inicialmente prohibido incluido. Un techo gratuito sólo exige mantenerlo prohibido. Cada vez que los puntos prohibidos sean menos de τ se puede tomar un miembro de H que los evite. En todos los pasos se vuelven a excluir los bloques eliminados, de modo que allí las siete filas quedan vacías.

Elegir primero un miembro que dé las demandas d de la recta, dividiendo su cantidad en cada bloque por $N_i$. Para elegir el miembro que da a, usado dos veces, imponer $a\le1-d/2$ pagando como máximo $d/2$ en cada bloque además del redondeo. Su costo principal es a lo sumo $k/2$. Se tiene $d+2a\le2$. Asignar ahora los techos de las cuatro filas restantes como se acaba de probar, y elegir cada una por separado. Por (4) el costo principal de cada elección está acotado por
$$
 \frac34 k+m+\frac18\sum_{\text{restantes }i}(5h_i-4n_i+4)_+,
$$
pues cada uno de los dos perfiles iniciales tiene tamaño a lo sumo k. Las demandas resultantes cumplen (2) en todos los bloques restantes.

El suplemento de 4 dentro de la parte positiva cuesta a lo sumo medio punto por bloque. Junto con los $3/2$ del redondeo o la eliminación de un bloque unitario se gasta a lo sumo 2 por bloque. Esto deja todas las elecciones dentro del presupuesto supuesto. Por la realización local entera se pueden rehacer simultáneamente los siete miembros con los mismos perfiles de manera que no los cubran dos puntos. La completitud de los perfiles es esencial en esta última operación. La contradicción prueba (1). ∎

Los [ensayos enteros](../../experiments/644/fano.py) incluyen 41014 perfiles sobre siete filas, 554436 elecciones de parámetros y 1000 repartos con semilla fija. La [lectura del nuevo redondeo](../review-644-3.md) también cubre [la eliminación del término en b](dimension.md) bajo hipótesis adicionales. Una [segunda alternativa](cinco.md) permite incrementar el techo en el caso de bloques grandes comparados con la unidad.
