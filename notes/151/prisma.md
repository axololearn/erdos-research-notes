# Un enlace de prisma forzado por cada clique de cuatro

> **Atribución corregida.** El [trabajo previo sobre 53](https://erdosproblemaday.com/submission/5jroao) y [la extensión hasta 66](https://erdosproblemaday.com/submission/jnk52w) ya cubrían este alcance. Esta nota conserva otra demostración para comparación. Véase la [rectificación](frontera.md).

Propuesta parcial para el orden 53 del problema 151. Consultar la [comparación previa](frontera.md). **Hipótesis externa.** Usamos los tres perfiles de [MIXED53](https://github.com/twinkevangelism/erdos-research/blob/main/problem151/order50/MIXED53.md) y las cotas de [MIXED_COST](https://github.com/twinkevangelism/erdos-research/blob/main/problem151/order50/MIXED_COST.md). La reducción anterior está pendiente de revisión humana. El resultado de esta nota se puede leer con las restricciones de perfil como hipótesis explícitas. Retomamos sus cuentas y el criterio de [PAIRS53](https://github.com/twinkevangelism/erdos-research/blob/main/problem151/order50/PAIRS53.md) para enlaces.

Sea G de orden 53, con $\beta(G)\le11$ y clique máxima de tamaño cuatro. Supongamos que ningún borrado propio de aristas conserva la libertad de conjuntos en el sentido de que todo libre posterior sea libre anterior. Esto se obtiene tomando un subgrafo generador mínimo que tenga esa propiedad. Suponemos que para **cada** clique Q de tamaño cuatro el perfil es uno de los de la tabla. Escribimos $B_i=N(i)\setminus Q$, $s_i=8-d_i=|B_i|$, $Z$ para los vértices exteriores que no ven Q y $z=|Z|$. Los restantes vértices exteriores ven uno o dos vértices de Q. Cada pareja tiene uno, salvo un posible duplicado en el tercer perfil. W es el número total de posiciones de pareja.

| Perfil | z | W | Defectos d | Presupuesto | Máximo de unitarios activos |
|---|---:|---:|---|---:|---:|
| 0 |23|6|0000|46|7|
| 1 |24|6|0001|36|2|
| 2 |24|7|0000|38|5|

Un unitario de i es un vértice que sólo ve i en Q. Es activo si tiene algún vecino en $B_i$. **Conclusión propuesta.** La última columna da cotas superiores. En cada Q hay algún vértice de grado once cuyo enlace es un prisma triangular más cinco aislados, con la otra cara del prisma formada por las tres posiciones de pareja correspondientes a sus tres compañeros en Q. En particular cada Q comparte un vértice con otra clique de cuatro.

## Presupuesto

Cada pareja ij de Q tiene un testigo p de traza ij con un vecino en cada uno de $B_i$ y $B_j$ fuera de los vértices de traza ij. En efecto, al borrar ij el triángulo restante de Q opuesto a i pasa a ser maximal, pues no hay trazas triples. Sólo un triángulo ijp, con ambas aristas que quedan aún extensibles, puede impedir la seguridad de ese borrado. Así si hay dos posiciones en el par, éstas no son adyacentes. Todo par de cliques de cuatro se interseca a lo sumo en un vértice. Fijar un testigo por pareja, llamado puerto. Al sobrante se le llama extra.

Sea $A_i$ el número de unitarios activos en i, H la suma de los grados internos en $B_i$ de sus tres puertos y a el grado interno del extra si existe, cero en otro caso. Para cada j distinto de i sea $\ell_i(j)$ el máximo número de unitarios activos de i independientes entre sí que evitan por vecindad todas las posiciones ij. Poner $k_j=\sum_{i\ne j}\ell_i(j)$ y $r_j=z+s_j$. Se puede ampliar $Z\cup B_j$ en $k_j$ con estos conjuntos simultáneamente, por el argumento de [coste mixto](https://github.com/twinkevangelism/erdos-research/blob/main/problem151/order50/MIXED_COST.md). Desde cualquier conjunto libre ahí se pueden añadir los otros tres vértices de Q. Por tanto el orden final es a lo sumo 35 y el grado a lo sumo ocho. El orden 35 es imposible pues se necesitarían 140 aristas incluso omitiendo las internas de $B_j$, que tiene aristas. Con $e=e(Z)$ y $x_j=e(Z,B_j)$ el coste mixto exige
$$ e+x_j\ge f_8(r_j+k_j)-8k_j,\qquad(f_8(31),\ldots,f_8(35))=(95,104,118,129,140). $$
Son los precios de [Goedgebeur y Radziszowski](https://arxiv.org/abs/1210.5826). Los incrementos sobre $f_8(r_j)$, con el descuento, son $(0,1,7,10)$ a 31 y $(0,6,9)$ a 32. Denotarlos por $g_j(k_j)$.

Sea $X=\sum x_i$, C la suma de los grados hacia Z de las W posiciones de pareja, $b_i$ el total de unitarios de i y $\delta=\sum_{v\in Z}(11-d_G(v))$. Por grado,
$$ 2e+X+\delta\le 11z+C,\qquad
2C\le 16W-12-\sum_i(2H_i-6+a_i). $$
Cada puerto tiene grado hacia Z a lo sumo nueve menos sus dos grados en soportes, pues sus vecinos internos en éstos son disjuntos. El extra tiene grado a lo sumo ocho menos el mayor de los suyos por la cota de grado residual. Usar además [la cuenta de inserciones](https://github.com/twinkevangelism/erdos-research/blob/main/problem151/order50/ORDER54.md) que en estos perfiles da
$$ 2\delta\ge 8z-X-\sum_i(1+d_i)(b_i-A_i).$$
En efecto, a un vértice z de la parte cero se le cobran dos por soporte ausente y uno por soporte con un único vecino si éste es puerto, extra o unitario activo. Se pueden añadir a su vecindad los índices ausentes y un representante de cada vecino único cobrado, hasta tres índices. No se completa una clique maximal, ya que los únicos vecinos cobrados dan aristas extensibles y no hay vecino común de dos índices añadidos en esa vecindad. Cada representante paga hasta dos unidades y hay a lo sumo un índice ausente, porque un vértice de Z que no vea ningún vecino de una ancla saturada se añadiría a sus once vecinos. Los unitarios inactivos con vecino único no cobrados tienen a lo sumo $1+d_i$ propietarios por sustitución en la vecindad del ancla. Esto da la cuenta.

Combinando, el presupuesto para
$$ \sum_i ((1+d_i)A_i+2H_i-6+a_i+g_i(k_i)) $$
es $14z+16W-12+\sum_i(1+d_i)b_i-\sum_i f_8(r_i)$, con los valores 46, 36 y 38 indicados.

## Enumeración local

Enumerar el grafo en $B_i$ omitiendo sus aislados. Sus grados son a lo sumo cinco, pues en el residual de al menos 31 vértices cada posición del soporte ve al menos tres de Z y tiene grado residual a lo sumo ocho. La primera cota se obtiene quitando la posición y sus vecinos en Z. Si quedasen 28 vértices tendríamos ocho libres, que pueden recibir la posición y las tres anclas. No se crea una clique prohibida dentro del soporte ya que se extendería a i.

Quedan los tres puertos, quizás el extra y los unitarios activos, hasta ocho vértices. Los triángulos son disjuntos en vértices porque dos cliques de cuatro no comparten aristas. Para cada triángulo T de este grafo los grados de sus tres vértices, incrementados en uno para las posiciones de pareja, valen tres o cuatro y suman a lo sumo diez. En efecto en la otra clique $T\cup\{i\}$ cada vértice de T ve en el enlace de i los otros dos vértices de T y una o dos posiciones de pareja, con a lo sumo una duplicación. Se descarta cualquier componente de arista sobre dos unitarios ya que podemos quitar una de sus dos aristas a i y la otra se hace maximal.

Finalmente se descarta un conjunto independiente de posiciones que corte cada clique maximal interna no trivial y contenga todas las posiciones de pareja o todas salvo las de un único compañero j, sin contener ninguna de las de j. En efecto, en el segundo caso retener también j, y en ambos todos los unitarios inactivos. Si el extra era un aislado interno se incluye cuando se deba retener su grupo. Suprimir las demás aristas desde i. Las retenidas se vuelven maximales, cubren los triángulos con otro compañero y las antiguas cliques con i y sólo posiciones. El triángulo de los compañeros pasa a ser maximal y cubre Q. Este paso es el criterio de borrado del trabajo anterior.

Los [enlaces](../../experiments/151/anchors.py) se generan con geng, de tres a ocho vértices sin aislados. Para cada uno se prueban todas las asignaciones de roles. Se combinan en [prism.py](../../experiments/151/prism.py), conservando el menor coste para cada número de activos y cuatro tamaños de ampliación, además de un bit que indica si ya se ha visto una ancla saturada sin extra en sus parejas con tres puertos que forman un triángulo y sin unitarios activos. Tal ancla tiene el enlace afirmado. Se permiten inconsistencias entre elecciones locales de distintos soportes, una relajación válida para cotas inferiores de coste. El primer mínimo es sin ancla de este tipo, el segundo con al menos una y ocho activos en los dos primeros perfiles o seis en el tercero, permitiendo más.

| Perfil | Primer mínimo | Segundo mínimo |
|---|---:|---:|
| 0 |54|47|
| 1 |55|59|
| 2 |42|40|

Ambos superan el presupuesto. [Salida](../../experiments/151/prism.txt) reproducible con Python 3 sin optimizar y nauty 2.8.9.

~~~sh
python3 -B experiments/151/prism.py ruta/a/geng
~~~

## Vía previa descartada

Para un centro v así, de sus 41 vértices exteriores a la vecindad cerrada algunos están bloqueados al querer añadirlos a $N(v)$ por triángulos de los dos lados del prisma o por un triángulo sobre una de las tres aristas de emparejamiento. Contar sólo esos casos y las incidencias con los cinco aislados del enlace daría una contradicción espuria. También pueden bloquear aristas globalmente maximales hacia un vértice del prisma, por ejemplo unitarios inactivos de un compañero de v. Esta posibilidad impide descartar los tres perfiles mediante este conteo directo. La siguiente vía permite trabajar con ellos sin excluirlos.

## Extender una subgráfica roja

**Propuesta de corolario, 17:27 UTC.** Sea X el conjunto de todos los vértices con enlace prisma más cinco aislados. Por la conclusión, X corta cada clique de cuatro. Sea $J=G-X$, inducido y sin $K_4$. Si las aristas de J se pueden colorear en dos colores sin triángulo monocromático, tomar las rojas y todas las aristas globalmente maximales de G contenidas en J. Forman un grafo sin triángulos y cubren con una arista cada clique maximal no trivial de G que ya está entera en J.

Restituir X en cualquier orden. Al añadir v con enlace formado por el triángulo $a_1,a_2,a_3$, el triángulo $b_1,b_2,b_3$, las aristas $a_i b_i$ y cinco aislados, tratar los vértices aún ausentes como aislados en el grafo rojo. Escoger una pareja no roja $a_i,a_j$, que existe por ausencia de triángulos rojos. Con k el índice restante, añadir las aristas de v hacia $a_i,a_j,b_k$ y los cinco aislados, sólo para los extremos presentes. Este conjunto de extremos es independiente en el grafo rojo. Cada clique maximal no trivial de G que está ahora entera y contiene v se corta con una arista roja. En el enlace corresponde bien a uno de los triángulos, bien a un par emparejado, bien a un aislado. Así se completa un grafo sin triángulos de orden 53 que corta cada clique requerida en una arista. Su independiente de doce sería libre.

Si J no admite esa coloración, tomar en J el núcleo F de [la prueba sin K4](cincuenta-tres.md). Usar J en lugar de G para todos los enlaces, codegrados, vecinos triangulares retenidos y centros tanto de la estrella como del cuadrado. Los grados máximos para cobrar los borrados se siguen tomando en G. En cada esquina y borrar **todos** sus vecinos en G salvo los retenidos en J. Los solapamientos que se descuentan en la cuenta sólo son de J. Toda pareja retenida que es no arista en J lo sigue siendo en G por ser inducido. Cada arista retenida desde una esquina se extiende en J, luego también en G. En el residual de 28 usar el teorema **para todos los grafos** de Porto y $R(3,8)=28$. Por tanto se obtiene la misma contradicción del censo y el caso de igualdad.

Si se validan las restricciones de perfil y el coste mixto empleados, esto cubriría el orden 53 con $H(53)=12$, y con los antecedentes también el de valor once. No se obtiene aún el enunciado para todos los órdenes.
