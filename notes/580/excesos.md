# Terminales de carga múltiple sin exigir brazos puros

29 de diciembre de 2026. Se usa la notación de [órdenes](ordenes.md). Nuevamente k es el número de vértices del árbol. En particular $X$ cuenta el exceso de carga de los terminales de B solamente. Se supone que A es la clase menor. Definimos
\[
 E=k-2\ell-6,\quad M=k-\ell-2,\quad \rho=k-a-1,\quad
 \mu=a-2\sigma.
\]
Se tiene $E\ge2\sigma$, $\rho=M-\sigma-2$ y $\mu=k/2-E/2-\sigma$.

**Criterio.** Si $\sigma\ge1$, $X\ge2\sigma$ y $k\ge42E$, se cumple la conclusión del 580 para T. Por ejemplo, en el caso equilibrado con $\ell=a-4$ basta $k\ge84$ y un terminal de B con tres o más hojas o dos con al menos dos cada uno. No hay umbral tácito de tamaño en este criterio.

## 1. Concentración de grados en el huésped

Seguimos suponiendo que falta T. Para $x\in H$ escribimos $h_x=d_H(x)$. Entonces
\[
 \sum_{y\in O}(d_y-\rho)_+\le\sigma k,\qquad
 \sum_{x\in H}(M/2-h_x)_+\le Ek/2.                             \tag{7}
\]
Para la primera se toma $W=V$ y se añade a U cada ordinario con $d_y>\rho$ en vez de excluirlo de W. Como en [Liu, lema 2.3](https://hexagonmath.org/2612.05424v1), el presupuesto $C_T-B_T$ de la cuenta disminuye en $d_y-\rho$ por vértice y queda no negativo. Luego $\sum d_y\le(\rho+\sigma)k$ y $2e(H)=k^2-\sum d_y\ge(M-E)k$.

Por otra parte $2e(S)\le M|S|$ para todo $S\subseteq H$. De lo contrario, por el lema 2.1 del mismo trabajo con ambos colores en S y todas las aristas de N obligatorias, se inserta N y después se añaden las hojas en altos. Para $L=\{x\in H:h_x<M/2\}$ se obtiene
\[
 (M-E)k\le2e(H)\le M(k-|L|)+2\sum_{x\in L}h_x,
\]
que da la segunda parte de (7).

## 2. Pago uniforme por encima de la primera hoja

En (3) de [órdenes](ordenes.md) se elige $R=\{y:d_y\ge\mu\}$. Si $y\notin R$ se cobra $\tau-d_y\ge2\sigma$. Para las incidencias restantes $xy$ ponemos
\[
 d=d_y,\quad h=h_x,\qquad \theta=\min\{1,h/(d-1)\}.
\]
Se cumple $k\ge84$, $d\ge\mu\ge10k/21$ y $d-1\ge13k/28$.

En (5) se reparte $(t-d)_+$ a razón de $1/d$ entre las incidencias en y. Para $t\ge2$ cobramos una marca inválida y si hay alguna marca alta anterior o, en ausencia de tal marca alta, si se puede completar el fragmento con y antes de la marca siguiente. En el segundo caso sólo se usan como hojas vértices de $A_y\setminus N_H[x]$. La misma prueba de (5) permite todos estos cobros a la vez. En efecto de las marcas así cobradas a lo sumo una precede o coincide con el primer éxito, y entonces éste acaba en una marca inválida o en vértice no marcado.

Denotemos por f el pago esperado de esta incidencia, incluido el reparto, **multiplicado por d**. Vale
\[
 f=t-d\Pr(\text{ninguna marca alta anterior a y, y menos de t puntos de }
   A_y\setminus N_H[x]\text{ antes de la siguiente marca}).              \tag{8}
\]
El final vale como límite cuando no hay siguiente marca. En efecto la invalidez tiene probabilidad $\min(1,t/d)$ y, sin marca alta anterior, todas las hojas anteriores posibles son de ese conjunto de puntos. La marca y es ordinaria.

La probabilidad de (8) es mayor o igual al reducir el conjunto de puntos a un subconjunto cualquiera de tamaño $\max(0,d-1-h)$. Esto equivale para el cálculo a suponer que $A_y\setminus\{x\}$ contiene tantos vecinos altos de x como sea posible, manteniendo f acotado por debajo por el pago en esa situación. Las marcas elegibles y las posiciones del orden siguen fijas. Si $h\ge d-1$ obtenemos $f\ge t-d/(h+1)\ge t-1$. En otro caso hacemos la cuenta con los h vecinos altos dentro de la lista de $d-1$ puntos.

* Para $t\ge3$, cada rango de y de 2 a $\min(t,d)$ en la lista de d vértices que incluye y aporta al menos $\theta$ a f por la probabilidad de que el primero sea vecino alto de x. Desde rango tres la probabilidad de algún vecino alto entre los dos primeros es al menos $1-(1-\theta)^2$. Cada unidad por encima de d ya se cobra por completo. Así $f/(t-1)\ge\theta+\theta(1-\theta)/2$.
* Para $t=2$ el rango dos aporta al menos
\[
 \theta+(1-\theta)\frac{d-2-h}{k-1+d-2-h}.
\]
En efecto si el primer punto no es marca alta, después de y aún hay $d-2-h$ puntos utilizables como hoja sin ser marca, frente a lo sumo $k-1$ marcas. Condicionando por el prefijo hasta y el resto es uniforme. La fracción se usa cuando $h\le d-2$. La expresión es creciente en h, ya que equivale a $1-(1-\theta)(k-1)/(k-1+d-2-h)$ y $(d-1-h)/(k-3+d-h)$ decrece.

En ambos casos resulta
\[
 \frac f{t-1}\ge\frac{29}{50}-\frac{29}{25}(1/2-\theta)_+.                 \tag{9}
\]
Para $t\ge3$ basta que en $\theta\le1/2$ la primera cota sea al menos $5\theta/4$, y que sea creciente. Para $t=2$ se tiene $(d-3)/2\ge k/5$. Hasta $\theta=1/2$ la fracción es al menos $1/6$, dando $\theta+(1-\theta)/6\ge29\theta/25$. A partir de ahí se usa monotonía y el valor en $1/2$, al menos $7/12$.

## 3. Suma

Escribamos $L_y$ para la media de $(1/2-\theta)_+$ en las d incidencias de y. Por (7) y $\rho<M$, usando que un alto toca a lo sumo k ordinarios,
\[
 \sum_{y\in R} L_y
 \le\frac{Ek^2}{2\mu(\mu-1)}+\frac{\sigma k}{2(\mu-1)}
 \le E\left(\frac{21\cdot28}{20\cdot13}+\frac7{13}\right)
 =\frac{14}5 E .
\]
En efecto se mayora $( (d-1)/2-h)_+$ por $(M/2-h)_++(d-\rho)_+/2$. El pago por unidad de exceso en (9) es no negativo. Se puede rebajar X a $2\sigma$, y para $y\notin R$ el pago de $2\sigma$ cubre con holgura la misma base. Las fórmulas (2) y (3) obligan a
\[
 \sigma k\ge2\sigma\left(\frac{29}{50}k-\frac{29}{25}\frac{14}5 E\right)
 >\sigma k
\]
por $k\ge42E$, una contradicción.

En esta suma, el pago por $t=2$ antes de la siguiente marca y los pagos por $t>2$ pertenecen a las esperanzas de sus respectivos fragmentos. La superaditividad del lema 2.2 de Liu y la extracción (2) se aplican a los $\Delta$ ya promediados. Una misma permutación puede producir ahorros distintos en dos fragmentos, incluso cuando éstos comparten el padre.

## 4. Mejora a 31E

La [segunda lectura](../review-580-cargas.md) detectó otro pago en (8). Así, **es suficiente $k\ge31E$** en el criterio inicial, con idénticas hipótesis sobre $\sigma$ y X. En particular el ejemplo equilibrado funciona ya desde 62. La siguiente derivación algebraica también explica los coeficientes de [la comprobación en Lean](lean.md).

Ahora $k\ge62$, $\mu\ge29k/62$, $\mu-1\ge28k/62$. Sea $D=d-1$ y supongamos $h\le d-2$, pues con más vecinos altos se cobra todo. En (8) para dos hojas se usa el rango dos igual que antes y además el rango uno. Escribamos
\[
 q=\frac{d-2-h}{k-1+d-2-h}.
\]
Si y es primera en la lista artificial de d puntos, aún quedan $d-1-h$ puntos utilizables y no marcados, frente a como mucho $k-1$ marcas. La probabilidad de que los dos primeros puntos de la unión sean utilizables supera o iguala $q^2$, aplicando la cota q en las dos extracciones. Se trata de un suceso favorable distinto del de rango dos. Así
\[
 f\ge \theta+(1-\theta)q+q^2.
\]
Para $q\ge13/75$, sustituyendo esa cota inferior el lado derecho es una función afín que vale algo positivo en cero y $r=3469/5625$ en $1/2$. Si $q<13/75$, usando $q(k-1)=(1-q)(D(1-\theta)-1)$ y $62D\ge26k+98$ se obtiene
\[
 (13/75-q)(k-1)\le(1-q)D(\theta-1/2)(1-13/75).
\]
De aquí $\theta>1/2$ y $(1-q)(\theta-1/2)\ge13/75-q$. Esto compensa la caída de $q/2+q^2$ respecto de su valor en $13/75$, pues $1/2+q+13/75<1$. Para tres o más hojas ya servía la cota con $5/8>r$ en $1/2$. En todos los casos queda
\[
 f\ge(t-1)r\min(1,2\theta).
\]
En §3 la pérdida se acota ahora por $E(62^2/(2\cdot29\cdot28)+62/(4\cdot28))=4743E/1624$. El pago total supera el presupuesto porque
\[
 2r\left(1-\frac{2\cdot4743}{1624\cdot31}\right)>1.
\]
