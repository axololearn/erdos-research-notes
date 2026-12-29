# Objetivo móvil y segundo término del tope universal

29 de diciembre de 2026 UTC. Prueba candidata para [Erdős 1159](fuentes.md). Se emplean [el recorte por haces](haces.md), [la selección por capas](capas.md) y [el empaquetamiento](empaquetamiento.md). Todos los logaritmos son naturales.

## Teorema

Para todo plano proyectivo finito de orden q suficientemente grande hay un conjunto de puntos S de tamaño
$$
                  q(\log q-\log\log q)+O(q)
$$
que corta cada recta L en
$$
  1\le |S\cap L|\le
      \mathrm e\log q-(\mathrm e+1/2)\log\log q+
           O\!\left(\frac{\log\log q}{\log\log\log q}\right).         \tag{1}
$$
No se resuelve la cuestión de un tope constante. Frente a [la versión de una sola selección inicial](segundo.md) se ahorra asintóticamente otro $\log\log q$ en el tope.

Escribir
$$
    x=\log q,\quad y=\log x,\quad z=\log y,\quad
    \Delta=q+1,\quad v=q^2+q+1,\quad \rho=4 .
$$
La primera selección deja del orden de $q x^3$ rectas vacías como cota superior. En las $\lceil2y\rceil$ capas siguientes se quiere que la fracción que queda vacía decaiga por un factor próximo a $1/\mathrm e$ cada vez. Se limita a uno el incremento por capa en las rectas próximas al techo móvil. El resto del argumento baja el número de vacías desde $O(q x)$ hasta una cantidad suficientemente menor que q para elegir los últimos puntos con el lema local.

## 1. Selección inicial

Fijar
$$
 \begin{split}
 m&=\lceil 2y\rceil,\qquad h=\lceil10y/z\rceil,\qquad d=\lceil z\rceil,\qquad
       \mu=x-3y+30,\\
 k&=\lceil\mathrm e x-(\mathrm e+1/2)y+200y/z\rceil,\\
 k_i&=k-d-128-m+i\quad(0\le i\le m).
 \end{split}                                                          \tag{2}
