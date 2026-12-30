# La clase positiva en intervalos cortos

30 de diciembre de 2026 UTC. [Referencias](frontera.md). Esta nota sirve para el argumento condicional de [las pendientes](pendientes.md).

## 1. Escalas y conclusión

Suponer una sucesión de caracteres cuadráticos primitivos $\chi\bmod q$ con $q\to\infty$, con cero real $1-\delta$ tal que $\delta\log q\to0$. Fijar $s>0$ suficientemente pequeño en términos absolutos y $0<e<1/10$. Sean
$$
 y=\exp(s/\delta),\quad D=\lfloor y^e\rfloor,\quad N\asymp y^{2+e}.
$$
La constante de comparación para N puede depender de s y e, fijos al pasar $q\to\infty$. Así $q=y^{o(1)}$. Escribir $R_q=q/\phi(q)$ y $P(u)=1_{qu+1\ {\rm primo}}$.

Para $N\le t\le 3N$ entero se tiene uniformemente
$$
 \sum_{t<u\le t+N}P(u)\asymp R_q\delta N.                   \tag{1}
$$
Más aún, para cada $h\ge1$ entero fijo,
$$
 \sum_{N\le u\le 3N}P(u)\sum_{d=1}^D P(u+hd)
       \ll_h R_q^2\delta^2 ND.                              \tag{2}
$$
Las constantes de (1) y (2) son independientes de s y e. En particular no se pierde una potencia de $1/e$ cuando la lista de diferencias es corta.

