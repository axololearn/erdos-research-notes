# Reducción a grafos de Cayley de diámetro dos con muchos vecinos comunes

29 de diciembre de 2026 UTC. Problema 167. [Comparación detallada](frontera.md). Se conserva la notación $\tau,\nu$ para cubrir los triángulos por aristas y empaquetarlos disjuntos por aristas. La primera idea, obligar a que los pasos de Cayley lleven etiquetas dirigidas consecutivas, es de la [reducción a Heisenberg de Magicalliuning](https://gist.github.com/Magicalliuning/711a942bbf1b7dd3192f7d9d9dfae4ee/792f5a28046f6ccc610db2b90a567ae73121d906). La amplificación siguiente emplea una sola coordenada cíclica central y después agrega dos tipos de pasos.

**Teorema.** Si existe algún grafo simple finito F con $\tau(F)>2\nu(F)$, existen un grupo fijo $\Lambda$ de orden potencia de cinco y clase de nilpotencia dos y una constante C tal que, para todo entero r suficientemente grande, hay un grafo de Cayley simple G en
\[
       \Gamma=\Lambda\times\mathbb Z/5^r\mathbb Z,\qquad N=|\Gamma|,
\]
de diámetro exactamente dos, con
\[
 \begin{split}
 \min_{x\ne y}|N_G(x)\cap N_G(y)|&\ge N\exp(-C\sqrt{\log N}),\\
 \tau(G)-2\nu(G)&\ge N^2\exp(-C\sqrt{\log N}).
 \end{split}                                                     \tag{1}
\]
El índice del subgrupo cíclico central y el orden del derivado permanecen acotados a lo largo de la sucesión. Por tanto bastaría probar $\tau\le2\nu+O(N^{2-\epsilon})$ en esta clase para algún $\epsilon>0$. Incluso puede depender del grupo fijo. No se da aquí esa última estimación.

## 1. Etiquetas orientadas con primo fijo

Numerar los h vértices de F de 1 a h. Tomar $V=\mathbb F_5^h$ con base $e_i$ y $Z=\bigwedge^2V$. En $\Lambda=V\times Z$ emplear la ley
\[
           (a,b)(c,d)=(a+c,b+d+a\wedge c).
\]
La asociatividad sale de la bilinealidad y el inverso se obtiene negando ambas componentes. El conmutador es central con segunda componente $2a\wedge c$. Para la arista orientada $ij$ usar $s_{ij}=p_i^{-1}p_j$, donde $p_i=(e_i,0)$. Estos pasos son distintos por su primera componente $e_j-e_i$.

**Regla.** Si tres pasos multiplicados en ese orden dan la identidad, tienen la forma $s_{ij},s_{jk},s_{ki}$, con índices distintos. Primero, al sumar las tres diferencias de etiquetas se obtiene cero. Los coeficientes enteros entre $-3$ y 3 deben anularse ya en los enteros. Los tres pares dirigidos forman un digrafo equilibrado sin lazos, de modo que forman un circuito de longitud tres. Tras fijar el primer paso sólo cabe el orden indicado o intercambiar los otros dos. El orden indicado da la identidad por cancelación. Si también lo diese el otro, los dos últimos pasos conmutarían. Sus primeras componentes son independientes, así que su conmutador no es nulo. Esto prueba la regla.

## 2. Una coordenada sin acarreo

Sea $M=5^r$. Para h fijo y M grande hay un conjunto D de enteros en $[0,M/(4h)]$ de tamaño al menos $M\exp(-C_h\sqrt{\log M})$ tal que para $a,b\ge1,\ a+b\le h$,
\[
                    ax+by=(a+b)z,\quad x,y,z\in D
                   \quad\Longrightarrow\quad x=y=z.                \tag{2}
\]
En la construcción clásica de Behrend tomar $t=\lfloor\sqrt{\log M}\rfloor$ cifras en base $B=\lfloor(M/(4h))^{1/t}\rfloor$ y permitir en cada cifra los enteros desde cero hasta $L-1$, con $L=\lfloor B/(2h)\rfloor$. Entre los vectores de cifras elegir una capa con suma de cuadrados fija y al menos $L^t/(1+tL^2)$ puntos. El logaritmo de este número es al menos $\log M-O_h(t+\log M/t)$, pues $L\ge (M/(4h))^{1/t}/(8h)$ para M grande. No hay acarreo en (2). En vectores, una combinación convexa estricta de dos puntos distintos de una esfera no puede estar en la misma esfera.

Por el intervalo, en toda ecuación
\[
                (j-i)x+(k-j)y+(i-k)z=0\pmod M
\]
con índices distintos de 1 a h y variables de D, la suma ya es cero como entero. Los coeficientes suman cero, y al agrupar por signo se obtiene (2) con los papeles apropiados. También para cada $i\ne j$ el mapa $x\mapsto(j-i)x$ es inyectivo módulo M sobre D. No se necesita que $j-i$ sea invertible.

## 3. Factor exacto en los dos parámetros

En $\Gamma$ construir X con todos los pasos
\[
                (s_{ij},(j-i)x),\qquad ij\text{ orientada en F},\quad x\in D.
\]
Son no identidad y cerrados bajo inversos. Las aristas orientadas son $u\to us$ para un paso s. Para cada $g\in\Lambda,\ c\in\mathbb Z/M\mathbb Z,\ x\in D$, tomar una copia de F con el vértice i situado en
\[
                        (g p_i,c+ix).
\]
Toda arista de X pertenece a una única copia. En efecto, orientarla determina el paso, éste determina i,j y luego x por inyectividad. El origen da g,c. Invertir la orientación intercambia i y j pero no cambia esos tres parámetros. Recíprocamente las aristas de cada copia son precisamente las que se dan por sus pasos entre las imágenes respectivas de extremos de aristas de F.

Todo triángulo está contenido en una de las copias como triángulo de F. Al recorrerlo los pasos se multiplican a la identidad. Por §1 llevan etiquetas $ij,jk,ki$ y por §2 iguales valores de x. Desde el primer vértice se recobran g,c y los otros dos pertenecen a esa misma copia con las etiquetas j,k. Que dos copias puedan compartir vértices no permite transferir ninguna arista de cobertura ni viola la disjunción por aristas. Así toda cubierta se restringe a cubiertas de las copias y su unión da la cota inversa. Cada empaquetamiento se particiona por copias y se pueden unir óptimos independientes. Con $L_0=N|D|$,
\[
             \tau(X)=L_0\tau(F),\qquad \nu(X)=L_0\nu(F).             \tag{3}
\]
Esta identidad vale para cualquier F con aristas, sin suponer un contraejemplo.

## 4. Acortar el diámetro

Escoger $D_0=5^j$ redondeando hacia arriba $N\exp(\sqrt{\log M})/|D|$ a una potencia de cinco. Por §2 y al quedar h fijo, $D_0=\exp(O_h(\sqrt{\log M}))$, se tiene $1<D_0<M$ y $D_0\mid M$ para M grande. En la coordenada cíclica tomar
\[
 A=D_0\mathbb Z/M\mathbb Z,\qquad
 B=\{-M/D_0,\ldots,M/D_0\}\pmod M.
\]
Añadir a X todos los pasos de $\Lambda\times(A\cup B)$ salvo la identidad, obteniendo G. Se añaden a lo sumo $4N/D_0$ pasos y a lo sumo $2N^2/D_0=o(L_0)$ aristas. La última relación usa $N/(D_0 |D|)\le\exp(-\sqrt{\log M})$.

Para cualesquiera x,y distintos de $\Gamma$, la intersección de $x(\Lambda\times A)$ con $y(\Lambda\times B)$ tiene tamaño al menos $|\Lambda|\lfloor M/D_0^2\rfloor$, pues un intervalo cíclico de al menos $M/D_0$ residuos consecutivos contiene esa cantidad de elementos de cada clase módulo $D_0$. Al quitar x e y los puntos restantes son vecinos comunes, lo que da la primera cota de (1). El grafo no es completo para M grande. En X no había pasos de primera componente identidad y sólo se ha añadido ahí una fracción que tiende a cero. El diámetro es por ello exactamente dos.

Finalmente $\tau(G)\ge\tau(X)$, mientras un empaquetamiento de G puede contener a lo sumo una vez cada arista nueva y al quitar los triángulos que las usan queda un empaquetamiento en X. Por (3) si F era contraejemplo se obtiene
\[
             \tau(G)-2\nu(G)\ge L_0-4N^2/D_0\ge L_0/2.
\]
Por §2 y $N=|\Lambda|M$ se cumple también la segunda cota de (1).
