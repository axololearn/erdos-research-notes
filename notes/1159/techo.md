# Tope universal con resto acotado

**[Corrección de atribución](frontera.md).** Juan Rusakiewicz ya anunció esta forma de cota superior con una constante explícita. Su preprint no había sido verificado por el portal.

29 de diciembre de 2026 UTC. Prueba candidata de IA para [Erdős 1159](fuentes.md). Se usan el [recorte inicial](haces.md), los [relojes compensados](relojes.md) y sus [dos modos de selección](grupos.md). El último paso sigue [el argumento del lema local](movil.md#5-últimos-puntos-por-el-lema-local).

## Teorema

Para una constante absoluta A, en todo plano proyectivo de orden q suficientemente grande existe un conjunto S de puntos de tamaño
$$
                  q(\log q-\log\log q)+O(q)
$$
que cumple en cada recta L
$$
             1\le |S\cap L|\le
       \left\lceil \mathrm e\log q-(\mathrm e+\tfrac12)\log\log q+A\right\rceil .
$$
Todos los logaritmos son naturales. El problema del tope constante sigue abierto.

La idea para eliminar el resto creciente del [objetivo móvil](movil.md) tiene dos partes. Se controla la distribución completa de cada carga contra las funciones convexas crecientes. Esto conserva el factor de Stirling en las sucesivas capas. Cuando el margen de una recta es uno, la capa se acorta ligeramente. Así sólo se pagan pérdidas sumables por las rectas muy cercanas al tope.

## 1. Recorte

Usar los parámetros de [grupos](grupos.md)
$$
 x=\log q,\quad y=\log x,\quad z=\log y,\quad h=\lceil100y/z\rceil,
                  \quad\Delta=q+1,\quad v=q^2+q+1.
$$
Fijar además
$$
 \begin{aligned}
 m&=\lceil2y\rceil,\qquad d=16,\qquad \mu=x-3y+B,\\
 k&=\lceil\mathrm e x-(\mathrm e+\tfrac12)y+A\rceil,\qquad
 k_i=k-d-8-m+i\qquad(0\le i\le m).
 \end{aligned}                                                       \tag{1}
$$
Se eligen primero una constante $c>0$ suficientemente pequeña en función de las constantes absolutas de grupos, después B suficientemente grande y por último A suficientemente grande. Ninguna depende de q.

Elegir T con probabilidad $\mu/\Delta$ por punto, independientemente. Aplicar [haces, §2](haces.md#2-recorte-por-cada-recta) al tope $k_0$ para obtener $U_0\subseteq T$. Llamar $B_0,D_0$ a las variables B y D de [haces, (2)](haces.md#1-selección-y-estimaciones). Para una recta fija y $J=|T\cap L|$, por la misma estimación de Stirling,
$$
  v\Pr(J=k_0)\ll v x^{-1/2}\exp((\mathrm e-1)\mu-k_0)
                  \ll_{A,B} q\exp((5-2\mathrm e)y)=o(q).             \tag{2}
$$
El cociente de masas al ascender desde $k_0$ es a lo sumo $1/2$ para q grande, luego $\mathbb E(xB_0+D_0)=o(q)$. En particular, con probabilidad $1-o(1)$ se cumple el evento F dado por
$$
       B_0\le q/x,\qquad D_0\le q,\qquad \big||T|-q\mu\big|\le q .
$$
Se ha usado también Chebyshev para el tamaño. Como el recorte retira a lo sumo $D_0$ puntos, en F se tiene $|U_0|=q\mu+O(q)$.

Escribir $M_i$ para el número de vacías en $U_i$. El argumento de [haces, (5) y (6)](haces.md#2-recorte-por-cada-recta), ahora con $(\mu/\Delta)(q/x)\le1$, da
$$
  \mathbb E[M_0\mathbf1_F]\le v\exp(-\mu+1)+v\Pr(J>k_0)
                 \le (\exp(1-B)+o(1))q x^3.                          \tag{3}
$$
Por tanto $F_0=F\cap\{M_0\le q x^5\}$ sigue teniendo probabilidad $1-o(1)$.

## 2. Capas y retirada de excesos

Para los conjuntos crecientes $U_i$ con topes $k_i$ poner
$$
       a_i(L)=|U_i\cap L|,\qquad \Phi_i=\sum_L4^{a_i(L)-k_i},
                      \qquad \alpha=(\mathrm e-2)/2 .
$$
En cada índice i, incluido el último, escribir $j=m-i$ y exigir
$$
                         \Phi_i\le c q x e^{-\alpha j}.               \tag{4}
$$
Llamar $G_i$ a la intersección de $F_0$ con estas condiciones hasta i inclusive. Para $0\le i<m$, fuera de $G_i$ tomar $U_{i+1}=U_i$. En $G_i$ aplicar condicionalmente al pasado el modo I de [grupos](grupos.md) con
$$
 T_i=1-\exp(-j-1),\qquad
 r_L=k_{i+1}-a_i(L),\qquad
 \mathcal J=\{L:r_L\le h\},\qquad
 \mathcal E=\{L:a_i(L)=0\}.
$$
En efecto $1\le j\le\lceil2y\rceil$ da $T_i\le1-x^{-4}$ para q grande. Cada $r_L\ge1$. Las vacías son ajenas al control y son a lo sumo $qx^5$ por monotonía. Además
$$
        |\mathcal J|\le4^h\Phi_i\le qx^2 .
$$
Los pesos del modo I son $j+1$ para capacidad uno y $O(4^{-r_L})$ para capacidades mayores por [relojes, §2](relojes.md#2-intensidades-y-exclusión-de-puntos). En particular
$$
   W_*\ll(1+j)\Phi_i,\qquad \sum_Lw_L^2\ll(1+j)^2\Phi_i .
$$
Por (4) basta elegir c pequeña para las dos hipótesis de grupos, (1), uniformemente en j.

De la lista de marcas descartar todas las que estén en alguna recta L con $m_L>r_L$, donde $m_L$ cuenta las marcas iniciales con multiplicidad. Formar $U_{i+1}$ añadiendo los puntos restantes a $U_i$. El tope es a lo sumo $k_{i+1}$. En las rectas de control nunca se supera la capacidad. En las restantes se dispone de dominación estocástica por $1+\operatorname{Pois}(2)$, incluso en las principales del modo II que se usará después, por [grupos, §6](grupos.md#6-marcas-en-una-recta-principal). Para $r=r_L>h$ se tiene condicionalmente
$$
              \mathbb E[m_L\mathbf1_{m_L>r}]
                 \ll (r+1)2^r/r!\le x^{-70}4^{-r}                    \tag{5}
$$
para q grande, absorbiendo también la constante implícita. La última cota se sigue de $h\log h=(100+o(1))y$ y del descenso de $(r+1)8^r/r!$ en ese rango. Así la esperanza de marcas descartadas está acotada por $x^{-70}\Phi_i=O(qx^{-69})$. Cada una toca a lo sumo $x^{20}$ rectas que estaban vacías al empezar, con lo que la retirada añade a lo sumo $O(qx^{-49})$ vacías en esperanza.

## 3. Distribución de las cargas

Para toda recta L y toda función convexa no decreciente f con esperanza finita a la derecha,
$$
              \mathbb E f(a_i(L))\le
                           \mathbb E f(\operatorname{Pois}(\mu+i)).   \tag{6}
$$
En efecto cada indicador Bernoulli inicial se puede sustituir, en este orden, por un Poisson independiente de la misma media. Basta la recta por los valores de f en 0 y 1, que queda por debajo en los demás enteros no negativos. Las sustituciones son sucesivas pues promediar tras añadir una variable independiente conserva la convexidad y la monotonía. El recorte sólo disminuye la carga. Dado el pasado hasta i, el incremento es cero si se omite la capa y en otro caso está acotado superiormente por $m_L$. Por grupos, (2), se puede sustituir ese incremento por un Poisson independiente de media $T_i\le1$, y después subir la media a uno. Esto demuestra (6) por inducción.

Para cada i tomar $f(s)=4^{s-k_i}$ hasta $k_i$, prolongada linealmente con pendiente dos por encima. Es convexa y creciente. Para un Poisson de media $\mu+i$, el cociente de masas al bajar desde $k_i$ es a lo sumo tres y al subir es a lo sumo $1/2$, uniformemente en i para q grande. Por dos series geométricas, una con el factor lineal, la esperanza de f no excede una constante absoluta por la masa en $k_i$. Dado que $a_i(L)\le k_i$ siempre, (6) da
$$
 \begin{aligned}
     \mathbb E\Phi_i
           &\ll v x^{-1/2}\exp((\mathrm e-1)(\mu+i)-k_i)\\
           &\le C q x\exp((\mathrm e-1)(B+1)+d+8-A-(\mathrm e-2)j).
 \end{aligned}                                                        \tag{7}
$$
La última cuenta usa $i=m-j$ y $m\le2y+1$. Por Markov y la suma de $e^{-\alpha j}$ sobre todos los $j\ge0$, basta A suficientemente grande, dados c y B, para que la probabilidad de violar alguna vez (4) sea menor que $1/20$. El uso del orden convexo es incondicional en (6) y (7), aun cuando la decisión de hacer una capa dependa de todo el pasado.

## 4. Vacías y tamaño tras las capas

En $G_i$, por grupos, (3), y (5) de esta nota, la esperanza condicional de $M_{i+1}$ es a lo sumo
$$
       M_i\exp\left(-T_i+O\big(c(1+j)e^{-\alpha j}+y/x\big)\right)
                              +O(q x^{-49}).                           \tag{8}
$$
Como $G_{i+1}\subseteq G_i$, al multiplicar por la indicadora de $G_i$ y tomar esperanzas se obtiene la misma recurrencia superior para $\mathbb E[M_i\mathbf1_{G_i}]$. Las correcciones en el exponente tienen suma $O(1)$ independiente de A y B. Lo mismo sucede con $\sum_i(1-T_i)$. Por (3) y $m\ge2y$,
$$
       \mathbb E[M_m\mathbf1_{G_m}]
                  \le (C'\exp(1-B)+o(1))qx .                         \tag{9}
$$
Dada la constante $\kappa$ del modo II, tomar B grande para que la probabilidad de $G_m\cap\{M_m>\kappa qx\}$ sea menor que $1/20$.

En todas las etapas se tiene $|U_i|=O(qx)$ por suma de las cargas acotadas por $k_i$ sobre todas las rectas y división por $\Delta$. Por el modo I el número de puntos distintos nuevos antes de las retiradas es $qT_i+O(q/y)$ en cada capa ejecutada, salvo probabilidad condicional $o(y^{-3})$. Las retiradas alcanzan $q/y$ con probabilidad a lo sumo $O(y x^{-69})$ en cada una. La unión sobre las m etapas falla con probabilidad $o(1)$. Por (7) y (9) se puede fijar un resultado en $G_m$ con
$$
 |U_m|=q(\mu+m)+O(q)=q(x-y)+O(q),\quad
           M_m\le\kappa qx,\qquad \Phi_m\le c qx .                    \tag{10}
$$

## 5. Dos selecciones más

Comenzar con $V=U_m$, $a=k_m$. En cada una de dos etapas poner $n_L=|V\cap L|$, $\Phi=\sum_L4^{n_L-a}$ y usar el modo II con
$$
   \mathcal H=\{L:n_L=0\},\quad M=|\mathcal H|,\quad
   r_L=a+4-n_L,\quad\mathcal J=\{L:r_L\le h\},\quad
                                 \mathcal E=\varnothing .
$$
Las capacidades de control son al menos cuatro y las principales quedan fuera de $\mathcal J$. Se dispone de $M\le\kappa qx$ por (10) y monotonía. Las demás condiciones se siguen de $|\mathcal J|\le4^h\Phi$, $\sum_{\mathcal J}4^{-r_L}\le\Phi$ y la pequeñez de c, precisada abajo.

Retirar los excesos como en §2 y añadir el resto a V. El nuevo tope es $a+4$. Para el número de vacías $M'$ y el potencial $\Phi'$ correspondientes se tiene
$$
    \mathbb E M'\ll M/x+\sqrt{qM/x}+x^{-50}\Phi,\qquad
    \mathbb E\Phi'\le 4\mathrm e^6\Phi .
$$
La primera usa grupos, (5), más (5) de esta nota y el grado en las principales de a lo sumo $x^{20}$ por punto elegido. La segunda usa $\mathbb E4^{m_L}\le4\mathrm e^6$ en todas las rectas por grupos, (2) y §6. Además se añaden $O(q)$ puntos en esperanza. Por Markov fijar una realización que no supere cuatro veces cada cota. Basta haber elegido $16\mathrm e^6 c\le\kappa$ para que también en la segunda etapa se cumplan las condiciones de entrada. Tras la primera $M'=O(q)$ y tras la segunda hemos llegado a
$$
          a=k-d,\quad M=O(q/\sqrt{x}),\quad
                \Phi=O(qx),\quad |V|=q(x-y)+O(q).                    \tag{11}
$$

## 6. Cierre

Elegir un punto uniforme independientemente en cada recta vacía. Para cada L y cada elección de $r_L=k-|V\cap L|\ge d$ rectas vacías distintas, todas diferentes de L, prohibir el evento de que esas rectas elijan su intersección con L. Evitarlos basta para el tope k, incluida una posible elección propia de L. Con $\sigma=M/\Delta$, la suma de las probabilidades de los eventos que involucran una variable dada es a lo sumo
$$
   \frac1\Delta\sum_L\frac{\sigma^{r_L-1}}{(r_L-1)!}
       \le \frac{4\Phi}{\Delta}(4\sigma)^{d-1}=O(x^{-13/2}).
$$
Se usa $\sum_L4^{-r_L}\le\Phi$ y (11). Cada evento implica a lo sumo $k=O(x)$ variables, por lo que la suma sobre sus vecinos es $o(1)$. El [lema local con pesos dobles de las probabilidades](movil.md#5-últimos-puntos-por-el-lema-local) permite evitar todos los eventos. Si no quedaban vacías, este paso se omite. En ambos casos se añaden a lo sumo M puntos, lo que conserva el tamaño prometido. $\square$
