# Ley límite de los mínimos simétricos máximos de Cramér

30 de diciembre de 2026 UTC. Se mantiene el [modelo independiente](cramer.md). La primera observación es determinista. Las probabilidades posteriores no se aplican sin más a los primos.

## 1. Determinación por dos contadores

En cualquier sucesión estrictamente creciente e infinita de enteros positivos usar $x=a_j$ para $j\ge2$ y $H_j$ de [Cramér](cramer.md). Para un entero $t\ge0$ se tiene $H_j\ge t$ si y sólo si

* no hay términos de la sucesión en $(x,x+t]$,
* para cada entero $1\le u<x-a_1$ se cumple
$$
    D_t(u)=\#\{a_i\in[x-u,x)\}-\#\{a_i\in(x+t,x+t+u]\}\ge0.   \tag{1}
$$

En efecto el i-ésimo vecino derecho debe quedar a distancia al menos t más la distancia al i-ésimo izquierdo. Si esto falla para algún $1\le i<j$, dicho vecino derecho está en el primer intervalo prohibido o da un u al restar t a su distancia con $D_t(u)<0$. Recíprocamente, si (1) falla, tomar i una unidad mayor que el primer conteo, a lo sumo $j-1$ por el límite estricto de u. Con ese i falla la comparación de distancias. Un término en $(x,x+t]$ ya impide la comparación con $i=1$. No se exige (1) cuando ya no quedan términos a la izquierda por ver.

## 2. Enunciado probabilístico

Fijar $b>1$ y $z\in\mathbb R$, poner $L=\log X$ y
$$
              t=\left\lceil(2/3)L^2-L\log L+zL\right\rceil.
$$
En el modelo independiente de Cramér, el número de centros $x=a_j\in[X,bX)$ con $H_j\ge t$ converge en ley a una Poisson de media
$$
              C_* e^{-1/3-z}\int_1^b v^{1/3}\,dv,             \tag{2}
$$
donde $0<C_*<\infty$ es absoluto. En particular la distribución del máximo, con el centrado y la escala indicados, es en el límite una Gumbel trasladada. El [caso de los huecos máximos](https://arxiv.org/abs/1401.6959) tiene otro centrado. Aquí lo que cambia la constante de $L^2$ es la probabilidad de que el proceso de los dos contadores no se haga negativo.

Para un entero x grande, condicionado o no a que x esté seleccionado, usamos
$$
  M=x^{1/3},\quad l=\log x,\quad R=M^2l,\qquad
  S_x(A)=\Pr(D_t(u)\ge0\;\; \forall 1\le u\le\lfloor AR\rfloor).
$$
Por ahora $0\le t\le10l^2$ es cualquier entero. Probaremos para todo $A\ge1$ fijo
$$
               M S_x(A)\longrightarrow C_A,\qquad
                      C_A\downarrow C_*>0                     \tag{3}
$$
cuando primero x y luego A tienden a infinito. Todos los pasos para (3) son uniformes en el rango dado de t. Dado x, los dos contadores de la fórmula no usan la posición x ni el intervalo inicial de t enteros. Se usan variables independientes de Bernoulli incluso si se condiciona la selección de x y el vacío en ese intervalo.

## 3. Primer tramo de la carrera

Cada paso es la diferencia de Bernoulli independientes de probabilidades $p(x-u)$ y $p(x+t+u)$, donde $p(w)=1/\log w$. Para $\lfloor aR\rfloor$ pasos iniciales, con $a>0$ fijo, acotar la trayectoria por debajo y por encima, respectivamente, usando las probabilidades constantes
$$
 (p(x),p(x)),\qquad
 (p(x-\lfloor aR\rfloor),p(x+t+\lfloor aR\rfloor)).
$$
El acoplamiento se hace con los mismos uniformes. Para todo suceso creciente en las posiciones de la trayectoria se obtienen así cotas en ambos sentidos, en particular para sobrevivir hasta $aR$ y después satisfacer cualquier condición creciente en la altura alcanzada.

En cualquiera de los dos modelos constantes, poner J el número de pasos no nulos y Y la altura final entera. Dados J e Y, al borrar las pausas todas las ordenaciones de los signos son equiprobables. La probabilidad de no bajar de cero es
$$
                  1_{Y\ge0}\frac{Y+1}{(J+Y)/2+1},             \tag{4}
$$
entendida como cero si $Y<0$. En efecto para $Y\ge0$ la reflexión de los pasos hasta la primera visita a $-1$ da una biyección entre los recorridos malos y los de extremo $Y+2$, y basta tomar el cociente de los coeficientes binomiales. El caso $J=0$ queda incluido.

La medida de la altura final $Y/M$ con supervivencia, multiplicada por M, converge débilmente a la de densidad
$$
 f_{a,d}(y)=1_{y\ge0}\frac{y}{a}\,
        \frac{\exp(-(y-d)^2/(4a))}{\sqrt{4\pi a}},
 \qquad d=0\quad\text{o}\quad d=2a^2                          \tag{5}
$$
según se use la cota inferior o superior. En efecto $J/M^2\to2a$ en probabilidad y $\Pr(J<aM^2)$ es exponencialmente pequeña en $M^2$, por la cota binomial. Como $p'(w)=-1/(w\log^2w)$, la esperanza de $Y/M$ tiende a d y su varianza a $2a$. Por independencia y la cota de los pasos, $Y/M$ tiende en ley a la normal correspondiente. Fuera del suceso excepcional M veces (4) está dominado por $2(|Y|/M+1)/a$, de segundo momento acotado. Esto permite tomar el límite y da (5).

Si $0<a\le1$ la integral de $|f_{a,2a^2}-f_{a,0}|$ es $O(a)$. Basta integrar en d la derivada de (5), cuya norma es a lo sumo $\mathbb E|Y'(Y'-d)|/(2a^2)=O(1/a)$ para una variable normal $Y'$ de media d y varianza $2a$, por Cauchy.

