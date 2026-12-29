# Una capa con capacidades distintas mediante relojes compensados

29 de diciembre de 2026 UTC. Prueba candidata de IA para el paso de selección en cualquier plano proyectivo. Se usan solamente las incidencias, sin grupo de automorfismos. La idea es reservar el margen individual de cada recta importante, en vez de impedir en todas ellas un segundo punto. Un intento puede consumir margen sin añadir punto. El coste de esos intentos se estima globalmente en las rectas que se desea cubrir.

## 1. Lema

En un plano de orden q escribir
$$
 x=\log q,\qquad y=\log x,\qquad z=\log y,\qquad
 \Delta=q+1,\qquad v=q^2+q+1,\qquad h=\lceil 100y/z\rceil.
$$
Sea $\mathcal J$ una familia de rectas con capacidades enteras $1\le r_L\le h$, y sea $\mathcal E$ otra familia de rectas, sin necesidad de que sea disjunta de la primera. Suponer, con constantes acotadas independientemente de q, que
$$
     \sum_{L\in\mathcal J}4^{-r_L}=O(q x/y^4),
         \qquad |\mathcal E|\le q x^5.                              \tag{1}
$$
Entonces para q suficientemente grande hay un proceso de selección de puntos que da una lista W, permitiendo repeticiones, con las siguientes propiedades. Escribir $m_L$ para el número de elementos en L con multiplicidad.

* $m_L\le r_L$ para $L\in\mathcal J$. Cada punto elegido está en a lo sumo $x^{20}$ rectas de $\mathcal J\cup\mathcal E$.
* Si $L\notin\mathcal J$, $m_L$ está dominado estocásticamente por una variable Poisson de media uno y
$$
                 \Pr(m_L=0)\le \mathrm e^{-1}+O(y^{-3}).               \tag{2}
$$
* Para $1\le t\le4$ se tiene en todas las rectas
$$
                   \mathbb E t^{m_L}\le \exp(t-1).
                                                                         \tag{3}
$$
* Para una familia $\mathcal H\subseteq\mathcal J$ con capacidad uno en sus M rectas, la esperanza del número de ellas sin elegir es
$$
                    O\big(M/x+\sqrt{q M/x}\big).               \tag{4}
$$
* Si $U$ es un conjunto fijo de tamaño $O(qx)$, con probabilidad $1-o(y^{-3})$ se eligen $q+O(q/y)$ puntos distintos fuera de U, y la esperanza de la longitud de la lista es $O(q)$.

## 2. Intensidades y exclusión de puntos

Para entero $a\ge1$, usar un proceso Poisson de intensidad uno $N(u)$ y escribir
$$
    G_a(u)=\mathbb E\min(N(u),a).
$$
Su derivada es $\Pr(N(u)<a)>0$, como se obtiene derivando la suma finita para $a-G_a(u)$. Para $0\le t\le T=1-x^{-4}$ poner
$$
     \Lambda_a(t)=G_a^{-1}(t),\qquad
     \theta_a(t)=\Pr(N(\Lambda_a(t))<a),\qquad
     \lambda_a(t)=\Lambda_a'(t)=1/\theta_a(t).
$$
Así, $\theta_1(t)=1-t$. Para $a\ge2$, $\Lambda_a(t)\le2$ porque $G_2(2)=2-4\exp(-2)>1$. En particular $\lambda_a\le x^4$ para q grande en todos los casos. Escribir $\theta_L,\lambda_L,\Lambda_L$ con el subíndice $r_L$ correspondiente. Para las rectas de $\mathcal J$ tomar pesos
$$
                 w_L=-\log\theta_L(T)\le4y.
$$
Si $a=r_L\ge2$, se tiene $w_L\le \mathrm e^2 2^a/a!$ por el momento binomial de Poisson y $\theta_a\ge\exp(-2)$. Por tanto $w_L=O(y4^{-r_L})$ uniformemente y por (1)
$$
       W_*=\sum_Lw_L=O(qx/y^3),\qquad
                       \sum_Lw_L^2=O(qx/y^2).                         \tag{5}
