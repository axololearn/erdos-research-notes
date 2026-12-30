# Núcleos locales que se propagan a través de las intersecciones mínimas

30 de diciembre UTC. [Antecedentes](frontera.md). El enfoque difiere de la aproximación de un núcleo común al imponer una condición local de tamaño en una componente de pares. En esa componente los puntos privados y la propia familia de aristas pueden ser arbitrariamente grandes.

## 1. Criterio

Sea una familia del problema 616 de rango $r\ge3$ y transversal mayor que el entero positivo t. Poner
$$
 m=\min_{A,B}|A\cap B|=t+s,\qquad
 \Delta=r+2-3m-2t.
$$
Se tiene $s\ge1$ por [cadena](cadena.md). Unir dos aristas distintas A y B si su intersección mide m. Suponer que en alguna componente con al menos una pareja, **en cada vértice A** el conjunto
$$
      L_A=\bigcup_{F:\ |F\cap A|\le m+\Delta}(A\cap F)
$$
tiene a lo sumo $2t+s$ puntos. La unión usa también aristas F que pueden no pertenecer a la componente. Basta también una arista con vecino y la misma cota en todos sus vecinos, como se precisa en §3. Entonces
$$
                           3r\ge16t .
$$

En efecto, de lo contrario $r=5t+k$, $1\le k<t/3$, $3s\le k+2$ y $\Delta\ge0$, en particular $1\le s<t$. Usaremos la estimación de triples de [Osorio Oviedo](frontera.md). Si $P=A\cap B$ tiene tamaño m y $D$ tiene $q\le t$ puntos en P, entonces
$$
             |A\cap D|, |B\cap D| \le m+\Delta+q-s.         \tag{1}
$$
Para verlo escoger una cuarta arista evitando t puntos de P que incluyan esos q. Al añadirla tras A,B,D suma al exceso al menos $m+t$. La cota $r+2$ del exceso y $|B\cap D|\ge m$ dan (1), y simétricamente.

## 2. Un solo vértice

Sea A de la componente y $P=A\cap B$ una intersección mínima cualquiera a través de A. Para cada s-parte U de P, tomar D que omita los t puntos de $P\setminus U$. Por (1) se tiene $A\cap D\subseteq L_A$. Así
$$
     m\le |A\cap D|\le |L_A\setminus P|+q\le t+s=m .
$$
Luego $|L_A|=2t+s$, $q=s$ y
$$
                  A\cap D=(L_A\setminus P)+U.                   \tag{2}
$$
Usamos + para uniones disjuntas. La deducción vale con sólo la hipótesis local en A.

En particular aparecen por A **todas** las m-partes de $L_A$ como intersecciones mínimas. Mirar sus complementos en $L_A$, de tamaño t. Desde cualquiera de estos complementos, (2) da todos los complementos disjuntos de él. Para sustituir un punto basta pasar primero por una t-parte disjunta de ambos, ya que la unión de la parte anterior y la buscada tiene $t+1$ puntos y $|L_A|=2t+s\ge2t+1$. Se llega a todas por sustituciones sucesivas.

Cada F de la familia tiene en $L_A$ al menos m puntos. De lo contrario habría una m-parte P de $L_A$ con menos de s puntos en F al recoger primero los al menos $t+1$ ausentes. Por lo anterior $P=A\cap B$ para algún B, y por (1) se tendría $A\cap F\subseteq L_A$, imposible. Si F tiene exactamente m puntos en $L_A$, se obtiene del mismo modo que $|A\cap F|=m$ tomando P que contenga los t ausentes.

## 3. Basta una arista y sus vecinos

De hecho basta la hipótesis en A y en **un vecino** $B_P$ que realice cada m-parte P del §2. Es suficiente por tanto que valga en A y en todos sus vecinos. Escribir
$$
                  L_{B_P}=P+Y_P,\qquad |Y_P|=t.
$$
La parte nueva queda fuera de A por $A\cap B_P=P$. Si P y Q tienen complementos disjuntos en $L_A$, se cortan en s puntos. Aplicar (1) en la pareja $A,B_P$ con $D=B_Q$. Por ello $B_P\cap B_Q$ está contenido en ambos conjuntos locales $L_{B_P}$ y $L_{B_Q}$. Contiene al menos m puntos y en A tiene sólo s. Se sigue $Y_P=Y_Q$. La conexión del §2 da un único Y para todos los P.

Ahora para cualquier F hay $f=|F\cap L_A|\ge m$. Se puede escoger una m-parte P de $L_A$ cuyo complemento sean t puntos presentes de F. Por §2 aplicado en $B_P$,
$$
               m\le |F\cap L_{B_P}|=f-t+|F\cap Y|.
$$
Así K igual a $L_A+Y$ tiene talla $3t+s$ y **toda** F tiene en K al menos $2t+s$ puntos. Esto contradice el [criterio de cadena](cadena.md), pues al omitir i puntos de K una pareja se corta en al menos $t+s+i$ puntos. Equivale aquí a aplicar el núcleo denso de López.
