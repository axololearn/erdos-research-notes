# Un ciclo de orden p en las pendientes de una curva plana

29 de diciembre de 2026 UTC. Lema geométrico para [la dispersión de curvas en planos de André](curvas.md). Se usa la terminología de [monodromía de las pendientes](monodromia.md), pero aquí aparecen polos de índice p y ramificación no moderada.

## Lema

Fijar $D\ge2$. Trabajar sobre $k=\overline{\mathbf F}_p$, para p suficientemente grande según D, con $p\equiv1\bmod D!$. Sea $\mathcal C$ una curva plana irreducible de grado a lo sumo D y sean $x,y$ las funciones coordenadas en su modelo proyectivo liso X. Suponer que ambas son no constantes y que $m=\deg(x)\ge2$. Para un punto afín liso P considerar
$$
                 R_P=\frac{y-y(P)}{(x-x(P))^p}:X\to\mathbf P^1.
$$
Salvo a lo sumo $O_D(p^{2D})$ puntos P, el grado de la aplicación es
$$
                N=mp-1+L,
$$
donde L es la suma de los órdenes de los polos de y en los que x es finito. El grupo geométrico sobre los N puntos de la fibra genérica contiene al alternante $A_N$. Las constantes sólo dependen de D y no de los coeficientes de $\mathcal C$.

El grado de una función es el de su divisor de polos. Por intersección con rectas, $m,\deg(y)\le D$ y por tanto $L\le D$. Las aplicaciones x e y son separables por sus grados menores que p. El género de X es a lo sumo $(D-1)(D-2)/2$.

## 1. Los polos genéricos y la condición necesaria sobre los primeros coeficientes

