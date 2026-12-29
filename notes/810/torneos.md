# Torneos prescritos dentro de un mismo color

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 810](fuentes.md). Usamos la proyección B de [Gyárfás y Sárközy, pregunta 1.3](https://users.renyi.hu/~gyarfas/Cikkek/204_studia.pdf#page=4). En particular el resultado impone una condición a cualquier sistema tripartito lineal de ternas que evite cuatro ternas sobre siete puntos.

## Enunciado

Sea A una matriz de ceros y unos con a lo sumo n filas y n columnas. Las entradas presentes, es decir los unos, llevan a lo sumo n colores y la coloración es propia. Así cada color c consiste en un emparejamiento $M_c$. Sobre las entradas $i=(x_i,y_i)$ de $M_c$ se define un grafo dirigido
$$
              i\longrightarrow j\quad\Longleftrightarrow\quad
              i\ne j\text{ y }A(x_i,y_j)=1.                              \tag{1}
$$
En la variante B, cada rectángulo lleno tiene sus cuatro colores distintos. Para una coloración propia esto equivale a que ninguno de los grafos de (1) tenga una pareja de arcos opuestos.

Un torneo T tiene un arco en exactamente una dirección por cada pareja de vértices. Buscamos una copia de T dentro de (1) en la que **todos los arcos usen colores distintos** en sus celdas cruzadas. Estos colores nunca coinciden con c por la coloración propia. Para una matriz B la submatriz correspondiente tiene diagonal constante, la cruzada señalada por cada arco presente y la otra cruzada vacía.

**Teorema.** Fijar $0<\delta\le1$. Para n suficientemente grande, si hay al menos $\delta n^2$ entradas presentes, algún emparejamiento contiene simultáneamente todos los torneos de orden
$$
                  k\le c_\delta\log(\log^* n)
$$
con la condición de colores distintos indicada arriba. Se permiten arcos adicionales cuando no se exige B. Aquí $\log^*$ cuenta las aplicaciones del logaritmo de base dos necesarias para bajar a uno. La constante $c_\delta$ es positiva.

**Versión de tamaño fijo.** Para $\delta>0$ y k fijos, con las mismas hipótesis, para cada torneo etiquetado de orden k hay al menos $b_{\delta,k} n^{k+1}$ inyecciones que lo realizan con sus colores distintos, sumando sobre los emparejamientos. Además, dados $\gamma>0$ y k fijo, salvo $\gamma n^2$ entradas, cada entrada presente puede ser el primer vértice de por lo menos $b'_{\gamma,k} n^{k-1}$ de tales inyecciones para **cada** torneo de orden k, con constantes positivas.

Esto excluye cualquier estrategia que imponga a cada color la ausencia de un torneo fijo, incluso si el torneo prohibido depende del color. Por ejemplo, en una coloración B de densidad positiva no se puede ordenar cada color para que todas sus cruzadas presentes vayan en una sola dirección. Se requieren incluso triángulos dirigidos en casi todas las entradas, en el sentido de la versión de tamaño fijo. Sigue abierta la posibilidad de evitar únicamente los ciclos de longitud dos.

## 1. Discrepancia en muchos emparejamientos a la vez

Añadir filas, columnas y colores vacíos hasta tener n de cada tipo. Para una partición de las filas en K partes no vacías P, escribir $a=|P|$ en cada una y
$$
          W(x,y)=p_P(y)=\frac1a\sum_{u\in P}A(u,y),\qquad x\in P.
$$
Para cada color c usar
$$
 M=M(P,c)=\{(x,y)\in M_c:x\in P,\ p_P(y)\ge\delta/4\},\qquad m=|M|.
$$
Definir
$$
 D(P,c)=\max_{I,J\subset M}
 \left|\sum_{i\in I,j\in J}\big(A(x_i,y_j)-p_P(y_j)\big)\right| .
$$
La inyectividad en cada lado permite leer toda suma de la definición como una suma sobre un rectángulo. Para $0<\xi<1$ se obtiene una partición que cumple
$$
           \sum_{\substack{P:\ a\ge \delta n/(4K)}}\frac1a
                      \sum_c D(P,c)\le\xi n^2.                           \tag{2}
$$
Basta empezar con un grupo e iterar a lo sumo $\lceil 8/\xi^2\rceil$ veces la cota
$$
               K\ \longmapsto\ K2^{\lceil4K/\delta\rceil}.             \tag{3}
$$

En efecto, si (2) falla, en cada parte incluida fijar un rectángulo maximizador y su signo para cada color. Muestrear $r=\lfloor n/a\rfloor$ colores sin reemplazo dentro de la parte, uniformemente. Refinar la parte por las r pertenencias de la fila a los lados izquierdos de los rectángulos elegidos. Se cumple (3). Sea H la suma con signo de sus indicadores, extendida por cero en las partes omitidas y con signo elegido para que el producto con $A-W$ sea no negativo para cada rectángulo. Si $W'$ es el promedio por las filas de la nueva partición,
$$
 \langle W'-W,H\rangle=\langle A-W,H\rangle,\qquad
        \mathbb E\langle A-W,H\rangle>\xi n^2/2.
$$
Se ha usado $r/n\ge1/(2a)$. En cada celda $(x,y)$ el valor absoluto de H está acotado por el número de colores muestreados presentes en la columna y en las filas de P. Hay a lo sumo a colores posibles. La primera y la segunda potencias factoriales de su número en la muestra tienen esperanzas a lo sumo uno por $r\le n/a$. Así $\mathbb E\|H\|_F^2\le2n^2$. Cauchy–Schwarz da $\mathbb E\|W'-W\|_F^2>\xi^2n^2/8$. La energía $\|W\|_F^2$ aumenta exactamente en $\|W'-W\|_F^2$ por ortogonalidad. Alguna muestra logra el aumento medio. Como la energía nunca excede $n^2$, se obtiene (2).

## 2. Piezas útiles

Tomar $k\ge2$, y poner
$$
          \rho=\delta/8,\qquad \sigma=\frac{\rho^k}{16k},
          \qquad \eta=\rho\sigma^2/2,\qquad \xi=\eta\delta^2/32.
$$
Sobre la partición de (2), prescindir de las partes de tamaño menor que $\delta n/(4K)$, de las entradas en columnas con $p_P(y)<\delta/4$ dentro de cada parte y de los M con $m<\delta a/4$. Cada descarte cuesta a lo sumo $\delta n^2/4$ entradas, sumando en n colores en el tercero. Entre las piezas restantes donde $D(P,c)>\eta m^2$, cada una aporta a la suma de (2) más de $\eta\delta m/4$. Así el cuarto descarte cuesta a lo sumo $\delta n^2/8$. Permanecen al menos $\delta n^2/8$ entradas en piezas que satisfacen
$$
           m\ge \delta^2 n/(16K),\qquad D(P,c)\le\eta m^2.              \tag{4}
$$

Para cada par de subconjuntos I y J de una de estas piezas, ambos de tamaño al menos $\sigma m$, hay
$$
              \sum_{i\in I,j\in J}A(x_i,y_j)\ge
                                (3\rho/2)|I||J| .                        \tag{5}
$$
En efecto el promedio prescrito es al menos $2\rho$ y la pérdida a lo sumo $\eta/\sigma^2=\rho/2$. Esta cuenta incluye la diagonal.

## 3. Inserción y colores

Fijar un torneo etiquetado de orden k. Reservar en M k bloques disjuntos de $\lfloor m/k\rfloor$ entradas, uno por vértice. Suponer $m\ge2k$. Insertar los vértices uno a uno. Tras j elecciones, exigir que en cada bloque aún no usado queden al menos $\rho^j m/(2k)$ candidatos compatibles con los arcos ya pedidos. Al elegir el siguiente vértice, por cada otro bloque pendiente hay menos de $\sigma m$ opciones malas, aquellas que conservarían menos de una proporción $\rho$ de los candidatos de ese bloque. De lo contrario se contradice (5), intercambiando I y J según la dirección solicitada. Los bloques son disjuntos, así que la diagonal no interviene. Si $d=k-j$, los $d-1$ bloques aún pendientes eliminan en total a lo sumo
$$
          (d-1)\sigma m=(d-1)\rho^d\frac{\rho^j m}{16k}
                     \le\frac{\rho^j m}{4k}
$$
porque $\rho\le1/8$. En cada elección se dispone al menos de $\rho^k m/(4k)$ opciones. Hay al menos $b m^k$ inyecciones con las presencias pedidas, con
$$
                           b=(\rho^k/(4k))^k .
$$

Dos arcos distintos del torneo no usan la misma pareja de vértices. Alguno de los extremos del primer arco no está en el segundo. Fijando las otras $k-1$ imágenes, la igualdad del color de estos arcos determina a lo sumo una opción para ese extremo por la propiedad de coloración propia. Así se pierden a lo sumo $k^4m^{k-1}$ inyecciones en total. Para $m\ge 2k^4/b$ quedan al menos $b m^k/2$. Toda pieza de (4) con ese tamaño sirve para cualquier torneo. Para k fijo se obtiene la cuenta global multiplicando la suma de los tamaños de piezas por el mínimo de $b m^{k-1}/2$ en ellas. Los K están acotados en función de $\delta,k$.

Para la última afirmación de tamaño fijo basta tomar $0<\gamma\le1$. Si más de $\gamma n^2$ entradas fallan para algún torneo, al menos $\gamma 2^{-\binom{k}{2}}n^2$ fallan para el mismo torneo etiquetado. Aplicar la cuenta global con ese parámetro a la submatriz de soporte formada sólo por esas entradas, con los colores originales. Cada copia sigue siendo válida al reponer las demás entradas, ya que se piden las presencias y la distinción de colores. En el caso B la ausencia de las opuestas se sigue en la matriz original. La cuenta contradice el fallo para una constante $b'_{\gamma,k}$ menor que la de la cuenta global en aquella densidad, al haber a lo sumo $n^2$ opciones de primer vértice.

## 4. Crecimiento permitido

Para completar la versión creciente escribir $K_*$ para la cota obtenida iterando (3) desde uno $\lceil8/\xi^2\rceil$ veces. Basta
$$
                 n\ge 16\delta^{-2} K_*\,(2k^4/b).
$$
El logaritmo iterado de este umbral es a lo sumo $\exp(C_\delta k)$ para alguna constante que sólo depende de $\delta$. En efecto $\xi^{-2}\le\exp(O_\delta(k))$ y, desde un entero fijo que depende de $\delta$, (3) está acotada por $2^{2^K}$. Antes de ese entero hay sólo una cantidad acotada de pasos. El otro factor tiene logaritmo $O_\delta(k^2)$ y el producto de dos números al menos cuatro está acotado por dos elevado al mayor de ellos. Así, si $k\le c_\delta\log(\log^* n)$ con $c_\delta$ suficientemente pequeño, el logaritmo iterado del umbral es estrictamente menor que el de n para n suficientemente grande. El caso $k=1$ es inmediato.

## 5. Traducción a sistemas de ternas

En tres partes de tamaño n, con ternas transversales donde dos puntos determinan a lo sumo una terna, usar la tercera parte como color. Si dos arcos opuestos aparecen en (1), las dos ternas de la diagonal y las dos de las cruzadas usan a lo sumo siete puntos. Por tanto al excluir esa configuración se aplican las conclusiones B. Cada torneo forzado da k ternas que comparten el punto de la diagonal y una nueva terna por arco, con puntos de la tercera parte distintos para todos los arcos. La conclusión vale usando cualquiera de las partes como colores. Si se trata del grafo de Erdős sin hipótesis de coloración propia, la [reducción por eliminación de triángulos](mitad.md#1-quitar-repeticiones-incidentes) permite aplicar el resultado a una submatriz de su doble cubierta tras perder $o(n^2)$ entradas.
