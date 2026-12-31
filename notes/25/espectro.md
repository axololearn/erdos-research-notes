# Intervalos de longitud $Q^{C\log\log Q}$ para uniones arbitrarias

30 de diciembre UTC. Véase [frontera](frontera.md) para las comparaciones con el 25, la versión de longitud $\exp(C\log^3 Q)$ de la wiki y los métodos de Bazzi y de restricciones aleatorias.

## 1. Enunciado

Sea $Q\to\infty$. Para cada $q\le Q$ se permite **una** clase módulo q o ninguna, sin ninguna coherencia. Sean U su unión, $\mu$ la probabilidad de Haar (densidad periódica) e I un intervalo de N enteros consecutivos con inicio arbitrario. Para cada A fijo positivo existe C absoluto salvo por A tal que
$$
 N\ge Q^{C\log\log Q}\quad\Longrightarrow\quad
 \left|\frac{|U\cap I|}N-\mu(U)\right|\ll_A(\log Q)^{-A}.       \tag{1}
$$
La variante de Erdős 25 que activa cada módulo q sólo a partir de $q^{C\log\log q}$, con C suficientemente grande y cualquier cambio finito, tiene densidad **natural** igual al límite finito. No se alcanza aún la activación original en q.

## 2. Espectro de una disyunción de condiciones locales

En un producto finito de espacios de probabilidad finitos, dar peso positivo $b_i$ a cada coordenada. Para un conjunto S de coordenadas escribir $b(S)=\sum_{i\in S}b_i$. Descomponer ortogonalmente
$$
    f=\sum_S f_S,\qquad
    f_S=\prod_{i\in S}(1-E_i)\prod_{i\notin S}E_i f,
$$
donde $E_i$ es el promedio en la sola coordenada i. Si f es el indicador de una unión de cilindros, cada uno de soporte de peso $\le W$, entonces con c absoluto positivo
$$
           \sum_{b(S)>D}\|f_S\|_2^2 \ll e^{-cD/W}.                 \tag{2}
$$
Lo mismo vale para el complemento.

**Reducción a bits.** En cada coordenada tomar dos muestras independientes y elegir una mediante un bit justo, todo independientemente. Congelando las parejas, la función de los bits es una disyunción de términos de peso $\le W$, cada término prescribiendo bits individuales (o imposible). El promedio de la energía de Fourier en T en los bits es
$$
               \sum_{S\supseteq T} 2^{-|S|}\|f_S\|_2^2 .
$$
Basta expandir en productos de bases ortonormales con primer término uno. Para dos elementos centrados, el producto de sus semisumas o de sus semidiferencias tiene media igual a la mitad de su producto escalar. Los términos de soportes distintos dan cero por centrado. Para $b(S)>D$, una parte aleatoria T de S por bits justos tiene peso mayor que $D/2$ con probabilidad al menos un medio, por complementación. Basta pues probar (2) sobre bits, cambiando la constante.

**Restricciones ponderadas.** Eliminar coordenadas que no aparecen. Dejar i libre con probabilidad $\rho_i=b_i/(100W)$, si no, fijarla a un bit justo, independientemente. Construir un árbol de decisión tomando el primer término no refutado en un orden fijo. Si ya está satisfecho, parar con uno. Si no hay término posible, parar con cero. En otro caso preguntar todos sus bits aún libres en orden fijo y repetir. La probabilidad de profundidad al menos t es $\ll 2^{-t}$.

Para verlo, de toda restricción de esa profundidad elegir canónicamente una rama hasta completar el primer grupo de preguntas que alcance t, con m preguntas en total. Reemplazar esas m estrellas en la restricción inicial por los valores que **satisfacen** sus respectivos términos, conservando como datos auxiliares la composición de m en grupos, las respuestas de la rama y, en cada grupo, el subconjunto de posiciones preguntadas dentro del término. En la restricción modificada se encuentra el primer término satisfecho. Es el primer término seleccionado, ya que los anteriores estaban refutados y ninguna modificación posterior cambia el bit que atestigua la refutación de cada uno. Tras poner las respuestas de ese grupo se recupera del mismo modo el siguiente término, y así todos los grupos y la restricción inicial.

