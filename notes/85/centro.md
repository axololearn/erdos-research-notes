# Qué grupos pueden dar el orden anterior al cuadrado

30 de diciembre de 2026 UTC. [Frontera](frontera.md). Restricción independiente del número de componentes de [impar](impar.md).

**Teorema.** Sea q impar mayor que siete. Si existe un grafo simple de Cayley de orden $q^2-1$, sin cuadrados y de grado mínimo al menos q, sobre un grupo nilpotente con parte impar abeliana, se obtiene una contradicción.

## 1. La parte impar

Como en [impar §1](impar.md), el grado es q. Sea S el conjunto de q generadores, cerrado por inversos y sin el neutro. Cada producto distinto del neutro admite a lo sumo una representación ordenada en $S^2$. En particular dos elementos distintos de S que conmutan tienen que ser inversos. Hay $q-2$ elementos distintos del neutro sin representación.

Si C es un subgrupo central, dos elementos de una misma clase módulo C conmutan y ningún generador es central. Así cada clase admite a lo sumo dos generadores y la clase neutra ninguno.

Escribir $G=P\times K$ con P el grupo de Sylow de 2 y K abeliano de orden impar. Si T es la mayor potencia de dos que divide uno de $q-1,q+1$, se tiene $|P|=2T$, pues el otro número es dos módulo cuatro. Por la cota anterior
$$
            (q+1)/2\le [G:Z(G)]-1=2T/|Z(P)|-1.
$$
El centro de P tiene orden al menos dos. Luego $T>(q+1)/2$, de donde $T=q\pm1$. Forzosamente $|Z(P)|=2$.

## 2. Un subgrupo de índice dos

Elegir $y\in P$ cuya clase sea una involución central de $P/Z(P)$. Esto es posible porque se trata de un 2-grupo no trivial. Como $[y,G]$ está en $Z(P)$ y es no trivial, $H=C_G(y)$ tiene índice dos. En H es central $C=\langle y,Z(G)\rangle$. Poner $W=H/C$ y $m=|W|=T/4$. La parte de orden potencia de dos en C tiene orden cuatro.

Escribir $x=|S\cap H|$. Sumando el carácter de signo del cociente $G/H$ sobre los productos de S y usando las $q-2$ omisiones,
$$
                     (2x-q)^2\le q-1+(q-2)=2q-3.                   \tag{1}
$$
Esto fuerza $x>2$ para $q\ge9$. Ningún elemento de $S\cap H$ está en el centro de H, pues conmutaría con más de dos elementos de S contándose a sí mismo. En particular $x\le2(m-1)$, imposible con $m=2$, $q=9$.

Representar por R un conjunto de clases en W escogiendo un elemento de $S\cap H$ de cada órbita por inversión y tomando su clase en W. Son $r\ge\lceil x/2\rceil$ clases distintas, no triviales, con representantes dos a dos no conmutativos. Además si d clases de W satisfacen $z^2=1$, incluida la trivial, entonces
$$
                         x\le 2(d-1)+(m-d)=m+d-2.                    \tag{2}
$$
En las clases con cuadrado no trivial no caben dos inversos.

Para $m\ge8$, (1) da $x\ge7m/4-2$. En efecto el extremo inferior $(q-\sqrt{2q-3})/2$ es creciente, $q\ge4m-1$ y $(m/2+3)^2>8m-5$ para $m\ge32$, dando desigualdad estricta. Para $m=8,16$ la misma cota inferior, redondeada hacia arriba, da $12,26$ respectivamente.

## 3. Cuadrados en el cociente

Supongamos $m\ge8$. Por (2), $d\ge3m/4$. Si es estricta, W es abeliano elemental de exponente dos. En efecto para cualquier g de W hay al menos $2d-m>m/2$ elementos t con $t^2=(gt)^2=1$, que invierten g por conjugación. Son más de la mitad, así que el centralizador de g es todo W y $g=g^{-1}$.

