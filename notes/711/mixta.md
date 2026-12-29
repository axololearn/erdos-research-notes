# Energía mixta de las posiciones y recuperación con dos residuos auxiliares

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 711](fuentes.md). [Revisión adversarial de IA](../review-711-28.md) sin objeciones invalidantes. Se incorpora la precisión sobre la ventana y se mejora el denominador de la tasa de $1+4\gamma$ a $1+2\gamma$ por las dos observaciones finales de la revisión. La cota de [energía](energia.md) se refuerza directamente por el recuento de [colas](colas.md#un-máximo-de-triples-para-cada-razón). La clave para la aplicación es que basta que **una** posición tenga grado alto, aun al comparar dos progresiones a partir de un punto cualquiera.

## 1. Una posición de grado alto y las demás libres

Tomar M primos distintos de $(n/2,n]$, con progresiones enteras de longitud L e inicios arbitrarios, todas sus posiciones en una misma ventana de diámetro a lo sumo $nL$. Suponer $1\le L<n/4$ y que la unión U tiene a lo sumo M puntos. Sea A el subconjunto de posiciones de grado al menos D, donde $1\le D\le L$.

Para enteros no nulos $a,b,c$ y cualquier entero e, sea J la cantidad de los M primos que dividen $bc$. Si $J<D$ se tiene
$$
 \#\{(x,y,z)\in A\times U\times U: ax+by+cz=e\}
             \le \frac{2M^2}{D-J}.                                      \tag{1}
$$
En particular, para $r(s)=|\{(x,y)\in A\times U:y-x=s\}|$,
$$
             \sum_s r(s)^2\le 2M^3/D .                                  \tag{2}
$$

**Prueba.** Cada terna de (1) admite al menos $D-J$ primos p de progresiones que pasan por x y que no dividen $bc$. Para cada uno, sustituir x por el inicio $a_p$ de su progresión módulo p. El residuo de y determina biyectivamente el de z mediante $b y+c z\equiv e-a a_p\bmod p$. Para cada pareja y,z hay como máximo un x por la ecuación entera. La cuenta para p está acotada por la suma de cuadrados de las ocupaciones de U módulo p, por Cauchy. Al sumar en p, la diagonal cuesta a lo sumo $M^2$ y cada par distinto aparece a lo sumo una vez, pues $nL<(n/2)^2$. Esto prueba (1). Para (2) contar $y-x=w-z$ con $x\in A$ y $y,z,w\in U$, fijando w y usando (1) con $J=0$. Se cuentan en particular todas las parejas de representaciones de r. ∎

Para coeficientes de tamaño polinómico en n se tiene $J=O(1)$ con constante dependiente del exponente. El argumento anterior mejora (1) de [energía](energia.md) al exponente uno en D, e igualmente su cota de ternas en el rango indicado. Si $D=L^{1-o(1)}$ y $L\ge n^\epsilon$, la exclusión de razones cortas de aquella nota vale ahora con suma de exponentes menor que $1/2$ en vez de $1/16$. En efecto hay $O(M^2L^{-1+o(1)})$ ternas por razón, y su mismo argumento de Cauchy da $M L^{\beta+\gamma-1/2+o(1)}$ puntos esperados en clases malas. Aquí $\beta,\gamma$ son los de aquella exclusión y en lo que sigue se redefine $\gamma$.

## 2. Recuperación de la incidencia

Escribir $\alpha_0=1.67513\ldots$ para la mayor raíz de $x^3-4x+2$. Fijar $\alpha_0<\alpha<2$, $\gamma=\alpha-1$ y parámetros fijos
$$
     \eta\ge0,\qquad\beta>0,\qquad
     \gamma(1+\eta)+(1+\gamma)\beta<1,\qquad
     \rho=\frac{1-\gamma(1+\eta)-(1+\gamma)\beta}{1+2\gamma}>0 .
$$
Sea $n=L^{3+\eta+o(1)}$ y tomar los M pasos y las progresiones del apartado anterior. Elegir un primo R uniforme de $n/L^\beta$ a $2n/L^\beta$.

**Teorema.** Con probabilidad $1-o(1)$ en R, hay a lo sumo $M L^{1-\rho+o(1)}$ incidencias $(p,x)$ que comparten la pareja $(p\bmod R,x\bmod R)$ con alguna otra incidencia distinta. Para $\eta=0$ esto cubre cualquier
$$
                       0<\beta<2/\alpha_0-1=0.1939\ldots .
$$
Se mejora así el umbral de [sincronía](sincronia.md) y de [su extensión](listas.md#ajuste-de-la-recuperación-por-el-mismo-módulo). El conteo de las propias incidencias sigue siendo demasiado pequeño para forzar una contradicción por el tamaño del espacio de llegada.

### Un conjunto de parejas de posiciones

Usar $K_0=\lceil L^{1-\rho}\rceil$ y $D=L^{1-\rho}$. En particular $K_0$ y D tienden a infinito pues $\rho<1/4$. Para cada R poner
$$
 W=\{(x,b)\in A\times\mathbb Z:\ b\ne0,\ x+Rb\in U\},\qquad
 V_b=|\{x:(x,b)\in W\}|,\qquad V=\sum_b V_b.
$$
Con probabilidad $1-o(1)$ se cumplen simultáneamente
$$
                V\le M L^{\beta+o(1)},\qquad
                \sum_b V_b^2\le M^2 L^{\beta-1+\rho+o(1)}.             \tag{3}
$$
En efecto, las dos cantidades son las sumas de $r(s)$ y $r(s)^2$, respectivamente, sobre los s no nulos divisibles por R. Cada $0<|s|\le nL$ sólo tiene un número acotado de divisores primos en la banda. Por el teorema de los números primos, la probabilidad de divisibilidad es a lo sumo $L^{\beta+o(1)}/n$. Usar $\sum_s r(s)\le M^2$, (2), $M\le n$ y Markov con factor $\log L$. Se trabaja en el evento de (3).

### Las progresiones en W

Sea s el entero fijo del [resultado de proyecciones de Katz y Tao en forma de índices enteros](listas.md#dos-resultados-previos) para $\alpha$. Los índices de p con posiciones fuera de A suman sobre p a lo sumo $MD$.

Como $2L<R<n/2$, dos incidencias con los mismos residuos deben, si son distintas, venir de dos pasos distintos $p,q=p+Rh$. Para p y q fijos, el desfase $i-j$ de sus índices es único por la congruencia $(i-j)p\equiv a_q-a_p\bmod R$ y $|i-j|<L$. Las parejas de índices que dan posiciones congruentes forman un tramo de longitud $m=L-|i-j|$. Si $m<K_0$, la primera incidencia está en uno de los dos extremos de $K_0$ posiciones, por lo que todos estos casos afectan a lo sumo $2MK_0$ primeras incidencias.

Para los demás agrupar por $K\le m<2K$ con $K=2^j K_0$, $j\ge0$. En **cada grupo** llamar malo a p si pierde más de $K/(100(s+1))$ de sus posiciones. Hay $O_s(MD/K)$ pasos malos en el grupo. Cada tramo simultáneo de la primera progresión es inicial o final y de longitud menor que $2K$. Por ello todas las primeras incidencias de los pasos malos en el grupo cuestan a lo sumo $O_s((MD/K)K)=O_s(ML^{1-\rho})$. Se han contado primeras incidencias, no parejas. Mantener p bueno sin exigir que el segundo paso lo sea.

Cada par de pasos conservado da, sobre los primeros K índices del tramo simultáneo, una progresión de vector $(p,h)$ en las coordenadas $(x,b)=(x,(y-x)/R)$ para $x=a_p+i p$, $y=a_q+j' q$, donde $j'$ es el índice de q. A lo sumo $K/(100(s+1))$ términos se pierden por x fuera de A y a lo sumo uno por $b=0$, ya que $h\ne0$. Los demás están en W. Todos los vectores del grupo son distintos, pues p y h determinan q y el desfase es único.

### Proyectar a la vez en las dos coordenadas

El resultado de proyecciones citado vale también para entradas y salidas en $\mathbb Z^2$, pues se pueden enviar los vectores $(v,w)$ a $v+Cw$ con un entero C que distinga todos los vectores finitos de salida, sin aumentar ningún tamaño de proyección de entrada.

Para cada entero
$$
                        K/(10s)\le d\le K/(5s)
$$
cada progresión aporta $\gg K$ elecciones del primer índice l de un patrón $l,l+d,\ldots,l+sd$ completamente en W. En efecto se pierden a lo sumo $(s+1)(K/(100(s+1))+1)$ elecciones por los términos ausentes y hay $K-sd$ elecciones totales.

Partir los enteros b en bandas consecutivas disjuntas de $\lceil K L^\beta\rceil$ enteros y ampliarlas agregando a cada una la siguiente. Asignar a cada progresión la banda ampliada B correspondiente a la banda original de su b mínimo. Puesto que $|h|\le n/R\le L^\beta$, todo el tramo de K posiciones cabe allí.

Agrupar los patrones por esa banda y los dos residuos de la posición inicial en W módulo d. Sea $m_d(B,c,e)$ el número de puntos de W con $b\in B$ y $x\equiv c,\ b\equiv e\bmod d$. En una misma clase los $s+1$ puntos de cada patrón pertenecen a esa misma clase y tienen la forma $v+j u$, $0\le j\le s$, con $u=d(p,h)$. El número de vectores u es a lo sumo $O_\alpha(m_d(B,c,e)^\alpha)$. Cada u permite a lo sumo $1+K/d=O_s(1)$ índices iniciales l en la clase, porque p es primo mayor que d. Si el grupo de longitud K contiene J progresiones, resulta para cada d
$$
                  JK\ll_\alpha \sum_{B,c,e} m_d(B,c,e)^\alpha .             \tag{4}
$$

Denotar por $n_d(c,b)$ las ocupaciones por residuo c de x y **valor entero** b de la segunda coordenada. En cada banda ampliada B y cada clase e hay a lo sumo $O_s(L^\beta)$ valores de b, ya que $d\gg_s K$. Por Cauchy y porque cada b pertenece a sólo dos bandas ampliadas se tiene
$$
              \sum_{B,c,e} m_d(B,c,e)^2\ll_s
                       L^{\beta}\sum_{c,b} n_d(c,b)^2 .
$$
Promediando en d en la banda indicada, dos x distintos en una sección de b fijo sólo coinciden en el residuo para $L^{o(1)}$ valores de d, por la cota del número de divisores de su diferencia no nula. Por (3),
$$
 \begin{aligned}
  \mathbb E_d\sum_{B,c,e}m_d(B,c,e)^2
      &\le L^{\beta+o(1)}
         \left(V+\frac1K\sum_b V_b^2\right)\\
      &\le M L^{1+\eta+2\beta+2\rho+o(1)} .
 \end{aligned}
$$
Se usaron $K\ge K_0$ y $M\le n$. Tomar d con segundo momento no mayor que su media e interpolar con el primer momento, a lo sumo $2V$, en (4). Queda
$$
           JK\le M L^{\beta+\gamma(1+\eta+\beta+2\rho)+o(1)}
                =M L^{1-\rho+o(1)} .
$$
Las J progresiones del grupo se obtuvieron acortando tramos de longitud menor que $2K$, así que éste es también un límite para el número de parejas ordenadas de incidencias del grupo absorbiendo el factor dos en $L^{o(1)}$. Sumar sobre los $O(\log L)$ grupos y agregar las primeras incidencias descartadas demuestra el teorema. ∎
