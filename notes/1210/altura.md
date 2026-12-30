# 1210 · Ceros excepcionales y altura de las clases

30 diciembre UTC. [Antecedentes](frontera.md). La cota de Erdős para n arbitrario no queda resuelta. Se distingue el modelo de clases prescritas del problema original mediante una restricción de altura.

## 1. Un obstáculo a la versión sin altura

Como en [varianza](varianza.md), $M_Y(h)$ es el máximo de $\sum_{d\in S}1/d$ entre conjuntos de distancias enteras $1\le d\le Y$ con a lo sumo un miembro en $h_p\bmod p$ por cada primo p. Si se probara
$$
                   M_Y(h)\le\log\log Y+O(1)
$$
uniformemente en las listas h y $Y\ge3$, todo cero real $\beta$ de un carácter cuadrático primitivo de conductor $q\ge3$ satisfaría
$$
                      1-\beta\gg 1/\log^2 q.                       \tag{1}
$$
Este paso adapta la construcción de [Granville, lema 1 (7)](https://dms.umontreal.ca/~andrew/PDF/SievingSiegel.pdf#page=9). El uso de una misma lista a lo largo de escalas permite comparar pesos recíprocos.

Sea $\delta=1-\beta$ y sea A suficientemente grande para el lema citado. Se puede suponer $X=\exp(1/\delta)>q^{2A}$, pues en otro caso (1) es inmediata. Fijar $0<a<q$ con $\chi(a)=-1$. Para $q^A\le t\le X$ se tiene
$$
                    \phi(q)\pi(t;q,a)=2\pi(t)+O(\delta t).
$$
Por sumación parcial, usando $\delta\log X=1$ y Mertens,
$$
       \phi(q)\sum_{\substack{q^A<r\le X\\r\text{ primo}\\ r\equiv a\bmod q}}\frac1r
       =2\log\log X-2\log\log q+O(1).                              \tag{2}
$$
Tomar $d=(r-a)/q$ y $Y=X$. Para $p\nmid q$ poner $h_p=-a/q\bmod p$. Si $d\equiv h_p$, necesariamente $r=p$, de modo que no hay conflicto. Para los primos que dividen q elegir clases uniformes independientes y borrar todas las d que coincidan con ellas. La proporción esperada retenida es $\phi(q)/q$ para cada d. Como $1/d\ge q/r$, hay una elección con peso al menos el lado izquierdo de (2). La supuesta cota uniforme daría $\log\log X\le 2\log\log q+O(1)$, que es (1).

Esta implicación no se atribuye al enunciado original. Para fijar todas las clases de esta construcción hasta Y habría que tener $p\mid qn+a$ para todos los $p\le Y$ ajenos a q. Así $\log(qn+a)\ge (1+o(1))Y-\log q$ por el teorema del número primo.

## 2. Pérdida de masa en cualquier realización corta

Sea S un conjunto de distancias $1\le d<n$ tal que los $n-d$ sean coprimos dos a dos. Para una forma entera primitiva $qd+a$ con $q>0$, suponer $t=qn+a\ne0$. Sea $R=q|t|$. Para $D\ge3$ y $\eta$ fija positiva, el número de $d\in S\cap[D,2D)$ con $qd+a$ coprimo con todos los primos hasta $D^\eta$, o bien primo, es a lo sumo
$$
     \ll_\eta \frac D{\log^2 D}\prod_{\substack{p\mid R\\ p\le D}}(1-1/p)^{-1}.        \tag{3}
$$

Con $z=D^{\min(1/10,\eta)}$ descartar a lo sumo un d por cada primo menor que z para imponer $d\not\equiv n\bmod p$, y a lo sumo z casos con $qd+a$ primo menor que z. Omitir el dos de la criba. Para $3\le p<z$ añadir la clase $-a/q\bmod p$ si $p\nmid R$. Usar el [lema fundamental, corolario 19](https://terrytao.wordpress.com/2015/01/21/254a-notes-4-some-sieve-theory/), con nivel $\sqrt D$, dimensión a lo sumo dos y resto por módulo libre de cuadrados r a lo sumo $2^{\omega(r)}$ por el número de clases. La suma de restos es $O(\sqrt D\log D)$ por la cota media de divisores. Para las hipótesis de producto y la cota final usar $1-2/p\le(1-1/p)^2$, así como $(1-1/p)^2/(1-2/p)=1+O(1/p^2)$ y Mertens.

Si $q,|a|\le n^C$ para C fijo, el producto de (3) es $O_C(\log\log n)$, separando primos en $\log R$ y acotando los grandes por su número, con R acotado tratado aparte. Para cualquier $T\ge3$, la parte de peso armónico de estos d desde T es $O_{C,\eta}(\log\log n/\log T)$ al sumar intervalos diádicos. En particular la familia de primos de §1, incluso eligiendo sólo un subconjunto arbitrario, aporta $O(1)$ desde $\log n$ cuando la altura es polinómica en n.

## 3. Ley exacta en familias fijas

Sea $\mathcal F$ cualquier familia finita no vacía de formas enteras primitivas distintas $q_i d+a_i$, con $q_i>0$. Restringir la maximización en n a distancias d tales que **alguna** de las formas sea prima, y llamar $M_{\mathcal F}(n)$ al resultado. Entonces
$$
       \max_{N<n\le 2N} M_{\mathcal F}(n)=
                     \log\log\log N+O_{\mathcal F}(1).              \tag{4}
$$
El coeficiente uno es común a la familia entera.

Para la cota superior tomar $R_i=q_i|q_i n+a_i|$ y n grande. El máximo común divisor de $R_i,R_j$ para $i\ne j$ divide
$q_i q_j |q_i a_j-q_j a_i|$, constante no nula. Por Mertens, si
$$
                 H_i(D)=\prod_{p\le D,\, p\mid R_i}(1-1/p)^{-1},
$$
se tiene $H_i(D)H_j(D)\ll_{\mathcal F}\log D$. En cada intervalo diádico $[D,2D)$, salvo para una sola forma, $H_i(D)\ll_{\mathcal F}\sqrt{\log D}$. Su suma armónica en ese intervalo es pues $O_{\mathcal F}((\log D)^{-3/2})$ por (3), sumable al recorrer todos los intervalos.

Para la forma que queda, con coeficientes q y a, imponer para cada $p\mid q$ que $d\not\equiv n\bmod p$, perdiendo a lo sumo un miembro por primo. Con $m=\operatorname{rad}(q)$ se permiten $\phi(m)$ clases $u\bmod m$. Los primos $qd+a$ en esas clases están en progresiones $qu+a\bmod qm$ coprimas con el módulo por primitividad. Por el teorema de los números primos en progresiones de módulo fijo con resto $O_{\mathcal F}(D/\log^2 D)$, el recuento total en ese intervalo antes de las demás restricciones es
$$
     \frac{\phi(m)qD}{\phi(qm)\log D}
           +O_{\mathcal F}(D/\log^2 D)
         =\frac D{\log D}+O_{\mathcal F}(D/\log^2 D).
$$
Se usa $\phi(qm)=m\phi(q)=q\phi(m)$. La misma estimación, con la longitud del prefijo en lugar de D en el término principal, vale en cualquier prefijo del intervalo. Por sumación parcial la contribución está acotada por $(\log2)/\log D+O_{\mathcal F}(1/\log^2 D)$, uniforme aunque la forma elegida cambie. Hasta $\log n$ esto suma $\log\log\log n+O_{\mathcal F}(1)$. Desde $\log n$ basta §2 para todas las formas.

Para la cota inferior fijar una sola de las formas y $T=\lfloor(\log N)/3\rfloor$. Elegir $N<n\le2N$ con $n\equiv -a/q\bmod p$ si $p\le T$ y $p\nmid q$, y $n\equiv0\bmod p$ si $p\le T$ y $p\mid q$. Existe por el teorema chino y el teorema del número primo, pues el producto de los primos usados es menor que N. Tomar todas las $d\le T$ con $qd+a$ primo y $(d,q)=1$. Un primo común a dos $n-d$ dividiría la diferencia de las d y sería por tanto menor que T. Si divide q queda descartado por la elección de las clases, y en otro caso dividiría dos primos distintos de la forma $qd+a$, imposible. La suma armónica de esas d es $\log\log T+O_{\mathcal F}(1)$ por el mismo cómputo de progresiones. Se obtiene (4).

Para el 1210 original el caso crucial de $n-d$ primo no está entre estas formas. Al usarlo en §2 el determinante t se anularía y se perdería la segunda clase de criba.
