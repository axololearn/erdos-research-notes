# Dos longitudes y sólo las ventanas con muchos primos

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Damos una condición suficiente para el 238 y una consecuencia incondicional si falla. La condición sólo compara en un sentido cada orden de momentos binomiales y omite todos los órdenes por debajo de un umbral elegible. Se trabaja con ventanas a las que ya se les exige tener bastantes primos.

## 1. Criterio de dos longitudes

Tomar H entero positivo fijo, $L=\log X$ y n uniforme entero en $[X,2X)$ con X entero. Poner $m=\lfloor t L^2\rfloor$ para t fijo grande. En las dos ventanas $(n,n+m]$, $(n,n+2m]$ contar los primos y todas las parejas de primos a distancia entre 1 y H, no necesariamente consecutivos. Sean U y V los recuentos de parejas **condicionados**, respectivamente, a que el número de primos alcance $m/(2L)$ en la primera ventana y $2m/(2L)$ en la segunda. Cada ley tiene su propio condicionamiento.

Sea K un entero par no negativo fijo. Suponer que para cada entero fijo $j\ge K$ se tiene
$$
 \liminf_{X\to\infty} (-1)^j
 \left(\mathbb E\binom Uj-2^{-j}\mathbb E\binom Vj\right)\ge0.           \tag{1}
$$
Entonces, para todo X grande, una proporción positiva de las n tiene en alguna de las ventanas una cadena de al menos $m/(2L(K+1))$ primos consecutivos con diferencias mayores que H. Por tanto basta (1) para una sucesión de parámetros con $t/(K+1)$ arbitrariamente grande. K puede tender a infinito con t. No se exige uniformidad en j, ni en t, ni valores de referencia de las correlaciones.

No sabemos demostrar (1). El criterio permite que la ley de las parejas cambie con la escala X y que alguna de las ventanas incluya muchos más primos de lo esperado.

## 2. Un lema de comparación

Sean Y y Z leyes en los enteros no negativos con $\mathbb E\exp(a\sqrt Y)+\mathbb E\exp(a\sqrt Z)<\infty$ para algún $a>0$. Si para cada $j\ge K$,
$$
             (-1)^j\left(\mathbb E\binom Yj-\mathbb E\binom Zj\right)\ge0,
$$
entonces para todo entero $k\ge K$,
$$
             (-1)^k(\Pr(Y=k)-\Pr(Z=k))\ge0 .                            \tag{2}
$$

En efecto, sea $c_n=(-1)^k\binom{n+k}{k}(\Pr(Y=n+k)-\Pr(Z=n+k))$. Se tiene $\sum|c_n|e^{b\sqrt n}<\infty$ para $0<b<a$ y
$$
 (-1)^r\sum_{n\ge0}\binom nr c_n
 =(-1)^{k+r}\binom{k+r}k
 \left(\mathbb E\binom Y{k+r}-\mathbb E\binom Z{k+r}\right)\ge0 .
$$
Los coeficientes binomiales sin el factor $1/r!$ pueden crecer demasiado para sumar directamente. Utilizar
$$
 L_n(z)=\sum_{r=0}^n\binom nr\frac{(-z)^r}{r!},
 \qquad F(z)=\sum_{n\ge0}c_n L_n(z).
$$
Cerca de cero la serie converge normalmente y puede reordenarse. En efecto, al tomar módulos en $L_n$ se obtiene a lo sumo $\sum_r(n|z|)^r/(r!)^2\le\exp(2\sqrt{n|z|})$. La serie de Taylor de F tiene así coeficientes no negativos.

Para continuar a lo largo de todo el eje real positivo, usar la identidad de Laguerre, obtenida por suma geométrica y sus derivadas,
$$
 \sum_{n\ge0}L_n(z)v^n=(1-v)^{-1}\exp(-zv/(1-v)),\qquad |v|<1.
$$
Tomar $0<\eta<\min(1/2,b/8)$ y extraer coeficientes sobre $|v|=1-\eta/\sqrt n$, $n\ge1$. Como $\Re(v/(1-v))\ge-1/2$, para $\Re z\ge0$ queda
$$
 |L_n(z)|\le\frac{\sqrt n}{\eta}
 \exp\left(2\eta\sqrt n+\Re z/2+|\Im z|\sqrt n/\eta\right).
$$
Esto da convergencia normal en un entorno de cada real positivo y $|F(x)|\ll e^{x/2}$ para $x\ge0$.

Por el argumento de Pringsheim la serie de Taylor en cero tiene radio infinito. Si el radio fuese R positivo finito, cada derivada en R sería la suma de la serie derivada en ese punto, por convergencia monótona desde la izquierda y la continuación analítica. Al sumar la expansión en R evaluada en $R+\varepsilon$ para $\varepsilon>0$ pequeño, la positividad permitiría reordenar y recuperar la serie original allí, contradicción. Por tanto $F(x)\ge0$ en $[0,\infty)$. En particular
$$
             0\le\int_0^\infty e^{-x}F(x)\,dx=c_0
