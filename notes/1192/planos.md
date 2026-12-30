# Muchas proyecciones uniformes obligan a una unión de planos

30 de diciembre de 2026 UTC. [Erdős 1192](frontera.md). Una familia de sumandos en un espacio vectorial primo puede tener un número constante de representaciones de cada blanco sin ser una teselación simple. Se estudia el coste de esa hipótesis sin imponer parametrización ni un algoritmo de descodificación.

## 1. Teorema

Fijar enteros $r\ge3,\ C\ge1$ y un real $\delta>0$. Sea p primo suficientemente grande en función de estos parámetros. Para $A\subseteq\mathbb F_p^r$ con $0<|A|\le Cp$, suponer que al menos $\delta p^r$ formas lineales $\lambda$ tienen el mismo número de puntos de A en cada fibra de $\lambda$. Entonces A está contenido en una unión de $O_{r,C,\delta}(1)$ planos afines de dimensión dos sobre $\mathbb F_p$.

**Consecuencia.** Sean $A_1,\ldots,A_r\subseteq\mathbb F_p^r$ no vacíos y sea k un entero positivo fijo. Si cada elemento tiene exactamente k representaciones como $a_1+\dots+a_r$ con $a_i\in A_i$, entonces
$$
              \max_i E_r(A_i)\gg_{r,k}p^{2r-2}.
$$
Aquí $E_r$ cuenta parejas de r-tuplas ordenadas con la misma suma. Para $k=1$ el teorema de Rédei da un factor rectilíneo y una cota mejor. La aplicación que interesa es la multiplicidad mayor que uno.

En efecto, $\prod |A_i|=k p^r$. Si algún tamaño es múltiplo de $p^2$, Cauchy ya da $E_r(A_i)\ge |A_i|^{2r}/p^r\ge p^{3r}$. En otro caso, para $p>k$, cada tamaño es múltiplo de p y a lo sumo $kp$. En todo carácter no trivial se anula el producto de las transformadas. La anulación de la transformada para una forma equivale a la uniformidad de sus fibras, por el polinomio ciclotómico $1+X+\cdots+X^{p-1}$. Algún factor satisface el teorema con $\delta=1/(2r)$. Un plano contiene $\gg_{r,k}p$ de sus puntos y las r-sumas de esos puntos ocupan a lo sumo $p^2$ posiciones, lo que concluye por Cauchy.

El mismo argumento con $C$ dado se aplica a cualquier multiplicidad si todos los tamaños son a lo sumo $Cp$. La hipótesis de multiplicidad constante es esencial en el paso de Fourier. Una cubierta que varíe con el blanco no está excluida.

## 2. Anulación de momentos e interpolación

Fijar $\eta=\min(\delta/2,1/4)$ y $m=\lfloor\eta p\rfloor$. Usando cualquier forma uniforme se obtiene $|A|=cp$ con $1\le c\le C$. Para $0\le j\le m$ el polinomio en las coordenadas de $\lambda$
$$
                   \sum_{x\in A}(\lambda(x))^j
$$
es nulo en todas las formas uniformes, pues la suma de las potencias j en el cuerpo es cero, con la convención de monomio constante para $j=0$. Si no fuera idénticamente cero tendría a lo sumo $j p^{r-1}$ ceros. Como $j<p$ todos los multinomiales de este grado son invertibles. Queda
$$
                 \sum_{x\in A} Q(x)=0 \quad(\deg Q\le m)              \tag{1}
$$
incluso para coeficientes en la clausura algebraica.

**Lema de interpolación.** Sea S un conjunto de a lo sumo $Cp$ puntos del plano sobre esa clausura, con pesos todos no nulos que anulan las evaluaciones de grado a lo sumo m. Entonces S está en una curva de grado acotado en términos de $C,\eta$.

Tomar un polinomio sin factores repetidos f de grado $d=O_C(\sqrt p)$ que se anule en S, por dimensión de los polinomios de dos variables y eliminación de repeticiones. Llamar pesados a los factores irreducibles $f_i$ de grado $d_i$ con al menos $m d_i/10$ puntos de S. Para el recuento de sus grados hay que evitar contar dos veces las intersecciones. Por Bézout,
$$
       \sum_i |S\cap V(f_i)|\le |S|+\sum_{i<j}d_i d_j
          \le Cp+d^2/2.
