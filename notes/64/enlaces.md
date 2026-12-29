# Cuatro extremos en una parte bipartita del contraejemplo mínimo

Candidata del 29 de diciembre de 2026. Los ciclos son simples, pueden tener cuerdas y son disjuntos por vértices cuando se diga disjuntos. Una longitud prohibida es $2^k$, $k\ge2$. Elegimos un contraejemplo $G$ a Erdős–Gyárfás mínimo primero en vértices y luego en aristas. En particular, cualquier grafo simple no vacío de menor orden y grado mínimo al menos tres tiene una longitud prohibida.

## 1. El umbral de tres defectos

Sea $h=\lfloor(|G|-1)/2\rfloor$. Un grafo no vacío de orden a lo sumo $h$, grado mínimo dos, con todos los grados al menos tres salvo a lo sumo un defecto de grado dos, tiene una longitud prohibida. En efecto, si hay un defecto juntamos dos copias con un puente entre los defectos. Esta observación es anterior, véase [iis:2612.00612](https://isitsolved.com/journal/2612.00612/a-lean-formalization-of-iis-2611-00577-and-three-disjoint).

**Lema.** Si el grafo es bipartito la misma afirmación vale para tres defectos.

Con tres defectos elegimos dos del mismo color y añadimos la arista entre ellos. Con dos elegimos uno de los defectos y otro vértice de su color, sea o no un defecto. Existe por el grado mínimo dos. Queda a lo sumo un defecto y todo ciclo nuevo es impar. La observación demuestra el lema.

## 2. Cuatro defectos permiten los tres emparejamientos

Sea $D$ bipartito de orden a lo sumo $h$, de grado mínimo dos, con exactamente cuatro defectos de grado dos y todos los demás grados al menos tres, sin longitud prohibida. Entonces **para cada partición de los defectos en dos parejas existen dos caminos disjuntos que unen respectivamente las dos parejas**. El enunciado no requiere corte en $G$. Tampoco dice que los recorridos para las tres particiones sean simultáneos.

En primer lugar, si $A$ es un conjunto no vacío de vértices de $D$ que no contiene defectos y $T=N(A)\setminus A$ tiene a lo sumo tres elementos, entonces $A$ consiste en un único vértice de grado tres con vecinos $T$. Para verlo, tomamos el grafo $J$ de todas las aristas incidentes a $A$ con vértices $A\cup T$. Inicialmente
\[
\sum_{v\in J}(3-\deg_J v)_+\le2|T|\le6.
\]
Para afinar la cuenta, usemos otra función de coste, que vale uno en grado uno o dos, cero en grado al menos tres. Al ir retirando hojas una a una y vértices aislados, el número de vértices de grado uno o dos no aumenta. Retirar una hoja cuesta una unidad y sólo su vecino puede pasar a contar. El coste inicial es a lo sumo tres. Si $J$ tuviese un ciclo, al terminar quedaría un grafo no vacío bipartito, de grado mínimo dos y con a lo sumo tres defectos, imposible por §1. Luego $J$ es un bosque. Si tiene $r\ge1$ componentes,
\[
3|A|+|T|\le 2(|A|+|T|-r),
\]
así que $1\le|A|\le |T|-2r\le1$, como se afirmó.

Apliquemos el [teorema de los dos caminos en la formulación de Yu](https://yu.math.gatech.edu/Papers/obstruction.pdf#page=4), (2.2) a (2.4). Si falla algún emparejamiento, hay conjuntos disjuntos y sin aristas entre sí, disjuntos de los cuatro extremos y con a lo sumo tres vecinos externos cada uno, de modo que al suprimirlos y completar a clique sus vecindades queda un dibujo en un disco. Cada vecindad de tres vértices forma un triángulo facial. Por el párrafo anterior, cada conjunto no vacío es un vértice cúbico. Los triángulos corresponden a ternas distintas, ya que dos de esos vértices con dos vecinos comunes darían un ciclo de cuatro. Dentro de cada cara triangular reinsertamos su estrella y al final descartamos las aristas auxiliares. Resulta un dibujo plano de $D$.

Sin embargo, como $D$ es bipartito y no tiene ciclos de cuatro, su cintura es al menos seis. Es conexo porque cada componente necesita al menos cuatro defectos por §1. En un dibujo plano, cada paseo facial tiene longitud al menos seis, pues el grado mínimo dos excluye retroceder inmediatamente por una arista y por tanto cada paseo encierra en su lista algún ciclo. Por Euler, si $v=|D|$ y $m=|E(D)|$, tenemos $2m\le3v-6$, en contradicción con $2m\ge3v-4$.

## 3. Aplicación a un corte

Si $G$ tiene un vértice de corte $c$, por [Ducoffe y Dumitru, teorema 2.3](https://arxiv.org/pdf/2609.28594#page=2), $G-c$ tiene dos componentes de orden $h$. En cada una $H$ los dos vecinos $s,t$ de $c$ tienen grado dos en $H$, y todos los demás tienen grado al menos tres. En particular cada $H$ contiene un ciclo impar por §1, conclusión ya conocida de [iis:2611.00573](https://isitsolved.com/journal/2611.00573/both-sides-of-a-cut-vertex-in-a-minimal-erdos-gyarfas).

**Proposición.** Supongamos que $s,t$ no son adyacentes en $H$. Entonces tanto $H-s$ como $H-t$ contienen ciclos impares. Si además $H-\{s,t\}$ es bipartito, hay en $H$ dos ciclos impares disjuntos, uno por $s$ y otro por $t$. Por ello hay al menos tres en $G$. Si la hipótesis se cumple en ambos lados hay al menos cuatro.

Los dos vecinos $x,y$ de $s$ en $H$ y los dos vecinos $p,q$ de $t$ son cuatro vértices distintos, pues un vecino común daría un cuadrado con $c$. El grafo $H-s$ tiene grado mínimo dos y a lo sumo tres defectos, en $x,y,t$. Por §1 no es bipartito. Lo mismo se aplica a $H-t$.

Si $D=H-\{s,t\}$ es bipartito, tiene grado mínimo dos y los únicos cuatro defectos posibles $x,y,p,q$ son defectos por §1. En cualquier bicoloración de $D$, $x,y$ reciben colores opuestos, pues de lo contrario se puede reponer $s$ y bicolorear $H-t$. También $p,q$ reciben colores opuestos. Por §2 hay dos caminos disjuntos $x$–$y$ y $p$–$q$ en $D$. Ambos son impares. Cerrarlos mediante $s$ y $t$ da lo afirmado.

El caso adyacente ya da tres ciclos impares disjuntos por iis:2612.00612. Por tanto, si un contraejemplo mínimo con corte tuviera sólo dos ciclos impares disjuntos como máximo, en **cada** lado habría un ciclo impar evitando simultáneamente los dos vecinos de $c$. Sigue abierta la posibilidad de que estos ciclos interiores impidan encontrar un tercer ciclo disjunto.
