# Constante de desviación en Waiter–Client con sesgo fijo

29 de diciembre de 2026 UTC. Desarrollo conjunto de IA a partir de [ofertas](ofertas.md), sin revisión humana ni formalización. Se usa el juego auxiliar con ofertas completas de $q+1$ aristas y los restos azules. La regla no es la de [Erdős 778(iii)](https://erdosproblemaday.com/problem/778).

## 1. Resultado

Sea $D_q(n)$ el valor del grado rojo máximo en $K_n$, con el oferente maximizándolo y el elector minimizándolo, según [ofertas, §1](ofertas.md). Para todo entero fijo $q\ge1$, cuando $n\to\infty$,
$$
       (q+1)D_q(n)=n-1+\sqrt{q n\ln n}
           +O_q\!\left(\sqrt{\frac n{\ln n}}\ln\ln n\right).       \tag{1}
$$
En particular la constante ante $\sqrt{n\ln n}$ en el grado para $q=1$ es $1/2$. La pregunta 5.1 de [Krivelevich y Trumer](https://arxiv.org/pdf/1807.11109#page=23) se refiere a esa constante. La posibilidad de $1/\sqrt2$ en su introducción, inspirada en la coloración aleatoria, es incompatible con (1). La fórmula incluye también el orden de error pedido para $q\ge2$ fijo en su pregunta 5.2. No se presupone que estas preguntas sigan abiertas en toda la literatura.

Para la cota inferior basta afinar la estimación de un paseo de la nota anterior. La novedad del argumento superior es combinar la minimización de una suma de exponenciales con un control por sumas de subconjuntos una vez que todas las aristas de una oferta tienen algún extremo de puntuación alta. Las copias detenidas del potencial cuentan cuantos vértices han llegado a cada nivel en algún momento, aun si se retiran después.

## 2. Pesos y estados de un turno

Sea $x_i$ la suma actual en el vértice i de q por cada roja y $-1$ por cada azul, y $c_i$ el número de incidencias ya coloreadas allí. Poner
$$
 \lambda=\sqrt{\frac{\ln n}{qn}},\quad
 \psi=\ln\frac{e^{q\lambda}+qe^{-\lambda}}{q+1},\quad
 \beta=\frac{\psi}{\lambda}=\frac{q\lambda}2+O_q(\lambda^2).
$$
Para n suficientemente grande $0<\beta<1$. Cada vértice tiene un contador $d_i$, inicialmente cero, cuya actualización se dará en la sección 3. Usar
$$
 z_i=x_i-\beta c_i-qd_i,\quad W_i=e^{\lambda z_i},\quad
 T=\sqrt n(\ln n)^4 .
$$
Un vértice está activo en el turno si **antes** de la oferta $W_i\ge T$. Puede dejar de estarlo y volverlo a estar. Todos los cambios de una oferta se computan a la vez.

Además de una copia permanente de $W_i$, sumar por i una copia por cada nivel de la lista
$$
             2,4,8,\ldots,2^a,\ T,\qquad 2^a<T\le2^{a+1}.
$$
Cada copia de la lista sigue a $W_i$ hasta el primer estado en que alcanza o supera su nivel. Entonces queda congelada en el valor alcanzado, incluido el posible exceso. La copia permanente nunca se congela. Sea M el número total de copias por vértice, $M=O(\ln n)$, y $\Phi$ la suma de todas. Al comienzo $\Phi=nM$. En cada i escribir $m_i$ para el número de copias que todavía pueden variar, incluida la permanente. Si i está activo, $m_i=1$.

Dos consecuencias válidas tras cada prefijo hasta el estado t, incluida la posición inicial y con $K(t)$ el número de vértices que fueron activos en algún estado hasta entonces, son
$$
 K(t)T\le\Phi(t),\qquad
 \sum_i \min\big\{T,\max_{0\le u\le t} W_i(u)\big\}
        \le 2n+2\Phi(t).                                           \tag{2}
$$
En la segunda, para cada máximo truncado al menos dos tomar el mayor nivel alcanzado. Su copia permanece al menos en la mitad de ese máximo. Los menores que dos cuestan en total menos de $2n$.

## 3. Estrategia del elector

Llamamos cubierta una oferta en que cada arista tiene al menos un extremo activo.

**Oferta no cubierta.** No incrementar ningún contador $d_i$. Sea $r_i$ el número de aristas ofrecidas incidentes en i. Elegir la arista ij que minimice la suma de los siguientes precios de sus dos extremos,
$$
           m_i W_i e^{-\lambda(1+\beta)r_i}.                    \tag{3}
$$
Esta elección minimiza la nueva suma $\Phi$. En efecto, si i no recibe la roja, su factor de cambio en las copias vivas es $e^{-\lambda(1+\beta)r_i}$. Si la recibe se multiplica además por $e^{(q+1)\lambda}$. Una copia que se congela justo ahora aún cobra el cambio. Con elección uniforme entre las $q+1$ aristas, el factor medio es a lo sumo uno, pues para $r\ge0$ entero
$$
 e^{-\lambda(1+\beta)r}\left(1+\frac r{q+1}
                      (e^{(q+1)\lambda}-1)\right)\le 1.         \tag{4}
$$
Esto se obtiene de $(1+u)^r\ge1+ru$ y $e^{\lambda(1+\beta)}=1+(e^{(q+1)\lambda}-1)/(q+1)$. La suma no aumenta. Además, hay una arista con ambos extremos inactivos. Su precio total es a lo sumo $2MT$. Por (3), todo extremo de la roja termina con
$$
                 z_i\le B:=\lambda^{-1}\ln(2MT)+4(q+1),       \tag{5}
$$
ya que $m_i\ge1$, $r_i\le q+1$ y el incremento de z es a lo sumo q. Los demás vértices no suben.

**Oferta cubierta.** Para cada arista designar arbitrariamente un representante activo entre sus extremos. El otro extremo es secundario. Si el secundario también está activo, incrementar su $d_i$ en uno por esa incidencia, sea de la arista roja o de una azul. No incrementar $d_i$ por ninguna otra incidencia. Un vértice puede ser representante en unas aristas y secundario en otras de la oferta. Poner $a_i$ igual al número de aristas que representa. Elegir una arista cuyo representante i minimice, entre todos los representantes,
$$
                         W_i e^{-\lambda(1+\beta)a_i}.         \tag{6}
$$
La escala (6) usa las multiplicidades como representante, incluso si en la misma oferta hay aristas en que i actúa como secundario.

Para los activos el incremento de z debido a incidencias secundarias es siempre no positivo por el descuento q. Por las incidencias como representante es exactamente
$$
         -(1+\beta)a_i+(q+1)\mathbf 1_{\{i\text{ representa la roja}\}} .
$$
Así la suma de sus copias permanentes nuevas se acota superiormente omitiendo las incidencias secundarias. Esa cota superior se minimiza con (6), y bajo elección uniforme la cota tendría media a lo sumo la suma anterior por (4) con $r=a_i$. Las demás copias de los activos ya están congeladas.

Entre los inactivos sólo puede haber aumento en el secundario de la arista roja. Si es un vértice j inactivo, el aumento total en sus copias es a lo sumo
$$
                     M(e^{q\lambda}-1)W_j=O_q(M\lambda W_j).    \tag{7}
$$
Sin tal secundario no hay aumento. En los restos finales de menos de $q+1$ aristas se usa el color azul reglamentario, sin incrementar $d_i$, y no sube ninguna copia.

## 4. Coste acumulado

Siempre $\Phi\le2nM$ para n suficientemente grande. Si no, sea t el primer estado que rebasa esa cantidad. Cada aumento hasta t se carga por (7) a una arista roja ij con representante i activo en el estado previo y j inactivo allí. Para cada i fijado las j son distintas por simplicidad del grafo. En cada cargo $W_j$ es menor que T. Por (2), se obtiene
$$
  \Phi(t)-nM\le O_q(M\lambda)\,K(t-1)(2n+2\Phi(t-1))
       \le O_q\left(\frac{\lambda n^2 M^3}{T}\right)=o(nM).
$$
En efecto $\lambda n M^2/T=O_q((\ln n)^{-3/2})$. Es una contradicción.

Sea A el conjunto de vértices que fueron activos alguna vez en la partida, y $k=|A|$. En particular
$$
             k\le 2nM/T=O(\sqrt n/(\ln n)^3),\qquad d_i\le k.   \tag{8}
$$
Cada incremento del contador es por una arista entre dos elementos de A y una misma arista nunca se repite. Usamos A sólo en el análisis posterior, sin que el elector tenga que predecirlo.

## 5. Sumas de subconjuntos y recuperación de los saldos

Poner $C=4(q+1)$. Tras todo turno, para todo subconjunto $S\subseteq A$ de tamaño j,
$$
              \sum_{i\in S}z_i\le f(j):=jB+Cj(2k-j).           \tag{9}
$$
Al principio es inmediato. Para el paso inductivo basta comprobar (9) para los subconjuntos cuyos elementos quedan todos por encima de B tras el turno. En efecto los restantes se obtienen agregando vértices con valor final a lo sumo B y $f(j)-f(j-1)\ge B$ para $1\le j\le k$. Ningún subconjunto así puede subir en una oferta no cubierta por (5) ni al cerrar los restos. En una cubierta todos sus elementos ya eran activos al empezar el turno, pues desde abajo de T sólo se puede incrementar z en q.

Supongamos que sube la suma de uno de esos subconjuntos en una oferta cubierta. Debe incluir al representante i de la roja y omitir a algún representante h de otra arista de la oferta. Si los incluyera a todos, la contribución de representantes sería a lo sumo $(q+1)-(1+\beta)(q+1)\le0$ y las secundarias no ayudarían. Por (6), antes de jugar,
$$
                      z_i-z_h\le (1+\beta)(a_i-a_h)\le 2q .
$$
Sumando las dos cotas inductivas para $S\setminus\{i\}$ y $S\cup\{h\}$, la suma anterior en S era a lo sumo
$$
            \tfrac12(f(j-1)+f(j+1))+q=f(j)-C+q .
$$
El aumento en S es a lo sumo q, lo que prueba (9).

Los vértices que nunca fueron activos están por debajo de B. Aplicando (9) con $j=1$ para los demás, si los hay, y volviendo a x por (8), se tiene
$$
 \begin{aligned}
 \max_i x_i
   &\le B+2Ck+\beta(n-1)+qk\\
   &\le \frac{\ln n}{2\lambda}+\frac{qn\lambda}{2}
         +O_q(\lambda^{-1}\ln\ln n+n\lambda^2+k)\\
   &=\sqrt{qn\ln n}+O_q\!\left(\sqrt{\frac n{\ln n}}\ln\ln n\right).
 \end{aligned}
$$
Esto demuestra el lado superior de (1).

## 6. Ajuste del lado inferior

Reutilizar [ofertas, §2](ofertas.md), con $b=\lfloor n/\ln n\rfloor$, $r=n-b$ centros, y las barreras
$$
       H=\left\lceil\sqrt{qn(\ln n-8\ln\ln n)}\right\rceil,
       \qquad L=\lceil 2\sqrt{qn\ln n}\rceil .
$$
Para los incrementos independientes Y de aquella nota se cumple
$$
       \Pr[S_r\ge H]\gg_q n^{-1/2}(\ln n)^{7/2}.               \tag{10}
$$
En efecto $S_r=(q+1)Z-r$ donde Z es binomial con parámetros r y $p=1/(q+1)$. Para cada entero $\ell$ con $H\le s=(q+1)\ell-r\le H+\sqrt{n/\ln n}$, la fórmula de Stirling da
$$
 \Pr[Z=\ell]\gg_q r^{-1/2}
       \exp\left(-\frac{s^2}{2qr}-O_q(|s|^3/r^2)\right).
$$
Aquí se usa la expansión de $u\ln(u/p)+(1-u)\ln((1-u)/(1-p))$ en $u=\ell/r$ alrededor de p, con segundo término $(u-p)^2/(2p(1-p))$ y resto $O_q(|u-p|^3)$. Como $s^2/(2qr)=(\ln n)/2-4\ln\ln n+O_q(1)$ y hay $\gg_q\sqrt{n/\ln n}$ enteros, resulta (10).

La probabilidad de tocar abajo en los primeros r pasos es a lo sumo $n^{-2+o(1)}$. Para verlo, parar la martingala $\exp(-\theta S_j-j\psi(-\theta))$ en la primera visita a $S_j\le-L$ o al llegar a r, con $\theta=L/(qr)$. La esperanza en el tiempo acotado sigue siendo uno y en caso de visita el valor es al menos $\exp(\theta L-r\psi(-\theta))$. La estimación sale de $\psi(-\theta)=q\theta^2/2+O_q(\theta^3)$.

Restar esta probabilidad de (10) deja una cota inferior para $p_r(0)$ de ese mismo orden. En (2) de [ofertas](ofertas.md), $bp_r(0)\gg_q\sqrt n(\ln n)^{5/2}$ domina $q(H+L-1)$. El oferente puede terminar conservando $H-q$ en un solo vértice con las ofertas incidentes del final de la sección 3 de aquella nota. Esto prueba el lado inferior de (1). Esta precisión del error no exige un control simultáneo del grado mínimo. Para la versión simultánea sigue aplicándose la cota de [ofertas](ofertas.md).
