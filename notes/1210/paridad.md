# Paridad con error inferior a la unidad en cada módulo

30 diciembre UTC. [Antecedentes del giro final](frontera.md). La cota de Erdős 1210 sigue abierta. El siguiente modelo de pesos muestra una dificultad si se usan sólo los restos de divisibilidad en intervalos, incluso módulo por módulo sin limitación de nivel.

## 1. Enunciado

Para todo A fijo positivo y todo D suficientemente grande existen pesos reales $0\le w_m\le1$ sobre enteros positivos con
$$
 \begin{split}
 &\sum w_m=D,\qquad
 \max\{m:w_m>0\}\le D^{1+O_A(1/\log\log D)},\\
 &\sup_{q\ge1}\left|\sum_{q\mid m}w_m-\frac Dq\right|
                     \le \exp(-A\log D/\log\log D),\\
 &\sum_{p>D,\ p\ {\rm primo}}w_p\ge(2-o(1))D/\log D .             \tag{1}
 \end{split}
$$
La segunda línea incluye potencias primas y módulos mayores que D. La primera admite un soporte un poco mayor que D. Los pesos no tienen por qué ser enteros. No se afirma que los restos sean pequeños para las demás clases módulo q.

Usaremos un tamaño auxiliar N entero grande y $J=\lfloor(\log N)/2\rfloor$. Los errores en probabilidades serán $\exp(-N+O(N/J))$, con constantes absolutas. El uso de A sólo entra al final.

## 2. Asignación de grados

Asignar a primos consecutivos desde $e^J$ grados enteros $j=J,\ldots,N$, no decrecientes. Llamar $\ell_p$ al grado de p. Al llegar a j restar de $1/j$ el coste de las potencias de primos ya asignados,
$$
          b_j=\sum_{p,\ k\ge2:\ k\ell_p=j} \frac1{kp^k}.
$$
Al saldo cargar el inverso de cada primo nuevo mientras quepa, sin saltarse ninguno. Denotar por $a_j$ lo que queda sin emplear. Entonces
$$
 \log p=(1+O(1/J))\ell_p,\qquad
 0\le a_j\le\exp(-(1-O(1/J))j),\qquad
 b_j\le j\exp(-j/4).                                                \tag{2}
$$

Para verificarlo, supongamos por inducción que el logaritmo del primer primo libre al empezar cada grado i hasta j incluido es al menos $i/2$. Vale al comenzar J. Para cada k de la suma, $p\ge\exp(j/(2k))$ y la suma de $1/p$ en su grado fue a lo sumo $k/j$. De aquí $b_j\le j\exp(-j/4)$, menor que $1/j$ uniformemente para J grande. También $a_j\le e^{-j/2}$ por maximalidad y divergencia de la serie de inversos. Si P es ahora el primer primo libre, se tiene
$$
 \sum_{e^J\le p<P}1/p=\sum_{i=J}^j(1/i-b_i-a_i)
                    =\log((j+1)/J)+O(1/J).
$$
Por Mertens la izquierda vale $\log((\log P)/J)+O(1/J)$. Se obtiene $\log P=(1+O(1/J))(j+1)$, que propaga la hipótesis y prueba (2), usando además $a_j<1/P$. En el inicio J basta $p\ge e^J$ para la cota inferior.

## 3. Dos series de coeficientes opuestos

Trabajar módulo $z^{N+1}$ y poner
$$
 U(z)=\sum_{1\le j<J}z^j/j,\quad V(z)=\sum_{j=J}^N a_j z^j,\qquad
 X_p=z^{\ell_p}/p.
$$
Los productos son sobre los primos asignados. La selección de grados da las dos identidades
$$
 \begin{split}
 T_+(z)&=e^{U+V}\prod_p(1-X_p)^{-1}=(1-z)^{-1},\\
 T_-(z)&=e^{U-V}\prod_p(1-X_p)=(1-z)e^{2U}.
 \end{split}                                                       \tag{3}