$$
Por tanto el producto H de los factores pesados tiene grado acotado. Multiplicar los pesos por H y quitar sus ceros. Si queda algún punto, el conjunto restante $S'$ está en $F=f/H$, y anula con pesos no nulos el grado $m-\deg H$.

Para cada factor ligero $f_i$ tomar un polinomio $g_i$ de grado a lo sumo $b=\lfloor m/3\rfloor$ que se anula en $S'\cap V(f_i)$ sin ser divisible por $f_i$. Existe porque la dimensión de polinomios de grado a lo sumo b módulo los múltiplos de $f_i$ es
$$
 \binom{b+2}2-\binom{b-d_i+2}2=d_i(2b+3-d_i)/2>m d_i/10
$$
para p grande. El polinomio $g=\sum_{i\text{ ligero}}g_i F/f_i$ se anula en $S'$ y es coprimo a F por reducción módulo cada $f_i$.

Dos curvas coprimas de grados u y v que contienen un conjunto finito no vacío permiten interpolar cualquier dato en ese conjunto en grado $u+v-2$. Homogeneizar con los grados reales y elegir una recta en el infinito que evite todas las intersecciones proyectivas. En esa carta las formas líderes de los dos polinomios son binarias coprimas. Sus múltiplos llenan cada grado $l\ge u+v-1$ por dimensión, ya que los múltiplos comunes son los del producto. Interpolar primero a grado libre y reducir el grado sucesivamente con ambos polinomios. Para volver a las coordenadas iniciales homogeneizar a grado $u+v-2$ y deshacer el cambio proyectivo, compensando de antemano cada valor por la potencia de la coordenada de cambio de carta, nunca nula. Aquí $u+v-2\le 2d+b\le m-\deg H$. Aislar un punto contradice la anulación. Esto prueba el lema.

## 3. De las proyecciones a curvas espaciales

Fijar una forma uniforme s y completarla a coordenadas $s,t_2,\ldots,t_r$. Para cada pareja $(s,t_i)$ la imagen de A con pesos de multiplicidad cumple el lema por (1). Los pesos están entre 1 y $c<p$ por la elección de s. En la prueba del lema ningún factor vertical $s-a$ es pesado, pues contiene a lo sumo c puntos. Así se dispone de ecuaciones
$$
                     H_i(s,t_i)=0\quad(2\le i\le r)
$$
de grado acotado sin factores verticales que contienen a A. Para cada s fijo hay sólo un número acotado de soluciones simultáneas, incluso sobre la clausura. El lugar común tiene dimensión a lo sumo uno y suma de grados acotada por Bézout, y contiene A. Las componentes puntuales, si las hay, se pueden incluir en planos.

## 4. Direcciones de cuerdas

Sean B y D curvas irreducibles de grados acotados sobre la clausura algebraica, con B no contenida en un plano afín. Se admite $B=D$. La clausura de la imagen de
$$
          (x,y)\longmapsto [x-y]\qquad (x\in B,\ y\in D,\ x\ne y)
$$
tiene dimensión dos. Si D es una recta, para cada x exterior se obtiene una recta proyectiva de direcciones por clausura. Si todas éstas fueran la misma recta proyectiva, B estaría en el plano que pasa por D con ese espacio de direcciones. Por tanto bastará tratar D no rectilínea.

Si la dimensión fuese uno, con curva imagen Z, para cada x fijo las direcciones desde x serían densas en Z pues D no es una recta. En el cono de Z, en cada dirección genérica desde un punto suave x, el espacio tangente vectorial contiene la recta vectorial $T_x B$, por derivar la diferencia en la primera variable. El espacio tangente al cono en un punto no nulo sólo depende de la dirección. Tomar un conjunto finito de puntos suaves cuyas tangentes generen el espacio de todas ellas. Intersecando los abiertos densos correspondientes de Z, este espacio cabe en un espacio de dimensión dos. Toda forma lineal que lo anula tiene diferencial cero en B. Una función no constante de este tipo sobre la normalización proyectiva de B tendría grado a lo sumo $\deg B<p$ por las secciones de hiperplanos, mientras que una función inseparable tiene grado al menos p. Por tanto B estaría contenida en un plano afín.

