# Patrones de omisión y arcos

30 de diciembre UTC. [Antecedentes](frontera2.md). Volvemos al [problema de ahorrar posiciones](prioridad.md), ahora para cualquier $k\ge3$.

## 1. Datos en una cara

Partir de cualquier empaquetamiento maximal de m filas. Las km caras de tamaño $k-1$ de esas filas son las bases. Agrupar una fila, del empaquetamiento o no, con **todas** sus bases. Es una cláusula que prohíbe eximir simultáneamente todas esas bases. Una cláusula de un solo miembro obliga a pagarlo. Sea B el conjunto de las bases restantes y descartar toda cláusula ya cubierta. Se admite pagar al comienzo otras bases a elección, con la misma convención.

Fijar $f\in B$. Cada cláusula restante a la que pertenece f viene de una fila $f\cup\{y\}$ y sus otras bases son
$$
       f-x+y,\quad x\in D_f(y)\subseteq f .
$$
El conjunto de posiciones D no es vacío. Es importante que el número de patrones distintos D, o de subpatrones que los cubren, puede ser pequeño aunque haya muchos y. El siguiente procedimiento da una cota sólo a partir de los $D_f$ individuales.

## 2. Un orden de prioridades

Sea $X_u$ una etiqueta uniforme e independiente en $\mathbb R/\mathbb Z$ para cada punto, y Z uniforme independiente en el mismo círculo. Dar a cada base f la prioridad en $[0,1)$
$$
                       t_f=Z+\sum_{u\in f} X_u\pmod 1 .
$$
Eximirla si pertenece a B y no tiene la mayor prioridad en ninguna de sus cláusulas. No hay empates casi seguramente y quedan todas las filas pagadas.

Para $D\subseteq f$ no vacío poner
$$
      I(D,t)=\left|\bigcap_{x\in D}[X_x-t,X_x)\right|
$$
con arcos de longitud t y medida de probabilidad en el círculo. Dadas las etiquetas de f, la variable $t_f$ es uniforme gracias a Z. Dado además $t_f=t$, los puntos nuevos $X_y$ siguen siendo uniformes independientes. Para cada y cuesta el evento de que $t_{f-x+y}<t$ para todo $x\in D_f(y)$, equivalente a $X_y$ en la citada intersección. Hay independencia entre **cláusulas incidentes en f**, porque usan y distintos tras fijar estos datos.

Por tanto la mínima cubierta cumple
$$
 \tau\le km-\left\lceil\sum_{f\in B} R(f)\right\rceil,
 \qquad R(f)=\int_0^1\mathbb E\prod_y (1-I(D_f(y),t))\,dt.           \tag{1}
$$
La esperanza interior sólo usa los $k-1$ puntos de f. Una suma estrictamente mayor que $m-1$ basta para la meta. El submodelo con $|D_f(y)|=1$ para todo y recupera $1/(d+1)$ para d cláusulas incidentes. En el otro extremo, si todas las D de una cara f contienen la misma pareja, el conjunto de t menores que la distancia circular entre sus dos etiquetas da probabilidad de supervivencia uno. Así $R(f)\ge1/4$ por integración, con cualquier cantidad de cláusulas sobre esa pareja.

## 3. Criterio de coste acotado con grados ilimitados

En cada f se pueden cobrar algunas de las cláusulas incidentes de manera individual. Sean d las cobradas con $|D|=1$, que es obligatorio cobrar así. Para las restantes no cobradas elegir, dentro de f, una lista de subconjuntos P de tamaño al menos dos tal que cada D no cobrada contenga algún P. Para $s\ge2$ sea $a_s$ el número de cláusulas cobradas individualmente con $|D|=s$, y $h_s$ el número de P de tamaño s. Se admite escoger esos pagos y listas por separado en cada f, aunque varias caras examinen la misma cláusula.

Se tiene, con $u_+=\max(u,0)$,
$$
 R(f)\ge\int_0^1(1-t)^d
       \left(1-\sum_{s=2}^{k-1}(a_st^s+s h_st^{s-1})\right)_+\,dt.        \tag{2}
$$
Las d cláusulas simples aportan exactamente el factor exterior. Una cláusula individual con s omisiones cuesta $t^s$ en media sobre las etiquetas de f, fijando el punto común y para hacer independientes las s pruebas. Para un patrón P, cualquier fallo que lo use exige que sus s etiquetas caigan en un arco de longitud t. Ese arco se puede hacer empezar en una de las etiquetas, así que la probabilidad es a lo sumo $st^{s-1}$. Usar unión sin importar solapamientos.

Por ejemplo, sea $(a,d)$ la pareja formada por el número de bases inicialmente pagadas y el total de incidencias simples contado sobre todas las demás. Sea c la suma de los $a_2+2h_2$ si cada patrón restante se paga con parejas o se cobra individualmente con dos omisiones. Usando $t^2\le t$ en (2) para cada f se deduce $R(f)\ge 1/(2\max(1,d_f+c_f))$ al usar $1-(d_f+c_f)t$ hasta que se anule o se llegue a uno. Por Cauchy basta
$$
            2m(km-a+d+c)\le(km-a)^2
