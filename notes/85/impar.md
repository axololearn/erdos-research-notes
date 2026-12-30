# El orden anterior a un cuadrado impar

30 de diciembre de 2026 UTC. [Frontera](frontera.md). El ejemplo de [Walters y colaboradores](https://aixiv.online/abs/2610.02192) y la [construcción explícita de Niedbala Giraudin, §6](https://hexagonmath.org/pdf/2611.00091v1#page=6), invitan a buscar nuevas bajadas en $q^2-1$ para q impar. Clasificamos una condición que el ejemplo de 48 puntos satisface. No se impone simetría de grupo.

## 1. Dicotomía de los tamaños

Sea G simple sin cuadrados de orden $n=q^2-1$ y grado mínimo al menos q, con $q\ge3$. Es regular de grado q, porque de un vértice de grado $q+1$ saldrían al menos $(q+1)(q-1)$ caminos de longitud dos sin regreso y con extremos todos distintos del inicial y entre sí. Sea B la matriz que une dos vértices distintos cuando no tienen vecino común en G. Tiene grado $q-2$. Para A de adyacencia de G
$$
          A^2=J+I+L,\qquad L=(q-2)I-B.
$$

**Proposición.** Hay un signo común $\epsilon\in\{1,-1\}$ en la descripción siguiente. Las componentes $C_i$ de B tienen tamaños $s_i=(q+\epsilon)u_i$ con $u_i$ enteros positivos de suma $q-\epsilon$. Existe una involución $\pi$ de los índices que preserva tamaños, admitiendo puntos fijos, tal que cada vértice de $C_j$ tiene en G exactamente
$$
                        u_i+\epsilon[\pi(i)=j]                    \tag{1}
$$
vecinos en $C_i$.

Como A conmuta con L, actúa en su núcleo de vectores constantes por componente. Escribir $a_i=A1_{C_i}$. Las entradas de $a_i$ son enteras y su media es $qs_i/n$. En el núcleo ortogonal a las constantes globales, A preserva el producto escalar por la fórmula del cuadrado. De ahí
$$
      \langle a_i-qs_i1/n,\ a_j-qs_j1/n\rangle
           =s_i[i=j]-s_i s_j/n .                                  \tag{2}
$$
Si hay una sola componente valen ambas opciones. En otro caso tomar una componente de tamaño mínimo m y de índice h. La norma al cuadrado de $a_h$ centrado vale $m(n-m)/n$. En general un vector no constante, entero y constante por componentes tiene norma centrada al cuadrado al menos ésa. En efecto la norma es la suma de las diferencias al cuadrado sobre pares no ordenados dividida por n. Las posiciones de mínimo son al menos m y a lo sumo $n-m$, y cada par que sale de ellas contribuye al menos uno. La igualdad exige un salto unitario entre dos valores con exactamente m puntos en uno de los dos lados.

Así $a_h=c1+\epsilon 1_{C_k}$ con $s_k=m$. Usar esto en (2) contra $i\ne h$ determina el valor de $a_i$ en $C_k$ como
$$
               (q-\epsilon)s_i/n=s_i/(q+\epsilon)=u_i.
$$
Para $i=h$, tomar medias da $c=u_h$. Por tanto todos los $u_i$ son enteros. Al quitar a $a_i$ la constante $u_i$ se obtiene $v_i$ con suma $\epsilon s_i$ y, por (2), $\langle v_i,v_j\rangle=s_i[i=j]$. Como $z^2\ge\epsilon z$ para todo entero z, todos los $v_i$ valen cero o $\epsilon$. Los soportes son no vacíos y disjuntos y cada uno es unión de componentes. Hay tantos soportes como componentes, de donde cada soporte consiste en una sola, necesariamente de tamaño $s_i$. La simetría de A y el conteo de las aristas entre dos componentes dan $\pi^2=\mathrm{id}$. Para tres componentes o más el signo queda determinado, pues en cada columna hay un único valor excepcional.

## 2. Si todas las componentes tienen el tamaño mínimo del signo

**Teorema.** Si $q\ge5$ es impar y todas las componentes tienen $u_i=1$, entonces $q=7$ y $\epsilon=1$. Por tanto para $q\ge9$ impar, si B tiene todas las componentes del mismo tamaño, hay a lo sumo $(q+1)/2$ de ellas.

Cada vértice tiene en G un número impar de aristas no contenidas en triángulos, pues cada triángulo incidente consume dos aristas y G no contiene cuadrados. Esas aristas están en su componente de B. Cuando $\epsilon=-1$ una componente fija por $\pi$ no tendría aristas internas. Cuando $\epsilon=1$ una componente fija tendría grado interno dos, luego constaría en G de ciclos. Dos vértices suyos no pueden tener vecino común exterior porque cada punto externo sólo tiene un vecino allí. Las aristas de un ciclo interno por tanto están todas en triángulos o ninguna, también imposible.

En consecuencia cada bloque diagonal $A_{ii}$ es la matriz de un emparejamiento perfecto y la traza de A sobre las constantes por componente vale el número de componentes, $q-\epsilon$. Su traza en el ortogonal W debe valer $-(q-\epsilon)$. Para $\epsilon=-1$ cada bloque de B es completo, por lo que $A^2=qI$ sobre W. Es imposible que un múltiplo entero de $\sqrt q$ sea $-(q+1)$.

## 3. Análisis de los ciclos para el signo positivo

Cuando $\epsilon=1$, el complemento de B dentro de cada bloque es regular de grado dos. Sea R la unión de esos ciclos sobre todos los bloques. Se tiene $A^2=qI+R$ en W. En las constantes por componente R vale $2I$, así que A y R conmutan. En particular el emparejamiento $A_{ii}$ conmuta con $R_{ii}$ y es un automorfismo de la unión de ciclos del bloque.

Para cada autovalor $\theta$ de R, sea $W_\theta$ su autoespacio dentro de W. La traza de A en $W_\theta$ es entera. En efecto $W_\theta$ es suma directa de los autoespacios por bloque, imponiendo suma cero en cada bloque. En una base ortonormal adaptada, el cálculo de la traza usa sólo las matrices diagonales $A_{ii}$, y éstas preservan los sumandos y son involuciones. Pero la traza también es un múltiplo entero de $\sqrt{q+\theta}$. Si no es nula, la raíz es racional, y por integralidad algebraica es un entero positivo d. En particular $\theta\in\{-2,-1,0,1,2\}$.

Para $q\ge5$ hay a lo sumo un cuadrado entero en $[q-2,q+2]$. Así toda la traza negativa recae en ese único autoespacio y $d\mid q-1$, luego $d\mid\theta+1$. Para $\theta=-2,0$ se requeriría $d=1$. Para $\theta=1$ se necesitaría $d\le2$. Para $\theta=2$ queda únicamente $d=3$, $q=7$.

Falta $\theta=-1$. En este autoespacio las involuciones del emparejamiento tienen traza no negativa. Los ciclos que se intercambian de dos en dos aportan cero. En cada ciclo preservado, numerado por $\mathbb Z/m$, los vectores de autovalor $-1$ satisfacen $z_{i-1}+z_i+z_{i+1}=0$. Son nulos si $3\nmid m$ y, si no, son las sucesiones de período tres y suma nula en un período. Una reflexión permuta dos de las tres posiciones y deja la tercera fija, con traza cero en ese plano. Una rotación de orden divisor de dos actúa trivialmente módulo tres. Por tanto no puede salir la traza negativa.

## 4. Testigo de orden 48

En un grafo de Cayley las componentes de B tienen el mismo tamaño porque las traslaciones son transitivas. Para el ejemplo de Niedbala Giraudin, el [programa](../../experiments/85/grupo.py) recalcula tanto los 42 productos distintos no triviales como las cinco diferencias omitidas. Escribe los elementos del grupo como $a^i x^b c^j$. Las omisiones son $x,a^2x,a^4x,a^6x,a^4$, que generan un subgrupo de orden ocho. Ésta es exactamente la componente del neutro en B. Por tanto el caso $q=7$ en el teorema se realiza.

Para q impar mayor, un ejemplo de Cayley sobre $q^2-1$ puntos debe alejarse de esa partición, con componentes de B de tamaño al menos $2(q-1)$. No se excluyen componentes mayores ni las mezclas de tamaños en grafos arbitrarios. Para obtener bajadas infinitas se necesitaría una familia de ejemplos y además excluir el grado mínimo q para los órdenes cuadrados correspondientes.
