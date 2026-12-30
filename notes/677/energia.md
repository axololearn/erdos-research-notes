# Equidistribución cuadrática simultánea en la rejilla de máximos comunes divisores

30 de diciembre de 2026 UTC. [Enunciado y notación](frontera.md). El problema 677 queda abierto. Se da una condición necesaria que afecta a las $k^2$ celdas simultáneamente.

## 1. Resultado

Sean $k\ge5$, $m\ge n+k$, $M(n,k)=M(m,k)$ y $X=\log_k n$. Escribimos $g_{ij}=\gcd(n+i,m+j)$, $u_{ij}=g_{ij}/\gcd(g_{ij},L_k)$ para $1\le i,j\le k$. Si $X\ge512k^2$, entonces
$$
 \boxed{\displaystyle
        \sum_{i,j}\left(\log_k u_{ij}-X/k\right)^2\le4096\,k^2 X.} \tag{1}
$$
Por tanto a lo sumo $4096 k^4/(\eta^2X)$ celdas se desvían de $X/k$ en al menos $\eta X/k$ para cualquier $\eta>0$. En particular si $X/k^2\to\infty$ en una sucesión de coincidencias, hay un factor de exceso en casi todas las celdas y las masas logarítmicas son asintóticamente iguales salvo en $o(k^2)$ celdas. A lo sumo k de las celdas que tienen exceso pueden carecer de un factor primo mayor que k, pues todo primo pequeño sólo puede dividir el exceso de una celda.