$$
si $km>a$. Una forma más nítida conserva la integral por cara. En particular, si no hay simples y todo se puede pagar con a lo sumo $\ell\ge1$ parejas por cara, $R(f)\ge1/(4\ell)$ y basta $km-a\ge4\ell m$.

## 4. Casi duplicar el número de parejas permitidas

Si después de cobrar las d simples se han escogido h parejas para cubrir todos los demás patrones de una cara, formar en sus puntos el grafo de estas parejas. Ordenar los puntos de f y llamar $b_i$ a la cantidad de vecinos anteriores del punto i. Sea $b=\max(1,\max_i b_i)$. Entonces
$$
             R(f)\ge \int_0^1 (1-t)^d
                        \prod_i(1-2b_it)_+\,dt
                   \ge \frac1{d+2h+2b}.                            \tag{3}
$$
En efecto al revelar la etiqueta del siguiente punto basta que evite los arcos de radio t de sus vecinos anteriores, con longitud total a lo sumo $2b_it$. Las simples todavía aportan su factor exacto. Para $0\le t\le1/(2b)$ usar la concavidad de $u\mapsto \log(1-u)$, o la desigualdad de Bernoulli, que da $1-2b_i t\ge(1-2bt)^{b_i/b}$ para $b_i>0$. Igualmente $1-t\ge(1-2bt)^{1/(2b)}$. Integrar la potencia de exponente $(d+2h)/(2b)$.

Siempre se puede tomar $b\le\max(1,\lfloor(\sqrt{1+8h}-1)/2\rfloor)$, suprimiendo un vértice de grado mínimo y leyéndolos en orden inverso. En efecto, grado mínimo b exige al menos $b(b+1)/2$ aristas. Si las listas son bosques se puede tomar b igual a uno. Por ejemplo sin bases protegidas ni simples se satisface la cota objetivo si cada familia de patrones se puede cubrir localmente con $(k-2)/2$ parejas que forman bosque, sin tope alguno sobre la multiplicidad de las caras. Las parejas y los bosques pueden variar arbitrariamente con f.

No se resuelve el caso sin hipótesis. Las posiciones simples, que corresponden a filas de exactamente dos propietarios, cuestan una pérdida por cada fila incidente aunque se repita la misma posición. Tampoco se controla que los patrones de longitud dos se puedan pagar con pocas parejas.

## 5. Pagar primero una partición

Se puede combinar el criterio con el marcado por sumas de residuos de Lopez. Fijar cualquier coloración de los puntos por elementos de $\mathbb Z/q$, incluido q igual a uno. Para cada cláusula restante de la fila A formar la lista de **puntos omitidos** $O(A)=\{x\in A:A-x\text{ es base}\}$. Borrar temporalmente todas las cláusulas cuya lista no sea monocroma. Escribir $R_c(f)$ para (1) con estas incidencias reducidas, que admite también las cotas (2) y (3) sobre los nuevos patrones. Llamar $s(f)$ a la suma de los colores de f. Entonces
$$
         \tau\le km-\left\lceil\max_j\sum_{s(f)=j, f\in B}R_c(f)\right\rceil .
$$
En efecto, sólo las bases de suma j pueden eximirse. Cada cláusula borrada conserva una base de suma distinta de j, y en cada una no borrada coinciden todas las sumas. Ahora se puede aplicar a las de suma j exactamente la regla de prioridades de §2. Promediar en j da al menos $\sum_{f\in B}R_c(f)/q$.

En particular, si $|B|\ge qm$ y el hipergrafo formado por las listas de omisiones admite una coloración débil con q colores, basta dejar sin pagar todas las bases de la clase de suma más grande. El hipergrafo incluye las listas de las propias filas del empaquetamiento que no se hubieran pagado aún. Más generalmente basta que
$$
 q\sum_{f\in B}\big(d_f+2h_f+2b_f\big)\le |B|^2/m
$$
para alguna coloración y elecciones de parejas de §4 **después** de restringir a las cláusulas monocromas, con $B$ no vacío. Es Cauchy sobre (3). Se pueden medir así patrones incluso cuando el grado simple original no tiene tope y las omisiones no admiten una coloración débil con q colores.

Una sugerencia recibida durante la [segunda lectura](../review-719-orden-circular.md) señala que se puede sustituir el único residuo de suma permitido por una lista J y sus trasladados. Para que todas las bases de A tengan sumas en $J+j$ se necesita que los colores de $O(A)$ caigan en $\sum_{x\in A}c(x)-j-J$. Retirar las cláusulas cuyo conjunto de colores omitidos no cabe en ningún trasladado de $-J$. Para las demás usar la construcción de §2 en **todas** las bases y conservar sólo las exenciones cuya suma esté en el trasladado elegido. Esto puede reducir el ahorro, pero conserva el pago. Promediando en j se obtiene el factor $|J|/q$ frente a $1/q$ en la fórmula con los patrones residuales.
