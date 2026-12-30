# Cuándo se anula la pérdida de Gram

29 de diciembre de 2026 UTC. Usamos [Gram](gram.md) y los antecedentes de [frontera](frontera.md). Para una plantilla simple finita con masas positivas de suma uno sean $A$ su núcleo de adyacencia, $p=\int A$ la densidad ordenada y $\mathcal G$ la familia de núcleos de Gram reales positivos semidefinidos de diagonal uno. Definir
$$
 \Psi=\max_{G\in\mathcal G}\left(-\int A G-\frac7{16}\int G^2\right),           \tag{1}
$$
con productos de entradas bajo la integral. La familia es compacta. No se presupone ausencia de triángulos en §§1 y 2.

## 1. Cota y estabilidad de corte

Para toda plantilla
$$
 \Psi\le \frac1{80}+\frac7{25}p.                                     \tag{2}
$$
En efecto al multiplicar la diferencia por $16/5$ se obtiene el mínimo de $\mathcal L$ de [Gram](gram.md), no negativo por (2) de esa nota, identidad que no usa la hipótesis de ausencia de triángulos.

Si la plantilla no tiene triángulos y $.2486\le p\le.3197$, basta la desigualdad inversa con error $1/640000$ para que $\beta<1/25$ por el criterio de Gram. Es decir, un contraejemplo en la banda deberá perder más de esa cantidad en (2).

## 2. Igualdad

Hay igualdad en (2) precisamente para las ampliaciones completas de Clebsch con masa total $1/16$ en cada fibra. La suficiencia se ve en los vectores de signos de [esfera §5](esfera.md). El producto es uno sobre la misma fibra, $.2$ en dos fibras no adyacentes y $-.6$ en una arista. El primer momento y el tensor cúbico se anulan porque la media del producto de cualquier conjunto de una o tres coordenadas es cero, por invertir dos signos, uno dentro del conjunto y el otro fuera.

Para la necesidad, tomar G óptima. Por la anulación de los tres términos de [Gram (2)](gram.md), los ángulos son precisamente de los tres tipos descritos, con $-.6$ en las aristas y $.2$ o uno en las no aristas. Los puntos con el mismo vector tienen idéntica vecindad y forman una clase independiente. Para cada x, denotar por b la masa de su clase y por d su grado. Al contraer el primer y tercer momento contra su vector, o su tercera potencia tensorial, se obtiene
$$
 b-.6d+.2(1-b-d)=0,\qquad b-.216d+.008(1-b-d)=0.
$$
Entonces $b=1/16$ y $d=5/16$, dando dieciséis clases de grado cinco en el cociente.

En matrices ordinarias de tamaño dieciséis, sea H la adyacencia del cociente, J la matriz de unos y K la de Gram de sus vectores distintos. Se tiene
$$
 K=.8I+.2J-.8H,\qquad K^{\circ2}=.96I+.04J+.32H.
$$
Aquí el cuadrado es entrada a entrada. El momento cúbico nulo implica $K^{\circ2}K=0$ por contraer dos veces con un vector y una con otro. Como $JK=0$, resulta $(3I+H)K=0$ y $H^2=3I-2H+2J$.

Fijar un punto. Sus cinco vecinos son independientes y cada uno de los diez restantes se identifica con los dos vecinos comunes con él. No hay duplicados, pues una pareja de esos cinco vecinos sólo tiene dos vecinos comunes, y uno es el punto fijado. Dos de los diez sólo pueden ser adyacentes si corresponden a parejas disjuntas. Deben serlo en tal caso por grado, pues cada pareja tiene tres parejas disjuntas. Esto determina el cociente salvo isomorfismo. El modelo de los vectores de signos cumple las mismas condiciones de igualdad y por tanto realiza ese cociente.

## 3. Formulación por autovalores

Supóngase que A, como operador de integración, tiene para cada autovalor distinto una proyección espectral cuya diagonal **como núcleo** es constante. Es suficiente que haya un grupo transitivo de automorfismos que conserve las masas. Con masas uniformes también basta que para cada longitud el número de paseos cerrados que parten de un vértice sea independiente del vértice, pues cada proyección es un polinomio en A.

