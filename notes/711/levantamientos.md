# Varios índices que llegan al mismo entero

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 711](fuentes.md). [Revisión adversarial de IA](../review-711-9.md) sin objeción invalidante. Sin revisión humana ni formalización. Se usa una proyección sólo a un divisor de escala intermedia y se cuentan conjuntamente los levantamientos que llegan a un mismo punto del intervalo. En particular se excluye la longitud polinómica para funciones arbitrarias de las componentes de un módulo liso libre de cuadrados, en conjuntos de pasos de tamaño $n^{1-o(1)}$. Esta conclusión no exige una forma polinómica para los inicios.

## Desigualdad para residuos arbitrarios

Sea $\mathcal D$ un conjunto de M enteros distintos $n/2<q\le n$, con $M>0$. Cada uno tiene un inicio entero $0\le b_q<q$. Tomar un entero $K\ge1$, elegir q uniforme en $\mathcal D$ e I uniforme en $[K,2K)\cap\mathbb Z$, independientemente. Escribir
$$
    X=b_q+I q,\qquad U=\operatorname{supp}(X).
$$
La misma definición se aplica en un corte c de una ventana tomando $b_q$ como el primer desplazamiento desde c. Para un módulo R entero positivo sean
$$
     A=(q\bmod R,b_q\bmod R),\qquad Z=X\bmod R,\qquad T=\lceil n/R\rceil.
$$
Denotar por H la entropía con logaritmos naturales.

**Teorema.** Si $T\le K/8$, para cualquier entero $r\ge2$ se cumple
$$
 H(q\mid A)\le (r-1)\left(H(X)-\log M+H(A\mid Z,I)\right)
                 +\log\left(1+2\cdot 51^{r-1}\,T^r/K^{r-1}\right).       \tag{1}
$$
En particular se puede poner $\log |U|$ en lugar de $H(X)$. El enunciado no requiere conocer una regla de elección de los inicios.

### Conteo de levantamientos

Para una lista de índices $\boldsymbol i=(i_1,\ldots,i_r)$ del intervalo sea $N(\boldsymbol i)$ el número de vectores enteros $\boldsymbol a$ con $|a_j|\le T$ y
$$
                       |i_1a_1-i_j a_j|\le 2T \qquad (2\le j\le r).
$$
Se tiene
$$
       \sum_{\boldsymbol i}N(\boldsymbol i)
               \le K^r+2KT(51T)^{r-1}.                                \tag{2}
$$
Si $a_1=0$ los demás son cero y hay $K^r$ elecciones. En otro caso fijar $i_1,a_1$ y poner $s=|a_1|$. Para cada j restante el signo de $a_j$ debe ser el de $a_1$, y $s/4\le |a_j|\le3s$ porque $2T\le K/4$. Hay a lo sumo $3s$ posibilidades de $a_j$ y para cada una a lo sumo $1+4T/|a_j|\le17T/s$ valores de $i_j$. Esto prueba (2).

Fijados esos índices y un residuo $q_j\bmod R$ para cada paso, hay a lo sumo $N(\boldsymbol i)$ listas de pasos con todos los $b_{q_j}+i_jq_j$ iguales entre sí, sin fijar ese valor común. En efecto, elegir una lista de referencia si alguna existe. Cada nueva lista se obtiene sumando $R a_j$ al paso j de referencia. En ambas listas $|i_1q_1-i_jq_j|<n$ por el tamaño de los inicios. Restar las desigualdades en el sentido de la desigualdad triangular da $|i_1a_1-i_j a_j|<2n/R$ y se tiene también $|a_j|\le T$.

### Copias condicionadas al mismo valor

Sortear X con su propia ley. Dado ese valor, tomar r copias $(q_j,I_j)$ independientes con la ley de $(q,I)$ condicionada a X. Denotar sus residuos correspondientes por $A_j$. No se exige que los índices sean distintos ni que sean independientes sin condicionar. Como cualquier copia determina X,
$$
 H((q_j,I_j)_{j=1}^r)= H(X)+rH(q,I\mid X)
                    =r\log(MK)-(r-1)H(X).