El cociente de probabilidades de la restricción inicial y de la modificada es
$\prod 2\rho_i/(1-\rho_i)\le\prod 3b_i/(100W)$
sobre los bits preguntados. Para cada término ya localizado, la suma de estos pesos por todos sus subconjuntos de tamaño k es a lo sumo $(3/100)^k$. Esto se aplica sucesivamente en el árbol de descodificación aunque los términos recuperados dependan de los datos previos. Por restricción modificada y m, las composiciones y las respuestas dan a lo sumo $4^m$ opciones adicionales. Sumando $(12/100)^m$ sobre $m\ge t$ se prueba la cota.

Una restricción de profundidad menor que t tiene grado de Fourier menor que t, expandiendo por las hojas. La energía media restringida de grado al menos t es
$$
    \sum_S \widehat f(S)^2 \Pr(|S\cap R|\ge t),
$$
con R el conjunto de bits libres, por ortogonalidad sobre los bits fijados. Para $b(S)>D$ la media del cardinal es mayor que $D/(100W)$ y la varianza no la supera. Tomar $t=\lfloor D/(200W)\rfloor$ y usar Chebyshev cuando $D/W$ es grande, y la cota trivial en caso contrario. Queda (2).

## 3. Error condicional

Poner $P_D f=\sum_{b(S)\le D} f_S$. En cualquier fijación de un conjunto J de coordenadas, el error respecto de f, en norma cuadrática sobre las coordenadas restantes, cumple
$$
  \big\|f-P_D f\big\|_{2\mid J}^2
            \ll 9^{|J|}\exp(-c(D-b(J))/W).                          \tag{3}
$$
En efecto, para cada $T\subset J$ tomar
$$
  g_T=\prod_{i\in T}(1-E_i)\prod_{i\in J\setminus T} E_i f
$$
con los valores fijados en J. Es combinación de secciones de f con norma de coeficientes en valor absoluto a lo sumo $2^{|T|}$, ya que los promedios son convexos. Sobre el complemento de J hay que retener en esta combinación sólo los modos de peso mayor que $D-b(T)$ para obtener la parte correspondiente del error. Cada sección aún cumple (2) porque fijar valores sólo simplifica los términos. Sumando las normas en vez de sus cuadrados se pierde $\sum_{T\subset J}2^{|T|}=3^{|J|}$. Esto demuestra (3), uniformemente en los valores, sin pagar el inverso de la medida de la sección.

## 4. Los módulos y sus intersecciones

Retirar provisionalmente q cuya parte poderosa $s(q)=\prod_{p^a\parallel q,\ a\ge2}p^a$ exceda $R=(\log Q)^{4(A+3)}$. El coste en Haar y en I es
$$
 \ll Q/N+(1+\log Q)\sum_{s>R,\ s\ \text{poderoso}}1/s
 \ll Q/N+(\log Q)R^{-1/2}.
$$
Se usa la escritura de un poderoso como $a^2 b^3$, que da $O(\sqrt T)$ hasta T. En lo que sigue U denota la unión restante y $f=1_U$.

Tomar como coordenadas independientes las cifras p-ádicas, numeradas desde 1 hasta el máximo exponente usado para cada primo. La j-ésima cifra para p recibe peso $j\log p$, de modo que una función en soporte S tiene período a lo sumo $\exp b(S)$. Cada condición $C_i$ (clase de módulo $q_i$) fija las cifras iniciales, con soporte $J_i$ de tamaño $\Omega(q_i)$ contado con multiplicidades y peso
$$
           b(J_i)\le\log Q+O((\log R)^2)\le W=2\log Q .
$$

Para $k=1,2$ y $J=J_{i_1}\cup\cdots\cup J_{i_k}$ se tiene
$$
 \sum_{i_1,\ldots,i_k}
      \mu(C_{i_1}\cap\cdots\cap C_{i_k})\,9^{|J|}
       \ll_A(\log Q)^{B_A}                                      \tag{4}
