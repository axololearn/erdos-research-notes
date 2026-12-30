# Conectividad desde el 41 por ciento de k

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Usamos el método de enlaces de [Bernabeu Navarrete](https://erdosproblemaday.com/submission/5kpz2v) hasta los presupuestos de triángulos. Añadimos un corte por el vecindario de un vértice extremo y una restricción sobre el número de componentes de uno de los grafos del enlace.

**Proposición.** Sean $k\ge16$ par y $s\ge41k/100$ sistemas $S(k-1,k,2k)$ disjuntos dos a dos sobre los mismos puntos. Al unir por intercambio de un punto los bloques de su unión se obtiene un grafo conexo.

Se mejora [cinco doceavos](doce.md). La comparación es uniforme. En $k=16$ el resultado específico de Bernabeu Navarrete para seis clases sigue siendo mejor. No presuponemos una partición completa.

## 1. Variables de un enlace

Supongamos que hay un corte no trivial de componentes. Aplicamos [conectividad §§1–2](conectividad.md). En cada enlace no constante hay u puntos puros rojos y m mixtos. Si no hay puros se elige la marca roja arbitrariamente. Cada arista de cada marca tiene al menos s vecinos comunes de esa marca por las s descomposiciones en triángulos. Poner
$$
 c=(k+2)/2,\quad a=1/c,\quad D=9/50,\quad
 d=(k-2s)/(k+2)\le D(1-a),\quad
 u=c(1-y),\quad m=c(1+y)+1 .
$$
Tenemos $d\ge0$ por existencia de un núcleo mixto y $a\le1/9$. En cada vértice mixto x escribir $c(1-z_x)$ y $c(1+z_x)$ para los grados azul y rojo. Definir
$$
 h_x=y+z_x,\qquad t=\max z_x,\qquad H=y+t,\qquad b=1-t.
$$
Aquí $h_x$ es el grado rojo **entre mixtos dividido por c**. Sabemos $|z_x|\le d$. Para $\mu$ media de los $z_x$, de [conectividad (1)–(4)](conectividad.md) se obtiene
$$
 \sum_x h_x/c\ge 2(1-y)(y+a),\qquad
 \mu\ge L+\frac{2a(1-y)}{(1+y+a)(1+y)},\qquad
 L=\frac{y(1-3y)}{1+y},
$$
$$
 0\le D-(1-D)y-2(1-y)\mu+3\overline{z_x^2}.
$$
En particular $y\le3D$ al usar $\mu\ge-D$ y $z_x^2\le D^2$. Si $y\ge0$, poner $p=\min(y,D)$, de modo que $-p\le z_x\le t$. Acotar el cuadrado por la cuerda entre esos extremos. El coeficiente resultante de $\mu$ es negativo porque $-2(1-y)+3(t-p)\le-2(1-3D)+3D<0$. Así
$$
 t\ge L,\qquad
 0\le D-(1-D)y-2(1-y)L+3((t-p)L+tp).                          \tag{1}
$$

## 2. Corte por un vértice de grado rojo máximo

En esta sección $y\ge0$. Poner $w=y-p$. Tomar un vértice v con $h_v=H$. En el grafo rojo sobre mixtos, llamar X a sus vecinos e Y a los restantes, omitiendo v. Tienen $cH,cb$ puntos respectivamente. Poner
$$
 S=\sum_{x\in X}h_x/c,\qquad W=e_{\rm rojo}(X,Y)/c^2,\qquad
 A=2y(1-y)-b(D-t).
$$
Para $x\in X$ hay al menos $cw-1$ vecinos rojos en X, ya que $vx$ tiene al menos $s-u$ vecinos comunes rojos mixtos. Para $j\in Y$ hay a lo sumo $c(D-t)$ vecinos rojos en Y, pues $vj$ tiene al menos s vecinos comunes azules, todos en Y. Como $h_j\ge w$, resulta
$$
 S\le H^2,\qquad S-W\ge Hw,\qquad W\ge b(w-D+t).
$$
Además $\sum_x h_x/c\le aH+S+W+b(D-t)$ al contar primero v, luego X, luego Y. Como $2(1-y)\ge H$ por $y\le3D$ y $H\le4D$, se obtiene $S+W\ge A$. Por tanto
$$
 A\le 2H^2-Hw,\qquad b(w-D+t)\le H(H-w).                     \tag{2}
$$

Si $y\ge D$ hay una restricción adicional. Para cada $x\in X,j\in Y$ contar los puntos de X que son vecinos rojos de j y pertenecen a la vecindad roja **cerrada** de x. El número es al menos
$$
                         c\big(h_x-3D+t\big).
$$
En efecto, si xj es roja, hay al menos $cw-1$ vecinos comunes rojos mixtos, ninguno de ellos v. Sumar el propio x y restar a lo sumo $c(D-t)$ en Y da la cota porque $h_x\le y+D$ y $w=y-D$. Si xj es azul, al excluir x,j y los al menos s vecinos comunes azules quedan a lo sumo $m-2-s=c(y+d)$ puntos para la unión de los dos vecindarios rojos mixtos. Su intersección mide al menos $c(h_x+w-y-D)$. Tampoco contiene v y se resta la misma cantidad de Y.

Cada punto de X puede servir como vecino de a lo sumo $c(H-w)$ puntos de Y. La suma de los tamaños de las vecindades cerradas dentro de X vale $c^2(S-W)$ porque se cambia v por el propio punto. Sumando y dividiendo por $c^3$ obtenemos
$$
 b(S-H(3D-t))\le (H-w)(S-W).
$$
Ahora $b/2\ge H-w$ por $H-w=t+D\le2D$. Usando las cotas inferiores para $S+W$ y $S-W$,
$$
 bH(3D-t)\ge (b/2)(S+W)+(b/2-H+w)(S-W)
           \ge bA/2+(b/2-H+w)Hw.
$$
Esto equivale a
$$
                 b(A+Hw-2H(3D-t))\le 2Hw(H-w).                 \tag{3}
$$

El primer certificado de §5 prueba que si $0.09\le y\le0.54$ y $-D\le t\le D$, entonces (1), (2) y, cuando corresponde, (3), implican
$$
                         y>0.48,\quad t<-0.11.                 \tag{4}
$$

## 3. Componentes casi completas

Suponer (4). Para esta sección basta usar $\delta=D(1-a)$ como cota de d. Poner $r=y-\delta>0.30$. Todo vértice tiene grado rojo entre mixtos al menos $cr$, y dos vecinos rojos mixtos tienen intersección de vecindades cerradas entre mixtos de tamaño al menos $cr+1$ por $s-u+2$. Por (4),
$$
 H<0.43,\qquad H-r=t+\delta<0.07 .
$$
Cada componente del grafo rojo entre mixtos tiene diámetro a lo sumo dos. En un camino de tres aristas dos vecindades cerradas consecutivas pierden a lo sumo $c(H-r)$ puntos en cada sentido. Por tanto los extremos aún comparten un punto, ya que $r>3(H-r)$.

En cada componente i sea $H_i$ el grado máximo dividido por c y $n_i$ su orden dividido por c. Un vértice de grado máximo de esa componente y cada vértice a distancia dos tienen al menos $1+c(2r-H_i)$ vecinos comunes dentro de ella. Esto se sigue intersectando las dos vecindades cerradas con la de un vecino común. Cada vecino del vértice inicial tiene a lo sumo $c(H_i-r)$ vecinos a distancia dos del inicial. Contando los caminos de dos aristas se obtiene
$$
 a+r\le n_i \le a+H_i+\frac{H_i(H_i-r)}{2r-H_i}
             =a+\frac{rH_i}{2r-H_i}.                          \tag{5}
$$
Hay a lo sumo cuatro componentes porque $5(a+r)>1+y+a$ al usar $y>0.48$ y $\delta\le0.18$. Cada una tiene menos de la mitad de los puntos, pues $n_i\le 1/9+0.43\cdot0.30/0.23<0.74$ al usar $r/(2r-H_i)\le 0.30/0.23$. En particular hay al menos dos.

Entre dos componentes todos los pares son azules y los vecindarios rojos disjuntos. Por la cota de la unión usada en §2,
$$
                     H_i+H_j\le y+\delta\quad(i\ne j).
$$
Así el grado normalizado medio es a lo sumo $(y+\delta)/2$. Si una componente supera ese máximo de referencia, todas las demás lo rebajan por al menos la misma diferencia y pesan más de la mitad en total. Por la primera desigualdad de §1,
$$
                4(1-y)(y+a)\le(1+y+a)(y+\delta).               \tag{6}
$$

Escribir $g=3\delta-y$, $e_i=H_i-r$. Tenemos $e_i\ge0$, $e_i+e_j\le g$ para $i\ne j$ y $0\le g\le0.06<r/2$. Añadir ceros hasta tener cuatro entradas. En (5) el último sumando después de a es $r+F(e_i)$ con $F(e)=2re/(r-e)$, creciente y convexa. La suma de F sobre las cuatro entradas no supera $4F(g/2)$. En efecto, si la máxima x supera $g/2$, acotar la suma por $F(x)+3F(g-x)$, cuyo máximo para $g/2\le x\le g$ está en un extremo. Y $F(g)\le4F(g/2)$ al ser $3g\le 2r$. Sumando (5),
$$
           1+y-3a\le 4\,\frac{(y-\delta)(y+\delta)}{3y-5\delta}.    \tag{7}
$$
Pero el segundo certificado de §5 excluye (6) y (7) simultáneas cuando $0.48\le y\le0.54$, $0\le a\le1/9$, $y\le3\delta$. Concluimos que $y<0.09$.

## 4. Peso para los enlaces pequeños

Retomar [doce §2](doce.md) con peso $w_0(t)=t(1+t)/(2-6t)$, donde el argumento es ahora el desequilibrio absoluto de un vértice. En cada núcleo mixto se tiene, sumando sobre sus puntos retirados,
$$
 \sum Q_{y,\tau}(z)\le0,\qquad
 \tau=(k-2s)/(k-2),\quad
 Q_{y,\tau}(z)=
 \begin{cases}
 (1+\tau)z(1-z)/(2+6z),&z\le0,\\
 z(1-\tau-2y-(1+\tau)z)/(2-6z),&z\ge0.
 \end{cases}
$$
En efecto la fracción de pares opuestos que adoptan la marca mayoritaria, cuando $z>0$, es al menos $(1-y)/(1+z)$ por los puros rojos. Su suma en todas las retiradas es a lo sumo $(k-2)(1+\tau)/2$ por [conectividad §1](conectividad.md). Multiplicar por $2w_0(|z|)$, constante para ese núcleo, y pasar todo a la izquierda da la desigualdad, también si $z=0$.

En cada enlace no constante la media es, en cambio, positiva. Si $y<0$ cada z es positivo y la fórmula lo da por $\tau\le D/(1-2a)<0.24$. Si $0\le y\le0.09$, entonces $\mu\ge L+a$ por §1. Además $\tau-D\le Da/(1-2a)$ y $w_0(D)<0.24$, por lo cual $Q_{y,\tau}(z)\ge Q_{y,D}(z)-0.06a$.

Poner $J=(1+D)(1+y)^2/(2(1-y)(2-6y))$. Para $-y\le z\le D$ se cumple
$$
                    Q_{y,D}(z)\ge J(z-L).                       \tag{8}
$$
En $[-y,0]$ el primer miembro es cóncavo, hay igualdad en $-y$ y la desigualdad vale en cero. Para z no negativo, multiplicando la diferencia por $2-6z$ queda
$$
 (6J-1-D)z^2+(1-D-2y-J(2+6L))z+2JL .
$$
El coeficiente cuadrático es positivo pues $J\ge(1+D)/4$. El tercero de los certificados de §5 muestra que el lineal es no negativo o que el discriminante es negativo. Esto prueba (8). La media es al menos $(J-0.06)a>0$. Al sumar por enlaces y por núcleos mixtos se cuentan las mismas incidencias, y al menos un núcleo es mixto. Contradicción.

## 5. Certificados racionales

En [maxlink.py](../../experiments/835/maxlink.py) cada operación usa extremos racionales y los cuatro productos en la multiplicación. La división exige intervalo denominador positivo. Se subdivide siempre una coordenada de anchura máxima en dos mitades cerradas. Los decimales de esta prueba son racionales exactos.

* exclude aplica (1), (2) y (3) a las cajas de y,t. Para la última exige que el intervalo completo de y esté por encima de D o comience en D. Sólo acepta cajas que incumplen alguna desigualdad necesaria o quedan enteramente en (4). Se obtienen 1035 hojas y profundidad máxima 19.
* large aplica $y\le3\delta$, (6) y (7) en variables y,a, con denominador de (7) positivo. Da 203 hojas y profundidad 12.
* small aplica el test del coeficiente lineal y del discriminante de §4 en 7 hojas de profundidad máxima 4.

No se usa muestreo de parámetros ni se redondean tamaños a enteros para estos tres certificados.
