# Selección simultánea en un hipergrafo ponderado

30 de diciembre de 2026. Enunciado auxiliar para los [cubos](poda.md).

## 1. Entorno

Sea un hipergrafo 4-uniforme finito o numerable, lineal (dos aristas comparten a lo sumo un vértice), sin triángulos ni ciclos de longitud cuatro de Berge. En ambos casos se trata de aristas distintas en orden cíclico con enlaces distintos entre aristas consecutivas. Los vértices se reparten en capas finitas de índice entero j grande, cada una con a lo sumo $2^{2j}$ vértices y dos partes de al menos $2^{.8j}$ vértices. En cada arista los índices extremos tienen cociente a lo sumo dos. Para $0<δ<.001$ fijo, un vértice v de índice j tiene peso $p_v=2^{-δ j}$ y

$$
           \sum_{e\ni v}\prod_{u\in e-\{v\}}p_u\le C.                \tag{1}
$$

Se puede elegir un conjunto independiente que, en cada mitad de cada capa de índice suficientemente grande, contiene al menos una fracción $c j^{1/3}2^{-δj}$ de los vértices de esa mitad. Aquí c y los umbrales sólo dependen de δ y C.

Basta probarlo en truncaciones finitas de capas consecutivas, con un umbral inicial común, tomando el hipergrafo inducido a partir de ese umbral y pasando a una subsucesión diagonal. Se permiten índices sin capa. Suponemos $C≥1$.

## 2. Dinámica

Fijar $B=1000C$, $A=200B$, $T_v=\epsilon j^{1/3}$ con ε pequeña para que $A\epsilon^3<δ/20$. Hasta tiempo $T_v$, sea
$$
 q_v(t)=\exp(-A T_v^2 t),\quad r_v(t)=p_v/q_v(t)≤2^{-.9δ j}.
$$
Los vértices empiezan abiertos. Cada abierto v se elige a tasa $r_v(t)$. Al elegirlo se cierran inmediatamente sin elegir todos los abiertos que completarían una arista teniendo en cuenta lo ya elegido incluido v. Esto mantiene la independencia por inducción. Llamar $h_u$ a la suma de tasas de elecciones ajenas que cerrarían u. Añadir a cada abierto u un cierre propio sin elección con tasa
$$
               A T_u^2-r_u(t)-h_u.
$$
La tasa total de salida de abierto queda igual a $A T_u^2$. Abajo se justifica la no negatividad hasta la parada. Las reglas se interpretan por tasas instantáneas ordinarias, sin eventos simultáneos salvo los cierres forzados. La finitud y las tasas acotadas permiten usar tiempos exponenciales integrados.

Introducir para cada vértice el proceso
$$
 Z_u=\mathbf1_{\rm elegido}+\mathbf1_{\rm abierto}r_u(t)(2T_u-t).
$$
Al llegar a $T_u$ se congela su valor y se retira el vértice si estaba abierto, sin más elecciones. Así Z sigue mayorando el indicador de elección, incluso después de la retirada. Antes de la parada Z es una martingala. En abierto la derivada continua es $A T_u^2 Z_u-r_u$, la deriva de saltos es la opuesta. Fuera de abierto es constante.

## 3. Control de las tasas

Para cada abierto v seguir hasta su salida, retirada o parada el valor
$$
                L_v=\sum_{e\ni v}\prod_{u\in e-\{v\}}Z_u.
$$
Inicialmente es $≤16CT_v^3$. Parar todo en la primera llegada de alguno de estos valores a $B T_v^3$, o al sobrepasarlo en un salto. Si v sigue abierto y una elección de u puede cerrarlo, los otros dos vértices de la arista están elegidos y $Z_u≥r_u T_u$. Por ello
$$
           h_v≤2L_v/T_v≤2BT_v^2.
$$
Esto prueba la no negatividad requerida al determinar cada paso.

Precisamos el valor de $L_v$ al salir v, sólo para las estimaciones. Si v es elegido o sale por su reloj propio o por retirada, congelar el valor previo de $L_v$. Si v sale por la elección de u ajeno, congelar también el valor previo. No se vigila entonces un salto al producto uno en una arista que acaba de cerrar v.

