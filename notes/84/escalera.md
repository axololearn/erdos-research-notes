# Escaleras con una conexión entre esquinas opuestas

29 de diciembre de 2026 UTC. Propuesta parcial para [Erdős 84](fuentes.md). Se intenta codificar longitudes de ciclos en un bloque grande de dos terminales. Las longitudes de los ciclos que utilizan el cierre resultan demasiado estructuradas. Además excluyen el caso de igualdad en la cuenta exponencial de las longitudes restantes.

## 1. Familia y resultado

Tomar dos caminos disjuntos llamados carriles, y r peldaños de una arista que unen sus vértices. Los peldaños tienen sus extremos estrictamente ordenados del primero al último en ambos carriles, en el mismo sentido. Unir mediante un camino adicional, internamente disjunto de todo lo anterior, el extremo inicial del primer carril con el extremo final del segundo. El camino adicional, llamado cierre, tiene longitud positiva arbitraria. Se pueden dejar vértices aislados hasta completar n. Se consideran grafos simples.

**Proposición.** Para alguna constante $c>0$ y todo n suficientemente grande, el número de conjuntos distintos de longitudes de ciclos simples de estos grafos es a lo sumo
$$
                         2^{(1/2-c)n}.
$$
Los ciclos que usan el cierre, por sí solos, admiten a lo sumo
$$
                         2^{O(n^{3/4}\log n)}
$$
conjuntos de longitudes. No se afirma una cota para todos los grafos del problema.

Para $r\le1$ hay a lo sumo un ciclo. Para $r\ge2$ numerar los peldaños de 0 a $r-1$. Escribir $a_i,b_i\ge1$ para el número de aristas entre los peldaños $i-1,i$ en el primer y segundo carril, $1\le i<r$. Sean $w_i=a_i+b_i$, $d_0=0$, $d_i=\sum_{j=1}^i w_j$, $S=\{d_0,\ldots,d_{r-1}\}$. Así $S\subseteq[0,n-2]$ sin dos enteros consecutivos.

Sin el cierre los ciclos utilizan dos peldaños y los dos tramos de carril entre ellos. En efecto, cada corte entre peldaños consecutivos contiene dos aristas al ignorar las subdivisiones forzadas. Un ciclo que cruce el corte las usa ambas. En todo peldaño interior del intervalo atravesado los dos carriles ya tienen grado dos, y sólo se puede volver de uno a otro en los extremos. El registro correspondiente es
$$
              2+D(S),\qquad D(S)=\{v-u:u,v\in S,\ v>u\}.
$$

Los ciclos con cierre recorren un camino entre las dos esquinas. Cada corte anterior separa las esquinas y se atraviesa exactamente una vez. Elegir un bit $e_i$ por corte, 0 para el primer carril y 1 para el segundo, y fijar $e_0=0,e_r=1$. Se usan precisamente los peldaños donde cambia el bit. Recíprocamente toda palabra da un camino simple. La longitud es
$$
 L(e)=L_0+\sum_{i=1}^{r-1}\big((1-e_i)a_i+e_i b_i\big)
                   +\sum_{i=0}^{r-1}[e_i\ne e_{i+1}],            \tag{1}
$$
donde $L_0$ incluye el cierre y las prolongaciones fijas de las esquinas hasta el primer y último peldaño. Llamar T al conjunto de estas longitudes. El registro completo es $(2+D(S))\cup T$.

## 2. Progresiones dentro de T

Considerar bloques disjuntos de dos bits variables con al menos un bit de separación, empezando en $1,4,7,\ldots$. Para r grande hay al menos $r/4$ bloques. Fijados los demás bits, los cuatro costes para el bloque $i,i+1$ no son todos iguales. En efecto la suma de los costes de 00 y 11 menos la de los costes de 01 y 10 es $-2$. Sólo sobrevive la contribución de la transición interior.

Para cualquier palabra se puede pues elegir en cada bloque un cambio que modifica su coste en un entero no nulo de módulo a lo sumo $w_i+w_{i+1}+3$. La suma de estas cotas sobre los bloques es a lo sumo $2n$. Al menos $r/8$ de los cambios tienen por tanto módulo a lo sumo $16n/r$. Alguna diferencia **con signo** aparece al menos $r^2/(256n)$ veces. Los cambios se pueden combinar porque sus conjuntos de transiciones afectadas son disjuntos.