También tendremos para $1\le n\le AR$ una cota de supervivencia en n pasos
$$
                         \ll_A \sqrt{l/n}.                    \tag{6}
$$
Usar el modelo superior para a igual a A en n pasos. Si $n\ge l$, salvo probabilidad $O(\exp(-c_0 n/l))$ se tiene $J\ge n/(2l)$. En (4) usar $\mathbb E |Y|\ll_A\sqrt{n/l}+n/(Ml)\ll_A\sqrt{n/l}$. Si $n<l$ basta la unidad.

## 4. Continuación y cola

Fijar $0<a<1\le A$. Tras el primer tramo, mantener los pasos originales independientes. El extremo a un tiempo $s\in[a,A]$ se toma tras $\lfloor sR\rfloor$ pasos y la unidad vertical es M. Los incrementos normalizados desde a convergen en distribuciones finitas a las de
$$
          Z_s=\sqrt 2(W_s-W_a)+s^2-a^2,\quad a\le s\le A
$$
para un movimiento browniano estándar W. En efecto la suma de las medias dividida por M en $[a,s]$ converge a la integral de $2v$ por la derivada de p y $t=O(l^2)$, la varianza normalizada converge a $2(s-a)$ y se aplica el teorema central del límite a intervalos disjuntos con sumandos acotados.

También converge el mínimo. En una celda de longitud fija $\eta$ la oscilación de la media es $O_A(\eta)+o(1)$ y la varianza de la suma centrada es $O_A(\eta)+o(1)$. Su cuarto momento es $O_A(\eta^2)+o(1)$ por independencia y porque cada incremento centrado está acotado por $2/M$. La probabilidad de que el máximo absoluto de las sumas centradas parciales de esa celda llegue a $\rho>0$ está acotada por el mismo cuarto momento dividido por $\rho^4$, condicionando al primer cruce y usando Jensen en el resto. Con una malla en $[a,A]$ se obtiene por tanto un coste $O_A(\eta/\rho^4)$ en el límite superior. Hacer $\eta\to0$ a $\rho$ fijo y usar la continuidad browniana da la convergencia en ley del mínimo.

Por independencia, en cada aproximación de §3 se puede juntar (5) con esta ley. No hay masa en la frontera porque la primera medida tiene densidad. Así los límites de la supervivencia multiplicada por M, usando las dos versiones constantes sólo hasta a, son
$$
              \int_0^\infty f_{a,d}(y)
                 \Pr\left(\min_{a\le s\le A} Z_s\ge -y\right)dy.
$$
El límite inferior y superior auténticos están entre esas dos integrales, separadas por $O(a)$. Hacer $a\downarrow0$ demuestra la primera parte de (3), con $C_A$ dado por el límite de cualquiera de las dos integrales. En particular $C_A>0$, pues basta la del modelo inferior con a fijo. Para y grande la probabilidad es positiva por continuidad de los caminos.

