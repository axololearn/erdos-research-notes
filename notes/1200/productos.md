# Dos factores en lugar de un número dependiente del denominador

30 de diciembre UTC. [Fuentes](frontera.md). Conservamos los parámetros de [racional §1](racional.md), sin imponer un r, y probamos que el número de posiciones sin cubrir es al menos
$$
                         \frac{N}{(\log N)^{2\log 2-1+o(1)}} .          \tag{1}
$$
Así pueden permitirse excepciones adicionales de coste $\le(\log N)^{1-2\log2-\epsilon}$ para cualquier $\epsilon>0$ fijo, a costa de tomar N suficientemente grande.

Usamos la observación de la [primera lectura](../review-1200-fraccion.md) de que el peso de cada conductor pequeño preserva el denominador $\varphi(q)$ y la de la [segunda lectura](../review-1200-centro.md) de conservar una variable grande para contar productos en la clase requerida. En el primer paso aplicamos también el cálculo de [Davis (2)](https://itsdavis.com/solved-conjectures/docs/erdos-ruzsa-research/) con el coste adicional de los primos de q.

## 1. La ley de dos factores

Tomar $r=2$ en racional, con $L=\log N$ y $Y=\sqrt{qN}$. La única estimación que usaba $r>B+2$ era la suma de conductores pequeños. Para los caracteres primitivos no principales de conductor $l\le L^H$, con H fijo arbitrario, tenemos
$$
                          \sum_\chi |S(\chi)|^2\ll Y^2 L^{-1+o(1)}.     \tag{2}
$$
En efecto, en la descomposición de racional §3 el corte de divisores en $Y/L^{H+3}$ se cambia por $Y/L^{2H+3}$. La parte de divisores pequeños contribuye por carácter a lo sumo $O(Y/L^{H+3})$, que se puede elevar al cuadrado y sumar sobre los $O(L^{2H})$ caracteres. La parte restante viene de coeficientes sobre $n\in I$ que en valor absoluto son a lo sumo
$$
               \sum_{m\mid n,\ m\le c_2 L^{2H+3}} h_0(n/m) .
$$
Poniendo $T=c_2 L^{2H+3}$, su norma cuadrada es
$$
   \le\sum_{m,m'\le T}\sum_{v\le c_2 Y/[m,m']}h_0(v)
            \ll Y L^{-1+o(1)} .
