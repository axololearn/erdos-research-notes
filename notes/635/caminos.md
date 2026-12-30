# Componentes puras en presencia de impuros

30 de diciembre UTC. [Altura](puros.md) y su notación. Sea $S$ un conjunto independiente de pares no libres, incluidos impuros, y sean P los puros de S de tamaño al menos $3H=300t^3$. Sobre P formar el grafo de marcas, uniendo dos puros cuando comparten una marca en rango.

**Proposición.** Sus componentes son caminos de a lo sumo cuatro vértices. Ninguna contiene dos superiores. Esta afirmación no presupone que las marcas sean privadas frente a otros miembros de S.

## Estructura y longitud preliminar

No hay tres puros de P en una marca. Por §1 de [altura](puros.md) tendrían tres partes diádicas distintas y el de en medio sería a la vez de ambos tipos. Dos puros distintos no pueden compartir dos marcas, ya que la media de las dos da el par. Por tanto el grado es a lo sumo dos. Usamos los tipos sólo para vértices de grado positivo, según comparten marca con potencias mayores (I) o menores (II) dentro de P. El argumento de §1 funciona sin hipótesis de grado dos.

Los tipos alternan. Un vértice interno de tipo I tiene dos marcas compartidas en P, así que por §2 los vecinos son $E(D-1),E(D+1)$ y el vértice es $D(E+\eta)$ con $E+\eta$ primo, $D\ge4$, $D\le3t+1$, $E+\eta> 2t^2+18$. Dos internos I no pueden distar dos aristas entre sí, pues el vértice intermedio de parte diádica E exigiría que **ambos** $E\pm1$ fuesen primos grandes, pese al múltiplo de tres. Esto excluye ciclos e implica que en cada camino sólo puede haber un interno I, y por tanto a lo sumo cinco vértices en total. Si hubiera dos superiores serían extremos del camino y todas sus marcas estarían compartidas dentro de él. Es imposible por el argumento de §4 de [altura](puros.md) si la altura máxima alcanza $27H$. Sin esa suposición, basta notar que no puede haber interno I por la contradicción del §2 (todas las alturas son al menos $3H$), ni interno II entre dos superiores por §3. Dos superiores adyacentes son imposibles.

## Exclusión del quinto vértice

En un camino de cinco vértices hay tipos I, II, I, II, I, con medio $D(E+\eta)$ como antes. Escribamos $E=2^e$. En cada uno de los vecinos II de la forma $E q$, con $q=D\pm1$, la marca $(E-\eta)q$ tiene testigo extremo $D'p'$ con $D'=2^{d'}<E$. Tenemos
$$
    E-\eta=g'p',\quad D'+\epsilon'=g'q,\quad
    g'=\gcd(E-\eta,D'+\epsilon')\ge3 .
$$
En efecto, $E-\eta$ es compuesto y mayor que $t^2$, por lo que no puede ser una parte pura. Además $g'$ divide $2^{2\gcd(e,d')}-1$ por la identidad del mcd de potencias menos uno.

* Si $\eta=-1$, la primalidad de $2^e-1$ exige e primo. Entonces $g'=3$ y $D'+\epsilon'=3(D\pm1)$. Para $D\ge8$ no existe potencia de dos estrictamente entre $2D$ y $4D$, intervalo que contiene incluso los extremos $3D-4$ y $3D+4$. Para $D=4$ los dos extremos tienen partes diádicas 8 y 16 y la misma parte impar $(E+1)/3$. Son adyacentes en el grafo original por diferencia $8(E+1)/3$, imposible.
* Si $\eta=1$, la primalidad de $2^e+1$ exige e potencia de dos. Poner $C=2^{e/2}$. Para $d'=e/2$ resulta $g'=C+\epsilon'$ y $q=1$. En otro caso $\gcd(e,d')\le e/4$ y $g'\mid C-1$. Entonces $C+1$ divide a $p'=(E-1)/g'$. Puesto que $C+1>t$, la pureza fuerza $p'=C+1$ y $g'=C-1$. Esto exigiría $C-1\mid D'+\epsilon'$. Reducir $d'$ módulo $e/2$. Su resto j satisface $1\le j<e/2$ y $0<2^j+\epsilon'< C-1$, contradicción. Aquí $C>4$ por $E+\eta\ge 3H/(3t+1)$.

## Qué se puede deducir para un intercambio mixto

Escribamos R para el resto de S y $\Gamma$ para las marcas o vecinos impares en rango. Cada componente Q sobre P tiene $|Q|-1$ marcas compartidas en P y un total de $|Q|+1-u_Q$ marcas distintas, donde $u_Q\in\{0,1\}$ cuenta sus superiores. Las componentes usan conjuntos disjuntos de marcas. Así
$$
 |S|-|\Gamma(S)|=
 |R|-|\Gamma(R)\setminus\Gamma(P)|-\sum_Q (1-u_Q).
$$
Queda el problema de limitar cuántas marcas cubren estas componentes de camino en el vecindario de R. Si S no tiene vecinos impares privados, todo camino toca a R por al menos una marca. Para un camino que contenga un miembro mayor que $243H$, el miembro de R tocado es impuro, por la pérdida de un factor a lo sumo tres en cada uno de los a lo sumo cuatro enlaces. Por tanto cada puro de esa altura en un conjunto sin vecinos privados tiene un impuro a distancia a lo sumo cuatro en el grafo de intersección de vecindarios.

## Cuatro es óptimo

Para $t=2$, $N=40960$, tomar en este orden los pares
$$
       21848,\quad24576,\quad32764,\quad40960 .
$$
Sus partes impares son 2731, 3, 8191 y 5, todas primas. No hay conflictos entre los cuatro. Las parejas de marcas son $(19117,24579),(24573,24579),(24573,40955)$ y el último sólo tiene 40955. Todos superan $300t^3$. Se logra exactamente un camino de cuatro. **No hay ganancia** con este intercambio. El [programa](../../experiments/635/path.py) comprueba la instancia y tres adicionales por división de prueba. [Salida](../../experiments/635/path.txt). [Lean](../../lean/Erdos/P635Pure.lean) comprueba las cuatro primalidades, la independencia y las operaciones aritméticas del primer ejemplo.
**Consecuencia de la [lectura adversarial](../review-635-caminos.md).** Ya para un camino de cuatro se necesita un interno de tipo I junto a uno de tipo II. El caso Fermat excluye incluso un testigo adicional de ese tipo II. En el caso Mersenne basta uno para imponer $D=4$, así que entre las partes impares de los vecinos del I aparece 3. Para $t\ge4$ el máximo de la proposición baja a tres.
