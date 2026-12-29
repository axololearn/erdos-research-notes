# El orden 53 sin cliques de cuatro vértices

> **Atribución corregida.** El [trabajo previo sobre 53](https://erdosproblemaday.com/submission/5jroao) y [la extensión hasta 66](https://erdosproblemaday.com/submission/jnk52w) ya cubrían este alcance. Esta nota conserva otra demostración para comparación. Véase la [rectificación](frontera.md).

Propuesta de demostración para revisión, 29 de diciembre de 2026 UTC. Véanse [antecedentes y objetivo](frontera.md).

**Teorema propuesto.** Sea G un grafo simple de orden 53 sin $K_4$. Si $H(53)\ge12$, admite un conjunto de doce vértices que no contiene ninguna clique maximal de G de tamaño al menos dos. En particular, combinado con los casos previos, la excepción 53 del [teorema de Palomar](https://github.com/SanskarX10/palomar-erdos151) se puede quitar. La aportación es el paso $H=12$. Para $H\le11$ basta tomar 52 vértices si $H=11$ y $H(52)=11$, o aplicar los umbrales menores. Se conocen $R(3,11)\le 50$ y $R(3,13)\ge61$, véase la [tabla de Ramsey](https://www.ramseygraphs.org/numbers).

Se llama libre a un conjunto que no contiene ninguna de las cliques indicadas. Su máximo tamaño es $\beta$. La vecindad abierta de un vértice es libre. Un conjunto libre en un subgrafo inducido sigue siendo libre en el grafo. Emplearemos que cualquier grafo sin $K_4$ de orden al menos 28 tiene un conjunto libre de ocho vértices, por el caso anterior de Palomar y $R(3,8)=28$. También se puede usar [Porto](https://github.com/drporto-bit/erdos-problem-151) en 28 vértices.

## 1. Núcleo y pesos de los enlaces

Supongamos $H(53)\ge12$ y $\beta(G)\le11$. Entonces $\Delta(G)\le11$. Si G tuviera una coloración de sus aristas en dos colores sin triángulos monocromáticos, las aristas rojas y las aristas que no pertenecen a triángulos formarían un grafo sin triángulos. Cualquier conjunto independiente suyo de doce vértices sería libre en G. Tomar por tanto un subgrafo F mínimo en aristas que no admite dicha coloración y omitir vértices aislados. Todo vértice activo v tiene grado $d_v$ en F a lo sumo 11. Cada arista de F está en al menos dos triángulos de F porque, en otro caso, se puede colorear al final.

La suma de los excesos
$$ e_v=2|E(F[N_F(v)])|-3d_v $$
es no negativa. En efecto, si m y t son las cantidades de aristas y triángulos de F, esta suma es $6(t-m)$. Por el [teorema de Seymour y la reducción de Bikov](https://github.com/SanskarX10/palomar-erdos151/blob/main/Proofs/BikovAndSeymour.lean), $t\ge m$. Se aplica el criterio de no bicolorabilidad al hipergrafo con un vértice por arista y una terna por triángulo de F. Una subfamilia mínima no bicolorable tiene que usar todas las aristas por minimalidad de F.

Se puede ver directamente la desigualdad de Seymour en este caso. Si $t<m$, imponer que la suma de tres variables reales sobre cada triángulo sea cero da un sistema homogéneo con una solución no nula. Colorear las aristas de coordenada positiva de rojo y las negativas de azul. Cada triángulo con una coordenada no nula recibe los dos colores. En las aristas de coordenada cero se puede completar por minimalidad.

Poner $L_v=G[N_F(v)]$ y $E_v=2|E(L_v)|-3d_v\ge e_v$, con diferencia **par**. El enlace $L_v$ es libre de triángulos, de grado mínimo dos. Hay una coloración binaria de sus aristas para la cual no se pueden colorear sus vértices de modo que ninguna arista tenga ambos extremos de su color. En efecto, colorear F menos v y restringir el resultado a $F[N_F(v)]$. Si se pudiese colorear cada vecino, se usaría su color en su arista con v. Se pueden añadir las demás aristas del enlace con colores arbitrarios. En particular el enlace no es bipartito y $d_v\ge8$ por el caso de hasta siete vértices, también verificado abajo.

Para $uv\in E(F)$ denotar por $c_{uv}$ el número de vecinos comunes en G. Escribir $a_v(u)$ para el grado de u en $L_v$ y $r_v(u)$ para el número de independencia en $L_v$ de los vértices fuera de la vecindad cerrada de u. El peso **enviado por v a u** es
$$ p_v(u)=c_{uv}+r_v(u)-4,\qquad b_v(u)=a_v(u)+r_v(u)-4\le p_v(u). $$
La cota que v conoce para el peso entrante es
$$ p_u(v)\ge w(a_v(u)),\qquad w(t)=t+h(7-t)-4,\quad
 h(s)=\#\{j\in\{1,3,6,9\}: j\le s\}. $$
En efecto, $a_u(v)\le c_{uv}$ y $r_u(v)\ge h(7-c_{uv})$ usando los valores elementales de Ramsey hasta $R(3,4)=9$. La función w es no decreciente.

## 2. Dos operaciones

Adaptamos la [estrella y el cuadrado](https://github.com/twinkevangelism/erdos-research/blob/main/problem151/order50/RECURRENCE.md) de trabajos previos. Para cuatro vértices A sea $I_y$ en cada $y\in A$ un conjunto independiente en la vecindad de y que incluye todos sus vecinos en A. Se exige que cada arista de y a $I_y$ esté en algún triángulo de G. Borrar A junto con los conjuntos $S_y=N_G(y)\setminus I_y$. A cualquier conjunto libre del subgrafo inducido restante se le pueden añadir los cuatro de A. Ningún triángulo con un vértice de A cabe y cada arista que lo toca tiene una extensión. Un coste total de a lo sumo 25 es por tanto imposible.

**Estrella.** Tomar una parte independiente J de $L_v$ y una terna $T\subseteq J$. Usar $A=\{v\}\cup T$, $I_v=J$. En cada $u\in T$ conservar v y un independiente que da $r_u(v)$. Los $c_{uv}$ vecinos comunes ya se borran en el centro. Con grado máximo 11 el coste es a lo sumo
$$4+11-|J|+\sum_{u\in T}(11-1-r_u(v)-c_{uv})
 =33-|J|-\sum_{u\in T}p_u(v).$$
Resulta la restricción simultánea
$$ |J|+\sum_{u\in T}p_u(v)\le7. \tag{1} $$

**Cuadrado.** Usar un ciclo de cuatro vértices de F, numerados cíclicamente, en una vecindad en F. Las diagonales faltan incluso en G. Sean $c_i$ los codegrados en G sobre las aristas $i,i+1$ y p el número de vértices de G que ven los cuatro. Tomar cotas inferiores $D_i\le d_i$. En cada esquina retener a sus dos vecinas y un independiente de tamaño al menos $h(D_i-2-c_{i-1}-c_i+p)$ entre los demás vecinos triangulares que no ven a ninguna de las dos. En efecto hay al menos $D_i$ vecinos triangulares en G y la intersección de los dos conjuntos de vecinos comunes tiene al menos p miembros. En los cuatro conjuntos borrados cada intersección consecutiva contiene los $c_i$ vecinos comunes. Un vértice que se borra j veces cubre a lo sumo $j-1$ intersecciones consecutivas salvo si $j=4$, en cuyo caso cubre cuatro. El coste es pues a lo sumo
$$ 40-\sum_i c_i-\sum_i h(D_i-2-c_{i-1}-c_i+p)+p. \tag{2} $$
Para $D=(9,9,8,8)$ y $c=(4,u,s,3)$ el máximo de (2) sobre $2\le u,s\le11$, $1\le p\le\min c_i$ vale 25. Para $D=(10,8,8,8)$ y los cuatro codegrados tres tampoco pasa de 25. Si todos los D valen ocho y los codegrados tres, sólo $p=2$ permite superar 25.

Cuando todos los enlaces $L_v$ son exactamente $F[N_F(v)]$ podemos emplear en (2) los codegrados y p de F. Sólo contamos los solapamientos de vecinos comunes de F. Los retenidos se toman en $N_F(i)$ y allí las adyacencias con las dos esquinas son idénticas en F y G. Aunque un punto borrado pertenezca a los cuatro conjuntos, sólo hace falta la corrección si se cuenta en las cuatro intersecciones de F.

## 3. Censo local

Para un enlace L deben pasar (1) los pesos de base $w(a)$ y debe existir la coloración inextensible de §1. Llamamos capacidad al mayor número de posiciones de grado tres y $b\le1$ cuyos pesos **entrantes** se pueden subir simultáneamente al menos a dos, dejando los demás en su cota de base y cumpliendo (1). Se obtiene la siguiente tabla.

| Orden | Sin triángulos, no bipartitos, grado mínimo dos | Pasan (1) con la base | Además, coloración inextensible |
|---|---:|---:|---:|
| 4–7 | 10 | sin filtro | 0 |
| 8 | 37 | 32 | 7 |
| 9 | 277 | 146 | 39 |
| 10 | 2470 | 324 | 140 |
| 11 | 29599 | 341 | 170 |

El [verificador](../../experiments/151/census.py) recorre estos grafos con geng de [nauty](https://pallini.di.uniroma1.it/). Sólo se identifican isomorfismos en la generación. La inextensibilidad se decide en [color.py](../../experiments/151/color.py) suprimiendo de un vector de bits todas las coloraciones de aristas compatibles con cada coloración de vértices. Para cada posición, su cota superior entrante en (1) se calcula dejando las demás en sus cotas inferiores. Los hechos del censo utilizados son los siguientes.

1. $E_v\le1$. Salvo para el grafo de Wagner W, ciclo de ocho con las cuatro diagonales opuestas, la capacidad no pasa de $\max(0,-E_v)$. Si $d_v=8$, cada posición de grado al menos cuatro tiene al menos dos vecinas de grado dos.
2. Si $a_v(u)\ge5$ entonces $b_v(u)\ge3$, y si es al menos seis entonces $b_v(u)\ge4$. Si $e_v\ge0$ se tiene $e_v=E_v$ por paridad. Se descartan los enlaces con alguna posición de grado cinco que sólo acepta dos o de grado seis o más que sólo acepta tres, porque en el otro extremo el grado de enlace es como mínimo el codegrado en F, aquí igual al grado de la posición.
3. Quedan dos enlaces de exceso uno. Los dos son de orden nueve, con un vértice u de grado cuatro y ocho de grado tres. Todas las cotas entrantes son exactamente las de base. En las cuatro posiciones x adyacentes a u se tiene $b_v(x)\ge2$.
4. En exceso cero quedan W, un enlace de orden ocho con grados $2,2,3,3,3,3,4,4$ y cuatro enlaces cúbicos de orden diez. En el segundo enlace cada posición de grado dos sólo ve grados cuatro, y las de grado cuatro no se ven entre sí. En los cúbicos de diez toda posición envía al menos dos y admite a lo sumo uno.

## 4. Compensación entre enlaces

Desde cada v de exceso $e_v=1$, marcar sus cuatro vecinos x comunes con u en F, usando u de §3.3. Cada x recibe peso al menos dos de v y devuelve a lo sumo uno. La posición de v en $L_x$ tiene grado al menos tres porque el codegrado en F es tres. No puede llegar a cuatro ya que $w(4)=2$. Así cada marca consume una unidad de la capacidad de x. Por el censo sólo puede tener $e_x\ge0$ si es W con $e_x=0$.

Si $d_u=8$, al menos dos de los x tienen codegrado dos con u en F. En efecto u tiene en $L_u$ la posición de v de grado al menos cuatro, pero en orden ocho el máximo entre los enlaces admitidos es cuatro y esa posición ve al menos dos grados dos. Luego al menos dos marcas van a exceso negativo.

Si $d_u\ge9$ y alguna marca recae sobre W con exceso cero, la arista vu está en un cuadrado de $L_x=F[N_F(x)]$, porque toda arista de W está en un cuadrado. En G tiene $c_{vu}=4$, ya que $p_u(v)\le2$ y con $d_u\ge9$ se tendría $c_{vu}+h(d_u-1-c_{vu})\ge7$ para $c_{vu}\ge5$. Toda arista en F entre v y otro vecino distinto de u tiene codegrado exactamente tres en G porque su peso entrante en v no pasa de uno. El cuadrado contradice (2) con $D=(9,9,8,8)$. Por tanto aquí todas las marcas van a exceso negativo.

Hay al menos dos marcas negativas por unidad de exceso positivo. Las recibidas en cualquier x negativo no pasan de $-e_x$. Para W con $e_x<0$ esto usa la capacidad dos y la paridad. La suma no negativa de los excesos obliga a que **todos sean cero**.

## 5. Igualdad

Ya $L_v=F[N_F(v)]$ en todas partes. En el segundo tipo de §3.4 escoger una posición x de grado dos y una u adyacente a ella. El codegrado de vx en F es dos y el de vu es cuatro. El enlace de x también debe ser del segundo tipo, con v de grado dos y por tanto u de grado cuatro. En el enlace de u los vértices v y x son adyacentes y ambos de grado cuatro, imposible.

Si v tiene grado diez, cualquier vecino suyo debe tener enlace W, por los pesos de §3.4. Hay un cuadrado por v en ese enlace. La segunda variante de (2), empleando F, da coste a lo sumo 25. Sólo queda W en todas partes y en cada cuadrado de cada enlace hay exactamente dos centros en F.

## 6. Cierre de la componente de Wagner

Damos el argumento para la condición de dos centros. La [clasificación previa](https://erdosproblemaday.com/day/151-k10-the-core-is-locally-wagner) trata todos los grafos conexos localmente W.

Fijar el centro o y nombrar su enlace $x_i$ en orden circular módulo ocho. Los cuatro cuadrados son $Q_i=\{x_i,x_{i+1},x_{i+4},x_{i+5}\}$, con índices i módulo cuatro. Sus segundos centros $a_i$ son vértices distintos fuera de la vecindad cerrada de o. En efecto, los vecinos de un vértice exterior en el enlace de o no pueden contener a un vértice junto con sus tres vecinos, pues en el enlace de éste tendríamos dos vértices con tres vecinos comunes. La unión de dos cuadrados consecutivos contiene tal estrella. En cuadrados opuestos la unión es todo el enlace.

En el enlace de $x_i$, los vecinos de o son $x_{i-1}, x_{i+4}, x_{i+1}$. Las dos parejas con $x_{i+4}$ comparten además los centros $a_{i-1},a_i$ respectivamente. En W sólo el vecino diagonal de o forma con ambos otros vecinos parejas con segundo vecino común. Así $x_{i+4}$ es el diagonal. Escribiendo el ciclo desde o en sentido hacia $x_{i+1}$ se obtiene
$$ o,\ x_{i+1},\ y_i,\ a_{i-1},\ x_{i+4},\ a_i,\ y_{i-1},\ x_{i-1}, $$
donde $y_i$ es el tercer vecino común de $x_i,x_{i+1}$ aparte de o y $a_i$. No puede estar en el enlace de o porque W no contiene triángulos. Ningún $a_j$ puede ser $y_i$, pues sólo $a_i$ entre los segundos centros puede ver esa pareja sin crear la estrella anterior. En detalle, un vecino adicional de un centro sobre $Q_j$ ve una esquina que ya tiene dos vecinos en $Q_j$, lo que formaría tal estrella. Los $y_i$ son distintos. Si $y_i=y_j$ para distancia uno, se contradice la lista de ocho vecinos distintos de la esquina intermedia. A distancia dos se verían cuatro vértices consecutivos y también se sería el tercero de la pareja intermedia, imposible por distancia uno. A distancia tres o cuatro se vería una pareja diagonal, cuyos tres vecinos comunes son o y los dos centros correspondientes.

En el enlace de $a_i$ el cuadrado $Q_i$ tiene como pares diagonales de W las parejas $x_i,x_{i+1}$ y $x_{i+4},x_{i+5}$. Esto se sigue del ciclo anterior visto en cada enlace de esquina, ya que los dos cuadrados que pasan por cualquier vecino comparten su diagonal. En detalle, al pasar del enlace de s al de t, los terceros vértices de los dos cuadrados por t en el primero que son vecinos de t determinan dos parejas en el segundo, cada una con segundo centro. El miembro común a las dos parejas es también el vecino diagonal de s en el enlace de t. El vecino de $x_j$ fuera del cuadrado en el enlace de $a_i$ se lee en la lista anterior. Para $j=i,i+1,i+4,i+5$ son respectivamente $y_{i-1},y_{i+1},y_{i+3},y_{i+5}$. En W los dos vecinos exteriores que corresponden a una pareja diagonal del cuadrado son adyacentes. En particular $y_{i-1}$ y $y_{i+1}$ son adyacentes.

Con esto están todas las aristas de [wagner.py](../../experiments/151/wagner.py). Cada uno de los 21 vértices ya tiene sus ocho vecinos. En el orden o, los ocho x, los cuatro a y los ocho y, empezando siempre en índice cero, una coloración propia es
$$0,\quad 1,2,1,2,3,1,2,3,\quad 0,4,0,4,\quad 0,4,3,1,0,3,1,2.$$
Coloreando entre clases según el ciclo de cinco y su complemento se evitan triángulos monocromáticos, contradiciendo la minimalidad de F.

## Reproducción y alcance

Ejecutar desde la raíz con Python 3 y la ruta al ejecutable geng de nauty 2.8.9.

~~~sh
python3 -B experiments/151/census.py ruta/a/geng
python3 -B experiments/151/check_alt.py ruta/a/geng
~~~

Se obtienen [los recuentos](../../experiments/151/census.txt) sin usar ningún listado previo de los enlaces. La prueba requiere la exhaustividad del generador de grafos. Los dos programas emplean el mismo generador, pero diferentes pruebas de bipartición, extensibilidad y restricciones locales. [Revisión del argumento](../review-151-cincuenta-tres.md), [segunda cuenta](../review-151-censo.md) y [cobertura de Lean](lean.md). No se afirma el caso con cliques de cuatro vértices ni la conjetura general.
