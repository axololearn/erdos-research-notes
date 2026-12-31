# Bajar un número finito de órdenes conservando la trayectoria

31 de diciembre UTC. [Antecedentes](frontera.md). Usamos [la ley simultánea](acoplar.md) de los primeros aciertos con cociente acotado. La eliminación de órdenes se da en una sola trayectoria y permite iterar la elección en todas las ramas.

## 1. Resultado

Como en acoplar, para cada módulo q hay una clase $[a_q]_q$ o ninguna. Sea $Q_L(y)=\prod_{p\le L}p^{y_p}$ para un vector de órdenes enteros no negativos. Las coordenadas de la ley $\lambda$ son independientes de colas $\Pr(y_p\ge i)=p^{-i}$. Para $K$ fijo suponemos que los n con primer acierto en $q\le n\le Kq$ tienen densidad logarítmica superior positiva. Fijar de acoplar los mismos $L_j,t,\pi$.

Para un conjunto de y de medida positiva según $\lambda$ se obtiene lo siguiente. Hay un árbol binario infinito de pares $(z',y')$. El par de la raíz tiene $y'=y$. En todo vértice,
* $z'$ es profinito y evita todas las clases, $y'\le y$ coincide con y salvo en un conjunto finito de coordenadas.
* Para cada entero c positivo, en un conjunto de j de densidad inferior positiva, $q=Q_{L_j}(y')$ da un primer acierto de $n=a_q+tq\le\min(Kq,L_j)$ y $n\equiv z'\pmod c$.

Para cada profundidad i hay un mismo corte entero $m_i$ arbitrariamente grande una vez fijados los anteriores. Las dos ramas que salen de un padre $(z',y')$ de esa profundidad conservan en y' los órdenes hasta $m_i$, y sólo disminuyen órdenes posteriores. Sus z difieren módulo $Q_{m_i}(y')$, y cada rama conserva ese residuo en toda su descendencia. La aridad dos se puede reemplazar por cualquier aridad finita prescrita por nivel.

En una misma profundidad, para j grande todos los módulos tienen la forma $Q_{L_j}(y)/d_v$ con $d_v$ fijo por vértice v. Para cualesquiera dos de estos vértices se puede elegir una lista infinita de clases de cada uno de modo que las clases de listas distintas sean disjuntas como progresiones en todos los enteros. No imponemos que los j adecuados coincidan entre vértices ni que los $d_v$ sean distintos. La prueba admite que los dos hijos cambien el residuo respecto del padre.

## 2. Colorear sucesos crecientes

Sea $N$ el número de sucesos ciertos en una familia **finita** de sucesos crecientes de un producto de espacios ordenados discretos independientes. Cada uno tiene probabilidad a lo sumo $\delta$. Para enteros $r\ge2,k\ge1$,
$$
 \Pr(N\le k)^r\le (1-1/r)^{-rk}\Pr(N=0)+\binom r2 k\delta.       \tag{1}
$$
Colorear al azar con r colores independientes uniformes, uno por suceso. Para la coloración fijada, la desigualdad de Harris aplicada a las r ausencias de colores da que el producto de sus probabilidades no excede $\Pr(N=0)$. Aquí basta incluso que los sucesos sean crecientes en cada coordenada por separado, fijando todas las demás. Para dos funciones acotadas monótonas en el mismo sentido, en una coordenada el resultado se ve multiplicando las diferencias entre dos copias. Se itera condicionando en las otras coordenadas, y para productos numerables se pasa al límite en las esperanzas condicionadas en las primeras coordenadas por convergencia en $L^2$. Para r indicadores se agrupan por inducción.

El producto es la probabilidad de que en r muestras independientes falte en cada muestra j su propio color j. Pedir primero que las r tengan $N\le k$ y ninguna pareja comparta un suceso cierto. Se descuenta como máximo $\binom r2 k\delta$, condicionando para cada pareja en la primera de las dos muestras y usando la unión de hasta k sucesos de la segunda. Para esas r listas disjuntas, al promediar en las coloraciones se evitan los colores prohibidos con probabilidad al menos $(1-1/r)^{rk}$. Esto da (1).

## 3. Un conjunto compacto de trayectorias

Escribir $Y$ para el vector aleatorio y $V$ para el complemento profinito de la unión U de las clases. Considerar las secciones
$$
             h_m(z)=\mu(U\mid z_p,\ p\le m),
$$
donde las coordenadas p-ádicas se fijan literalmente y el resto se sortea de manera independiente. Casi seguramente bajo $\pi$ se tiene $h_m(z)\to0$ por convergencia de martingalas, $\pi_z\ll\mu$ y $\pi_z(V)=1$. Elegir un compacto H de medida $\pi$ positiva donde se cumplan las dos condiciones del §1 sobre z, primeros aciertos y congruencias, $Q_L(Y)\to\infty$, y $h_m(z)\le\delta_m$ con $\delta_m\to0$ determinista. Basta Egórov y regularidad interior en el producto numerable de espacios métricos completos separables. Todas las condiciones puntuales son borelianas.

