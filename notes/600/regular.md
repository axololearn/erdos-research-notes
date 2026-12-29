# Una plantilla regular en dos copias y un refuerzo del mínimo de testigos

29 de diciembre de 2026 UTC. Esta nota combina la [construcción de incidencias](plantilla.md) con la [resistencia a la duplicación de vecindades](resistencia.md) para [Erdős 600](https://erdosproblemaday.com/problem/600).

## 1. La plantilla

Para todo primo impar q suficientemente grande hay un grafo **regular de grado $4q^2$ y orden $12q^3$** con un testigo por arista y al menos $q/8$ vecinos comunes en toda pareja distinta no adyacente. La regularidad es útil para que no cambien los cocientes de grados en una sustitución por fibras.

Emplear las [cuatro incidencias en una copia](plantilla.md#cuatro-incidencias-en-una-copia) y formar **dos** copias. Recordamos las propiedades precisas que se usan. En cada una hay cuatro partes propias $P_0,P_1,L_0,L_1$, cada una con $q^3$ elementos, y $4q^3$ centros, compartidos por ambas copias. Cada centro pertenece en cada copia a una clase $H_{ij}$ y a un color $(p,r)$ donde p es una forma lineal en dos variables sobre $\mathbb F_q$ y r es un escalar. Las cuatro clases de centros tienen cada una $q^3$ elementos en cada copia y se exige que aparezcan todos los colores una vez en cada clase. Las aristas de esa copia forman una incidencia por terna $P_i,L_j,H_{ij}$. No se unen centros entre sí ni se unen vértices propios de copias distintas.

* Cada vértice propio participa en dos incidencias y tiene $2q^2$ vecinos por incidencia. Cada centro participa en una incidencia en cada una de las dos copias, también con $2q^2$ vecinos por incidencia. Cada arista pertenece a un único triángulo.
* Se eligen las parametrizaciones de las partes propias como en la nota enlazada. Las parejas distintas no adyacentes de una copia tienen al menos $q/2$ vecinos comunes salvo posibles parejas de centros de clases opuestas, las que difieren en ambos bits, o de la misma clase con idéntica forma lineal p.
* Para cualquier vértice propio, en cada una de sus dos clases de centros está disponible exactamente **un valor de r por cada p** para darle un vecino. Para un punto se despeja r en la ecuación de la gráfica. Para un plano de pendiente a, la ecuación $a=B(v,\cdot)+p$ determina el parámetro v y luego se despeja r en la ordenada del plano.

Quedan por elegir las correspondencias entre posiciones de los centros de las dos copias. Construiremos una biyección que además impida las excepciones para parejas de centros.

## 2. Biyectividad y separación de formas lineales

Una clase $(i,j)$ de la primera copia sólo se corresponderá con clases $(i+j,k)$ de la segunda, con suma binaria. Para cada paridad hay dos clases a la izquierda y dos a la derecha. En cada una hay $q^2$ formas lineales. Distribuir esas formas, enteras con sus q valores de r, entre los dos destinos u orígenes posibles conforme a la siguiente matriz. Numerar las dos filas y las dos columnas arbitrariamente.
$$
       \begin{pmatrix}
       \lceil q^2/2\rceil & \lfloor q^2/2\rfloor\\
       \lfloor q^2/2\rfloor & \lceil q^2/2\rceil
       \end{pmatrix}.
$$
Así, para cada casilla de tamaño N, hay dos listas de N formas, la de origen y la de destino, y cada forma de una clase participa en una sola casilla. Entre las dos listas de esa casilla tomar un grafo bipartito simple q-regular. Existe porque $N\ge q$ para q grande. Por ejemplo indexar ambas partes módulo N y usar los q primeros desplazamientos.

Cada arista del bipartito representa un centro, con clases y parámetros p prescritos. En cada extremo del bipartito asignar los q valores de r a sus aristas incidentes por una biyección al azar, uniformemente e independientemente entre todos los extremos. Así en cada clase de cada copia aparecen todos los colores una vez.

Tomar dos centros distintos. Si sus clases de la primera copia difieren en un solo bit, tienen allí al menos $q/2$ vecinos comunes. Si son opuestas, sus clases de la segunda copia tienen el mismo primer bit. Si son distintas allí basta la misma garantía. Si coinciden allí, sus formas lineales de destino son diferentes porque cada forma entera tiene una única clase de procedencia. También entonces se alcanza la cota. Finalmente, si tienen la misma clase en la primera copia, se puede suponer que sus formas de origen son iguales, pues en otro caso ya son suficientes los vecinos comunes. Sus aristas parten del mismo vértice del bipartito de una casilla. Al ser simple, tienen formas de destino diferentes en la misma clase de la segunda copia. Esto resuelve todas las parejas de centros incluso antes del sorteo de los valores r.

## 3. Vecinos comunes entre copias

Considerar un vértice propio de cada copia. El primero tiene disponibles las clases con un bit de $(i,j)$ fijo. El segundo pide un bit fijo en $(i+j,k)$. Siempre existe una casilla compatible con ambas condiciones. Fijar una. Tiene $N\ge(q^2-1)/2$ formas por lado.

En cada vértice del bipartito de esa casilla, la regla de un valor de r selecciona exactamente una arista al azar. Un centro de la casilla da un vecino común si y sólo si su arista se selecciona en ambos extremos. Revelar primero las elecciones de la parte de origen. Si al vértice v de destino llegan $c_v$ selecciones, su propia elección da una coincidencia con probabilidad $c_v/q$. Condicionadas las primeras selecciones estos indicadores son independientes y su media total es
$$
                             \sum_v c_v/q=N/q.
$$
La probabilidad de no alcanzar $N/(2q)$ es a lo sumo $e^{-N/(8q)}$, por el mismo argumento con $\mathbb E 2^{-X}$ que en [la estimación elemental](plantilla.md#dos-hechos-elementales). Como $N/(2q)\ge q/8$ y hay sólo $16q^6$ parejas de vértices propios de copias distintas, hay elecciones que funcionan simultáneamente. Queda probada la afirmación de la plantilla. ∎

## 4. Aplicación a la resistencia simultánea

En la [sección 10 de resistencia](resistencia.md#10-ampliación-a-cinco-vecinos-comunes), en lugar de la potencia del grafo de Schläfli, usar la plantilla anterior con un primo
$$
                    h^{1/8}\le z\le 2h^{1/8}
$$
disponible por el postulado de Bertrand para h grande. Usamos z en lugar de q para evitar colisión con las q clases de aquella nota. Ahora
$$
                         A=12z^3,\qquad E=4z^2 .
$$
Siguen siendo válidas las cuentas de la sustitución de cada vértice por A posiciones y cada arista por una bipartita E-regular en las posiciones de los extremos. Si los orígenes son adyacentes y las posiciones no, el mínimo de vecinos comunes es $z/8$ por la plantilla, o E si coinciden sus etiquetas del triángulo. Para posiciones distintas de la misma fibra hay por lo menos un testigo en cada fibra vecina del origen, y el grado mínimo de la base supera z para h grande. Para orígenes distintos no adyacentes, en una fibra de un testigo común la intersección de las dos muestras uniformes independientes tiene media $E^2/A=4z/3$. La probabilidad de no llegar a $z/8$ es exponencialmente pequeña en z, suficiente para sumar sobre todas las parejas porque $z/\log n\to\infty$.

En la sección 11 de la misma nota el nuevo tamaño de celda es $H=hA=O(h^{11/8})$. El parámetro $\rho=h^{-1/4}$ sigue dando $\rho^2 d/H\gg h^{1/8}$. Además $d/H\gg h^{5/8}$ supera a $\log n$ en un factor tendiente a infinito. El grado regular y el resto de los cocientes de esa sección se conservan, incluyendo la estimación (7) tras cambiar E. El orden sigue verificando $\log n=(1+o(1))(\log h)^{3/2}$.

En conclusión hay una sucesión de órdenes n con grafos de grados uniformemente $(1+o(1))D$, donde $D\ge n\exp(-O((\log n)^{2/3}))$, un triángulo por arista, y simultáneamente

* todos los pares distintos no adyacentes tienen al menos $\exp(c(\log n)^{2/3})$ vecinos comunes para alguna constante $c>0$,
* toda supresión de b posiciones seguida de la eliminación de aristas sin testigos y la duplicación completa de otras b posiciones pierde al menos $Db/10$ aristas.

La primera condición obliga a borrar como mínimo $\exp(c(\log n)^{2/3})-2$ aristas originales para incluir una arista nueva con a lo sumo dos triángulos. La segunda condición vale incluso para b lineal en n. No se excluye que se aumente el número de aristas por una modificación diferente. No se sabe que estos grafos maximicen el número de aristas en la clase inicial.
