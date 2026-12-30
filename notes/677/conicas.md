# Cinco puntos de la rama real y una separación cúbica

30 de diciembre de 2026 UTC. [Enunciado del problema 677 y referencias](frontera.md). Se mejora un recuento de Cheung y Perplexity Computer, manteniendo su elección de las cuatro coordenadas. Estas condiciones dejan abierta la posibilidad de una primera coincidencia.

## 1. Enunciados

Sean $k\ge7$ entero, $1<\lambda\le4$ real, $x=2n+k+1$, $y=2m+k+1$ y
$$
               P_k(m)=\lambda^k P_k(n),\qquad
               x\ge 2^{20}k^5,\qquad y>x .                   \tag{1}
$$
Por ahora se admiten $n,m$ reales. Se llama altura a x.

**Intersección.** Todo hiperplano lineal propio en las coordenadas
$$
                         (x^2,xy,y^2,1)
$$
contiene a lo sumo cuatro puntos de (1). Esta cota es independiente de la cercanía de $\lambda$ a uno.

**Separación.** Para cualesquiera cinco puntos de (1) con coordenadas x e y enteras, ordenados por alturas crecientes $x_1,\dots,x_5$,
$$
                     x_5 \ge \frac{x_1^2 x_2}{2^{12} k^5}.       \tag{2}
$$

**Número de coincidencias.** Para $k\to\infty$ hay a lo sumo
$$
                  O(\log k\log\log k)
