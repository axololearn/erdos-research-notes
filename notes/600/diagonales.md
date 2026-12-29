# Levantamiento de tres colores y la expansión de todos los cortes

29 de diciembre de 2026 UTC. Refuerzo de [expansión](expansion.md) para [Erdős 600](https://erdosproblemaday.com/problem/600). Sea $F_r(n)$ el máximo de aristas en un grafo simple de orden n con entre uno y $t=r-1$ testigos por arista. Los testigos de una pareja son sus vecinos comunes.

## 1. Resultados

Para enteros $r\ge2$ y $a,n$ con $\lambda=n/a\in[5/3,5/2]$ se tiene
$$
          F_{r+1}(n)\ \ge\
          \left[\frac{11}{5}(\lambda-1)-O(a^{-1/2})\right] F_r(a).          \tag{1}
$$
La constante del error es absoluta. Si $\lambda=2$ se puede omitir el error. Para $a+b=n$ y $a,b\ge2n/5$ se sigue
$$
            F_r(a)+F_r(b)\le (65/66+O(n^{-1/2}))F_{r+1}(n).                \tag{2}
$$

**Aplicación a los óptimos.** Fijar r. Para todo grafo G admisible para $F_r(n)$ de grado medio d creciente con $g=1+F_{r+1}(n)-e(G)=o(d)$ existe una constante $c_r>0$ tal que para todo A con $1\le |A|\le n/2$,
$$
                       e_G(A,\overline A)\ge c_r |A|d .                     \tag{3}
$$
En particular en cada hipotética subsucesión con diferencia acotada todos los óptimos tienen un hueco espectral absoluto uniforme en su paseo simple. La [cota anterior](expansion.md) daba para $r\ge3$ una pérdida $d/n$ en los cortes grandes. El avance aquí es unir las dos escalas, aunque las partes cortadas tengan tamaños distintos y aunque algunas aristas tengan muchos testigos y otras sólo uno. Queda sin resolver si un óptimo con ese hueco espectral puede tener ganancia acotada.

## 2. Colores por vértice y tipos de arista

Partir de un grafo H admisible en a vértices. Poner $z=\lambda-2$, $q=\lambda/3$. Para cada vértice x elegir independientemente un subconjunto no vacío $X\subseteq\{1,2,3\}$, uniforme dado su tamaño. Si $z\ge0$ elegir tamaño tres con probabilidad z y dos en otro caso. Si $z\le0$ elegir tamaño uno con probabilidad $-z$ y dos en otro caso. Cada color tiene probabilidad q de estar en X. Cada par de colores distintos pertenece a X con probabilidad
$$
       u=\begin{cases}(1+z)/3&z\le0,\\(1+2z)/3&z\ge0.\end{cases}
$$

Usar las posiciones $x_i$ para $i\in X$. El grafo inicial en estas posiciones es el producto con $K_3$ restringido a las posiciones presentes. Por cada arista xy de H poner todas las $x_i y_j$ con $i\ne j$. Todo triángulo se proyecta a un triángulo original y cada testigo original aporta a lo sumo un testigo a una arista presente, con el color restante. Una arista puede por ahora no tener testigos.

Llamar privada a una arista de H con un solo testigo y múltiple a las demás. Modificaremos sólo las copias de las privadas. Por ello toda modificación de una privada afecta únicamente a los triángulos que se proyectan al único triángulo original que la contiene. Los triángulos originales de tipo k son los que tienen k aristas privadas, $0\le k\le3$. Sobre un triángulo de tipo cero no hacer nada.

Las condiciones que mantendremos son las siguientes.

* Cada arista sobre una privada queda en entre uno y $t+1$ triángulos.
* Sobre una múltiple se conservan todos los pares de colores distintos. En cada triángulo original en el que uno de esos pares tenía testigo inicial se le garantiza algún testigo. Basta este hecho para la cota inferior, sin pedir que se conserve siempre el mismo color.
* Tras corregir los excesos del tipo uno, cada arista sobre una múltiple tiene a lo sumo $t+1$ testigos en total. Al final se eliminan las aristas que todavía no tengan testigos. Esa eliminación no afecta a ningún triángulo.

Así cada arista múltiple aporta en esperanza como mínimo
$$
                         H_0=6q^2(2q-q^2)                                 \tag{4}
$$
aristas finales. En efecto, dado un par distinto presente en sus dos extremos, dos testigos originales distintos tienen independientemente probabilidad q de contener el color restante.

## 3. Los tipos tres y dos

En un triángulo de tipo tres usar hasta dos posiciones disponibles de cada vértice, tomando dos siempre que sea posible. Poner el tripartito completo de esas partes. Cada arista tiene uno o dos testigos, y la aportación esperada por privada es $\min(\lambda,2)^2$.

En un triángulo de tipo dos escribir xy para la múltiple y w para el otro vértice. Trabajar con el grafo bipartito L de pares distintos entre X e Y. Cada arista de L puede recibir como máximo un testigo procedente de w en esta sección. Cuando se prescriba una estrella de L a una posición de w, unir esta posición al centro y a las hojas de la estrella. Esto no crea triángulos con otras aristas de L, pues los vecinos elegidos son un solo punto de una parte y varios de la otra. La aportación entre las dos privadas es el número de hojas más uno por estrella. Se usarán estrellas disjuntas en aristas y posiciones de w distintas.

Si $z\le0$, unir una posición de w a todos los vértices de L que no sean aislados. Cada arista de L queda cubierta una vez y las privadas levantadas tienen grado de testigos entre uno y dos. La media por privada es $\lambda(1+z/3)$, pues una posición de x sólo queda aislada si Y es el singleton de su color. Hay una mejora cuando los tres tamaños son dos y X e Y omiten colores distintos. En tal caso L tiene tres aristas y cuatro vértices, y se pueden usar las dos estrellas centradas en X en dos posiciones de w. Se obtienen cinco enlaces en vez de cuatro. El suceso tiene probabilidad $(1+z)^3\cdot 2/3$, dando en media por privada
$$
                 D_-=(2+z)(1+z/3)+(1+z)^3/3.                               \tag{5}
$$

Si $z\ge0$, se distinguen los tamaños de X e Y.

* Ambos de tamaño dos. Cubrir por las dos estrellas centradas en X. El número medio de aristas de L es $8/3$, de modo que la media por privada es $(8/3+2)/2=7/3$.
* Uno de tamaño dos y otro de tamaño tres. Si w tiene dos posiciones, cubrir por las dos estrellas del lado de tamaño dos, con cuatro hojas en total. Si tiene tres posiciones, mantener el producto inicial y sólo sus enlaces privados que pertenezcan a algún triángulo. Hay cuatro triángulos de colores distintos, uno por cada arista de L, sin repeticiones de enlaces privados. La media por privada es $3+z$.
* Ambos de tamaño tres. Mantener sólo los enlaces privados del producto inicial que tengan testigo. Hay dos triángulos por posición de w, de modo que la media por privada es $4+2z$.

Ningún enlace privado conservado por el producto tiene más de un testigo. En las estrellas hay a lo sumo dos hojas porque en L se prohíbe la igualdad de colores. Se conservan los testigos iniciales de las múltiples en el sentido de la sección 2. Juntando las tres contribuciones da
$$
       D_+=(1-z)^2\frac73+2z(1-z)(3+z)+z^2(4+2z)
                  =\frac{7+4z+7z^2}3.                                     \tag{6}
$$

## 4. Tipo uno y exceso simétrico

En cada triángulo de tipo uno, con única privada yw y tercer vértice x, conservar las copias de yw de colores distintos exactamente cuando tengan testigo en el producto inicial. Se obtienen en media $6q^3$ aristas, cada una con un testigo. Además, por cada color j tal que $y_j,w_j$ existan y X tenga algún color distinto de j, proponer la arista diagonal $y_jw_j$ con probabilidad
$$
                             \rho=(1-q)/q .
$$
Es una probabilidad por $\lambda\ge5/3$. Usar monedas independientes entre sí y de todos los colores. Cada propuesta tiene uno o dos testigos. Poner $v=\max(0,-z)/3$. La probabilidad de que X sea el singleton de j es v, y la media de propuestas por privada es $3\rho q^2(1-v)$.

Corregir los excesos en las múltiples borrando únicamente propuestas. Fijar una arista múltiple xy y condicionar a la presencia de $x_i,y_j$, $i\ne j$. Entre los testigos originales de xy, sea k el número que dan triángulos de tipo uno. Los demás testigos contribuyen a lo sumo uno por triángulo. Para cada uno de esos k, llamado w, el número de testigos aportados por w sobre $x_i y_j$ es
$$
                {\bf1}_{h\in W}+B{\bf1}_{l\in W},                          \tag{7}
$$
donde h es el tercer color, $l=j$ si yw es la privada y $l=i$ si xw es la privada. Aquí W es el conjunto de colores de w y B es la moneda de parámetro $\rho$ de la diagonal correspondiente. En efecto, si $l\in W$ se cumple automáticamente el requisito de un color en el tercer vértice distinto de l, por la presencia condicionada de $x_i,y_j$. El primer sumando sigue presente porque el enlace privado de colores distintos tenía ese triángulo inicial.

Al restar uno en (7) queda una variable R en $\{-1,0,1\}$ de media cero, pues $q+\rho q=1$. Es simétrica y $\mathbb P(R=1)=\rho u$. Las k variables son independientes para esa arista levantada, pues los vértices w son distintos y las monedas también. Para su suma S el exceso por encima de $t+1$ es a lo sumo $(S-1)_+$. La unidad de holgura adicional en el problema de Erdős se usa aquí. Por simetría y $(x-1)_+\le x^2/4$ para $x\ge0$,
$$
            \mathbb E(S-1)_+
              =\frac12\mathbb E(|S|-1)_+
              \le\frac18\mathbb E S^2=\frac{k\rho u}{4}.                   \tag{8}
$$

Por cada arista levantada sobre una múltiple, elegir tantas propuestas que aporten un testigo allí como su exceso efectivo por encima de $t+1$. Hay suficientes, pues sin propuestas cada testigo original aporta a lo sumo uno. Para una arista fija cada propuesta le aporta a lo sumo un testigo. Borrar la unión de esas elecciones sólo reduce los excesos y no quita ningún testigo del producto inicial. Una diagonal superviviente mantiene sus testigos, pues sus otras dos aristas están sobre múltiples.

Sumar (8) sobre los seis pares ordenados de colores distintos con probabilidad de presencia $q^2$. La suma de k sobre las aristas múltiples de H es dos veces el número de triángulos de tipo uno. Por tanto, en la media global de este tipo, se borran a lo sumo $3 q^2\rho u$ propuestas por privada. La aportación media final por privada es al menos
$$
                 P=6q^3+3\rho q^2(1-v-u).                                 \tag{9}
$$

## 5. Una cota común y el ajuste del orden

Poner $L=(11/5)(1+z)$. La aportación de tipo tres supera L en todo el intervalo. La función $H_0-L$ de (4) es creciente, pues la derivada de $H_0$ respecto de z es $4q^2(3-2q)$ y en $q\ge5/9$ es mayor que $11/5$ hasta $q=5/6$. En $z=-1/3$ ya se tiene $H_0>L$.

Los otros cuatro polinomios menos L son
$$
\begin{array}{ll}
 P-L=1/45+11z/45+10z^2/9+2z^3/9,& -1/3\le z\le0,\\
 D_--L=2/15+7z/15+4z^2/3+z^3/3,& -1/3\le z\le0,\\
 P-L=1/45-z/5+4z^2/3+4z^3/9,& 0\le z\le1/2,\\
 D_+-L=2/15-13z/15+7z^2/3,& 0\le z\le1/2 .
\end{array}
$$
Acotar $z^3$ por abajo por $-z^2/3$ en las dos primeras líneas y por cero en la tercera deja cuatro cuadráticas de coeficiente principal positivo y discriminante negativo. Por linealidad el número esperado de aristas finales es al menos $L e(H)$.

El número aleatorio M de posiciones tiene media n y varianza a lo sumo $a/4$. Si faltan posiciones añadir aislados. Si sobra, elegir n posiciones al azar y conservar las aristas que quedan en algún triángulo completo de la restricción. Para cada arista anterior fijar un testigo y usar la probabilidad de perder alguno de sus tres vértices, a lo sumo $3(M-n)/M$. El coste medio incondicional es $O(e(H)/\sqrt a)$, ya que antes de recortar hay a lo sumo $9e(H)$ aristas y $\mathbb E|M-n|\le\sqrt a/2$. En $\lambda=2$ no hay fluctuaciones. Tomar H óptimo prueba (1).

Si $a+b=n$ y $2n/5\le a\le b$, aplicar (1) a ambos órdenes, invertir las cotas y sumar. Como $1\le b/a\le3/2$ se tiene
$$
         \frac5{11}\left(\frac ab+\frac ba\right)
             \le\frac5{11}\left(\frac23+\frac32\right)=\frac{65}{66}.
$$
Esto demuestra (2).

## 6. Cortes de tamaños alejados y consecuencia espectral

Para (3) basta excluir una sucesión de cortes $A,B$ con $a=|A|\le b=|B|$, $a\ge\beta n$ y $l=e_G(A,B)=o(ad)$, por el [argumento de los cortes pequeños](expansion.md#1-costes-de-aislar-y-sustituir-una-parte). El caso $a\ge2n/5$ ya es imposible por (2), pues al aislar las partes y borrar las aristas internas sin testigos se pierden en total $O_r(l)=o(e(G))$ aristas.

Supóngase pues $\lambda=n/a\ge5/2$. Sea H el grafo admisible que queda en A al aislar las partes y quitar las aristas sin testigo. La desigualdad de clonado [usada antes](expansion.md#1-costes-de-aislar-y-sustituir-una-parte) da $d_G(x)+s(x)\ge\Delta(G)-o(d)$ para todo x, con $s(x)$ el número de aristas de testigo único x. Al sumar en A se tiene
$$
         \sum_{x\in A}s(x)\le e_G(A)+O_r(l).
$$
Cada arista contada fuera de A requiere un triángulo que toca el corte, y cada arista del corte está en a lo sumo t triángulos. De la cuenta de grados y $e(H)=e_G(A)-O_r(l)$ resulta
$$
    3e(H)\ge a\Delta(G)-o(ad),\qquad
    e(G)\le\left(1+\frac32(\lambda-1)+o(1)\right)e(H).                       \tag{10}
$$
En la segunda se acotaron las aristas de B por $b\Delta(G)/2$, usando $\lambda\le1/\beta$.

Para cualquier grafo T de h vértices con exactamente un testigo por arista, su producto con H en que se exige adyacencia en ambas coordenadas tiene $ha$ vértices y $2e(T)e(H)$ aristas. Sigue siendo admisible para $F_r$, pues el número de testigos es el producto de los dos números originales. Al restringir uniformemente a n vértices si $n<ha$ y suprimir las aristas sin testigos se conserva en esperanza al menos la fracción $\binom n3/\binom{ha}3$ por el testigo fijado por arista. Si $n\ge ha$ se completa con aislados.

* Para $5/2\le\lambda\le3$, usar un triángulo. El multiplicador en $e(H)$ es al menos $2\lambda^3/9-o(1)$.
* Para $3\le\lambda\le4$, usar el triángulo entero y obtener seis.
* Para $4\le\lambda\le5$, usar dos triángulos con sólo un vértice en común. Se obtiene al menos $12(\lambda/5)^3-o(1)$.
* Para $\lambda\ge5$, usar $k=\lfloor(\lambda-1)/2\rfloor$ triángulos con sólo un vértice común a todos, disjuntos en el resto. Se obtiene $6k$.

Todos estos factores superan $1+3(\lambda-1)/2$ por una constante positiva uniforme. En los dos tramos cúbicos basta el extremo izquierdo y comparar derivadas. En el último se usa $\lambda<2k+3$ y $k\ge2$. Esto contradice (10) y $g=o(d)$, pues $e(H)\gg ad$. Queda probado (3).

El [argumento espectral](expansion.md#4-el-hueco-espectral) se aplica ahora con $h=1$ para todos los r. Equivalentemente, para la raíz superior no trivial basta ya integrar los cortes de la parte positiva o negativa respecto de la mediana mediante la desigualdad (5) de aquella sección, válida ahora para cualquier soporte de peso a lo sumo un medio. La cota contra la raíz negativa usaba sólo la cobertura por triángulos.

## 7. Márgenes numéricos adicionales

Las [dos](../review-600-37.md) [revisiones](../review-600-38.md) de IA no detectaron fallo. La segunda señaló un refuerzo que se obtiene de las mismas desigualdades. Para $\lambda=2$ el mínimo de las cuatro contribuciones es $20/9$, sin error de recorte. En general se puede reemplazar $11/5$ por $441/200$ en (1) **sin error para a suficientemente grande**, uniformemente en r. Basta restar $(1+z)/200$ en las cuatro cuadráticas inferiores del apartado 5. Los cuatro discriminantes siguen siendo negativos, y las otras dos funciones conservan margen estricto. La holgura positiva del mínimo en el compacto absorbe el error de recorte. Ahora (2) admite $1300/1323$ sin error para n grande. El [control racional](../../experiments/600/check_diagonals.py) comprueba los discriminantes y verifica las máscaras de tipo dos en puntos suficientes para determinar sus polinomios de grado a lo sumo tres en cada intervalo.