Descartar los valores de x sobre los que hay un punto en el infinito del modelo plano, un punto singular afín o ramificación de x o de y. Para el infinito se descartan sólo los valores finitos correspondientes a ramas sobre esos puntos. Basta excluir $O_D(1)$ valores por el grado, Bézout con una derivada no nula y [Riemann–Hurwitz](https://stacks.math.columbia.edu/tag/0C1B). Así la fibra de x por P consta de m puntos afines lisos con coordenadas y distintas y derivadas $dy/dx$ no nulas.

Los polos de $R_P$ son P con orden $p-1$, los otros $m-1$ puntos Q de esa fibra con orden p, y los polos que contribuyen a L con sus mismos órdenes. En un polo de x el denominador domina a cualquier polo de y, por lo que allí hay un cero. Esto da la fórmula de N. La aplicación es separable, pues $dR_P=dy/(x-x(P))^p$ no se anula idénticamente.

En cada Q de índice p usar el parámetro $u=x-x(P)$ y escribir
$$
        R_P=u^{-p}(a_Q+b_Q u+O(u^2)),\qquad
        a_Q=y(Q)-y(P),\quad b_Q=(dy/dx)(Q).
$$
Aquí $a_Q,b_Q$ son no nulos. Escoger $\beta_Q^{p-1}=b_Q$ y poner
$$
                        c_Q= a_Q/\beta_Q^p.                            \tag{1}
$$
Cambiar la raíz sólo multiplica $c_Q$ por un elemento de $\mathbf F_p^*$. Vamos a probar que para casi todo P estos $m-1$ escalares de k son independientes sobre $\mathbf F_p$, y después usaremos esta propiedad para separar las ramificaciones de los distintos Q.

## 2. Independencia en el cuerpo de funciones

Sea M el cuerpo de descomposición sobre $k(x)$ de la ecuación de la curva en y. Su grado es a lo sumo $m!$. Denotar las raíces por $y_0,\ldots,y_{m-1}$, distinguiendo $y_0$ para representar P. Las derivadas $y_j'=dy_j/dx$ son no nulas. En M las funciones $x,y_j,y_j'$ tienen grados acotados en términos de D. Para x y las raíces se sigue del grado de M y los grados en X, pues al subir una función se multiplica su grado por el grado de la extensión. Para las derivadas usar $-F_x(x,y_j)/F_y(x,y_j)$ si $F=0$ es la ecuación de la curva. Los grados de sumas, productos y cocientes se acotan por la suma de los grados de los términos, por sus divisores.

En particular, para p grande según D, un cociente no constante de dos derivadas no es potencia de orden $p-1$ en M. También, si $y_i'=\nu y_j'$ para $\nu\in k^*$ entonces $y_i=\nu y_j+\gamma$ para una constante $\gamma\in k$. En efecto, una función no constante de derivada nula tiene cada polo de orden divisible por p, como se ve en la serie local, y el grado de la diferencia aquí es menor que p. Se usa que x es separante en M.

Cada transformación $Y\mapsto\nu Y+\gamma$ así obtenida permuta las m raíces. Para verlo, aplicar los automorfismos de M sobre $k(x)$ a la igualdad y usar transitividad. El grupo de transformaciones afines que las permuta se inyecta en el simétrico de grado m porque dos imágenes fijan una transformación afín. Como $p>m$ no contiene traslaciones no triviales, que tendrían orden p. En particular dos transformaciones de este grupo con el mismo multiplicador son iguales. Sus multiplicadores tienen orden divisor de $m!$ y por $p\equiv1\bmod D!$ pertenecen a $\mathbf F_p^*$.

Para $1\le j<m$ adjuntar simultáneamente $\beta_j^{p-1}=y'_j$, formando un cuerpo B sobre M de grado a lo sumo $(p-1)^{m-1}$. Es una extensión de Galois porque todas las raíces de la unidad están en k. Afirmamos que
$$
                         c_j=(y_j-y_0)/\beta_j^p
$$
son independientes sobre $\mathbf F_p$.

Cada automorfismo sobre M multiplica a cada $c_j$ por un escalar de $\mathbf F_p^*$. Si hubiera una relación no nula con el menor número posible de sumandos, todos los términos de su soporte tendrían el mismo multiplicador bajo cada automorfismo. En caso contrario, restando la relación original multiplicada por uno de esos escalares de la relación transformada se acortaría el soporte. De aquí $\beta_i/\beta_j\in M$ entre los índices del soporte, ya que la potencia p es biyectiva en $\mathbf F_p^*$. Así $y'_i/y'_j$ es potencia de orden $p-1$ en M y por lo anterior es constante.

Fijar una raíz Y del soporte. Escribir $y_j=\nu_j Y+\gamma_j$ en ese soporte. Los $\nu_j$ son distintos y están en $\mathbf F_p^*$. Tomando $\beta$ para Y, se tiene $\beta_j=\mu_j\beta$ con $\mu_j\in k^*$ y $\mu_j^{p-1}=\nu_j$. Los escalares $w_j=\mu_j^{-p}$ son linealmente independientes sobre $\mathbf F_p$. Son vectores propios no nulos de la transformación lineal $w\mapsto w^p$ en k sobre $\mathbf F_p$, con valores propios distintos $\nu_j^{-1}$.

La hipotética relación, tras multiplicar por $\beta^p$, quedaría
$$
              \sum_j h_j w_j(\nu_j Y+\gamma_j-y_0)=0,
                    \qquad h_j\in\mathbf F_p^* .
$$
El coeficiente de $y_0$ no es cero por independencia. Por tanto $y_0$ es función afín de Y con coeficiente no nulo, pues $y_0$ no es constante. El mismo argumento de simetrías da $y_0=\nu_0Y+\gamma_0$ con $\nu_0\in\mathbf F_p^*$ distinto de todos los $\nu_j$ del soporte. El coeficiente de Y sería $\sum h_j w_j(\nu_j-\nu_0)=0$, de nuevo imposible. Esto demuestra la afirmación.

## 3. Especialización

Cada $c_j$ en B tiene grado $O_D([B:M])$. En efecto la contribución del denominador es $p/(p-1)$ veces el grado de $y'_j$ subido a B. Por tanto para cada elección no trivial de coeficientes en $\mathbf F_p$ su combinación lineal tiene a lo sumo $O_D([B:M])$ ceros contando multiplicidad. Hay menos de $p^{m-1}$ combinaciones no triviales. Excluir las imágenes en la recta de x de todos esos ceros, en total $O_D(p^{2m-2})$ valores.

Para cada P que resta, tomar una plaza de B sobre el punto de $k(x,y_0)$ correspondiente a P. Las m raíces se especializan en las m ramas distintas sobre $x(P)$, pues se retiraron las fibras excepcionales en §1 y las raíces son finitas y distintas. Las derivadas se especializan por la expresión implícita y los $\beta_j$ en raíces de sus valores no nulos. Por tanto (1) es independiente para esta elección de las raíces y en consecuencia para todas. Las exclusiones hasta aquí cuestan $O_D(p^{2D})$ puntos P, incluso al pasar de valores de x a puntos.

## 4. Separar los ciclos de orden p

Escribir A para el parámetro de la base $R_P=A$ y completar en el infinito. Pasar primero a $k((t))$ con $t^{p-1}=1/A$. Para una de las ramas Q de orden p, su extensión local de grado p compuesta con este cambio sigue teniendo grado p sobre $k((t))$, por coprimalidad. Poner $w=u/(\beta_Q t)$ en esa extensión, con valoración normalizada por $v(t)=1$. Se tiene $v(u)=(p-1)/p$ y $v(w)=-1/p$. La ecuación de §1 da
$$
                    w^p-w=c_Q/t+E,\qquad v(E)\ge 1-2/p>0.
$$
En efecto el término lineal usa $\beta_Q^{p-1}=b_Q$ y el resto tiene valoración al menos $2v(u)-1$. En el cuerpo completo se resuelve $z^p-z=E$ por la serie convergente $z=-\sum_{j\ge0} E^{p^j}$. Así $w-z$ satisface la ecuación de Artin–Schreier con término $c_Q/t$. No tiene raíz en $k((t))$, pues una diferencia $h^p-h$ con polo tiene orden de polo múltiplo de p. La extensión generada por una raíz es de Galois y su grupo está en las traslaciones por $\mathbf F_p$, pues todas las raíces se obtienen sumando esas constantes. Debe tener grado p y por ello es toda la extensión de esta rama.

Las extensiones de las $m-1$ ramas juntas tienen grupo completo de traslaciones independientes. Si su grupo fuera un subespacio propio de $\mathbf F_p^{m-1}$, un funcional no nulo que lo anule daría una combinación lineal de las raíces en $k((t))$. Su diferencia de Artin–Schreier tendría un polo simple por la independencia de los $c_Q$, imposible. Las restantes ramas son moderadas y se descomponen sobre un cambio adicional de grado primo con p, extrayendo raíces del parámetro tras absorber las unidades. Por coprimalidad se conserva el grupo completo de las ramas de orden p al hacer ese cambio.

Por tanto en la fibra genérica existe un p-ciclo que fija todos los demás puntos. En efecto, tras esos cambios locales se puede actuar sólo en las p ramas de una de las extensiones anteriores. El grupo sobre la base local ampliada actúa en las raíces como subgrupo del geométrico sobre $k(A)$, por restricción al cuerpo de descomposición generado por ellas. El argumento usa la descomposición local usual de una cubierta separable en las extensiones de los completados de los puntos sobre el lugar considerado.

## 5. Primitividad

Si hubiera un sistema de bloques no trivial, el tamaño b de un bloque sería al menos p. Un p-ciclo no puede mover bloques completos de tamaño mayor que uno, porque tendría que mover p de ellos. Así su soporte cabe en un bloque. La curva intermedia dada por el estabilizador de ese bloque proporciona una factorización
$$
               X\xrightarrow{\psi}Y\xrightarrow{\phi}\mathbf P^1_A
$$
de grados b y $a=N/b$ respectivamente. Son separables, con $1<a\le m+D/p<p$ para p grande.

La aplicación $\phi$ no se ramifica sobre el infinito. Si tuviera un punto ramificado de índice $j>1$ sobre él, a ningún polo de orden p le sería posible estar encima de ese punto, pues $1<j<p$. Los demás polos de $R_P$ suman órdenes $p-1+L\le p-1+D$, mientras que la fibra superior de ese punto aportaría $bj\ge 2p$.

Tampoco puede ramificarse sobre un valor finito no nulo. Toda ramificación de $R_P$ sobre ese valor ocurre donde x e y son finitos y $x\ne x(P)$. Allí el índice es el de y porque el denominador tiene expansión constante no nula hasta orden $p-1$ y el índice de y es menor que p. La suma de los índices de los puntos ramificados sobre el valor es por tanto $O_D(1)$ por Riemann–Hurwitz para y, ya que $j\le2(j-1)$ para $j\ge2$. Una ramificación de $\phi$ exigiría al menos $2b$ en esta cuenta.

Queda como posible sólo el valor cero, con ramificación moderada por $a<p$. La suma de las contribuciones a Riemann–Hurwitz de $\phi$ sería a lo sumo $a-1$, menor que $2a-2$, imposible aun para Y de género cero. Esto prueba la primitividad de la acción. El p-ciclo tiene $N-p\ge p-1$ puntos fijos, por lo que [Jones, corolario 1.3](https://arxiv.org/pdf/1209.5169#page=2) da la inclusión de $A_N$ que se quería. $\square$