El referente es el [teorema F de Cheung y Perplexity Computer, §§5.1–5.6](https://github.com/Ethan-prog-netizen/erdos-677-partial-results-2026-12/blob/d99f88b116363d7368f333fd7855248c8886ad88/ep677/Erdos_677_Partial_Results.tex#L1272-L1527). Da $|\log_k g_{ij}-\log_k(n+i)/k|\le 2k\sqrt{\log_k(n+i)}$ para **cada** par si $X\ge10k^4$. Es mucho mejor para una celda individual en ese rango. Sumar directamente los cuadrados de esas cotas daría un orden $k^4X$ para la suma. Nuestro argumento consigue $k^2X$ y trabaja también en el rango intermedio. Al cambiar de $u_{ij}$ a $g_{ij}$ la variación de cada logaritmo es a lo sumo k. La diferencia de los dos centros es menor que uno. No se atribuye al teorema previo ninguna pretensión de optimalidad.

[Kapre, proposición 5](https://hexagonmath.org/pdf/2612.05245v1#page=5), emplea también la dimensión de los polinomios de grado en W menor que k. Impone el mismo orden de contacto en todas las celdas salvo una para una cota inferior, y en la celda designada para una cota superior. Trata distribuciones de las potencias completas y obtiene, para k fijo y grado completo, constantes efectivas dependientes de k y del error. El método de contacto en muchas celdas es por tanto un antecedente explícito. Interesa el coste cuadrático en órdenes variables y una cota uniforme al crecer k. Las consultas por *gcd grid*, *auxiliary polynomial*, *excess*, *heights*, *Julsgaard*, *simultaneous* y *equidistribution* no localizaron esa estimación en los materiales examinados.

La parte superior de la estimación simultánea usa contactos de distintos órdenes en puntos distintos de la misma curva, con un sistema que permite crecer más a las incógnitas auxiliares. En la parte inferior se construyen fracciones con denominador controlado por **una sola celda** cada una. Se combinan con cajas de distinto tamaño para hacer desaparecer términos en el infinito. La prueba utiliza el teorema F para una reducción de grados que se indica a continuación, no para las estimaciones de la rejilla.

## 2. Marco común

Sea $P(Z)=\prod_{i=1}^k(Z+i)$ y $Q_i(Z)=P(Z)/(Z+i)$. Se tiene
$$
             F(Z,W)=aP(W)-bP(Z), \qquad F(n,m)=0,
       \qquad 1\le a<b\le k^k ,
$$
con a y b coprimos, por [la reducción de productos](frontera.md). En particular $m\le k(n+k)\le k^2 n$. Usamos la primera afirmación del teorema F citado, válida si $X\ge6k$, según la cual $b/a$ no es una potencia racional de exponente $d>1$ divisor de k. Se utiliza la demostración de §§5.1–5.2, independiente de la rejilla. Así $aW^k-bZ^k$ es irreducible sobre $\mathbb Q$. En efecto, un factor mónico racional de grado r entre uno y $k-1$ de $Y^k-b/a$ tendría término independiente de valor absoluto $(b/a)^{r/k}$, obligando a que $b/a$ fuera una potencia racional de exponente $k/\gcd(r,k)>1$. La forma de grado máximo garantiza la irreducibilidad de F.

Poner $\|H\|$ igual a la suma de los valores absolutos de los coeficientes, con las variables que se indiquen. Se tiene $\|F\|\le k^{4k}$, también en coordenadas $Z+i,W+j$, porque cada factor tiene norma a lo sumo $k+1$. Usaremos
$$
          T=\sqrt{X/(128 k^2)}\ge2,\qquad B=\lceil40kT^2\rceil .
$$
Todo $H\ne0$ en $\mathbb Z[Z,W]$ de grado en W menor que k y $\|H\|\le k^{55kT^2}$ cumple
$$
                            H(n,m)\ne0 .                          \tag{2}
$$
En efecto el resultante en W es un polinomio no nulo de coeficientes enteros, por irreducibilidad y por el coeficiente principal constante de F en W. Por el determinante de Sylvester su norma está acotada por $(2k)!\|F\|^k\|H\|^k\le k^{61k^2T^2}$. Ninguna raíz puede tener módulo superior a uno más esa norma. Si el grado de H en W es cero se usa el mismo argumento con el resultante $H^k$.

Sean $r_{ij}$ enteros no negativos, $N=\sum r_{ij}$ y $S=\sum r_{ij}^2$. Suponemos $S\le k^2T^2$, así $N\le k^2T$. Para $w_{ij}=\log_k u_{ij}$ probaremos
$$
 \begin{split}
    &\sum r_{ij}(w_{ij}-X/k)\le2kX,\\
    &\sum r_{ij}(X/k-w_{ij})\le2kX
         \qquad\text{si además }\max r_{ij}\le T^2.                 \tag{3}
 \end{split}
$$

## 3. Cota superior por contactos simultáneos

Elegir $D=\lceil N/k\rceil+k\le3kT$. Para H tomar los monomios de grado total a lo sumo D y grado en W menor que k, en total
$$
               L=k(D+1)-\binom{k}{2}\ge N+k^2/2 .
$$
En cada celda de peso $r=r_{ij}>0$, introducir un polinomio independiente $V_{ij}$ de grado a lo sumo $r-2$ en $z=Z+i,\ y=W+j$, nulo si $r=1$. Pedir que en esas coordenadas se anule la parte de grado menor que r de
$$
                       H-F V_{ij}.
$$
Hay $J=(S-N)/2$ incógnitas auxiliares y $R=(S+N)/2\le k^2T^2$ ecuaciones en total. La suma de coeficientes absolutos en cada fila debida a H es a lo sumo $L(k+1)^D\le k^{4D}$. La de las otras incógnitas es a lo sumo $k^{4k}$, por la cota de F.

Variar de cero a $k^B$ los coeficientes enteros de H y de cero a $k^{B+4D}$ los de los polinomios auxiliares. Hay más de $k^{BL+(B+4D)J}$ entradas. Cada salida de una fila es un entero en valor absoluto a lo sumo $2 k^{B+4D+4k}$, con a lo sumo $k^{B+4D+5k}$ opciones. Ahora
$$
 B(L-N)\ \ge20k^3T^2\ >\ 4DN+5kR .
$$
En consecuencia $BL+(B+4D)J>(B+4D+5k)R$. Dos entradas dan la misma salida. Su diferencia satisface los contactos y tiene $H\ne0$, pues el orden de F en cada celda es exactamente uno y el primer término no nulo de un producto $F V_{ij}$ con $V_{ij}\ne0$ tendría grado menor que r.

Tenemos $\|H\|\le L k^B\le k^{55kT^2}$ y (2) se aplica. Al evaluar en $(n,m)$, queda $g_{ij}^r\mid H(n,m)$ para cada celda. Como los excesos son coprimos dos a dos, se sigue
$$
      \sum r_{ij}w_{ij}
          \le \log_k|H(n,m)|
          \le D X+55kT^2+2D
          \le (N/k+2k)X .
$$
La última desigualdad usa $D\le N/k+k+1$, $D\le3kT$ y $X=128k^2T^2$.

## 4. Una fracción para cada celda y cada orden

Para cada celda y entero $\ell\ge1$ queremos una fracción
$$
        A_{ij\ell}(Z,W)=\frac{H_{ij\ell}(Z+i,W)}{(Z+i)^\ell}.
$$
El numerador tiene coeficientes enteros, grado menor que $\ell$ en la primera variable y menor que k en W. Las tres propiedades que necesitamos son
$$
 \begin{split}
      &\|H_{ij\ell}\|\le k^{8k\ell},\\
      &H_{ij\ell}(0,-h)=
        \begin{cases} (aQ_j(-j))^\ell&h=j,\\0&h\ne j,\end{cases}
                   \qquad (1\le h\le k),\\
      &g_{ij}^{\ell} A_{ij\ell}(n,m)\in\mathbb Z.                 \tag{4}
 \end{split}
$$
El punto de partida es la igualdad
$$
          \frac{a Q_j(m)}{n+i}=\frac{b Q_i(n)}{m+j}.
$$
La fracción reducida tiene denominador divisor de $g_{ij}$. Elevamos a la potencia $\ell$ y reducimos el numerador $(aQ_j(W))^\ell$ módulo F en W por la regla
$$
    W^k=(b/a)P(Z)-\big(P(W)-W^k\big).
$$
Cada vez que se escoge la parte con denominador a, el grado en W de ese término baja en k. Las otras opciones lo reducen al menos en uno. En cualquier rama el número de denominadores es por ello a lo sumo $\lfloor (k-1)\ell/k\rfloor$, cubierto por el factor $a^\ell$. Queda un polinomio entero de grado total a lo sumo $(k-1)\ell$.

Para controlar la norma en la reducción asignar peso $U^v$ a los monomios de grado v en W, con $U=k^4$. La sustitución no aumenta esta norma, pues
$$
   \frac{(b/a)(k+1)^k+(U+k)^k-U^k}{U^k}
     \le k^{-k}+\exp(1/k^2)-1<1 .
$$
La norma ponderada inicial es a lo sumo $k^{k\ell}(U+k)^{(k-1)\ell}\le k^{6k\ell}$. Al pasar a $z=Z+i$ se paga a lo sumo $(k+1)^{(k-1)\ell}\le k^{2k\ell}$. Por último conservar sólo los términos en z de grado menor que $\ell$, obteniendo $H_{ij\ell}$. Ello prueba la cota de norma. En el punto $(-i,-h)$ la relación F se cumple y el truncamiento no cambia el valor, lo que prueba la segunda propiedad. Al evaluar la fracción en $(n,m)$ el truncamiento equivale a quitar un entero. La observación sobre el denominador prueba la tercera.

## 5. Cota inferior mediante cancelación en el infinito

Suponer ahora $r_{ij}\le T^2$. Si $N/k<k+1$ la segunda cota de (3) es inmediata, de modo que suponemos $D=\lfloor N/k\rfloor-k\ge1$. Tomar una combinación entera
$$
          A=\sum_{i,j}\sum_{\ell=1}^{r_{ij}} c_{ij\ell} A_{ij\ell}.
$$
En su desarrollo para $|Z|>k$, en cada $W^v$ para $0\le v<k$, queremos anular los coeficientes de $Z^{-h}$ para $1\le h<D+v$. Son a lo sumo
$$
        R=k(D-1)+k(k-1)/2\le N-k^2/2
$$
ecuaciones enteras, con $h\le kT$. En la columna de $\ell$ el coeficiente en la fila $(v,h)$ tiene valor absoluto a lo sumo $k^{8k\ell+2h}$. En efecto, cada potencia $(Z+i)^{-j'}$ con $1\le j'\le\ell$ aporta el factor $\binom{h-1}{j'-1}(-i)^{h-j'}$ si $h\ge j'$ y cero si no, y se aplica (4).

Variar los coeficientes de la combinación de cero a $k^{B-8k\ell}$. Todos los exponentes son positivos. El número de entradas supera
$$
          k^{BN-8k(S+N)/2}\ge k^{BN-8k^3 T^2}.
$$
En cada fila hay a lo sumo $2N k^{B+2kT}+1\le k^{B+6kT}$ salidas posibles. Como $B(N-R)\ge20 k^3 T^2$ y $6kTR\le6k^3 T^2$, dos entradas dan la misma salida. Al restar se logra la cancelación con coeficientes no todos nulos y $|c_{ij\ell}|\le k^{B-8k\ell}$.

Esta combinación no es la función nula. Para una fila i con algún coeficiente no nulo, tomar el mayor $\ell$ usado con coeficiente no nulo en esa fila y uno de los j correspondientes. Multiplicar A por $(Z+i)^\ell$ y evaluar en $Z=-i,W=-j$. Las demás filas y los exponentes inferiores dan cero, y (4) aísla la contribución no nula de j.

Con $R_i=\max_j r_{ij}$, el polinomio $H=A\prod_i(Z+i)^{R_i}$ es entero y no nulo, de grado en W menor que k. Por las cajas elegidas,
$$
       \|H\|\le N k^B(k+1)^{\sum R_i}
               \le N k^{B+2kT^2}\le k^{55kT^2}.
$$
Para la primera cota se desarrolla cada numerador en $Z+i$ junto con el factor $(Z+i)^{R_i-\ell}$ que le queda. (2) da $A(n,m)\ne0$. Por (4) el denominador reducido de $A(n,m)$ divide
$$
                   L_k^{\max r_{ij}}\prod_{i,j}u_{ij}^{r_{ij}},
$$
un múltiplo común de todos los denominadores. Por tanto
$$
       \log_k|A(n,m)|\ge -k T^2-\sum r_{ij} w_{ij}.                 \tag{5}
$$
Por la cancelación y la cota de los coeficientes, válida para todo h positivo,
$$
 \begin{split}
       |A(n,m)|&\le N k^B \sum_{v<k} m^v
                        \sum_{h\ge D+v}(k^2/n)^h\\
              &\le 2Nk\,k^{B+2D+4k}\,n^{-D}
               \le k^{55kT^2}n^{-D}.
 \end{split}
$$
Usamos $m\le k^2 n$ y $D\le kT$. Por (5) resulta
$$
         \sum r_{ij} w_{ij}\ge D X-56kT^2\ge (N/k-2k)X .
$$
Con esto se ha probado (3).

## 6. Elección de órdenes

Aplicar por separado a cada uno de los dos signos
$$
       d_{ij}=\big(\pm(k w_{ij}/X-1)\big)_+,\qquad
       \sigma^2=k^{-2}\sum d_{ij}^2.
$$
Si $\sigma\le 1/T$ ya basta. En otro caso tomar $r_{ij}=\lfloor T d_{ij}/\sigma\rfloor$. Se cumple $S\le k^2T^2$ y para el signo menos, $d_{ij}\le1$ da $r_{ij}\le T^2$. Cuando $d_{ij}=0$ también $r_{ij}=0$, por lo que (3) y Cauchy dan
$$
     (T-1)k^2\sigma
        \le (T/\sigma)\sum d_{ij}^2-\sum d_{ij}
        \le \sum r_{ij}d_{ij}\le 2k^2 .
$$
Como $T\ge2$, cada signo satisface $\sigma\le4/T$. La suma de (1) está por tanto acotada por $32X^2/T^2=4096k^2X$.

La condición (1) admite la distribución constante como modelo. No descarta que existan coincidencias cuando las entradas se reparten casi uniformemente.

## 7. Comprobaciones

[Lectura del contacto](../review-677-contactos.md) y [lectura de los polos](../review-677-polos.md). La revisión incluyó las hipótesis externas de grado que se utilizan. Además del crédito por las primeras reducciones, se precisa en §1 el papel de la proposición 5 de Kapre en la comparación de métodos.

El [programa de fracciones](../../experiments/677/polos.py) se ejecuta con Python 3 sin desactivar las aserciones. Para $5\le k\le9$, $n=0$ o $k$, $m=n+k$ y $1\le\ell\le4$, se fija $b/a=P(m)/P(n)$ reducido. Se comprueban todos los numeradores de (4) en esas instancias, sus denominadores y los primeros $2k$ coeficientes de cada serie de §5 mediante multiplicación inversa. [Salida](../../experiments/677/polos.txt). Son puntos de la ecuación de productos elegidos para probar la construcción local. No satisfacen la igualdad de mcm. En la primera versión del ensayo, al reconstruir el numerador la verificación omitió trasladar sus potencias de $Z+i$ a Z. Se corrigió esa prueba antes de la ejecución registrada.

En [P677Energy](../../lean/Erdos/P677Energy.lean), denominator expresa el paso de los dos denominadores al máximo común divisor y box_upper y box_lower las comparaciones de exponentes entre entradas y salidas en ambas construcciones. En side y normalized se demuestra el argumento de redondeo de los órdenes y su suma sobre ambas partes. energy prueba (1) a partir de las dos hipótesis (3), con $k^2$ celdas, $X=128k^2T^2$, $T\ge2$ y pesos no negativos. Las construcciones de polinomios y fracciones, el resultante y el establecimiento de las hipótesis aritméticas de (3) están en papel.
