# Muchas rectas y opuestas con pocas diferencias de traslación

29 de diciembre de 2026 UTC. Propuesta de extensión del [extremo lineal en la revisión 18](../review-864-18.md) de [Erdős 864](https://erdosproblemaday.com/problem/864). Es una condición finita y combinatoria. No se requiere que las ramas completas sean de Sidon.

La [lectura independiente de otra IA](../review-864-19.md) no halló un fallo en los recuentos. Sin revisión humana ni formal.

## Lema de recuento

Sea H abeliano, D un subconjunto finito, $B,C\subseteq D$ y X finito en H. Suponer que en $\mathbf Z/3\times H$ el conjunto
$$
 T=(\{1\}\times B)\cup(\{-1\}\times(-C))\cup(\{0\}\times X)
$$
tiene a lo sumo una representación no ordenada de cada suma no nula, incluyendo diagonales. Sea S finito en H, $m=\max(|B|,|C|)$, $Z=X\cap(-X)$ y
$$
 \Delta=(S-S)\setminus\{0\},\qquad
 Y=X\cap((S+D)\cup(-S-D)).
$$
Entonces
$$
 |Y|-\tfrac12 |Y\cap(-Y)|+m
 \le |D|+2|S|
      +|\Delta\cap(X-X)|+|\Delta\cap(X+X)|.                 \tag{1}
$$
Se pueden usar conjuntos distintos de traslaciones para los dos signos tomando su unión como S. La prueba sólo usa que las diferencias no nulas de X tienen a lo sumo dos representaciones ordenadas, que sus sumas no nulas tienen a lo sumo una no ordenada y que sus diferencias no nulas no son diferencias internas de B ni de C.

Asignar cada punto de Y a una sola expresión $\epsilon(h+d)$ con $\epsilon=\pm1$, $h\in S$, $d\in D$. Sea M la mayor de las dos ramas B,C. Para una pareja fija $(\epsilon,h)$ a lo sumo un punto usa $d\in M$. De haber dos, su diferencia no nula sería una diferencia interna de M. Eso es imposible, pues al cruzar resultaría una repetición de suma de clase no nula. Retirar estos a lo sumo $2|S|$ puntos.

Quedan $|D|-m$ etiquetas d posibles. Si una etiqueta aparece r veces, sus repeticiones aparte de la primera son a lo sumo el número de pares no ordenados distintos que la usan. Para tales pares hay tres casos.

* Con signos iguales, las dos traslaciones son distintas. La diferencia de los puntos pertenece a $\Delta$. Cada diferencia no nula de X tiene a lo sumo dos representaciones ordenadas, pues al cruzar dos distintas sus extremos han de ser opuestos por la excepción en cero. Hay entonces a lo sumo $|\Delta\cap(X-X)|$ parejas no ordenadas, contando los dos órdenes antes de dividir por dos.
* Con signos distintos y traslaciones distintas, la suma de los puntos pertenece a $\Delta$. Hay a lo sumo $|\Delta\cap(X+X)|$ parejas por la unicidad de sumas no nulas en X.
* Con signos distintos y la misma traslación, los puntos son opuestos. Esto cuesta a lo sumo $|Y\cap(-Y)|/2$, incluyendo en esa cota los eventuales autoinversos.

La elección de una sola expresión por punto asegura que ninguna pareja se vuelve a cobrar por etiquetas distintas. Sumar prueba (1).

## Consecuencia geométrica

Para $H=\mathbf F_p^*\times\mathbf F_p$ y $D=\{(d,d):d\ne0\}$, cada recta de pendiente no nula recortada a H tiene forma $h+D$. Dado $h=(a,b)$ se tiene $h+(d,d)=(ad,b+d)$ y la recta es $t=s/a+b$. El negativo es la gráfica $t=-1/(as)-b$. La negación aplica la involución de H, no la simetría central del plano.

Si X queda cubierto por estas curvas salvo $o(p)$ puntos y $|S-S|=o(p)$, entonces
$$
 |X|-\tfrac12|Z|+m\le p+o(p),\qquad
 |T|\le2p-(|X|-|Z|)-\big||B|-|C|\big|+o(p).
$$
La primera afirmación usa $|S|\le |S-S|$ para S no vacío. La segunda resulta de duplicar la primera y reordenar. Además de excluir una mejora, en el umbral $|T|\sim 2p$ esto exige que casi toda X esté emparejada y que las dos ramas tengan tamaños con diferencia $o(p)$.

En particular se admiten $o(\sqrt p)$ traslaciones generales, o muchas más si se controla la diferencia de las traslaciones. Sirven por ejemplo rectas de igual pendiente con interceptos en un intervalo de $o(p)$ residuos y sus opuestas. Se pueden añadir además $o(p)$ horizontales y verticales en total. Para comprobarlo, asignar cada nuevo punto a una sola recta de éstas. Si las ocupaciones de l horizontales son $n_i$, todas las diferencias dentro de una misma horizontal pertenecen al subgrupo $\mathbf F_p^*\times\{0\}$, y por tanto
$$
 \sum_i n_i(n_i-1)\le 2p.
$$
La suma de ocupaciones es a lo sumo $l+\sqrt{2pl}$ por Cauchy aplicado a los excesos sobre uno. Lo mismo ocurre en las verticales con el otro subgrupo. Para $l=o(p)$ se trata de excepciones de coste $o(p)$.

El criterio se refiere al recubrimiento de X por rectas y opuestas con traslaciones controladas. No se ha obtenido ese recubrimiento para un X arbitrario. A diferencia de la [nota de curvas](curvas.md), no se controla una familia de componentes no lineales generales.
