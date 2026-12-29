# Densidad de inversiones simultáneas a partir de una sola semirrecta

Resultado parcial para [Erdős 195](https://erdosproblemaday.com/problem/195). Daniel Alegria Lino, con intervención de IA descrita en el índice. 29 de diciembre de 2026 UTC.

Sea $\prec$ el orden de una biyección de los naturales a los enteros. Se supone que ninguna progresión aritmética de cuatro términos de paso no nulo aparece en orden, con cualquiera de los dos signos. Para $x,z>0$ llamaremos simultáneas a las dos inversiones
$$
 2x+z\prec x,\qquad -(2z+x)\prec -z .                              \tag{1}
$$
Es la configuración de [Roma-Shem, sección 10](https://github.com/Roma-Shem/erdos-195-partial-results/blob/main/notes/t2_analysis.md) denominada *mutual rescue*. Los dos extremos de la progresión anteceden cada uno a su vecino interior. Puede aparecer independientemente de cuál de los dos centros se visite primero. El problema pregunta por la posibilidad de evitar todas las progresiones ordenadas de cuatro, no por evitar (1).

## Teorema

Supóngase que en $[1,n]$ hay $o(n^2)$ ternas aritméticas en orden cuyo paso no es múltiplo de ocho, al tender n a infinito por **todos** los enteros. Entonces, para radios R arbitrariamente grandes, hay $\gg R^2$ pares distintos que cumplen (1) con
$$
 x,z\ge R/64,\qquad 2x+z,2z+x\le R,\qquad 4\nmid x+z .
$$
Vale lo mismo con la hipótesis en los negativos, por reflexión. No se exige ninguna cota del número de ternas en la otra semirrecta. Se puede aplicar el resultado al orden inducido en una progresión aritmética bilateral, eligiendo cualquier origen, **si se verifica la hipótesis en las propias coordenadas de esa progresión**. Con paso ocho, por ejemplo, la hipótesis original sobre la divisibilidad de los pasos no implica la correspondiente en las coordenadas nuevas.

También basta suponer que en los positivos son $o(n^2)$ las ternas aritméticas en orden de paso **negativo**, contadas con todos los pasos. Esto es una consecuencia del resultado de [Montero Canete sobre anclas acotadas](https://github.com/mocca95/erdos-195-inversions/blob/main/outward/anchors.md) que bajo evitación de cuatro da entonces la misma cota para el paso positivo.

## El orden de la primera semirrecta

Usamos el argumento de separación de paridades de [Montero Canete, secciones 2, 3 y 9](https://github.com/mocca95/erdos-195-inversions/blob/main/centre.tex). Precisamos el fragmento necesario. Bajo la hipótesis de las ternas, existe una clase H módulo cuatro tal que en $[1,n]$, tras retirar $o(n)$ valores, el orden empieza por los de H, sigue por los de $H+2$, y termina por los de la paridad opuesta a H. No hace falta separar estos últimos.

En efecto, el argumento de la sección 3 aplicado a las paridades de $[1,n]$ sólo usa ternas en $[1,2n]$ de paso impar o dos veces impar. El reflejo del menor de dos puntos en el mayor queda en dicho intervalo. Las líneas muestreadas tienen paso impar q y se descartan las que llevan ternas de paso q por un impar o de paso $\pm 2q$. En cada una de las líneas restantes las comparaciones de vecinos alternan y la regla de paridad se prolonga a distancias impares que admiten reflexión. Si hiciera falta eliminar una proporción fija para separar las paridades, las dos estimaciones de muestreo de la sección 2 darían una línea restante que encuentra a la vez los grupos primeros y últimos de ambas paridades, en contradicción con esa regla. Es precisamente el uso en una semirrecta al inicio de la prueba de la sección 9. El orden de las dos paridades se estabiliza al solapar n con $n+1$, puesto que después de ambas eliminaciones siguen quedando valores de cada paridad. Repitiendo en la primera paridad, en coordenadas de paso dos, sólo se requieren además ternas de paso cuatro por un impar. Esto prueba la afirmación. Denotaremos por $D_n$ un conjunto de excepciones para ese orden en tres partes.

## Un centro con un cuarto de los positivos por delante

Se toma un entero grande J. Elegir $L_J/J\to\infty$ tan despacio que $|D_{L_J}|=o(J)$. Por ejemplo, con $e_J=\max(1/J,\sup_{n\ge J}|D_n|/n)$ se puede usar $L_J=\lfloor J/\sqrt{e_J}\rfloor$. Elegir $1\le b\le J$ fuera de $D_{L_J}$ y de paridad opuesta a H. Entre los valores de $[1,L_J]$ de la paridad de H, al menos $L_J/2-o(J)-1$ preceden a b. Sea N el primer entero desde $L_J$ para el que el número de predecesores de b de esa paridad en todo $[1,N]$ sea a lo sumo $N/4$. Existe porque b tiene pasado finito. Por el primer cruce, el número es $N/4+O(1)$ y $b=o(N)$.

Entre los números de la paridad de H en $[1,N]$ los predecesores de b coinciden con H salvo $o(N)$ valores. En efecto, fuera de $D_N$ forman un segmento inicial de dos clases de tamaño $N/4+o(N)$ cada una. No importa que b pueda pertenecer ahora a $D_N$. Ésta es la elección de escala de Montero Canete con un cuarto en vez de un octavo.

## Dos clases de reflejos

Poner
$$
 W=\{w\in[N/4,N/2]\cap\mathbb Z:-w\equiv H+2\pmod4\},\quad
 Z=\{z\in[N/32,N/16]\cap\mathbb Z:-z\equiv H\pmod4\}.
$$
Como $2b-H\equiv H+2\pmod4$, para casi todo w de W se tiene $2b+w\prec b$ y para casi todo z de Z se tiene
$$
 b\prec 2b+z\prec 3b+2z .
$$
En toda la demostración, «casi todo» en una variable permite $o(N)$ excepciones. La última comparación usa la prioridad de la paridad de H en los positivos. La ausencia de la progresión $(-z,b,2b+z,3b+2z)$ fuerza por tanto $b\prec -z$ para casi todo z de Z.

**Primer caso.** Hay al menos $N/10000$ valores de W con $-w\prec b$. Al combinarlos con los z anteriores resulta $-w\prec -z$. Tomar
$$
 x=w-2z,\qquad 2x+z=2w-3z .
$$
El primero pertenece a $H+2$ y el segundo a H. Salvo $o(N^2)$ pares, el segundo precede al primero. En efecto, para z fijo cada expresión es inyectiva en w y sólo hay $o(N)$ excepciones por expresión. Se obtiene (1) porque $2z+x=w$. Los pares $(x,z)$ recuperan w. Además $x+z=w-z\equiv 2\pmod4$.

**Segundo caso.** Hay menos de $N/10000$ valores de W con $-w\prec b$. Salvo esos y $o(N)$ valores adicionales, todos los w de W cumplen
$$
 2b+w\prec b\prec -w,\qquad -(2w+b)\prec -w .                     \tag{2}
$$
La última inversión la fuerza la progresión con los tres primeros términos indicados.

Tomar $w_0\in W\cap[N/4,3N/8]$ y d múltiplo de cuatro en $[N/32,N/24]$. Los cuatro valores $w_i=w_0+id$, $0\le i\le3$, pertenecen a W. Por cada d hay al menos $N/32-O(1)$ inicios, de los que perdemos a lo sumo $4N/10000+o(N)$ para que (2) se cumpla en los cuatro puntos. Hay $\gg N^2$ progresiones supervivientes. Como las cuatro etiquetas negativas no pueden aparecer en orden de magnitud creciente, en cada progresión hay un par contiguo $v,w=v+d$ con $-w\prec-v$. Un mismo par sirve a lo sumo para tres progresiones. Por (2),
$$
 -(2w+b)\prec-w\prec-v .
$$
Poner ahora
$$
 z=v,\qquad x=2w+b-2v=b+2d,\qquad 2x+z=2b+4d+v .
$$
El número x tiene la paridad de b y $2x+z$ la de H. Luego $2x+z\prec x$ salvo $o(N^2)$ pares, pues fijado v cada una de las expresiones es inyectiva en d. Aquí $2z+x=2w+b$ y $x+z$ es impar. De $(x,z)$ se recupera $(v,w)$.

En ambos casos todos los positivos usados en las comparaciones de prioridad están en $[1,N]$ para N grande. Con $R=2N$ los cuatro términos de (1) están en $[-R,R]$ y $x,z\ge R/64$. Se obtiene la cota anunciada. ∎

## Qué queda por decidir

Sin contar con la hipótesis de escasez, la conclusión es una alternativa. En toda enumeración que evite los cuatros, o bien (1) se da con densidad cuadrática en los radios descritos o bien **cada** semirrecta tiene ternas de paso entrante con densidad cuadrática a lo largo de una sucesión de radios. Las sucesiones pueden ser diferentes. Una inversión simultánea ya impide el orden prohibido en esa progresión, así que para excluirla haría falta explotar progresiones distintas.

El [control aritmético](../../experiments/195/paired.py) verifica clases, cotas y multiplicidades de las sustituciones. El paso asintótico es una demostración escrita, independiente del programa.