$$
coincidencias de mcm por cociente fijo $P_k(m)/P_k(n)$. No se fija el inicio. Esta consecuencia usa los resultados analíticos y el argumento del teorema de subespacios de [Cheung y Perplexity Computer, teoremas A y H](https://github.com/Ethan-prog-netizen/erdos-677-partial-results-2026-12/blob/d99f88b116363d7368f333fd7855248c8886ad88/ep677/Erdos_677_Partial_Results.tex). En su teorema H se permite un término $2kT_k$ por cociente para alturas en (1) por la intersección de Bézout. Aquí se puede sustituir por $4T_k$. Se especifican las dependencias en §5.

## 2. Normalización y uniformidad

Escribir
$$
 t=k^2/x^2,\quad v=y/x,\quad b=\lambda^{-2},\quad d=1-b,\quad
               Y=(1-v/\lambda)/d,\qquad h=k^{-2}.
$$
Usamos b para el parámetro real, distinto del numerador entero de otras notas. Sea
$$
 M_i=\frac1k\sum_{j=1}^k\left(\frac{2j-k-1}{k}\right)^{2i},
 \qquad i=1,2,\ldots .
$$
En particular $0\le M_i\le M_1=(1-h)/3\le1/3$. Al emparejar desplazamientos de signo opuesto y tomar logaritmos en (1),
$$
 \log(1-dY)+
   \sum_{i\ge1}\frac{M_i}{2i}
       \big(1-b^i(1-dY)^{-2i}\big)t^i=0.                       \tag{3}
$$
La solución real correspondiente a (1) cumple $1<v<\lambda$, pues la corrección multiplicativa al término principal de grado k es estrictamente creciente con la altura. Así $0<Y<1/(1+\sqrt b)$.

La ecuación (3) dividida por d define la misma rama $Y(t)$ analítica con $Y(0)=0$ y $|Y(t)|\le1/4$ en $|t|\le1/4$. En efecto, en $|Y|=1/4$ la cola del logaritmo dividido por d tras el término $-Y$ cuesta a lo sumo $1/24$. En cada término de la otra suma se tiene
$$
 \left|\frac{1-b^i(1-dY)^{-2i}}d\right|
 \le i+(16/9)^i
$$
por la serie binomial, usando $0<d<1$ después de retirar el término constante. La suma aporta a lo sumo $(1/3+4/5)/6$, por lo que ambas cantidades suman menos de $1/4$. Por Rouché hay exactamente una raíz y es simple. La unicidad y el teorema de la función implícita dan la rama indicada. Para t real del rango (1) la raíz es real y coincide con la requerida, por monotonía estricta del lado izquierdo en Y desde $-1/4$ hasta $1/(1+\sqrt b)$, donde la serie sigue convergiendo.

Poner $a_j=Y^{(j)}(t)/j!$. En $0\le t\le2^{-40} k^{-8}<2^{-62}$ la fórmula de Cauchy con radio $1/8$ da $|a_j|\le8^j/4$. Escribir $A,B,C,D$ para $a_1,a_2,a_3,a_4$ en cero. Se tiene $A=(1-h)/6$, $|B|<1$ por (3) y $a_1>0$ en este intervalo por $|a_1'|=2|a_2|\le32$. En particular Y puede usarse como parámetro.

## 3. Por qué no caben cinco puntos en un hiperplano

Al dividir la ecuación por $x^2$ y cambiar de v a Y, queda una relación entre $1,Y,Y^2,t$. Una cuadrática no nula en Y tiene a lo sumo dos raíces. Si aparece t, cinco soluciones implicarían por tres aplicaciones del teorema de Rolle que la derivada tercera de la función inversa $t(Y)$ se anula en al menos dos puntos distintos. Por derivación implícita esa derivada es $-6K/a_1^5$, donde
$$
 \begin{split}
       K &= a_1 a_3-2a_2^2,\\
       K' &=4a_1a_4-10a_2a_3,\\
       K''&=20a_1a_5-32a_2a_4-30a_3^2.
 \end{split}
$$
Las dos últimas derivadas son respecto de t. Habría dos ceros de K y al menos uno de $K'$. Por las cotas de Cauchy, $|K'|<2^{15}$ y $|K''|<2^{21}$. Por tanto
$$
 |AC-2B^2|<2^{-47},\qquad
 |A^2 D-5B^3|=\left|\frac{A K'(0)+10B K(0)}{4}\right|<2^{-42}.   \tag{4}
$$

Mostramos la incompatibilidad algebraica. Tomar
$$
 \begin{split}
 u &=17-713h,\qquad w=63-567h,\qquad r=46+146h,\\
 F &=-u(1+b^2)+r b,\qquad L=128543h^2+2510h-13,\\
 G &=(121807h^2-13118h+175)b^3+(105449h^2-20914h+137)b^2\\
   &\quad+(91841h^2-5794h-1375)b+138919h^2-30638h+583 .
 \end{split}
$$
Por desarrollo a grado cuatro de (3),
$$
 AC-2B^2=\frac{(h-1)^2(4h-1)}{170100}F,\qquad
 A^2D-5B^3=\frac{(h-1)^3(4h-1)}{24494400}G .
$$
Para reproducir la cuenta basta usar
$$
 M_2=(1-h)(3-7h)/15,\quad M_3=(1-h)(3-18h+31h^2)/21,\quad
 M_4=(1-h)(5-55h+239h^2-381h^3)/45,
$$
que siguen sumando potencias en la definición. Las recurrencias para A a D están en [P677Jet](../../lean/Erdos/P677Jet.lean). Las dos desigualdades (4) dan $|F|<10^{-7}$ y $|G|<10^{-5}$, pues $h\le1/49$.

Hay una identidad de eliminación
$$
 u^2G-QF=36(9h-1)L(w b-u),                                    \tag{5}
$$
con
$$
 Q=(86848391h^3-11423853h^2+347781h-2975)b+
    57401315h^3-20392209h^2+1031097h-10379.
$$
En particular $|Q|\le10^5$ por suma de términos con $h<1/40$. El lado izquierdo tiene módulo menor que $1/10$. El entero k es a lo sumo 15 o al menos 16, por lo que $|L|\ge1/2$ sustituyendo $h=1/225$ o $1/256$ y usando monotonía. Además $u\ge2$, $0<w\le63$, $r<50$ y $w-r=u$. De ahí
$$
                 r(w b-u)=wF+u^2+w u b^2>3.9.
$$
El lado derecho de (5) tiene módulo mayor que $36(4/5)(1/2)(7/100)>1/10$. Contradicción. Esto prueba la cota de cuatro.

## 4. Consecuencia aritmética

En cinco puntos como en (2) hay cuatro con determinante no nulo en las coordenadas de §1. Llamar $X_1<X_2<X_3<X_4$ a sus alturas, $t_i=k^2/X_i^2$. El determinante es un entero y su valor absoluto es
$$
       \left(\prod X_i^2\right)\frac{\lambda^3d^3}{k^2}
                |\det(1,Y,Y^2,t)|
$$
con las funciones evaluadas por filas. En la columna de Y restar $At+(B/A^2)Y^2$. Las cotas de §2 dan
$$
 |Y|\le2t,\quad |Y-At|\le16t^2,\quad |Y-At-Bt^2|\le128t^3.
$$
Así $|Y^2-A^2t^2|\le48t^3$ y $|B/A^2|\le40$, por lo que la columna modificada tiene tamaño a lo sumo $2048t^3$. El otro término cuadrático está acotado por $4t^2$. Por el orden de los t, cada producto del determinante modificado tiene módulo a lo sumo $8192 t_1^3 t_2^2 t_3$. Por tanto
$$
    1\le 2^{24}k^{10}\frac{X_4^2}{X_1^4 X_2^2}.
$$
Esto da (2).

## 5. Recuento y alcance de la comparación

El [§8 de Cheung y Perplexity Computer](https://github.com/Ethan-prog-netizen/erdos-677-partial-results-2026-12/blob/d99f88b116363d7368f333fd7855248c8886ad88/ep677/Erdos_677_Partial_Results.tex#L2103-L2203) coloca los puntos de (1) que correspondan a una coincidencia con cociente fijo en a lo sumo
$$
           T_k=10^9\,2^8\,4^{14}\,125\log(60 k)\log(5\log(12k))
$$
hiperplanos. Se usa exactamente ese paso. Para explicitarlo, el cociente reducido es $b_0/a_0$ con numerador y denominador a lo sumo $4^k$, y $\lambda=(b_0/a_0)^{1/k}$. Las cuatro formas sobre las coordenadas de §1 son
$$
    (y-\lambda x)^2,\quad y^2-\lambda^2 x^2+
          \tfrac{k^2-1}{3}(\lambda^2-1),\quad 1,\quad x^2 .
$$
El determinante tiene módulo $2\lambda>1$. Son de grado de campo a lo sumo k y altura inhomogénea a lo sumo $100 k^2$, dado que la altura de $\lambda$ es a lo sumo cuatro. Por (62)–(63) del mismo §8, las dos primeras formas tienen tamaño a lo sumo $320k^4/y^2$. Para el vector primitivo de altura $\mathcal H=y^2$, al normalizar por la altura los exponentes admisibles son $-8/5,-8/5,-1,0$, pues $320k^4\le\mathcal H^{2/5}$. Ahora se aplica [Evertse y Ferretti, teorema 3.1 y (3.10)](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf#page=12) sobre los racionales con la plaza real, $n=R=4$, $\varepsilon=1/5$, $D=k$, $H^*=100k^2$. La altura supera tanto $4^{20}$ como $H^*$.

El §3 da ahora la cota $4T_k$. Para k suficientemente grande, el teorema A citado excluye $m\le k^6$. Entonces $x>y/4>k^6/2$ supera el umbral en (1). Esto prueba la consecuencia asintótica. Para k menor se puede conservar el sumando anterior de los puntos pequeños en el teorema H sin cambio. El número de cocientes posibles crece con k. Nada de esto acota la altura de la última solución.

Se revisaron también [Julsgaard §10.4](https://aixiv.online/pdf/2612.03214#page=24), la [reducción por curvas plegadas](https://isitsolved.com/journal/d5c8aaec1b21) y búsquedas por *fixed length*, *number of collisions*, *subspace theorem*, *conic*, *approximation* y *real branch*. No encontré un recuento por cociente de este orden para el 677 en ellos. No se afirma novedad del principio de usar determinantes para separar alturas.

El archivo Lean verifica las identidades algebraicas del §3 a partir de las fórmulas para los cuatro coeficientes. También prueba $|Q|\le10^5$ y la incompatibilidad de (4) para $0\le b\le1$, $0\le h\le1/49$ y $h\le1/256$ o $h\ge1/225$. Se mantienen fuera de Lean la deducción por análisis, la estimación del determinante y las citas externas. [Comprobación racional](../../experiments/677/conicas.py) y [salida](../../experiments/677/conicas.txt).

[Revisión de las cotas](../review-677-limites.md) · [Revisión de la rama y el determinante](../review-677-rama.md).
