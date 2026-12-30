# Primos nuevos mediante dos factores y una cuenta de divisores

[Objetivo y notación de umbral](umbral.md). Tomar $0.58\le\lambda\le1$. Para todo $2\le b\le z$ salvo los excepcionales en el sentido de §2, hay al menos $y^{0.8}$ primos q como en (2) con todos los factores impares de n provistos. En particular no aparece un factor superior a Y.

## 1. Dos cajas de tamaños casi iguales

Seguimos la idea de escribir un predecesor con dos factores grandes, como en [Lichtman, §3](https://arxiv.org/abs/2211.09641). El insumo de distribución es el [teorema 1.1 de Maynard](https://arxiv.org/abs/2006.06572). Para la clase 1, si $Q_1Q_2^2,Q_1^{12}Q_2^7,Q_1^{20}Q_2^{19}$ son a lo sumo $y^{1-c},y^{4-c},y^{10-c}$ respectivamente, con $c>0$ fijo, se tiene para $x=y$ y $x=(1+\kappa^2)y$
$$
 \sum_{a\le Q_1,\,d\le Q_2}
 \left|\pi(x;ad,1)-\frac{\pi(x)}{\varphi(ad)}\right|
                      \ll_A yL^{-A}
$$
para cualquier A fijo. Podemos insertar multiplicidades acotadas por una potencia fija de $\tau(ad)$. En efecto la cota trivial del error es $O(y/\varphi(ad))$ para estos tamaños. Cauchy–Schwarz y la cota por una potencia de L para $\sum_{j\le y}\tau(j)^C/\varphi(j)$ permiten el peso. La última cota se obtiene por el producto de Euler truncado para C fijo.

Fijar
$$
 \alpha=0.4765,\quad \beta=0.2896,\quad
 \kappa=h=10^{-5},\quad f=h\exp(-10000),\quad \eta=f/8.
$$
Las constantes son fijas, incluida la extremadamente pequeña $\eta$. Poner
$$
 M=y^{\alpha-\eta},\qquad H=y^{\alpha+\eta},\qquad U=y^{1-2\alpha}=y^{0.047}.
$$
Para b como arriba tomar r primo tal que
$$
           U\le a=M_b r\le(1+\kappa^2)U,\qquad M_b=2^e b.
$$
Conservamos sólo r provistos. Esto da $\gg U/(M_bL)$ opciones uniformemente, por el teorema de los números primos y la suma recíproca de [umbral §3](umbral.md). En efecto r está por encima de $y^{0.046}$ y por debajo de S. En particular $\sum_r1/\varphi(a)\gg1/(M_bL)$. En lo que sigue las sumas se hacen contando tuplas, con r libre en este conjunto.

Sea $J=\pi((1+\kappa^2)y)-\pi(y)$. Contamos
$$
 q\in(y,(1+\kappa^2)y]\text{ primo},\qquad q-1=a m v.
$$
Decir que un entero es bueno si todos sus factores primos son a lo sumo $y^\beta$. Cuando
$$
           v\in I_H=\left[\frac{1+2\kappa^2}{1+\kappa}H,
                                        \frac{H}{1+2\kappa^2}\right]
$$
se tiene necesariamente $m\in I_M=[M,(1+\kappa)M]$, para y grande. Restaremos todas las tuplas con m malo en la caja exterior a las de v bueno en la interior.

## 2. Cómo aplicar el promedio

La cuenta de m malo se hace por el módulo $am$ con los dos factores exhibidos. Para v bueno la suma no ponderada con módulo $av$ no satisface la primera desigualdad de Maynard con esa división. Para evitarlo usar
$$
 w(v)=\sum_{\substack{t\mid v,\ t\ \mathrm{primo}\\ y^f<t\le y^h}}1,
 \qquad \mu=\log(h/f)=10000,\qquad
               1\ge 2w(v)/\mu-w(v)^2/\mu^2.                     \tag{3}
$$
Se contarán ambos momentos sólo sobre v buenos. En cada término de su expansión t denotará el primo marcado, o el producto de los dos primos marcados si son diferentes. En particular $y^f<t\le y^{2h}$. Escribir el módulo $av=(at)(v/t)$ y partir t en intervalos diádicos.

En la cuenta exterior $Q_1Q_2^2\ll UM^2=y^{1-2\eta}$. En las dos cuentas interiores, para $T<t\le2T$, elegir $Q_1\ll UT$ y $Q_2\ll H/T$. Así $Q_1Q_2^2\ll UH^2/T\ll y^{1+2\eta-f}$. En las tres cuentas los otros dos exponentes no superan, salvo $o(1)$,
$$
        12(0.04702)+7(0.47651)<4,\qquad
        20(0.04702)+19(0.47651)<10.
$$
Hay $O(L)$ intervalos. Las multiplicidades por módulo están acotadas por una potencia fija de su número de divisores, pues b, r, m o v y los marcados son divisores y el orden de los dos marcados da un factor a lo sumo dos. Esto incluye la suma sobre b. En las tres cuentas podemos sustituir cada número de primos en progresión por J dividido por la función φ del módulo, con error absoluto total $O_A(yL^{-A})$. Los filtros de bondad son sólo condiciones sobre dichos divisores.

Escribir
$$
       F(k)=\prod_{\ell\nmid k,\ \ell\ {\rm primo}}
                 (1+1/(\ell(\ell-1))),\qquad
       Z_b=J\sum_r F(a)/\varphi(a)\gg y/(M_b L^2).
$$
Se permite error $o(Z_b)$ por b, por ejemplo $Z_b/L$ en el uso de Maynard. Los b donde no se cumple están dentro del presupuesto de excepciones, pues $2^e\le L^{28}$ y se puede tomar $A=50$.

## 3. Sumas principales

Para $I=[c_1 X,c_2 X]$ con extremos relativos fijos positivos y $W_I=\log(c_2/c_1)$, uniformemente para $D=X/t\ge1/2$,
$$
 \sum_{\substack{d\in I\\t\mid d}}\frac1{\varphi(ad)}
     =\frac{F(at)}{\varphi(at)}
                  \left(W_I+O\left(\frac{\log(2+D)}{D}\right)\right).
$$
Para verlo expandir
$\varphi(at)/\varphi(atj)=j^{-1}\sum_{l\mid j,\ (l,at)=1}\mu_{\rm Mob}^2(l)/\varphi(l)$.
El término principal se prolonga al infinito con error $O(1/D)$ usando $\sum_{l\le u}l/\varphi(l)\ll u$, que resulta de la misma expansión.

Para $X=M$ o H, y $t=1$ o cualquier producto de marcados anterior, poner $\gamma=\log(X/t)/L$. La restricción a d **malos** cambia el paréntesis anterior a
$$
                         W_I\log(\gamma/\beta)+o(1).              \tag{4}
$$
En efecto hay exactamente un primo $p>y^\beta$ en un d malo, sin repetición, pues $2\beta>0.47651$. Ninguno divide t. Aplicar la misma suma a $tp$ y usar
$$
 \frac{F(atp)}{\varphi(atp)}
   =\frac{F(at)}{p\varphi(at)}(1+O(1/p))
$$
incluso cuando $p\mid a$. Hasta $D/L^2$ los errores son uniformemente pequeños y la suma recíproca vale $\log(\gamma/\beta)+o(1)$ por Mertens. Entre $D/L^2$ y $c_2D$ da $o(1)$, y basta acotar el paréntesis por una constante. Los límites en juego están separados por potencias fijas de y.

Para todos esos parámetros
$$
       0.47647<\gamma<0.47651,\qquad
       0.497<\log(\gamma/\beta)<0.4981.
$$
Así la cuenta exterior de m malo es a lo sumo
$(0.4981+o(1)) W_{I_M} Z_b$.
Sobre los v buenos, el primer momento de w es al menos
$(0.5019+o(1))\mu W_{I_H} Z_b$
y el segundo a lo sumo
$(0.503+o(1))(\mu^2+\mu) W_{I_H} Z_b$.
Se usa $\sum_{y^f<t\le y^h,\ t\ {\rm primo}}1/t=\mu+o(1)$ y para los términos diagonales sólo un divisor, no el cuadrado. Para los productos de marcados el cociente $F(at)/\varphi(at)$ es $(1+o(1))F(a)/(t\varphi(a))$ uniformemente.

Por (3), al restar la cuenta exterior queda una proporción positiva de $W_{I_M} Z_b$, pues $W_{I_H}/W_{I_M}>0.9999$ y
$$
     0.9999\left(2\cdot0.5019-0.503(1+1/10000)\right)>0.4981.
$$
La resta es válida incluso cuando la expresión de (3) es negativa en algunas tuplas.

## 4. De las tuplas a los primos

Para las tuplas que quedan, $n=rmv$ tiene todos los factores primos a lo sumo $y^\beta<S$. Se puede exigir que todos los impares estén provistos y $\Omega(n)\le e$. Por cada r tenemos $m\ll M$, $v\ll H$ y los múltiplos de no provistos eliminan $O(MH/L^{20})$ pares por suma de recíprocos. Usar
$$
               \sum_{j\le X}(3/2)^{\Omega(j)}
                       \ll X(\log(2X))^{3/2}
$$
por el producto de Euler para la suma con peso $1/j$. Se eliminan por $\Omega(mv)\ge e$ a lo sumo $O(MH L^3(2/3)^e)=o(MH/L)$ pares. Estos descartes se cuentan sin imponer primalidad. Sumados sobre r son $o(Z_b)$ ya que $J/\varphi(a)\gg MH/L$. Quedan $\gg y/(M_b L^2)$ tuplas. Un mismo q tiene a lo sumo $\tau(q-1)^2=y^{o(1)}$ representaciones con b fijo. Esto prueba el lema.
