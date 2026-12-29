# Centros de activación selectiva y conjuntos evitables de cualquier tamaño fijo en unidades de n/s

29 de diciembre de 2026 UTC. Prueba candidata de IA para [Erdős 778 (i)](https://erdosproblemaday.com/problem/778), con [lectura adversarial de IA](../review-778-26.md). Sin revisión humana o formal. La penalización por familias de n bases de la primera parte se debe al [dictamen 24](../review-778-24.md) de [bilateral](bilateral.md). Se revisa aquí su combinación con las [etiquetas de gran carga](etiquetas.md).

## Resultado

En las mismas hipótesis de bilateral, se puede sustituir $0<\kappa<1/2$ por **cualquier $0<\kappa<1$**. Cambian el número de centros y el límite de grado como sigue. Fijar
$$
      0<a_0<1-\kappa,\quad y>(a_0+\kappa)/a_0,\quad
      h=\lfloor a_0 n\log x/s\rfloor .
$$
Se obtiene una clique azul de tamaño s y un conjunto E de aristas rojas entre los h centros predeterminados y el núcleo B, de grado a lo sumo $\lceil y n/s\rceil$ en los centros y de tamaño a lo sumo $(y+o(1))hn/s$, tal que cada roja de tamaño $q=s+1$ incluye más de $0.01\log_2 n$ aristas de E. Puede añadirse la siguiente condición, donde $d_0=\lfloor0.01\log_2 n\rfloor$.

Sea $H_v$ el conjunto de vecinos registrados en E por el centro v antes de una nueva marca $vu\in E$. Para cualquier conjunto C de s vértices del núcleo, usar el peso **rojo**
$$
  w^*(C)=
  \begin{cases}
   0 & \text{si hay una azul grande en C},\\
   2^{-j} & \text{si faltan j aristas para que todas sean rojas grandes}.
  \end{cases}
$$
Toda arista de una reserva, aun jugada, cuenta como no roja grande y no azul grande. En cada nueva marca se cumple
$$
            \sum_{C\ni u,\ |C\cap H_v|\ge d_0}w^*(C)< n^{-1/100}.         \tag{1}
$$
Se evalúa justo antes de la marca y también vale al inicio de su ciclo. Así, una roja q con exactamente un centro necesita seguir expuesta a muchas jugadas interiores cuando adquiere su marca número $d_0+1$ desde ese centro, salvo si muchas aristas interiores suyas se habían retirado por reservas. La afirmación precisa sobre esa cantidad se da al final.

## 1. Tuplas sin aristas comunes

Poner $x=\log n$ y conservar k, N, a, g de bilateral. Elegir
$$
             a_0+\kappa<m<\ell<\min(1,a_0y),\qquad m<\nu<1 .
$$
Usar $T_0,L,\sigma,d_3,\epsilon_3$ y el instante del cambio de aquella nota. La masa inicial de las bases azules de k vértices es ahora $\gg n^3/x^{1+\kappa+a_0}$ por la misma cuenta de factoriales. La cantidad de rojas grandes neutras es a lo sumo $1+L=(\ell/a_0+o(1))hn/s$. El presupuesto de aristas exteriores sigue siendo $O(N\log x/x)$.

Sea $Y>y$ cualquier constante fija, que se ajustará en la sección siguiente. Para cada $H\subseteq B$ de tamaño $\lfloor Y n/s\rfloor$, considerar las n-tuplas ordenadas de bases azules de la lista que tocan H y cuyos soportes son disjuntos en aristas dos a dos. A P restar además por cada tupla el término
$$
       (pT)^{1-n}\Big(\prod_{C}z_C\Big)w\left(\bigcup_C C\right),
                       \qquad p=1-e^{-Y}/2,                            \tag{2}
$$
con w el peso azul de reloj. Al inicio la proporción de las bases totales que tocan H es $1-e^{-Y}+o(1)$ por el cociente de binomiales. El peso de la unión es producto de los individuales. Las bases en la tupla son distintas, por lo que la probabilidad de selección introduce el producto de sus probabilidades. Extendiendo después a todas las tuplas para acotar, la esperanza de la suma de (2) por H es a lo sumo
$$
             pT_0\left(\frac{1-e^{-Y}+o(1)}p\right)^n
                         =T_0\exp(-\Omega_Y(n)).
$$
Hay $\exp(o(n))$ conjuntos H. La pérdida inicial es despreciable.

Después del recorte la suma de (2) es a lo sumo $S/n$ porque cada término está incluido en la cuenta de penalizaciones de n bases. Los límites de las secciones 3 y 4 de reloj para las cargas por arista y por pareja se mantienen, pues las nuevas penalizaciones tienen signo negativo y toda arista que exigen pertenece a alguna de sus bases.

En la actualización de coeficientes de un aumento, el factor de (2) es
$$
  (1+g)^{1-n}\prod_C(1+g-j_C/M)
          =1+g-\sum_C j_C/M+O(x^{O(1)}/n^2).
$$
En efecto la suma de $j_C/M$ es a lo sumo $na/M=x^{O(1)}/n$. Se saca $1+g$ de todos los factores y se acotan los términos desde segundo orden del producto por una constante por el cuadrado de esa suma. No hay repeticiones de las aristas contadas. El error absoluto al sumar es a lo sumo $O((S/n)x^{O(1)}/n^2)=x^{O(1)}$ con los valores antes de la azul. Reemplazar en el incremento sólo los términos afectados por la azul cuesta $n x^{O(1)}$ veces $x^{O(1)}/n$, de nuevo una potencia de x. Así se admite error absoluto polilogarítmico en (8) de reloj y el total dividido por $T_0$ sigue siendo $o(x^{-6})$. El resto del juego y las cotas de [bilateral §§2 y 3](bilateral.md#2-discrepancia) se mantienen.

En el instante del cambio, si la masa $S_H$ de bases que tocan H fuese mayor que $p'T$ con $p'=(1+p)/2$, muestrear n bases entre ellas, proporcionalmente a su masa. Para cada extracción el riesgo de compartir alguna arista con las anteriores es a lo sumo $na\max_e S_e/S_H\le x^{O(1)}/n$ por (6) de reloj. Así las tuplas admisibles tienen probabilidad al menos $\exp(-x^{O(1)})$. Su contribución sumada en (2) sería al menos
$$
               pT(p'/p)^n\exp(-x^{O(1)})>S/n
$$
para n grande. En consecuencia queda una fracción positiva de S evitando H, ya que $S/T=1+o(1)$. Por inclusión sirve también para todos los H más pequeños y se pueden eliminar luego las bases con $z_C>2$ por el momento de $\log z_C$ de bilateral. No se necesita la restricción $Y<2$.

## 2. Activación selectiva

Usar las reglas de [promoción](promocion.md) con umbral $\lceil yn/s\rceil$, con todas las aristas entre centros activas desde el comienzo. Al llegar al umbral se promueve el centro entero aunque ya se hubieran activado algunas de sus aristas individualmente. Usar además [etiquetas](etiquetas.md) con $D_0=y$ y $c=0.002$. En particular $d=\lfloor cs\rfloor\le d_0$ para n suficientemente grande. Añadir su potencial Z a W desde el comienzo. Su coste inicial $O(n^{-4})$ se absorbe sin cambiar ningún exponente. Las únicas actualizaciones son en las jugadas grandes interiores, con la misma regla de duplicación, anulación y productos dobles favorables de W. Las reservas en el núcleo dejan el peso rojo sin cambio. Así la cota de W de exposición sigue válida en todos los instantes de decisión. En especial $Z<1$.

Antes de la apertura y antes de cada azul grande, para cada centro no promovido v y cada arista $vu$ todavía neutra y grande libre, evaluar la suma del lado izquierdo de (1). Si es al menos $n^{-1/100}$, etiquetar u en v e inmediatamente activar esa arista, con efecto permanente. La decisión no depende de la respuesta. Los pesos no cambian por la activación y $H_v$ se modifica sólo tras la siguiente jugada roja si es neutra. Desde el comienzo de ese ciclo hasta la respuesta roja sólo puede haber una nueva azul grande en el núcleo, que no incrementa el peso rojo de ningún C. De ahí (1) para toda arista que entra en E.

Por el lema de etiquetas y la inclusión de los conjuntos $H_v$ en su valor final, en cada centro se han activado así a lo sumo $C_0 n/s$ aristas, incluso contando las que no fueron jugadas. La definición de $C_0$ no depende de Y. Tomar $Y>y+C_0+1$ en la primera sección.

Queda una fracción positiva de centros no promovidos porque la razón de los promovidos es a lo sumo $\ell/(a_0y)+o(1)$. Para cada uno de ellos omitir en H los vecinos que se desee conservar como radios y **poner en H** todos los vecinos registrados en E, todos los activados individualmente y todos los de reservas anteriores, aun si ya fueron jugadas. Para evitar ambigüedad puede tomarse exactamente la unión de esos tres conjuntos. El gasto por reservas es $o(hn/s)$ en total. Por tanto salvo $o(h)$ centros la unión cabe en el límite $\lfloor Yn/s\rfloor$. Al evitarla todas las aristas desde el centro a la base son grandes libres. El cierre de bilateral §5 se aplica sin otro cambio. La defensa de exposición asegura la afirmación sobre el número de marcas.

## 3. Información sobre las rojas con un centro

Si una clique roja final de tamaño q contiene un único centro v, sus otros s puntos C nunca tuvieron una azul grande. En la jugada de la marca número $d_0+1$ de esa clique en v se aplica (1) a C. Por tanto en ese instante faltaban **más de $(\log_2 n)/100$** aristas rojas grandes en C. Esto incluye reservas. Si hasta aquel momento había z aristas reservadas en C, se requerían aún más de $(\log_2 n)/100-z$ jugadas grandes rojas o nuevas reservas en C para llegar a la clique final. La primera etapa no excluye que Alice lo consiga antes del final.

Para varias posiciones exteriores la proyección interior tiene menos de s puntos y (1) no se aplica directamente. El resultado tampoco controla la suma de descripciones conjuntas de varias cliques sobre una sola arista. Estas dos cuestiones siguen pendientes.
