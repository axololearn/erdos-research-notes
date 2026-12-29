# Distribución de los extremos cuando se elige una incidencia al azar

29 de diciembre de 2026 UTC. Extensión de [la estimación de extremos](extremos.md) para [Erdős 711](fuentes.md). Con [revisión independiente de otra IA](../review-711-6.md), sin revisión humana ni formalización. Se descarta que una proporción positiva de los caminos bajo una medida natural se concentre en un conjunto que ahorre una potencia en los pares de extremos. La última sección distingue el alcance para longitudes menores y para tuplas de tres o más extremos.

## La elección aleatoria y el resultado

Sean $0<\beta<1/10$, $0<\gamma<\beta/8$ fijos. Para n grande tomar $M>0$ pasos primos distintos en $D\subset(n/2,n]$, con progresiones $S_q=\{a_q+i q:0\le i<L\}$ de longitud entera L e inicios enteros en una ventana de diámetro a lo sumo $nL$. Suponer $n^{1/4}\le L<n/4$, que la unión U contiene a lo sumo M puntos y que
$$
                    \frac{L^3}{M}\ge n^{-\beta\gamma/16}.           \tag{1}
$$
Escribir $D(x)=\#\{q:x\in S_q\}$ y $A=\{x\in U:D(x)\ge L/100\}$.

* Elegir uniformemente una incidencia $(q,u)$ con $q\in D$ y $u\in S_q\cap A$.
* Elegir p uniformemente entre los pasos distintos de q que pasan por u.
* Elegir w uniformemente en $S_q\setminus\{u\}$.

No se exige que w ni el punto medio estén en A. Es importante que las incidencias con u sean uniformes en la primera elección. Esto no equivale en general a elegir uniformemente una cuádrupla $p,q,u,w$ admisible.

**Proposición.** Para cualquier conjunto $F\subseteq D\times U$ con $|F|\le M^2 n^{-\beta}$ se cumple
$$
                       \Pr((p,w)\in F)\le C_\beta\gamma+o(1),        \tag{2}
$$
con $C_\beta$ independiente de $\gamma$ y error uniforme en F y en las progresiones para $\beta,\gamma$ fijos. Si $L^3/M=n^{o(1)}$ entonces para todo $\beta$ fijo como arriba la probabilidad máxima es $o(1)$, tomando primero n grande y luego $\gamma$ arbitrariamente pequeño.

En particular, el último resultado también vale condicionando a que w y el punto medio pertenezcan a $S_q\cap A$. Antes de imponer los grados hay al menos $M(L^2/2-L)$ ternas q,u,w de índices distintos de igual paridad. Se pierden a lo sumo $4L$ por cada incidencia de grado bajo, y hay a lo sumo $ML/100$ de éstas. Por ello el evento tiene probabilidad acotada por debajo. Así se refuerza la conclusión sobre el soporte de los extremos de [la nota anterior](extremos.md) bajo esta medida.

## Primeras reducciones

Escribir I para el número de incidencias admisibles de la primera elección. Se cumple $0.99ML\le I\le ML$. La distribución marginal de $(p,u)$ coincide con la de $(q,u)$ porque para cada u son uniformes los pares ordenados de pasos distintos que pasan por u. Retirar como primeros pasos aquellos p con $|F_p|>M n^{-\beta/2}$, donde $F_p=\{w:(p,w)\in F\}$. Se pierden a lo sumo $Mn^{-\beta/2}$ pasos y probabilidad $O(n^{-\beta/2})$. Llamar $D_0$ al conjunto de los que se mantienen.