En particular cada longitud de T está en una progresión de T de paso $d\le16n/r$ y al menos $1+r^2/(256n)$ términos. Si r es al menos $\alpha n$ para $\alpha>0$ fijo, T contiene $\gg_\alpha n$ términos. Si algún $w_i$ es impar, T contiene además $\gg_\alpha n$ términos **de cada paridad**. Basta cambiar ese solo bit para obtener dos palabras de distinta paridad de coste. El número de cambios de carril conserva siempre su paridad. En cada una de las dos progresiones resultantes al menos la mitad de los términos tiene la paridad inicial.

Para $r\ge n^{3/4}$, a cada paso d y en cada clase módulo d tomar todos los intervalos máximos de T en esa progresión que tengan al menos $1+r^2/(256n)$ términos. Para un mismo d son disjuntos, en total $O(n^2/r^2)$ intervalos. Su unión sobre los $O(n/r)$ pasos recupera T. Guardar los extremos y el paso cuesta $O((n/r)^3\log n)$ bits. Si $r<n^{3/4}$ basta guardar directamente los datos de (1) en $O(r\log n)$ bits. Esto prueba la segunda cuenta.

## 3. Contenedores para diferencias

Damos el argumento de contenedores necesario para no depender de una formulación cuantitativa externa. Es un caso del [método de Saxton y Thomason](https://arxiv.org/abs/1204.6595). En $I=\{0,\ldots,n-2\}$ y una copia separada $J=\{1,\ldots,n-2\}$ poner ternas $\{i,j,(j-i)'\}$ para $i<j$ en I. Hay $O(n)$ vértices, grado máximo $O(n)$ y cada pareja de vértices aparece en a lo sumo dos ternas. Para cualquier S, el conjunto $S\sqcup(J\setminus D(S))$ es independiente.

Se pueden cubrir todos los conjuntos independientes con $2^{o(n)}$ contenedores que inducen $o(n^2)$ ternas cada uno. En efecto mantener un conjunto V de candidatos, inicialmente todos los vértices, un grafo auxiliar G vacío en V y una lista de vértices registrados inicialmente vacía. Fijado un independiente U, proceder mientras queden más de $n^{7/4}$ ternas en V.

1. Si G tiene un vértice de grado al menos $\sqrt n$, elegir uno de grado máximo en G. En caso contrario elegir uno de grado máximo en las ternas inducidas en V. Fijar de antemano los desempates.
2. Retirar el elegido v de V. Si $v\notin U$ no hacer nada más. Si $v\in U$ registrarlo. En el primer tipo de paso retirar además todos sus vecinos en G. En el segundo, añadir a G cada pareja restante que forme una terna con v. Restringir siempre G a los vértices restantes.

Ningún vecino retirado está en U por el origen de las aristas. Hay $O(\sqrt n)$ registros del primer tipo. Cada inserción del segundo tipo aumenta los grados de G en a lo sumo dos, de modo que nunca superan $\sqrt n+2$. A lo largo del algoritmo se crean a lo sumo $O(n^{3/2})$ aristas distintas, contando las que se pierden al retirar sus extremos y las que sobreviven. Cada una recibe a lo sumo dos intentos de inserción y cada registro del segundo tipo aporta $\gg n^{3/4}$ intentos por el grado medio. Así hay $O(n^{3/4})$ registros en total. Con ellos se simula el procedimiento sabiendo en cada elección si registrar o no. El contenedor es V final junto a los registrados. Tiene a lo sumo $O(n^{7/4})$ ternas por el criterio de parada y la cota de grado máximo. Hay $2^{O(n^{3/4}\log n)}$ opciones.

## 4. El caso de igualdad obliga a la paridad

Si el primer enunciado fuese falso habría una sucesión de n con al menos $2^{n/2-o(n)}$ registros. Escoger para cada registro una realización. Por las cuentas anteriores podemos fijar un mismo T y un mismo contenedor $A\sqcup M$ para $2^{n/2-o(n)}$ registros distintos. Entonces $S\subseteq A$ y $F=J\setminus M\subseteq D(S)$, y sólo $o(n^2)$ parejas $i<j$ de A tienen $j-i\notin F$. Cada registro está determinado por S y T, y también por sus bits libres fuera de $(2+F)\cup T$. Por tanto
$$
                   |A|\ge n/2-o(n),\qquad |(2+F)\cup T|\le n/2+o(n).      \tag{2}
$$

Eliminar de A los $o(n)$ puntos incidentes a más de $o(n)$ parejas fallidas, usando como umbral la raíz del número total de fallos más uno. Sea a el primer punto restante. Todas salvo $o(n)$ diferencias de los puntos restantes con a pertenecen a F. De aquí $|F|\ge|A|-o(n)$ y ambas tallas son $n/2+o(n)$. La proximidad de los tamaños implica que F difiere de $A-a$ en $o(n)$ sitios, incluyendo la posible pérdida de puntos negativos y cero. Además (2) implica $|T\setminus(2+F)|=o(n)$.

A tiene $o(n)$ pares de vecinos consecutivos. De lo contrario se podrían elegir $\gg n$ pares disjuntos de ese tipo, y por cada uno quedarían a lo sumo tres opciones de cuatro en S, contradiciendo el número de registros. Como $|A|=n/2+o(n)$, también hay $o(n)$ pares de vecinos simultáneamente ausentes de A en I, contando los dos tipos por corridas o por suma de los dos indicadores consecutivos. Por la descripción de F como traslado, hay igualmente sólo $o(n)$ vecinos simultáneamente presentes en F y por su tamaño sólo $o(n)$ simultáneamente ausentes en J.

Escribir $u(i)=2[i\in A]-1$ y $v(d)=2[d\in F]-1$. Para todas salvo $o(n^2)$ parejas $i<j$ de I se tiene
$$
                          u(i)u(j)=v(j-i).                   \tag{3}
$$
En efecto, salvo $O(n)$ parejas podemos exigir $j-i\ge2$ y $j\le n-3$. Fuera de $o(n^2)$ excepciones cada par $i,i+1$ y $j,j+1$ tiene exactamente un miembro de A, y v alterna en $j-i-1,j-i,j-i+1$. La diferencia de los dos miembros elegidos está en F salvo $o(n^2)$ excepciones, pues cada pareja fallida puede ser elegida a lo sumo cuatro veces. Si los dos signos u iniciales coinciden, la diferencia es $j-i$. Si no, se aparta en uno. Esto prueba (3).

Aplicar (3) a los tres lados de las ternas $i,i+h,i+2h$ en I para $h>0$. Cada pareja interviene en a lo sumo tres de estas ternas, por tanto salvo $o(n^2)$ casos se obtiene $v(2h)=v(h)^2=1$. Falta sólo $o(n)$ de los enteros pares en F, ya que la ausencia de $\delta n$ pares, incluso los más altos posibles, costaría $\gg\delta^2 n^2$ ternas. Por el tamaño de F, contiene sólo $o(n)$ impares.

## 5. Contradicción

Entre las realizaciones elegidas con T y contenedor fijos hay alguna con $r\ge\alpha n$ para una constante absoluta $\alpha>0$. De hecho el número de S más pequeños se acota por $\sum_{j<\alpha n}\binom nj$, con tasa menor que un medio para $\alpha$ pequeño. Si esa realización tiene algún salto impar $w_i$, el conjunto T contiene $\gg n$ impares por la sección 2, contradiciendo que sólo $o(n)$ de sus elementos están fuera de $2+F$. Así T tiene sólo $o(n)$ impares y ninguna realización con $r\ge\alpha n$ puede tener un salto impar. Para todas éstas D(S) sólo contiene pares. Ya están fijados $n/2-o(n)$ bits pares por F, y los impares los fija T. A lo sumo $2^{o(n)}$ registros más los de S pequeños son posibles, contradicción.

La pérdida exponencial se probó para el cierre obligatorio. Si se suprime, la elección de S con un punto inicial cero y un subconjunto arbitrario de $3,5,7,\ldots$ ya permite leer ese subconjunto en las diferencias impares, sin perder el orden $2^{n/2}$ salvo una constante. Se puede realizar cada salto w por dos tramos de longitudes 1 y $w-1$. Es por tanto esencial que los ciclos adicionales sean obligatorios para el argumento.