La probabilidad de que $D_t$ sea negativo alguna vez para $AR<u\le x-3$ es $O(A^{-3})$, uniforme para x grande. La media hasta u es $\gg u^2/(x l^2)$ por la cota inferior para el módulo de la derivada. La varianza es $O(u/l)$, directamente hasta $x/2$ y luego sumando incluso todas las probabilidades hasta $3x$. En cada tramo $v<u\le\min(2v,x-3)$ basta por ello pagar $O(x^2l^3/v^3)$ por la desigualdad maximal de segundo momento aplicada desde cero a los incrementos centrados. Sumar desde $v=AR$ doblando. Se puede incluir $u=x-2$ sin cambio de orden.

El suceso de bajar de cero en la cola es decreciente en las variables izquierdas y creciente en las derechas, justo al revés que la supervivencia inicial. Por tanto su intersección con ésta tiene probabilidad a lo sumo el producto por la desigualdad de Harris. Aquí basta la prueba por inducción, condicionando sobre una variable y usando que las medias condicionadas son monótonas en sentidos contrarios. Con A fijo suficientemente grande se obtiene
$$
                  C_A\ge C_*\ge C_A(1-O(A^{-3}))>0
$$
por monotonía y comparación con cualquier horizonte fijo mayor en unidades de R. Esto termina (3).

## 5. Ley de las excedencias

Fijar $A\ge1$. Tomar para x en $[X,bX)$ el indicador $I_x$ de selección, vacío de las t posiciones siguientes y supervivencia en (1) hasta $\lfloor AR\rfloor$, con R propio de x. Si $x=vX$ la probabilidad de vacío es uniformemente
$$
 \begin{aligned}
 \prod_{i=1}^t(1-p(x+i))
  &=\exp(-t/l-t/(2l^2)+o(1))\\
  &=(1+o(1))X^{-2/3}L v^{2/3}e^{-1/3-z}.
 \end{aligned}
$$
Por independencia de las tres condiciones y (3),
$$
              \mathbb E I_x=(C_A+o(1)) X^{-1}v^{1/3}e^{-1/3-z}
$$
uniformemente. Así la media $\lambda_X$ de la suma J de estos indicadores tiende a (2) con $C_A$.

Sea $B_x$ el conjunto de los y en el bloque a distancia de x a lo sumo $C(A,b) X^{2/3} L$, con constante suficientemente grande para que $I_x$ sea independiente de toda la familia exterior, por disjunción de las variables de base. Entonces
$$
 \sum_x\sum_{y\in B_x}\mathbb E I_x\,\mathbb E I_y=o(1),\quad
 \sum_x\sum_{y\in B_x\setminus\{x\}}\mathbb E I_x I_y=o(1).     \tag{7}
$$
El primero es inmediato. Para el segundo supongamos $x<y$ y $d=y-x$. Si $d\le t$ los dos indicadores no pueden valer uno. Para $t<d\le4t$ se exigen al menos las dos selecciones y los dos vacíos, independientes, con coste $O_{b,z}(X^{-4/3})$.

Para $d>4t$ exigir también supervivencia durante $n=\lfloor\min(d/4,X^{2/3}L)\rfloor$ pasos en cada centro. Las dos ventanas están separadas porque $2n+t<d$, y ambas pruebas caben en sus horizontes. Por (6) se gana un factor $O_{A,b}(L/d)$ en el producto. Así la suma de pares distintos es $O_{A,b,z}(X^{-1/3} L^2)$.

Para explicitar la conclusión de Poisson, poner $f(s)=\mathbb E s^J$ en $[0,1]$ y $J_x=\sum_{y\notin B_x}I_y$. En $f'(s)$ cada sumando puede escribirse como la media de $s^{J-1}$ restringida a $I_x=1$. Cambiar $J-1$ por $J_x$ cuesta en total a lo sumo la segunda suma de (7). Al separar por independencia y cambiar después $J_x$ por J, el coste es a lo sumo la primera suma. Así $f'(s)-\lambda_X f(s)=o(1)$ uniformemente, y con $f(1)=1$ se tiene $f(s)=\exp(\lambda_X(s-1))+o(1)$. Esto da la convergencia en ley por funciones generatrices.

Con probabilidad tendiendo a uno hay algún seleccionado anterior a $X/2$ por concentración. Entonces el criterio exacto de §1 exige la supervivencia en todas las ventanas truncadas. El número esperado de indicadores iguales a uno que no sobrevivan a la prueba completa se acota por $O(A^{-3})\lambda_X$ por §4 y la independencia de la selección y el vacío. Por tanto el error en probabilidad de cambiar J por la cuenta de §2 tiene límite superior $O_{b,z}(A^{-3})$. Hacer $A\to\infty$ prueba (2). Para la función de distribución del máximo basta pedir cero excedencias, pudiendo redondear t en cualquier sentido con error acotado.
