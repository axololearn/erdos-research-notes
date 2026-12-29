# Separar los coeficientes con divisor intermedio

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 711](fuentes.md), con [lectura adversarial independiente de otra IA](../review-711-3.md), sin revisión humana ni formalización. Se mejora [la estimación de clases ricas](colas.md) en el umbral de la raíz de L. No se demuestra que la longitud admitida por un fallo de Hall baje de la raíz cúbica del número de pasos.

## Resultado

Sea n grande. Sean D un conjunto de M primos de $(n/2,n]$, $M\ge n^{9/10}$, y $n^{3/10}\le L\le n^{9/25}$ entero. Para cada $q\in D$ elegir una progresión
$$
               S_q=\{a_q+i q:0\le i<L\}
$$
en un intervalo común de diámetro a lo sumo $nL$. Suponer que la unión U tiene a lo sumo M elementos. Definir $D(x)=\#\{q:x\in S_q\}$ y tomar $A=\{x\in U:D(x)\ge L/100\}$. Cualquier subconjunto de A admite la misma cota superior. Para $m_q(c)=|\{x\in A:x\equiv c\bmod q\}|$ definir
$$
 E_R=\sum_{q\in D}\sum_{c:\ m_q(c)\ge R}m_q(c)^2.
$$

**Proposición.** Uniformemente para $100\le R\le\sqrt L$ y $2\le G\le n^{1/200}$ se tiene
$$
  E_R\ \ll\ M^2\left(\frac{\log(2G)}{\log n}+\frac{L}{G R^2}\right).          \tag{1}
$$
La constante es absoluta. En particular, tomando $G=(\log n)^{2b+1}$ y $R=\sqrt L/(\log n)^b$ se obtiene $E_R\ll_b M^2\log\log n/\log n$ para cada b fijo no negativo.

**Corolario.** Para cada $\xi>0$, si además $L^3\ge \xi M$ existe $\delta=\delta(\xi)>0$ tal que hay
$$
                       \gg M L^{5/2} n^\delta                        \tag{2}
$$
pares distintos $(p,w)$ de extremos de los caminos de [la primera nota](colas.md), para n suficientemente grande en función de $\xi$. Los caminos usan $u\in A\cap S_p\cap S_q$ y $w\in A\cap S_q$, con $p\ne q,\ u\ne w$, y se exige $(u+w)/2\in A\cap S_q$. En este régimen el corolario ahorra una potencia respecto a la estimación anterior, que daba $\gg\sqrt{M}L^4/\sqrt{\log(2L)}$.