$$

Fijar $\gamma=1/100$. Retener los puntos P que cumplan ambas condiciones
$$
  \sum_{L\in\mathcal J:P\in L}w_L\le\gamma x,\qquad
   |\{L\in\mathcal J\cup\mathcal E:P\in L\}|\le x^{20}.
$$
Llamar D a los puntos no retenidos y $\rho_L=1-|D\cap L|/\Delta$. Se tiene
$$
                      1-\rho_L=O(y^{-3}),\qquad |D|=O(q^2/x).         \tag{6}
$$
En efecto $4^h=x^{o(1)}$ y así $|\mathcal J|\le qx^2$ para q grande. En cada recta, al sumar los grados ponderados de sus puntos se obtiene como máximo $W_*+4qy$, y al sumar los no ponderados se obtiene como máximo $qx^5+qx^2+q$, por la intersección única. Esto prueba la primera cota y se obtiene la segunda para el descarte no ponderado por incidencias globales. Para el otro descarte, los grados ponderados tienen media $\Delta W_*/v=o(x)$ y suma de cuadrados de las desviaciones a lo sumo $q\sum_Lw_L^2$. La identidad sale expandiendo y usando una intersección por pareja. Aplicar (5) prueba (6).

En particular, para cualquier familia de M rectas,
$$
   \sum_{L\in\mathcal H}(1-\rho_L)
       \le \Delta^{-1}\left(|D|\Delta M/v+\sqrt{|D|qM}\right)
       =O(M/x+\sqrt{qM/x}).                                          \tag{7}
$$
Se aplicó Cauchy a los grados no ponderados de $\mathcal H$ en D y la misma identidad de varianza.

## 3. Proceso en tiempo continuo

Cada $L\in\mathcal J$ tiene un contador inicialmente cero, activo hasta alcanzar $r_L$. Un punto retenido está disponible mientras estén activos todos los contadores de sus rectas de $\mathcal J$. A cada recta L, pertenezca o no a $\mathcal J$, asociar
$$
  A_L(t)=\frac1\Delta\sum_{\substack{P\in L\\P\notin D}}
        \ \prod_{\substack{K\in\mathcal J:\ P\in K\\K\ne L}}
                 \frac{\mathbf1_{\{K\ \mathrm{activa}\}}}{\theta_K(t)} .
                                                                         \tag{8}
$$
Excluir a la propia L del producto es esencial. Cada producto de factores recíprocos para P, incluso incluyendo L, es a lo sumo $q^\gamma$ por la elección de los puntos. Tomar $\eta=q^{-1/10}$. Detener el proceso ante la primera desviación $|A_L-\rho_L|\ge\eta$ en alguna recta, declarando fallo. Si hay fallo, al final se devuelve la lista vacía.

Antes de la detención, cada P disponible emite una marca real a intensidad
$$
               \frac1{\Delta(1+\eta)}
                     \prod_{K\in\mathcal J:\ P\in K}\theta_K(t)^{-1}.    \tag{9}
$$
Se añade P a la lista y se incrementan **todos** sus contadores de $\mathcal J$ en uno. Se permiten repeticiones. Para L activa la tasa de estas marcas en L es $\lambda_L(t) A_L(t)/(1+\eta)$. Añadir marcas ficticias que incrementen sólo ese contador, sin elegir punto, hasta completar la intensidad $\lambda_L(t)$. La diferencia es no negativa por la regla de parada. Para L fuera de $\mathcal J$ la tasa real en L es $A_L(t)/(1+\eta)\le1$.

Son tasas de transición dependientes del tiempo y del estado justo antes del salto. Pueden realizarse por un solo reloj Poisson dominante, eligiendo el tipo de salto proporcionalmente a su tasa y dejando sin efecto la probabilidad restante. Una cota determinista para la tasa total es $q^{1+2\gamma}$ para q suficientemente grande. En efecto las tasas reales suman a lo sumo $v q^\gamma/\Delta$ y las ficticias a lo sumo $|\mathcal J|x^4$. En particular no hay acumulación de saltos.