Para (1) basta [Granville, lema 1 (7)](https://dms.umontreal.ca/~andrew/PDF/SievingSiegel.pdf#page=9). El término principal de la clase 1 a altura X es $\delta X/\phi(q)$ con error relativo $O(\delta\log X)=O(s)$ en todo el rango. Los extremos satisfacen $X\ge q^{A_0}$ para cualquier $A_0$ fijo y $\delta\log X<1$. Tomar la diferencia de los dos recuentos. También se tiene
$$
 \#\{p\le X:\chi(p)=1\}\ll\delta X                            \tag{3}
$$
para $y^a\le X\le 6qN$ con $a>0$ fijo arbitrariamente pequeño, sumando la misma cota sobre las clases positivas.

## 2. Mayorante y término constante

Usar $\ell=1*\chi\ge0$, convolución de Dirichlet. En primos con $\chi(p)=1$ vale 2. Sea $U=D^{1/10}$, $z=U^{1/J}$ para una constante absoluta J suficientemente grande. Tomar los coeficientes superior e inferior $\lambda_r^\pm$ del [lema fundamental de Tao, lema 17](https://terrytao.wordpress.com/2015/01/21/254a-notes-4-some-sieve-theory/), para primos menores que z ajenos a q, con nivel U. Son de valor absoluto $\le1$ y soportados en productos libres de cuadrados. Poner
$$
 F_b^\pm(u)=\ell(qu+b)\sum_{r\mid qu+b}\lambda_r^\pm,
 \qquad 1\le b\le q,\quad \chi(b)=1 .
$$
Luego $F_1^+\ge 2P$ en el rango y $F_b^-\le\ell(qu+b)1_{P^-(qu+b)\ge z}$ donde $P^-$ indica el menor primo divisor. El factor $\ell$ se desarrolla por hipérbola. Elegir una función suave $\psi$ en el semieje, con $0\le\psi\le1$, igual a 1 hasta $1/2$, nula desde 2 y $\psi(t)+\psi(1/t)=1$ para $t>0$ (transición simétrica en el logaritmo). Entonces
$$
 \ell(qu+b)=2\sum_{d\mid qu+b}\chi(d)\psi(d/\sqrt{qu+b})
$$
porque los divisores complementarios tienen el mismo signo.
Para $N\le u\le5N$ basta $d\le T=5\sqrt{qN}$. Cada término con r y d tiene módulo $[r,d]$ coprimo con q o contribución cero. Al reemplazar el indicador de la progresión por $1/[r,d]$ se obtiene
$$
 C^\pm_b(u)=2L(1,\chi)\sum_r\lambda_r^\pm g(r)+O(qU^2/\sqrt{qN}),
\quad g(r)=\frac1r\sum_{l\mid r}\frac{\phi(l)\chi(l)}l.       \tag{4}
$$
En efecto, para cada r, expandir $(r,d)=\sum_{l\mid(r,d)}\phi(l)$ y sumar $\chi(m)/m$ con corte suave en $\sqrt{qu+b}/l$ tras poner $d=lm$. El error frente al valor de la serie es $O(ql/\sqrt{qN})$ por sumación parcial y periodicidad de media cero. Se usó $\sum_{l\mid r}\phi(l)=r$.

En primos ajenos a q, $1-g(p)=(1-1/p)(1-\chi(p)/p)$. Definir $g(p)=0$ para $p\mid q$ sin alterar (4). La condición del lema sobre el producto se sigue de Mertens y $1-g(p)\ge(1-1/p)^2$. Por ello, con $V=\prod_{p<z}(1-g(p))$, ambas sumas de coeficientes en (4) están entre $V/2$ y $2V$ (sin el factor $2L(1,\chi)$).

## 3. Normalización uniforme

Se tiene
$$
                    L(1,\chi)V\ll R_q\delta                         \tag{5}
$$
con constante absoluta. Para comprobarlo, promediar $F_b^-$ en $[N,2N)$ y en los $\phi(q)/2$ residuos positivos. Para r y d fijos la función suave de u es acotada con derivada $O(1/N)$, así que la sustitución por el término constante cuesta $O(1)$ en la suma por u, por discrepancia uno y sumación parcial. El coste en media $O(UT/N+qU^2/\sqrt{qN})$ es $o(\delta)$ pues $\delta=s/\log y$. Por (4) y la positividad de $L(1,\chi)$ la media es al menos $L(1,\chi)V-o(\delta)$.

Por otro lado su numerador es a lo sumo
$$
                 \sum_{1<n\le X,\ P^-(n)\ge z}\ell(n),\quad X=3qN.
$$
Los n divisibles por un cuadrado mayor o igual que $z^2$ aportan $O(X^{1+o(1)}/z)$ por la cota del divisor y la suma de $1/m^2$ desde z. Aquí $z=y^{e/(10J)+o(1)}$ y $z>q$ al final. Para los restantes sólo cuentan productos de primos positivos, con peso $2^{\omega(n)}$. Al separar un factor primo y aplicar (3) a éste se obtiene una cota
$$
 \ll\delta X\prod_{z\le p\le X,\ \chi(p)=1}(1+2/p)\ll\delta X .
$$
En efecto, para que el último factor primo quepa se requiere $X/m\ge z$ donde m es el resto del producto. Por (3) y sumación parcial la suma de inversos de esos primos es $O(\delta(1+\log X))=O(1)$, sin una pérdida dependiente de e. Al dividir por $N\phi(q)/2$ resulta (5).

## 4. Medias cortas de la mayorante

Para $B=hD$ y $N\le u\le3N$ promediar $F_1^+(u+i)$ en $1\le i\le B$. Su término constante es $O(R_q\delta)$ por (4) y (5). Probaremos que el resto tiene norma cuadrática media $o(\delta^2)$, de modo que su cuadrado medio es $o(\delta^4)$.

Al desarrollar en Fourier las progresiones de módulo $[r,d]$, las frecuencias no nulas son fracciones reducidas $a/l$ con $2\le l\le K=UT$ y $1\le a<l$. Escribir $\mathbf e(x)=\exp(2\pi i x)$. La parte oscilante en un solo entero v queda
$$
 \sum_{a/l} c_{a/l}(v)\mathbf e(av/l),\qquad
 |c_{a/l}(v)|+N|c'_{a/l}(v)|\ll y^{o(1)}/l.                     \tag{6}
$$
En efecto, cada módulo $j=[r,d]$ divisible por l aporta $O(1/j)$ por par y hay a lo sumo $\tau(j)^2$ pares, con $\tau$ la función divisor. La suma sobre esos múltiplos hasta K da (6), también tras derivar la función suave. Se pueden sustituir los coeficientes en $u+i$ por los de u con error puntual $O(y^{o(1)}BK/N)$, al sumar (6) sobre frecuencias. Es $o(\delta^2)$ pues $e<1/10$.

Los coeficientes fijos en la media adquieren el factor $H(a/l)=B^{-1}\sum_{i=1}^B\mathbf e(ai/l)$. Vale
$$
 \sum_{a/l} l^{-2}|H(a/l)|^2\ll\log(2K)/B.
$$
Para cada l se suman los cuadrados de $\min(1,l/(B\min(a,l-a)))$ incluso en numeradores no coprimos, dando $O(l/B)$ antes del peso. Por separación $\ge1/K^2$ de las frecuencias en el círculo,
$$
 \sum_{N\le u\le3N}\left|\sum_\alpha x_\alpha\mathbf e(\alpha u)\right|^2
 \ll (N+K^2\log(2K))\sum_\alpha |x_\alpha|^2.
$$
Basta expandir, acotar las sumas geométricas fuera de la diagonal por la inversa de la distancia y aplicar $2|x_\alpha x_\beta|\le |x_\alpha|^2+|x_\beta|^2$, sumando por filas.

Para usar la cota con $c_\alpha(u)$ variable, escribirlo como el valor en N más $\int_N^{3N}1_{t\le u}c'_\alpha(t)dt$. Para t fijo, el corte en u sólo disminuye la norma cuadrática, y la integral por la desigualdad triangular cuesta a lo sumo $2N$ veces la cota para la derivada. Juntando (6) con las dos estimaciones, el cuadrado medio de la parte oscilante es
$$
 \ll y^{o(1)}(1+K^2/N)/B\ll y^{-4e/5+o(1)} .
$$
Por tanto salvo $o(\delta^2N)$ enteros u, la media corta es $O(R_q\delta)$, por ejemplo mediante Chebyshev al nivel $\delta$.

Finalmente $\sum_{d=1}^D P(u+hd)$ está acotada por la suma de P sobre esos B índices. En los u buenos es $O_h(R_q\delta D)$, y por (1) sólo se usa en $O(R_q\delta N)$ filas. En las excepciones basta D. Esto prueba (2). La prueba sólo requiere promediar d, sin afirmar que se controle cada diferencia por separado.
