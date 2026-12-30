# Cuánta información de un intervalo exige el siguiente en Erdős 195

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 195](https://erdosproblemaday.com/problem/195). Se permiten los dos signos del paso. Se estudia el caso en que un intervalo entero aparece antes que un intervalo adyacente de la misma longitud. No se supone que sean bloques consecutivos de la lista. No sabemos forzar esta situación con longitudes crecientes en toda enumeración.

## El umbral y sus consecuencias

Sean $L=[-n,-1]\cap\mathbb Z$ y $R=[0,n-1]\cap\mathbb Z$. Fijemos un orden Q de R sin progresiones aritméticas de cuatro términos en el orden dado. Diremos que el par $a<b$ de L queda **determinado por Q** si
$$
 c=2b-a,\qquad d=3b-2a,\qquad 0\le c<d<n,\qquad c\prec_Q d .
$$
En cualquier orden que ponga L antes que R, respete Q y evite las progresiones ordenadas, tiene que aparecer b antes que a.

**Teorema.**

1. Para $n\ge20$ hay al menos un par determinado. Para $n\ge26$ hay al menos un par determinado con $b-a$ impar. Los dos umbrales son exactos.
2. Si $H=\lfloor n/26\rfloor$, hay al menos $\lceil H/2\rceil^2/13$ pares determinados de paso impar. Además, para cada potencia de dos $q\le H$ y cada clase módulo q hay un par determinado de esa clase con $(b-a)/q$ impar.
3. Supongamos que el orden de L es binario. Se compara por el primer bit diferente desde las unidades, con una preferencia elegida en cada nodo de residuos. Entonces Q, si es compatible, determina **todas** esas preferencias en los nodos módulo $q\le H$. Si $H\ge1$ y $2^k\le H<2^{k+1}$, cualquier colección de órdenes a la derecha que permita prolongar cada orden binario a la izquierda sin progresiones de cuatro términos debe contener al menos
$$
 2^{2^{k+1}-1}
$$
órdenes distintos. Cada orden binario de la izquierda admite de hecho alguna prolongación.

El conteo de pares vale también en sentido opuesto, invirtiendo el orden total y reflejando la recta por $x\mapsto-1-x$. Se puede aplicar en cualquier copia afín con paso entero no nulo, interpretando el enunciado en sus propias coordenadas.

## Dos verificaciones finitas

Si no hay par determinado en la clase de pasos considerada, invertir Q para obtener un orden S. Para todos los $0\le t<u<n$ hay que cumplir
$$
 u>2t,\quad 2u-3t\le n
 \quad\Longrightarrow\quad t\prec_S u.                         \tag{1}
$$
En la versión impar exigimos (1) sólo para $u-t$ impar. En efecto, si $c=t,d=u$, los puntos anteriores son $a=3t-2u,b=2t-u$. Las dos desigualdades del antecedente dicen exactamente que a y b pertenecen a L. Si $t\prec_Q u$ ese par quedaría determinado. Invertir un orden conserva la ausencia de progresiones de cuatro términos porque se admiten pasos de ambos signos.

El [programa de comprobación](../../experiments/boundary195.py) descarta la existencia de S para $n=20$ y para $n=26$ con la condición impar. No emplea bibliotecas externas. Comienza por (1) y conserva una relación estricta transitiva. Para cada progresión $(x_0,x_1,x_2,x_3)$ en R exige al menos una de las tres comparaciones $x_{i+1}\prec_S x_i$. Incluye tanto la progresión como su inversa. Si falta una sola posibilidad la añade. Si no queda ninguna, cierra la rama. Cuando dejan de aparecer consecuencias inmediatas elige una pareja incomparable de una condición pendiente y ramifica en las dos direcciones. Añadir $i\prec_S j$ consiste en relacionar cada predecesor de i, incluido i, con cada sucesor de j, incluido j. Ésta es la clausura transitiva porque i y j eran incomparables. Una rama que satisfaga ya todas las condiciones sería extensible a un orden lineal y provoca un fallo del programa.

La primera verificación termina con dos hojas de contradicción y la segunda con cinco. El cálculo se reproduce desde la raíz del proyecto.

~~~sh
python3 -E -s -B experiments/boundary195.py
~~~

Para 19, el siguiente S no contiene progresiones ordenadas de cuatro términos y cumple (1).

~~~
0 2 1 6 3 8 7 5 4 14 15 17 16 11 18 12 10 13 9
~~~

Para 25 funciona con la restricción a los pasos impares el siguiente S.

~~~
0 3 1 10 8 4 2 9 11 24 6 7 5 18 19 21 22 15 13 17 12 20 23 16 14
~~~

El programa invierte estos testigos y verifica por enumeración directa las condiciones originales para Q. Basta restringirlos para longitudes menores, pues se reducen ambos intervalos. También comprueba que en estos dos ejemplos no hay una terna ordenada en Q que pueda ser precedida por un punto de L para formar una progresión de cuatro. Con 19, cualquier orden de L sin progresiones ordenadas de tres términos puede ir seguido del mismo Q. Con 25, el testigo sólo acredita la ausencia de pares determinados de paso impar.

## Multiplicidad y niveles binarios

Para cada entero $1\le h\le H$ y cada $0\le r<h$, aplicar el umbral 26 al orden de la derecha en la copia $x\mapsto hx+r$ de $[-26,25]\cap\mathbb Z$. La parte negativa cae en L y la no negativa en R. Aparece un par determinado con $b-a=h j$ para algún j impar entre 1 y 25, y con $a\equiv b\equiv r\bmod h$. Si h es una potencia de dos, esto prueba la afirmación sobre los nodos.

Tomando sólo h impares obtenemos $\sum_{h\le H,\ h\ \mathrm{impar}}h=\lceil H/2\rceil^2$ elecciones. Un mismo par se cuenta a lo sumo 13 veces, pues para cada j posible la diferencia fija h y la clase de a fija r. Todos estos pares tienen paso impar.

Si el orden de L es binario, un par del nodo $r\bmod q$ cuya diferencia es q por un impar fija la preferencia en ese nodo, dado que b debe preceder a a. Si dos exigencias se contradicen no existe tal orden. Las elecciones hasta ese nivel son libres al construir el orden de L y todas se distinguen sobre L porque cada nodo contiene representantes de sus dos hijos. Hay $1+2+\cdots+2^k=2^{k+1}-1$ nodos en total. Dos elecciones diferentes no pueden compartir una misma prolongación Q. Por otro lado, extender el árbol a todos los enteros y usar en R el orden inverso de ese árbol funciona. Ninguna de las dos partes admite una terna ordenada, por alternancia de las dos ramas en el primer bit que cambia. En un reparto dos y dos, el primer par y el último tienen la misma orientación en el árbol, por lo que quedan comparados en sentidos opuestos entre las dos partes. Concluye la prueba.

## Procedencia y límites

Las [comparaciones forzadas de Thompson y Davis](https://github.com/1337isnot1337/solved-conjectures/blob/675654f67f240d08a3d9f348ec715cf3192c9b31/research/erdos-195-signed-monotone-progressions/PREFIX-STRUCTURE.md) explican la dirección de las obligaciones entre pares. El [trabajo de Roma-Shem, §5](https://github.com/Roma-Shem/erdos-195-partial-results/blob/main/notes/t2_analysis.md) excluye en la semirrecta el cociente dos entre una entrada anterior y otra posterior, con un término aditivo fijo permitido. En (1) aparece el mismo cociente, pero la restricción se trunca en $2u-3t\le n$ y también se estudia sólo en los pasos impares. Los [dos cortes de Montero Canete](https://github.com/mocca95/erdos-195-inversions/blob/main/nested.tex) motivan estudiar intervalos en la enumeración. La [estimación de López Sanz](https://github.com/llopez-s/erdos-195-finite-cuts/blob/117e86e34bdf0d7450e4880d80aade58e8456172/note.md) trata ternas en la cola o progresiones que cruzan un prefijo arbitrario. Aquí basta una separación de dos intervalos adyacentes. Ninguna parte de la prueba deduce la existencia de esa separación en toda enumeración ni descarta una elección de Q adaptada a cada L.

## Antecedentes de la segunda vuelta, 30 de diciembre de 2026 UTC

Esta sección conserva íntegro el resultado anterior sobre intervalos. A las 00:28–00:31 revisé [el estado del problema](https://erdosproblems.ai/wiki/problems/additive_combinatorics/E0195), [Prizmic](https://www.alphaxiv.org/abs/2612.erdos-195-density-one), [la guía de transferencias](https://erdosproblems.ai/wiki/research/arithmetic_construction_interfaces/progression_transfers) y los dieciocho informes de la carpeta local de dictámenes. Consultas «Erdős 195», «one-sided», «anchor», «ancestor cone», «4-AP», «omega order», «safe prefixes», «Rosales», «Thompson», «Prizmic», «greedy» y «nested». La disyuntiva tres o cuatro se mantiene abierta en las fuentes inspeccionadas.

* [2a55xr](https://erdosproblemaday.com/submission/2a55xr) y su revisión [8qc3x6](https://erdosproblemaday.com/submission/8qc3x6) incluyen ya las obligaciones inducidas por parejas de etiquetas del prefijo, aciclicidad, la necesidad de incluir toda la ascendencia de la siguiente meta y una caracterización por bloques. Esto impide contar la clausura finita en un corte como un resultado nuevo. [paqnjz](https://erdosproblemaday.com/submission/paqnjz) y [npbfr7](https://erdosproblemaday.com/submission/npbfr7) excluyen extensiones de órdenes específicos y varias familias automáticas. [pvdzm4](https://erdosproblemaday.com/submission/pvdzm4) estudia mínimos de órdenes fijos y la alternancia de preferencias. [ta68hj](https://erdosproblemaday.com/submission/ta68hj) utiliza tiempo bilateral.
* Los informes [mzs8b5](https://erdosproblemaday.com/submission/mzs8b5), [3v5r6v](https://erdosproblemaday.com/submission/3v5r6v), [jwvzwy](https://erdosproblemaday.com/submission/jwvzwy) y [vgyc36](https://erdosproblemaday.com/submission/vgyc36) se revisaron para las cotas de rango y las formalizaciones. [yfgd3e](https://erdosproblemaday.com/submission/yfgd3e), [25s5dg](https://erdosproblemaday.com/submission/25s5dg), [3zs7hv](https://erdosproblemaday.com/submission/3zs7hv), [bejgce](https://erdosproblemaday.com/submission/bejgce), [6vttne](https://erdosproblemaday.com/submission/6vttne), [nncm7g](https://erdosproblemaday.com/submission/nncm7g), [866f5a](https://erdosproblemaday.com/submission/866f5a) y [mjg9ve](https://erdosproblemaday.com/submission/mjg9ve) estudian escalas, cortes, reflexiones e inversiones forzadas.
* Las notas internas sobre [dos](dos-anclas.md), [tres](tres-anclas.md) y [seis](dobles.md) anclas tempranas fuerzan densidades de dobles invertidos sin impedir que cada etiqueta tenga tiempo finito. [Siete](anidados.md) y [nueve](pasado.md) clases facilitan órdenes auxiliares prolongables con cadenas infinitas al límite. La meta siguiente es controlar las obligaciones que aún no se ven en el corte y dar tiempos finitos de entrada sin fijar órdenes auxiliares en todas las etapas.

### Proyecciones y comparaciones cíclicas

Consultas del 30 de diciembre 00:32–00:39 UTC sobre «4-AP-free», «obligation graph», «precedence», «tournament», «asymmetric sums of dilates», «A+2B», «Katz–Tao», «slopes», «rational complexity» y «sum-difference exponents». [8qc3x6](https://erdosproblemaday.com/submission/8qc3x6) ya ofrece instancias que no funcionan con el puro cono obligatorio. [Tao (1.1)](https://arxiv.org/pdf/2511.15135) da la formulación de la constante entrópica y explica los antecedentes de Katz y Tao. Véanse también las páginas de [optimización de cuatro pendientes](https://teorth.github.io/optimizationproblems/constants/3c.html) y [Kakeya aritmético](https://google-deepmind.github.io/alphaevolve_repository_of_problems/problems/30.html). No encontré el uso de esta desigualdad para controlar esperas en 195. Lo que se añade es [un mínimo exacto](demora.md) y [la transferencia](proyecciones.md), asegurando siempre que la meta admite pasado finito. La obtención de potencias por productos y clases de tipos usa el método estándar y no se reclama la novedad del exponente numérico para sumas y diferencias.

### Preparación del giro a dos signos

30 de diciembre, 00:48–00:49 UTC. Se revisaron de nuevo las 18 fichas públicas con «two rays», «opposite signs», «doubling», «mixed signs», «opposing», «mutual rescue», «three anchors» y «inversion». La búsqueda de variantes abiertas remite además a [Roma-Shem](https://github.com/Roma-Shem/erdos-195-partial-results/blob/main/notes/t2_analysis.md), que ya da las reglas F1 y F2 y la involución de parejas alejadas, y a [Iro007](https://github.com/Iro007/erdos-problem-195) sobre órdenes de mínimo fijo. [YFGD3E](https://erdosproblemaday.com/submission/yfgd3e) trata inversiones de gran cociente sin fijar signo. [866F5A](https://erdosproblemaday.com/submission/866f5a) trata ternas en ambos lados y comparaciones opuestas bajo hipótesis adicionales. [NNCM7G](https://erdosproblemaday.com/submission/nncm7g) fuerza desfases de ocupación en cada semirrecta. [MJG9VE](https://erdosproblemaday.com/submission/mjg9ve) ya ofrece comparaciones de sentidos opuestos en un corte. [6vttne](https://erdosproblemaday.com/submission/6vttne) y [25s5dg](https://erdosproblemaday.com/submission/25s5dg) estudian ternas en continuaciones de prefijos cubiertos.

No se deben atribuir dos inclusiones al mismo corte. El [argumento previo](simultaneas.md) da densidad de inversiones simultáneas condicionada a escasez de ternas en una semirrecta. [Tres anclas](tres-anclas.md) ya da densidad positiva de dobles invertidos con anclas de cualquier bloque de tres. El objetivo es acoplar las dos semirrectas sin suponer que hay pocas ternas ni que los prefijos cubren intervalos a velocidad controlada.

Para [relevo](relevo.md) se contrastó asimismo la regla (C) de [Roma-Shem, §10](https://github.com/Roma-Shem/erdos-195-partial-results/blob/main/notes/t2_analysis.md), que ya aísla la inversión simultánea y el requisito de llegada del otro signo para una inversión aislada. La consulta «Hales–Jewett density IP finite progressions», «mutual rescue», «simultaneous inversion» y «both rays» llevó al [teorema de Furstenberg y Katznelson en la prueba de Polymath](https://arxiv.org/abs/0910.3926). Se usa sólo el enunciado de existencia para un alfabeto fijo. La deducción a comprobar es la progresión completa con un único paso en el corte de una proporción de los dobles, no la disyunción para un par.

[Espejo](espejo.md) usa el mismo antecedente de Roma-Shem, el recuento de relevo y la prueba finita de [semirrecta](semirrecta.md). En esta aplicación basta el teorema de Szemerédi de longitud cuatro para sincronizar 601 diferencias por muestreo de traslaciones independientes. La distinción con [NNCM7G](https://erdosproblemaday.com/submission/nncm7g) es que se indican predecesores reflejados en un único corte con agujeros en ambas franjas, o inversiones simultáneas cuadráticas. [866F5A](https://erdosproblemaday.com/submission/866f5a) controla ternas en radios extraídos mediante tiempo de cobertura. Aquí se trabaja en cada escala grande sin trasladar la escasez de ternas de una semirrecta a la otra.

### Comparaciones comprimidas y eliminación

30 de diciembre, 01:07–01:10 UTC. Búsquedas «ordered triangle arithmetic removal», «matching», «ordered sum-free sets», «Fourier order additive combinatorics» y búsqueda textual en las 18 fichas del 195. [Kim y Oum](https://arxiv.org/abs/1708.07263) piden $i\le j\le k$ en las tres listas sobre potencias de un cuerpo fijo. [Fox y Lovász](https://arxiv.org/abs/1612.04172) estudian la eliminación de triángulos aritméticos en espacios vectoriales. La eliminación para [grafos ordenados](https://arxiv.org/abs/2110.03577) distingue los vértices de un grafo, frente a los tiempos asociados aquí a etiquetas aditivas. Para la condición de sólo dos índices sobre enteros uso [el lema triangular robusto del 84](../84/triangular.md). Para el cruce de signos sigo la regla de [Roma-Shem, §10](https://github.com/Roma-Shem/erdos-195-partial-results/blob/main/notes/t2_analysis.md). [866F5A](https://erdosproblemaday.com/submission/866f5a) y [NNCM7G](https://erdosproblemaday.com/submission/nncm7g) son antecedentes de dispersión y ocupación por rangos. El problema adicional es obtener prohibiciones uniformes aun en familias disjuntas de tamaño lineal con comparaciones a distancia temporal sublineal.

En la parte de ejemplos del mismo giro se reutilizó la regla de [prolongación de prefijos](ciclos.md#1-regla-para-prolongar) y la idea de clases encajadas en [anidados](anidados.md), frente a las obstrucciones de Davis a dos colas de la [nota mixta](mixto.md). La especificidad que se comprueba aquí es el empaquetado simultáneo de excepciones disjuntas, a todas las escalas, de coste lineal incluso con un tramo inicial fijo prescrito como conjunto.

### Solapes de anillos y copias de una semirrecta

30 de diciembre, 01:17–01:19 UTC. Búsqueda «arithmetic listing progression every annulus triples Montero crossing inversion interval shells», «Kendall», «same ray», «inward triples», «local». Revisados los 18 registros de 195 y consultado el [análisis de Montero de ternas entrantes](https://github.com/mocca95/erdos-195-inversions/blob/main/outward/anchors.md), sobre intervalos iniciales y proyecciones a clases. [866F5A](https://erdosproblemaday.com/submission/866f5a) estudia ventanas simétricas y la escasez en las dos semirrectas. [2A55XR](https://erdosproblemaday.com/submission/2a55xr) trata construcciones por bloques de signos alternados. No vi el transporte cuantitativo de la distancia de Kendall a través de intervalos que se solapan en la mitad. El insumo de orden binario en intervalos fijos es [doble radio](doble-radio.md) y la incompatibilidad con enumeración se toma de [simultáneas](simultaneas.md). El objetivo es excluir aproximaciones a las comparaciones de (1) para casi todos los puntos de anillos de razón arbitrariamente próxima a uno, sin fijar el desplazamiento entre anillos.

### Copias de un período completo

30 de diciembre, 01:25 UTC. Búsqueda «odd cyclic group permutation count monotone arithmetic progressions order every permutation odd modulus 3AP», «Davis Entringer avoidable permutation abelian groups cyclic odd». Se consultaron las referencias al [artículo de Davis y coautores](https://fanchung.ucsd.edu/ron/papers/77_06_no_long_aps.pdf) y a [permutaciones que evitan patrones aritméticos](https://geodesic.mathdoc.fr/articles/10.37236/1792/). La alternancia cualitativa en un ciclo impar sin ternas es inmediata. Se deduce su versión de densidad de la [separación por paridades](kendall.md#2-la-separación-cualitativa-que-se-usa), sin reclamar prioridad para ese paso. La cuestión particular es distinguir exactamente los pasos de cuatro copias que admiten inversiones simultáneas casi completas en una sola dirección y coste global subcuadrático. La ausencia de progreso modular en la búsqueda no acredita novedad exhaustiva.

### Último giro, fases digitales y memoria

30 de diciembre, 01:27–01:29 UTC. Consultas «Erdős 195 finite state transducer», «automatic omega order», «dilation invariant», «mixed radix», «four AP permutation», «two tails», «Ho» y «Thompson», junto con revisión textual de las 18 fichas públicas. [Ho](https://arxiv.org/abs/2609.12780) y [la alternativa](https://hexagonmath.org/pdf/2611.00785v1) se ocupan del problema unilateral sobre naturales. [PVDZM4](https://erdosproblemaday.com/submission/pvdzm4) ya excluye completar por mínimo fijo y trata preferencias binarias alternantes. [PAQNJZ](https://erdosproblemaday.com/submission/paqnjz) y [NPBFR7](https://erdosproblemaday.com/submission/npbfr7) tratan las extensiones de Ho, los predecesores simétricos y los autómatas de estados pequeños. Este último certificado alcanza cinco estados en base binaria con cabecera de signos, siete en base menos dos y cinco en menos tres y menos cuatro. No repetir esa tabla.

[YFGD3E](https://erdosproblemaday.com/submission/yfgd3e) ya excluye una razón de inversión algo mayor que $131/26$, y describe órdenes con retraso arbitrariamente lento con un número finito de cuaternas por cada valoración y sin cincos. [3V5R6V](https://erdosproblemaday.com/submission/3v5r6v) y [JWVZWY](https://erdosproblemaday.com/submission/jwvzwy) tratan tiempo de cobertura y no una cota en cada comparación. [MJG9VE](https://erdosproblemaday.com/submission/mjg9ve) impide elegir un hijo preferente en ambos signos en todos los cortes. [Roma-Shem §11](https://github.com/Roma-Shem/erdos-195-partial-results/blob/main/notes/t2_analysis.md) ya probó la búsqueda por parejas $x,-1-x$ y posiciones de signo opuesto según fases. La meta siguiente es transferir comparaciones mediante bloques de dígitos separados o estados asociados a los dos signos que cambien al pasar de escala.

Se añade [Prizmic, 22 de diciembre](https://www.alphaxiv.org/abs/2612.erdos-195-density-one), que obtiene todas las no negativas y un conjunto de densidad uno de negativas, con criterios locales de omisión por celdas y ventanas $(K,4K]$. El resumen también anuncia que para esos criterios y la primera semirrecta completa la suma de los recíprocos de las magnitudes omitidas debe divergir. No tomar una construcción con omisiones sublineales como un cierre ni como mejora de densidad.

30 de diciembre, 01:34–01:37 UTC. Relectura de [Montero Cañete, teorema 4 y corolario de cobertura](https://raw.githubusercontent.com/mocca95/erdos-195-inversions/main/nested.tex), [dictamen 3zs7hv](https://erdosproblemaday.com/submission/3zs7hv) y [resultados reunidos del 27 de diciembre](https://github.com/mocca95/erdos-195-inversions). El teorema excluye ya cobertura lineal cuando los rectángulos de tiempos y magnitudes convergen al mismo perfil al dividir por dos. La aproximación de los rangos por dos funciones de fases lineales y la obstrucción de dos dilataciones también son antecedentes, pero no se emplean aquí. Las búsquedas «automatic permutation limit permuton», «automatic order comparator», «synchronizing finite automata», «finite state Erdos 195 Markov» y «automatic sequences weights» condujeron a [Volkov](https://www.mathnet.ru/eng/rm10005) y al [artículo de Konieczny](https://jakubmichalkonieczny.wordpress.com/wp-content/uploads/2019/12/00-main.pdf). No encontré el criterio por productos con una etiqueta común que se estudia a continuación. Se usa el teorema de Montero, no se reivindica de nuevo el argumento de rectángulos.

30 de diciembre, 01:41–01:44 UTC. Para los bloques automáticos se contrastaron los «alternating shells» de [2a55xr](https://erdosproblemaday.com/submission/2a55xr) y los dieciocho dictámenes buscando «interval block», «consecutive», «3-free», «shell», además de [los antecedentes de Davis para bloques binarios](https://github.com/1337isnot1337/solved-conjectures/blob/675654f67f240d08a3d9f348ec715cf3192c9b31/research/erdos-195-signed-monotone-progressions/REFLECTION.md). Allí se prueban tamaños de bloques alternados en ambos signos o se requiere compatibilidad entre órdenes binarios. En [ventana](ventana.md) se aplican dos cortes sobre una sola progresión de índices, con orden de tres partes y sin exigir compatibilidad ni que haya más bloques. Se cuenta el defecto por valoraciones. La alternancia de comparaciones vecinas y la regla de reflexión vienen de [Montero y Sharma, explicación en Kendall §2](kendall.md#2-la-separación-cualitativa-que-se-usa).
