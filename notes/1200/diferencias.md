# De coincidencias a diferencias de longitud polinómica

30 de diciembre UTC. [Antecedentes](frontera.md). Usar la formulación débil de Kakeya aritmético atribuida a Bourgain en Green y Ruzsa (1.1). Escribir $F_k(D)$ para el mínimo tamaño de un conjunto de enteros que contiene para cada $1\le d\le D$ una progresión con k términos y diferencia d. La premisa que usaremos sólo en el corolario final es
$$
    F_{\lceil D^\eta\rceil}(D)\ge D^{1-o(1)}
                     \quad (D\to\infty,\ \eta>0\text{ fijo}).          \tag{B}
$$

## 1. Densidad de diferencias

Para cualquier cubierta sea B el conjunto de posiciones cubiertas por dos o más clases. Para $2/e<\beta<1$ fijo y $D=\lfloor N^\beta\rfloor$, existe una constante $c_\beta>0$ tal que B contiene **una clase completa en $[1,N]$** para al menos $c_\beta D$ módulos entre 1 y D, para N suficientemente grande.

Primero elegir $1/e<a<\beta/2$. Los primos usados hasta $N^a$ suman en recíprocos al menos $1+\log a-o(1)>0$ por la cobertura y Mertens.

De hecho la misma cota sigue valiendo tras excluir cualquiera de los elegidos. En efecto si se excluye p, su clase deja al menos $(1-1/p)N-1$ posiciones. La clase de otro primo q cubre de éstas a lo sumo $(1-1/p)N/q+2$ posiciones por el teorema chino. Así los otros primos suman al menos $1-O(1/\log N)$.

Elegir entre esos primos pequeños una lista S con masa m a lo sumo dos y que, al quitar el primo menor, aún conserve masa $\ge c=(1+\log a)/2$. Basta poner el menor y añadir los demás hasta alcanzar c en los añadidos. Cada término cuesta a lo sumo $1/2$.

Sea d uniforme en $[1,D]$, y X el número de divisores primos de d en S. Para el factorial descendente $(X)_j$ se cumple
$$
   \mathbb E (X)_2\ge m^2-\sum_{p\in S}p^{-2}-N^{2a}/D\ge cm-o(1),
   \qquad \mathbb E (X)_j\le m^j
$$
pues para cualquier colección de primos distintos la probabilidad de que todos dividan a d es el inverso del producto redondeado hacia abajo a múltiplos de $1/D$. La primera desigualdad inferior usa el error de los redondeos de pares y la siguiente usa $m-1/p\ge c$. De $(X)_2^2=(X)_4+4(X)_3+2(X)_2$ y Cauchy se obtiene $\Pr(X\ge2)\gg_a1$.

Finalmente, si $p,q\in S$ distintos dividen d, cualquier clase módulo d que verifique las dos clases elegidas para p,q está contenida en B al restringirse a $[1,N]$. En las cuentas anteriores se usaron clases cero sobre d, que no se deben confundir con las clases arbitrarias de la cubierta.

## 2. Transferencia a todas las diferencias

Sea $k=\lfloor N/D\rfloor$. Se acaba de probar que B tiene una progresión de k términos para cada diferencia de un conjunto $T\subset[1,D]$ con $|T|\gg_\beta D$. Entonces
$$
                     F_k(D)\ll_\beta k\log D\cdot |B|.             \tag{1}
$$
En efecto elegir un primo r en $(D,2D]$. Con $O_\beta(\log D)$ multiplicadores no nulos módulo r se cubren todos los residuos no nulos por las correspondientes dilataciones de T. Basta elegirlos independientes uniformes, pues la probabilidad de fallo de una clase dada decrece exponencialmente en la cantidad de multiplicadores y se aplica la unión. Para cada multiplicador h colocar en una lista los representantes en $[0,r)$ de hB módulo r y todas sus traslaciones por $jr$ para $0\le j<k$. Para $1\le d\le D$ eligiendo h y $t\in T$ con $ht\equiv d\bmod r$, la progresión de diferencia t da en la lista una de diferencia d. Partir del representante mínimo no negativo del inicio dilatado y sumar d en los enteros hasta k términos. El máximo es menor que $kr$, como se requiere. La lista total prueba (1).

**Corolario condicional.** Bajo (B), toda cubierta tiene $|B|\ge N^{1-o(1)}$. En efecto fijar $\beta<1$ arbitrariamente próximo a uno. Se tiene $k\ge\lceil D^\eta\rceil$ para $0<\eta<(1-\beta)/\beta$ fijo y N grande. Por (1) se deduce $|B|\ge N^{2\beta-1-o(1)}$. Ahora se toma $\beta$ tan próximo a uno como se necesite. Este resultado, aun bajo la premisa externa, no excluye que el conjunto de coincidencias tenga densidad tendente a cero, ni decide el coste del 1200.

## 3. Sin suponer (B)

Incluso sin (B), se tiene $|B|\gg N^{3-6/e}$. Sea $D_0=\mathbb E(M-1)_+$ según [perfil](perfil.md), donde se prueba $D_0\gg N^{1-3/e}$. Hay que acotar la contribución de las multiplicidades grandes sin usar un segundo momento para primos mayores que la raíz. Para ello se puede trabajar sólo con parejas de primos pequeños.

Tomar $Y=e^b N^{1/e}$ como en perfil §4, con b suficientemente grande. Sea S la lista de los primos usados hasta $\sqrt N$, en orden creciente, cortándola cuando alcance masa uno si la alcanza. Así $m\le3/2$ y la masa hasta Y sigue siendo al menos $C/\log N$ con C prefijado tan grande como haga falta. Además $m-1/p\gg1$ para todo $p\in S$. Si la lista se cortó basta $1-1/p\ge1/2$, y si no, la cuenta del complemento en §1 con $a=1/2$ da $1-\log2-o(1)$.

Si W denota la multiplicidad usando sólo S, resulta $\mathbb E W(W-1)\gg1$ por conteo de pares con error $O(\pi(\sqrt N)^2/N)$. También $\mathbb E W^2=O(1)$. El argumento de perfil §4 vale con $D'=\mathbb E(W-1)_+$ en vez de $D_0$. En efecto (1) de perfil usa sólo diagonales de W y por tanto admite ese cambio, la normalización de (2) está separada de cero y la cota superior de tercer momento usa $m^3$ en vez de $K^3$. Así
$$
             N^{1-3/e}\ll D'\le
             (\mathbb E W^2)^{1/2} (|B|/N)^{1/2},
$$
como queríamos.