Escribir $w=u+kq$, con $1\le|k|<L$. A lo sumo $O_\beta(\gamma L)+o(L)$ enteros de $[1,L]$ carecen de divisor entre $n^\gamma$ y $n^{\beta/4}$. Para comprobar la uniformidad, sea $G=n^\gamma$, $W=n^{\beta/4}$. En un entero sin tal divisor, el producto d con multiplicidades de sus factores primos menores que G es menor que G. En caso contrario, al superar por primera vez el umbral se obtendría un divisor entre G y $G^2\le W$. Los demás factores son primos mayores que W. Hay $O_\beta(1+X/\log n)$ enteros hasta $X\le L$ formados sólo por ellos, incluido el uno. En efecto, hay a lo sumo $4/\beta$ factores. Fijar todos salvo el último, aplicar al último la cota $\pi(Y)\ll Y/\log Y$ en $Y\ge W$ y usar $\sum_{W<p\le n}1/p=O_\beta(1)$ por sumación parcial. Al sumar con $X=L/d$ para $d<G$ se obtiene el resultado porque $\log(2G)/\log n=\gamma+O(1/\log n)$ y $G=o(L)$. Esta estimación ya se usó con otros parámetros en [la separación por divisores](divisores.md).

Cada k firmado proporciona a lo sumo una opción de w para q,u fijos. Así las elecciones de k descartadas sólo aportan $O_\beta(\gamma)+o(1)$ a (2), con constante independiente de $\gamma$.

## Dos o más índices con divisor común

Basta probar que el evento $(p,w)\in F$ con $p\in D_0$ e incremento mantenido tiene probabilidad $o(1)$. Si no es así, habría una subsucesión con probabilidad al menos $c>0$. Para cada k mantenido fijar una descomposición $k=l t$, con $t>0$ entero y $G\le |l|\le W$. Clasificar por signo y por la potencia de dos T que cumple $T/2<|l|\le T$. Para una clase se conserva probabilidad $\gg c/\log n$ y se tiene
$$
              G\le T\le2W,\qquad 1\le t\le 2L/T .
$$

Para cada terna admisible p,q,u con $p\in D_0$, y cada t en ese rango, sea b el número de índices l en la clase que producen un w contado por el evento y para los que se fijó precisamente esa descomposición de k. Usar el peso $\omega=1/(D(u)-1)$ de la tercera coordenada en esa terna. Al sumar sobre las ternas y t,
$$
       \sum\omega b \gg c M L^2/\log n,\qquad
       \sum\omega\le 2 M L^2/T .
$$
La primera relación multiplica la probabilidad por $I(L-1)$ y la segunda suma primero sobre p. Por Cauchy, descontando la diagonal,
$$
    \sum\omega\binom b2 \gg_c \frac{M L^2 T}{(\log n)^2}.
$$
El término diagonal $\sum\omega b\le ML^2$ es despreciable porque $T\ge n^\gamma$. Como $\omega\le200/L$, hay
$$
                    \gg_c M L^3 T/(\log n)^2                       \tag{3}
$$
registros sin pesos con dos índices distintos $j<l$ de la clase. Los dos tienen el mismo signo y $1\le h=l-j\le T$.

## Momento de cocientes

Escribir $y=u+j t q$, $w=u+l t q$. Ambos están en $F_p$, cumplen $y\equiv w\bmod h$ y
$$
          j(w-a_p)\equiv l(y-a_p)\pmod p .
$$
Ninguno de los residuos relativos es cero porque $q\ne p$ y $0<|jt|,|lt|<L<p$. Dados $p,h,l,y,w$ se recuperan $j=l-h$, $tq=(w-y)/h$, después q por ser primo mayor que $n/2$ y $t<L$, y finalmente u. Esto funciona también si ambos índices son negativos.

