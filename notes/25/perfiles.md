# Una oscilación con multiplicidad $(\log q)^{o(1)}$

30 diciembre UTC. [Contexto](frontera.md). Se conserva el esquema de épocas de Wang para el **486**. Aquí se reduce la cantidad de residuos que hay que asignar a cada módulo. Esta cantidad aún diverge, por lo que el 25 queda pendiente.

## 1. Enunciado

Para $x$ suficientemente grande escribir
$$
 L_x=\log\log x,\qquad F(x)=L_x^{1/3}(\log L_x)^{2/3}.
$$
Para **cualquier** función $\omega(q)\to\infty$ y cualquier $\epsilon>0$, existen conjuntos de residuos $R_q$ con
$$
                         |R_q|\le \exp(\omega(q)F(q))               \tag{1}
$$
para todos los q suficientemente grandes, tales que la media logarítmica del conjunto que evita $R_q$ para cada $q\le n$ tiene límite inferior cero y superior mayor que $1-\epsilon$. Vale simultáneamente con activación estricta $q<n$.

Las únicas cotas externas que necesitamos son Mertens para los primos y Stirling. La idea es identificar cada entero a cubrir por sus éxitos en una lista de pruebas de residuos. Para tener casi tantos módulos posibles como enteros de un tipo, el precio principal de marcar un primo p debe ser $1/p$. En una pequeña parte de las pruebas se duplica esta probabilidad. Esta duplicación fuerza un déficit al mirar una clase en una posición genérica de su período. Para aprovecharlo se usa el máximo entre varias listas independientes, cuya fluctuación es menor que la de una lista aislada.

## 2. Una época y las pruebas locales

Sea X una potencia de dos grande, $L=L_X$. Elegimos
$$
 R=h L^{1/3}(\log L)^{2/3},\quad H=\lceil e^R\rceil,\qquad
 P=\{p\text{ primo}:L^{10}<p\le X^{1/L^4}\},