$$
Para la primera, su logaritmo tiene coeficiente $1/j$ en cada grado hasta N. La segunda sale multiplicando ambas.

Etiquetar un término del producto por $m=\prod p^{k_p}$ cuando se toma $X_p^{k_p}$ en la serie geométrica y en la otra serie se toma la potencia correspondiente, de coeficiente cero si $k_p>1$. Las exponenciales no añaden factores a m. En cada etiqueta el valor absoluto del coeficiente de $z^N$ en la segunda serie no excede el de la primera, por comparación término a término en las exponenciales. La diferencia en ese orden, primera menos segunda, es por tanto una masa positiva o nula para m. Se normalizará a probabilidad.

Escribir $R=\exp(1-C/J)$ con C absoluta suficientemente grande. Por (2), $X_p(R)\le1/2$ y $V(R)=O(J)$ eligiendo C con margen para que $a_jR^j\le\exp(-j/J)$. Además $U(R)=O(e^J)$. La suma de la segunda serie sobre los múltiplos de q se anula si q contiene un primo no asignado o un cuadrado primo. Para q libre de cuadrados en los asignados es
$$
       (1-z)e^{2U}\prod_{p\mid q}\frac{-X_p}{1-X_p}                 \tag{4}
$$
hasta el grado N. Por mayoración de coeficientes, el de grado N tiene módulo a lo sumo
$$
 R^{-N}(1+R)e^{2U(R)}\prod_{p\mid q}\frac{X_p(R)}{1-X_p(R)}
                      \le \exp(-N+O(N/J)).
$$
Esto vale también para $q=1$, por lo que la masa total difiere de uno a lo sumo en esta cantidad.

Para q soportado en los asignados poner $\ell(q)=\sum_p v_p(q)\ell_p$. En la primera serie la suma sobre múltiplos de q es $z^{\ell(q)}T_+/q$, por tanto el coeficiente de grado N es $1/q$ si $\ell(q)\le N$, cero si no. En el último caso $1/q\le\exp(-N+O(N/J))$ por (2). La misma cota para $1/q$ vale si q tiene algún primo no asignado mayor o igual que $e^J$, por la estimación del primer primo libre al acabar N.

En consecuencia la distribución normalizada L tiene
$$
       \Pr_L(q\mid m)=1/q+O(\exp(-N+O(N/J)))                        \tag{5}
$$
uniformemente en q sin primos menores que $e^J$. En los demás q la probabilidad es cero. Cada átomo tiene masa a lo sumo $\exp(-N+O(N/J))$, pues en la primera serie se acota su coeficiente por
$R^{-N}\exp(U(R)+V(R))\prod_p X_p(R)^{k_p}$. Por (2) cada m con masa positiva es a lo sumo $\exp(N+O(N/J))$.

## 4. Masa en primos y sustitución

En la etiqueta $m=p$ de grado j, la diferencia de las series contiene
$$
           \frac1p[z^{N-j}]\,(e^{U+V}+e^{U-V})
                     \ge\frac2p[z^{N-j}]e^U
$$
porque sólo quedan las potencias pares de V. Tomar $N-\sqrt N\le j\le N$. En cada uno de esos grados los primos tienen suma recíproca $(1+o(1))/N$ por (2) y son mayores que $\exp(N-O(N/J))$ con constante absoluta. Los coeficientes de $e^U$ son no negativos y tienen masa $e^{U(1)}$ y primer momento $(J-1)e^{U(1)}$ por derivación. Por tanto hasta $\sqrt N$ se recoge una proporción $1-o(1)$. Normalizar L sólo afecta en un factor $1+o(1)$, de modo que se obtiene probabilidad al menos
$$
           (2-o(1))e^{U(1)}/N=(2-o(1))e^\gamma J/N                \tag{6}
$$
de primos de ese tamaño.

Sea B la parte entera de $e^N$. Empezar con el entero uniforme en $[1,B]$ y, si no tiene divisor primo menor que $e^J$, sustituirlo por una muestra independiente de L. La probabilidad de sustitución es
$$
        P_0=\prod_{p<e^J}(1-1/p)+O(2^{\pi(e^J)}/B)
                          =(1+o(1))e^{-\gamma}/J
