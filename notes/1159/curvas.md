# Ninguna curva de grado fijo concentra un bloqueador en una familia de planos de André

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 1159](fuentes.md) en los planos de [torsiones biyectivas](monodromia.md). El [lema de los polos de orden p](ramificacion.md) es la entrada geométrica. La conclusión impide también usar un número creciente de curvas y variar las coordenadas de Frobenius para cada una.

## Teorema

Fijar $D\ge2$. Para primos p suficientemente grandes según D con $p\equiv1\bmod D!$, poner $e=p-1$ y $q=p^e$. Usar cualquier biyección
$$
           i:\mathbf F_p^*\longrightarrow \mathbf Z/e\mathbf Z
$$
para definir el [plano de André](normas.md) sobre $\mathbf F_q^2$. Sea S cualquier conjunto de tope C, es decir, que corta cada recta en a lo sumo C puntos. Para cualesquiera $a,b\ge0$ enteros y cualquier polinomio F absolutamente irreducible sobre $\mathbf F_q$ de grado a lo sumo D,
$$
   |\{(x,y)\in S\cap\mathbf F_q^2:F(x^{p^a},y^{p^b})=0\}|
                           \le (2+o_D(1))\frac{Cq}{p}.                 \tag{1}
$$
El error es uniforme en los datos para D fijo. Para F no nulo arbitrario de grado a lo sumo D se obtiene $O_D(Cq/p)$ para $C\ge1$.

En particular, con C fijo, la unión de $o(p)$ curvas de grado acotado en las coordenadas indicadas, más $o(q)$ puntos arbitrarios, no puede contener un bloqueador de tope C. Hay infinitos primos en la progresión indicada. Basta incluso el argumento ciclotómico elemental: para $M=D!$ tomar un múltiplo positivo suficientemente grande de M y de cualquier lista finita de primos. Su valor en $\Phi_M$ es mayor que uno y coprimo a ese múltiplo pues $\Phi_M(0)=1$. Cada primo que lo divide da orden multiplicativo M al argumento, porque $X^M-1$ es separable módulo ese primo y sus factores ciclotómicos son entonces coprimos. Esto proporciona otro primo congruente con uno módulo M.

Estos planos no desarguesianos excluyen una familia de modelos. No se demuestra que todo bloqueador de tope fijo tendría algún componente de esa clase.

## 1. Coordenadas y reducción

Al cambiar a $X=x^{p^a}$, $Y=y^{p^b}$ se obtiene de nuevo una biyección de las clases de norma a los exponentes, ahora $t\mapsto i(t)+b-a\bmod e$. En efecto las pendientes pasan a su potencia $p^b$, con la misma norma. Intercambiar X e Y invierte las clases de norma y cambia de signo los exponentes. Las traslaciones afines conservan las clases. Por tanto se puede trabajar en las coordenadas ordinarias de la ecuación y permutarlas si hace falta.

Para una recta del plano sobre el campo basta partirla en $q/p$ rectas sobre $\mathbf F_p$. Cada una está contenida en una recta del spread, lo que da $Cq/p$. En cualquier otra curva irreducible ambas funciones coordenadas son no constantes. Si las dos tienen grado uno como funciones sobre la normalización, una es una transformación fraccionaria lineal de la otra, pues cada una genera el cuerpo de funciones. Salvo el caso lineal ya tratado, una traslación la lleva a $XY=c$ para $c\ne0$, que trataremos en §4.