Antes de salir v, un salto causado por la elección de un vértice exterior al conjunto de v y sus vecinos puede afectar a lo sumo a un vecino. Si afectase a dos del mismo sumando se violaría la linealidad o se formaría un triángulo con esa arista. Si afectase a dos de sumandos distintos por la misma arista se formaría también un triángulo. Si se usan dos aristas distintas para dos vecinos de sumandos distintos, puede haber un ciclo de longitud cuatro. Este último caso se excluye por la hipótesis de §1 sobre ciclos de longitud cuatro. Una elección de un vecino no puede cerrar otro, pues la arista común por v todavía no se completaría y cualquier otra conexión está prohibida. Por tanto, excluyendo la elección de v, sólo varía una coordenada de sus sumandos en un salto.

La deriva de $L_v$ es a lo sumo $r_vL_v$. En efecto al sumar las derivas lineales por coordenada dan cero por la martingala. Congelar cuando u cierra v suprime un incremento positivo. Congelar cuando el propio v se elige suprime decrecimientos, pero en cada sumando podría cerrar como máximo a un vecino (los otros dos ya elegidos), de modo que la deriva perdida cuesta a lo sumo $r_vL_v$. El valor se conserva en la retirada de cada vecino. Hasta la parada la deriva integrada superior es $o(T_v^3)$.

Cada salto no suprimido tiene módulo $≤2^{-.3δj}$ para j grande. Si el cambio es un cierre, se pierde un factor de abierto con valor $≤2T_u r_u$, diminuto por la comparación de índices. Si se elige al vecino y no se cierra v, queda otro factor no elegido, también diminuto o cero, incluso si está congelado. La suma de las tasas por los módulos de los saltos está acotada por
$$
              O(A T_v^2 L_v).
$$
Para verlo basta sumar por sumando y por cada uno de los tres factores abiertos. El cierre o salida quita el valor actual con tasa total $A T_u^2$. La elección añade uno a tasa $r_u≤Z_u/T_u$. Así la variación cuadrática previsible hasta $T_v$ es a lo sumo $O(A B T_v^6)2^{-.3δj}$.

## 4. Concentración

Usaremos la cota siguiente para un proceso de saltos con parte continua derivable entre ellos. Si al quitar la deriva queda una martingala M que empieza en cero, los saltos tienen módulo ≤b y la integral de tasas por cuadrados de saltos es ≤V, entonces
$$
 \Pr(\sup M≥a)≤\exp(-c_0\min(a^2/V,a/b))
$$
con constante absoluta. En efecto, para $0<λ≤1/b$ compensar $\exp(λM)$ multiplicando por la exponencial de menos $λ^2$ veces dicha integral da una supermartingala, pues $e^x≤1+x+x^2$ en $[-1,1]$. Esto se comprueba diferenciando entre saltos y sumando las tasas de los incrementos. Parar al primer cruce y tomar $λ=\min(1/b,a/(2V))$. En estas truncaciones el proceso tiene un número acotado de eventos y horizonte finito. Vale igual para $-M$.

Así la probabilidad de que un v participe en la primera parada es a lo sumo $\exp(-2^{.2δj})$. Para la unión sobre vértices recordamos que cada capa tiene a lo sumo $2^{2j}$ vértices, como en la aplicación.

Para una parte de la capa j de tamaño m usar la martingala detenida que suma en la parte
$$
             \mathbf1_{\rm elegido}+\mathbf1_{\rm abierto}r_u(t)(T_u-t),
$$
ahora sin el 2. Su valor inicial es $m p_vT_v$ y sin parada acaba contando los elegidos. Por (1) el grado de un vértice de índice i es $≤C2^{6δi}$. Una elección que afecte a la parte tiene índice $≤2j$, por tanto un salto de la suma tiene módulo $≤b=1+3C2^{12δj}$. La integral de las tasas por módulos de saltos está acotada por $O(mAT_v^3)$ sumando primero las tasas de salida de cada coordenada y usando que cada cambio cuesta a lo sumo uno. Luego sirve $V=O(bmAT_v^3)$. La probabilidad de desviación negativa superior a la mitad del valor inicial es $≤\exp(-2^{.6j})$ para j grande. La suma de todos los riesgos sobre capas por encima del umbral es menor que uno eligiéndolo suficientemente grande. Así se obtienen simultáneamente las cotas y la afirmación de §1.