$$
para alguna constante $B_A$. La intersección, si existe, fija exactamente J y tiene masa recíproca del mínimo común múltiplo. Cada parte poderosa tiene a lo sumo $\log R/\log2$ cifras, y podemos perder un factor $R^k$ enumerándolas. Para los núcleos de exponentes uno quedan a lo sumo $2^k-1$ opciones por primo usado y coste $9/p$, incluso ignorando el incremento de mínimo común múltiplo por las potencias superiores. El producto de $1+9(2^k-1)/p$ es polilogarítmico por Mertens. Aquí se usa que no se repiten los módulos.

## 5. Dos aproximaciones puntuales

Sea $D=C_1\log Q\log\log Q$ y $\epsilon=(\log Q)^{-A-1}$, con $C_1$ suficientemente grande en función de A. Escribir $g=P_Df$ y $Z=\sum_i1_{C_i}$. Se tiene punto a punto
$$
         f\le(1+\epsilon)g^2+(1+1/\epsilon)Z(1-g)^2 .
$$
En efecto sobre U basta descomponer $1=g+(1-g)$ y tomar $Z\ge1$. La integral de $g^2$ es a lo sumo $\mu(U)$ y la de $Z(1-g)^2$ es $O(\epsilon^2)$ por (3),(4) con un solo índice.

Para el otro lado sea $h_i$ el indicador del complemento de las clases anteriores a i y
$$
                  H=\sum_i1_{C_i}P_Dh_i.
$$
La identidad $f=\sum_i1_{C_i}h_i$ da por Cauchy
$$
          \int(H-f)^2\le
          \sum_{i,j}\int_{C_i\cap C_j}(P_Dh_i-h_i)^2
          \ll\epsilon^2
$$
por (3),(4) con dos índices, aumentando $C_1$ si hace falta. Como H se anula fuera de U, $2H-H^2=f-(H-f)^2$ es una minorante con la integral requerida.

## 6. Volver a I

La suma de los valores absolutos de los coeficientes de Fourier de cada $P_D h$ en el grupo periódico de los enteros, para los indicadores h anteriores, es $\le 2e^D$. En efecto cada modo de soporte S tiene período entero $\le e^D$, así que tras sumar los modos sólo pueden intervenir fracciones con denominador $\le e^D$. Hay a lo sumo $4e^{2D}$ y la norma cuadrática no supera uno. Una clase tiene norma de coeficientes uno. Los dos polinomios de §5 tienen por tanto norma de coeficientes $\ll(1+1/\epsilon)Q^2e^{2D}$ y denominadores a lo sumo $Q^2e^{2D}$. Cada carácter no constante tiene promedio en I de valor absoluto a lo sumo su denominador dividido por N. El error en cada transferencia es $O((1+1/\epsilon)Q^4e^{4D}/N)$, suficiente para (1) con C grande.

Para la variante de activación tomar Q máximo con $Q^{C\log\log Q}\le X$ entre los enteros suficientemente grandes. Todos los borrados hasta X están contenidos en la unión de esas clases y el prefijo finito inicial. (1) en $[1,X]$ da la cota superior buscada. Cada prefijo fijo de clases opera plenamente a partir de un umbral fijo, dando la cota inferior. Se obtiene densidad natural tanto para los excluidos como para su complemento.

## 7. Mejora a $\exp(C\log^2 Q)$ con cualquier número de clases y precisión de potencia