$$
Por otra parte, al revelar primero los índices $\boldsymbol I$, luego los residuos $\boldsymbol A$ y finalmente los pasos, se obtiene
$$
  H((q_j,I_j)_{j=1}^r)\le
    H(\boldsymbol I)+H(A)+(r-1)H(A\mid Z,I)+\mathbb E\log N(\boldsymbol I).
$$
En efecto $A_1,I_1$ determinan Z, por lo que en cada término posterior de los residuos se puede retener sólo $Z,I_j$ entre los condicionantes. El último término se debe al recuento de listas, incluso sin condicionar al valor entero X. Si $p_{\boldsymbol i}$ son las probabilidades de los índices, la concavidad del logaritmo da
$$
 H(\boldsymbol I)+\mathbb E\log N(\boldsymbol I)
  =\sum_{p_{\boldsymbol i}>0}p_{\boldsymbol i}\log\frac{N(\boldsymbol i)}{p_{\boldsymbol i}}
  \le \log\sum_{\boldsymbol i}N(\boldsymbol i).
$$
Aplicar (2) y usar $\log M-H(A)=H(q\mid A)$ prueba (1). ∎

## Uso de las cifras y de todos los cortes

Para una factorización ordenada $R=m_1\cdots m_s$ en primos, posiblemente repetidos, escribir $R_j=m_1\cdots m_j$ con $R_0=1$. Definir
$$
 V_j=q\bmod R_j,\qquad W_j=b_q\bmod R_j,\qquad
 E=\sum_{j=1}^s H(W_j\mid V_j,W_{j-1}),\qquad
 C=\sum_{j=1}^s\log(1+m_j\lceil K/m_j\rceil/K).