## 4. Concentración uniforme de las tasas

Fijar una recta L y un tiempo final determinista $t_0\in[0,T]$. Para cada $K\in\mathcal J$ con contador $c_K(s)$ a tiempo $s\le t_0$, escribir
$$
 f_K(s,c)=\Pr\big(\operatorname{Pois}(\Lambda_K(t_0)-\Lambda_K(s))
                                   <r_K-c\big).
$$
Es cero para $c\ge r_K$. Considerar el observable $Z(s)$ dado por (8) reemplazando cada factor por
$$
                           f_K(s,c_K(s))/\theta_K(t_0).
$$
Su valor inicial es $\rho_L$ y en $t_0$ vale $A_L(t_0)$ si el proceso sigue entonces. Se detiene, incluido el reloj s del observable, en el instante de fallo si éste ocurre antes.

Las derivadas satisfacen
$$
 \partial_s f_K(s,c)=\lambda_K(s)\big(f_K(s,c)-f_K(s,c+1)\big).
$$
Así la derivada temporal de Z se compensa por los cambios esperados si cada salto que afecta a varios factores en un producto se calcula por suma de cambios individuales, dejando en cada cambio los demás factores en su valor previo. Esto usa la intensidad total exacta de cada contador activo, incluida la parte ficticia. Para los inactivos ambos cambios son cero.

En el sumando de un punto P sólo la marca real del **propio P** puede alterar a la vez dos factores. Una marca ficticia afecta como máximo a uno y una marca de otro punto pertenece a una única recta por P. La tasa real en P es a lo sumo $q^\gamma/\Delta$. Antes de promediar sobre los P de L, la discrepancia de salto entre el producto real y la cuenta por variaciones individuales es a lo sumo $(1+x^{20})q^\gamma$. Así, para Z, el valor absoluto de la deriva, es decir la derivada temporal más la suma de las tasas por los cambios, es a lo sumo
$$
                         (1+x^{20})q^{2\gamma}/\Delta.                 \tag{10}
$$
Además cada salto de Z tiene magnitud a lo sumo $a=x^{20}q^\gamma/\Delta$. Una marca real toca a lo sumo $x^{20}$ contadores, cada uno de una recta diferente de L sólo puede afectar a su punto de intersección con L, y el de L queda fuera de (8). Una ficticia satisface el mismo límite.

Para detallar la concentración, restar de $Z(s)-Z(0)$ la integral de su deriva hasta s o la parada y llamar R al resultado. Para ambos signos y $0<u\le1/a$ se tiene
$$
        \mathbb E\exp(\pm uR(s))\le
                          \exp\big(s u^2 q^{1+2\gamma} a^2\big).
$$
En efecto la parte lineal del cambio infinitesimal se anula al compensar la deriva. La parte restante de cada salto viene acotada por $u^2a^2$ veces la exponencial anterior, pues $e^v-1-v\le v^2$ para $|v|\le1$. Integrar la desigualdad diferencial da la cota. También se obtiene aplicando la fórmula del generador al observable exponencial antes de la parada, con compensación adicional $-u^2q^{1+2\gamma}a^2$ en el exponente, y manteniéndolo constante al detenerse. Todas las tasas y los observables usados son acotados para q fijo y sólo se considera tiempo a lo sumo uno.

Por (10) la corrección integrada es $o(\eta)$. Con $u=q^{1/2}$, $ua<1$ y $u^2 q^{1+2\gamma}a^2=O(x^{40}q^{4\gamma})=o(u\eta)$. En consecuencia
$$
                  \Pr\{|Z(t_0)-\rho_L|\ge\eta/2\}
                             \le 2\exp(-q^{1/3})                       \tag{11}
$$
para q grande, también con el valor detenido.

