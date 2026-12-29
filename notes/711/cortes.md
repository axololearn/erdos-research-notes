# Lo que deben revelar los inicios en cortes simultáneos de un intervalo

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 711](fuentes.md). [Lectura adversarial independiente de IA](../review-711-7.md) sin objeción invalidante. Sin revisión humana ni formalización. Para una clase de sistemas de inicios se excluyen obstrucciones de Hall de longitud polinómica. También se obtiene una condición necesaria sobre los inicios en casi todos los cortes sin suponerles estructura.

## Modelo

Sea n entero grande y sea D un conjunto de $M>0$ enteros distintos $n/2<q\le n$. Los pasos **no** necesitan ser primos. Fijar para cada q una clase $a_q$ módulo q. En el intervalo entero $[0,nL)$, con L entero positivo, escribir
$$
      U=\{x:0\le x<nL,\ x\equiv a_q\bmod q\text{ para algún }q\in D\}.
$$
Este modelo conserva las progresiones hasta el final de la ventana. En particular, para un corte entero $c\ge0$, el primer punto de la clase a partir de c es $c+a_q(c)$ con
$$
              a_q(c)=(a_q-c)\bmod q\quad\text{en }[0,q).
$$
Las cotas se aplican a cualquier subconjunto de clases, incluso si sus inicios se eligieron arbitrariamente. El caso que interesa para Hall es $|U|\le M$.

Usamos logaritmos naturales y la entropía de una variable finita, $H(X)=-\sum_x p_x\log p_x$, con $0\log0=0$. La entropía condicional es la media de las entropías condicionadas. Sólo se emplean la regla de la cadena, que condicionar no aumenta la entropía y la cota por el logaritmo del tamaño del soporte.

## Inicios observados cifra a cifra

Elegir primos $m_1,\ldots,m_s$ que pueden repetirse y poner $Q_0=1,\ Q_j=m_1\cdots m_j$. Se pide $Q_s\ge n$. Para un paso q uniforme en D definir
$$
       Y_j=q\bmod Q_j,\qquad R_j=a_q(c)\bmod Q_j,\qquad
       E(c)=\sum_{j=1}^s H(R_j\mid Y_j,R_{j-1}).
$$
Para cada j, el sumando mide la incertidumbre sobre la nueva cifra del inicio después de conocer las cifras anteriores del inicio y las primeras j cifras del paso. Se tiene $E(c)=0$ precisamente cuando, en cada nivel j, pasos congruentes módulo $Q_j$ tienen también inicios relativos al corte congruentes módulo $Q_j$. La dirección desde entropía nula se prueba por inducción, pues entonces $R_{j-1}$ ya queda determinado por $Y_{j-1}$. En general $E(c)\le H(a_q(c))$ por la regla de la cadena.

**Lema de proyección.** Tomar I uniforme en B índices enteros consecutivos, independiente de q, y $X=c+a_q(c)+I q$. Entonces
$$
     H(q\mid X,I)\le E(c)+\sum_{j=1}^s \log\left(1+
                       \frac{m_j\lceil B/m_j\rceil}{B}\right).          \tag{1}
$$
En particular en alguno de los B índices i se alcanzan al menos
$$
         M e^{-E(c)}
           \prod_{j=1}^s \left(1+\frac{m_j\lceil B/m_j\rceil}{B}\right)^{-1}
                                                                        \tag{2}
$$
valores distintos de $c+a_q(c)+i q$. Si todos los $m_j$ son el mismo primo B, el producto en (2) es exactamente $2^{-s}$.

**Prueba.** Como $Y_s$ determina q, la regla de la cadena escribe la izquierda de (1) como suma de $H(Y_j\mid Y_{j-1},X,I)$. Con esas condiciones se conoce $R_{j-1}=(X-c-IY_{j-1})\bmod Q_{j-1}$. Se puede aumentar el sumando quedándose sólo con $Y_{j-1},R_{j-1},I$ y $X\bmod Q_j$.