La selección por índices procede del apartado 2.2 de [Cinna Davis](https://itsdavis.com/solved-conjectures/results/modular-linear-hashing/proof/). Aquí se usan a la vez las etiquetas de las parejas de índices, el intervalo corto que contiene los pasos y una criba grande para coeficientes de caracteres. Damos las estimaciones analíticas necesarias con prueba.

## Una cota uniforme para caracteres de casi todos los pasos

Escribir $W=n^{1/100}$. Hay a lo sumo $n^{1/2}$ primos excepcionales en $(n/2,n]$ de modo que para todos los demás primos p del intervalo, todo carácter multiplicativo no principal $\chi$ de $\mathbb F_p^\times$, toda potencia de dos T con $n^{3/20}\le T\le n^{2/5}$ y toda clase a módulo cualquier entero $1\le g\le W$ se tiene
$$
 \left|\sum_{1\le j\le T,\ j\equiv a\bmod g}\chi(j)\right|
                 \le n^{-1/100}T/g.                              \tag{3}
$$

Para verlo, para un polinomio trigonométrico $F(t)=\sum_{r=1}^X b_r e^{2\pi i rt}$ la suma de $|F|^2$ sobre todas las fracciones $a/p$, $p\in(n/2,n]$ primo y $1\le a<p$, está acotada por
$$
             (n^2+4\pi X)\sum_{r=1}^X |b_r|^2 .
$$
En efecto, las fracciones son distintas y distan al menos $1/n^2$ en la circunferencia. Promediar $|F|^2$ en intervalos disjuntos de longitud $1/n^2$ centrados en ellas, sumando el error integral de $2|F F'|$. Aplicar Cauchy y Parseval. Por ortogonalidad de caracteres, para p fijo
$$
 \sum_{\chi\bmod p}\left|\sum_{1\le a<p}\overline{\chi(a)}F(a/p)\right|^2
                  =(p-1)\sum_{1\le a<p}|F(a/p)|^2 .
$$
Para cada carácter no principal la suma interior es la suma de Gauss de $\bar\chi$ por $\sum_{r=1}^X b_r\chi(r)$, extendiendo $\chi$ por cero en múltiplos de p. El cuadrado del módulo de la suma de Gauss es p, como se ve al agrupar los dos índices multiplicativos por su cociente t. La suma interior de exponenciales vale $p-1$ si $t=1$ y $-1$ en otro caso. En consecuencia
$$
 \sum_p\sum_{\chi\ne1}\left|\sum_{r=1}^X b_r\chi(r)\right|^2
       \le (n^2+4\pi X)\sum_{r=1}^X |b_r|^2.
$$

Tomar $X=T^{14}$ y $b_r$ igual al número de maneras de obtener r como producto ordenado de 14 enteros de la clase indicada en (3), entre 1 y T. Entonces $\sum b_r\le (2T/g)^{14}$ y $\max b_r\le n^{o(1)}$ por la cota de divisores, pues $X\le n^{28/5}$ y basta elegir los primeros 13 entre los divisores de r. Como $T^{14}\ge n^{21/10}$, el momento de orden 28 de la suma de (3) es a lo sumo
$$
              n^{o(1)}T^{14}(T/g)^{14}.
$$
El número de pares p y carácter que fallan (3) para esos T,g,a es por tanto a lo sumo $n^{28/100+o(1)}g^{14}\le n^{42/100+o(1)}$. Sumar sobre $O(W^2\log n)$ elecciones completa la prueba. Para $1\le |j|\le T$ la misma cota se usa con factor 2 por los dos signos.

Quitar estos primos sólo a efectos de contar el grado de un punto en el papel de ancla. Sea $A_0$ el subconjunto de A que conserva al menos $L/200$ incidencias con primos no excepcionales. Entonces $|A\setminus A_0|\le200 n^{1/2}$ por el número de incidencias quitadas. Para cualquier $B\subseteq A$ la energía sin umbral de B es a lo sumo $2M|B|$ por [la cuenta (4)](colas.md), ya que una diferencia no nula de puntos es divisible por a lo sumo un paso. En cada clase de tamaño al menos R, una de las partes $A_0,A\setminus A_0$ contiene al menos la mitad de sus puntos. Basta por tanto estimar las clases de $A_0$ de tamaño al menos $R/2$, pagando un factor cuatro y un error $O(M n^{1/2})$ en $E_R$.

## Las etiquetas conservan a la vez la razón y la divisibilidad

Sea T la menor potencia de dos no inferior a $32L/R$. Satisface el rango de (3) para n grande. En cada clase módulo q con $m\ge R/2$ puntos de $A_0$ escribir éstos como $z_0+i q$ con $z_0$ mínimo y $0\le i\le2L$. Para cada **entero** t de $[R/16,R/8]$ agrupar los índices por su clase módulo t. Como $m\ge4t$, hay al menos $m^2/(4t)$ parejas de puntos $x<y$ con índices en un mismo grupo de tamaño al menos tres. Esto se obtiene por Cauchy como en [la primera nota](colas.md), dividiendo por dos para ordenar los extremos. Elegir un tercer punto z en ese grupo para cada una de las parejas y cada t. Registrar
$$
     h=\frac{y-x}{t q},\qquad j=\frac{z-x}{t q},\qquad
     h z=(h-j)x+j y.                                               \tag{4}
$$
Se tiene $1\le h\le T$ y $1\le |j|,|j-h|\le T$. La pareja x,y determina q por divisibilidad y el valor de h determina t. Así, cada registro $(x,y,z,h,j)$ se usa una sola vez, y la misma propiedad vale al omitir z,j porque se eligió sólo un z. La cantidad de registros es $\gg\sum m^2$ sobre las clases tratadas. No es necesario descontar la multiplicidad de las etiquetas t.

## Cuando h no tiene divisor entre G y W

Hay $O(T\log(2G)/\log n)$ enteros positivos $h\le T$ sin divisor en $[G,W]$. En efecto, el producto d de sus factores primos menores que G, con multiplicidad, cumple $d<G$. Si alcanzara G, en el primer cruce se obtendría un divisor menor que $G^2\le W$. Los demás factores primos superan W. Para $1\le X\le T$ hay $O(1+X/\log n)$ enteros hasta X con todos sus factores primos mayores que W. Aparte de 1, cada uno es producto de a lo sumo 40 primos. Fijar todos menos el último aplica al último la cota usual $\pi(Y)\ll Y/\log Y$ con $Y\ge W$. La suma de recíprocos de los primos entre W y T es $O(1)$ por la misma cota y sumación parcial. Sumando con $X=T/d$ para $d<G$ se obtiene lo pedido, incluido el error $O(G)$ porque $T\ge n^{3/20}$.

Fijados x,t,h, los y posibles están en $x+th\mathbb Z$ con $nth/2<y-x\le nth$. Cada progresión $S_p$ contiene a lo sumo uno de esos y. En efecto, $th\le 8L<p$, y dos de ellos en $S_p$ tendrían diferencia no nula divisible por $thp>nth/2$. Cada y pertenece al menos a $L/100$ progresiones. Quedan como máximo $100M/L$ opciones de y por x,t,h. Usando $|A_0|\le M$, los registros de esta parte suman a lo sumo
$$
          O\left(\frac{M^2}{L}\,R T\frac{\log(2G)}{\log n}\right)
                =O\left(M^2\frac{\log(2G)}{\log n}\right).           \tag{5}
$$

## Cuando hay divisor intermedio

Sumar sobre los enteros $G\le g\le W$ que dividen h. Se permite la sobrecuenta. Para cada registro, (4) implica
$$
 x\equiv y\bmod g,\qquad j\equiv k\bmod g,\qquad
 j(y-a_p)\equiv k(x-a_p)\bmod p,\qquad k=j-h,
$$
siempre que $z\in S_p$. Se tienen al menos $L/200$ elecciones no excepcionales de p. Para p,g fijos contaremos sólo las condiciones mostradas sobre $x,y,j,k$, con $1\le |j|,|k|\le T$. Ello basta porque $h=j-k$ y para $h\ne0$ la igualdad entera (4) determina z.

Para cada clase b módulo g y cada $v\in\mathbb F_p$ escribir
$$
 B_b(v)=|\{y\in A_0:y\equiv b\bmod g,\ y-a_p\equiv v\bmod p\}|.
$$
Los casos de residuo cero para $y-a_p$ exigen también residuo cero para $x-a_p$. Para cada p contribuyen $O((T^2/g)L^2)$ ya que la clase $a_p\bmod p$ contiene a lo sumo $2L+1$ enteros de la ventana y los pares de coeficientes admitidos son $O(T^2/g)$.

La contribución de los residuos no nulos para p,g es exactamente
$$
 \frac1{p-1}\sum_{\chi\bmod p}
 \left(\sum_{b\bmod g}\left|\sum_{v\ne0} B_b(v)\chi(v)\right|^2\right)
 \left(\sum_{a\bmod g}\left|
      \sum_{1\le|j|\le T,\ j\equiv a\bmod g}\chi(j)\right|^2\right) .     \tag{6}
$$
Es la identidad de ortogonalidad para la igualdad de dos productos en $\mathbb F_p^\times$.

Para el carácter principal el primer paréntesis es $O(M^2/g)$ porque en cada clase b hay $O(M/g)$ puntos de $A_0$. Esto último se sigue contando las a lo sumo $M(L/g+1)$ incidencias con esa clase en todas las progresiones y dividiendo por $L/100$. El segundo paréntesis es $O(T^2/g)$. Sumando sobre p resulta $O(M^2 T^2/g^2)$ ya que $M\le n$.

Para los demás caracteres el segundo paréntesis está acotado por $4 n^{-2/100}T^2/g$ por (3). Por Parseval, al sumar el primero sobre todos los caracteres y dividir por $p-1$ se obtiene $\sum_{b,v\ne0} B_b(v)^2$. La suma de estas últimas cantidades sobre p es a lo sumo $2M^2$ porque dividir las clases módulo p en subclases no aumenta la suma de cuadrados.

En total, tras sumar en g, agregar los residuos cero y dividir por $L/200$, el número de registros de esta parte es
$$
 \ll \frac{M^2T^2}{L}
   \left(\frac1G+
     \left(n^{-2/100}+\frac{L^2}{M}\right)\log n\right)
 \ll \frac{M^2 L}{G R^2},                                           \tag{7}
$$
usando $L^2/M\le n^{-9/50}$ y $G\le n^{1/200}$. Junto con (5), y absorbiendo el coste de $A\setminus A_0$, queda probado (1).

## Deducción para los caminos

Tomar $R=\sqrt L n^{-\delta}$, $G=n^{3\delta}$, con $0<\delta<1/600$. El lado derecho de (1) es a lo sumo $C M^2(4\delta+n^{-\delta})$ para n grande, con C absoluto. Como en [la primera nota](colas.md), existen al menos $ML^3/800$ caminos y los que usan una clase de su punto medio módulo p de tamaño al menos R son a lo sumo $2E_R$. Elegir $\delta$ suficientemente pequeño en función de $\xi$ y después n grande deja al menos $ML^3/1600$ caminos, ya que $ML^3\ge \xi M^2$. Cada par de extremos admite menos de R de los restantes. Esto demuestra (2).

El argumento todavía permite que las clases de tamaño menor que $\sqrt L n^{-\delta}$ concentren todas las coincidencias relevantes. La primera parte de (1) también impide tomar $\delta$ fijo mediante este razonamiento si $L^3/M$ tiende a cero. No hay un ahorro de potencia para la longitud de las progresiones en el resultado actual.
