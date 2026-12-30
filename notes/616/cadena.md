# Hacer crecer la intersección mínima por exclusiones anidadas

30 diciembre 2026 UTC. [Comparación con los antecedentes](frontera.md). Veremos que para llegar por debajo de la construcción de Erdős, Hajnal y Tuza debe fallar la siguiente estrategia. Se elige sucesivamente un punto que pertenece a la unión de cada pareja de intersección mínima aún disponible y se descartan todas las aristas que lo contienen.

## 1. Criterio de cadena

Sea una familia de r-conjuntos con la condición local del 616 y $\tau>t$ para t entero positivo. Suponer
$$
                r=5t+k,\qquad k\ge1,\qquad 3k<t .
$$
Es precisamente la franja que habría que excluir para probar $3r\ge16t$. Para cada conjunto S de a lo sumo t puntos sea $\mathcal H_S$ la familia de todas las aristas que evitan S, y
$$
             m(S)=\min_{A,B\in\mathcal H_S}|A\cap B|.
$$
Se permiten repeticiones. La familia es no vacía y en ella pueden evitarse otros $t-|S|$ puntos cualesquiera.

**Proposición.** No existe una cadena $\varnothing=S_0\subset S_1\subset\dots\subset S_k$ con $|S_i|=i$ y
$$
                         m(S_i)\ge t+i+1.                    \tag{1}
$$

En efecto, dos aristas se cortan y tres también por la condición local. Si tres no se cortasen, las tres intersecciones de dos en dos serían no vacías disjuntas, por lo que la unión tendría a lo sumo $3r-3$ puntos. Así cada intersección de dos es transversal. Para cuatro aristas de intersección vacía, el exceso (suma de tamaños menos tamaño de la unión) es a lo sumo $r+2$. Es la suma, en cualquier orden, de los tamaños de la intersección de cada una con la unión de las anteriores.

Escribamos $m=m(\varnothing)=t+s$, con $s\ge1$. Recordamos la reducción de Erdős, Hajnal y Tuza como en [Davis y Codex](https://itsdavis.com/solved-conjectures/results/erdos-616-local-transversals/proof/). Cubrir una intersección mínima por $l=\lceil m/t\rceil$ partes de t puntos, pudiendo solaparse. Para cada una agregar una arista que la evite. La intersección total es vacía. Cada arista nueva aumenta el exceso al menos en $2m-(m-t)=m+t$. Por la condición local
$$
                 (l+1)m+lt\le(l-1)r+2 .
$$
Para $l\ge3$ es imposible, sustituyendo $m\ge(l-1)t+1$ y $r<16t/3$ daría $(3l^2-13l+13)t+3(l-1)<0$, con el polinomio positivo desde tres. Luego $l=2$ y
$$
                    3m+2t\le r+2,\qquad 3s\le k+2.              \tag{2}
$$

## 2. Control del último salto

Fijemos S de tamaño k, $T=t-k$ y $M=m(S)$. Primero existe una pareja $A\in\mathcal H_S$, $B\in\mathcal H_\varnothing$ con $|A\cap B|\le2T$. Para verlo, fijar U,V de intersección mínima P en la familia completa. Elegir A evitando S y T puntos de P. Así $q=|A\cap P|\le m-T=s+k\le t$. Tomar D que evite t puntos de P incluyendo esos q. Las cuatro aristas tienen intersección vacía. Su exceso, en orden U,V,A,D, da
$$
           r+2\ge m+|A\cap U|+|A\cap V|-q +m+t .
$$
Luego la suma de los dos cruces con A es a lo sumo $2t+2k+2-s$. Alguno es a lo sumo $t+k\le2T$, como se quería.

Sea f el mínimo de $|A\cap B|$ sobre todas estas parejas y realizarlo. Cubrir su intersección por dos partes de T puntos, posible porque $T\le m\le f\le2T$. Para cada una tomar una arista de $\mathcal H_S$ que la evite. Cada nueva arista encuentra A en al menos M puntos, B en al menos f y su intersección en a lo sumo $f-T$. Por lo tanto
$$
                    r+2\ge f+2(M+T).
$$
Como $f\ge t+1$, resulta $2M\le2t+3k+1\le4t-2k$. En particular
$$
                            M\le2t-k.                             \tag{3}
$$

## 3. Dos presupuestos

Si hubiera una cadena, tomar $S=S_k$ y realizar M por una pareja dentro de $\mathcal H_S$. Sea
$$
                        j=\min(k,2t-k-M)
$$
entero no negativo por (3). Cubrir esa intersección por una parte de T puntos y otra de $t-j$, pues su suma es al menos M y ambas caben en la intersección. Tomar C de $\mathcal H_S$ evitando la primera y D de $\mathcal H_{S_j}$ evitando la segunda. **No se exige a D que evite S entero.** En este orden la pareja y C,D dan
$$
       r+2\ge M+(M+T)+(2m(S_j)-M+t-j)
            = M+2m(S_j)+2t-k-j .                               \tag{4}
$$
Si $j=k$, (1) da $r+2\ge5t+k+3$. Si $j<k$, el lado derecho de (4) es $2M+2m(S_j)\ge6t-2k+2>5t+k+2$. Ambas son contradicciones. De hecho (4) y el primer caso sólo necesitan que exista un subconjunto de S del tamaño j que cumpla la cota en (1), además de S.

## 4. Al detenerse

Elegir una cadena maximal para (1), que empieza al menos en el vacío. Sea S su último conjunto, de tamaño $d<k$. Para cada punto x fuera de S hay una pareja de $\mathcal H_S$ que evita x y cuya intersección tiene a lo sumo $t+d+1$ puntos. Por (1) hay igualdad. Por tanto
$$
              m(S)=t+d+1,\qquad
  \bigcap_{A,B\in\mathcal H_S,\ |A\cap B|=m(S)}(A\cup B)=\varnothing .
$$

Con presupuesto $t-d$ la holgura frente a la cota de cuatro aristas es exactamente
$$
       r+2-3m(S)-2(t-d)=k-d-1 .
$$
El caso de holgura cero admite d positivo, y entonces la intersección mínima supera en $2d+1$ al presupuesto. El caso d cero exige que las uniones de las parejas mínimas no compartan siquiera un punto. No se ha descartado todavía esa detención.

## 5. Un solo nivel

La [lectura independiente](../review-616-cadena.md) observa que si $7k+1\le2t$ la premisa se puede comprobar sólo en el nivel final. En efecto $2M\le2t+3k+1\le4T$. Así $j=k$ automáticamente, y por (4) todo conjunto de k puntos admite una pareja de aristas que lo evitan y cuya intersección es de tamaño a lo sumo $t+k$.
