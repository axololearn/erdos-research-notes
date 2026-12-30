# Acoplamiento para consultas de franjas superpuestas

30 de diciembre de 2026 UTC. Usamos el grupo, la frontera $B$, la media $\beta$ y $\epsilon$ de [bloques](bloques.md). Sea Z la hoja de un árbol determinista finito que consulta intervalos de bits $[i,i+r)$ de la palabra original x uniforme, $0\le i<i+r\le k$. Sean D el número aleatorio de consultas y f el indicador de X. Se permiten repeticiones, solapamientos y cualquier orden adaptativo.

## 1. Dos cotas

Si cada consulta satisface
$$
                 r=1\quad\text{o}\quad k-i\ge 2^r,                \tag{1}
$$
entonces
$$
          \mathbb E|\mathbb E(f\mid Z)-\beta|\le 2\epsilon\,\mathbb E D .  \tag{2}
$$
Sin (1), si $1\le r\le R$ con R entero positivo, vale
$$
          \mathbb E|\mathbb E(f\mid Z)-\beta|
                 \le C\epsilon(\mathbb E D+2^R/R) .              \tag{3}
$$
C es una constante absoluta. En particular, para d consultas de hasta $\lfloor\log_2 d\rfloor$ bits, $d\ge 2$, la cota es $O(\epsilon d)$ sin condición de posición.

