# Longitud de una secuencia que alcanza transversales nuevas

29 de diciembre de 2026 UTC. Resultado parcial sobre [Erdős 644](https://erdosproblemaday.com/problem/644). Se parte del [argumento en línea para bases de matroides de Plasma AI](https://erdosproblems.ai/wiki/research/erdos_644/matroid_base_families). De allí se toma el uso de los patrones de Fano sobre coordenadas activas. La cota de su ecuación (3) ya da el coeficiente para matroides. Aquí se acota la constante aditiva con dos fases y se trata un parámetro de todas las familias. La secuencia de la definición es una secuencia legal de cobertura por aristas en el hipergrafo dual de la familia de transversales, en la terminología de [Brešar, Henning y Rall](https://arxiv.org/abs/1601.07525).

## Enunciado

Sea $H$ una familia finita no vacía de conjuntos no vacíos de un conjunto finito $V$. Supongamos $P_7$, es decir, toda selección de a lo sumo siete miembros se corta con dos puntos como máximo. Poner $t=\tau(H)$ y sea $\mathcal T$ la familia de transversales minimales por inclusión de $H$. Una secuencia de puntos $v_1,\ldots,v_s$ es legal si, para cada $j$, algún $T_j\in\mathcal T$ contiene a $v_j$ y no contiene a ninguno de sus predecesores. Escribir $g$ para la máxima longitud legal y $g_*$ para el mínimo, sobre órdenes lineales de V, de la máxima longitud legal creciente en ese orden. Con esta notación,

$$
               t\le \left\lfloor\frac{3g+9}{4}\right\rfloor,\qquad
               t\le \left\lfloor\frac{3g_*}{4}\right\rfloor+4.             \tag{1}
$$

Si H es uniforme de tamaño k, entonces $g_*\ge k$. En efecto, para cada punto de una fila E existe una transversal minimal que la corta sólo en ese punto. Basta minimizar $(V\setminus E)\cup\{v\}$, que es transversal por uniformidad. Así E en cualquier orden es legal. En particular, (1) da el coeficiente límite superior $3/4$ cuando $g_*=k+o(k)$. No hay una afirmación de que esta condición sea necesaria para $P_7$.

**Para las bases de un matroide de rango $k\ge1$ con $P_7$ se obtiene**
$$
           \tau(H)\le\left\lfloor\frac{3k+9}{4}\right\rfloor.
$$
En efecto, las transversales minimales son los complementos de los hiperplanos. Si los anteriores están en uno de esos hiperplanos y el siguiente punto está fuera, aumenta el rango. De aquí $g\le k$. También se puede usar esta cota para un matroide de rango finito en un conjunto infinito. Si no hubiese una transversal del tamaño afirmado, ramificar por los elementos de una base no alcanzada y repetir después de cada elección, hasta agotar ese número de elecciones. Las bases del árbol finito, incluida la elegida en cada hoja para atestiguar el fallo, se conservan en la restricción a su unión. La restricción tiene rango k y sus bases son bases originales, lo cual contradice la cota finita.

## Siete decisiones en cada punto

Etiquetar las filas por los enteros de 1 a 7, vistos como vectores binarios de tres cifras. Escribir $L_i$ para los tres vectores no nulos perpendiculares a $i$ en el cuerpo de dos elementos. Son las siete líneas de Fano. Dos líneas se cortan y por cada par de puntos distintos pasa una única línea.

Al procesar un punto del suelo V elegimos una línea de filas en las que se omite. En cada una de las demás filas puede aceptarse el punto. Incluso si algunos de estos permisos se pierden, ninguna pareja de puntos de V puede alcanzar las siete filas. Las dos líneas de omisiones tienen una fila en común. Así, basta construir simultáneamente siete conjuntos aceptados que contengan cada uno un miembro de H para contradecir $P_7$.

En cada paso sólo algunas filas están activas, con conjunto de índices B conocido antes de elegir la línea. En la fila activa i contabilizar $+4$ si se omite el punto y $-3$ si se acepta. Las demás no acumulan nada. Las cuentas $d_i$ parten de cero. Daremos dos reglas para las líneas.

### Cuando todos los pasos completos se hacen primero

En los pasos con las siete filas activas recorrer cíclicamente las líneas de índices
$$
                         1,2,4,7,3,5,6.
$$
Después de cada período se anulan las siete cuentas. Las cuentas ordenadas tras los sucesivos prefijos de un período, salvo el final, son

| Pasos | Cuentas |
|---|---|
| 1 | $-3,-3,-3,-3,4,4,4$ |
| 2 | $-6,-6,1,1,1,1,8$ |
| 3 | $-9,-2,-2,-2,5,5,5$ |
| 4 | $-12,2,2,2,2,2,2$ |
| 5 | $-8,-1,-1,-1,-1,6,6$ |
| 6 | $-4,-4,-4,3,3,3,3$ |

Para $q=28/25$ todas las cuentas son a lo sumo ocho y $\Phi=\sum_{i=1}^7q^{d_i}\le81/10$ en cada prefijo. Se comprueba por sustitución en la tabla, también en el [cálculo con fracciones](../../experiments/644/gamble.py).

En todo paso parcial tomar un índice $z\notin B$ y, de las tres líneas que lo contienen, elegir la que minimiza el peso activo $\sum_{i\in L\cap B}q^{d_i}$. Cada índice activo está en exactamente una de las tres líneas. Si W es el peso activo total y w el peso elegido, $w\le W/3$. El cambio de potencial es
$$
        (q^4-1)w+(q^{-3}-1)(W-w)
        \le \tfrac W3(q^4+2q^{-3}-3)\le0.
$$
Antes de cada incremento $+4$ se tiene $q^{d_i}\le\Phi/3\le 27/10<q^9$. Luego $d_i\le8$ antes y $d_i\le12$ después. Esto da el límite uniforme de doce para todos los pasos.

### Cuando los pasos completos y parciales se pueden intercalar

Mantener dos libros de cuentas. Recorrer el mismo período atendiendo sólo a los pasos completos. Para los parciales usar sólo sus propias cuentas, con potencial inicial siete. En ese segundo registro, $q^{d_i}\le7/3<q^8$ antes del incremento. Por tanto su cota es once. Al sumar ambos registros la cuenta total de cada fila es a lo sumo diecinueve.

## Aplicación a todas las familias

Cada fila empieza con un conjunto aceptado vacío. En cada fila i, un punto aún sin procesar está activo si se encuentra en alguna transversal minimal que no ha sido alcanzada por el conjunto aceptado de esa fila. Aceptar exactamente en las filas activas a las que se dio permiso. Procesar cada punto una vez. La actividad de cada punto pendiente sólo puede disminuir, pues se van alcanzando transversales. Para la primera desigualdad de (1), mientras exista algún punto activo en las siete filas, procesar uno de ellos. Al agotarse, ningún otro podrá convertirse en uno. Para la segunda desigualdad, seguir un orden que realiza $g_*$.

Alguna fila termina sin contener ningún miembro de H, pues de otro modo dos puntos no podrían cortar los siete miembros elegidos. El complemento de esa fila es transversal de H y contiene alguna $T\in\mathcal T$. Todos los puntos de T estuvieron activos en esa fila cuando se procesaron y se omitieron. Hubo al menos t omisiones activas. Los puntos aceptados forman en orden de procesamiento una secuencia legal. Puede añadirse al final cualquier punto de T para la cota con g. Para la cota con $g_*$ el punto de T no tiene por qué ser posterior. En este caso usaremos la secuencia creciente **hasta la última omisión de T**, insertando esa omisión como último término en vez de aceptarla. Todos los puntos aceptados antes eran legales y crecientes. T certifica la legalidad del punto adicional. En cualquiera de los dos casos, justo después de la última omisión de T hay a lo sumo $g-1$ o $g_*-1$ aceptaciones, respectivamente, y ya hubo al menos t omisiones activas. Por tanto
$$
                  4t-3(g-1)\le12,\qquad
                  4t-3(g_*-1)\le19 .
$$
Son las dos cotas de (1).

## Consecuencia para el grado mínimo de extensión

Sea $\mathcal I$ un sistema hereditario finito no vacío cuyas caras maximales tienen todas tamaño $k\ge1$ y cumplen $P_7$. Sea $\delta$ el mínimo, sobre todas sus caras de tamaño menor que k, del número de extensiones por un punto. El mismo argumento da
$$
                        \delta\le\left\lfloor\frac{3k+9}{4}\right\rfloor.
$$
En efecto, declarar activos en cada fila los puntos que extienden la cara aceptada. La actividad sigue siendo decreciente por heredabilidad. Si alguna cara final es corta, sus $\delta$ o más extensiones finales estuvieron activas al ser procesadas y fueron omitidas. Su cuenta final es por lo menos $4\delta-3(k-1)$. Si todas se completan, fallaría $P_7$.

La condición sobre $\delta$ y las de (1) responden a mediciones distintas. El grado mínimo de extensión puede hacerse uno añadiendo a cada miembro un punto privado, sin reducir la transversal. La cota mediante g usa transversales minimales de la familia dada. Puede ser débil si admite secuencias legales largas. El paso general de (1) a la cota con k, sin hipótesis sobre las secuencias, sigue pendiente.
