# Cuatro marcas en los modelos cíclicos de Sidon

**Proposición.** Sean $X_0<\dots<X_m$ enteros con diferencias consecutivas estrictamente crecientes entre 1 y $N$. Consideremos una sola de las siguientes condiciones sobre $Y=wX+t$, con $t$ entero cualquiera, $w$ invertible módulo $L$ y $\gamma$ primitivo en el cuerpo indicado.

| Modelo | Condición | Periodo $L$ |
| --- | --- | --- |
| Singer | $\mathrm{Tr}_{q^3/q}(\gamma^Y)=0$ en la extensión cúbica de $\mathbb F_q$ | $q^2+q+1$ |
| Bose y Chowla | $\gamma^Y\in\theta+\mathbb F_q$ en la extensión cuadrática, $\theta\notin\mathbb F_q$ | $q^2-1$ |
| Ruzsa | $Y=\gamma^Y$ en $\mathbb F_p$ con $p$ primo | $p(p-1)$ |

Si $L\ge\delta N^2$ para una constante $\delta>0$, el número $T$ de índices que cumplen la condición es $O_\delta(N^{10/11})$. Para Ruzsa se obtiene $O_\delta(N^{9/10})$. Si **todas** las marcas cumplen la condición, entonces $m=O_\delta(N^{2/3})$ en los tres modelos. Las marcas pueden levantarse a enteros de forma individual y no se presupone ni siquiera que sus diferencias sean distintas. La hipótesis de convexidad estricta sí es esencial en la prueba.

Así, para superar el exponente $2/3$ de la [construcción de Davis](frontera.md) mediante estas plantillas de escala al menos cuadrática, haría falta salirse de la plantilla. En particular ninguna unión de un número acotado de ellas admite una lista de densidad positiva. La proposición no acota de esta manera el máximo general de Erdős y Harzheim.

## Ventanas

Tomemos cuatro aciertos sucesivos con índices $i,i+a,i+b,i+h$, donde $0<a<b<h$. Fijemos enteros positivos $K,R$. Descartemos los casos en que alguna distancia entre índices sucesivos supera $K$ o la variación de los huecos desde $X_{i+1}-X_i$ hasta $X_{i+h}-X_{i+h-1}$ supera $R$. Se descartan a lo sumo $3N/K+3N/R$ ventanas. En efecto $m\le N$ y cada intervalo entre dos aciertos entra en tres ventanas a lo sumo. También cada incremento de los huecos se cuenta en tres ventanas a lo sumo al sumar las variaciones internas. Si hay acierto total y $K=1$, el primer descarte cuesta cero.

Escribamos $X_{i+a}-X_i=ag+s$ con $0\le s<a$. Para $r=0,a,b,h$ escribamos $X_{i+r}=X_i+rg+\ell_r$, con $(\ell_0,\ell_a,\ell_b,\ell_h)=(0,s,u,v)$. Entonces $1\le g\le N$, $h\le 3K$ y $0\le u,v\le 3K(R+1)$ por las cotas de las pendientes medias. La convexidad estricta da

$$
 U=au-bs>0,\qquad V=av-hs>0,\qquad
 W=(b-a)(v-s)-(h-a)(u-s)>0.
$$

Basta comparar las pendientes desde $i$ y luego desde $i+a$. Los tres enteros son menores que $30K^2(R+1)$, cantidad que supondremos menor que $q$ o $p$. Hay $O(K^6(R+1)^2)$ tipos $(a,b,h,s,u,v)$. Fijados el tipo y $g$, se determina el índice inicial a lo sumo de una manera, ya que $X_{i+a}-X_i$ es estrictamente creciente en $i$.

## Extensiones de grado dos y tres

Trabajemos sobre la clausura algebraica del cuerpo base. En el caso de Singer pongamos
$B=(\gamma^w,\gamma^{wq},\gamma^{wq^2})$, y en el de Bose y Chowla pongamos $B=(\gamma^w,\gamma^{wq},1)$. Cada cociente entre dos entradas distintas tiene orden al menos $q+1$. En el primer caso los órdenes son $L$, pues $(q+1,q^2+q+1)=1$. En el segundo son $q+1$ o $q^2-1$.

