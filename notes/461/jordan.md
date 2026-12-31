# Transferencia por divisores con pesos de Jordan

31 de diciembre UTC. [Notación y comparación](frontera.md). Dado un fallo normalizado de [McKenna, teorema 10 y apéndice B](https://aixiv.online/pdf/2612.11489), mostramos que se puede pasar a longitudes de cociente con logaritmo mucho menor, a cualquier escala que todavía domine la brecha observada. En una familia de escalas diádicas se obtiene además una propiedad de independencia frente a información prefijada sobre la posición, incluso si el número de valores de esa información crece.

## 1. Ley de los cocientes

Sea $T\to\infty$, $n\ge0$, $X_i=s_T(n+i)$ en el intervalo de longitud T y $g_i=\log(T/X_i)$. La posición I es uniforme. Suponemos
$$
                g_I\longrightarrow+\infty,\qquad
                g_I=o_{\mathbb P}(G),\qquad G\to\infty,\quad G=o(\log T).
$$
La primera convergencia es en probabilidad. Es equivalente a $f(n,T)=o(T)$ por [el argumento de las etiquetas](frontera.md). En un fallo normalizado siempre existen tales escalas G por selección diagonal.

Para $s=1/G$ usar el totiente de Jordan real
$$
             J_s(d)=d^s\prod_{p\mid d}(1-p^{-s}).
$$
Dar a cada pareja $(d,i)$ con $d\le T$ y $d\mid n+i$ el peso
$$
             T^{-1-s}J_s(d) .                              \tag{1}
$$
Después de normalizar, esta ley se denota por $\nu_G$. Dado d, la posición se elige de manera uniforme en una progresión de paso d. Sea $M_d=\lfloor T/d\rfloor$ y $n_d=\lfloor n/d\rfloor$.

* La marginal de i está a distancia de variación total $o(1)$ de la uniforme.
* $R_G=\log(T/d)/G$ converge en distribución a una exponencial de media uno.
* Es lícito, con error total $o(1)$, ponderar d con $T^{-s}J_s(d)/d$ y usar posiciones uniformes en el intervalo cociente completo de $M_d$ términos tras $n_d$. Allí $v=(n+i)/d$ tiene brecha
$$
    \log(M_d/s_{M_d}(v))=g_i+o_{\mathbb P}(1)                 \tag{2}
$$
fuera de una masa $o(1)$. En media sobre d,
$$
 \mathbb E_{\nu_G}\left[
       \frac{f(n_d,M_d)}{M_d}+
       \frac1{M_d}\sum_{v=n_d+1}^{n_d+M_d}
       \frac{(\log(M_d/s_{M_d}(v)))_+}{\log(2M_d)}
                 \right]=o(1).                              \tag{3}
$$
Todo esto es uniforme al variar G entre dos escalas que satisfagan las hipótesis.

## 2. Suma exacta y bordes

Para $V\ge1$ real la identidad $\sum_{d\mid m}J_s(d)=m^s$, que se comprueba por telescopado en cada primo, implica
$$
             \sum_{d\le V}J_s(d)\lfloor V/d\rfloor
               =\sum_{m\le V}m^s=(1+o(1))V^{1+s}
$$
cuando $V\to\infty$ y $s\to0^+$, por comparación integral. El coste de suprimir los pisos es
$$
                     \sum_{d\le V}J_s(d)=o(V^{1+s}).           \tag{4}
$$
En efecto, fijado P, si d tiene algún factor primo hasta P se gana el factor $1-P^{-s}$. En el resto se usa la cota trivial y su proporción tiende a $\prod_{p\le P}(1-1/p)$. Tomar después $P\to\infty$.

La cuenta de múltiplos de d en el intervalo original difiere en a lo sumo uno de $T/d$. Así (4) demuestra las afirmaciones sobre la normalización y los bordes por $V=T$. Con $V=T\exp(-aG)$, $a\ge0$ fijo, la masa de $R_G\ge a$ es $(1+o(1))(V/T)^s=e^{-a}+o(1)$. Además, para $X_i<T$ todos los divisores contabilizados son exactamente los de $X_i$, pues $d=T$ sólo podría intervenir sin dividir $X_i$ si T es primo y $T\mid n+i$. Esta posibilidad sobre una sola posición se descarta por (4). Queda como marginal no normalizada en esas filas $e^{-g_i/G}/T$. Su suma tiende a uno por las hipótesis y acotación, luego las demás filas tienen masa $o(1)$, probando la aproximación en variación total.

Se tiene $M_d\to\infty$ en probabilidad por la ley de $R_G$. Con probabilidad $1-o(1)$, $d<T$, $d\mid X_i$ y $X_i/d<T/(2d)\le M_d$. Así $s_{M_d}(v)=X_i/d$, pues todos sus factores primos están por debajo del corte y no se pueden añadir otros. Se deduce (2) y $\log(M_d/s_{M_d}(v))/\log(2M_d)\to0$ en probabilidad. La parte positiva de este último cociente está acotada por uno. Para $0<c<1$, las etiquetas menores que $cM_d$ aportan a la proporción de etiquetas distintas como máximo c. El resto aporta en media $o(1)$ por (2) y la divergencia de las brechas. Tomar $c\downarrow0$ da (3).

## 3. Independencia en muchas escalas

Sean $G_1<\cdots<G_K$ escalas que satisfacen las condiciones de §1 en los dos extremos, con $G_{l+1}\ge2G_l$ y $K\to\infty$. Sea U una función de la posición uniforme I, enteramente arbitraria, con entropía de Shannon $H(U)=o(K)$ en nats. El mismo U debe usarse para todas las escalas, aunque puede cambiar con $n,T$.

Para **cada** $a\ge0$ fijo se cumple
$$
 \frac1K\sum_{l=1}^K\sum_u
    \left|\nu_{G_l}(U(i)=u,\ R_{G_l}\ge a)
         -\Pr(U(I)=u)e^{-a}\right|=o(1).                     \tag{5}
$$
En particular se pueden mantener simultáneamente todas las masas de una partición en $\exp(o(K))$ categorías de posiciones, con error sumado, al restringir $R_G$ a cualquier intervalo fijo no degenerado para casi todas las escalas de la lista. El sentido es para cada intervalo, en media respecto de los cocientes, sin afirmar independencia para cada cociente por separado.

### Sorteo del cofactor

En cada fila con $x=X_i<T$ la ley de d en §2 después de suprimir $d=T$ es la de un divisor con probabilidades $J_s(d)/x^s$. En efecto, en el cofactor $x/d$ se retienen de cada potencia $p^e\parallel x$ las primeras $\min(e,N_p)$ copias, con $\Pr(N_p\ge j)=p^{-sj}$ para $j\ge0$, con sorteos independientes en los primos. La diferencia de dos colas sucesivas da el factor de Jordan y en el último valor se toma la propia cola. Por §2, con error $o(1)$ en variación se puede elegir I uniforme y usar este procedimiento incluso definiéndolo en las filas que descartamos, con d eventualmente mayor que T. Entonces
$$
          R_G=g_I/G+\sum_{p<T}\frac{\log p}G\min(v_p(n+I),N_p).
$$

Fijemos $0<\delta<1<A$. Sustituir el segundo término por
$$
         Y_G=\sum_{e^{\delta G}<p\le e^{AG}}
           \frac{\log p}G\,\boldsymbol1_{p\mid n+I}\boldsymbol1_{N_p\ge1}.
$$
La diferencia entre $R_G$ y $Y_G$ es $o_{\mathbb P}(1)$ más un término no negativo de esperanza $O(\delta+e^{-A})+o(1)$, uniforme en l. Para verlo, las contribuciones de potencias de orden al menos dos hasta T, antes de dividir por G, tienen esperanza a lo sumo
$2\sum_p\sum_{j\ge2}p^{-j}\log p=O(1)$ por conteo de múltiplos. Las potencias superiores a T pueden eliminarse en probabilidad. En efecto, para $p\le\sqrt T$ la primera potencia mayor que T toca a lo sumo una posición por primo. Para $p>\sqrt T$ sucede lo mismo con el cuadrado y hay $o(T)$ primos. Para los términos de orden uno fuera de la banda la esperanza queda acotada por
$$
 \frac2G\sum_{p\le e^{\delta G}}\frac{\log p}{p}
   +\frac2G\sum_{p>e^{AG}}\frac{\log p}{p}e^{-(\log p)/G}.
$$
La primera suma con su factor vale $O(\delta)+o(1)$ por Mertens y la segunda $O(e^{-A})$ por el mismo resultado en las bandas $[A+j,A+j+1]$ de $(\log p)/G$.

## 4. Coste conjunto de las bandas

Sea $Z=e^{A G_K}=T^{o(1)}$, y $\mathcal C$ el evento de que el producto d de los primos hasta Z que dividen $n+I$ sea $\le\sqrt T$. Se tiene $\Pr(\mathcal C)=1-o(1)$ por Markov aplicado al logaritmo, de esperanza $O(\log Z)$.

Bajo este condicionamiento el vector de indicadores de divisibilidad para **todos** los primos hasta Z tiene una ley dominada por una constante absoluta multiplicada por la ley producto de Bernoulli de parámetros $1/p$. En efecto, para el vector determinado por d, hay que tener $d\mid n+I$ y que el cociente no tenga primo hasta Z, salvo los que dividen d. Para evitar una pérdida por estos últimos se puede separar
$$
                     n+I=d b v
$$
con b apoyado en los primos de d y v sin primos hasta Z. Es más simple condicionar además a que el producto con multiplicidades $db=s_{\lfloor Z\rfloor+1}(n+I)$ sea a lo sumo $\sqrt T$, entendiendo aquí el corte como primos hasta Z, y así lo hacemos como parte de $\mathcal C$. Este descarte adicional cuesta $o(1)$ por el argumento de potencias del §3. Para cada valor $db\le\sqrt T$ la criba superior elemental de [McKenna, apéndice B.1, «An upper sieve»](https://aixiv.online/pdf/2612.11489) da probabilidad $O(1/(db\log Z))$, porque el intervalo de los v tiene longitud $\ge\sqrt T-1$ y $Z=T^{o(1)}$. Sumando en b y usando Mertens se obtiene
$$
   \ll \frac1{d\log Z}\prod_{p\mid d}(1-1/p)^{-1}
      \ll \prod_{p\mid d}p^{-1}
          \prod_{p\le Z,\ p\nmid d}(1-1/p),
$$
también tras dividir por $\Pr(\mathcal C)$.

Partir las escalas en un número fijo de clases de índices módulo un entero $r$ con $2^r>A/\delta$. En una clase las bandas son disjuntas. Si $B_l$ es el vector de indicadores de la banda l, bajo la ley condicionada se tiene
$$
       \sum_l H(B_l)-H((B_l)_l)\le O(1)
$$
en esa clase. El lado izquierdo es la divergencia de la ley conjunta respecto del producto de sus marginales y está acotado por la divergencia respecto de cualquier ley producto. Esta última, con el producto anterior proyectado a las bandas, es a lo sumo el logaritmo de la constante de dominación. Por subaditividad condicionando también a U se sigue
$$
          \sum_l \operatorname{MI}(U;B_l)\le H(U)+O(1)=o(K),
$$
pues $H(U)$ en la ley condicionada no supera a la entropía original dividida por $\Pr(\mathcal C)$. Los sorteos auxiliares son independientes de la posición. Aplicando Pinsker y Cauchy, en media sobre las escalas la distancia en variación entre la ley de $(U,Y_G)$ y el producto de sus marginales es $o(1)$. Volver a la ley sin condicionar no afecta al resultado.

En el sorteo del §3, para $h>0$ fijo, la probabilidad de que difieran los indicadores de $R_G\ge a$ y $Y_G\ge a$ es a lo sumo
$$
                  2h+O((\delta+e^{-A})/h)+o(1)
$$
por la ley exponencial de §1 y Markov. Por tanto en (5) se puede hacer y deshacer la sustitución con coste que tiende a cero tomando primero el límite en T, luego $\delta\downarrow0,\ A\to\infty$ y por último $h\downarrow0$. Esto prueba (5).

## 5. El cambio de régimen en escalas menores

Ahora sólo suponer $f(n,T)/T\to0$ y $G\to\infty,\ G=o(\log T)$. En particular **no** suponer $g_I=o_{\mathbb P}(G)$. Se conservan los cálculos de la masa total y de la cola de $R_G$ de §2. Para $E=\{j:X_j\ge T\}$ resulta
$$
             \nu_G(E)=1-\mathbb E\!\left[
                      \boldsymbol1_{g_I>0}\,e^{-g_I/G}
                       \right]+o(1).                        \tag{6}
$$
Aunque se exija $X_j>T\exp(CG)$ en E, la misma fórmula sigue valiendo para cualquier C fijo positivo. En efecto, salvo el borde $d=T$, la masa en (1) de cualquier posición está acotada por $T^{-1}(X_j/T)^{1/G}$ al ampliar la suma a todos los divisores de su etiqueta. El conjunto retirado pesa a lo sumo $(e^C+o(1))|E|/T+o(1)=o(1)$.

Si $g_I/G\to+\infty$ en probabilidad, la probabilidad de esas etiquetas extremas tiende a uno, incluso si se restringe $R_G$ a cualquier intervalo fijo de masa positiva. En tal caso las etiquetas extremas llenan salvo una fracción que tiende a cero en media las progresiones de paso d para la ley del §1. Por ejemplo, en la falla normalizada de McKenna esto se obtiene para $G=(\log\log T)^2$. El mismo conjunto E de densidad nula pesa en cambio $o(1)$ en las escalas de §1.

Finalmente, en un fallo normalizado hay una escala crítica $G_*(T)$ dada por la ecuación
$\mathbb E[\boldsymbol1_{g_I>0}e^{-g_I/G_*}]=1/2$.
Existe y es única para T suficientemente grande por continuidad y monotonía estricta en G. Se tiene $(\log\log T)^2=o(G_*)$ y $G_*=o(\log T)$ por las dos convergencias en probabilidad de McKenna, aplicadas a múltiplos fijos de cada extremo. Con $G=G_*$ la mitad asintótica de las parejas de (1) provienen de etiquetas $X_j>T\exp(CG_*)$ para todo C fijo, y la otra mitad de las filas ordinarias. Todas estas afirmaciones son sobre la ponderación de divisores. No implican que el número de filas excepcionales sea grande.
