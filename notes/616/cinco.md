# Cinco puntos de peso un tercio

30 diciembre 2026 UTC. [Fuentes](frontera.md). Damos una familia que satisface el [criterio fraccionario](medida.md), y en la cual **ninguna** subfamilia de transversal mayor que t satisface ni el criterio entero de López ni la hipótesis de [estrella §1](estrella.md) de $3t+1$ puntos con una estrella de excepciones. La variante de [estrella §1](estrella.md) que ya usa dos aristas y el término de intersección exterior sí la cubre.

## 1. Construcción

Para $t\ge8$ tomar disjuntos $|K|=3t$, $|L|=5$. Dar a cada t-parte U de K una etiqueta $c(U)$ que es una terna de L. Fijar $q\in K$ y una etiqueta común inicial. Marcar $30t$ partes, una por cada pareja de un punto x de K y una etiqueta d. La parte marcada correspondiente debe contener q y x, y se le da la etiqueta d. Exigir que dos partes marcadas se corten en a lo sumo $t-2$ puntos. Esto se logra sucesivamente, pues cada parte elegida excluye a lo sumo $1+2t^2$ opciones y hay al menos
$$
                \binom{3t-2}{t-2}>30t(1+2t^2)
$$
candidatas en cada paso. Para $t=8$ son 74613 frente a 30960, y al aumentar t una unidad el binomial crece más del doble ya eligiendo una de tres posiciones nuevas y una parte antigua, mientras que el otro lado crece menos del doble.

Tomar $r=\lfloor16t/3\rfloor+6$. Usar las trazas
$$
   K\setminus W\quad(|W|=t-1),\qquad (K\setminus U)\cup c(U)\quad(|U|=t)
$$
y completar con puntos privados a talla r, una arista por traza.

## 2. Hipótesis

No hay transversal de t puntos. Si están en K los evita la segunda arista correspondiente. Si uno está fuera de K y es de L, usar la primera traza para evitar los restantes. Si el único externo es privado, hay varias segundas aristas que evitan los demás. Para h externos con $h\ge2$ hay $\binom{2t+h}{h-1}>h$ primeras aristas que evitan los restantes, y cada externo toca a lo sumo una. En cambio $t+1$ puntos de K bastan.

Tres aristas se cortan en K salvo si son de segunda especie y sus tres omisiones forman una partición de K. En ese caso a lo sumo una omisión es marcada. Las otras dos dan la misma terna, que encuentra a la de la restante. Cuatro aristas de intersección vacía tienen a lo sumo $8t+12$ incidencias no privadas y cada punto aparece a lo sumo tres veces. Su exceso es a lo sumo $\lfloor(16t+24)/3\rfloor=r+2$. Para $l\ge5$ el exceso es a lo sumo $(l-1)(2t+3)\le (l-3)r+2$, verificando primero en cinco. Esto da la condición local.

Usando peso uno en K y un tercio en L se tiene $Z=3t+5/3$ y $z(E)=2t+1$ para cada arista. Así $3z(E)-Z=3t+4/3>3t+1$ y se aplica [medida](medida.md).

## 3. Separación

Cada t-parte U sólo la evita la arista de segunda especie indicada. Para W de tamaño $t-1$ las etiquetas de sus prolongaciones a t puntos tienen un punto común $y$, pues a lo sumo una prolongación es marcada y dos ternas de L se cortan. Por tanto $W\cup\{y\}$ sólo lo evita la primera arista correspondiente. En consecuencia toda subfamilia de transversal mayor que t es la familia completa.

Supongamos que $3|J\cap E|-|J|\ge3t+2$ para toda E. Promediando en las primeras aristas, el máximo del lado izquierdo es $3t+3$, obtenido en K. Perder un punto de K cuesta $1+1/t$ y añadir dos externos cuesta más de uno pues sus probabilidades de incidencia son a lo sumo $1/\binom{3t}{t-1}$. Luego J contiene K y a lo sumo un punto más. En ambos casos existe una segunda arista que no utiliza ese punto extra, imposible.

Si en cambio $|J|=3t+1$ y todas las aristas que evitan $x\in J$ tuvieran en J al menos $2t+1$ puntos, necesariamente $K\subset J$. En efecto, si hay $v\in K\setminus J$, hay al menos $\binom{3t-2}{t-2}>3t+1$ primeras trazas que contienen v y evitan x. Una no utiliza extras de J al completarse, contradicción. Escribir pues $J=K\cup\{u\}$. Si u está en L, por las marcas hay una U que contiene x si está en K y tal que $u\notin c(U)$. Si u es privado se puede escoger una de las muchas U con la misma restricción en x y cuya arista no use u. Son contradicciones en ambos casos.