$$
donde $1\le h\to\infty$ tan lento como queramos y $h\le\log L$. Poner $\lambda=\sum_{p\in P}1/p=L-O(\log L)$ por Mertens. Tomar $P'\subset P$ con $\beta=\sum_{p\in P'}1/p\in[R,R+1]$, por acumulación de primos. Para cada $p\in P$ poner $r_p=1+1_{P'}(p)$.

Un perfil elige para cada p una lista de $r_p$ residuos distintos. Para un entero n llamamos S a los primos de P en los que n cae en la lista del perfil, y K a su número. Para cualquier perfil fijo y un entero profinito uniforme, o para un n fijo y un perfil de listas uniformes independientes, K es suma de Bernoulli independientes de parámetros $a_p=r_p/p$. Poner
$$
     m=\sum a_p=\lambda+\beta,\qquad
     T(k)=\Pr(K\ge k),\qquad
     \ell=\max\{k:H T(k)\ge1\}.
$$

## 3. Una franja del máximo

Se tiene para L grande
$$
   m+\tfrac12\sqrt{LR}\le\ell\le m+3\sqrt{LR}.                  \tag{2}
$$
Para el extremo superior usar $\mathbb E e^{sK}\le\exp(m(e^s-1))$ y tomar $s=\log(k/m)$ si $k>m$. En $k=m+(3+o(1))\sqrt{LR}$ el exponente de la cota de cola es $-(9/2+o(1))R$. Para el extremo inferior usar
$$
 \Pr(K=k)\ge (1-o(1))e^{-m}m^k/k!\quad(k\le 2L).
$$
En efecto $\prod_p(1-a_p)=(1+o(1))e^{-m}$ y el polinomio simétrico elemental de orden k en $a_p/(1-a_p)$ domina el de los $a_p$. Este último es $m^k/k!$ por la probabilidad de que k muestras independientes de pesos $a_p/m$ no repitan primo. El error de repetición es a lo sumo $k^2\max_p(a_p/m)=o(1)$. Con $k=\lceil m+\sqrt{LR}/2\rceil$, Stirling da exponente $-(1/8+o(1))R$ porque $\log L=o(R)$.

Definir
$$
       D=\left\lfloor R/(10\log L)\right\rfloor,\qquad
                      l=\ell-D,\quad u=\ell+D.
$$
Entonces
$$
              H T(l)\to\infty,\qquad H T(u+1)\to0.                \tag{3}
$$
La razón $\Pr(K=k+1)/\Pr(K=k)$ se acota por
$\sum a_p/(1-a_p)/(k+1)$, multiplicando el polinomio simétrico por el de grado uno y conservando monomios sin repetición. Para $k\ge l$ esa razón es a lo sumo $1-c\sqrt{R/L}$ por (2) con c absoluto positivo, pues $D=o(\sqrt{LR})$. La razón de colas verifica la misma cota por suma. Aplicar D pasos antes de $\ell$ y después de $\ell+1$, pues $D\sqrt{R/L}\to\infty$.

Considerar H perfiles. En la ley profinita la probabilidad de que alguno exceda u tiende a cero cualquiera que sea su elección por la segunda parte de (3). Si se escogen independientemente al azar, para n fijo la primera parte de (3) muestra que la probabilidad de no alcanzar l en ninguno tiende a cero. Además, para n fijo, la probabilidad de que algún perfil tenga $|S\cap P'|>10R$ tiende a cero. Basta aplicar el momento exponencial con $s=1$ a esa parte de media $2\beta$, y multiplicar por H.

## 4. Buscar suficientes módulos por tipo

Tomar las potencias de dos N entre $X^{1/L}$ y $X/4$. Para cada N los módulos estarán en $[N,2N)$ y los enteros objetivo en $[2N,4N)$. Dado un perfil y $S\subset P$ con $|S|\in[l,u]$ y $|S\cap P'|\le10R$, poner $d=\prod_{p\in S}p$. Se tiene $d\le X^{2/L^3}$ por (2). Uniformemente en S, las siguientes dos cuentas valen con error relativo $o(1)$.

* Hay
$$
      \frac{N}{d}\prod_{p\in P\setminus S}(1-1/p)
$$
módulos cuyo conjunto de factores primos en P es exactamente S.
* Hay
$$
      \frac{2N}{d}\,2^{|S\cap P'|}
                 \prod_{p\in P\setminus S}(1-r_p/p)
$$
objetivos que dan S en el perfil.

Para ambas, sumar por las $1$ o $2^{|S\cap P'|}$ clases fijadas módulo d. En cada una hacer inclusión y exclusión en $P\setminus S$ hasta los dos órdenes consecutivos $\lceil100L\rceil$ y uno más. Los términos principales por el resto chino son los truncamientos correspondientes del producto. Su error relativo se anula, ya que los términos omitidos en valor absoluto suman a lo sumo $\sum_{j\ge100L}(2L)^j/j!=o(e^{-3L})$, y ambos productos superan $e^{-2L}$ para L grande por la serie del logaritmo. El error absoluto por redondeo en una clase de d no supera
$$
   (3 X^{1/L^4})^{100L+4}=X^{O(1/L^3)}=o(N e^{-2L}/d),
$$
contando subconjuntos y las dos opciones por primo. Las dos desigualdades de Bonferroni concluyen.

A cada objetivo que alcance l en un perfil, sin exceder u ni $10R$ en la cuenta sobre $P'$ en ese perfil, asignar un perfil así y su S. Por el cociente entre ambas cuentas, para cada perfil y S caben todos sus objetivos en sus módulos, con a lo sumo $4\cdot 2^{10R}$ asignaciones a un módulo, redondeando hacia arriba. Una vez elegido q para n, añadir a $R_q$ el residuo $n\bmod q$. Para cada módulo S es único, aunque varios perfiles lo pueden usar. Por tanto
$$
                   |R_q|\le H\lceil4\cdot2^{10R}\rceil
                                      \le e^{10R}.                 \tag{4}
$$
Nótese que cada objetivo se asigna a lo sumo una vez en total. Como $q<n$, se excluye con ambas convenciones. Por la elección aleatoria de §3, existe una lista conjunta de H perfiles para toda la época que deja sin asignar un peso armónico $o(\log X)$ de esos objetivos. Se usa sólo la esperanza del peso no asignado. Las partes de $[1,X]$ fuera de los intervalos objetivo cuestan $O(1+(\log X)/L)$. Por ello el peso logarítmico normalizado de los supervivientes hasta X tiende a cero.

## 5. El coste en el período completo

Sea y uniforme profinito. Para cada asignación, condicionar a $y\equiv n\bmod q$. Se fuerzan todos los éxitos de S en el perfil elegido. Los indicadores en $P\setminus S$ siguen siendo independientes de parámetros $a_p$, pues q no es divisible por ninguno de estos primos. Su suma de medias es $m-o(1)$, ya que se han retirado a lo sumo $2L$ primos mayores que $L^{10}$. Si todos los perfiles están por debajo o a la altura de u, esta suma de indicadores no supera $2D$. Para $z=1/L$ el coste condicional es por tanto a lo sumo
$$
 z^{-2D}\exp\{-(1-z)(m-o(1))\}
   \le \exp\{-L-R/2\}
$$
para L grande, ya que $m=L+\beta-O(\log L)$ y $2D\log L\le R/5$. La suma de $1/q$ sobre todas las asignaciones es a lo sumo $2$ por N y por ello $O(\log X)=O(e^L)$ en total. Sumando y añadiendo el coste de que algún perfil exceda u, resulta
$$
          \mu\left(\bigcup_{q\text{ en la época}}[R_q]_q\right)
                  \ll e^{-R/2}+ H T(u+1)=o(1).                    \tag{5}
$$
El último coste se paga una sola vez en toda la época. Éste es el motivo de compartir las pruebas entre escalas. Las cotas valen para cualquier asignación admisible de §4.

## 6. Unión infinita

Elegir h que tienda a infinito tan despacio que para q entre $X^{1/L}$ y X se tenga $10R\le\omega(q)F(q)$. Es posible porque $L_q=L+O(\log L)$ en ese tramo y el ínfimo de $\omega$ tiende a infinito en las colas. Imponer que el coste (5) de la época j sea menor que $\epsilon/2^{j+1}$ y su proporción logarítmica superviviente hasta $X_j$ menor que $1/j$. Tras cada época tomar un corte de recuperación tan alto que las densidades logarítmicas hasta él de ambos sistemas finitos difieran en menos de $1/j$ de la densidad periódica. Esto es posible pues a partir de todo el prefijo los dos sistemas son periódicos. Iniciar la época siguiente con todos los módulos por encima de ese corte. Dejar vacíos los demás $R_q$. La pérdida en el período de cada prefijo finito es menor que $\epsilon/2$, y las épocas futuras no afectan ninguna de las dos medias ya tomadas. Con (4) se prueba el enunciado.

El factor que todavía impide M igual a uno en (4) es doble. La disponibilidad de diferentes perfiles concentra el máximo y cuesta H. Las pruebas con dos residuos en algunos primos permiten que la media supere L en (5), pero aumentan el número de objetivos de un tipo frente al de módulos. No se ha deducido un contraejemplo para el 25.