En el caso de igualdad $m=8$ o $16$, se ocupa cada clase no trivial de W por (2). Elegir una involución central w en W. Para cualquier representante a de w, el conmutador $[a,-]$ induce un homomorfismo $W\to C$ porque los conmutadores están en C central. Su imagen tiene orden a lo sumo cuatro. Su núcleo sólo puede contener 1 y w, pues cualquier otra clase ocupada daría un nuevo elemento de S conmutando con el generador de la clase w. Esto excluye $m=16$. Si $m=8$ sólo hay dos elementos de orden mayor que dos, necesariamente inversos de orden cuatro. Su cuadrado común es central por unicidad. Elegirlo como w. En el núcleo también está la clase de orden cuatro, ya que un representante conmuta con su cuadrado. Contradicción.

## 4. Pares que conmutan

Queda W abeliano elemental. Para cada $w\in R$ el núcleo del homomorfismo anterior tiene al menos $m/4$ elementos y sólo contiene un elemento de R. Así $r\le3m/4+1$. Si $m\ge32$ esto contradice $r\ge7m/8-1$. Para $m=16$ hay $r\ge13$, dejando a lo sumo dos elementos no nulos fuera de R. Para cada w en R hay un elemento v del núcleo distinto de cero y de w. Ambos v y $v+w$ son no nulos y están fuera de R. Pero esa única pareja sólo tiene una suma, y debería dar cada w en R.

Si $m=8$, el conmutador es una forma bilineal alternada con valores en el subgrupo de elementos de C de cuadrado trivial, de dimensión a lo sumo dos sobre $\mathbb F_2$. Hay un plano de W con conmutador nulo. Para verlo elegir una base $e_1,e_2,e_3$ y tomar una relación no nula entre los tres valores del conmutador en pares de esa base. Tras permutar, se puede suponer que el coeficiente en el par 1,2 es uno. La relación se escribe entonces como conmutador nulo del par $e_1+a e_3,e_2+b e_3$. Los tres elementos no nulos del plano generado conmutan dos a dos al levantarlos. R sólo puede tomar uno, de donde $r\le5$, contrario a $r\ge6$.

El único valor pendiente de m es cuatro, que da dos posibles excepciones. El argumento no requiere que la parte impar sea cíclica.

## 5. El caso de orden cuatro en W

Incluso $m=4$ es imposible. En este caso $q=15$ o 17, $x\ge5$ por (1) y $x\le6$. Por tanto toda clase no neutra de W está ocupada, $r=3$ y W tiene exponente dos. En efecto si dos clases distintas fueran inversas, sus representantes conmutarían por centralidad de C en H. Así H no es abeliano y tiene centro exactamente C, pues el cociente por un centro mayor sería cíclico. El conmutador alternado $W\times W\to C$ es no nulo y su imagen genera un grupo de orden dos, ya que W tiene dimensión dos. Ese grupo es característico en H y normal en G, por tanto central en G.

Escribir $Z=Z(G)$. Se deduce que $D=H/Z$ es abeliano de orden ocho. La conjugación por cualquier $g\notin H$ induce un automorfismo $\alpha$ de D con $\alpha^2=1$. Fija $C/Z$, de orden dos, y $2D\subseteq C/Z$ en notación aditiva. Así $(\alpha-1)^2=2(1-\alpha)=0$ en D. Por tanto el núcleo de $\alpha-1$ tiene orden al menos cuatro. Tomar un elemento de ese núcleo fuera de $C/Z$. Su clase módulo C contiene un $s\in S\cap H$, que por ello conmuta módulo Z con todo G.

Todos los conmutadores con s están en $Z(P)$, de orden dos. El homomorfismo $[s,-]$ es sobreyectivo incluso en H por no ser s central allí. Por tanto exactamente la mitad de las ocho clases exteriores de G módulo Z conmutan con s. Ninguna de esas cuatro clases contiene un elemento de S, por estar el inverso de s dentro de H. Las cuatro restantes admiten a lo sumo ocho generadores en total, contradiciendo $q-x\ge9$.

El argumento con el endomorfismo de D en el último caso fue encontrado independientemente durante [la revisión del centro](../review-85-centro.md).