$$
Los [cálculos de proyección por cifras](cortes.md#inicios-observados-cifra-a-cifra) dan
$$
                 H(A\mid Z,I)\le E+C,\qquad
                 H(A)\le H(V_s)+E\le\log R+E.                          \tag{3}
$$
Para la primera desigualdad basta terminar la cadena al llegar a R. Dados $Z,I$ se determina $W_s$ a partir de $V_s$, y en cada nivel se conoce $W_{j-1}$ por $V_{j-1},Z,I$. Al fijar el par de residuos previos, dos pares de cifras con cifras de paso diferentes dan la misma proyección en a lo sumo una clase de I módulo $m_j$. Es exactamente la prueba del lema citado con esos K índices. La segunda desigualdad usa $H(W_s\mid V_s)\le E$ por la regla de la cadena.

Por (1) y (3), si $|U|\le M$ necesariamente
$$
 \log M-H(V_s)\le r E+(r-1)C+
                     \log(1+2\cdot51^{r-1}T^r/K^{r-1}).                 \tag{4}
$$
La izquierda es la entropía media restante del paso tras observar su residuo. En particular, cuando $K\ge n^\epsilon$ y $T\le K^{1-\delta}$ para dos constantes positivas fijas, se puede fijar $r\ge 1/\delta$ con $r\ge2$ y el último término será acotado. Si $E+C=o(\log n)$, los pasos con un mismo residuo deben entonces tener multiplicidad $n^{o(1)}$ salvo una proporción $o(1)$ de los pasos, por Markov aplicado al logaritmo de esa multiplicidad. En esta formulación no se necesita densidad. El enunciado vale para cada corte cuyo bloque esté dentro de la ventana, y para subconjuntos de pasos sustituyendo M por su cardinal y añadiendo $(r-1)\log(|U|/M)$ a la derecha con las cantidades propias del subconjunto.

## Aplicación a reglas independientes por componentes

Poner $\Lambda=\log n/\log\log n$. Sea $Q\le n/2$ un entero positivo libre de cuadrados con todos sus primos $\le\exp(o(\Lambda))$ uniformemente. Para cada primo $p\mid Q$ elegir una función **arbitraria** $f_p:\mathbb Z/p\to\mathbb Z/p$ y tomar el único inicio $b_q\in[0,Q)$ tal que
$$
                            b_q\equiv f_p(q\bmod p)\pmod p
                   \quad (p\mid Q).
$$
Las funciones y Q pueden variar con n. Sea $U_L$ la unión de $b_q+i q$ para todos los pasos e índices $0\le i<L$.

**Corolario.** Si $\log(n/M)=o(\Lambda)$ y $|U_L|\le M$, se tiene
$$
                     \log L\le(2\log2+o(1))\Lambda.                       \tag{5}
$$
Si sólo se supone $M=n^{1-o(1)}$, entonces $L=n^{o(1)}$.

**Prueba.** Fijar $\gamma>2\log2$, tomar $K=\lfloor\exp(\gamma\Lambda)\rfloor$ y suponer $L\ge2K$. Construir una cadena hasta que el producto R alcance por primera vez $n/\sqrt K$. Usar primero los factores primos de Q en cualquier orden. Si se agotan, continuar con un mismo primo entre $\exp(\sqrt{\log n})$ y el doble, que existe para n grande por el postulado de Bertrand. Durante la primera parte $W_j$ está fijado por $V_j$ gracias a las reglas por componente. Tras llegar a Q ya se conoce $b_q$ íntegro a partir del residuo anterior. Por tanto $E=0$ en toda la cadena, también si $Q=1$.

En este procedimiento
$$
 \log R=\log n-\tfrac12\log K+o(\Lambda),\qquad
 T\le\sqrt K+1,\qquad C\le(\log2+o(1))\Lambda .
$$
En efecto el último factor cuesta $o(\Lambda)$ en logaritmo. El número de primos diferentes de Q es a lo sumo $(1+o(1))\Lambda$, pues el producto de t primos diferentes es al menos $t!$ y $\log(t!)\ge t\log t-t$. Los factores añadidos son $O(\sqrt{\log n})$ y cada sumando en C vale $\log2+o(1)$ uniformemente. Se puede usar (4) con $r=2$, de donde
$$
          \tfrac12\log K-\log(n/M)\le(\log2+o(1))\Lambda,
$$
contradiciendo la elección de $\gamma$. La misma prueba con $K=\lfloor n^\epsilon\rfloor$ para $0<\epsilon<1$ fijo da la segunda afirmación. ∎

Si Q tiene potencias primas se puede aplicar el mismo razonamiento suponiendo preservación de congruencias en cada potencia intermedia y un límite suficiente para el número de factores con multiplicidad. Sin estas condiciones no se ha establecido (5). Para los inicios cuadráticos en bandas densas se obtiene un [coeficiente menor y óptimo para ese modelo](cuadraticos.md). La nueva prueba admite funciones arbitrarias en cada componente, pero no impone esa estructura a los inicios del problema general.

## Control exacto posterior a la revisión

El [programa](../../experiments/711/levantamientos.py) calcula $N(\boldsymbol i)$ por enumeración, comprueba el máximo de listas observado para cada llave de índices y residuos de pasos y contrasta (1) con el error más preciso de la suma exacta de (2). Se exponencia tras multiplicar por $MK$ y se opera sólo con enteros. Para $(K,T)=(16,2),(24,3)$ las sumas de (2) fueron 676 y 1916 con dos copias, 7076 y 27524 con tres. Los 128 casos de inicios binarios para cada r dieron hasta dos listas en una llave. En el ejemplo adicional de residuos cuadráticos módulo 60 hubo 720 puntos de unión y hasta una lista por llave. No se exige en estos ensayos que la unión tenga menos de M puntos.

    python3 -I -B experiments/711/levantamientos.py