Tomar una malla de $[0,T]$ de separación a lo sumo $q^{-2}$ con $O(q^2)$ tiempos incluyendo T. Si se detiene por fallo en s, elegir el primer $t_0\ge s$ de la malla y una recta infractora. El Z detenido en s difiere de $A_L(s)$ en $o(\eta)$. En efecto cada factor numerador difiere de la indicadora actual a lo sumo $x^4(t_0-s)$ por la media Poisson futura. Para el denominador, $|(\log\theta_K)'|\le x^8$ por derivación y $\theta_K^{-1},\lambda_K\le x^4$. El error por telescopaje de cada producto está acotado por $O(q^\gamma x^{28}(t_0-s))$. El mismo cálculo sirve para una parada por salto. Una unión de (11) para las rectas y la malla acota la probabilidad de fallo por $\exp(-q^{1/4})$.

## 5. Distribución de la capa

En una recta ajena a $\mathcal J$ las marcas reales, incluso antes de descartar la lista por fallo, tienen tasa a lo sumo uno. Esto da la dominación por Poisson de media uno, por ejemplo adelgazando un reloj de tasa uno para los sucesos en esa recta concreta. Antes de un fallo la tasa también está acotada inferiormente por $(\rho_L-\eta)/(1+\eta)$. Continuando artificialmente con esta tasa después del fallo y pagando por su probabilidad se obtiene (2) por (6) y la elección de T.

Cada contador en $\mathcal J$ se puede continuar artificialmente, en caso de parada, con la misma intensidad prescrita hasta saturarse. Marginalmente el contador continuado al tiempo T tiene la ley de $\min(\operatorname{Pois}(\Lambda_a(T)),a)$ con $a=r_L$, porque cada salto lo incrementa en uno hasta el tope. No se necesita independencia entre contadores. Para $t\ge1$ el momento exponencial de esta variable es a lo sumo $\exp((t-1)T)$. Para comprobarlo, comparar su masa con la de Poisson de media T. Ambas medias son T. Hasta $a-1$ la razón de las masas es creciente por $\Lambda_a(T)\ge T$. En a la razón sólo aumenta respecto de la que habría sin truncar y después es cero. La diferencia de masas tiene, omitiendo ceros, signos negativos, positivos y negativos en ese orden. Para una función convexa, restar la recta secante que corta su gráfica en los dos cambios de signo, interpolando entre enteros si hace falta. El producto de la diferencia de masas por el resto es no positivo en cada entero y la parte afín tiene suma nula. Esto prueba la comparación, aplicándola a $j\mapsto t^j$. Las marcas reales de la lista devuelta están dominadas por el contador continuado. Así vale (3).

Para una recta de capacidad uno, la marca que la llena antes de un fallo es ficticia con proporción de intensidad a lo sumo $1-\rho_L+2\eta$. Al integrarla mientras esté activa, el número esperado de tales marcas ficticias es a lo sumo esa misma cantidad, pues como máximo hay una marca, real o ficticia. La probabilidad de no recibir ninguna en el contador continuado es $1-T=x^{-4}$. Al sumar sobre $\mathcal H$, añadir la probabilidad de fallo por recta y aplicar (7) se obtiene (4).

Finalmente, al sumar tasas reales en las rectas y dividir por $\Delta$, se cuentan exactamente las tasas reales por punto. Antes de la parada son en total
$$
                       q(1+O(y^{-3})),
$$
usando (6) en las rectas fuera de $\mathcal J$, y a lo sumo $|\mathcal J|x^4/\Delta$ como contribución de las demás. De ahí la cota de esperanza, y por comparación con relojes de tasas constantes por arriba y por abajo, probabilidad $1-o(y^{-3})$ de obtener $q+O(q/y)$ marcas, pagando aparte el fallo. Esto último se sigue incluso por Chebyshev para esos relojes. Hasta llegar a $2q$ marcas la tasa de elegir en U o repetir un punto anterior es $O((|U|+2q)q^\gamma/\Delta)=O(xq^\gamma)$. Markov al umbral $q/y$ y la cota de la longitud prueban la última afirmación. $\square$