Salvo un número acotado de direcciones, cada dirección se obtiene de un número acotado de parejas distintas de puntos. Para justificar la uniformidad, en una carta de direcciones con denominador no idénticamente nulo tomar dos razones u,v de las coordenadas de la diferencia que sean algebraicamente independientes. La clausura afín del grafo de u,v sobre $B\times D$ es superficie irreducible de grado acotado por Bézout, al quitar denominadores y tomar la componente que domina el abierto. Para cada coordenada t de x o de y, la clausura de su proyección a $(u,v,t)$ es una superficie irreducible de grado acotado, pues la proyección lineal no aumenta el grado. El producto H de los coeficientes principales en t de sus ecuaciones es un polinomio no nulo en u,v de grado acotado. Fuera de $H=0$ hay un número acotado de pares por valor de $(u,v)$. La sección $H=0$ del grafo tiene dimensión a lo sumo uno y un número acotado de componentes. Cada fibra de dirección de dimensión positiva contiene una curva que, en el grafo, tiene como clausura una de estas componentes. Una componente sirve para una sola dirección porque la dirección es regular en el abierto. Toda fibra finita tiene cardinal acotado por Bézout, incluso en la sección, pues se imponen ecuaciones lineales a la diferencia y se descarta la diagonal. Repetir en las r cartas. El [control de la curva única](../review-1192-cuerdas.md) detalla las herramientas usadas.

## 5. Recuento de las proyecciones

Asignar a las componentes planas de §3 todos los puntos de A que contienen, incluyendo componentes puntuales y rectas. Repartir el resto entre las componentes no planas que los contienen. Fijar una de éstas B y el conjunto U de puntos que recibió. Escribir $n_L$ para el número de cuerdas ordenadas de x en U a y en A, con $y\ne x$ y dirección L. Afirmamos
$$
                   \sum_L n_L^2=O_{r,C,\delta}(|U|p).             \tag{2}
$$
Separar y por componente D, usando Cauchy para la unión acotada. El caso puntual es inmediato. Por §4 salvo en un número acotado de direcciones la multiplicidad es acotada, y el recuento total es a lo sumo $|U|Cp$. En una dirección excepcional cada x da a lo sumo $\deg D$ opciones de y por Bézout en la recta por x. Si D es recta se usa que $x\notin D$ por la asignación inicial. Por tanto las excepcionales cuestan $O(|U|^2)$ y se obtiene (2).

Para una forma lineal aleatoria uniforme, incluida la forma cero, contar
$$
           X=\sum_L n_L\,1_{\{\lambda(L)=0\}} .
$$
Cada indicador tiene media $1/p$ y dos indicadores distintos son independientes. Luego
$$
       \mathbb E X=|U|(cp-1)/p,\qquad
       \operatorname{Var} X=\frac{p-1}{p^2}\sum_L n_L^2=O(|U|).
$$
Pero en la proporción al menos $\delta$ de formas uniformes se tiene exactamente $X=|U|(c-1)$, de modo que la varianza es al menos $\delta |U|^2(1-1/p)^2$. Resulta $|U|=O(1)$.

Los puntos de A en cada componente plana sobre la clausura están ya en un plano afín sobre el cuerpo primo. En efecto el rango de una matriz de diferencias de puntos racionales es el mismo sobre ambos cuerpos. Se añaden a lo sumo un número acotado de planos para los puntos restantes, concluyendo el teorema.

La anulación de momentos y la uniformidad de fibras se usan de formas distintas. La primera produce curvas de grado acotado y la segunda aplica la concentración a las cuerdas que salen de una sola componente no plana. En particular no se supone ninguna cota para cuerdas paralelas entre dos componentes planas.
