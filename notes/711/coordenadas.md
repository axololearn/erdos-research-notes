# Cuánta compresión pueden dar las coincidencias por coordenadas

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 711](fuentes.md). [Revisión adversarial de IA](../review-711-14.md) sin objeción invalidante. Sin revisión humana ni formalización. Primero se acota una forma de construir muchas progresiones con pocos puntos, admitiendo recortes arbitrarios de los pasos. Después se alcanza la constante de esa cota con pasos primos y una ventana completa. La construcción no supera el [límite inferior general de Chen y Korsky](https://arxiv.org/pdf/2607.26450v2#page=2). La optimalidad se refiere sólo a las hipótesis del teorema de esta nota.

## Modelo y resultado

Sean M pasos enteros distintos $n/2<q\le n$ con inicios enteros $0\le b_q<q$. Escribir
$$
             X_i(q)=b_q+i q,\qquad U_i=\{X_i(q):q\text{ elegido}\},
                   \qquad U=\bigcup_{i=0}^{L-1}U_i .
$$
Los logaritmos son naturales. Asignar a cada paso una palabra distinta $Y=(Y_1,\ldots,Y_d)$ sobre alfabetos finitos. No se requiere el producto completo de los alfabetos, ni que las letras sean independientes. Para cada posición j y prefijo anterior p fijar funciones $f_{i,j,p}$ de la siguiente letra, una por índice $0\le i<L$. Para todas las letras disponibles tras p pedir

1. Dos letras distintas tienen la misma imagen para a lo sumo un índice.
2. Cada imagen de una función tiene a lo sumo r preimágenes, con $r\ge2$ fijo.

Las observaciones por coordenadas del paso q al índice i son
$$
         Z_i(q)=(f_{i,j,Y_{<j}}(Y_j))_{j=1}^d .
$$
Un ejemplo es la lectura de los valores $y^2+i y$ en las letras enteras y. El supuesto adicional de **recuperación** consiste en que, conocidos i y $X_i(q)$, queda determinado $Z_i(q)$. En particular, si el valor entero se forma combinando observaciones por una aplicación lineal, se requiere que no haya coincidencias enteras entre vectores de observaciones distintos dentro de una misma capa. No se limita d ni el tamaño de los alfabetos.

**Teorema.** Bajo recuperación, si $|U|\le M$ y $L\to\infty$, se cumplen las siguientes cotas.

* Si las capas $U_i$ son disjuntas entre sí, entonces
$$
                       (\log L)^2\le (\log r+o(1))\log M .              \tag{1}
$$
* Sin suponer que sean disjuntas,
$$
                \log L\le (\log r+o(1))\frac{\log M}{\log\log M}.       \tag{2}
$$

Con $r=2$ la constante de (1) es óptima incluso para pasos primos con exactamente L apariciones en una ventana común de longitud $(1-o(1))Ln$ y con $\log M\sim\log n$.

## Entropía de una letra

Para una variable aleatoria finita Y con probabilidades $p_y$ y un índice independiente I uniforme en K de los índices, escribir $Z=f_I(Y)$ con las dos propiedades anteriores. Uniformemente en la ley de Y y el tamaño del alfabeto,
$$
                   H(Y\mid Z,I)\le c_r(K) H(Y),\qquad
                   c_r(K)=\frac{\log r+o(1)}{\log K}.                 \tag{3}
$$
Usamos la entropía de Shannon. Para dar una cota explícita tomar $D=(\log K)^2$, $a=D/K$ y $b=\log(1/a)$, con K suficientemente grande. Llamar comunes a las letras con $p_y\ge a$ y raras a las demás, de masa total $\alpha$. Suponer que hay alguna letra rara de masa positiva al usar expresiones con $\log(1/\alpha)$, y leer su contribución como cero en el otro caso.

Para una letra común y con I fijado, la masa común de su fibra es
$$
           S_I(y)=\sum_{y'\text{ común}: f_I(y')=f_I(y)}p_{y'} .
$$
Por la primera propiedad $\mathbb E_I S_I(y)\le p_y+(1-p_y)/K$. Condicionando al tipo de letra, la aportación de las comunes a la entropía es
$$
 \sum_{y\text{ común}}p_y\mathbb E_I\log(S_I(y)/p_y)
  \le\sum_{y\text{ común}}p_y\frac{1-p_y}{Kp_y}
  \le H(Y)/D ,
$$
por concavidad y $1-p_y\le -\log p_y$. La contribución de las raras, una vez conocido el tipo, es a lo sumo $\alpha\log r$ por la segunda propiedad, y $\alpha\le H(Y)/b$.

Falta el coste de revelar el tipo a partir de Z e I. Suponer común siempre que la fibra contenga alguna letra común. Esta predicción sólo falla en letras raras y, dada una de ellas, la probabilidad de fallo es a lo sumo $1/(aK)=1/D$ por la cantidad de comunes y la primera propiedad. Dado el bit de error se recupera el tipo. La entropía de ese bit se acota por
$$
   \frac{\alpha}{D}\log\frac{\mathrm e D}{\alpha}
       \le \frac{H(Y)}{D}\left(1+\frac{1+\log D}{b}\right).
$$
Aquí se usó $\alpha\log(1/\alpha)\le H(Y)$ y que $x\log(\mathrm e/x)$ crece hasta uno. Por la regla de la cadena sirven
$$
                 c_r(K)=\frac{\log r}{b}+\frac{2+(1+\log D)/b}{D},
$$
como se quería. La estimación es relativa a la entropía y por ello no se acumula un error constante por posición vacía o casi determinada.

## Suma sobre las posiciones

Tomar ahora q uniforme en los M pasos y elegir I como antes independientemente. Escribir $Z=Z_I(q)$ y $X=X_I(q)$. Por la regla de la cadena y (3) condicionada en cada prefijo,
$$
  H(q\mid Z,I)=H(Y\mid Z,I)
   \le\sum_j H(Y_j\mid Y_{<j},Z_j,I)
   \le c_r(K)\log M.                                                     \tag{4}
$$
Aquí $Z_j$ en la suma significa la j-ésima componente del vector Z. Al fijar un prefijo la ley inicial de I sigue siendo uniforme. No se supone eso después de revelar la imagen.

Como X es función de q e I, $H(q,I\mid X)=\log(MK)-H(X)$. Incluso si se abandona la recuperación, $|U|\le M$ exige
$$
                \log K\le H(I\mid X)+H(Z\mid X,I)+c_r(K)\log M.          \tag{5}
$$
En efecto al añadir Z a las variables por recuperar tras X, el coste restante de q es a lo sumo (4). Para capas disjuntas y recuperación los dos primeros términos de la derecha se anulan. Con $K=L$ se obtiene (1).

Para (2), tomar $K=\lfloor L^{1-1/\log\log L}\rfloor$. Considerar bloques de K índices que empiezan en $4^j K$ para $j\ge0$, con $(4^j+1)K\le L$. Hay J bloques con $\log J=(1+o(1))\log\log L$. Los valores de salida de bloques distintos son disjuntos porque en el bloque j están entre $4^j Kn/2$ y $(4^j+1)Kn$, extremo superior excluido. Por (4) y recuperación, en cada bloque con I uniforme
$$
            H(X\mid I)\ge (1-c_r(K))\log M .
$$
Por tanto la unión de ese bloque tiene al menos $M^{1-c_r(K)}$ puntos. Al sumar se obtiene $\log J\le c_r(K)\log M$. Luego
$$
             (\log L)\log\log L\le(\log r+o(1))\log M .
$$
En cualquier subsucesión en que $\log L$ sea al menos una constante positiva por $\log M/\log\log M$ se tiene $\log\log L\ge(1-o(1))\log\log M$, y en el resto (2) es inmediata. ∎

## Construcción para la constante de dos preimágenes

Dado L entero grande, tomar
$$
 d=\lceil (\log L+6\log\log L)/\log 2\rceil,\qquad
 h=\lceil L(\log L)^2\rceil,\qquad m=2h+1,\qquad M_0=m^d.
$$
Usar todas las palabras y de d letras enteras de $[-h,h]$. Poner
$$
                 Z_i(y)=(y_j^2+i y_j)_{j=1}^d,\quad 0\le i<L.
$$
Dos letras distintas coinciden sólo si su suma es $-i$ y cada fibra tiene a lo sumo dos letras. La reflexión $x\mapsto-i-x$ deja dentro del alfabeto un intervalo de $m-i$ letras, en el cual hay a lo sumo $\lceil(m-i)/2\rceil$ imágenes. Contando también las otras i letras, el total por índice y posición es a lo sumo $(m+L+1)/2$. Por tanto
$$
  S=\sum_{i=0}^{L-1}|\{ Z_i(y):y\text{ palabra}\}|
      \le LM_0 2^{-d}\left(1+\frac{L+1}{m}\right)^d
      \ll M_0/(\log L)^6 .                                                \tag{6}
$$

### Proyección lineal con recorte

Poner $R=M_0\lceil\log L\rceil$ y tomar d coeficientes c independientes uniformes en los enteros de 1 a R. Para cualesquiera dos vectores enteros distintos, la probabilidad de que sus productos escalares con c coincidan es a lo sumo $1/R$, al fijar todas las coordenadas del coeficiente salvo una con diferencia no nula.

Descartar una palabra y si $c\cdot y$ coincide con la proyección de otra palabra o si, en algún índice i, $c\cdot Z_i(y)$ coincide con la proyección de un **vector distinto** de la misma capa. Para cada y la probabilidad de descarte es a lo sumo
$$
                         (M_0-1+S)/R=o(1).
$$
Se suma sobre los vectores imagen de cada capa, no sobre todas las palabras con repeticiones. Por promedio se pueden fijar coeficientes y conservar $(1-o(1))M_0$ palabras. Sobre éstas el producto escalar distingue las palabras y, en cada capa por separado, también distingue los vectores de observaciones diferentes.

### Pasos primos en una ventana completa

Definir $T=10dRh^2$ y, para un entero t en $[3T,5T]$, tomar
$$
                    q=t+c\cdot y,\qquad b_q=\sum_j c_j y_j^2 .
$$
Así $X_i(q)=it+c\cdot Z_i(y)$. Los pasos son distintos, se conservan las observaciones por recuperación y $0\le b_q\le dRh^2$. Como en la [traslación de Davis](https://itsdavis.com/solved-conjectures/results/erdos-711-distinct-multiples/transfer/), al variar t uniformemente, cada paso recorre un intervalo que contiene $[4T,9T/2]$. Por el teorema de los números primos se puede elegir t y conservar
$$
                       M\gg M_0/\log T\gg M_0/(\log L)^2
$$
pasos primos. Poner $n=t+dRh$. Todos los pasos pertenecen a $[t-dRh,n]\subset(n/2,n]$ y cada inicio es menor que el paso. Para $0\le i<L$,
$$
             i n+dRh^2 <(i+1)(t-dRh)
$$
porque $(2i+1)dRh+dRh^2<t$. Quedan disjuntas las capas y los L primeros términos por paso están en $[0,H)$ con $H=L(t-dRh)$. El término de índice L es al menos H. El tamaño de la unión es a lo sumo S, que por (6) es $o(M)$.

El teorema chino de los restos da un entero inicial a con $a\equiv-b_q\pmod q$ para esos primos, de modo que en los H enteros que comienzan en a no se pueden escoger múltiplos distintos para todos ellos. Se tiene $H=(1-o(1))Ln$ y
$$
             \log M\sim\log n\sim\log M_0\sim (\log L)^2/\log 2 .
$$
Esto alcanza la constante de (1) cuando $r=2$. ∎

### Si se prescribe n en vez de L

Como propone la [revisión, apartado 5](../review-711-14.md), para cada n suficientemente grande tomar el mayor entero L con $T(L)\le n/10$. Se tiene $L\to\infty$ y $\log T(L)\sim\log n$ porque $T(L+1)>n/10$ y $\log T(L)\sim\log T(L+1)$.

Esta vez se toma t entre $(1-2\varepsilon)n$ y $(1-\varepsilon)n$, con $\varepsilon\to0$ suficientemente despacio y $\varepsilon\ge 1/\log L$. El intervalo recorrido por cada paso contiene
$$
  [(1-7\varepsilon/4)n,(1-5\varepsilon/4)n],
$$
ya que $dRh\le n/(100h)=o(\varepsilon n)$. Se puede exigir que esta banda contenga al menos $\varepsilon n/(4\log n)$ primos. En efecto, para cada $\varepsilon=1/j$ fijo con $j\ge 4$ vale por el teorema de los primos desde cierto umbral. Se pueden elegir umbrales estrictamente crecientes que aseguren también $j\le\log L$ y pasar al siguiente j sólo al llegar al umbral respectivo. Por promedio se mantienen $M\gg M_0/\log n$ pasos primos, todos en $(n/2,n]$. Como $t\ge 3T$, para separar capas se usa el extremo $t+dRh$ en vez de n. La ventana sigue teniendo longitud $H=L(t-dRh)\sim Ln$, con exactamente L términos por paso y unión $o(M)$. Se obtiene así la misma constante para cada n suficientemente grande y un L dependiente de n.

## Alcance

La compresión en (1) procede de las coincidencias por coordenadas. Una construcción con dispersión entre capas o coincidencias no explicadas por esas observaciones puede aprovechar los otros términos de (5). Tampoco se permite una pareja de letras distintas que coincida en una clase periódica de índices, como ocurre en las reducciones modulares. La desigualdad (1) no da una cota superior para esos modelos ni para todos los inicios de la pregunta de Erdős.
