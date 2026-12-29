# Reconstrucción en curvas de grado acotado sin límite para el número de puntos

29 de diciembre de 2026 UTC. Resultado auxiliar surgido al estudiar los histogramas de incidencias de [Erdős 711](fuentes.md). Punto de partida explícito en [A. Alpers, *A quadratic lower bound for lattice sets not determined by their X-rays*, lemas 4.1 y 4.2](https://arxiv.org/pdf/2612.15212#page=5), prepublicación de diciembre de 2026. Su estimación de rango tiene una pérdida de $2\lfloor\log_2 q\rfloor$ para una forma de grado q con m factores racionales distintos. La variación aquí permite $2\log_2 m$ incluso si q es arbitrariamente grande respecto a m. La diferencia importa para recuperar funciones sin cota a priori sobre el tamaño del soporte. [Revisión de IA](../review-711-39.md) sin objeción invalidante. Se incluye su observación sobre el término de error del corolario numérico.

## Resultado

Sea S un conjunto finito de puntos de $\mathbb Q^2$ contenido en el conjunto de ceros de un polinomio no nulo de grado total d. Para una función compleja f soportada en S, observar en una dirección racional significa conocer la suma de f en cada recta paralela a esa dirección. Las observaciones en m direcciones racionales distintas determinan f de forma única si
$$
             d\le k(B),\qquad
 k(B)=
 \begin{cases}
 0,&B<5,\\
 \lceil B-2\log_2 B\rceil,& B\ge5,
 \end{cases}                                                        \tag{1}
$$
donde B se elige como sigue.

* Para direcciones arbitrarias sirve $B=\lceil m/3\rceil$.
* Para observar las sumas por cada valor de $x+t p$ en los puntos $(x,p)$, con t recorriendo m enteros consecutivos, sirve $B=\lfloor m/2\rfloor$.

En particular basta con $3d+O(\log(2+d))$ direcciones en el primer caso y $2d+O(\log(2+d))$ en el segundo. Los umbrales son uniformes en la curva y el número de puntos. No se presuponen irreducibilidad, ni racionalidad de los coeficientes de la curva, ni cotas de altura de los puntos o de f.

## 1. Balance 2-ádico y comparación de dos pesos

Usar $v=v_2$ con $v(0)=+\infty$. Sea
$$
 P(s,t)=\sum_{i=0}^q c_i s^i t^{q-i}
       =\sum_{i=0}^q\binom qi h_i s^i t^{q-i}
$$
una forma racional no nula divisible por m formas lineales racionales no proporcionales dos a dos. Supongamos que, tras un cambio lineal racional invertible, entre esas m formas escritas con coeficientes enteros primitivos hay a que se reducen a s módulo dos y que
$$
                       \min(a,m-a)\ge B.
$$
Se puede suponer $B\ge 5$ pues el rango uno será trivial.

Para cada $0<w<1$ **todo** minimizador j de $v(c_j)+wj$ está en $[a,q-(m-a)]$. De hecho en cada factor lineal el monomio de peso mínimo es único, el de s si el factor se reduce a s y el de t en otro caso. Elegir todos esos monomios y uno de peso mínimo en el factor restante de grado $q-m$. En su exponente de s ningún otro producto tiene ese peso, pues manteniendo las elecciones lineales no se puede cambiar el índice del factor restante. No hay cancelación allí y sólo pueden minimizar índices del intervalo indicado.

El paso nuevo es comparar con los mínimos de los coeficientes **normalizados**. Sea i cualquier índice de mínimo de $v(h_i)+i/2$. Si $i<k(B)$, para $j\ge B$ con $c_j\ne0$ se cumple
$$
 v\binom qi-v\binom qj
       =v\binom ji-v\binom{q-i}{j-i}
       \le\lfloor\log_2 j\rfloor.
$$
La desigualdad usa que en la fórmula de Legendre para un binomial con numerador j cada potencia de dos hasta j contribuye cero o uno. Por consiguiente,
$$
  v(c_j)+j-v(c_i)-i
       \ge (j-i)/2-\lfloor\log_2 j\rfloor
       >0 .
$$
En efecto $i<B-2\log_2 B$ y $z-2\log_2 z$ es creciente para $z\ge5$. Estas desigualdades estrictas se mantienen para $v(c_j)+wj-v(c_i)-wi$ con w suficientemente próximo a uno por debajo, pues hay un número finito de j. Se contradice el primer párrafo. Para excluir $i>q-k(B)$ se invierten los índices **y se reescala**. Usar los coeficientes
$$
             \widetilde c_j=2^{-j} c_{q-j},\qquad
             \widetilde h_j=2^{-j} h_{q-j}.
$$
Entonces $v(\widetilde c_j)+w j=v(c_{q-j})+(1-w)(q-j)-(1-w)q$, y lo mismo para h. Así el índice $q-i$ minimiza a inclinación $1/2$ en la forma reescalada y se aplica la parte ya demostrada. Hemos probado que
$$
           k(B)\le i\le q-k(B)                                      \tag{2}
$$
para todo índice minimizador normalizado a inclinación $1/2$.

## 2. Rango y elección del cambio de variables

El resto de este apartado sigue el mecanismo de Alpers. Para $0\le r\le q$ formar el catalecticante $C_r(P)=(h_{u+j})_{0\le u\le q-r,\ 0\le j\le r}$. Su rango es el de la familia de derivadas de orden r de P, por el desarrollo binomial y reescalado de filas. El rango se conserva en un cambio lineal invertible por la regla de la cadena. Con $\rho=\min(r,q-r,k(B))$ se tiene
$$
                      \operatorname{rank} C_r(P)\ge \rho+1 .          \tag{3}
$$
Para comprobarlo elegir i el menor minimizador normalizado. Hay un menor cuadrado de lado $\rho+1$ con antidiagonal $h_i$, pues se pueden elegir una fila inicial $0\le b\le q-r-\rho$ y una columna inicial $0\le c\le r-\rho$ con $b+c=i-\rho$ por (2). En cualquier producto de su determinante la suma de los índices es $(\rho+1)i$. Salvo en la antidiagonal, al menos un índice es menor que i, así que el peso total es estrictamente mayor que el de la antidiagonal. Al ser común la suma de índices, también lo es la comparación de valoraciones. La antidiagonal es el único producto de valoración mínima y el menor no se anula. Para $k(B)=0$ basta que P no se anula y cada coeficiente normalizado aparece en cada catalecticante.

Para recordar el balance de [Alpers, lema 4.1](https://arxiv.org/pdf/2612.15212#page=5), reducir las formas primitivas módulo dos en las tres clases no nulas. Si ninguna contiene más de la mitad, llevar la mayor clase a s mediante un cambio invertible módulo dos, levantado a una matriz unimodular entera. Si una contiene más de la mitad, llevar esa clase a s y sustituir s por $2s$. Al volver a primitivar, las formas exteriores a la clase pasan a t y las de la clase se reparten entre s y $s+t$. Si sigue habiendo mayoría, ésta está dentro de la antigua y se puede devolver a s dejando t fijo mediante un cambio unimodular. El proceso termina. En efecto, el determinante de cada pareja dentro de la mayoría en una iteración pierde un factor dos al pasar por la sustitución y primitivar las dos formas. Una cadena infinita de mayorías anidadas entre m índices contendría una pareja fija a partir de algún momento, imposible por no proporcionalidad. Esto permite $B=\lceil m/3\rceil$ para $m\ge2$. Para las proyecciones consecutivas las formas son $t-j s$ para enteros j consecutivos. Tras intercambiar variables las formas con j par se reducen a s y las impares a $s+t$, lo que basta para $B=\lfloor m/2\rfloor$.

## 3. De los rangos a una curva que contiene el soporte

Si dos funciones dan las mismas observaciones y difieren, la matriz de las sumas sobre S tiene un núcleo no trivial. Como la matriz es entera, hay una función racional no nula f en el núcleo. Poner
$$
                 P_r(s,t)=\sum_{(x,p)\in S} f(x,p)(sx+tp)^r .
$$
Hay un primer grado q con $P_q\ne0$, por Vandermonde tras elegir una proyección que distingue los puntos de S. Cada $P_r$ se anula en las m rectas de coeficientes normales a las direcciones observadas. Por tanto $P_q$ tiene los m factores exigidos y $q\ge m$. Los grados anteriores dan $\sum f(x,p) x^u p^v=0$ para $u+v<q$.

Si una curva $G(x,p)=0$ de grado $d\le k(B)$ contiene S, escribir $G_d$ para su parte homogénea superior. Multiplicar G por cada monomio de grado $q-d$, sumar con f y usar los ceros anteriores. Queda que el vector de coeficientes de $G_d$, ordenado por el exponente de x, pertenece al núcleo derecho de $C_d(P_q)$, pues $h_i=\sum f(x,p)x^i p^{q-i}$. Pero (3) da rango $d+1$ ya que $2d\le q$. Es imposible. Esto prueba la reconstrucción. Se entiende que se toman al menos dos direcciones, y para $d=0$ el enunciado es vacío.

## 4. Tamaño del soporte y uso en incidencias

Como corolario, para m proyecciones consecutivas el soporte de cualquier diferencia no nula de funciones con los mismos datos tiene al menos
$$
       (k(B)+1)(m+1-k(B))=(m/2+1)^2-(m/2-k(B))^2=m^2/4+m+1-O((\log m)^2)
$$
puntos. En efecto la matriz de la forma bilineal $(A,D)\mapsto\sum f A D$ sobre polinomios de grado a lo sumo q tiene rango a lo sumo el tamaño del soporte. Ordenando los grados de filas de menor a mayor y los de columnas al revés, se anulan los bloques encima de la diagonal y los bloques diagonales son los $C_r$ o sus traspuestas. Sumar sus rangos da al menos $(k(B)+1)(q+1-k(B))$ como en [Alpers, lemas 3.1 y 4.2](https://arxiv.org/pdf/2612.15212#page=4). Para datos complejos se puede tomar una función racional en el núcleo sobre el mismo soporte, quizá con menos puntos. El corolario de tamaño en el caso consecutivo también se podría obtener directamente adaptando el balance en la cota de Alpers cuando el soporte ya es menor que $m^2$.

Para [las incidencias internas](ciclotomia.md), las m proyecciones consecutivas de **cualquier subconjunto** de trayectorias $(x,p)$ sobre una curva de grado $d\le k(B)$ determinan por tanto coeficientes arbitrarios sobre ese subconjunto. Una diferencia que se oculte en los histogramas ha de salir de toda curva de ese grado. El dato de reconstrucción en una curva es más preciso que el recuento de casillas. Para este último basta observar que una recta no contenida en la curva la corta en a lo sumo d puntos. En particular no se ha deducido una mejora del umbral de Hall únicamente contando las casillas.


## Ensayo de valoraciones

El [programa](../../experiments/711/curvas.py) comprueba (2) en 15336 productos con formas consecutivas y un factor adicional. Se probaron todos los factores de coeficientes $0,1,-1$ no nulos de grado homogéneo de cero a cinco y factores dispersos con grados próximos a las potencias de dos de exponentes 8, 20 y 128. Se calcula la valoración del binomial por la suma de cifras, sin formar los enteros gigantes. La mayor pérdida observada respecto de B fue tres. El control no sustituye la prueba uniforme.

    python3 -I -B experiments/711/curvas.py