Fijar el par de residuos anteriores de probabilidad positiva y escribir $m=m_j$. Sean V y W las nuevas cifras de $Y_j,R_j$ en $\{0,\ldots,m-1\}$, de modo que $Y_j=Y_{j-1}+Q_{j-1}V$ y análogamente para W. Restando las contribuciones de los residuos anteriores, la observación nueva equivale a
$$
                          Z=W+I V\bmod m .
$$
Las cifras pueden tener cualquier ley conjunta $\pi(v,w)$. I sigue siendo independiente de ellas. Como W se recupera de V,Z,I, el sumando condicionado al par anterior queda acotado por $H(V,W\mid Z,I)$ para esa ley.

Para cada pareja v,w de probabilidad positiva, la masa de su fibra con I fijado es
$$
     S_I(v,w)=\sum_{v',w':\ w'+I v'\equiv w+I v\bmod m}\pi(v',w').
$$
Si $v'=v$, sólo cuenta la pareja original. Si $v'\ne v$, la congruencia exige una clase concreta de I módulo m, de probabilidad a lo sumo $\rho=\lceil B/m\rceil/B$. Aquí se usa que m es primo. Así $\mathbb E_I S_I(v,w)\le\pi(v,w)+\rho$. Por la fórmula de probabilidad condicionada y la concavidad del logaritmo, con $\pi_v=\Pr(V=v)$ y $\sigma_{w|v}=\Pr(W=w\mid V=v)$,
$$
 \begin{aligned}
 H(V,W\mid Z,I)
   &=\mathbb E\log\frac{S_I(V,W)}{\pi(V,W)}\\
   &\le\mathbb E\log\left(1+\frac{\rho}{\pi_V\sigma_{W|V}}\right)\\
   &\le H(W\mid V)+\mathbb E\log(1+\rho/\pi_V)\\
   &\le H(W\mid V)+\log(1+m\rho).
 \end{aligned}
$$
La tercera línea usa $\sigma_{W|V}\le1$ y la última $\mathbb E(1/\pi_V)\le m$. Promediar sobre el par de residuos previos identifica la primera entropía con $H(R_j\mid Y_j,R_{j-1})$. Esto prueba (1). Para (2), $H(X\mid I)=\log M-H(q\mid X,I)$ porque X es función de q,I. Algún índice alcanza al menos la entropía media y su soporte tiene tamaño al menos la exponencial de esa entropía. ∎

## Cortes simultáneos

Tomar $1\le B\le L$, con todos los primos de la cadena a lo sumo B. Para cada corte $0\le c\le n(L-B)$ aplicar (2) a $0\le i<B$. Todos los valores pertenecen a $U\cap[c,c+nB)$ y cada factor invertido en (2) es al menos $1/3$. Para cualquier colección de estos intervalos disjuntos queda
$$
              \sum_c M e^{-E(c)}3^{-s}\le |U| .                    \tag{3}
$$
Se pueden elegir **de manera independiente para cada corte** los primos de la cadena, la profundidad s y el conjunto no vacío de pasos usado en el cálculo, sustituyendo M por su tamaño en el término correspondiente. La prueba sólo usa una cota inferior separada dentro de cada intervalo. Para cadenas de base única B prima el factor $3^{-s}$ se mejora a $2^{-s}$.

En particular, si $|U|\le M$, $L\ge n^\eta$ para algún $\eta>0$ fijo, elegir $B=\lceil\exp(\sqrt{\log n})\rceil$ y $s_0=\lceil2\sqrt{\log n}\rceil$. Para una proporción $1-o(1)$ de **todos** los cortes enteros $0\le c\le n(L-B)$, simultáneamente para toda cadena admisible con $s\le s_0$ y todo subconjunto no vacío $D'\subseteq D$, se requiere
$$
        E_{D'}(c)\ge \log L-\log(M/|D'|)-6\sqrt{\log n}.              \tag{4}