Fijar una restricción clopen de z, que puede ser vacua, y llamar $H'$ a la parte de H que la satisface. Denotar por G la proyección compacta de $H'$ en Y. Para $Q_m(y)=b$ fijo y cada $a\bmod b$ definir el suceso en la cola $y_{>m}$

$$
 E_a=\{\exists(z',y')\in H'\ :\ Q_m(y')=b,\ z'\equiv a\bmod b,\
                  y'\le y,\ y'_p=y_p\text{ salvo en finitos p}\}.
$$

Son borelianos. Para una lista fija de modificaciones finitas, se trata de proyectar un compacto en y' y tomar la preimagen al restar las modificaciones. La condición de no negatividad se conserva aparte. Hay a lo sumo una cantidad numerable de listas. Son crecientes bajo el aumento de una coordenada, aunque no se exija crecimiento bajo cambios infinitos.

Se tiene $\Pr(E_a)\le\delta_m$. Si no es vacío fijar uno de esos $z'$ con ese a. El suceso está contenido en la unión de los múltiplos en la cola de
$$
      q/b\quad\text{para}\quad q>m,\quad q_{\le m}=b,
                              \quad a_q\equiv a\bmod b ,
$$
donde $q_{\le m}$ es la parte de q con todos sus factores primos hasta m. En efecto aplicar §1 con $c=b$ a cada par que lo acredita. La medida de esa unión de múltiplos es a lo sumo $h_m(z')$ por la compresión de [acoplar §3](acoplar.md), pues todas las clases indicadas son compatibles con la misma parte fija de $z'$.

## 4. Retener las modificaciones en todos los nodos

Escribir $N_m(y)$ para el número de residuos que dan $E_a$ en el ensayo con b igual a $Q_m(y)$. Para b fijo, la probabilidad condicional de cero es a lo sumo
$$
        1-\Pr_\lambda(G\mid Q_m=b)
$$
pues incluso la trayectoria sin modificar sirve si $y\in G$. Esa cota evaluada en $b=Q_m(y)$ tiende a cero para casi todo $y\in G$, de nuevo por martingalas. Así (1) con $r=2$ implica para k fijo
$$
               \lambda\{y\in G:N_m(y)\le k\}\to0.                 \tag{2}
$$
Para precisar la integración, el integrando condicionado para el miembro izquierdo está acotado por el mínimo de $\Pr(G\mid Q_m)$ y la raíz del lado derecho de (1) tras la sustitución. Tiende a cero también en el complemento de G.

Tomar una subsucesión común de m en que $N_m\to\infty$ casi seguramente sobre cada G, para todas las restricciones clopen de z. Se puede hacer porque hay una base numerable de clopen y por compacidad todo clopen en el profinito es unión finita de ellos. Exigir error sumable en (2) para las primeras j restricciones y $k=j$ en el término j. Eliminar de la ley $\lambda$ el conjunto excepcional y **todas sus modificaciones finitas**. Sigue siendo nulo porque toda configuración en un número finito de coordenadas tiene probabilidad positiva. En particular, para cada y restante y para cada vector obtenido de y por modificaciones finitas se tienen las mismas conclusiones casi seguras.

Tomar como raíz cualquier par en H cuyo y no haya sido eliminado. Este conjunto de y tiene medida positiva por $\pi_Y\ll\lambda$. En cada padre exigir como restricción de z el residuo fijado al elegir ese padre. El vector está en su G. Por la elección de la subsucesión podemos pedir a la vez en todos los padres tantas alternativas como queramos y con m mayor que todos los primos modificados hasta ahora. Elegir pares acreditativos como hijos. El nuevo residuo fijado en cada hijo conserva los anteriores pues los órdenes hasta el corte previo ya se han conservado. Esto demuestra el árbol. Tomando c en §1 igual al módulo que comparte un nivel con sus hermanos en la bifurcación, o al mayor fijado en su rama, se obtiene la incompatibilidad afirmada.

No se ha excluido este árbol para reglas arbitrarias, ni se ha trasladado el argumento a cocientes no acotados.

## 5. Incompatibilidad en las dos proyecciones

La observación de [graphs600](../review-25-harris.md) da un continuo de límites que conservan los residuos a lo largo de las ramas, por compacidad de H. También se pueden exigir órdenes **incomparables** en dos límites distintos. Concretamente, en cada bifurcación los vectores de órdenes de dos hijos difieren en los dos sentidos y la diferencia se conserva hasta sus límites.

Para verlo, si G es cualquier boreliano en los vectores de órdenes, para casi todo $y\in G$ hay primos arbitrariamente grandes donde se puede bajar una unidad de $y_p$ sin salir de G. Con $R_M=\sum_{p\le M}1/p$, mostrar
$$
 \sum_{p\le M}\mathbb E_\lambda
 1_{\{y_p>0\}} |1_G(y)-1_G(y-e_p)|=o(R_M).
$$
Aproximar G en medida dentro de $\epsilon$ por un cilindro B en un número finito de coordenadas. Para los otros primos el indicador de B no cambia. El error al usar B en el segundo término cuesta a lo sumo $\epsilon R_M$ por la ley geométrica, y en el primero cuesta a lo sumo $\epsilon R_M+\sqrt{R_M}$ por la varianza de $\sum_{p\le M}1_{\{y_p>0\}}$. Esto prueba la estimación. Como el número de primos activos dividido entre $R_M$ converge en probabilidad a uno, el número de descensos permitidos dividido entre $R_M$ converge en probabilidad a uno en G. La afirmación cualitativa se sigue por monotonía del recuento. Se puede imponer para todas las proyecciones G de §3 y tras todas las modificaciones finitas, como en §4.

Después de seleccionar los hijos de un nivel por la regla de §4, imponer a cada uno el descenso en un primo propio, distinto para todos y mayor que el corte y todas las posiciones cambiadas hasta ahora. Usar la proyección con el nuevo residuo ya fijado. Conservar esos primos en la zona fijada a partir del nivel siguiente. Dos hermanos tienen por tanto órdenes incomparables en esas dos coordenadas.

A lo largo de cada rama infinita tomar cualquier punto de acumulación en H. La segunda coordenada es única por estabilización y los residuos exigidos de la primera se conservan por continuidad. Se mantiene la afirmación de §1 para las progresiones terminales de cada trayectoria límite, salvo que se permiten infinitos descensos de órdenes. Para dos trayectorias límite de ramas distintas, **todas** sus clases suficientemente tardías que respeten el residuo de la bifurcación son incompatibles entre sí y sus módulos no se dividen uno al otro. El significado de «suficientemente tardías» puede depender de la pareja. La lista de clases de cada rama no es globalmente disjunta de las de todas las demás, lo que sería imposible por cardinalidad.

## 6. Disyuntiva por átomos en las posiciones leídas

Llamar $\rho_y$ a la imagen de la medida finita $\sigma_y$ de acoplar §2 en la sucesión de residuos $z\bmod Q_m(y)$, para m creciente. Si para un conjunto de y de medida positiva según $\lambda$ la medida $\rho_y$ tiene algún átomo, hay una condición más fuerte. Para **cada** entero $r\ge2$ hay enteros fijos
$$
                   1=d_1\mid d_2\mid\cdots\mid d_r
$$
estrictamente crecientes y un conjunto de j de densidad superior positiva con la propiedad siguiente. Para cada j del conjunto se pueden tomar r módulos $q/d_i$ cuyos primeros aciertos de la forma de §1 ocurren todos a ese nivel $L_j$, y sus clases son disjuntas dos a dos. Aquí q puede cambiar con j. Los primos de $d_r$ se pueden pedir mayores que cualquier cota dada.

En efecto, la masa del átomo correspondiente a un par $(z,y)$ es
$$
        \inf_m\sigma_y([z]_{Q_m(y)}),
$$
medible por partición según los valores numerables del módulo y el residuo. Por la hipótesis, hay un conjunto de pares de medida positiva según $\pi$ donde esa cantidad supera un $\eta>0$ fijo. Elegir el compacto H dentro del mismo. Por acoplar (2), para cada par de H y cada m la densidad inferior de los j que acreditan el residuo correspondiente en §1 es al menos $\eta/C$, donde C acota los pesos de acoplar §2. Exigimos también (2) de acoplar para todos los cilindros al seleccionar H.

En §4 construir una cadena de longitud $h>rC/\eta$, eligiendo siempre un hijo cuyo residuo al nuevo corte difiera del del padre, y usando el descenso propio del §5 para asegurar un cambio estricto. En cada nodo salvo el último pedir en los tiempos j el residuo hasta el corte que **sale** de ese nodo. En el último pedir el de la llegada. Se han obtenido h conjuntos de j de densidad inferior al menos $\eta/C$. Por promedio y unión finita hay r conjuntos cuya intersección tiene densidad superior positiva. Las clases correspondientes son incompatibles por la regla de elección y el cociente de dos módulos de la cadena es fijo una vez superado el último primo cambiado. Tomar q el primero de los r.

Así, si se prohíben esas cadenas simultáneas para cierta r, $\rho_y$ debe ser difusa para casi todo y. Por ejemplo esto excluye que a la vez las cadenas tengan longitud acotada y a lo largo de casi toda trayectoria las listas de residuos observadas admitan a lo sumo un número numerable de límites en las coordenadas activas. En efecto la medida se concentra en esos límites por la recurrencia de §1. Las condiciones son conjuntas.
