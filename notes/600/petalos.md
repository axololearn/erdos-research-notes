# Familias cuya parte pequeña tras cualquier borrado admite pocos conjuntos disjuntos

29 de diciembre de 2026 UTC. Lema combinatorio motivado por los conjuntos de testigos de las parejas no adyacentes en [Erdős 600](https://erdosproblemaday.com/problem/600). En la [aplicación](testigos.md) el número de conjuntos disjuntos controla una ampliación del grafo. Esta nota trabaja únicamente con familias de conjuntos y no supone que se puedan realizar por grafos.

## Teorema

Fijar enteros $r\ge1,\ k\ge0$ y una constante $C\ge1$. Sea $\mathcal H$ una familia de k-subconjuntos distintos de un suelo V de tamaño n. Para todo $D\subseteq V$ formar
$$
       \mathcal H_D=\{A\setminus D:A\in\mathcal H,\quad
                         1\le |A\setminus D|\le r\}.
$$
Escribir $\nu$ para el número máximo de conjuntos disjuntos dos a dos. Suponer que para algún $g\ge1$ se cumple
$$
                \nu(\mathcal H_D)\le C(g+|D|)\qquad(D\subseteq V).              \tag{1}
$$
Si $k=(r+1)\ell+s$ con $0\le s\le r$, entonces
$$
              |\mathcal H|\ll_{k,r,C}g^k+n^\ell g^s.                            \tag{2}
$$
En el caso $\ell=0$ el segundo sumando se entiende como $g^k$. La potencia es óptima para las familias abstractas, uniformemente para enteros $1\le g\le n$ y n grande.

El mecanismo consiste en forzar muchos conjuntos disjuntos a partir de núcleos pequeños, aunque esos núcleos se solapen. Los términos donde aparecen $r+1$ puntos responden a que al borrar un punto ya se puede utilizar un conjunto que antes tenía tamaño $r+1$.

## 1. Núcleos que cubren el suelo

Un girasol de tamaño K y núcleo Q es una colección de K miembros distintos que contienen Q y cuyas partes fuera de Q son disjuntas dos a dos. Fijar
$$
        A=4C,\qquad B=(1+rA)^r,\qquad
        \delta=1/(10B),\qquad
        K=\lceil(\log4)\delta^{-k}\rceil+1 .
$$
**Lema.** Si $n\ge g/\delta$ y se cumple (1), no puede ocurrir que cada $v\in V$ pertenezca al núcleo de algún girasol de tamaño K con $1\le |Q|\le r$.

Supongamos tal recubrimiento y elijamos una familia de esos núcleos que cubre V, con un girasol fijado para cada uno. Para cualquier $D_0\subseteq V$, tomar una colección de m residuos $Q_i\setminus D_0$ no vacíos, disjuntos entre sí. Elegir un conjunto aleatorio R incluyendo cada punto de V independientemente con probabilidad $\delta$. Poner $D=D_0\cup R$. Con probabilidad al menos $1-r\delta$ ninguno de los puntos de $Q_i$ pertenece a R. Con probabilidad al menos $1-(1-\delta^k)^K\ge3/4$ alguna de las K partes disjuntas fuera de $Q_i$ queda íntegramente en R, pues cada una tiene tamaño a lo sumo k. Así con probabilidad al menos $1/2$ ambas condiciones se cumplen y $Q_i\setminus D_0$ es exactamente el residuo de uno de los miembros del girasol al borrar D. Cabe usar (1), ya que el residuo tiene tamaño entre uno y r. No se necesita independencia entre girasoles distintos. Por linealidad de la esperanza,
$$
                 m/2\le\mathbb E\nu(\mathcal H_D)
                    \le C(g+|D_0|+\delta n).                               \tag{3}
$$

Empezar con $D_0=\varnothing$. En el paso i elegir un emparejamiento maximal por inclusión de los residuos no vacíos de los núcleos al borrar $D_i$, y añadir la unión de ese emparejamiento para formar $D_{i+1}$. Cada núcleo aún no contenido en $D_i$ pierde al menos un punto de su residuo, por maximalidad. En a lo sumo r pasos debe quedar $D_r=V$. Pero por (3)
$$
 |D_{i+1}|\le |D_i|+rA(g+\delta n+|D_i|),
 \qquad
 |D_r|\le B(g+\delta n)\le 2B\delta n<n.
$$
La contradicción prueba el lema. El razonamiento también cubre núcleos vacíos de residuo en una etapa posterior, que simplemente ya no se usan.

## 2. Enlaces y eliminación de vértices

La hipótesis (1) se hereda en toda restricción inducida a un subconjunto U del suelo. Basta hacer los mismos borrados en V y considerar los miembros que ya estaban contenidos en U. Para un subconjunto Y fijo de tamaño j, el enlace
$$
           \{A\setminus Y:A\in\mathcal H,\quad Y\subseteq A\}
$$
satisface (1) en $V\setminus Y$ con g reemplazado por $g+j$, pues se puede borrar también Y.

Proceder por inducción sobre k. Para $k=0$ hay a lo sumo un miembro. Si $1\le k\le r$, el lema de la sección anterior por sí solo no da la cota en g. En su lugar tomar un emparejamiento maximal en $\mathcal H$ usando $D=\varnothing$. Su unión tiene tamaño a lo sumo $kCg$ y toca todo miembro. Cada punto pertenece a $O_{k,r,C}((g+1)^{k-1})$ miembros por la inducción en su enlace. Esto da $O_{k,r,C}(g^k)$.

Para $k\ge r+1$, la inducción en los enlaces de tamaño $r+1$ da una cota uniforme L para el número de miembros que contienen un subconjunto dado de $r+1$ puntos. Se puede tomar
$$
              L=C_{k,r,C}\big(g^{k-r-1}+n^{\ell-1}g^s\big),
$$
ya que $g+r+1\le(r+2)g$. Esta misma cota sigue valiendo para una familia inducida sobre cualquier suelo más pequeño.

Mientras el suelo actual tenga tamaño al menos $g/\delta$, hay un punto que pertenece a lo sumo a $(kK)^r L$ miembros actuales. En efecto, si todos los grados superaran ese límite, fijar v y empezar con el núcleo candidato $Q=\{v\}$. Entre las partes fuera de Q de los miembros que contienen Q, buscar K disjuntas. Si existen, v está en uno de los núcleos del lema. Si no, las partes son no vacías mientras $|Q|\le r$ y la unión de un emparejamiento maximal tiene menos de $kK$ puntos y corta todas las partes. Alguno de sus puntos pertenece a una fracción al menos $1/(kK)$ de los miembros que contienen Q. Agregarlo a Q. Tras r ampliaciones sin éxito se habría formado un conjunto de $r+1$ puntos de grado mayor que L, imposible. Luego todos los vértices quedarían cubiertos por los núcleos prohibidos en el lema.

Eliminar sucesivamente ese punto de grado pequeño y los miembros incidentes. El resto sobre menos de $g/\delta$ puntos tiene $O_{k,r,C}(g^k)$ miembros. Se sigue
$$
   |\mathcal H|\ll_{k,r,C}g^k+n g^{k-r-1}+n^\ell g^s.
$$
Si $n\le g^{r+1}$ el término intermedio es a lo sumo el primero. En caso contrario es a lo sumo el último. Así se obtiene (2).

## 3. Ejemplos para la potencia

Reservar g puntos y partir los demás en grupos disjuntos de $r+1$ puntos, ignorando el resto incompleto. Usar todos los k-subconjuntos de la reserva y también las uniones de $\ell$ grupos enteros con s puntos de la reserva. Todo residuo permitido toca la reserva o algún grupo parcialmente borrado. En efecto un grupo completo superviviente ya tendría más de r puntos. Los residuos disjuntos que tocan la reserva son a lo sumo g. Los demás son a lo sumo el número de grupos parcialmente borrados, que no excede $|D|$. Así (1) vale con $C=1$.

Si g es menor que s o que k, para obtener la comparación uniforme puede ampliarse la reserva hasta $\max(g,k)$ usando $C=\max(1,k)$, constante fija. Si se exige $C=1$ y g es pequeño, en la segunda familia se pueden fijar los mismos s puntos para todos los miembros. Si $s>0$ todos los residuos que conserven algún punto de esos s tienen ese punto en común, pues se borran los mismos puntos en todos los miembros. Los demás cargos siguen yendo a grupos parcialmente borrados. Para g pequeño se omite la primera familia si hace falta. Cuando $g\ge k$ y $g\le n/2$, el número de miembros de la primera familia es de orden $g^k$ y el de la segunda de orden $n^\ell g^s$ para n grande. Si $g>n/2$ basta la primera. Estos ejemplos justifican el orden de (2) para las familias de conjuntos. No establecen su optimalidad entre sistemas de testigos de grafos.