$$
Aquí $E_{D'}$ usa q uniforme en ese subconjunto. Para comprobarlo, en cualquier corte que incumpla (4), elegir un testigo de ese incumplimiento. El intervalo correspondiente contiene al menos
$$
            \frac{M}{L}\exp(6\sqrt{\log n})\,3^{-s_0}
$$
puntos distintos de U. Al sumar sobre todos los cortes, cada punto pertenece a lo sumo a $nB$ de los intervalos. La proporción de incumplimientos es $O(B\,3^{s_0}\exp(-6\sqrt{\log n}))=o(1)$. Existen cadenas admisibles en este rango, por ejemplo repitiendo un primo entre $B/2$ y B hasta que el producto alcance n. La desigualdad contiene información incluso si la cadena y el subconjunto se eligen después de ver el corte.

## Restricción sólo al inicio de la ventana

Sea ahora m un primo con $2m\le L$, tomar B igual a m y repetir m hasta $s=\lceil\log n/\log m\rceil$. Aplicar el lema en el corte cero a cada bloque de m índices
$$
          4^r m\le i<(4^r+1)m,\qquad r\ge0,\quad (4^r+1)m\le L .
$$
Los resultados de cada bloque están entre $4^r mn/2$ y $(4^r+1)mn$, con extremo derecho excluido. Los intervalos de salida son disjuntos porque $4^r+1\le 4^{r+1}/2$. Se deduce
$$
 |U|\ge M e^{-E(0)}2^{-s}
           \left(1+\left\lfloor\log_4(L/m-1)\right\rfloor\right).       \tag{5}
$$

**Consecuencia.** Si $L\to\infty$ y existe una base prima
$$
           \frac12 L^{\,1-1/\log\log L}\le m\le L^{\,1-1/\log\log L}
$$
para la cual $E(0)=o(\log\log L)$, entonces $|U|\le M$ exige
$$
        \log L\le(\log2+o(1))\,\frac{\log n}{\log\log n}.              \tag{6}
$$
En efecto, en ese rango el logaritmo natural del último factor de (5) es $(1+o(1))\log\log L$. La profundidad s es a lo sumo $(1+o(1))\log n/\log L+1$. Tomando logaritmos de (5) se obtiene $(1+o(1))\log L\log\log L\le(\log2+o(1))\log n$. Si $\log L$ fuera al menos una constante positiva por $\log n/\log\log n$ en una subsucesión, allí se tendría $\log\log L\ge(1-o(1))\log\log n$, suficiente para (6). En el resto la cota es inmediata. Esto incluye los inicios que respetan congruencias en esa cadena, con $E(0)=0$.

Para los pasos primos de Hall el teorema chino de los restos permite prescribir independientemente todos los inicios. Por tanto la hipótesis de (6) no está garantizada. La condición universal (4) sólo muestra la necesidad de mucha incertidumbre en las cifras de los inicios respecto a las cifras disponibles de los pasos. Esta incertidumbre podría proceder de cifras más altas del paso. No se ha demostrado que (4) sea incompatible con la densidad de las proyecciones o con el transporte al variar el corte.

## Control finito

El [ensayo](../../experiments/711/cortes.py) evita el redondeo de entropías. Con N observaciones equiprobables calcula $\exp(N H(V\mid W))$ como el cociente de los productos de multiplicidades elevadas a sí mismas de W y de $(V,W)$, respectivamente. Las cotas (1) y (2) se comprueban con fracciones exactas en 6912 casos de pasos de 9 a 16, inicios binarios, tres cortes, tres cadenas y tres tamaños de bloque. En 180 casos la incertidumbre de inicios era nula. Para los pasos de 63 a 125 y cinco bloques geométricos, el inicio constante tres y el residuo cuadrático módulo 29 dan uniones de 63511 y 82366 enteros. Sólo el primero tiene incertidumbre nula en la cadena de base cinco. Estos controles no suponen la existencia de una obstrucción de Hall.

    python3 -I -B experiments/711/cortes.py
