# Dos formas y libertad hasta casi la raíz cuarta

## 1. Alcance

Retomamos el teorema de [Cinna Davis](https://itsdavis.com/), [Middle interval](https://itsdavis.com/solved-conjectures/results/erdos-467-two-prime-covers/middle-interval/), en adelante D. El cambio consiste en admitir **cualquier** exponente fijo $0<\theta<1/4$ para su corte inferior $Z=X^\theta$. El argumento de D fija un exponente suficientemente pequeño para que el lema fundamental tenga un error relativo inferior a .01 a nivel $X^{1/100}$.

Fijados $\theta$ y un entero $B\ge1$, sean $T=\log X$, $L=\log T$, $U=L/\log L$. Existe $c>0$ según $\theta,B$ con la propiedad siguiente. Colorear los primos hasta $X$ con dos colores y escoger una clase por primo. Para cada color $C$ imponer, sólo a sus primos

$$
 X^\theta<p\le X/H,\qquad H=\exp(\exp(cU)),
$$

que la clase sea $a_C n+b_C=0\bmod p$ para una forma primitiva por color con $1\le a_C\le B$ y $\min_{1\le n\le X}|a_C n+b_C|\le\sqrt X$. Todo ello puede depender de $X$. El mínimo del número de pares $(n,C)$ con $1\le n\le X$ no alcanzados por ninguna clase de $C$ tiene orden $XU/T$, con constantes según $\theta,B$. La cota superior es la de D. No se obtiene una cota inferior cuando las clases son completamente libres.

## 2. Distribución de los productos

Tomamos $0<\nu<.001$ con $d_*=1/2-5\nu>2\theta$ y $\nu<\theta$. En las hipótesis del lema (2) de D tomamos $P=\max(B,101)$, $Q=B!(\prod_{p\le P}p)^2$, y pedimos $N_i\ge X^{1/2-2\nu}$. Precisamente, $F$ es cualquier conjunto de primos de $(P,Z]$ con una unidad prohibida $b'_p$ por primo. Las cuatro variables independientes y uniformes son todas coprimas con $F$. Cada $q_i$ recorre al menos la mitad de los primos en una clase reducida módulo $Q$ en $[Y_i,2Y_i)$ con $\exp(\sqrt T)\le Y_i\le X$. Cada $x_i$ recorre al menos $N_i/T^3$ enteros en $[N_i,2N_i)$ con $N_i\le X$. Escribimos $W=q_1q_2x_1x_2$. Entonces

$$
 \Pr(W\not\equiv b'_p\bmod p\ \forall p\in F)
 \gg_{\theta,B}\prod_{p\in F}(1-1/(p-1)).
 \tag{1}
$$

Dividimos $F$ en $F_0$ hasta $T^{30}$ y $F_1$ con el resto. Sean $\sigma_i$ los productos respectivos. En $G=\prod_{p\in F}(\mathbb Z/p)^\times$ con medida uniforme, $g_0$ indica evitar las congruencias en $F_0$ y $A_d$ indica cumplirlas en todos los primos del entero libre de cuadrados $d$ soportado en $F_1$. Probaremos con un mismo $C_0\ge .95\sigma_0$ que

$$
 \sum_{d\le X^{d_*}}
 \left|\mathbb E[g_0(W)A_d(W)]-C_0/\varphi(d)\right|
 \ll T^{-14},
 \tag{2}
$$

restringiendo la suma a esos $d$, incluido $1$. En [Ford 3.6(a)](https://ford126.web.illinois.edu/sieve2023.pdf#page=38) usamos nivel $\lfloor X^\nu\rfloor$ para $g_0$. La condición de dimensión uno vale uniformemente por Mertens pues $1/(p-1)=1/p+O(p^{-2})$ y $p>P$. Resultan dos funciones $w^-\le g_0\le w^+$ combinando las indicadoras de acierto simultáneo sobre los primos de $e\le X^\nu$, libre de cuadrados soportado en $F_0$, con coeficientes de módulo a lo sumo uno. Su distancia en $L^1(G)$ a $g_0$ es $O(T^{-100})$ por orden puntual y cociente de logaritmos $\gg_\nu T/\log T$.

Expandimos $w^\pm A_d$ en caracteres, identificados con caracteres primitivos de conductor $f$ igual al producto de los primos de sus componentes no principales. Hasta $f\le T^{20}$ sólo pueden intervenir componentes de $F_0$. Así los coeficientes son $(\widehat g_0(\chi)+O(T^{-100}))/\varphi(d)$. Como en D, para cada $i$ se tiene

$$
 \sum_{f\le T^{20}}\sum_{\operatorname{cond}\chi=f}
 |\mathbb E\chi(q_i)|^2\le3.
$$

En efecto, al usar todos los primos de la clase los productos escalares fuera de la diagonal son $O(T^{-100})$ por Siegel–Walfisz con módulos hasta $QT^{40}\le(\log Y_i)^{81}$, pues los conductores son coprimos con $Q$. La matriz tiene dimensión $O(T^{40})$, así que Bessel con pérdida $1+o(1)$ aplicado al indicador de la selección dividido por su densidad da el aserto. De aquí por Cauchy la suma de $|\mathbb E\chi(W)|$ sobre esos caracteres es a lo sumo tres. Su contribución total con signo es

$$
 (C_0+O(T^{-100}))/\varphi(d),\qquad
 C_0=\sum_{\operatorname{cond}\chi\le T^{20}}
 \widehat g_0(\chi)\mathbb E\chi(W).
$$

La suma es real por conjugación, el término principal vale $\sigma_0$ y cada otro coeficiente de $g_0$ tiene módulo a lo sumo $\sigma_0/(P-2)$ por factorización. Esto acredita la cota inferior pedida y el coste de los errores es $O(T^{-99})$ sumando en $d$.

Para todo conductor mayor, **sumamos primero en los módulos de la criba exterior**. Sólo contribuyen términos con $f\mid de$ y cada $de$ aparece una sola vez por la separación de soportes. Por tanto para ambos signos

$$
 \sum_d|\widehat{w^\pm A_d}(\chi)|
 \le\sum_{f\mid de}\frac1{\varphi(de)}
 \ll\frac T{\varphi(f)}\ll \frac{T^2}f,
$$

usando Mertens. Se anula si $f>X^{1/2-4\nu}$. Para $R<f\le2R$ la gran criba multiplicativa usada en D aplicada a los dos indicadores normalizados da

$$
 \sum_{R<\operatorname{cond}\chi\le2R}|\mathbb E\chi(x_i)|^2
 \ll T^3(1+R^2/N_i).
$$

Cauchy da un coste por franja $O(T^5(1/R+R/X^{1/2-2\nu}))$. La suma geométrica desde $T^{20}$ cuesta $O(T^{-15}+T^5X^{-2\nu})$. El encaje puntual entre los dos signos demuestra (2).

## 3. Segundo uso de la criba

Tomamos como multiconjunto ponderado los productos de los primos de $F_1$ acertados en cada ensayo con $g_0(W)=1$, con peso la probabilidad original del ensayo. Para la criba de divisibilidad asignamos masa de referencia $C_0$ y densidades $1/(p-1)$ en $F_1$, cero fuera de él. Los restos hasta $X^{d_*}$ sumados en valor absoluto sobre libres de cuadrados están controlados por (2). Los otros módulos tienen masa y densidad nulas. Vale $(\Omega)$ de dimensión uno con constante absoluta como antes. Usamos [Ford, definición 2 y límite de criba $\beta(1)=2$](https://ford126.web.illinois.edu/sieve2023.pdf#page=37) con exponente fijo entre $2$ y $d_*/\theta$. Resulta masa sobreviviente al menos $c_\theta C_0\sigma_1-O(T^{-14})$. Como $\sigma_0\sigma_1\gg 1/T$, queda probado (1).

## 4. Transferencia al conteo de D

Señalamos cada modificación de parámetros respecto de D (5)–(11). Escribimos $W_A(t)=\prod_{p\le t,\ p\in A}(1-1/p)^{-1}$ y $M_C$ para las omisiones del color $C$ antes de usar primos mayores que $X/H$. El color opuesto es $A$.

* En los cinco conjuntos disjuntos de primos de $A$ de D poner como cota superior $X^{\nu/100}$ en lugar de $X^{1/32}$, y pedir $1/v\le\nu/100$. Tres conjuntos, para $x_1,x_2,r$, tienen masa recíproca al menos dos cada uno y mínimo $X^{1/v}$ o mayor. Los dos para $q_i$ usan familias de intervalos diádicos completos en $[X^d,X^{\nu/100}]$ con $\sum 1/\log Y\ge1$ por familia, $2/\sqrt T\le d\le1/v$ y al menos la mitad de una clase reducida en cada intervalo. Se conservan las dos opciones de D para ajustar los residuos módulo $Q$.
* D (6) vale para todo $X^\nu\le t\le X$ con $\rho=(2v)^{-4v}$ y $v$ suficientemente grande fijo o $U/1000$. Los primos están en $(t^{1/(2v)},t]$ y $2v\le(\log t)/(1000\log\log t)$ para $X$ suficientemente grande. Así el mismo teorema de Matomäki y Shao citado allí suministra $\gg\rho t/T$ productos soportados en cualquiera de los tres primeros conjuntos.
* Para ambos $x_i$ conservar intervalos diádicos completos $[N_i,2N_i)\subset[X^{1/2-2\nu},X^{1/2-\nu}]$. D (7) sigue por integración contra $dt/t^2$ entre los exponentes $1/2-7\nu/4$ y $1/2-5\nu/4$, descontando en el integrando a lo sumo $2X^{1/2-2\nu}$ productos menores. Retener la clase más poblada módulo $Q$ y descartar si quedan menos de $N_i/T^3$ productos cuesta factor $\varphi(Q)$ y masa $O(T^{-2})=o(\rho)$, pues $\rho\ge T^{-.005}$ finalmente.
* Mantener la selección de $n_0,\tau,e_0$ de D. En su (8) usar $m\le X^{\nu/4}$ soportado en los mismos primos de $(P,X^{d/10}]$. La esperanza de $\log m$ sin ese corte por tamaño, con pesos recíprocos, es $\le (d/10)T+O(1)\le(\nu/1000)T+O(1)$, de modo que (8) sigue por Markov. Para el factor de ajuste $f\le K$ conservar el mismo límite constante de D. El tope para $r$ es ahora
$$
 t=\frac{X}{100K m N_1N_2Y_1Y_2}\ge X^\nu
$$
porque $1-2\nu+\nu/4+2\nu/100<1-\nu$. Queda así disponible D (6) para $r$.

En $y=e_0mfq_1q_2x_1x_2r$ fijar $m,r$, los intervalos y las clases módulo $Q$ como en D antes de cribar, ajustando con $f$ o la clase de $q_1$. Se tiene $\sqrt X<y\le X/3$ y $a_Cn+b_C=\tau y$ da un punto que evita los primos pequeños hasta $P$. Ningún primo $p>P$ de $C$ con clase cero para $y$ hasta $X/H$ divide $y$. Los de clase no nula son un conjunto $F$ hasta $Z$. Los que dividen $m$ quedan evitados automáticamente y para los demás (1) se aplica a las clases tras dividir por $e_0mfr$. Se retiene proporción $\gg_{\theta,B}1/W_F(Z)$. La multiplicidad es a lo sumo $K$ por factorización fijado $f$. Así la misma suma de D sobre las familias y sobre $m$ da

$$
 M_C\gg_{\theta,B,K}\rho^3\frac XT W_A(X^{d/10})
  \frac{W_F(X^{d/10})}{W_F(Z)}
 \gg_{\theta,B,K}d^2\rho^3\frac XT W_A(X).
$$

Para D (9) aumentar la constante fija $v_0$ de modo que $\log(\nu v_0/100)/\log 2>1001\varphi(Q)$. Basta así el peso diádico de la nueva franja. Ni los representantes primos de cada unidad, ni la alternativa de mitad de todas las clases, ni la partición en cinco familias cambian. Resulta un color $J$ con el opuesto $I$ verificando $M_I\ge \kappa(X/T)W_J(X)$ para $\kappa>0$ fijo.

Para D (11), si $W_J(X)/W_J(H)\le\lambda U$, la masa de $I$ en la nueva franja para $v=U/1000$ es al menos $\log(\nu/(100000\lambda))+o(1)$. Elegir $\lambda$ fijo positivo tan pequeño que esto supere nueve. La franja inferior $[X^d,X^{1/(2v)}]$, $d=v^{-100\varphi(Q)}$, no cambia y está bajo el nuevo extremo superior. Su peso diádico $\sim (100\varphi(Q)-1)\log v/\log 2$ supera ampliamente los $6\varphi(Q)\log(\lambda U)$ que pierden los intervalos sin mayoría de $I$ en todas las clases. Por tanto $M_J\gg_{\theta,B} T^{-1/8}(X/T) W_I(X)$.

Finalmente D (1) permite reparar a lo sumo $O((X/T)W_A(H)(1+cU))$ de $M_C$. Si falla la condición de cocientes, elegir $c$ suficientemente pequeño según $\kappa,\lambda$ deja al menos la mitad de la cota de $M_I$. Si se cumple, $W_I(X)/W_I(H)\gg T/(\lambda U\log H)=T^{1-o(1)}$, y la cota de $M_J$ domina tanto el coste de reparación como $XU/T$. Queda la conclusión.


## 5. Excepciones de masa fija

Más generalmente, fijemos $\theta<\gamma<1/2$. Se pueden dejar clases libres también en un conjunto arbitrario $E_C$ por color en $X^\theta<p\le X^\gamma$, bajo la condición

$$
                       \sum_{p\in E_C}1/p\le\epsilon_{\theta,\gamma}
$$

para una constante positiva suficientemente pequeña. El mínimo sigue siendo del mismo orden, ahora con constantes que pueden depender de $\gamma$.

En §2 elegimos $\nu$ sólo según $\theta,\gamma$ con $d_*>\gamma$. Admitimos que $F$ contenga además primos de $E_C$ y mantenemos las hipótesis de coprimalidad. La demostración de (2) no usa el tope $Z$ en la parte de $F_1$ y queda idéntica. Sea $F_1'$ la parte de $F_1$ hasta $Z$, con producto $\sigma_1'$. La criba inferior de §3 sobre $F_1'$ deja al menos $c_\theta C_0\sigma_1'-O(T^{-14})$, permitiendo que $c_\theta$ dependa también de $\gamma$.

Para cada $p\in F_1\setminus F_1'$ exigimos su acierto y cribamos por arriba los aciertos en $F_1'$ hasta $X^\beta$, con $\beta=\min(\theta,(d_*-\gamma)/4)>0$. Sirve Ford 3.6(b) a nivel $\lfloor X^{d_*-\gamma}\rfloor$. La masa de referencia es $C_0/(p-1)$ y los restos son precisamente los de (2) para índices $pd$.

En la suma de esos errores cada módulo aparece una sola vez, pues su único primo superior a $Z$ es $p$. El producto cribado hasta $X^\beta$ es $O_{\theta,\gamma}(\sigma_1')$ por Mertens. Así eliminar todas estas excepciones cuesta como máximo
$$
 O_{\theta,\gamma}\left(C_0\sigma_1'\sum_{p\in E_C}\frac1{p-1}\right)+O(T^{-14}).
$$
Escogiendo el límite de masa suficientemente pequeño se absorbe el coste, aun sin ahorro de potencia en la masa recíproca de las excepciones.

Para §4 se añaden a $F$ los primos excepcionales cuyo residuo prohibido para $y$ sea una unidad. Como $d/10<\theta$, ninguno divide $m$ y el factor que se pierde en la criba es acotado. Las excepciones de clase cero no añaden condiciones pues $y$ carece de esos factores. Las variables del producto sólo usan primos del otro color salvo $e_0$ y parte de $m$, por lo que se mantienen todas las condiciones necesarias. La cota superior se logra todavía sin excepciones.
