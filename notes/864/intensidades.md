# Separar sólo las parejas de intensidad conjunta mayor que uno

29 de diciembre de 2026 UTC. Segundo intento constructivo para [Erdős 864](https://erdosproblemaday.com/problem/864), tras la [obstrucción con etiquetas deterministas](ranuras.md). Se admite una etiqueta auxiliar que aparezca en las coincidencias de tres entradas y no se exige separación de todas las sumas posibles entre los dos tipos. La [lectura independiente por otra IA](../review-864-14.md) no identificó una refutación. Sin verificación humana ni formal.

## Lema ponderado

Sea I un intervalo real de longitud L, K un grupo abeliano finito, con la medida de Lebesgue por la medida uniforme de K sobre $I\times K$. Tomemos dos funciones medibles $f,g$ a valores en $[0,1]$ con conjuntos de positividad no vacíos $A,B$. El signo $|\cdot|$ aplicado a conjuntos denota la medida indicada. Definimos la suma restringida
$$
 P_f=\{x+y:x,y\in A,\ f(x)+f(y)>1\},
$$
y análogamente $P_g$. Las hipótesis son
$$
 (A+A)\cap(B+B)=\varnothing,\qquad
 (P_f\cup P_g)\cap(A+B)=\varnothing.                         \tag{1}
$$
Entonces
$$
 \int f+\int g\le 2L/3.                                      \tag{2}
$$
No se requiere que $A+A$ sea disjunto de $A+B$ en las parejas de intensidad baja y análogamente para B. Los conjuntos suma sólo se usan para expresar disjunción y no hace falta presuponer que sean medibles.

## Demostración

Pongamos $a=|A|$, $b=|B|$ y $d=L-a-b\ge0$. En efecto, A y B son disjuntos porque un punto común daría un doble común. Para $0<t<1$, sean $A_t=\{f>t\}$ y $a_t=|A_t|$, análogamente $B_t,b_t$. Introducimos
$$
 p=\sup\{a_t+a_{1-t}: A_t,A_{1-t}\ne\varnothing\},
$$
con supremo cero si la familia de niveles es vacía, y q de la misma forma para g. Se tiene
$$
 2\int f\le\max(a,p),\qquad 2\int g\le\max(b,q).             \tag{3}
$$
En efecto, $2\int f=\int_0^1(a_t+a_{1-t})\,dt$. Si falta un nivel, la suma de medidas es a lo sumo a. Si no, es a lo sumo p.

Necesitamos tres controles distintos.

**Un lado a la vez.** Se tiene $p\le a+2d$. Fijemos un par de niveles no vacíos y escribamos $x=a_t$, $y=a_{1-t}$. Para $u\in A_{1-t}$ y $v\in B$ son disjuntos
$$
 A_t+u,\qquad A+v,\qquad B+v.
$$
El primero está en $P_f$ y en $A+A$. Los otros dos son disjuntos porque A y B lo son. Si sus puntos de anclaje u,v están a distancia h en la primera coordenada, los tres conjuntos caben en una ventana de longitud $L+h$. Luego $x+a+b\le L+h$.

Si $x\le d$, ya $x+y\le d+a$. De otro modo, las proyecciones reales de $A_{1-t}$ y B se separan al menos $x-d>0$. En la ventana queda por tanto un hueco de longitud al menos $x-d$ en su unión. Para verlo, elegir una posición de una procedencia y otra mayor de la otra procedencia, tomar el supremo de las de la primera procedencia hasta esta última posición y usar la separación con la otra. El intervalo abierto desde aquel supremo de longitud $x-d$ está en la ventana y no tiene posiciones de ninguna de las dos procedencias. Por ello $y+b\le L-(x-d)$, o $x+y\le a+2d$. Al tomar supremo se obtiene la afirmación. Por simetría $q\le b+2d$.

**Dos lados fuertes.** Si $p>a$ y $q>b$,
$$
 p+q+a+b\le 2L.                                                \tag{4}
$$
Para cada par de niveles no vacíos en los respectivos supremos, los conjuntos
$$
 A_t+A_{1-t},\qquad B_u+B_{1-u},\qquad A+B
$$
son disjuntos por (1). Para dos conjuntos medibles no vacíos U,V en la ventana, $U+V$ contiene un subconjunto medible de medida al menos $|U|+|V|-\varepsilon$ para todo $\varepsilon>0$. Basta tomar la unión de $U+v$ y $u+V$ con u a distancia menor que $\varepsilon/2$ del extremo inferior de la proyección de U y v a distancia menor que $\varepsilon/2$ del extremo superior de la de V. Su solapamiento está en una banda de anchura menor que $\varepsilon$. Aplicar esto a las tres sumas en la ventana de longitud $2L$ y tomar los dos supremos independientes da (4).

**Acoplamiento de las cotas.** Si $p\le a$, por el control de q,
$$
 \max(a,p)+\max(b,q)\le a+b+2d=2L-a-b.
$$
Lo mismo si $q\le b$. Si ambos son mayores, se usa (4). Por (3) se obtiene en todos los casos
$$
 \int f+\int g\le\min(a+b,\ L-(a+b)/2)\le2L/3,
$$
lo que prueba (2).

## Aplicación a una etiqueta auxiliar para las ecuaciones mixtas

Sea J otro grupo abeliano finito. Imaginemos que en cada posición x de A se permiten etiquetas $U_x\subseteq J$ y en cada y de B etiquetas $V_y\subseteq J$, no vacías, con intensidades $f(x)=|U_x|/|J|$ y $g(y)=|V_y|/|J|$. Se garantiza la disjunción completa de $A+A$ y $B+B$ en las posiciones, antes de mirar J. Para evitar una colisión
$$
 x+x'=z+y,\qquad x,x',z\in A,\quad y\in B,
$$
se exige que $U_x+U_{x'}+V_y$ no contenga un valor prescrito de J, que incluso puede depender de las posiciones. Se exige la condición análoga con los tipos intercambiados. Si $f(x)+f(x')>1$, las dos primeras familias de etiquetas suman todo J por el principio del palomar. Como $V_y$ es no vacía, la condición sería imposible. De ahí (1). El lema excluye aumentar la medida conjunta por este mecanismo. Con las dos cotas de disponibilidad de [la nota anterior](ranuras.md), usando ahora las integrales en lugar de las medidas, se obtiene la misma barrera para el coeficiente.

Una motivación concreta es la gráfica de Ruzsa $P(x)=(x,x)$, con primera coordenada multiplicativa. Una igualdad $P(x)+P(x')=(\kappa,0)-P(y)+P(z)$ exige
$$
 x+x'+y=z,\qquad xx'y=\kappa z.
$$
Tomando $\alpha^2=-1/\kappa$ en una extensión y $\eta(u)=(1+\alpha u)/(1-\alpha u)$, se cumple $\eta(x)\eta(x')\eta(y)=1$ siempre que los factores estén definidos y sean no nulos. Se ve restando los productos de numeradores y denominadores. Por tanto una etiqueta de un cociente del grupo multiplicativo de esos valores da una condición necesaria adicional de tres entradas. El lema trata las plantillas que garantizan evitar esa condición sólo por conjuntos de etiquetas y separan íntegramente las dos sumas del mismo tipo en las posiciones. No se asegura que toda elección sobre la gráfica tenga esa estructura, ni se presume equidistribución automática frente a etiquetas arbitrarias. No se prohíben otras dependencias que involucren también a z o que hagan fallar la primera disjunción de (1).
