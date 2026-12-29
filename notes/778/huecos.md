# Intersecciones populares y emparejamientos de los huecos de entrada

29 de diciembre de 2026 UTC. Resultado parcial de IA para [Erdős 778 (i)](https://erdosproblemaday.com/problem/778). Con [dictamen adversarial de IA](../review-778-29.md). La hipótesis sobre la masa roja permite valores mayores que en [cascada](cascada.md). La conclusión de defensa es más débil. Los emparejamientos se desprenden del historial de la partida, sin garantizar respuestas azules en ellos.

## Enunciado

Fijar $\varepsilon>0$. Usar $x=\log n$, $A_j=\binom nj 2^{-\binom j2}$ y la función f de [cascada](cascada.md). Para n grande, $|k-f(n)|\le2$, $q=k+1$, suponer
$$
                A_k\ge(1/16+\varepsilon)n^2,\qquad
                A_q\le n^2/x^{2+\varepsilon}.                         \tag{1}
$$
Una clique de q vértices entra en el historial cuando llega a tener
$$
                   D=\lfloor(\varepsilon/4)\log_2 x\rfloor
$$
aristas libres y ninguna azul. Sus **huecos** son precisamente esas D aristas en el instante de entrada. El historial conserva las entradas aunque después se les tome una arista azul. Bob puede asegurar simultáneamente lo siguiente.

1. Al final se necesitan $\Omega_\varepsilon(n^2/x^2)$ aristas para tocar todas sus cliques azules de tamaño k.
2. Para cada prefijo de la partida existe un sistema de parejas de aristas, todas las aristas de todas las parejas distintas, tal que los huecos de cada entrada del prefijo contienen al menos $c_\varepsilon D$ parejas completas. Aquí $c_\varepsilon>0$ es independiente de n.

En particular, si en algún momento se toma cualquier familia de entradas que conserven al menos $D/2$ aristas libres todavía y sin azul, **se puede decidir en ese momento** un sistema de parejas de aristas libres que las cubra todas. De ahí que Bob pueda impedir que se complete ninguna de esa familia si pasa a responder en sus parejas. En esa continuación no se ha garantizado la condición azul ni la cobertura de entradas futuras.

## 1. Clases y popularidad

El objetivo estructural se refiere a cualquier prefijo, incluidos los de longitud impar. Exigiremos que la intersección de dos entradas en al menos $q-2$ vértices sea una relación de equivalencia, que la unión de cada clase tenga a lo sumo $q+2$ vértices y que miembros de clases distintas compartan a lo sumo cuatro vértices. Llamamos bloque a esa unión, de tamaño $q+c$ para $0\le c\le2$. Dos bloques distintos comparten a lo sumo ocho vértices. Usamos como soporte **todas** las aristas del completo en el bloque, aunque no aparezcan en sus miembros.

Llamar especial a un bloque con $c>0$. Exigiremos además que ningún bloque comparta aristas con tres bloques especiales distintos de él. Tomar un entero t grande según $\varepsilon$, con $t\ge3$ y $2/(t-1)\le\varepsilon/8$. Una arista del tablero es popular cuando está en al menos t bloques. Considerar el grafo bipartito de incidencias entre bloques y **sólo** aristas populares. Para
$$
                    r=\left\lceil C_\varepsilon x/\log x\right\rceil
$$
con $C_\varepsilon$ grande exigiremos que cada componente tenga menos de r bloques y que baste borrar a lo sumo cinco incidencias por componente para dejar un bosque.

Estas propiedades bastan para la conclusión sobre parejas. Demostraremos incluso la misma conclusión para cualquier subfamilia en la que cada miembro retenido conserve en el instante del prefijo al menos $D/2$ huecos que siguen libres, tomando como huecos admisibles los que siguen libres. En la conclusión 2 se toman todos los huecos originales. En ambos casos, para dos entradas de un bloque, una arista admisible de la posterior que pertenezca a la anterior es también admisible en ésta. En caso de empate de tiempos ordenar arbitrariamente.

* Para cada bloque especial evitar las aristas de otros bloques especiales, a lo sumo $2\binom82=56$. Dentro del bloque elegir, de las entradas aún por cubrir, una de las últimas y darle una pareja admisible sin repetir arista. Retirar a todas las entradas cubiertas y repetir. Cualquier entrada aún no cubierta entonces tiene que omitir uno de los a lo sumo cuatro extremos de la pareja por la observación temporal. Agrupando por un extremo omitido y repitiendo el argumento dentro de cada grupo, hay a lo sumo $1+4+4^2=21$ elecciones para cubrir todas las entradas del bloque. Esto también vale aunque las elecciones dentro de los distintos grupos estén intercaladas, pues elegir fuera sólo puede retirar más entradas de un grupo. Se pueden efectuar $\lfloor D/200\rfloor$ rondas completas sin repetir aristas, pues $D/2-56-42\lfloor D/200\rfloor\ge2$ para D grande.
* Para los bloques ordinarios, de una entrada, excluir todas las aristas que pertenezcan a algún bloque especial. Se pierden a lo sumo 56 por entrada. En cualquier conjunto de b bloques ordinarios, las aristas populares presentes en al menos dos bloques del conjunto ocupan a lo sumo $10b$ incidencias. En efecto, al conservar esas incidencias y las b clases, si hay m incidencias, u nodos de aristas populares y s componentes, entonces $2u\le m$ y $m-b-u+s\le5s$ por el límite de cinco borrados en cada componente original. Se deduce $m\le2b+8s\le10b$. Descontar de la cuenta para esos b bloques estas incidencias. Cada arista restante se cuenta a lo sumo $t-1$ veces. La unión de las listas admisibles, ya sin los bloques especiales, tiene tamaño al menos $b(D/2-66)/(t-1)$. Por el teorema de Hall, replicando cada bloque $\lfloor D/(3t)\rfloor$ veces, hay ese número de aristas distintas por bloque sin reutilización global. Agruparlas por parejas.

Esto da ambas conclusiones con una constante pequeña, por ejemplo $1/(500t)$ para D grande. La continuación anunciada para la familia libre sólo requiere responder en la pareja que Alice abra. Si toca iniciar a Bob, puede tomar cualquier arista libre y dar por satisfechas las parejas que contengan azul.

## 2. Testigos y costes locales

Para cualquier lista de entradas a vigilar, con unión de aristas F y longitud m, tomar un término rojo de valor inicial $2^{Dm-|F|}$. Exigir las aristas de cada clique hasta su entrada. Una roja aún exigida duplica el valor y una azul aún exigida lo anula. Retirar exigencias no cambia el valor. Una arista sigue exigida mientras la pida alguna clique aún no entrada. Si todas las entradas de la lista se realizan, el término vale al menos uno para siempre. En efecto ninguna exigencia sufrió azul y al retirarse la última para cada arista quedaban a lo sumo D libres en la entrada que la pedía. No hay jugadas pequeñas ni aristas eliminadas del cálculo rojo.

Primero vigilar las listas siguientes. Tienen coste inicial total $n^{-1+o(1)}$ como cota superior.

* Dos cliques que comparten l vértices con $5\le l\le q-3$. Tras la primera, de coste $2^D A_q$, la segunda cuesta
$$
 2^D\binom ql\binom n{q-l}2^{-\binom q2+\binom l2}
                 \le n^{-3+o(1)} .
$$
Para $l\le0.8q$ dividir por $2^D A_q$ y acotar la razón por $(2q^2/n)^l 2^{\binom l2}$. El logaritmo es convexo y en $0.8q$ vale $-\Omega(x^2)$. En el otro rango poner $z=q-l\ge3$ y acotar por $2^D(qn)^z2^{-qz+z(z+1)/2}$, también por convexidad. Aquí se usa $q=2\log_2 n+O(\log x)$.
* Grupos de a lo sumo cuatro cliques que cubran $q+3$ o $q+4$ vértices, todas contenidas en esa unión. Basta pedir que cada vértice aparezca en una de ellas. Para $a=q+3,q+4$ su unión de aristas tiene al menos $\binom a2-O(1)$ aristas, porque un vértice nuevo respecto de la primera clique está unido en su miembro a todos salvo a lo sumo cuatro de la primera. Conocida la unión de vértices sólo hay $x^{O(1)}$ elecciones. El coste se acota por $x^{O(1)} A_a\le n^{-1+o(1)}$ usando $A_{j+1}/A_j=n^{-1+o(1)}$ en el rango.

Sin estas listas, intersecarse en al menos $q-2$ es transitivo, pues dos miembros que intersecan a un tercero así se cortan en al menos $q-4>4$ vértices. Una clase con unión demasiado grande daría el segundo tipo de lista añadiendo cada vez un miembro que aumente la unión hasta superar $q+2$, con saltos de a lo sumo dos.

Para un bloque de tamaño $q+c$ vigilar a lo sumo $1+c$ miembros que lo cubren en vértices. Se admite cualquier elección de esos representantes, exigiendo que se cubra el bloque. Cubren todas las aristas salvo a lo sumo cinco, por la misma cuenta sobre los vértices nuevos. Para varios bloques en un orden de incorporación, se consideran sólo las listas cuyos bloques comparten dos a dos a lo sumo ocho vértices. Usaremos hasta $r+t$ bloques de modo que la intersección l de uno nuevo con la unión anterior es a lo sumo $8(r+t)=o(q)$. El coste de la raíz, incluyendo sus elecciones de representantes, es a lo sumo $n^{2-c+o(1)}$. Exigir para cada bloque posterior una arista fijada de uno anterior. A falta de la elección de esa arista, si $l=2,c=0$ el coste es a lo sumo
$$
             2^{D+1}\binom n{q-2}2^{-\binom q2}
                     \ll 2^D A_q q^2/n^2
                     \le O(x^{-3\varepsilon/4}).                       \tag{2}
$$
Para cualquier otro bloque posterior sea $d=\min(3,c+l-2)$. El coste, sumado sobre todas las opciones de ese d, es a lo sumo $n^{-d+o(1)}$. En efecto sin imponer la arista fijada se acota, a c y l fijos, por
$$
 x^{O(1)} A_{q+c}\big(O((r+t)q^2)/n\big)^l2^{\binom l2}.
$$
Las potencias de x incluyen el descuento de hasta cinco aristas, la elección de los representantes y hasta $3D$ huecos. Por convexidad entre $\max(2,d+2-c)$ y $8(r+t)$ el factor desde el paréntesis no supera $n^{-\max(2,d+2-c)+o(1)}$. Todos los errores son uniformes.

En particular vigilar cada lista de un bloque y tres especiales distintos que comparten arista con él. El coste tras la raíz es a lo sumo $n^{-1+o(1)}$ por cada uno, incluyendo las $O(x^2)$ opciones de la arista. Esto prueba la restricción sobre vecinos especiales a coste total $n^{-1+o(1)}$.

## 3. Árboles con varias extensiones en la misma arista

En el grafo de incidencias populares de una componente, empezar en cualquier bloque raíz. Procesar cada arista popular adyacente a bloques ya descubiertos una sola vez, eligiendo uno de esos bloques como padre. Si hay bloques vecinos nuevos, registrarlos como hijos de esa arista, sin repetir ninguno. Para fijar el orden se puede usar un recorrido por anchura, explorando por completo cada bloque de la cola antes del siguiente, y ordenar las aristas y sus hijos a voluntad. Omitir en el árbol las aristas que no añadan bloques. El árbol plano alterna bloques y aristas populares.

Asignar a la raíz coste entero $d=c$ y a cada bloque posterior $d=\min(3,c+l-2)$, incluido cero, calculado con todos los bloques previos en el recorrido por anchura. Detenerse al alcanzar r bloques o un total de d al menos tres, incluso si queda sin terminar la lista de hijos de la última arista. Mientras el total sea menor que tres, el grafo con los bloques registrados y **todas** sus aristas de soporte, no sólo las populares, se convierte en un bosque al borrar a lo sumo cinco incidencias. En efecto, al registrar un bloque posterior se comparten a lo sumo $\binom l2$ aristas de soporte con la unión anterior y al menos una. El incremento de aristas menos vértices más componentes es a lo sumo $\binom l2-1$. En total es a lo sumo cinco para $\sum d\le2$.

Una arista del árbol con menos de $t-1$ hijos, salvo la última que pudiera quedar incompleta, tiene además del padre al menos un vecino ya descubierto cuando se procesó. Cada una da una incidencia adicional distinta fuera del árbol. Antes de procesar la última arista hay a lo sumo cinco por la cuenta anterior. Por ello hasta la detención se han usado a lo sumo seis nodos de aristas con menos de $t-1$ hijos. Si no hay detención, se descubren todos los bloques de la componente y queda probada la estructura requerida.

Vigilar, pues, todas las listas de representantes de árboles de h bloques, $1\le h\le r$, con las restricciones anteriores, a lo sumo seis nodos de arista con menos de $t-1$ hijos y que alcancen $h=r$ o $\sum d\ge3$. Cada nodo de arista tiene al menos un hijo. Hay $\exp(O(h))$ formas de árbol por la codificación en árbol plano de a lo sumo $2h-1$ nodos. Los nodos de aristas son a lo sumo $(h-1)/(t-1)+6$. Para cada uno la elección del rótulo en el padre cuesta $O(x^2)$ una sola vez, independientemente del número de hijos.

Multiplicar provisionalmente el coste de cada bloque por $n^{(1-\eta_n)d}$, donde $\eta_n\to0$ suficientemente despacio para dejar, si $d>0$, un coste por bloque posterior menor que $x^{-\varepsilon/2}$ por las cotas uniformes de §2. La raíz cuesta $n^{2+o(1)}$. Por (2) y la elección de t, incluyendo formas, asignaciones de d y rótulos, el coste provisional total para h bloques es a lo sumo
$$
                  n^{2+o(1)}x^{-\varepsilon(h-1)/4}.
$$
En efecto, la pérdida fija de $x^{12}$ se absorbe en el primer factor, y la pérdida por bloque posterior de $x^{2/(t-1)}$ y una constante en $x^{\varepsilon/4}$. Tomar $C_\varepsilon>24/\varepsilon$ hace que para $h=r$ el coste sea $o(n^{-2})$. Para las listas con $\sum d\ge3$ deshacer el cambio provisional da en total $n^{-1+o(1)}$ por la suma geométrica. Queda probado que la suma R de todos los términos rojos de §§2 y 3 cumple $R_0\le n^{-1+o(1)}$ y que $R<1$ en cada prefijo garantiza §1.

## 4. Juego

Usar el potencial P y los parámetros $N,T,L$ de [transversal](transversal.md#potencial-azul), sin retirar ninguna arista salvo una posible última azul en el cálculo auxiliar de P. En particular $P_0\ge(1-o(1))T$, $P_e\le L$, $P\le NL$, $P_{uv}\le1/4$ y $NL=O(Tx^2)$. Tomar $\lambda=16NL$. Bob maximiza $P_u+\lambda R_u$ como en [cascada](cascada.md#6-selección-azul-y-acoplamiento), contando en R sólo las exigencias vigentes. No hay reservas. Las detenciones no cambian el valor. La apertura cuesta a lo sumo $L+\lambda R_0$ y cada ciclo de azul seguida de roja pierde a lo sumo $1/4$ en $P-\lambda R$, porque $R_{uv}\ge0$. Una última azul sin roja siguiente se puede eliminar en P, con coste a lo sumo L. En todo prefijo que acaba en roja, y al final,
$$
           P-\lambda R\ge (1-o(1))T-n^2/16\ge c'_\varepsilon T>0 .
$$
En las jugadas azules R sólo disminuye, así que en todo prefijo $R<1$ por el límite superior de P en los prefijos señalados y el valor inicial. La estructura de §1 vale durante toda la partida. El argumento de eliminación de aristas de [transversal](transversal.md#juego-y-transversal-final) da la primera conclusión del enunciado.

La elección de un sistema de parejas garantizado por esta prueba usa el prefijo una vez conocido. Si Bob deja de maximizar el potencial para responder en una pareja, no se dispone de la misma estimación en el ciclo posterior. El resultado no excluye la terminación de una clique roja q y no resuelve por sí solo la comparación de cliques.
