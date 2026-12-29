# Recorte aleatorio y reparación en los haces de cualquier plano

29 de diciembre de 2026 UTC. Prueba candidata para una cota logarítmica de [Erdős 1159](fuentes.md). El tope se incluye y todos los logaritmos son naturales.

## Teorema

Hay una constante absoluta A tal que en **todo** plano proyectivo finito de orden q suficientemente grande existe un conjunto S con
$$
      1\le |S\cap L|\le
      \left\lceil \mathrm e\log q-\tfrac12\log\log q+A \right\rceil
                      \qquad\text{para toda recta }L.                  \tag{1}
$$
Se puede pedir además $|S|=q\log q+O(q)$.

La cota general de Erdős, Silverman y Stein recogida en [el registro del problema](https://erdosproblems.ai/wiki/problems/set_systems/E1159) tiene constante principal $2\mathrm e$. Para planos desarguesianos se recoge también la constante $2/\log 2$ en [Asgarli, Ghioca y Yip](https://link.springer.com/article/10.1007/s10623-026-01958-z). Ambas exceden $\mathrm e$. Se comparan aquí las cotas concretas de esas fuentes, sin atribuir prioridad a la mejora. La existencia de un tope absoluto sigue abierta.

## 1. Selección y estimaciones

Escribir $x=\log q$, $p=x/(q+1)$, $k=\lceil \mathrm e x-\tfrac12\log x+A\rceil$, $v=q^2+q+1$. Elegir primero un conjunto T de puntos por ensayos independientes de probabilidad p. Escribir $j_L=|T\cap L|$. Fijemos $\rho=4$. Usaremos las variables
$$
  F=\sum_L \rho^{\min(j_L,k)-k},
  \quad B=\sum_L \frac{(j_L+1-k)_+}{j_L+1},
  \quad D=\sum_L(j_L-k)_+ .                                          \tag{2}
$$
Con A positivo fijo y q suficientemente grande en función de A,
$$
           \mathbb E F+ x\mathbb E B+\mathbb E D\le C e^{-A}q          \tag{3}
$$
para una C absoluta.

En efecto, para una recta fija, $J=j_L$ es binomial de media x. Sea $p_i=\Pr(J=i)$. La fórmula binomial y Stirling dan
$$
    p_k\le \exp(-x+pk)\frac{x^k}{k!}
        \ll k^{-1/2}\exp\{-x-k\log(k/(\mathrm e x))\}
        \ll q^{-1} e^{-A}.
$$
Aquí $pk=o(1)$ y, por convexidad y la tangente en $\mathrm e x$, se tiene $k\log(k/(\mathrm e x))\ge k-\mathrm e x$. Para $i\ge k$ el cociente $p_{i+1}/p_i$ es a lo sumo $1/2$ en el soporte y para $1\le i\le k$ se tiene $p_{i-1}/p_i\le3$, ya que ambos cocientes extremos en k tienden a $1/\mathrm e$ y $\mathrm e$, respectivamente. Así la esperanza del primer sumando por recta se acota por $p_k$ por una constante absoluta sumando dos series geométricas de razones $1/2$ y $3/4$. Para B y D sólo se usa la cola superior, con un factor a lo sumo $i-k+1$ para D y $(i-k+1)/k$ para B. Se obtiene (3) sumando sobre v rectas.

## 2. Recorte por cada recta

En cada recta L, si $j_L>k$, conservar una muestra uniforme de k de sus puntos elegidos. Si $j_L\le k$, conservarlos todos. Las muestras se toman independientemente entre rectas dado T, por ejemplo mediante una permutación aleatoria independiente en cada recta. En el conjunto U dejar únicamente los puntos de T conservados por **todas** sus rectas. Entonces
$$
             |U\cap L|\le k,\qquad
             |T\setminus U|\le D,\qquad
             \sum_L\rho^{|U\cap L|-k}\le F.                            \tag{4}
$$

Acotaremos el número de rectas vacías en U sin introducir independencia entre las cargas de rectas distintas. Fijar una recta R y revelar solamente T fuera de R. Para $L\ne R$ poner $j_L^-=|T\cap(L\setminus R)|$ y
$$
            B_R=\sum_{L\ne R}\frac{(j_L^-+1-k)_+}{j_L^-+1}.
$$
La función sumada es creciente y $B_R\le B$ para cualquier realización de lo que falta por revelar.

Por cada punto P de R ensayar si es elegido y sobrevive en todas sus rectas **salvo R**. Llamar $Z_R$ al número de éxitos. Dada la información exterior, estos ensayos son independientes para P distintos. En efecto, las restantes rectas por P no contienen otro punto de R y los haces correspondientes no comparten ninguna de esas rectas. Quedan independientes las elecciones puntuales y todas las permutaciones que se usan. Si P es elegido, su probabilidad de ser rechazado en la recta L de su haz es exactamente $(j_L^-+1-k)_+/(j_L^-+1)$. Por la cota de la unión y sumando sobre P, la suma de probabilidades de éxito es al menos $p(q+1-B_R)$. De ahí
$$
    \Pr(Z_R=0\mid T\setminus R)
                 \le \exp(-p(q+1-B_R)).
$$
En particular,
$$
    \Pr(Z_R=0,\ B\le q/x)
       \le \Pr(Z_R=0,\ B_R\le q/x)\le \mathrm e/q .                  \tag{5}
$$
Sólo la segunda restricción es medible al revelar el exterior. La primera no se usa para condicionar la independencia.

Sea H la cantidad de rectas vacías en U. Si R está vacía, o $Z_R=0$ o $j_R>k$. En el segundo caso R aporta uno a F. Por (5),
$$
                \mathbb E[H\mathbf1_{B\le q/x}]\le v\mathrm e/q+
                   \mathbb E F.                                     \tag{6}
$$

## 3. Existencia simultánea y reparación

Fijar $\gamma=\tfrac14\exp(-64(\rho-1))$. Elegir A de modo que $C e^{-A}<\gamma/10$. Por (3) y Markov, salvo probabilidad menor que $1/10$, se tienen simultáneamente $F\le\gamma q$, $B\le q/x$ y $D\le q$. Por (6), la probabilidad de que $H>32 q$ y $B\le q/x$ es menor que $1/8$ para q grande. Por la varianza binomial y Chebyshev, con probabilidad $1-o(1)$ se cumple $||T|-qx|\le q$. Fijar una realización que cumpla todas esas condiciones, en particular $H\le32q$.

Partir de U y añadir puntos hasta cubrir las H rectas inicialmente vacías. Para el conjunto actual V usar el potencial
$$
                        \Phi=\sum_L\rho^{|V\cap L|-k}.
$$
Inicialmente $\Phi\le\gamma q$. Mientras $\Phi\le q/2$, hay a lo sumo $q/2$ rectas saturadas, de carga k. En una recta todavía vacía R excluir los puntos en ellas. Hay al menos $q/2+1$ opciones restantes pues cada saturada corta R en un solo punto. Añadir cualquiera de las opciones mantiene el tope.

Para estimar el incremento, escribir $w_R=\rho^{-k}$ para la contribución de R. Cada recta distinta de R contribuye en a lo sumo una opción. La suma de los pesos actuales de las rectas por el punto que se añade tiene media sobre las opciones a lo sumo
$$
              w_R+\frac{\Phi-w_R}{q/2+1}\le\frac{2\Phi}{q}.
$$
En la última desigualdad basta $w_R\le 4\Phi/q^2$, que se sigue de $\Phi\ge v\rho^{-k}$. Elegir una opción que no supere esa media aumenta el potencial por un factor a lo sumo $1+2(\rho-1)/q$.

Por inducción durante a lo sumo $32 q$ adiciones,
$$
               \Phi\le\gamma q\exp(64(\rho-1))=q/4 .
$$
Se mantiene la hipótesis para seguir eligiendo y cada paso reduce el número de rectas vacías. Se termina con la cobertura y el tope de (1). El tamaño difiere de $|T|$ en a lo sumo $D+H=O(q)$. $\square$

## Qué limita el método

El término de orden logarítmico entra en dos lugares. La media inicial deja del orden de q rectas sin cubrir y el umbral superior hace que la esperanza del exceso de carga sea también de orden a lo sumo q. La reparación probada sólo presupuestó ese número de pasos. La desigualdad (1) no justifica repetir la selección con media constante.