Sean $C_{r,j}=B_j^{\ell_r}$ y $D_r=(C_{r,1}x^r,C_{r,2}y^r,C_{r,3}z^r)$. En el punto proyectivo $[x:y:z]=[B_1^g:B_2^g:B_3^g]$ las cuatro filas $D_r$ tienen rango a lo sumo dos. Para Singer son ortogonales a las tres conjugadas de $\gamma^{wX_i+t}$ tomadas como vector, por la condición de traza. Para Bose y Chowla son ortogonales al vector $(A,-A^q,\theta^q-\theta)$ con $A=\gamma^{wX_i+t}$, pues todo elemento $E$ de la recta afín satisface $E-E^q=\theta-\theta^q$.

Por tanto el punto anula simultáneamente las dos formas homogéneas
$F_b=\det(D_0,D_a,D_b)$ y $F_h=\det(D_0,D_a,D_h)$. Son no nulas de grados $a+b,a+h$, pues $0<a<b<h$. Veremos que carecen de componente común.

En la recta $x=0$, si $yz\ne0$ una intersección exigiría

$$
(z/y)^{r-a}=(B_2/B_3)^{\ell_r-s}\qquad(r=b,h).
$$

Elevando a $h-a$ y $b-a$ respectivamente, resulta $(B_2/B_3)^W=1$, imposible. Vale lo mismo permutando las coordenadas.

En el vértice $[1:0:0]$ hacemos $x=1$. La parte homogénea de menor grado de $F_b$ es
$C_{b,1}(C_{a,3}z^a-C_{a,2}y^a)$. La de $C_{h,1} F_b-C_{b,1} F_h$ es
$C_{h,1}C_{a,1}(C_{b,2}y^b-C_{b,3}z^b)$. No tienen cero común en la recta proyectiva de direcciones, pues se necesitaría $(B_2/B_3)^U=1$. Así no puede haber un factor común que pase por ese vértice. Su término inicial tendría grado positivo y dividiría a ambos términos iniciales. Esto también excluye los otros vértices por permutación, sin ninguna hipótesis de separabilidad.

Toda componente común de dimensión uno cortaría $x=0$, ya que la restricción de su ecuación homogénea a esa recta es idénticamente nula o tiene algún cero proyectivo. Se sigue por Bézout que hay a lo sumo $(a+b)(a+h)$ puntos comunes distintos. Cada punto determina $g$ módulo $L$, por los órdenes de los cocientes en Singer y por la tercera coordenada en Bose y Chowla. Hay $O_\delta(1)$ levantamientos para $g\in[1,N]$. El coste por tipo es pues $O_\delta(K^2)$.

## Modelo de Ruzsa

Pongamos $A=\gamma^{w X_i+t}$, $H=\gamma^{wg}$, $c_r=\gamma^{w\ell_r}$. Las identidades
$wX_i+t+rwg+w\ell_r=A c_r H^r$ dan, al eliminar las partes afines,

$$
 A P_b(H)=wU,\qquad A P_h(H)=wV,\qquad
 P_r(Z)=a c_r Z^r-r c_a Z^a+r-a .
$$

Luego $U P_h(H)-V P_b(H)=0$. Este polinomio tiene grado $h$ porque $a,U$ son positivos menores que $p$. Cada raíz determina $g$ módulo $p-1$, con $O_\delta(1)$ levantamientos. El coste por tipo es $O_\delta(K)$.

## Balance

En los dos primeros casos
$T\le 3+3N/K+3N/R+O_\delta(K^8(R+1)^2)$, y en el tercero se sustituye $K^8$ por $K^7$. Tomando $K=R=\lfloor N^{1/11}\rfloor$ o $\lfloor N^{1/10}\rfloor$ respectivamente obtenemos las cotas parciales. En el caso de acierto total se omite $3N/K$ y se toma $K=1,\ R=\lfloor N^{1/3}\rfloor$. En todos los casos $30K^2(R+1)=o(N)$ y $q$ o $p$ son al menos una constante positiva por $N$. Los casos acotados en función de $\delta$ se absorben en la constante.