$$
Elegir T con ensayos independientes de probabilidad $p=\mu/\Delta$ por punto. Aplicar el [recorte de haces, §2](haces.md#2-recorte-por-cada-recta) al tope $k_0$, produciendo $U_0$ de tope $k_0$. Usar las variables B y D de [haces, (2)](haces.md#1-selección-y-estimaciones). Si $J=|T\cap L|$ y el entero j cumple $j=\mathrm e x+O(y)$, entonces
$$
                 \Pr(J=j)\ll x^{-1/2}\exp((\mathrm e-1)\mu-j).          \tag{3}
$$
En efecto la estimación binomial por Stirling de esa nota da $O(x^{-1/2})\exp(-\mu-j\log(j/(\mathrm e\mu)))$. Usar $j\log(j/(\mathrm e\mu))\ge j-\mathrm e\mu$. En particular
$$
    v\Pr(J=k_0)\ll q\exp((5-2\mathrm e)y-200y/z+d)=o(q).
$$
El cociente de probabilidades al avanzar un paso por encima de $k_0$ es a lo sumo $1/2$ para q grande. Por suma geométrica $\mathbb E(xB+D)=o(q)$.

Sea $M_i$ la cantidad de rectas vacías en $U_i$, para los conjuntos que construiremos. El argumento de [haces, (5) y (6)](haces.md#2-recorte-por-cada-recta), con el mismo evento $B\le q/x$, da
$$
     \mathbb E[M_0\mathbf1_{B\le q/x}]
           \le v\exp(-\mu+1)+v\Pr(J>k_0)
           \le (e^{-29}+o(1))q x^3.                                 \tag{4}
$$
Aquí $p q/x\le1$ para q grande. Con probabilidad $1-o(1)$ se tiene $B\le q/x$, $D\le q$ y $\big||T|-q\mu\big|\le q$ por Markov y Chebyshev.

## 2. Capas con tope creciente

Dados $U_i$ de tope $k_i$ y $a_i(L)=|U_i\cap L|$, poner
$$
             \Phi_i=\sum_L\rho^{a_i(L)-k_i},\qquad
             \mathcal J_i=\{L:k_i-a_i(L)\le h\}.
$$
Usar como condición de paso
$$
                         \Phi_i\le q x\exp(-100 y/z).                   \tag{5}
$$
Si falla, omitir esa capa tomando $U_{i+1}=U_i$. Si vale, $|\mathcal J_i|\le\rho^h\Phi_i\le q x/y^{12}$ para q grande. Aplicar el [lema de capas](capas.md) con esa familia y elecciones nuevas conforme a su ley, dado todo lo anterior. Denotar la selección por W. Llamar $m_L=|W\cap L|$ y $r_L=k_{i+1}-a_i(L)$.

Borrar de W todos los puntos en toda recta con $m_L>r_L$. Denotar el resto por $W'$ y tomar $U_{i+1}=U_i\cup W'$. Las rectas de $\mathcal J_i$ nunca provocan un borrado, pues $m_L\le1$ en ellas y $r_L\ge1$. El nuevo conjunto tiene tope $k_{i+1}$, aun si se repiten puntos de $U_i$.

**Control de (5).** Para $t\in\{\mathrm e,4\}$, el incremento de $a_i(L)$ es a lo sumo $\min(k,m_L)$ cuando se usa una selección. Por (1) del lema de capas, la esperanza condicional de $\binom{m_L}j$ no supera $(1+O(x^{-3}))/j!$ para $1\le j\le k\le\lceil4x\rceil$. Por expansión binomial
$$
        \mathbb E[t^{a_{i+1}(L)-a_i(L)}\mid\text{historial}]
              \le\exp(t-1+O(x^{-3})).
$$
Vale igualmente en una capa omitida. Iterando, como $a_0(L)\le J=|T\cap L|$, para cualquier j en el soporte de J,
$$
     \mathbb E[t^{a_i(L)}\mid J=j]\le t^j\exp((t-1)i+O(ix^{-3})).
$$

Separar tres rangos para acotar $\mathbb E 4^{a_i(L)-k_i}$.

* Si $j>k_i$, usar que el peso es a lo sumo uno y la probabilidad de este rango es $O(\Pr(J=k_i))$.
* Si $k_i-20y\le j\le k_i$, usar $4^{a_i(L)-k_i}\le\mathrm e^{a_i(L)-k_i}$, y (3) para cada j. El resultado por cada sumando es $O(x^{-1/2})\exp((\mathrm e-1)(\mu+i)-k_i)$.
* Si $j<k_i-20y$, utilizar directamente $t=4$. Entonces $4^{j-k_i}\le\exp(j-k_i-20(\log4-1)y)$. Como $\mathbb E\exp J\le\exp((\mathrm e-1)\mu)$, el total de este rango también es $O(x^{-1/2})\exp((\mathrm e-1)(\mu+i)-k_i)$, usando $20(\log4-1)y-(4-\mathrm e)i>y/2$.

Multiplicando por v y usando que $(\mathrm e-1)(\mu+i)-k_i$ crece con i, se obtiene uniformemente
$$
    \mathbb E\Phi_i
      \ll vyx^{-1/2}\exp((\mathrm e-1)(\mu+m)-k_m)
      \ll q x y\exp(-200y/z+d).
$$
Markov y unión muestran que (5) vale para todos los índices, incluido m, con probabilidad $1-o(1)$.

## 3. Vacías y tamaño después de las capas

En una capa aplicada, si $P\in L$ y $r=r_L$,
$$
                \Pr(P\in W,\ m_L>r\mid\text{historial})
                           \le\frac{2}{\Delta r!}.                    \tag{6}
$$
En efecto, se eligen r puntos adicionales de L y se usa (1) del lema de capas con $r+1\le k+1$. Sólo interesan las rectas fuera de $\mathcal J_i$, donde $r>h$. Para todo $r>h$ y q grande,
$$
                    1/r!\le x^{-7}\rho^{1-r},                          \tag{7}
$$
porque $\rho^{h}/h!=x^{-10+o(1)}$ y la razón decrece. Por (6) y (7), el número esperado condicional de puntos borrados es a lo sumo $2x^{-7}\Phi_i$. Para estimar el efecto en la cobertura, escribir $b_P$ para el número de rectas vacías en $U_i$ por P. Para **cada** L se tiene
$$
                     \sum_{P\in L} b_P\le M_i+q,
$$
pues cada vacía distinta de L aporta una y L, si es vacía, aporta $q+1$. Luego la pérdida esperada en cobertura al borrar puntos de W es a lo sumo $2x^{-7}(M_i+q)\Phi_i/\Delta$. Las vacías no pertenecen a $\mathcal J_i$, de modo que (2) del lema de capas y (5) dan
$$
     \mathbb E[M_{i+1}\mid\text{historial}]
        \le (e^{-1}+O(y^{-9}))M_i+O(q x^{-6}).                         \tag{8}
$$

Sea $G_i$ el evento de $B\le q/x$ y (5) para los índices de cero hasta i inclusive. Multiplicar (8) por el indicador de $G_i$ y usar $G_{i+1}\subseteq G_i$ en el lado izquierdo después de promediar. Como $m=\lceil2y\rceil$, iterar con (4) da
$$
              \mathbb E[M_m\mathbf1_{G_m}]
                    \le(e^{-29}+o(1)) q x .
$$
Tomar $K=2^{\lfloor\log_2(x/100)\rfloor}$ como en [empaquetamiento](empaquetamiento.md). Como $K>x/200$, la probabilidad de $M_m>qK/16$ conjuntamente con $G_m$ es menor que $1/10$.

Con probabilidad $1-o(1)$ se tiene además que cada capa aplicada añade $q+O(q/y)$ puntos nuevos. En efecto, para $|W|$ usar la media y varianza del lema de capas y Chebyshev, con probabilidad de excepción $O(y^{-8})$ por capa. Por (1) de ese lema la esperanza condicional de $|W\cap U_i|$ es $O(|U_i|/\Delta)=O(x)$, contando incidencias de $U_i$ con el tope de orden x. La esperanza de borrados se acotó por $2x^{-7}\Phi_i\le 2q x^{-6}$. Aplicar Markov al umbral $q/y$ y sumar sobre las $O(y)$ capas. Por tanto puede fijarse una realización con
$$
    |U_m|=q(x-y)+O(q),\qquad M_m\le qK/16,\qquad
             \Phi_m\le q x\exp(-100y/z).                              \tag{9}
$$
Para el tamaño se usó que $|T\setminus U_0|\le D\le q$ y que en $G_m$ se aplicaron todas las capas.

## 4. Dos empaquetamientos con plazas reservadas

En cada una de las dos etapas siguientes hay un conjunto actual V con tope a, inicialmente $V=U_m$, $a=k_m$. Escribir $n_L=|V\cap L|$, $\Phi=\sum_L\rho^{n_L-a}$ y $\mathcal H$ para sus M rectas vacías. Subir el tope a $a+64$ y tomar
$$
                  \mathcal J=\{L:a+64-n_L\le h\}.
$$
Esta familia es disjunta de $\mathcal H$ y de tamaño a lo sumo $\rho^h\Phi$. En ambas etapas se tendrá $\Phi\le C q x\exp(-100y/z)$ con C absoluta, de modo que $|\mathcal J|\le q x\exp(-80y/z)$. La hipótesis $M+|\mathcal J|\le qK/8$ del [lema de empaquetamiento](empaquetamiento.md) se cumple por (9) y después porque M bajará a $O(q)$.

En esa prueba, antes de simplificar la estimación de cobertura, se obtiene
$$
      \mathbb E |\{L\in\mathcal H:L\cap W=\varnothing\}|
               \le 2M/x+24(M+|\mathcal J|)/K.                          \tag{10}
$$
En efecto el número de incidencias perdidas en [§1, (2)](empaquetamiento.md#1-grafo-de-incidencias-auxiliar) se acota por $4q(M+|\mathcal J|)/K$ y se cobra cada una con probabilidad a lo sumo $6/\Delta$ en [§5](empaquetamiento.md#5-cobertura). Si $M=0$ se toma la selección vacía.

Añadir la selección W de ese lema después de quitar los excesos por encima de $a+64$, siempre retirando sólo puntos de W. Tal como en [segundo, §2](segundo.md#2-cubrir-las-vacías-y-controlar-los-excesos), la esperanza del número de puntos retirados es a lo sumo $x^{-4}\Phi$. Las rectas de $\mathcal J$ cumplen automáticamente el margen 64. En las demás, con margen $r=a+64-n_L>h$, el exceso esperado está acotado por $6^{r+1}/(r+1)!\le x^{-4}\rho^{-r}$. Cada punto retirado reabre a lo sumo K vacías de la etapa. La esperanza del número de vacías restantes es como máximo el lado derecho de (10) más $K x^{-4}\Phi$. La del nuevo potencial es a lo sumo $\exp(6(\rho-1))\Phi$ por la misma expansión truncada de [segundo](segundo.md). El tamaño esperado de W es a lo sumo $7q$.

Por Markov se puede tomar en cada etapa una realización que no supere cuatro veces cada una de esas tres cotas. Así la hipótesis sobre $\Phi$ se conserva ajustando la constante absoluta en cada paso. Después del primero quedan $O(q)$ vacías, y después del segundo, por (10), a lo sumo $q\exp(-50y/z)$ para q suficientemente grande. Denotar el conjunto resultante por V. Se ha llegado a
$$
    a=k-d,\qquad M\le q\exp(-50y/z),\qquad
      \Phi\le qx,\qquad |V|=q(x-y)+O(q).                               \tag{11}
$$

## 5. Últimos puntos por el lema local

Elegir independientemente un punto uniforme en cada una de las M rectas aún vacías. Para cada recta L poner $r_L=k-|V\cap L|\ge d$. Para cada elección de $r_L$ rectas vacías distintas y distintas de L formar el evento de que todas elijan su intersección con L. Tiene probabilidad $\Delta^{-r_L}$. Si no ocurre ningún evento, en L se suman a lo sumo $r_L-1$ por elecciones ajenas y a lo sumo uno por su propia elección, si corresponde. Esto basta incluso si los puntos elegidos coinciden.

Sea $\sigma=M/\Delta$. Si M es cero no se necesita este paso. Para una variable concreta, la suma de probabilidades de todos los eventos que la usan es a lo sumo
$$
      \frac1\Delta\sum_L\frac{\sigma^{r_L-1}}{(r_L-1)!}
           \le\frac{\rho\Phi}{\Delta}(\rho\sigma)^{d-1}=o(x^{-2}).     \tag{12}
$$
Para la desigualdad se usa $\sum_L\rho^{-r_L}\le\Phi$ y $\rho\sigma<1$. Para el último paso $d=\lceil z\rceil$ y $\log\sigma\le-50y/z$, luego $(\rho\sigma)^{d-1}\le\exp((-50+o(1))y)$. Cada evento usa a lo sumo $k\le4x$ variables. La suma de probabilidades de eventos vecinos, definidos por compartir una variable, es $o(1)$.

Para recordar el argumento del lema local, asignar a cada evento E la cantidad $b_E=2\Pr(E)<1$. Para q grande
$$
          b_E\prod_{F\sim E}(1-b_F)\ge\Pr(E)
$$
por la estimación de la suma. Por inducción sobre el tamaño de una lista de otros eventos, la probabilidad de E condicionada a evitar todos los de la lista no supera $b_E$. En efecto, al condicionar primero por los no vecinos, la probabilidad de E no cambia. El coste de condicionar además por los vecinos de la lista se acota dividiendo por el producto de sus $1-b_F$, al exponerlos sucesivamente y usar la inducción. Si no hay vecinos basta independencia. La misma inducción garantiza que las probabilidades condicionantes son positivas. Multiplicar las probabilidades de evitar cada evento dado que se evitaron los anteriores da una probabilidad positiva de evitar todos.

Fijar así los últimos puntos. La unión con V cumple (1) y el tamaño de (11) cambia en a lo sumo M. Esto concluye la prueba. $\square$
