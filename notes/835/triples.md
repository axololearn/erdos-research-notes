# Tres bloques con un primer bloque fijado

29 de diciembre de 2026 UTC. [Antecedentes y alcance de la búsqueda](frontera.md). La [propuesta de Aleznox del 21 de diciembre](https://erdosproblemaday.com/submission/ztd629) ya da la ley promediada sobre los cambios de nombres de los puntos, incluyendo los del primer bloque. Aquí se deduce por dos matrices la cuenta para cada A individual, incluso si sólo se tienen una o dos clases. El paso principal respecto a la propuesta previa es la [prueba de integridad general](congruencia.md). El problema general sigue abierto.

## 1. Fórmula

Sean $k\ge2$ par, $p=k+1$ y una coloración como en el 835. Llamar bloques a todos los k-subconjuntos de $[2k]$. Fijar uno A de color a. Dar dos colores b y c, permitiendo toda igualdad. Para cada vector $v=(v_{ijl})_{i,j,l=0,1}$ de enteros no negativos cuya suma es $2k$ y que tiene suma k en cada una de las seis caras del cubo, contamos parejas ordenadas B,C de colores b,c tales que
$$
 v_{ijl}=\#\{x:([x\in A],[x\in B],[x\in C])=(i,j,l)\}.
$$
Poner $s=|A\setminus B|$, $t=|A\setminus C|$, $u=|B\setminus C|$, leídos de v, y
$$
 M=\frac{(k!)^2}{\prod_{ijl}v_{ijl}!},\qquad
 h(d)=\frac{(-1)^d}{\binom kd},\qquad L_{xy}=p[x=y]-1.
$$
Con variables $X_{ijl}$, tomar las dos matrices $X_i=(X_{ijl})_{j,l}$. Sea $\Delta$ el discriminante del cuadrático $\det(X_0+zX_1)$ y sea $D_v=[X^v]\Delta^{k/2}$. En particular, el signo es el de $b^2-4ac$ para los coeficientes del cuadrático.

**Proposición.** El número solicitado es
$$
 \boxed{\displaystyle
 \frac{ M\left(1+L_{ab}h(s)+L_{ac}h(t)+L_{bc}h(u)\right)
        +(L_{ab}L_{ac}-L_{bc})D_v}{p^2}.}                        \tag{1}
$$
Por tanto depende de A sólo mediante su color. La fórmula sigue siendo válida si sólo se dispone de las dos clases de B y C, iguales o disjuntas, cada una un $S(k-1,k,2k)$, interpretando $[a=b]$ y $[a=c]$ como pertenencia de A a la clase correspondiente.

## 2. Dos hechos elementales

Para un color b escribir $f_b(B)=p[B\text{ de color b}]-1$. La suma de $f_b$ sobre las extensiones de cualquier $(k-1)$-conjunto es cero. Se obtiene de la propiedad de Johnson, pues todas las extensiones son vecinas dos a dos y hay p de ellas. La suma sobre los k-subconjuntos de un $(k+1)$-conjunto también es cero por hipótesis. En el caso de una clase Steiner aislada, la segunda condición se sigue de la primera. En efecto, dentro de un $(k+1)$-conjunto hay a lo sumo uno de sus bloques, y el número medio es uno por doble conteo.

Para todo conjunto U de tamaño menor que k, la suma de $f_b$ sobre los bloques que lo contienen también es cero, sumando la condición de extensiones. Por tanto para cada A fijo
$$
                  \sum_{B:|A\setminus B|=d} f_b(B)
                  =f_b(A)(-1)^d\binom kd .                       \tag{2}
$$
Basta desarrollar $\sum_B f_b(B)(1+w)^{|A\cap B|}$, donde sólo sobrevive $f_b(A)w^k$. Esta fórmula de dos bloques es antecedente. Nótese que hay $\binom kd^2$ elecciones de B en la esfera. También se deduce $f_b(A^c)=f_b(A)$.

El segundo hecho es una unicidad de polinomios en dos matrices. Supongamos que
$$
 P(RX_0S,RX_1S)=(\det R\det S)^kP(X_0,X_1)                          \tag{3}
$$
para matrices complejas invertibles R,S de orden dos. Entonces P viene determinado por su restricción a las parejas de matrices diagonales. En efecto, cuando $X_0$ es invertible y $X_0^{-1}X_1$ tiene dos autovalores distintos, tomar S que lo diagonalice y $R=S^{-1}X_0^{-1}$. Esto lleva las matrices a la identidad y a una diagonal. Las condiciones definen un abierto no vacío y dos polinomios iguales allí son iguales en todas partes.

## 3. El producto de las dos funciones centradas

Formar el polinomio
$$
 Q_A=\sum_{B,C} f_b(B)f_c(C)X^{v(A,B,C)}
$$
sobre todos los bloques B,C. Cumple (3). Para multiplicar a la izquierda por una matriz elemental que suma a una fila un múltiplo de la otra, derivar en ese múltiplo en cero. Si se reemplaza una ocurrencia de la fila uno por la fila cero, el nuevo monomio queda indexado por $B$ sin un punto. Agrupar las posibles extensiones de ese $(k-1)$-conjunto, manteniendo C, da cero. En el sentido inverso las agrupaciones son por $(k+1)$-conjunto y vuelve a resultar cero. Se puede omitir la referencia al valor cero del parámetro, pues el polinomio derivado se anula idénticamente y sigue anulándose tras la sustitución. Las columnas usan el argumento con C. Las matrices diagonales dan el factor de (3) directamente porque cada bloque tiene k puntos. Estas matrices y las sumas de filas o columnas generan los cambios de base invertibles.

Sea $\overline Q$ la media de $Q_A$ sobre todos los bloques A, incluidos aquellos ajenos a las dos clases prescritas cuando sólo se dan esas clases. Como $\sum_B f_b(B)f_c(B)=\binom{2k}kL_{bc}$ por las tallas de las clases y su disjunción o igualdad, (2) da
$$
                  [X^v]\overline Q = M L_{bc} h(u).
$$
En detalle, al promediar A cada pareja B,C a distancia u tiene la misma multiplicidad. La media de $f_b(B)f_c(C)$ para tales parejas es $L_{bc}h(u)$ al sumar primero sobre C. El número de pares no coloreados para un A dado es M.

Sobre matrices diagonales sólo contribuyen los términos $B=C$. Poner $x_i=X_{i00}$ e $y_i=X_{i11}$. En el monomio
$(x_0y_1)^{k-d}(y_0x_1)^d$ el coeficiente de $Q_A-\overline Q$ es
$$
  (L_{ab}L_{ac}-L_{bc})(-1)^d\binom kd .
$$
En efecto la función $f_b f_c-L_{bc}$ es combinación lineal de las funciones centradas, concretamente $(p-2)f_b$ si $b=c$ y $-f_b-f_c$ en otro caso. Se aplica (2). La restricción completa es entonces
$$
                 (L_{ab}L_{ac}-L_{bc})(x_0y_1-y_0x_1)^k .
$$
Ésta es también la restricción de $(L_{ab}L_{ac}-L_{bc})\Delta^{k/2}$. Este último polinomio cumple (3) porque el determinante del lápiz de matrices se multiplica por $\det R\det S$ y el discriminante es de grado dos. Por unicidad ambas expresiones coinciden en todas las matrices.

Por último, para cada A y v, la suma del término lineal $f_b(B)$ es $M L_{ab}h(s)$, pues el número de elecciones de C es constante entre los B con distancia s. Lo mismo vale para $f_c(C)$. Se suman estos términos, el constante M y el de $Q_A$, y se divide por $p^2$, lo que prueba (1).

## 4. Una región de tamaño no central

Variante posterior a la segunda lectura. En vez del bloque A, fijar cualquier conjunto A de tamaño $m<k$ y mantener las clases de B y C. En (1) desaparecen los términos dependientes del color de A y del discriminante. El número de pares es ahora
$$
  \frac{m!(2k-m)!}{\prod_{ijl}v_{ijl}!}\,
        \frac{1+L_{bc}h(u)}{p^2},
$$
para las tablas de márgenes correctos. Para $m>k$ se pasa al complemento. En efecto, en el argumento de la diagonal la parte centrada suma cero en cada estrato de intersección con A. Se ve desarrollando otra vez la potencia de $1+w$, pues todos los subconjuntos de A tienen tamaño menor que k. Por (3), el polinomio del producto no varía con A de tamaño fijo. Las dos contribuciones lineales se anulan de la misma manera. La media de $f_b(B)f_c(C)$ se obtiene fijando u como antes.

Con p primo impar también estos recuentos son enteros sin necesidad de una coloración. El multinomial es múltiplo de p porque $2k-m\ge p$ y cada celda tiene a lo sumo k puntos. El factor $1+L_{bc}h(u)$ se anula módulo p. El denominador de $h(u)$ divide al multinomial W. Para verlo, considerar cada potencia prima r en la fórmula de Legendre. Su aporte al binomial $\binom ku$ es $e=\lfloor k/r\rfloor-\lfloor u/r\rfloor-\lfloor(k-u)/r\rfloor\in\{0,1\}$. El aporte a W es no negativo y además
$$
 \left\lfloor\frac m r\right\rfloor+
 \left\lfloor\frac{2k-m}r\right\rfloor-
 \sum_{ijl}\left\lfloor\frac{v_{ijl}}r\right\rfloor
 \ge 2\lfloor k/r\rfloor-1
       -2\lfloor u/r\rfloor-2\lfloor(k-u)/r\rfloor = 2e-1.
$$
Se agruparon las celdas según los dos últimos índices. En cada caso el aporte es por tanto al menos e, como se requería.