Se puede obtener el mismo alcance en multiplicidad y precisión que en el [antecedente](https://erdosproblems.ai/wiki/research/erdos_25/quasipolynomial_equidistribution) cambiando el cubo del logaritmo por un cuadrado. Para A fijo positivo y **cualesquiera** conjuntos de residuos por módulo,
$$
             N\ge\exp(C_A\log^2 Q)
      \quad\Longrightarrow\quad
              \left||U\cap I|/N-\mu(U)\right|\ll_A Q^{-A}.           \tag{5}
$$
Este resultado se refiere también a la variante de varios residuos del 486, con un retraso mayor que el original.

En lugar de retirar las partes poderosas, agrupar las cifras de p en bloques de índices $[2^k,2^{k+1})$ desde $k=0$, truncando el último bloque disponible, con peso $2^{k+1}\log p$. Cada bloque es una coordenada. Fijar las a primeras cifras equivale a una condición por bloque utilizado. La última puede prescribir un subconjunto, lo que basta en §2. Su coste conjunto es $<4a\log p$. Así $W=4\log Q$ y cada intersección de dos clases condiciona un conjunto J de a lo sumo $2\log Q/\log2$ bloques. En (3) se permite una mezcla de fijaciones de J, por uniformidad en cada una.

En (4) basta entonces la cota $Q^4 9^{2\log Q/\log2}$ por tener a lo sumo $Q^2$ clases. En §5 tomar $\epsilon=Q^{-A-1}$ y $D=C'_A\log^2 Q$, suficientes por (3). En §6 sustituir Q por $Q^2$ únicamente al contar clases. Esto prueba (5). El paso de intervalo a densidad se mantiene para activación $\exp(C_A\log^2 q)$, o para cualquier activación eventualmente superior.

También se obtiene una prueba alternativa de (1) sin retirar las potencias. Para los bloques de este apartado, si $p^a$ es la máxima potencia local en una intersección, su coste en $9^{|J|}$ es a lo sumo $9a^{\log_2 9}$. Hay a lo sumo $(a+1)^k$ opciones de k exponentes locales. Por tanto el factor de (4) para p es $\le 1+O_k(1/p)$, sumando la serie en a con $p^{-a}$. Esto produce otra vez una potencia fija del logaritmo. Incluso se permiten $(\log Q)^B$ clases por módulo para B fijo, con C dependiente de A y B.

## 8. Controles

[Experimento finito](../../experiments/25/restrictions.py). Con Python 3 y sin dependencias externas se comprueban exactamente 256 identidades de energía para todas las funciones indicadoras en un producto de dos y tres elementos. Además se ensayan 103493 descodificaciones tomando tríos en orden lexicográfico entre los 26 términos no vacíos de tres bits, todas las restricciones iniciales y cada prefijo no vacío de grupos completos en cada rama. Estos ensayos ejercitan dos pasos de la demostración y no justifican la extrapolación asintótica. [Lean](lean.md) cubre otros pasos finitos.

## 9. Interpolación

Sea M el máximo entre uno y el número de clases en un mismo módulo tras quitar repeticiones. La prueba por bloques permite escribir, uniformemente para $N\ge Q\ge3$,
$$
     \left||U\cap I|/N-\mu(U)\right|
         \ll M(\log Q)^K\exp(-c'\log N/\log Q)
$$
con constantes absolutas. En efecto usar $D=(\log N)/8$. Para (4) y dos índices el producto de Euler de §7 cuesta a lo sumo $O((\log Q)^{27})$ antes del factor $M^2$, pues el término de exponente uno cuesta a lo sumo $27/p$, y la suma de los restantes es $O(1/p^2)$ para cada p. En (3), $b(J)\le2W$ se absorbe en la constante. Con $0<\epsilon\le1$, la cota para el error en ambas direcciones es
$$
          O\!\left(\epsilon+
       \frac{M^2}{\epsilon}
         \left((\log Q)^{27}e^{-c\log N/(32\log Q)}+Q^2N^{-1/2}\right)\right).
$$
Usar $N\ge Q^8$ para absorber el segundo término en el primero, reduciendo c si hace falta. Optimizar en $\epsilon$, o usar el error trivial uno si el óptimo lo supera. El rango $N<Q^8$ se absorbe por esa misma cota trivial. En particular se puede tomar $K=27/2$.


**Precisión sobre la transferencia en §9.** A sugerencia de [la revisión](../review-25-dnf.md), explicitamos por qué basta $Q^2 M^2$ en lugar de la estimación más gruesa de §6. En cada producto de dos sumandos de H se restringe primero a la clase de intersección. Para cada carácter de denominador a lo sumo $e^{2D}$, la suma sobre esa progresión difiere de la integral de Haar correspondiente multiplicada por N en $O(e^{2D})$. Si el carácter se hace constante el error es a lo sumo uno por redondeo del número de elementos. En otro caso el cociente geométrico tiene orden a lo sumo $e^{2D}$ y la integral se anula. Con la norma de coeficientes $O(e^{2D})$ esto cuesta $O(e^{4D}/N)$ por pareja en las medias, sin coste extra del mínimo común múltiplo. Hay a lo sumo $(QM)^2$ parejas. Los términos con una clase o ninguna se tratan igual.
