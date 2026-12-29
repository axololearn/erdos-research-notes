# Muchos ciclos independientes por encima del umbral de Nelson

29 de diciembre de 2026 UTC. Vía inicial del [761](https://erdosproblemaday.com/problem/761). [Fuentes y alcance](frontera.md). Sea G un grafo simple finito con n vértices y m aristas. Retener cada arista independientemente con probabilidad p dando el grafo H sobre los mismos vértices. Sea $Z(H)=|E(H)|-n+c(H)$ la dimensión de su espacio de ciclos, con $c(H)$ el número de componentes, contando los vértices aislados.

**Proposición.** Para $d>2$ fijo existe $C_d>0$ tal que si $2m\ge dn$, $1/(d-1)<p\le1$ y $s=\log(p(d-1))$, entonces
$$
 \mathbb E Z(H)\ge C_d s^3 m,\qquad
 \Pr\{Z(H)\le C_d s^3 m/2\}\le\exp(-C_d^2 s^6 m/2).             \tag{1}
$$
No se exige grado máximo acotado. La segunda afirmación se sigue de la primera por diferencias acotadas, pues cambiar una arista altera Z en cero o uno.

Quitar los vértices de grado menor que dos mientras existan. No afecta a Z en ninguna realización y deja al menos $m-n\ge(1-2/d)m$ aristas, sin bajar el grado medio. Basta probar la primera desigualdad, ajustando la constante, con grado mínimo dos. Suponer $m>0$.

## 1. Una cota desde el árbol de recubrimiento

En cada componente tomar el árbol de recubrimiento universal. Desde un levantamiento de un vértice, los caminos simples corresponden a caminatas del grafo sin vuelta inmediata. Retener sus aristas independientemente con probabilidad p. Para una arista dirigida $i\to j$ de G, sea $r_{i\to j}$ la probabilidad de que un levantamiento de i vea un camino abierto infinito sin usar la arista hacia ese vecino j. Las probabilidades de alcanzar distancia t se obtienen iterando desde todos unos la recurrencia
$$
 r'_{i\to j}=1-\prod_{k\sim i,\ k\ne j}(1-p r_{k\to i}).          \tag{2}
$$
Son positivas para todo t finito, decrecen en sentido amplio y convergen a las r indicadas, por ramificación finita. No se supone que el límite sea positivo.

Sea $X_i$ una suma de indicadores independientes de parámetros $p r_{j\to i}$ para todos los vecinos j. Pondremos $B_i=\mathbb E(X_i-2)_+$. Entonces
$$
                         \mathbb E Z(H)\ge \tfrac12\sum_i B_i.     \tag{3}
$$
Para probarlo, el número esperado de componentes en H es la suma sobre i de la esperanza del inverso del tamaño de su componente. Al explorar desde i se obtiene una componente de tamaño dominado por el de la componente del levantamiento. En efecto, por búsqueda en anchura, cada arista hacia un vértice no descubierto que aún no se ha ensayado se hace corresponder con el siguiente hijo del árbol de caminos que tiene esa etiqueta, usando su estado independiente. Los vértices ya descubiertos no necesitan examinarse y las ramas omitidas se completan independientemente. El inverso en el árbol, con cero para tamaño infinito, da una cota inferior.

Al sumar estos inversos esperados en el árbol obtenemos exactamente
$$
  \sum_i\Pr(X_i=0)-p\sum_{ij\in E(G)}(1-r_{i\to j})(1-r_{j\to i}).
$$
En efecto un árbol finito de tamaño k tiene media $1/k$ de la función uno menos la mitad del grado. Se puede intercambiar el promedio en la componente finita y la suma sobre raíces de G. Para verlo, enviar desde una raíz hacia cada sitio de su componente finita esa función evaluada en el sitio, dividida por k, y enviar cero en las infinitas. Al sumar esperanzas, cada camino sin vuelta de una raíz al sitio se empareja con el camino inverso desde el sitio, pues volver a enraizar el recubrimiento no cambia la ley. Las sumas convergen absolutamente por la cota de grado del grafo finito. Esto deja la función evaluada en la raíz si su componente es finita. La raíz es finita con probabilidad $\Pr(X_i=0)$ y una arista es abierta en una componente finita precisamente cuando está abierta y ambas ramas restantes son finitas.

Sumar $pm-n$ a la cota de componentes. El resultado es
$$
 \sum_i\left(\mathbb E X_i-\Pr(X_i\ge1)\right)
   -p\sum_{ij\in E(G)}r_{i\to j}r_{j\to i}.
$$
El último producto sumado es la mitad de $\sum_i\mathbb E[X_i1_{X_i\ge2}]$ incluyendo p, por independencia de las ramas restantes y (2). Queda (3).

## 2. Una desigualdad local logarítmica

Elegir un entero $K\ge3$ tal que $\log(K-1)\ge\log(d-1)+d/(d-1)$. En una iteración finita de (2), considerar un vértice de grado b con entradas $u_1,\ldots,u_b>0$ y salidas $w_j=1-\prod_{l\ne j}(1-pu_l)$. Definir B para estas entradas igual que antes, usando indicadores de parámetros $pu_l$. Hay una constante $A_d$ independiente de b, p y la iteración con
$$
 \sum_{j=1}^b\log(w_j/u_j)
 \ \ge\ b\log(p(\min(b,K)-1))-A_d b^{2/3}B^{1/3}.               \tag{4}
$$

Para $b=2$ hay igualdad sin pérdida. Si $3\le b\le K$, ordenar $u_1\ge u_2\ge u_3\ge\cdots$. Por $1-e^{-z}\ge z e^{-z}$ y media aritmético-geométrica,
$$
 \sum_j\log(w_j/u_j)\ge b\log(p(b-1))-bp(b-1)u_1 .
$$
También $w_1\ge pu_2$ y los demás $w_j\ge pu_1$. Multiplicando y acotando el denominador por $u_1u_2u_3^{b-2}$ se obtiene
$$
 \prod_j (w_j/u_j)\ge p^b(u_1/u_3)^{b-2}.
$$
Si $u_1/u_3\ge(b-1)^{b/(b-2)}$ ya vale (4) sin pérdida. En otro caso la pérdida de la primera cota es a lo sumo $C_K b p u_3\le C_K b B^{1/3}$, pues las tres primeras ramas se activan juntas con probabilidad al menos $(p u_3)^3$. Esta última forma se usará también en grupos de tamaño K.

Cuando $b>K$, tomar una parte aleatoria de K entradas. Sus salidas restringidas son menores o iguales a las correspondientes salidas totales. Aplicar la cota anterior en la parte, dividir por K y promediar. Para su coste $B'$ se tiene $\mathbb E B'\le B/\lfloor b/K\rfloor$: separar al azar tantos grupos disjuntos de tamaño K como sea posible. Para cada realización de los indicadores la suma de sus excesos sobre dos no supera el exceso del total sobre dos. Por concavidad y $\lfloor b/K\rfloor\ge b/(2K)$ se deduce (4), por ejemplo con $A_d=C_K(2K)^{1/3}$ aumentando $C_K$ si hace falta.

## 3. Sumar y pasar al límite

Para todo $b\ge2$,
$$
 b\log(p(\min(b,K)-1))\ge b s+\frac{d}{d-1}(b-d).
$$
Para $b\le K$ se usa la tangente en d de $x\log(p(x-1))$, de segunda derivada $(x-2)/(x-1)^2$. Para $b>K$ se usa la elección de K. Sumar (4) sobre vértices. El lado izquierdo es no positivo, ya que las salidas en cada arista dirigida son a lo sumo las entradas de la iteración anterior en esa arista, y al sumar se cuentan todas una vez. La última corrección de la tangente suma un valor no negativo. Hölder da, con $B_i^{(t)}$ los excesos calculados en las entradas de nivel t,
$$
             2ms\le A_d(2m)^{2/3}\left(\sum_i B_i^{(t)}\right)^{1/3}.
$$
Se pasa al límite por continuidad de las expectativas en cada lista finita. Así (3) da $\mathbb E Z(H)\ge m(s/A_d)^3$ en el núcleo y termina la prueba.