El caso de bits sueltos está cubierto por [Lee, OSSS Redux, teorema 2](https://www.cs.columbia.edu/~homin/papers/osss-redux.pdf#page=3), aplicado a la función de la hoja que toma el signo de la desviación condicional. Tomar la otra función igual a $2f-1$. La covarianza es dos veces la desviación media del enunciado. La influencia por inversión del bit i es dos veces la probabilidad de cambio por suma de $2^i$ restringida a entradas con ese bit cero, y por tanto a lo sumo $4\epsilon$. Aquí una consulta de r bits se paga una sola vez aunque se haya leído parte de esa franja. El método es una variante del argumento de remuestreo por un camino aleatorio.

## 2. Una distribución por consulta

Para cada consulta admisible y cada residuo s módulo $2^r$ elegir
$$
            h(s)\in\pm G_k,\quad 2^i\mid h(s),\quad
            h(s)/2^i\equiv s\pmod {2^r}.
$$
Tomar $h(0)=0$. Para $0<s<2^r$, escribir $s=2^ju$, u impar y $t=r-j$. Los impares módulo $2^t$ se representan por $\pm3^b$. Para $t\le2$ basta $b=0$. Para $t\ge3$ el orden de 3 es $2^{t-2}$, pues $v_2(3^{2^a}-1)=a+2$ para $a\ge1$ por diferencia de cuadrados. Además el subgrupo no contiene $-1$ módulo 8. Así basta $0\le b<2^{t-2}$. Tomar $h=\pm2^{i+j}3^b$. Cuando $r\ge2$ se tiene $j+b\log_2 3< j+2^{t-1}\le2^r\le k-i$. Para $r=1$ basta $h(1)=2^i$.

## 3. Uniformidad en cada nodo

Empezar con $x'=x$. El árbol siempre lee x. En cada consulta tomar s uniforme fresco y añadir $h(s)$ a $x'$ módulo $2^k$. Los sorteos son independientes entre sí y de x.

**Al llegar a cualquier nodo de probabilidad positiva, incluidas las hojas, la distribución condicional de $x'$ es uniforme en todo el grupo.** En efecto, condicionar en la historia de respuestas del árbol fija los bits de x en la unión de las franjas ya consultadas. Los demás quedan uniformes independientes, y las traslaciones anteriores siguen siendo independientes, también de x bajo este condicionamiento. Así la esperanza de cualquier carácter en $x'$ es un producto. Para un carácter de orden exacto $2^m$, $1\le m\le k$, considerar el bit $m-1$. Si está libre, variar ese bit en x cambia el signo del carácter y el primer factor se anula. En caso contrario alguna consulta anterior lo cubre, con $i<m\le i+r$. Su traslación es uniforme módulo $2^m$ sobre los múltiplos de $2^i$, luego anula el factor correspondiente. La inversión de Fourier da la afirmación.

La traslación de la siguiente consulta usa un sorteo nuevo. Para cada uno de sus valores, la probabilidad condicional de cambiar f evaluada en la palabra auxiliar es a lo sumo $2\epsilon$. En efecto, para $g\in G_k$ las entradas y las salidas tienen la misma medida y las salidas llegan a B. Cambiar el signo de g conserva la probabilidad total. Sumando sobre nodos internos con sus probabilidades de visita se obtiene $2\epsilon\,\mathbb E D$. La palabra final y es uniforme condicionada a Z. Por Jensen y la desigualdad triangular,
$$
 \mathbb E|\mathbb E(f\mid Z)-\beta|
 \le\mathbb E|f(x)-f(y)|\le2\epsilon\,\mathbb E D.
$$

## 4. Franjas finales

Antes de simular el árbol, leer los bits con $1\le k-i\le\min(k,2^R)$. Leer el superior por separado. En cada banda $2^j\le k-i<2^{j+1}$, $1\le j\le R$, dividir la parte requerida en intervalos de a lo sumo j bits. Cada consulta satisface (1). El coste es a lo sumo
$$
          1+\sum_{j=1}^R\lceil 2^j/j\rceil=O(2^R/R),
$$
separando en $j<R/2$ y el resto. Durante la simulación, cualquier consulta que viole (1) está íntegramente entre los bits iniciales. Se responde de memoria, y las demás se realizan literalmente. La hoja del árbol ampliado determina la hoja original. Aplicar (2) y contraer por esperanza condicional prueba (3).

Para decidir exactamente f con media 1/2 se obtiene una restricción sobre el número medio de consultas. Falta un método para decidir o predecir todo conjunto con frontera pequeña mediante muy pocas consultas. Las cotas por sí solas no dan expansión constante.

## 5. Cualquier posición con anchura logarítmica

**Teorema.** Hay constantes $c,C>0$ absolutas tales que para $\beta=1/2$ y k grande, si $r\le c\log_2 k$ en todas las consultas, incluso solapadas, entonces
$$
              \mathbb E|\mathbb E(f\mid Z)-1/2|\le C\epsilon\,\mathbb E D .       \tag{4}
$$
La diferencia con (3) es que tampoco hay recargo cuando el número de consultas es pequeño. Usaremos las aproximaciones de [bloques §3](bloques.md), con $L=\lfloor\sqrt k\rfloor$, $\eta>0$ como allí y $c=\min(1/8,\eta/3)$. Escribimos $\delta=L^{-\eta}$.

En cada consulta se sortean **sólo** los bits nuevos. Precisamente, tomar para s un entero de r bits, con ceros en las posiciones de la franja consultadas antes y bits independientes uniformes en las restantes. A lo largo de un camino fijo, la posición j de la palabra que se consulta por primera vez recibe así una única moneda. Para traslaciones exactas del §2, el argumento de caracteres del §3 sigue siendo válido, usando la primera consulta que cubre $m-1$, pues cambiar sólo su moneda da signo opuesto. Incluso se puede multiplicar el coste $2\epsilon$ de un nodo en (2) por $1-2^{-u}$ donde u cuenta bits nuevos.

### Corte previo

Sea $T=\lfloor k^\gamma\rfloor$ para $0<\gamma<\min(1/4,\eta/4)$. Detener el árbol tras T consultas. Elegir un entero J entre $k/3$ y $2k/3$. Detener también antes de toda consulta que toque $[J-L,J+L)$. Se puede fijar J de modo que la probabilidad de esta segunda parada sea $O(L\mathbb E D/k)$. En efecto, para cada x y cada franja del camino original hay $O(L)$ valores que la hacen tocar la banda prohibida. Promediar en J y en x. La primera parada anticipada tiene probabilidad a lo sumo $\mathbb E D/T$. En las hojas detenidas antes de tiempo, la pérdida en la desviación media al pasar del árbol original al truncado es a lo sumo su probabilidad total, porque $0\le f\le1$.

### La ley auxiliar en un nodo

Seguir el acoplamiento del §3 con las monedas indicadas. Bajo la banda usar el representante exacto del §2. Como $2^r\le k^{1/8}$, su módulo absoluto no supera $2^{J-L/2}$. Sobre la banda usar $h(s)$ de bloques §3, de modo que
$$
                       |h(s)-s2^i|\le\delta 2^i.
$$
Para s cero usar siempre cero. Afirmamos que a cualquier nodo de profundidad $d\le T$ de probabilidad positiva, la ley condicional de $x'$ dista de la uniforme en variación total a lo sumo
$$
                  O(d 2^{-L/2}+d\delta).                         \tag{5}
$$

Fijar la rama hasta ese nodo. Las traslaciones de sus d consultas se pueden **reordenar para calcular esta ley**. Aplicar primero las inferiores y sustituir su suma por la suma módulo $2^J$ sólo en los J bits bajos, sin tocar la parte alta. El error de acoplamiento es $O(d2^{-L/2})$. Para $d\ge1$ el desbordamiento requiere que el residuo bajo inicial esté a distancia a lo sumo $d2^{J-L/2}$ de algún extremo, y los L bits inmediatamente bajo J quedan libres e independientes. Para $d=0$ no hay error. Los J bits bajos resultantes son uniformes por el argumento de caracteres, ahora en ese grupo menor, e independientes de todos los altos y de las monedas superiores.

Para las traslaciones superiores comparar la suma con la de los desplazamientos **ideales** $s2^i$. Hacer los reemplazos por orden creciente de i, desempatando arbitrariamente. Justo antes de reponer el desplazamiento ideal en la franja i, los términos inferiores y los ideales ya repuestos tienen la siguiente propiedad al sumarlos con la palabra inicial de la parte alta. La ley es una mezcla de uniformes en intervalos cíclicos de longitud $2^i$, independiente de las traslaciones aún por reemplazar.

En efecto, cada posición entre J y $i-1$ o bien está libre en x o bien se consultó primero en una franja de inicio estrictamente menor que i y por ello tiene ya su moneda ideal. En el segundo caso, el valor original fijo aporta una constante. Esas monedas y los bits libres, más los J bits bajos uniformes, componen un entero uniforme de i bits. Las restantes monedas de traslaciones ideales ya repuestas y los bits libres más altos son independientes de ese entero. Así los acarreos sólo trasladan el intervalo. Se puede condicionar en todos los desplazamientos aún sin reponer, incluido el actual. Mover un intervalo uniforme de longitud $2^i$ en a lo sumo $\delta 2^i$ cambia su ley en variación total a lo sumo $\delta$. Tras los reemplazos, el mismo razonamiento con $i=k$ da uniformidad exacta. Esto prueba (5).

### Coste

La estimación (5) permite cobrar a cada nodo interno a lo sumo $2\epsilon+O(T(\delta+2^{-L/2}))$, pues para un desplazamiento fijo el indicador de cambio de f toma valores en $[0,1]$. La ley al llegar a cada hoja de profundidad d introduce además un error $O(d(\delta+2^{-L/2}))$ en la media condicional de f sobre la palabra final. Sumando como en §3 y añadiendo las pérdidas del corte se obtiene
$$
 \mathbb E|\mathbb E(f\mid Z)-\beta|
 \le \big(2\epsilon+O(T(\delta+2^{-L/2})+T^{-1}+L/k)\big)\mathbb E D .
$$
La parte del error es una potencia negativa de k. Para media $1/2$, [la cota previa de Davis o la de Javi Lopez](frontera.md) da $\epsilon\ge k^{-o(1)}$, lo que prueba (4). El obstáculo final sigue siendo la dependencia de muchas posiciones.

## 6. Verificación y fuentes

En [P1146Coupling](../../lean/Erdos/P1146Coupling.lean) se demuestra la uniformidad sin Fourier. Para cada posición j se supone una permutación del espacio muestral que cambia el valor de la palabra auxiliar en $2^j$ módulo $2^{j+1}$. En la aplicación basta permutar cambiando el bit libre o la moneda de la primera consulta correspondiente. Las variables de resultado se representan por enteros sin reducir. El teorema uniform prueba que cada residuo tiene exactamente el número correcto de preimágenes. El lema translated controla el cambio de esperanza sin normalizar para un intervalo trasladado un número entero no negativo de pasos, lo que incluye intervalos cíclicos por periodicidad, e intercambiar los extremos da el otro signo. El armado del árbol, los representantes aritméticos, la descomposición en mezclas y el paso asintótico se mantienen en papel.

Ejecutar `python3 experiments/1146/coupling.py` desde la raíz. La [prueba finita](../../experiments/1146/coupling.py) calcula la ley completa en cada camino examinado. En tamaños hasta cuatro agota ternas de consultas disponibles, elecciones de palabra y cortes. Después muestrea caminos con semilla fija hasta once bits. En cada reemplazo comprueba la desigualdad entera para la variación total, incluso en franjas mucho más largas que las del teorema y sin exigir un hueco. Controla directamente los desbordamientos en vez de sustituir su cuenta por la cota asintótica. En la [salida](../../experiments/1146/coupling.txt) se dan k, número de pruebas, máxima variación total multiplicada por $2^k$ y $2^k$. La variación puede ser grande en estos ejemplos. Se verifican identidades y cotas intermedias.

La [revisión de los apartados 1 a 5](../review-1146-acoplamiento.md) propuso sortear sólo las monedas nuevas. Las consultas del 30 de diciembre por OSSS, block queries, decision trees, adaptive revealment, overlapping subsets, 3-smooth y essential component identifican el trabajo de O'Donnell, Saks, Schramm y Servedio y la versión de Lee citada en §1 como antecedentes del control por consultas. No se reclama novedad del caso de bits sueltos ni del principio de remuestreo.