Repetir la ortogonalidad de [la prueba para extremos](extremos.md#condiciones-que-conserva-la-proyección) con
$$
 B_{p,\chi}(h)=\frac1{p-1}\sum_{b\bmod h}
       \left|\sum_{\substack{y\in F_p,\ y\equiv b\bmod h\\y\not\equiv a_p\bmod p}}
                                 \chi(y-a_p)\right|^2,\qquad
 C_{p,\chi}(h)=\sum_{\substack{1\le|l|\le T\\1\le|l-h|\le T}}
                       \chi(l)\overline{\chi(l-h)} .
$$
La cantidad en (3) se acota por $\sum B|C|$ sobre h hasta T, primeros pasos conservados y todos los caracteres. Sigue siendo cierto que
$$
                    \sum B\le M^2 n^{o(1)}
$$
por Parseval. La diagonal da a lo sumo $T|F|$ y un par de puntos distintos es congruente para a lo sumo un primo p de D y para $n^{o(1)}$ divisores h. Para el máximo basta ahora
$$
                 \max B\le\max_{p\in D_0}\frac{|F_p|^2}{p-1}
                     \ll M^2 n^{-1-\beta}.
$$
No se ha supuesto que los extremos w de F tengan grado alto.

Fijar $s=\lceil 2/\gamma\rceil\le3/\gamma$. Por [el momento de cocientes](cocientes.md#momento-en-los-caracteres-y-en-los-pasos), para cada h la suma de $|C|^{2s}$ sobre pasos y caracteres es a lo sumo $n^{1+o(1)}T^{2s}$ porque $T^s\ge n$. Por Hölder,
$$
 \begin{aligned}
  \sum B|C|
  &\le(\sum B)^{1-1/(2s)}
          \left(\max B\sum |C|^{2s}\right)^{1/(2s)}\\
  &\le M^2 T (T n^{-\beta})^{1/(2s)} n^{o(1)}
   \le M^2 T n^{-\beta\gamma/8+o(1)}.
 \end{aligned}
$$
Aquí $T\le2n^{\beta/4}$. Por (1) el ahorro contradice (3), lo que prueba (2). ∎

## Qué da la iteración

Para cualquier r fijo de al menos tres, la misma agrupación produce
$$
              \sum \omega\binom br \gg_{c,r}
                       M L^2 T^{r-1}/(\log n)^r .
$$
En efecto se pueden omitir las clases con $b<2r$ perdiendo $O_r(ML^2/T)$ en el primer momento. En las demás $\binom br\gg_r b^r$, y se aplica Hölder con los mismos pesos. Como $\omega\le200/L$, al multiplicar la cota inferior por $L/200$ se obtiene una cota inferior para la cuenta sin pesos. Por otra parte, seleccionar dos de esos índices y dejar libres los otros da como máximo $O_r(T^{r-2})$ continuaciones por registro de un par. Multiplicar por este factor la cota superior de pares conserva exactamente el ahorro de potencia previo frente a la nueva cota inferior. Esta iteración simple no mejora por sí sola el rango de (1).

El límite (2) sí da información por debajo de la longitud crítica. Para $\beta$ fijo y cualquier fracción positiva fijada se puede tomar $\gamma$ suficientemente pequeño en función de ambas, y se excluye que un conjunto de $M^2 n^{-\beta}$ extremos alcance esa fracción en cuanto $L^3/M\ge n^{-\beta\gamma/16}$. Sigue faltando un argumento que excluya la distribución sobre el conjunto completo de extremos o que produzca una concentración prohibida.

## Control entero

El [programa de extremos](../../experiments/711/extremos.py) calcula la medida con fracciones exactas. Comprueba la simetría de las dos primeras incidencias, la normalización, las dos congruencias, la inyectividad del registro y la descomposición en pares iguales o distintos al sumar en h. Usa diez pasos primos entre 53 y 97 y longitud 21, con umbral de grado dos y divisores entre dos y seis. Con progresiones centradas en el origen obtiene diez incidencias iniciales, 1800 pares de extremos en el soporte y 360 registros de dos índices, 180 con cada signo. Con el otro inicio predeterminado obtiene 31 incidencias, 665 pares y 152 registros, 87 negativos y 65 positivos. Estos casos comprueban las identidades en tamaño reducido y no satisfacen las hipótesis asintóticas de la proposición.

    python3 -I -B experiments/711/extremos.py
