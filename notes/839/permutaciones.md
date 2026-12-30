# Acarreos simultáneos y autómatas de permutaciones

30 diciembre 2026 UTC. [Comparación de antecedentes](frontera.md). Un autómata finito determinista lee de izquierda a derecha las cifras en base $b\ge2$. Cada cifra actúa por una permutación de los estados, el cero fija el inicial o y se acepta en un subconjunto de estados. Escribimos B para los **positivos** aceptados.

**Propuesta.** Si B es no vacío, existe $k\ge2$ tal que los comienzos de k términos consecutivos de B cuya suma pertenece a B tienen densidad inferior natural positiva entre todos los enteros. Se puede imponer un mínimo arbitrario de k, y $k\equiv1\pmod Q$ para cualquier Q fijo. En consecuencia todo conjunto admisible A del 839 satisface
$$
                    \liminf_{N\to\infty}
             \frac{|(A\triangle B)\cap[1,N]|}{N}>0.
$$
Aquí se cobran tanto inserciones como omisiones. La demostración usa que el mismo bloque de cifras bajas se puede colocar en muchas posiciones distintas y compara las cifras altas con su multiplicación por k. No hace falta suponer que la sucesión enumerada sea casi lineal.

## 1. Las relaciones de acarreo

Agrupar cifras de b en bloques de tamaño igual al orden de la permutación cero. Se obtiene una base q, potencia de b, con el mismo conjunto B, y en la cual **el cero actúa por la identidad en todos los estados**. Esto usa que se permiten ceros iniciales. Escribir $D(j)$ para la permutación dada por la expansión de j, con acciones por la derecha, y $s(j)=oD(j)$. Sea $T=D(1)$ y e su orden.

Fijar $k>e$, coprimo con q. Para $0\le c<k$ considerar las relaciones finitas
$$
                  R_c=\{(s(n),s(kn+c)):n\ge0\}.
$$
Al multiplicar una relación por una pareja de permutaciones se actúa en las respectivas coordenadas. Omitir la primera significa dejarla quieta.

Para $m\ge1$, $0\le a<q^m$, escribir $ka+c=h q^m+r$ con $0\le r<q^m$. Siempre $0\le h<k$. Se tiene
$$
                   R_c=R_h(D(a),D(r)).                         \tag{1}
$$
La inclusión de derecha a izquierda viene de concatenar a tras n usando m cifras. De aquí $|R_c|\ge|R_h|$ porque las acciones son inyectivas. Fijado c, para $q^m>k$ la parte entera de $(ka+c)/q^m$ alcanza todos los valores de cero a $k-1$ a medida que a recorre el intervalo, empezando en cero, terminando en $k-1$ y creciendo de uno en uno o quedándose igual. Todos los tamaños coinciden, y por ello hay igualdad para **cada** m.

Para $c<k-1$ y $j\ge0$, elegir $q^m>j+1$ y resolver $ka+c\equiv j\pmod{q^m}$ por coprimalidad. Al pasar a $c+1$ no cambia h. Por (1)
$$
                   R_{c+1}=R_c D(j)^{-1}D(j+1).
$$
Con $j=0$ resulta $R_c=R_0 T^c$. Como $k>e$, las clases de $0\le c<k-1$ ya contienen todos los residuos módulo e. Por tanto para todo entero t y todo $j\ge0$
$$
         R_0 T^t D(j)^{-1}D(j+1)=R_0 T^{t+1},
          \qquad R_0 T^t D(j)=R_0 T^{t+j}.                    \tag{2}
$$
La segunda igualdad se deduce por inducción en j, usando la primera con $t+j$ sobre $R_0T^{t+j}=R_0T^tD(j)$. Ahora $D(q)=D(1)$, luego $R_0T^{q-1}=R_0$. En la segunda igualdad basta saber el exponente resultante módulo $q-1$.

## 2. Frecuencia de una pareja posible

Para cada c y cada pareja de $R_c$ los enteros n que la realizan tienen huecos acotados, con cota común para las relaciones de ese k. Formar un multigrafo dirigido con vértices $(c,s,t)$ para $(s,t)\in R_c$. Por cada cifra a y cada c, si $ka+c=qh+r$ poner las aristas
$$
            (h,s,t)\longrightarrow (c,sD(a),tD(r)),
              \qquad (s,t)\in R_h.
$$
Por (1) hay q entradas en cada vértice, una por a. Hay también q salidas, pues los enteros $ka+c$ enumeran sin repetición desde cero hasta $kq-1$, y cada h tiene q restos. Desde $(0,o,o)$ se alcanza todo vértice. Basta tomar un n que realice su pareja y leer en paralelo n y $kn+c$ con igual número de cifras, incluyendo ceros iniciales. El acarreo inicial es cero y (1) muestra que el recorrido nunca sale del grafo.

Por equilibrio se puede volver desde cualquier vértice al inicial. En efecto, el conjunto alcanzable desde un vértice no tiene aristas salientes y por equilibrio tampoco entrantes, así que debe contener al inicial. Éste tiene un lazo. Existe por tanto un L fijo que permite ir entre cualesquiera dos vértices en exactamente L pasos, pasando por el inicial. Fijar cualquier prefijo z y partir de $(0,s(z),s(kz))$. Las L cifras a sucesivas llevan al vértice buscado, produciendo una realización en $[zq^L,(z+1)q^L)$. En cada paso la identidad $q(kn+h)+r=k(qn+a)+c$ garantiza las dos lecturas.

## 3. De un bloque a una suma exacta

La lista B es infinita porque si contiene u contiene $uq^j$ para todo j. Escribirla como $b_1,b_2,\ldots$. Entre los índices múltiplos de $qQ$ hay una clase infinita en que la suma parcial hasta el índice es constante módulo $q-1$. Elegir i y $i+k-1$ en esa clase, con $k>e$ tan grande como se desee. Entonces $k\equiv1\pmod{qQ}$. Sean
$$
            u=b_i,\qquad Z=b_i+\cdots+b_{i+k-1}
                  \equiv u\pmod{q-1}.
$$
Fijar $q^m>b_{i+k-1}$ y escribir $Z=cq^m+v$ con $0\le v<q^m$. Se tiene $0\le c<k$ y $c+v\equiv u\pmod{q-1}$. Por (2)
$$
                R_c D(v)=R_0 T^{c+v}=R_0D(u).
$$
La relación del lado derecho contiene $(o,s(u))$ porque $(o,o)\in R_0$. Por §2 existen n con huecos acotados tales que $s(n)=o$ y $s(kn+c)D(v)=s(u)$. Para cada n, los k enteros $nq^m+b_j$, $i\le j<i+k$, son consecutivos en B, ya que las m cifras bajas se leen desde o. Su suma $knq^m+Z$ tiene exactamente el estado final de u y pertenece a B. Los comienzos tienen huecos acotados.

Por último, cada uno de estos testigos exige cambiar en A la pertenencia de algún punto entre sus dos extremos, o la de su suma. Los tramos están en bloques disjuntos y las sumas son distintas. Un cambio afecta a lo sumo dos testigos. Hasta N hay al menos $\lfloor N/(kq^{m+L})\rfloor$ testigos completos, tomando n en los primeros bloques de §2 y usando $Z<kq^m$. Así hay densidad inferior positiva de cambios.

Esto cubre por ejemplo las clases de la suma de cifras binarias módulo cualquier entero fijo. Para un autómata arbitrario la falta de inyectividad de las transiciones impide la comparación de cardinales en (1).