$$
pues se puede integrar término a término por la última cota sobre $L_n$ y la integral contra $L_n$ vale $(1-1)^n$. Esto da (2). No se supuso que Y o Z tuvieran momentos exponenciales ordinarios.

## 3. Crecimiento de los recuentos

Escribimos $(Q)_j=j!\binom Qj$. Si Q es el recuento sin condicionar de parejas en cualquiera de las dos ventanas, entonces para alguna constante $C=C(H,t)$,
$$
                 \limsup_{X\to\infty}\mathbb E (Q)_j\le C^j(2j)!           \tag{3}
$$
para **todo** j positivo fijo, con la misma C. Además la probabilidad de cada condición de riqueza del §1 está separada de cero.

Para verlo, dados r desplazamientos distintos en $[1,2m]$ con serie singular B, la probabilidad de que todos den primos simultáneamente es a lo sumo
$$
                 (C_0r)^r B /L^r + O_r(X^{-1/2})                         \tag{4}
$$
para X suficientemente grande en función de r,t, con $C_0$ absoluto. Si no son admisibles la probabilidad es cero. En otro caso aplicar la [criba de Selberg](frontera.md) con primos hasta $z=X^{1/(20r)}$, $R=X^{1/6}$ y densidades $g(p)=\nu(p)/p$ donde $\nu(p)$ cuenta las clases ocupadas. La suma de $h(d)=\prod_{p\mid d}g(p)/(1-g(p))$ sobre productos libres de cuadrados hasta R controla desde abajo la mitad del producto $\prod_{p\le z}(1-g(p))^{-1}$. En efecto, en la ley normalizada del producto sin truncar se incluye cada primo con probabilidad $g(p)$ y la esperanza de $\log d$ es a lo sumo $(1+o(1))L/20$. Aplicar Markov. Los restos de criba cuestan
$$
 \ll X^{-1}\sum_{d\le R^2}\tau_3(d)r^{\omega(d)}
      =X^{-2/3+o_r(1)}.
$$
Mertens y la ausencia de colisiones módulo cualquier primo mayor que z permiten usar B completa en (4), con error relativo $o_r(1)$.

En $(Q)_j$ se suman listas ordenadas de j aristas distintas. Cuando tienen $2j$ vértices distintos, fijar primero el vector de diferencias y promediar B en las j posiciones iniciales. La media es a lo sumo $(1+o_j(1))$ veces el producto de las j series de las diferencias fijas. Es [descenso §4](descenso.md) aplicado j veces, o directamente el producto truncado allí con j traslaciones independientes elegidas en intervalos de tamaño m o $2m$ salvo $O(H)$ posiciones. El truncamiento y los períodos incompletos tienen el mismo error para j fijo. Así (4) da una cota $\ll (C_1(H,t)j)^{2j}$ que se absorbe en (3).

Las demás listas tienen r vértices y l componentes con $2l<r$, pues en alguna componente hay tres o más vértices. Se colocan de $O_{H,j}(m^l)$ maneras y $B\ll_{H,j,t}(\log L)^{2j}$ por truncamiento. Su contribución tiende a cero. El último término de (4) tampoco incide en el límite. Finalmente, si P cuenta primos en una ventana de longitud M, la misma cuenta para dos desplazamientos libres y la diagonal dan $\mathbb E P^2\ll_t L^2$ y el teorema de los números primos da $\mathbb E P\sim M/L$. Cauchy en $P\ge M/(2L)$ prueba la afirmación sobre riqueza.

## 4. Aplicación

En cualquier sucesión $X\to\infty$ podemos pasar a una subsucesión en que converjan las dos leyes de §1, por (3), la probabilidad positiva de riqueza y Markov. Sea Y la primera ley límite y V' la segunda. Para cada j fijo convergen también los momentos de orden j por la cota para $j+1$. Ambas leyes límite satisfacen (3) sin límite superior tras ampliar C para pagar el condicionamiento. En particular tienen momentos exponenciales de la raíz. En efecto, para $j\le n/2$,
$$
 \Pr(Y\ge n)\le C^j(2j)!(2/n)^j\le(8Cj^2/n)^j .
$$
Tomar j igual a la parte entera de $\varepsilon\sqrt n$ con $\varepsilon$ pequeña y proceder igual para V'.

Sea Z una binomial de tamaño aleatorio V' y parámetro $1/2$ condicionada en el tamaño. Cumple la misma cota de cola y
$\mathbb E\binom Zj=2^{-j}\mathbb E\binom{V'}j$. Usar (1) y (2) para $k=K$ par. Si $\Pr(V'<K)>0$, ya hay probabilidad positiva de éxito en las segundas ventanas. Si no, $\Pr(Y=K)\ge\Pr(Z=K)>0$. Por convergencia puntual en los enteros y la cota de riqueza, en ambos casos hay una proporción positiva de ventanas con bastantes primos y a lo sumo K parejas cortas. Cortar en esas parejas como en [pendientes](pendientes.md). Si la proporción total pudiera tender a cero en alguna subsucesión, el mismo argumento daría contradicción.

