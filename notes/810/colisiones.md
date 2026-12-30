# Un logaritmo en vez de dos para la discrepancia cerca de la mitad

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Usar las notaciones de [centros](centros.md) y [paletas](paletas.md). Se supone una matriz propia A de orden n con **a lo sumo n colores** y con cuatro colores distintos en cada rectángulo lleno.

**Teorema.** Para $0\le\lambda<1$ fijo, si $\rho\ge (1-\lambda/\log_2 n)/2$, entonces para toda identificación de las dos orillas
$$
                   D=\Omega_\lambda(n^3/\log n).
$$
Se refuerza la segunda cota de centros para las paletas del problema. La demostración usa la primera separación de [Song §2](https://hexagonmath.org/pdf/2612.06547v1#page=2), permitiendo ahora interferencias y aristas repetidas. Se incluyen todos los detalles sin recurrir a su cota final.

## 1. Pérdida lineal de paleta

Suponer una sucesión contradictoria, $\gamma=D/n^3=o(1/\log n)$. Por la [cota local de un medio](mitad.md), restando de la suma total las tres piezas complementarias de cada rectángulo, A tiene densidad $1/2$ con error aditivo $o(n^2)$ en el recuento de cualquier rectángulo, uniformemente. Suprimir iterativamente los índices con a lo sumo $n/10$ vecinos en el grafo subyacente actual, considerando el propio punto como vecino si hay un lazo. Sea S el conjunto restante, s su tamaño. Las aristas dirigidas internas son al menos
$$
             \rho n^2-(n-s)n/5\ge s\rho n,
$$
para n grande. En particular $s\ge n/4$.

Para todo $U\subset S$ hay al menos $c n\min(|U|,s-|U|)$ arcos entre U y el complemento dentro de S, con c absoluta positiva. Si el lado pequeño tiene menos de $n/20$ puntos, basta el grado mínimo. Si ambos tienen al menos $n/20$, basta el recuento de rectángulos anterior. Para cada color aplicar esta cota al soporte de salida dentro de S, conservando para cada vértice su paleta original, y repetir para la entrada. La suma de los tamaños de las fronteras es a lo sumo $2D$ por (3) de paletas. En consecuencia, si $o_i,b_i$ son los vectores de incidencia y las barras indican media en S,
$$
 \sum_{i\in S}(\|o_i-\bar o\|_1+\|b_i-\bar b\|_1)=O(D/n),
$$
pues para un bit de soporte de tamaño l la desviación total a la media es $2l(s-l)/s$. Como en [centros §2](centros.md), $s\|\bar o-\bar b\|_1$ se paga con los arcos que salen o entran de S. Cancelarlos contra las sumas de grados da para $r_i=|O_i\cap I_i|$
$$
     \frac1s\sum_{i\in S}r_i\ge\rho n-O(\gamma n).                        \tag{1}
$$

## 2. Primera separación con interferencias

En dos copias de n vértices considerar t emparejamientos etiquetados, permitiendo aristas repetidas entre distintos emparejamientos. Cada copia de una arista e tiene una etiqueta. Sea $p_e$ el número de otras etiquetas con ambos extremos de e cubiertos, aunque por aristas distintas. A cada vértice izquierdo asignar los t bits de pertenencia a los respectivos emparejamientos. En la derecha asignar los complementos de esos bits. Si $d_v$ cuenta las incidencias, para una arista $e=vw$ difieren en
$$
                  h_e=2+t-d_v-d_w+2p_e\ge1                          \tag{2}
$$
bits, pues hay $1+p_e$ etiquetas que cubren ambos extremos.

Tomar los bits en orden uniformemente aleatorio y contar e si la primera diferencia se produce en su etiqueta. Entonces
$$
                 \frac1{2n}\sum_e\frac1{h_e}
                   \le \frac{\log_2(2n)+\sqrt t}{4}.                \tag{3}
$$
En efecto fijar un orden y un vértice uniforme de los $2n$. En cada clase de prefijo revelado sea p la probabilidad de que esté a izquierda, B el siguiente bit, q la probabilidad de uno, Y la variable que vale uno a izquierda y menos uno a derecha. Trabajar condicionalmente al prefijo y escribir $z=\operatorname{Cov}(Y,B)/2$. Las fracciones disponibles para extremos de aristas contadas en este paso son $pq+z$ y $(1-p)(1-q)+z$. La condición de emparejamiento limita el número de aristas por vértice de la clase al menor de ambos valores. Así queda acotado por $q(1-q)+z\le H_2(q)/4+z$, con $H_2$ la entropía binaria. Aquí se usa la misma desigualdad elemental de Song. También se obtiene expandiendo $1-H_2((1+x)/2)$ en potencias de $x^2$, con coeficientes positivos de suma uno.

Las entropías condicionales medias suman a lo sumo $\log_2(2n)$ porque determinan la entropía de la palabra de bits. Para las covarianzas sea $Y_i$ la esperanza condicional de Y después de i bits. En el paso i se cumple por Cauchy
$$
       |z|\le \tfrac14
          (\mathbb E[(Y_i-Y_{i-1})^2\mid\text{prefijo}])^{1/2},
$$
ya que B es conocido al revelar ese bit y su varianza es a lo sumo $1/4$. Las diferencias de la martingala son ortogonales, de modo que la suma de sus cuadrados en esperanza es a lo sumo uno. Otra aplicación de Cauchy da un coste medio total a lo sumo $\sqrt t/4$. Promediar sobre el orden demuestra (3), pues la probabilidad de contar cada e es $1/h_e$.

## 3. Muestreo sin borrar

Elegir $t=\lceil C\log_2 n\rceil$ centros distintos de S uniformemente, C constante fija. Usar sus emparejamientos $E_y$ de [centros §3](centros.md) sin borrar nada. Sean M el número aleatorio de aristas con multiplicidad y $a=\mathbb E M/n$. Por (1),
$$
              a\ge \frac t2(1-(\lambda+o(1))/\log_2 n).
$$
Cada interferencia contada en $p_e$ produce una incidencia de centros §3. En efecto que la otra etiqueta w cubra los dos extremos implica que ambos arcos por w existen. Por tanto
$$
        \mathbb E\sum_e p_e\le \frac{t(t-1)}{s(s-1)}D=o(nt).
$$
En (2) la suma de $d_v+d_w$ sobre las aristas es la suma de los grados al cuadrado, cuya esperanza es al menos $2na^2$ por Cauchy. Por ello
$$
                 \mathbb E\sum_e h_e
             \le na(2+t-2a)+o(nt)
             \le na(2+\lambda C+o(1)).
$$
Usar Cauchy en todas las muestras y aristas a la vez, y luego (3),
$$
  (na)^2\le \left(\mathbb E\sum_e h_e\right)
               \left(\mathbb E\sum_e1/h_e\right)
       \le na(2+\lambda C+o(1))\,\frac n2(\log_2(2n)+\sqrt t).
$$
Se deduce $C\le 2+\lambda C$, imposible al tomar $C>2/(1-\lambda)$.

El resultado controla discrepancias, no descarta que una coloración tenga discrepancias grandes para toda identificación entre orillas. No afirma que existan ejemplos en la franja de densidades del teorema.