$$
por inclusión-exclusión y Mertens. Para q con algún primo menor que $e^J$ la sustitución no afecta al recuento de múltiplos. Para los demás q el recuento retirado en probabilidad era $P_0/q+O(2^{\pi(e^J)}/B)$, de nuevo por inclusión-exclusión. Según (5), el cambio en toda probabilidad de divisibilidad es a lo sumo $\exp(-N+O(N/J))$. La distribución resultante tiene el mismo control de sus átomos y por (6) una masa al menos $(2-o(1))/N$ en primos mayores que $\exp(N-O(N/J))$.

Por último elegir $N=\lceil\log D(1+C_A/\log\log D)\rceil$, con $C_A$ suficientemente grande frente a A y todas las constantes absolutas anteriores. Aquí $N/J\sim 2\log D/\log\log D$. Multiplicar por D la distribución obtenida da (1), incluido el límite uno para cada peso. La masa en primos no pierde el coeficiente porque $N\sim\log D$.

## 5. Sucesiones en todas las escalas

Hay una sucesión de distribuciones de enteros positivos $X_d$ de soporte finito, para $d\ge d_0$, con las siguientes propiedades. Para todo intervalo finito I de esos índices y todo q positivo se tiene
$$
  \left|\sum_{d\in I}\Pr(q\mid X_d)-|I|/q\right|<1,\qquad
  \sum_{d\ge d_0}\Pr(X_d=m)<1\quad\text{para cada m}.
$$
Sin embargo,
$$
   \sum_{d_0\le d\le Y}
       \frac{\Pr(X_d\text{ primo mayor que }d)}d
             \ge(2-o(1))\log\log Y .
$$
Para verlo, usar (1) con $D=d$, $A=1$ y dividir por d. En la prueba se obtuvo también $w_m\le\exp(-\log d/\log\log d)$ para cada m. La suma desde $d_0$ de estas cotas divididas por d converge y se hace menor que uno. La masa en primos se suma por comparación integral.

En todo tramo finito se pueden acoplar las variables para que tomen valores distintos. La matriz de probabilidades tiene suma uno por fila y suma a lo sumo uno por columna, y se pueden añadir filas distribuyendo el déficit de las columnas hasta hacerla doblemente estocástica. Aplicar la descomposición en matrices de permutación. Así, en cada realización del acoplamiento los términos primos seleccionados son coprimos por parejas. La afirmación sobre los restos es sólo en las sumas de probabilidades.

Para una media en un intervalo I, la discrepancia de divisibilidad es por tanto menor que $1/|I|$ por módulo. Si se forman productos de k diferencias de estas medias respecto de $1/q_i$, el módulo del resultado es menor que $|I|^{-k}$, incluso con módulos repetidos. El modelo da la misma ganancia formal que al elevar la discrepancia de un intervalo de enteros a una potencia. Ningún argumento que use únicamente estas cotas de divisibilidad sobre pesos y las sumas por filas y columnas puede bajar el coeficiente dos. Los verdaderos $X_d=n-d$ tienen la relación aditiva entre posiciones, ausente en el ejemplo. No se obtiene un contraejemplo entero.

## 6. Control de coeficientes

Con [grados.py](../../experiments/1210/grados.py) ejecuté un control racional en grados pequeños con $(J,N)=(2,6),(3,8),(4,9)$. Se enumeran las etiquetas de ambas series y se calcula el coeficiente exponencial por derivación formal. Se comparan las sumas de coeficientes por divisor con $1/q$ en la primera y con (4), o cero al haber un cuadrado, en la segunda. Los tres ensayos dan respectivamente 6421, 9735 y 8907 etiquetas, sin divergencias. El corte del primer primo emplea el techo de la exponencial en coma flotante, en estos tres casos 8, 21 y 55. El control no usa la hipótesis asintótica ni prueba los límites en N.