Sea $\lambda_j$ la lista de autovalores con multiplicidad. En el caso uniforme son los de la matriz de adyacencia usual divididos por el orden. Entonces
$$
 \Psi=\max_{a_j\ge0,\ \sum a_j=1}
       \left(-\sum\lambda_j a_j-\frac7{16}\sum a_j^2\right).             \tag{3}
$$
En efecto, en una base ortonormal de autovectores los elementos diagonales del operador G son no negativos, de suma uno. El producto con A en (1) es la traza del producto de operadores, y la suma de cuadrados de toda la matriz es al menos la de su diagonal. Recíprocamente se pueden promediar los $a_j$ dentro de cada espacio propio sin pérdida. Por la hipótesis sobre las proyecciones, el operador diagonal correspondiente, escalar en cada espacio propio, tiene núcleo de diagonal constante y ésta debe ser uno por la traza. Es factible en (1).

El máximo de (3) usa $a_j=(8/7)(-\lambda_j-t)_+$, donde t se ajusta para que los $a_j$ sumen uno. Se verifica completando cuadrados tras restar $t\sum a_j$ al objetivo. En consecuencia, para el único t real que verifica $\sum(-\lambda_j-t)_+=7/8$, se tiene
$$
 t+\frac47\sum_j(-\lambda_j-t)_+^2\le\frac1{80}+\frac7{25}p.
$$
La igualdad y la consecuencia en la banda de densidad tienen exactamente el alcance de §§1 y 2. No se restringe el signo de t.

## 4. Alcance sin las restricciones iniciales

La [ampliación de Gram §4](gram.md) permite en §§1 y 3 quitar la condición de la banda y la de ausencia de triángulos para la consecuencia de corte con error $1/640000$ en (2).

## 5. Desplazamientos no constantes

Para completar la interpretación de (1) sin regularidad, se puede aplicar la [dualidad clásica de matriz de correlación más próxima](frontera.md). Se incluye una demostración para fijar los pesos. En la base ortonormal de indicadores normalizados poner $B_{ij}=\sqrt{w_iw_j} A_{ij}$. Para cada vector real z sean $\mu_j(z)$ los autovalores de $B+\operatorname{diag}(z)$. Entonces
$$
 \Psi=\min_z\left(\sum_i w_i z_i+\frac47\sum_j(-\mu_j(z))_+^2\right).
$$

En efecto la matriz X del operador G en la misma base es positiva semidefinida con diagonal w. Sin imponer la diagonal, el máximo sobre X positiva semidefinida de
$$
 -\operatorname{tr}((B+\operatorname{diag}(z))X)-\frac7{16}\operatorname{tr}(X^2)
$$
lo toma $X(z)$, igual a $8/7$ veces la parte negativa, tomada positiva, del operador desplazado. Es la misma cuenta por autovalores del §3 pero sin restricción de traza. Añadiendo $\sum w_i z_i$ da el lado derecho antes de minimizar y se obtiene una cota superior de (1).

Ese lado admite mínimo porque domina $\sum_i(w_i z_i+(4/7)(-z_i)_+^2)$ al ensayar X diagonales y todas las masas son positivas. La matriz $X(z)$ depende continuamente de z por ser, tras la escala correspondiente, la proyección ortogonal sobre un conjunto convexo cerrado. Al cambiar únicamente $z_i$ en h, la diferencia del máximo, incluido el término lineal en w, queda entre $h(w_i-X(z)_{ii})$ y $h(w_i-X(z+h e_i)_{ii})$. Se sigue por probar en cada máximo el óptimo del otro. Por continuidad la derivada es $w_i-X(z)_{ii}$. Así en un mínimo el optimizador tiene la diagonal prescrita y se alcanza la igualdad.

La conclusión nueva para esta formulación sigue siendo la de §§1, 2 y 4. Existe una diagonal cuya expresión dual no supera el lado derecho de (2), y si ninguna la reduce en más de $1/640000$ entonces se alcanza el objetivo de corte.

Como control finito, [gram.py](../../experiments/23/gram.py) comprueba la órbita de signos y las cuarenta direcciones sin flotantes, además de las últimas constantes de [Gram §4](gram.md). La identidad de cuadrados de H, la regularidad y la traza cero dan autovalores ordinarios $5,1,-3$ con multiplicidades $1,10,5$. Al normalizar y usar $t=1/80$ en (3), el programa da $\Psi=1/10$ y los cuarenta cortes tienen coste $1/32$.
