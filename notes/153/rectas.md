# Por qué dos rectas proyectivas no caben en la misma ventana

29 de diciembre de 2026 UTC. Ensayo de construcción para [Erdős 153](https://erdosproblemaday.com/problem/153). Se buscaba concentrar en los extremos varias fibras de q+1 marcas cada una sin repetir diferencias. Para la familia siguiente se impide esa concentración incluso después de borrar una pequeña proporción fija dentro de cada fibra. Las fibras se basan en los espacios de Sidon de [Roth, Raviv y Tamo, construcciones 15 y 37 y teorema 39](https://ronny.cswp.cs.technion.ac.il/wp-content/uploads/sites/54/2017/11/sidon.pdf#page=6), con parámetros aquí restringidos a una familia concreta. El resultado parcial sobre el empaquetamiento entero de sus cortes no tiene verificación humana ni formal. No se afirma prioridad.

## Modelo y conclusión

Sea $q$ una potencia impar de primo, $F=\mathbb F_q$, $E=\mathbb F_{q^2}$ y $K=\mathbb F_{q^4}$. Elegir un no cuadrado $\delta\in E^*$ y $\gamma\in K$ con $\gamma^2=\delta$. El grupo cíclico $G=K^*/F^*$ tiene orden
$$
 L=q^3+q^2+q+1.
$$
Escribir $[w]$ para la clase de w. Para cada $a\in F^*$ tomar la recta proyectiva
$$
 U_a=\{[z+\gamma a z^q]:z\in E^*\}.
$$
Tiene $q+1$ puntos, pues la aplicación de z es F-lineal e inyectiva antes de pasar a clases. Las rectas de dos parámetros distintos son disjuntas, como se ve comparando los coeficientes de 1 y $\gamma$.

Fijar cualquier isomorfismo de G a $\mathbb Z/L\mathbb Z$ y, si se desea, añadir a todas las imágenes la misma traslación modular. Dado un conjunto de m parámetros distintos, $1\le m\le q-1$, borrar a lo sumo $q/32$ puntos en cada recta. Para **cada** parámetro elegir un intervalo arbitrario de L enteros consecutivos y tomar dentro de él el representante de cada residuo restante de esa recta. Llamar A a la unión, sin otras marcas. Sean $b_a$ los inicios enteros de esos intervalos.

**Afirmación.** Para q suficientemente grande, si A es Sidon de enteros, los inicios de dos intervalos distintos distan más de $2^{-22}L$. Además, si Q es la suma de cuadrados de los huecos consecutivos de $A+A$ dividida por el número de sumas, entonces
$$
 Q(A)\gg (q/m)^2(1+\log m)\gg\log q.
$$
Las constantes son absolutas. El paso determinante es que dos rectas casi completas en la misma ventana originan al menos tres representaciones de un mismo residuo de diferencia. En una ventana de L enteros sólo hay dos posibles levantamientos enteros de ese residuo no nulo. No se exige unicidad modular de diferencias a A.

## Cocientes entre rectas

Escribir $N(w)=w^{q+1}$ y $\operatorname{Tr}(w)=w+w^q$ para la norma y traza de E a F. El elemento $n_0=N(\delta)$ es un no cuadrado en F, ya que $n_0^{(q-1)/2}=\delta^{(q^2-1)/2}=-1$. Definir
$$
 D_{ab}=\{u/v:u\in U_a,\ v\in U_b\}\subseteq G.
$$
Para $x,y\in E$ no ambos nulos, la pertenencia de $[x+\gamma y]$ a $D_{ab}$ equivale a
$$
 N(y-\delta^q ab y^q)=N(a x^q-bx). \tag{1}
$$
En efecto, al multiplicar $x+\gamma y$ por $z+\gamma b z^q$, la condición de que el resultado esté en la recta a es
$$
 (y-\delta^q ab y^q)z=(a x^q-bx)z^q.
$$
La igualdad de normas permite resolver en $z\ne0$ porque las potencias $z^{q-1}$ recorren exactamente el núcleo de N. El caso de dos coeficientes cero es inmediato. Al desarrollar (1) queda
$$
 \operatorname{Tr}(x^2)-\operatorname{Tr}(\delta y^2)
 = (a/b+b/a)N(x)-\big(1/(ab)+n_0ab\big)N(y). \tag{2}
$$
En particular $D_{ab}=D_{ba}$ y este conjunto es estable por inversión.

Si $b=-a$, tomar $\theta\in E^*$ con $\theta^q=-\theta$. Entonces $U_b=[\theta]U_a$ y el cociente $[\theta]$ tiene $q+1$ representaciones cruzadas. En lo que sigue suponemos $a\ne b$ y $a\ne-b$. Al restar la ecuación (2) de $D_{aa}$ de la de $D_{ab}$, la intersección queda dada por (1) para $a,a$ y
$$
 N(x)=uN(y),\qquad
 u=\frac{1/(ab)+n_0ab-1/a^2-n_0a^2}{a/b+b/a-2}.
$$
El denominador no se anula porque $a\ne b$. El numerador sólo se anula si $n_0a^3b=1$. En ese caso se intercambian a y b, pues tener también $n_0b^3a=1$ implicaría $a^2=b^2$. En adelante $u\ne0$.

## Una curva de género uno

Fijar $\theta$ como antes y $\nu=\theta^2$, no cuadrado en F. Escribir $x=r+s\theta$ con $r,s\in F$. Poner $z=y-a^2\delta^q y^q$. Este cambio de y es F-lineal invertible porque $1-a^4 n_0\ne0$. Las ecuaciones de la intersección son
$$
 N(z)=-4\nu a^2 s^2,\qquad r^2=\nu s^2+u N(y). \tag{3}
$$
Para un punto racional proyectivo se tiene $s\ne0$. En caso contrario $N(z)=0$ obligaría a $z=y=0$ y después $r=0$. Se puede pues normalizar $s=1$.

En la cónica $N(z)=c$ con $c=-4\nu a^2$, los puntos del infinito no son racionales sobre F, ya que la norma es anisótropa. Tras pasar al cierre algebraico las dos coordenadas conjugadas de z se escriben $Z,c/Z$. Esto es el cambio de coordenadas que descompone la forma norma en producto de dos formas lineales. Invirtiendo el cambio de y,
$$
 y=\frac{z+a^2\delta^q z^q}{1-a^4 n_0}
$$
sobre E. Por tanto, sobre la cónica geométrica,
$$
 N(y)=A_0Z^2+B_0Z^{-2}+C_0,
$$
donde, con $h=1-a^4n_0$,
$$
 A_0=a^2\delta/h^2,\qquad B_0=a^2\delta^q c^2/h^2,
 \qquad C_0=(1+a^4n_0)c/h^2.
$$
El producto $A_0B_0$ es un no cuadrado de F. La función $\nu+uN(y)$ tiene cuatro ceros simples sobre el cierre y dos polos dobles. En efecto, tras multiplicar por $Z^2$ queda una cuadrática en $Z^2$ de término independiente no nulo, con discriminante $(\nu+uC_0)^2-4u^2 A_0B_0$ no nulo. La característica es impar.

La curva lisa proyectiva que corresponde a añadir la raíz cuadrada de esa función a la cónica es geométricamente conexa, pues la función tiene ceros simples. Es de género uno por Riemann–Hurwitz, al ramificarse la cubierta doble en cuatro puntos. Sobre la parte afín de la cónica la ecuación de la raíz es lisa, también en los ceros simples. Como no hay puntos racionales sobre los dos puntos geométricos del infinito, la [cota de Hasse–Weil para curvas](https://wis.kuleuven.be/english/events/archive/acagm2011/course-material-data/a2-slides1.pdf) da
$$
 |D_{aa}\cap D_{ab}|=q+1+E_q, \qquad |E_q|\le 2\sqrt q. \tag{4}
$$
Aquí cada solución de (3) con $s=1$ corresponde a una única clase de la intersección, y recíprocamente.

## Resistencia a borrados

Cada clase de (4) aporta tres representaciones ordenadas distintas como cociente, de tipos $aa,ab,ba$. No es la identidad porque $U_a$ y $U_b$ no se cortan. Al fijar un denominador en cualquiera de los tres tipos, los cocientes posibles están en una recta proyectiva sobre F, pues dividir por un elemento fijo es una aplicación F-lineal invertible. Toda recta proyectiva sobre F corta el conjunto de (4) en a lo sumo dos puntos. En efecto, las ecuaciones (3) son cuadráticas homogéneas en las cuatro coordenadas F de x e y. Una recta que anulara ambas idénticamente tendría un punto racional con $s=0$, lo que ya se ha excluido. Basta por tanto restringir una de las cuadráticas no idénticamente nula a la recta. La misma cota vale para un numerador fijo invirtiendo los cocientes.

Si se retiran $r_a,r_b$ puntos, se pierden a lo sumo $8r_a+4r_b$ testigos de las tres representaciones, contando dos por cada posición en cada tipo. Cuando $r_a,r_b\le q/16$, se conserva algún testigo para q grande por (4). Para $b=-a$ sobreviven al menos $q+1-r_a-r_b$ representaciones del cociente antes indicado y bastan tres. Esto prueba que ninguna ventana de L enteros contiene a la vez representantes de todas salvo $q/16$ clases de cada una de dos rectas en un conjunto de Sidon.

## Cortes distintos y huecos

En cada recta todas las sumas modulares de tres marcas, con repeticiones y sin importar el orden, son distintas. Para verlo, elegir una base de la recta vectorial y dividir por su primer elemento. Las clases quedan parametrizadas por los valores de las formas lineales $s+t\beta$ en un elemento $\beta$ de grado cuatro sobre F. En efecto si el cociente de los dos elementos de la base estuviera en E, la recta sería un múltiplo de E y sería estable por multiplicación por $\theta$. Esto contradice $[\theta]U_a=U_{-a}$ y la disjunción de ambas. Como $[K:F]=4$, el grado de $\beta$ sólo puede ser cuatro. Una igualdad de productos de tres formas salvo escala de F da una identidad de polinomios de grado a lo sumo tres. La factorización única recupera las tres clases, incluida la clase constante a través del grado.

En un arco de longitud W hay por ello a lo sumo $(18W+6)^{1/3}$ puntos de una recta. Si son t, sus sumas triples son al menos $t^3/6$ y al tomar representantes del arco sus valores enteros se ubican en un intervalo de longitud $3W$. Para $W\le2^{-22}L$ la cota es menor que $q/32$ para q grande. Si dos cortes tienen inicios a distancia a lo sumo $2^{-22}L$, al conservar sólo sus partes en la intersección se pierden a lo sumo $q/32$ puntos adicionales por recta. Esto daría la ventana prohibida.

Poner $\eta=2^{-22}$ y $D=\operatorname{diam} A$. Cada intervalo de longitud $W\ge L$ toca a lo sumo $1+(W+L)/(\eta L)$ cortes, de modo que contiene $O(W/q^2)$ marcas. Para $m\ge 4/\eta$ se tiene $D\ge (m-1)\eta L-(L-1)\gg mL$. Para m acotado se obtiene $D\gg L$ por la cota de sumas triples en una sola recta. En particular $D\gg m L$ uniformemente para todos los m, ajustando la constante absoluta.

Sea $n=|A|\asymp mq$. Cauchy sobre todos los huecos da $Q\gg D^2/n^4\gg(q/m)^2$. Tras trasladar el mínimo a cero, recortar los huecos por los intervalos $[W/2,W]$ para $W=L,2L,4L,\ldots\le D$. Cada intervalo corta a lo sumo $1+O(W^2/q^4)$ tramos de longitud positiva por el número de marcas hasta W. La suma de sus cuadrados es al menos una constante por $q^4$. Estos costes se suman ya que los interiores son disjuntos y recortar un hueco no aumenta la suma de cuadrados. Hay $\gg\log m$ intervalos para m suficientemente grande. Dividir por $n(n+1)/2$ y combinar con la cota previa prueba la afirmación, pues $(1+\log m)/m^2$ decrece para $m\ge1$.

## Verificación finita y límites

El [verificador](../../experiments/153/check_lines.py) hace las multiplicaciones directamente en las coordenadas proyectivas para $q=3,5,7,11,13,17,19,23,29,31$, con una elección de $\delta$ para cada q. Mediante `python3 -I -B experiments/153/check_lines.py` se comprobaron 2616 parejas ordenadas en el caso de género uno con 72056 testigos en total, 136 excepciones que exigen invertir el orden y 148 parejas opuestas. Comprueba también la unicidad de sumas triples y los máximos de incidencia por posición. Estos cálculos no son la prueba para todo q.

Se permite cambiar el corte entero por recta. La identificación del grupo con los residuos y la eventual traslación modular sí han de ser comunes. Los argumentos no tratan recortes arbitrarios de densidad pequeña, distintas traslaciones modulares por etiqueta o la inclusión de marcas ajenas a la familia en el cálculo final de Q.