Así en el caso general podemos suponer que el grado m de X como función es al menos dos. Denotar por $\mathcal C$ el conjunto de puntos afines lisos racionales de la curva y por $X_0$ su modelo proyectivo liso. Se tiene $|\mathcal C|=q+O_D(\sqrt q)$ por [Hasse–Weil, corolario 2.1](https://pure.uva.nl/ws/files/4246121/55042_05.pdf#page=3) y la cota de género $(D-1)(D-2)/2$. Se pierden $O_D(1)$ puntos al excluir las ramas sobre el infinito o sobre los puntos singulares. Esto último se sigue de Bézout con una derivada no nula y del grado acotado de las proyecciones.

## 2. Pesar los puntos por sus secantes

Usar la clase de norma t elegida por $i(t)=1$ en las nuevas coordenadas. Sus rectas tienen forma $Y=A X^p+B$ con $N_{q/p}(A)=t$. Para cada $P\in\mathcal C$, denotar por $L(A,P)$ su recta de pendiente A. Para cada recta L poner $m_L=|L\cap\mathcal C|$. Elegir
$$
    k=\left\lfloor\frac{p-1}{2}-\frac{p}{\sqrt{\log p}}\right\rfloor,
    \qquad j=k-1,\qquad
    w_P=\sum_{A:N_{q/p}(A)=t}(m_{L(A,P)}-1)_j,
$$
con $(m)_j=m(m-1)\cdots(m-j+1)$, igual a cero si $0\le m<j$. Para p grande $k\ge2$ y $k\sim p/2$.

Afirmamos que para todo P salvo $O_D(p^{2D})$ excepciones
$$
                          w_P=(1+o_D(1))q/(p-1).                      \tag{2}
$$
La pendiente de la recta por P y otro punto Q es
$$
                      R_P(Q)=\frac{Y(Q)-Y(P)}{(X(Q)-X(P))^p}
$$
si las abscisas difieren. No hay dos puntos distintos de una de estas rectas con la misma abscisa. Tomar P entre los que admite [el lema de ramificación](ramificacion.md). Así $R_P$ tiene grado $N=mp-1+L\le Dp+D$ y su grupo geométrico contiene al alternante $A_N$.

Retirar de la recta de pendientes el cero y el infinito, los valores de ramificación y las imágenes de los puntos del modelo liso que no son afines lisos de la curva plana. Se retiran $O_D(p)$ valores geométricos por [Riemann–Hurwitz](https://stacks.math.columbia.edu/tag/0C1B), pues cada punto ramificado contribuye al menos uno incluso en ramificación no moderada. Se entiende el conjunto de exclusiones estable bajo Frobenius. Sobre el abierto restante considerar la cubierta
$$
 R_P(Q_1)=\cdots=R_P(Q_j)=A,\qquad Q_i\ne Q_l\ (i\ne l),\qquad
                     v^{p-1}=A/\alpha
$$
con $\alpha\in\mathbf F_q^*$ de norma t. Todas las fibras se consideran en $X_0$, y P no está en ellas por ser un polo.

La cubierta es finita sin ramificación de grado $M=(N)_j(p-1)$. Es geométricamente conexa. En efecto, adjuntar v sobre la clausura de las constantes da una extensión cíclica de grado $p-1$. Al hacer este cambio el grupo geométrico de las N ramas conserva al alternante, pues el subgrupo derivado se conserva dentro del grupo que fija la intersección con una extensión abeliana, y $A_N$ es perfecto para $N\ge5$. Con $j\le N-2$ se tiene transitividad en las j-tuplas distintas, ya que se puede corregir la paridad en dos ramas no utilizadas. Los posibles v forman también una sola órbita, lo que prueba la afirmación.

## 3. Género de la cubierta y conteo

La ramificación puede tener índice p. Para evitar depender de una cota para la diferente en la cubierta grande, verificamos directamente que su género es $O_D((j+1)M)$.

Trabajar sobre la clausura de las constantes. Adjuntar primero cada $Q_i$ y por último v. En cada paso, el cuerpo resultante es el compuesto de dos cuerpos U y V sobre el cuerpo de la recta de A, donde U es el de la etapa anterior y V el de una copia de $X_0$ o el de la recta de v. Escribir W para ese compuesto y $b=[W:U]$, $c=[W:V]$. Cada V tiene un generador z sobre la recta de A cuyo grado como función de V es a lo sumo D. Para $X_0$ usar la abscisa de $Q_i$, pues la ordenada se recupera con A y las coordenadas de P. Para la última extensión usar v.

Se tiene
$$
                      g(W)\le b g(U)+(b-1)cD .
$$
Para verlo, tomar en U un divisor E de grado suficientemente grande y en W su levantamiento más $(b-1)$ veces el divisor de polos de z en W. Este último divisor de polos tiene grado a lo sumo $cD$. El espacio de funciones permitido en W contiene la suma directa de los productos del espacio permitido por E con $1,z,\ldots,z^{b-1}$ por independencia sobre U. Aplicando [Riemann–Roch](https://stacks.math.columbia.edu/tag/0B5B) en ambos cuerpos para grados grandes,
$$
   b\deg E+(b-1)cD+1-g(W)\ge b(\deg E+1-g(U)),
$$
que basta. Al dividir la desigualdad para el género por el grado total de W sobre la recta de A, el cociente de género por grado aumenta a lo sumo en D, pues $b\le[V:\overline{\mathbf F}_q(A)]$. Partiendo de género cero resulta la cota anunciada.

Ahora Hasse–Weil en el modelo proyectivo liso y el coste de quitar las fibras excluidas dan $q+O_D(pM\sqrt q)$ puntos racionales de la cubierta en el abierto. Cada pendiente de norma t tiene exactamente $p-1$ soluciones v por ciclicidad, y ninguna otra pendiente las tiene. Para cada una, el número de tuplas distintas de puntos racionales es el factorial de la definición de $w_P$. En cada una de las $O_D(p)$ pendientes no nulas retiradas se pueden reponer a lo sumo M contribuciones con v, pues los puntos distintos de P contados se encuentran en la fibra de grado N. Se obtiene
$$
              (p-1)w_P=q+O_D(pM\sqrt q).
$$
Como $M\le p(Dp+D)^j$, se tiene
$$
              \log(M/\sqrt q)\le -p\sqrt{\log p}+O_D(p).
$$
Esto demuestra (2).

Para P excepcional, Bézout da $m_L\le pD$ en la familia considerada porque la curva de grado menor que p no es la gráfica irreducible de grado p que define L. El total de esos pesos es a lo sumo $O_D(p^{2D}(pD)^j q/(p-1))=o_D(q^2/(p-1))$. Por tanto la suma de pesos de toda $\mathcal C$ es $(1+o_D(1))q^2/(p-1)$.

Cada recta aporta $m_L(m_L-1)_j$ a esa suma. Cuando es positivo, $m_L\ge k$. Al sumar sólo en $S\cap\mathcal C$ su contribución no supera la fracción $C/k$ de la anterior. Usar (2) como cota inferior por punto no excepcional y añadir los puntos excepcionales y singulares prueba (1).

## 4. Hipérbolas

Considerar $XY=c\ne0$. A cada punto de abscisa X asignarle la clase
$$
                  t=N_{q/p}(c)/N_{q/p}(X)^2 .
$$
La única clase con $i(t)=0$ contiene a lo sumo $2(q-1)/(p-1)$ puntos así asignados, por ciclicidad. Para cada otra clase fijar $s=i(t)\in\{1,\ldots,e-1\}$, $g=\gcd(s,e)$ y $h=p^g$.

En la recta de pendiente A de esa clase por un punto de abscisa X, otra abscisa $zX$ corresponde a
$$
       z^{-1}-1=a(z^{p^s}-1),\qquad a=A X^{p^s+1}/c.
$$
Para $w=1/(z-1)$ resulta $w^{p^s}=-a(w+1)$. Ni cero ni menos uno resuelven esta ecuación. Si hay al menos dos soluciones, el núcleo de la parte aditiva es no trivial y $-a=v^{p^s-1}$ para algún v no nulo. Es necesario entonces $N_{q/p}(-a)=1$, equivalente a la clase asignada a X porque e es par. Por tanto todas las rectas de esa clase con al menos tres puntos de la hipérbola tienen **todos** sus puntos de la hipérbola asignados a la misma clase.

Para cada X de clase t, elegir $v\ne0$ con $\operatorname{Tr}_{q/h}(1/v)=0$ y poner $A=-c v^{p^s-1}/X^{p^s+1}$. Tiene norma t. Al poner $w=vu$ la ecuación se reduce a $u^{p^s}-u=1/v$. La imagen del mapa de la izquierda es el núcleo de la traza a $\mathbf F_h$, pues está contenida en él y ambas dimensiones coinciden por tener núcleo $\mathbf F_h$ y traza sobreyectiva. Esto último también se ve en que la traza del uno es $e/g$ no nulo en característica p. Hay exactamente h soluciones. Todos los casos con al menos dos soluciones surgen así, y dos v dan la misma pendiente si y sólo si difieren por un factor en $\mathbf F_h^*$.

En consecuencia cada punto asignado a t está en exactamente $(q/h-1)/(h-1)>0$ de estas rectas de $h+1$ puntos. Contando incidencias en ellas, S contiene a lo sumo la fracción $C/(h+1)$ de los puntos de la clase. Sumando y reponiendo la clase excepcional se obtiene
$$
               |S\cap\{XY=c\}|\le (q-1)\left(\frac C{p+1}+\frac2{p-1}\right).
$$
Esto da (1) para $C\ge2$. Si $C=1$, S tiene a lo sumo un punto por la existencia de una recta entre cada par.

## 5. Componentes

Si F es reducible sobre la clausura algebraica, aplicar la prueba a cada componente definida sobre $\mathbf F_q$. Una componente que no lo sea tiene sus puntos racionales en la intersección con una conjugada distinta y aporta a lo sumo $D^2$ por Bézout. Hay a lo sumo D componentes y las multiplicidades no cambian el conjunto. Se obtiene la versión para polinomios arbitrarios. El último enunciado usa $|S|\ge q+1$ cuando S es bloqueador y el máximo C en la recta del infinito. $\square$
