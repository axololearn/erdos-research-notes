# Hasta dónde llegan las desigualdades de cuadriláteros

29 de diciembre de 2026 UTC. [Problema 982](frontera.md). Se estudia una relajación para controlar qué métodos pueden decidirlo. Si i, j, k, l son cuatro vértices en orden cíclico, en distancias euclidianas planas se tiene
$$
 d_{ik}+d_{jl}>\max\{d_{ij}+d_{kl},d_{il}+d_{jk}\}.                 \tag{1}
$$
Basta aplicar la desigualdad triangular en el cruce de las diagonales. Estas son las desigualdades estrictas de Kalmanson. Una matriz simétrica de diagonal nula en un orden cíclico cumple (1) si y sólo si
$$
 d_{ij}+d_{i+1,j+1}>d_{i,j+1}+d_{i+1,j}                             \tag{2}
$$
para todos los pares de aristas consecutivas disjuntas del borde, es decir $2\le j-i\le n-2$ módulo n. En efecto, sumando (2) en el producto de intervalos $[i,j)\times[k,l)$ se obtiene por telescopado una comparación de (1) y rotando los índices se obtiene la otra.

## Un mínimo exacto en la clase con dos órbitas

Fijar $n=2m\ge4$ y exigir además invariancia por $i\mapsto i+2$ y por $i\mapsto-i$ módulo n. Supongamos que todas las entradas fuera de la diagonal son positivas. Denotar por $D_0,D_1$ las cantidades de valores distintos fuera de la diagonal en una fila par y una impar respectivamente. Poner $r=\lfloor(m+1)/3\rfloor$.

**Teorema.** Entre las matrices con estas simetrías que cumplen (1), los mínimos de $D_0+D_1$ y de $\max(D_0,D_1)$ son respectivamente
$$
            2m-r,\qquad m-\lfloor r/2\rfloor.
$$
La misma matriz alcanza ambos mínimos y se puede exigir que sea una matriz de distancias euclidianas en dimensión $n-1$. Así las comparaciones (1), incluso para distancias euclidianas en dimensión libre, no garantizan m distancias en ninguna fila desde diez puntos. No se obtiene una realización en el plano.

## 1. Restricción de variación

Para la entrada en i, j escribir $q=|m-(j-i\bmod n)|$ entre cero y $m-1$. En cada fila aparecen todos esos índices. Si $q\not\equiv m\pmod2$ la separación es impar y por las simetrías y la transposición el valor es el mismo para filas de ambas paridades. Las entradas pueden escribirse como
$$
            d_{ij}=-h_q+(-1)^i t_q,\qquad t_q=0\ \text{si } q\not\equiv m\pmod2.
$$
Así $-h_q$ es la media de dos entradas con el mismo índice q en filas de paridad opuesta.

Al promediar (2) en filas de paridades contrarias para el mismo salto resulta
$$
                  0<\Delta_1<\cdots<\Delta_{m-1},
           \qquad \Delta_j=h_j-h_{j-1}.
$$
El signo inicial usa el salto m, para el que los dos saltos contiguos tienen índice uno. En cualquier índice intermedio q de t nulo por paridad, los índices contiguos admiten variación y (2) en ambas paridades da
$$
          |t_{q+1}-t_{q-1}|<\Delta_{q+1}-\Delta_q .
$$
Por suma, para $u<v$ de la paridad de m,
$$
                 |t_v-t_u| < \Delta_v-\Delta_{u+1}.                \tag{3}
$$
La suma del lado derecho antes de mayorización telescópica toma sólo algunos incrementos de la sucesión estrictamente creciente $\Delta$.

En consecuencia las entradas de cualquier fila son estrictamente decrecientes en q dentro de cada paridad. Una igualdad sólo puede juntar un índice de cada paridad. Una misma pareja no puede dar igualdad en ambas filas, pues $h$ es estrictamente creciente.

## 2. Contar los intervalos

Anotar cada igualdad como intervalo $(a,b)$ de índices $a<b$. Exactamente uno de ellos, digamos u, tiene la paridad de m. Entonces $h_b-h_a=|t_u|$. Sean $(a,b),(c,d)$ dos intervalos distintos y sea v el índice correspondiente del segundo.

No pueden estar anidados, incluso con un extremo común. Si $a\le c<d\le b$ y $d<b$, la diferencia de los incrementos de h es al menos $\Delta_b$, incompatible con (3), o con la igualdad de los incrementos si $u=v$. Si $d=b$ y $a<c$, el extremo b o bien es común como índice variable o bien los variables son a y c. La diferencia es al menos $\Delta_c$ y se llega a la misma contradicción.

Queda $a<c$ y $b<d$ tras permutar. Si $d-c\ge b-a$, entonces
$$
       (h_d-h_c)-(h_b-h_a)\ge\Delta_d-\Delta_{a+1}>0.
$$
En efecto, la suma de $\Delta_{c+1}$ hasta $\Delta_{d-1}$ domina la de $\Delta_{a+2}$ hasta $\Delta_b$, interpretando sumas vacías como cero. De nuevo (3) es incompatible, pues ambos índices variables pertenecen a $[a,d]$. Por tanto al ordenar los intervalos por su inicio, los finales crecen estrictamente y las longitudes, que son impares, decrecen estrictamente.

Si hay l intervalos, el primero termina en al menos $2l-1$ y el último en al menos $3l-2$. Luego $l\le r$. Cada intervalo pierde un único valor en una sola fila. Se obtiene la cota inferior para la suma y por redondeo para el máximo.

## 3. Construcción y realización euclidiana

Hasta $q=3r-2$ tomar
$$
            h_q=-\log(6r-3-2q).
$$
Completar los índices que falten, a lo sumo dos, con incrementos $\log5$ y $\log7$ en ese orden. Los incrementos son positivos estrictamente crecientes y el último del tramo logarítmico es $\log3$ cuando existe. Tomar $t_q=\log3$ si q tiene la paridad de m y cero en otro caso. Con esto (2) se cumple estrictamente. En el salto m los términos variables se cancelan, igual que para cualquier salto par. En los impares se cancelan las variaciones de los dos extremos de la desigualdad.

Para $0\le i<r$ se cumple
$$
                 h_{2r-1+i}-h_{3i}=\log3.
$$
La pareja da una igualdad en una de las dos filas y al aumentar i cambia la paridad del índice mayor. Las pérdidas se distribuyen por tanto lo más uniformemente posible. Una constante común C suficientemente grande añadida fuera de la diagonal hace todas las distancias positivas, sin alterar comparaciones ni recuentos.

Para la realización, dividir las entradas resultantes por C. Se aproximan a una matriz con entradas uno fuera de la diagonal. Al colocar un vértice en el origen, la matriz de Gram de los demás que prescriben estas distancias tiene entradas
$$
                    (d_{i0}^2+d_{j0}^2-d_{ij}^2)/2
$$
donde se usan las distancias ya divididas. El límite es $(I+\mathbf1\mathbf1^{\mathsf T})/2$, definido positivo. Por apertura de esta condición se obtienen vectores con la matriz de Gram deseada, que se reescalan por C.

[monge.py](../../experiments/982/monge.py) comprueba la construcción por productos enteros hasta mil puntos, exponenciando los valores y eliminando un factor común. Es una prueba de consistencia adicional. La demostración anterior no depende de ese límite de cálculo.
