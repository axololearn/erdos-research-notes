# Reintroducir sumandos al prolongar un prefijo Sidon

## 1. Resultado

Sea $C_{A,N}=\liminf_{M\to\infty}E_{A,N}(M)/\sqrt M$, para el máximo tamaño Sidon en $[1,M]$ con intersección exactamente A en $[1,N]$. Las sumas admiten repeticiones. Tomamos un prefijo Sidon fijo con $k$ marcas. Usamos la construcción de [Lopez, teorema 1 y §§3–4](https://github.com/Javilop/erdos-44-sidon-prefixes/blob/851fc085f8aba4652093a2e957993fea0d722a44/paper.pdf). Sea $r=k-3\ge2$. Para $0<t<1$ ponemos

$$
F_r(t)=\frac{(1+t)/2+(1-t^{r+1})/[2(r+1)]}{\sqrt{1+t}},\qquad
G_r(t)=\frac r8\int_t^1 x^{r-1}\int_x^1 (1-y^{r-1})\,dy\,dx.
$$

Sea $\theta_2=1$, $\theta_3=0$ y, para $r\ge4$,

$$
\theta_r=\max\left(\frac2{r(r-1)},1-\frac{3+\sqrt{4r-3}}{2(r-1)}\right).
$$

Obtenemos

$$
 C_{A,N}\ge F_r(t)+\theta_r G_r(t)/\sqrt{1+t}. \tag{1}
$$

En particular se mejora estrictamente $\max F_r$ para $k=5$ y $k\ge7$. La comparación es con la cota general, pues para prefijos especiales ya puede valer 1. Para $k=6$ la fórmula no mejora la anterior.

## 2. Dos pasos de parejas

Seguimos la notación de Lopez. Para todo primo suficientemente grande q, el resultado de [Sawin](https://mathoverflow.net/a/501983) permite colocar tres puntos en un Singer $D=u+\ell(\mathbf P W)$, con $W=\ker\operatorname{Tr}$ en $K=\mathbf F_{q^3}$ y $\ell:K^*/\mathbf F_q^*\simeq\mathbf Z/L$, $L=q^2+q+1$. Completamos los puntos de A exteriores a D hasta r con marcas ficticias distintas de $[N+1,N+2r+2]$ también exteriores. Hay espacio, pues dos parejas consecutivas disjuntas en D repetirían diferencia uno, así que entre $2r+2$ posiciones hay por lo menos r huecos. Solo las marcas de A se incorporarán al conjunto final.

Para cada marca exterior a, incluida una ficticia, $J_a$ es la involución proyectiva no trivial de $\mathbf P W$ que lleva X a la pareja Y caracterizada por
$\operatorname{Tr}(XY/\alpha)=0$, $\ell(\alpha)=a-u$. Proviene de una forma bilineal simétrica no degenerada y las $J_a$ son distintas por §3 del original. Si $\phi(X)=u+\ell(X)$, esto dice exactamente $\phi(X)+\phi(Y)-a\in D$. Sea R la proyectividad $X\mapsto X^q$ de orden tres.

**Afirmación.** Para cada a se pueden escoger $b_a$ marcas $d\ne a$ de modo que
$$
\sum_a b_a\ge \theta_r r(r-1)
$$
y de modo que al repartir X uniformemente, las coordenadas $\phi(TX)/L$ se equidistribuyan simultáneamente para la lista
$$
 T=1,\quad J_c\ (\text{todas las marcas exteriores}),\quad
 J_dJ_a\ (d\text{ escogidas para }a). \tag{2}
$$
La afirmación de equidistribución es para cada a por separado. Todas las elecciones pueden depender de q.

Por la misma prueba del lema 1 de Lopez basta que las proyectividades de (2) sean distintas y que ninguna órbita bajo multiplicación a izquierda por R tenga sus tres términos en la lista. En efecto, en la carta lineal $vT+w$ con $v,w$ base de W las raíces de los polinomios lineales correspondientes son imágenes de $-w/v$ por las inversas de las proyectividades. Son de grado tres, iguales solo para proyectividades iguales y conjugadas exactamente dentro de una misma órbita. En una órbita con dos términos las frecuencias fijas se combinan en $h+qh'$ tras elegir el orden de las raíces. El carácter no es principal para q grande salvo que ambos índices se anulen. El producto se estima por (5) del original con grado acotado en función de r. Esto da la uniformidad requerida por el criterio de Weyl.

La primera parte de la lista, hasta las $J_c$, ya cumple el criterio, por el lema citado. Además hay como mucho **una pareja** de $J_c$ de la misma órbita. En efecto, si $J_e=RJ_c$, siendo ambas involuciones se tiene $J_cR=R^{-1}J_c$, y $J_e=R^2J_cR^{-2}$. La conjugación eleva $\alpha$ a $\alpha^{q^2}$ en la forma de traza, de modo que $e-u\equiv q^2(c-u)\pmod L$. Dos parejas orientadas darían $q(e-e')\equiv c-c'\pmod L$, imposible para diferencias acotadas salvo la misma pareja.

Tomamos primero todas las d para las que $J_d$ no conmuta con $J_a$. El producto $J_dJ_a$ tiene orden distinto de uno y dos y por tanto es nuevo. Las proyectividades nuevas son distintas. Entre ellas quitamos una de la única pareja de la misma órbita, si existe, pues multiplicar a derecha por $J_a$ conserva esas parejas. No se completa ninguna terna con dos miembros de la lista inicial. La órbita de 1 no tenía otro miembro inicial, y dos involuciones en la misma órbita obligan a que el tercero sea también involución por $J_cR=R^{-1}J_c$.

Para $r=2$ tomamos el otro índice d incluso si ambas involuciones conmutan. El producto es distinto de las dos y de 1. En el caso conmutativo una terna de su órbita requeriría que $J_d,J_a$ estuvieran en la misma órbita, forzando que el producto tuviese orden tres, imposible.

En el grafo de conmutación, dos vértices distintos tienen a lo sumo un vecino común. En efecto, las involuciones proyectivas son las clases de matrices no singulares de traza cero. Dos distintas conmutan proyectivamente justo si las matrices anticonmutan. El escalar de conmutación es $\pm1$ por determinante, y el centralizador lineal de una matriz no escalar de tamaño dos está generado por esta y la identidad, así que queda excluido el signo positivo entre clases distintas. Anticonmutar en traza cero equivale a $\operatorname{tr}(AB)=0$ por Cayley–Hamilton. La forma de traza es no degenerada en este espacio de dimensión tres, pues q es impar. Dos clases imponen dos ecuaciones independientes.

Así, con grados $h_a$, $\sum h_a(h_a-1)\le r(r-1)$ por conteo de pares, y la media no excede $(1+\sqrt{4r-3})/2$. Tenemos $b_a\ge r-2-h_a$. Además si $r\ge4$ existe algún par que no conmuta, y para cada extremo podemos conservar al menos un d. Esto demuestra la afirmación.

## 3. El bosque

Tomamos los representantes en $[tL,(1+t)L)$. Unimos dos de ellos, m y n, si para alguna de las r marcas a se tiene $m+n-a$ entre los representantes. Un lazo obliga a borrar el vértice, pero solo hay $O_r(1)$ lazos por los puntos fijos de $J_a$. Podemos descartarlos al inicio y retirar sus aristas. Esto cambia solo $O_r(1)$ entornos de radio dos, por grado acotado. Al orientar cada arista hacia el mayor, el borrado original de Lopez quita todo vértice con sucesor. Queda una fracción
$$
 (1+t)/2+(1-t^{r+1})/[2(r+1)]+o(1)
$$
por §4 de su texto.

Llamemos recuperable a m si tiene un único sucesor n y este tiene a su vez algún sucesor. Las aristas entre recuperables forman un bosque, pues en cualquier ciclo el mínimo tendría dos sucesores. Recuperamos en cada componente la clase mayor de una bicoloración. No se crea ninguna arista entre los conservados, pues cada recuperable solo puede apuntar a un borrado original y tiene todos los vecinos menores también borrados originalmente. El coste de evitar aristas entre recuperados se pagó al bicolorear.

Para acotar el número de recuperables desde abajo, pedimos que m tenga por sucesor único al vecino de marca a, y que n tenga algún sucesor de las $b_a$ marcas seleccionadas. Sumamos sobre a, descontando $O_r(1)$ casos de coincidencia de dos vecinos de distinta marca, ya que las proyectividades distintas coinciden en a lo sumo dos puntos. En la coordenada $s=m/L-t$ y para $v=n/L-t$, hacen falta en el límite
$$
 0<s<v<(1-t)/2.
$$
Ello asegura que n sea sucesor y esté en el rango donde puede tener uno mayor. En efecto, se tiene arista de marca a precisamente cuando el vecino es el de $J_a$ y $s+v<1-t+a/L$ para q grande. Cada otro vecino de m debe evitar $(s,1-t-s)$ y al menos uno de los seleccionados de n debe caer en $(v,1-t-v)$. La equidistribución de (2) hace irrelevantes los extremos y el corrimiento $O_{A,r}(1/L)$. Por tanto, con $x=t+2s$ e $y=t+2v$, la fracción recuperada es al menos
$$
 \frac18\sum_a\int_t^1 x^{r-1}\int_x^1 (1-y^{b_a})\,dy\,dx+o(1)
 \ \ge\ \theta_r G_r(t)+o(1)
$$
por concavidad en el exponente entre 0 y $r-1$. El factor $1/8$ incorpora el coste de la bicoloración y el jacobiano.

Borramos los representantes de residuos de A para impedir las igualdades mixtas con una marca de $A\cap D$ por Sidonicidad modular. También retiramos un punto de cada pareja cuya diferencia pertenezca a las diferencias positivas de A, a coste $O(k^2)$ por Sidonicidad. Los representantes superan $2N$ y todas las sumas de dos representantes siguen siendo únicas. Al añadir A no puede quedar otra colisión. Eligiendo el mayor primo q con $(1+t)L\le M$ se tiene $q/\sqrt M\to1/\sqrt{1+t}$ por el teorema de los números primos y se obtiene (1).

## 4. Prefijos grandes

Para $t=1-c/r$ y c fijo, cambiamos $x=1-u/r$, $y=1-v/r$. Resulta
$$
 \lim_{r\to\infty}rG_r(t)
 =\frac18\int_0^c e^{-u}(u-1+e^{-u})\,du
 =\frac18\left(\frac{1-e^{-2c}}2-ce^{-c}\right).
$$
Como $\theta_r\to1$, esto da, primero en M y después en r,
$$
 \sqrt2 C_{A,N}\ge1+
 \frac1r\left[\frac{1-e^{-c}}2-\frac c4+
 \frac{1-e^{-2c}-2ce^{-c}}{16}+o(1)\right].
$$
Con $c=3/4$ el corchete supera $0.08058$ frente al óptimo asintótico $(1-\log2)/4=0.07671\ldots$ de $F_r$. Para esta última comparación basta expandir cuando $r(1-t)$ es acotado. Si tiende a infinito el segundo sumando del numerador de $F_r$ es $O(1/r)$ y el primero pierde orden $1-t$ en el cociente. No hay mejora uniforme separada de $1/\sqrt2$ en este resultado.