$$
Se usa que $v=n/[m,m']$ divide a $n/m$, el soporte de $h_0$ es cerrado respecto a divisores y $\sum_{m,m'\le T}1/[m,m']\ll(1+\log T)^3$ al separar el máximo común divisor. Todos los cortes de v tienen logaritmo comparable con L. Por la gran criba multiplicativa se obtiene (2).

En racional §4 el peso acumulado de cada carácter se acota por $O_K(1/\varphi(q))$. Así (2) cuesta $o(Z^2/\varphi(q))$. Para conductores mayores usar el mismo argumento de aquel apartado con $j=1$, $H>B+3$. Se deduce (3) de racional. Por su §5 hay al menos $NL^{-o(1)}$ parejas $(m_1,m_2)$ supervivientes. Todas tienen producto en la misma clase reducida módulo q.

## 2. El número de factores primos

Sea $\Omega(m)$ la cantidad de factores primos con multiplicidad y fijar $\epsilon>0$. Podemos restringir los dos factores a
$$
                          \Omega(m_i)\le(1+\epsilon)\log L.            \tag{3}
$$
Para $1<z<2$ fijo se tiene $\sum_{m\le x}z^{\Omega(m)}\ll_z x(\log(2x))^{z-1}$ al desarrollar por convolución con 1. En efecto los coeficientes en las potencias $p^k$ de la otra función multiplicativa son $z^k-z^{k-1}$, no negativos. La suma de sus recíprocos ponderados se estima por producto de Euler con término lineal $(z-1)/p$ y error $O_z(1/p^2)$.

Eligiendo z suficientemente próximo a uno para que $z-1-(1+\epsilon)\log z<0$, los m de I que incumplen (3) son $O(YL^{-\epsilon'})$ para algún $\epsilon'>0$. Elegido uno, el otro factor tiene una clase determinada módulo q y cuesta $O(Y/q)$. La pérdida es por tanto $O(NL^{-\epsilon'})$, despreciable.

Usaremos también
$$
 \sum_{\substack{m\le x\\m\equiv b\bmod s}}
         2^{-\Omega(m)}
       \ll \frac{x}{s\sqrt{\log(2x)}}\left(\frac{s}{\varphi(s)}\right)^{1/2}
                                                                    \tag{4}
$$
para $x\ge1$, $s\le\sqrt x$ y b coprimo con s. El peso es a lo sumo la probabilidad de que m no tenga factor entre los primos hasta $x^{1/20}$ que no dividen s si se seleccionan independientemente con probabilidad $1/2$. En la progresión correspondiente hay $x/s+O(1)$ términos y cada primo de prueba excluye una clase de índices. Aplicar para cada selección la criba superior de dimensión uno hasta $x^{1/20}$ con nivel $x^{1/4}$ y coste uno por resto. Esto da cota superior por una constante absoluta multiplicada por $x/s$ y por el producto de los $(1-1/p)$ seleccionados, absorbiendo los errores por Mertens. Al promediar aparece el producto de $(1-1/(2p))$ sobre todos los primos de prueba. Por Mertens y convergencia de la suma de cuadrados de recíprocos, este producto es
$\ll(\log(2x))^{-1/2}(s/\varphi(s))^{1/2}$. Los valores acotados de x se absorben en la constante. Para la criba superior aquí también basta completar las clases omitidas a primos pequeños como en reloj §1 y aplicar la cota lineal a la progresión de índices.

## 3. Colisiones de productos

En una colisión $m_1m_2=m_3m_4$ escribir
$$
          m_1=gu,\quad m_2=hv,\quad m_3=gv,\quad m_4=hu,
             \qquad (u,v)=1 ,
$$
tomando $g=(m_1,m_3)$. Aquí h designa el cuarto factor auxiliar, independiente del numerador de la fracción. Por (3) cada colisión cuesta a lo sumo
$$
        L^{2(1+\epsilon)\log 2}
            2^{-\Omega(g)-\Omega(h)-\Omega(u)-\Omega(v)}
$$
en el sentido de que este peso es al menos uno.

Agrupar $u$ en escalas diádicas $M\le u<2M$. Entonces $v\ll M$ y $g,h\ll Y/M$ por pertenencia de todos los $m_i$ a I. Escribir $P=\max(1,Y/M)$, con $MP\asymp Y$. Para mayorar la suma de pesos de los cuatro factores ignorar su coprimalidad entre u y v, conservando la condición de producto en la clase reducida módulo q. De las cuatro variables elegir una de las de mayor escala, al menos $\sqrt Y$, y fijar las otras tres. Queda una clase reducida para la elegida, pues todas son coprimas con q. Usar (4) con $s=q$ para ella, que está permitido por el tamaño de q, y con $s=1$ para las demás. El factor $(q/\varphi(q))^{1/2}$ es $L^{o(1)}$. Así la suma del peso sin la potencia inicial de L para esta escala es
$$
                 \ll \frac{N L^{o(1)}}{\log(2M)\log(2P)} .
$$

Al menos uno de los logaritmos es de orden L y la suma de los inversos del menor sobre las escalas diádicas es $O(\log L)$. El número total de colisiones, con diagonales, es entonces
$$
                       \ll N L^{2(1+\epsilon)\log2-1+o(1)}.
$$
Por Cauchy y la cota del número de parejas supervivientes, se obtienen al menos $N L^{1-2(1+\epsilon)\log2-o(1)}$ productos distintos y por tanto otras tantas posiciones. Como $\epsilon$ era arbitrario, queda (1). Se usa sólo que cada primo adicional elimina a lo sumo $2N/p$ posiciones para la última consecuencia.
