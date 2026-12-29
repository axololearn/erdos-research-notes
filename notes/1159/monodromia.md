# Planos de André que dispersan todos los grafos polinómicos de grado menor que p menos uno

29 de diciembre de 2026 UTC. Obstrucción parcial para [Erdős 1159](fuentes.md) en el modelo de [torsiones por norma](normas.md). Sólo se usa la condición superior sobre las intersecciones. Interesa que tanto el grado permitido como el ahorro crecen, y que se permiten todas las potencias de Frobenius en la parametrización.

## Teorema

Sea p primo suficientemente grande, $e=p-1$ y $q=p^e$. Tomar como torsión de André **cualquier biyección**
$$
                 i:\mathbf F_p^*\longrightarrow \mathbf Z/e\mathbf Z
$$
sobre las clases de norma $N:\mathbf F_q^*\to\mathbf F_p^*$. Las direcciones afines son los dos ejes y las gráficas $y=A x^{p^{i(N(A))}}$ para $A\ne0$. Es un plano no desarguesiano por [el criterio de suma](normas.md#plano).

Sea S un conjunto que tiene a lo sumo C puntos en cada recta. Para todo polinomio $f\in\mathbf F_q[X]$ de grado a lo sumo $p-2$ y todo entero $a\ge0$ se tiene
$$
   \left|S\cap\{(x,f(x^{p^a})):x\in\mathbf F_q\}\right|
                  \le (2+o(1))\frac{Cq}{p}.                           \tag{1}
$$
El error tiende a cero cuando crece p, uniformemente en los datos. También se pueden intercambiar las dos coordenadas. En particular, para C fijo ningún bloqueador de ese tope cabe en la unión de $o(p)$ de estas gráficas, incluso permitiendo $o(q)$ puntos más.

Si f es afín, la gráfica es una traslación de un subespacio sobre $\mathbf F_p$ de tamaño q. Partirla en $q/p$ rectas sobre $\mathbf F_p$ da la cota $Cq/p$, porque cada una está en una recta del spread. Suponer en adelante $2\le D=\deg f\le p-2$.

## 1. Curvas de pendientes que pasan por un punto de la gráfica

Fijar la clase de norma t con $i(t)=a+1\bmod e$. En la coordenada $X=x^{p^a}$ las rectas de esta clase toman la forma
$$
                    y=A X^p+B,\qquad N(A)=t.
$$
Por un punto $(X,f(X))$ pasa una de ellas por cada A. Otro argumento $X+u$ de intersección, con $u\ne0$, equivale a
$$
     A=G_X(z),\qquad z=u^{-1},\qquad
     G_X(Z)=Z^p(f(X+1/Z)-f(X)).
$$
Este último es un polinomio. Excluiremos $O(p^3)$ argumentos X y mostraremos que para los demás el grupo geométrico de $G_X(Z)-A$ en la variable trascendente A es el simétrico de grado $p-1$.

Considerar las raíces c de $f'$ sobre una clausura algebraica. Excluir X si $f(X)=f(c)$ para alguna de ellas. Excluir también X cuando para dos raíces distintas c y d se tenga
$$
          \frac{f(c)-f(X)}{(c-X)^p}=\frac{f(d)-f(X)}{(d-X)^p}.
$$
Al despejar resulta un polinomio no nulo de grado a lo sumo p. Si $f(c)\ne f(d)$ el término de grado p no se cancela pues $D<p$. Si son iguales se tiene una constante no nula por $f(c)-f(X)$. Este último producto no es idénticamente cero. Hay $O(p^3)$ argumentos excluidos en total. En particular para los demás $f'(X)\ne0$.

Para X no excluido, G, abreviando $G_X$, tiene grado $n=p-1$ con coeficiente principal $f'(X)$. En Z igual a cero, G se anula al orden $p-D\ge2$. En el resto de la recta afín,
$$
                         G'(Z)=-Z^{p-2} f'(X+1/Z).
$$
Por ello los demás puntos críticos son $1/(c-X)$, con las multiplicidades de c en $f'$. Sus valores críticos son los cocientes anteriores, no nulos y distintos. Hay al menos dos puntos críticos finitos contando el cero, y no hay dos de ellos con el mismo valor.

## 2. Monodromía

Trabajamos sobre el cuerpo algebraicamente cerrado de constantes. La aplicación $Z\mapsto G(Z)$ es separable y tiene grado n. Su grupo geométrico sobre la recta de A actúa transitivamente en las n raíces, pues el dominio es irreducible. Todas las ramificaciones son moderadas, incluso en la clausura de Galois, pues el orden del grupo divide $n!$ y $n<p$. Un generador de inercia en una rama finita da un único ciclo no trivial, cuyo largo es el índice de ramificación del único punto crítico de esa fibra. En el infinito da un n-ciclo. Para recordar la razón, en cada punto de una fibra el parámetro local de la base es una unidad por la potencia del parámetro local de arriba con exponente el índice. Se puede extraer la raíz correspondiente de la unidad en series formales al ser el índice primo con p. La inercia cíclica de la extensión moderada permuta así las ramas de cada punto en un ciclo del largo indicado.

La acción es primitiva. En efecto, un sistema de bloques no trivial daría una curva intermedia entre las dos rectas proyectivas, tomando el campo fijo del estabilizador de un bloque que contenga una raíz. El estabilizador de esa raíz está contenido estrictamente en él, y él en el grupo total. Por [Riemann–Hurwitz](https://stacks.math.columbia.edu/tag/0C1B) la curva intermedia, dominada separablemente por una recta, tiene género cero, luego es una recta sobre las constantes algebraicamente cerradas. La fibra del infinito tiene un solo punto y por tanto también hay un solo punto intermedio sobre el infinito. Llevándolo al infinito se obtiene $G=H\circ K$ con H y K polinomios de grados mayores que uno.

Pero cualquier raíz c de $H'$ obligaría a que todos los puntos de $K^{-1}(c)$ fueran críticos con el mismo valor. Por tanto $K-c$ sería un múltiplo de una potencia de un solo factor lineal. Existe tal c porque $1<\deg H<p$. Entonces K sólo tiene un punto crítico finito y no hay otra fibra de un solo punto. Así tampoco hay otra raíz de $H'$, y G sólo tendría un crítico finito, contradicción.

La suma de los largos de los ciclos finitos menos uno por ciclo es $n-1$ por el grado de $G'$. Uno de los ciclos tiene por tanto largo a lo sumo $(n+1)/2$ y fija al menos tres puntos para p grande. Por [Jones, corolario 1.3](https://arxiv.org/pdf/1209.5169#page=2), el grupo contiene al alternante. El n-ciclo del infinito es impar por ser n par, de modo que el grupo es el simétrico.

## 3. Conteo uniforme con norma prescrita

Poner
$$
              k=(p-1)/2-6,\qquad j=k-1.
$$
Para una recta de la clase elegida llamar $m_L$ a su número de puntos de la gráfica completa. Usar $(m)_j=m(m-1)\cdots(m-j+1)$, igual a cero para enteros $0\le m<j$. Para cada X definir
$$
         w_X=\sum_{A:N(A)=t}(m_{L(A,X)}-1)_j
$$
donde $L(A,X)$ es la recta de pendiente A por el punto de la gráfica de argumento X. Para X no excluido se tiene
$$
                        w_X=(1+o(1))q/(p-1).                            \tag{2}
$$

Tomar $\alpha\in\mathbf F_q^*$ con $N(\alpha)=t$. Sobre la recta de A, excluyendo cero, infinito y los valores críticos de G, formar la cubierta dada por
$$
         G(z_1)=\cdots=G(z_j)=A,\qquad z_i\ne z_l\ (i\ne l),
           \qquad v^{p-1}=A/\alpha .
$$
Es finita sin ramificación en ese abierto, de grado $M=(n)_j(p-1)\le p^k$. Es geométricamente conexa. En efecto, al añadir v al cuerpo de funciones geométrico de A se hace una extensión cíclica de grado $p-1$, por ejemplo por la valoración en cero. La intersección de esa extensión con el cuerpo de descomposición de $G(Z)-A$ tiene grupo abeliano. Por tanto el grupo de las raíces sobre el cuerpo ampliado contiene al alternante, el subgrupo derivado del simétrico. Es transitivo sobre las j-tuplas ordenadas de raíces distintas, pues $j\le n-2$ deja dos raíces para ajustar la paridad. Esto da una sola órbita sobre las tuplas tras fijar v, y los posibles v también forman una sola órbita. Así la cubierta tiene un único cuerpo de funciones geométrico.

Tomar su modelo proyectivo liso sobre $\mathbf F_q$. La clausura de Galois geométrica está contenida en la composición de las dos extensiones de Galois anteriores, ambas de orden primo con p. Por ello la ramificación sigue siendo moderada. Hay a lo sumo $p+2$ valores excluidos y cada uno aporta a lo sumo M a la suma de ramificación de Riemann–Hurwitz. El género es $O(pM)$ con constante absoluta. Por [Hasse–Weil para curvas, capítulo 2](https://pure.uva.nl/ws/files/4246121/55042_05.pdf#page=2), en el abierto hay
$$
                          q+O(pM\sqrt q)
$$
puntos racionales, pues retirar todas las fibras excluidas cuesta a lo sumo $(p+2)M$ puntos.

Para $A\in\mathbf F_q^*$ la ecuación de v da exactamente $p-1$ soluciones si $N(A)=t$ y ninguna de otro modo, por ciclicidad. Las tuplas de raíces racionales distintas cuentan exactamente el factorial de la definición de $w_X$, pues $G(0)=0$ y se ha excluido $A=0$. Al reponer las pendientes no nulas que se hubieran excluido se añaden a lo sumo $(p+2)M$ al conteo con v. De aquí
$$
                 (p-1)w_X=q+O(pM\sqrt q).
$$
Como $\sqrt q=p^{(p-1)/2}$, el error relativo es $O(p^{-5})$, lo que demuestra (2).

## 4. Sumando sobre las rectas

Para cualquier X, incluso excluido, $m_L\le p$ por el polinomio de intersección $f(Z)-AZ^p-B$ con $A\ne0$. La contribución total de los $O(p^3)$ argumentos excluidos a $\sum_X w_X$ es a lo sumo $O(p^3 p^j q/(p-1))=o(q^2/(p-1))$. Luego
$$
                        \sum_X w_X=(1+o(1))q^2/(p-1).
$$
Una recta L contribuye a esta suma $m_L(m_L-1)_j$. Si el peso es positivo, $m_L\ge j+1=k$. Al restringir a los argumentos que dan puntos de S, la contribución se reduce a lo sumo a la fracción $C/k$ de la original. Por el límite inferior de (2), el número de esos argumentos no excluidos es a lo sumo $(1+o(1))Cq/k$. Reponer los $O(p^3)$ restantes cambia la cota en $o(q/p)$. Esto prueba (1) para $C\ge1$, siendo trivial si $C=0$.

Intercambiar coordenadas da otra biyección de clases de norma a exponentes, pues al invertir $y=A x^{p^i}+B$ se pasa al exponente $-i\bmod e$ y a norma $N(A)^{-1}$. La prueba es por tanto válida en ambos sentidos. Para el último enunciado sumar (1) en las gráficas y recordar que todo bloqueador tiene al menos $q+1$ puntos y como máximo C en el infinito. La prueba no obliga a un bloqueador arbitrario a vivir en pocas gráficas. $\square$