Para pasar a cada x grande tomar $X=\lfloor x/3\rfloor$. La condición de §1 para parámetros de razón no acotada permite superar cualquier múltiplo prefijado de $\log x$.

## 5. Comparación de colas bajas para medidas con signo

El lema de §2 admite una extensión. Para una sucesión real $c_n$ con $\sum |c_n|e^{b\sqrt n}<\infty$ y K par no negativo, basta que
$$
                d_j=(-1)^j\sum_{n\ge0}\binom nj c_n\ge0
                   \qquad(j>K)
$$
para obtener
$$
    \sum_{n=0}^K c_n=d_0+\sum_{j>K}\binom{j-1}K d_j\ge d_0.             \tag{5}
$$
El paso de Pringsheim sigue siendo válido quitando primero los términos hasta K del desarrollo de F, de modo que $F(x)=\sum_j d_j x^j/j!$ en todo el eje positivo. Se pueden integrar ambos desarrollos contra $e^{-x}\sum_{r=0}^K L_r(x)$. Para el desarrollo de Laguerre se mantiene la cota del §2 multiplicada por un polinomio. Para la serie de Taylor se separa el polinomio de grado K y se usa convergencia monótona para la cola, aplicándola a las partes positiva y negativa del peso. En efecto, la suma de la cola es $O_K((1+x^K)e^{x/2})$ para $x\ge0$, con constante que puede depender de los $c_n$.

El cálculo es
$$
 \int_0^\infty e^{-x} L_r(x)\frac{x^j}{j!}\,dx
   =\sum_{a=0}^r(-1)^a\binom ra\binom{j+a}a=(-1)^r\binom jr,
$$
tomando el coeficiente de $v^j$ en $(1+v)^j(1-(1+v))^r$. Se sigue que contra $L_n$ en lugar de $x^j/j!$ la integral vale $\mathbf 1_{n=r}$ por el binomio de Newton. Sumar en r da (5). No se requirió signo alguno para los órdenes 1 a K.

## 6. Evitar el condicionamiento y usar una sola marca adicional

Sea ahora $Q,Q'$ el número de parejas en las ventanas de §1, sin condicionar. Sea $R=LP/m$ para el número P de primos de la primera. Fijar $0<\alpha<1$ y un K par. Suponer sólo que para cada $j>K$,
$$
 \liminf_{X\to\infty}(-1)^j
 \left(\mathbb E\left[(R-\alpha)\binom Qj\right]
 -(1-\alpha)2^{-j}\mathbb E\binom{Q'}j\right)\ge0 .                       \tag{6}
$$
Entonces una proporción positiva de las primeras ventanas tiene $P>\alpha m/L$ y $Q\le K$. En particular se obtiene el 238 si $\alpha t/(K+1)$ puede ser arbitrariamente grande.

En efecto, pasar a límites de las masas puntuales de $Q,Q'$ y de las masas $\mathbb E[R\mathbf1_{Q=n}]$ por extracción diagonal. La segunda cota de momentos de R de §3 y Cauchy dan para esta última familia
$$
 \mathbb E[R\mathbf1_{Q=n}]\ll_t\sqrt{\Pr(Q=n)}.
$$
Los momentos de todos los órdenes convergen por (3) y Cauchy para las colas antes de tomar límites. En particular el límite sesgado tiene masa uno por el teorema de los números primos. También los tres límites tienen un momento exponencial de la raíz por las cotas del §4 y la misma comparación puntual.

Sea Z la mezcla binomial con parámetro $1/2$ basada en la ley límite de $Q'$. Aplicar (5) a
$$
  c_n=\lim\mathbb E[(R-\alpha)\mathbf1_{Q=n}]-(1-\alpha)\Pr(Z=n).
$$
Se cumplen las condiciones de signo por (6) y $d_0=0$. Por tanto
$$
 \lim\mathbb E[(R-\alpha)\mathbf1_{Q\le K}]
    \ge(1-\alpha)\Pr(Z\le K)\ge(1-\alpha)\Pr(Z=0)>0.
$$
Por Cauchy queda una proporción positiva en que $R>\alpha$ y $Q\le K$. La subsucesión inicial era arbitraria. No se usó ninguna cota inferior para el número de parejas, ni su intensidad prevista según Hardy–Littlewood.

Cada media en (6) puede escribirse usando sólo familias de j parejas disjuntas y, en un término, un desplazamiento primo adicional. Las colisiones que se descartan tienen esperanza $o(1)$ para cada j fijo. Para el término con R se usa el mismo conteo de componentes de §3, distinguiendo si el desplazamiento adicional ya estaba elegido, en cuyo caso se gana directamente $1/L$ por la normalización. Un desplazamiento nuevo añade una posición libre, un factor de primalidad y la normalización $L/m$, cuyo producto cuesta $O(1)$ con t fijo antes de sumar por los tipos restantes.
