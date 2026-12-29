# Una potencia de logaritmo menos en los inicios excepcionales del 295

Borrador del 29 de diciembre de 2026. [Enunciado y antecedentes](frontera.md). Los insumos analíticos ajenos se identifican por separado. No se afirma prioridad ni que la divergencia esté resuelta.

Sea $b=b(N)$ el primer entero con $\sum_{n=N}^b1/n\ge1$, $h=b-N+1$ y $k(N)$ la longitud mínima de una representación de 1 mediante fracciones unitarias de denominadores distintos al menos N. Para un entero C fijo definimos $E_C(X)=\#\{N\le X:k(N)\le h+C\}$.

**Proposición.** Usando el teorema 2 de [Davis y Codex](https://itsdavis.com/solved-conjectures/results/erdos-295-unit-fraction-length/short-intervals/), para cada entero $C\ge2$ se tiene
$$
 E_C(X)\ll_C \sqrt X(\log X)^{C-2}.
$$
Si se acepta además el corolario 1.2(a) de [Gao y Yuan, v0.5.0](https://doi.org/10.5281/zenodo.25630013), entonces para $C\ge3$ se tiene
$$
 E_C(X)\ll_C \sqrt X(\log X)^{C-3}.
$$
La segunda estimación se formula como implicación porque no hemos auditado la demostración del citado corolario. Para el umbral $k(N)\le(e-1)N+A$ se toma $C=\lfloor A+(e-1)/2\rfloor$, pues la integración en intervalos centrados y la convexidad de $1/x$ dan $h>(e-1)(N-1/2)$. Si $A+(e-1)/2$ es un entero, esta estricta desigualdad permite incluso disminuir en uno el valor de C que se usa en la proposición. En esta última formulación [Chen, teorema 2](https://github.com/chenyaso12/erdos-295-exceptional-sets/blob/main/erdos295_exceptional_sets.tex) obtiene el exponente $C-1$ para $C\ge1$. Para $h+2$ ya se han anunciado resultados más fuertes con hipótesis analíticas adicionales, véase [Osorio Oviedo](https://github.com/osvo/erdos-295-short-intervals). No se pretende mejorarlos. El interés principal aquí es $C\ge3$.

La técnica de agrupar alturas y separar sumas racionales procede de [Branch](https://erdosproblemaday.com/submission/6pv6gh) y de las secciones 3 a 5 de Davis y Codex. La diferencia en el conteo consiste en **detener la subdivisión** cuando las alturas restantes son a lo sumo un múltiplo fijo de $\sqrt X\log X$. Si se agotaron todas las fracciones antes de llegar a esa escala, se usa el diámetro estrictamente menor que $\sqrt X$ del teorema de separación. De esta forma la última fracción de altura libre no cuesta un factor logarítmico.

## 1. Preparación

En $[X,2X)$ elegimos una sola representación admisible S por inicio contado. Podemos suponer X suficientemente grande en función de C. Sean $I=[N,b]\cap\mathbb Z$, $B=S\cap[N,N^2]$ y $T=S\setminus B$. Escribimos $s(Y)=\sum_{y\in Y}1/y$ y $H(u)=\log q$ si el racional u tiene denominador reducido positivo q. En particular $H(0)=0$, $H(u\pm v)\le H(u)+H(v)$ y $|u|\ge\exp(-H(u))$ para $u\ne0$.

Como $b=eN+O(1)$, la identidad (1) de [la nota de cortes](cortes.md) da $|B\triangle I|\ll_C\sqrt X$. En efecto, las m omisiones de I cuestan al menos $m(m-1)/(2b)$ en un presupuesto menor que $C+1$. Se añaden a lo sumo $m+C$ términos. Por tanto $H(s(B)-s(I))\ll_C H_0$, donde $H_0=\sqrt X\log X$.

Salvo $O_C(\log X)$ inicios se tiene $|T|\le C$. Este es el argumento de la sección 4 de Davis y Codex con $C+1$ en lugar de 2. De retirar $C+1$ denominadores mayores que $N^2$, quedarían a lo sumo $h-1$ términos. Por tanto
$$
 1-(C+1)/N^2\le\sum_{n=N}^{b-1}1/n<1.
$$
La estimación del punto medio da $|2b-1-e(2N-1)|\ll_C X^{-1}$ con error de integración $O(X^{-3})$ por sumando antes de exponenciar. Dos de estos inicios a distancia d satisfacen $\|de\|\ll_C X^{-1}$. La fracción continua de Euler implica $\|de\|\gg 1/(d\log(2d))$ por la propiedad de mejor aproximación y la cota lineal en el índice de los cocientes parciales. Esto da el número indicado. Apartamos esos inicios.

Poner $F(t)=t\log(eX/t)$ para $0<t\le X$, con $F(0)=0$. Para dos inicios a distancia t, sus núcleos B y B' cumplen, con constantes fijas $K\ge1$, $c,\delta>0$ y $\theta=0.47$,
$$
 H(s(B)-s(B'))\le K(F(t)+H_0),\qquad
 H(s(B)-s(B'))\ge cF(t)\quad(X^\theta\le t\le\delta X).                 \tag{1}
$$
La segunda es el teorema 2 citado, aplicable porque $h+C=(e-1)N+O_C(1)$. Para la primera, además de los cambios ya acotados, quedan como máximo dos intervalos de longitud $O(t)$ para $t\ge1$. El mínimo común múltiplo de r enteros consecutivos con extremo superior u divide a $\binom ur\operatorname{mcm}(1,\ldots,r)$ por valuación en cada primo. El logaritmo es $O(r\log(7eX/r))$ para $u\le7X$ por la cota binomial y la de Chebyshev. Esto prueba la primera, también si $t=0$.

## 2. Términos de altura lineal

Tenemos $H(s(B))\ge0.999b$ para X suficientemente grande. Para verlo, todo primo $p\in(b/2000,b]$ tiene un múltiplo en I, pues su mayor múltiplo hasta b es mayor que $b/2$ y $N\sim b/e$. Después de multiplicar la suma sobre I por p, su residuo módulo p es la suma de los recíprocos de un subconjunto no vacío de $1,\ldots,2000$. El numerador de cada una de estas finitas sumas es positivo y fijo, de modo que para X grande ninguno se anula módulo p. El teorema de los números primos da $H(s(I))\ge(1-1/2000+o(1))b$. Las modificaciones cuestan $O_C(H_0)=o(b)$.

Como $s(B)=1-s(T)$, se sigue $\sum_{y\in T}\log y\ge0.999b$. Así hay al menos $g=1$ elementos con $\log y\ge\gamma X$ para alguna constante $\gamma>0$ dependiente de C. Si se admite el corolario de Gao y Yuan, podemos tomar $g=2$. En efecto, sea z el mayor elemento de T. Si $\sum_{y\in T\setminus\{z\}}\log y\le0.017b$, entonces $\log z\ge0.982b$. El racional
$$
 R=1-(s(B)-s(I))-s(T\setminus\{z\})
$$
satisface $H(R)\le0.01705b$ y $|s(I)-R|=1/z\le\exp(-0.982b)$ para X grande. El corolario con $x=N-1\le3\lfloor b/7\rfloor$, $\eta=0.01705$ y $\kappa=0.980$ lo excluye. Así el segundo logaritmo en orden decreciente supera $0.017b/(C-1)$. En ambos casos basta tomar $\gamma=0.01/C$.

## 3. Congelar una parte de la cola

Fijar $A=10(C+1)$, $R_0=4K$. Si se tiene una lista de a lo sumo C elementos con logaritmos y alguno al menos L, entonces al menos una de las C bandas disjuntas
$$
 [a_i,Aa_i),\qquad a_i=L/A^i,\qquad 1\le i\le C
$$
no contiene logaritmos. Elegir la primera vacía y clasificar por i. Llamar altos a los elementos con logaritmo al menos $Aa_i$ y bajos a los demás, de logaritmo menor que $a_i$.

Supongamos que en una familia de inicios de diámetro a lo sumo $\delta X$ la suma de los recíprocos del núcleo y de la lista es constante. Supongamos que $L\le X$ y $a_i\ge4K H_0$. Subdividir por i y por intervalos de longitud w donde $F(w)=a_i/R_0$. Para dos inicios en una parte, la diferencia de las sumas de los altos tiene valor absoluto a lo sumo $2C\exp(-Aa_i)$ y, por (1) y usando los bajos, altura a lo sumo
$$
 K(F(w)+H_0)+2Ca_i\le(1/2+2C)a_i.
$$
Por la separación racional esas sumas de los altos coinciden. Por tanto se pueden quitar los altos y la suma del núcleo y de los bajos es constante dentro de la parte. No se exige que los denominadores altos ni sus cardinalidades sean los mismos.

Si el diámetro inicial D cumple $F(D)\le M L$ para M fijo, sólo se usan $O_{C,M,K}(1)$ partes. En efecto, para $D=uw$, $u\ge1$,
$$
 \frac{u}{1+\log u}\le\frac{F(D)}{F(w)}\le M A^C R_0.
$$
La primera desigualdad usa $\log(eX/D)\ge1$. Por tanto u está acotado. Si $D<w$ basta una parte por i.

Aplicar primero esto a la cola T completa con $L=\gamma X$. Se parte previamente $[X,2X)$ en $O_\delta(1)$ intervalos de longitud a lo sumo $\delta X$. Se cumple $F(D)\le X=L/\gamma$ y $a_i\ge4KH_0$ para X grande. Se quitan al menos g elementos. Quedan un número acotado de familias de suma constante con a lo sumo $C-g$ términos libres.

## 4. El último término libre

Sea $B_m(X)$ el máximo número de inicios distintos en una familia de diámetro a lo sumo $\delta X$ en la que cada núcleo conserva a lo sumo m elementos de su cola, todos de logaritmo menor que $\gamma X$, y la suma de sus recíprocos y los del núcleo es constante. Para $m=0$ la segunda parte de (1) da $B_0(X)\le1+X^\theta$.

Fijar $P=4K A^C$. Dentro de una familia con $m\ge1$, tomar juntos los inicios cuyos elementos libres tienen todos logaritmo a lo sumo $P H_0$, incluidos los que ya no tienen elementos. Para los extremos de esta subfamilia, la altura de la diferencia de los núcleos es a lo sumo $2mPH_0$. Por (1) su distancia es $O_C(\sqrt X)$, pues para todo J fijo positivo $F(J\sqrt X)/H_0\to J/2$. Esto cuenta toda la subfamilia sin clasificar por escalas.

Para los demás inicios, agrupar el máximo logaritmo libre en bandas $[L,2L)$ con $L=2^j P H_0$, $j\ge0$. Basta $O(\log X)$ de ellas porque ya se retiraron todos los logaritmos al menos $\gamma X$. En cada banda la diferencia de núcleos de los dos extremos tiene altura a lo sumo $4m L$. Su diámetro D satisface $F(D)\le M L$ por (1) con $M=\max(1,4C/c)$ si X es grande, pues $F(X^\theta)=o(H_0)$. El apartado 3 con ese L da un número acotado de subfamilias con a lo sumo $m-1$ términos libres. La cota sobre los logaritmos se hereda de la primera aplicación.

Por consiguiente
$$
 B_m(X)\ll_C \sqrt X+(\log X)B_{m-1}(X).
$$
Para $m=1$ el segundo término es $o(\sqrt X)$. Inductivamente $B_m(X)\ll_C\sqrt X(\log X)^{m-1}$ para $1\le m\le C-g$. Aplicar el resultado con $m=C-g$, añadir los inicios apartados y sumar en intervalos diádicos demuestra las dos afirmaciones.

La escala límite es real en este método. La información usada tolera un grupo de inicios de diámetro del orden de $\sqrt X$ si queda un solo término de logaritmo comparable a $H_0$. El argumento no construye tales inicios ni muestra que existan.
