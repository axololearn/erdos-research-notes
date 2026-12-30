# Los umbrales de intercambio de todas las mitades óptimas

30 de diciembre de 2026 UTC. [Antecedentes](frontera-dual.md). En una plantilla finita sin triángulos G de matriz de adyacencia A, fijar pesos no negativos w de suma uno. Poner
$$
 \beta(w)=\min_{0\le h\le w,\ \sum_i h_i=1/2} Q(h),
 \qquad Q(h)=h^\mathsf{T}Ah/2 .
$$
Llamar básicas a las selecciones factibles con a lo sumo una coordenada estrictamente entre sus extremos. Basta minimizar sobre ellas, por la concavidad al transferir entre dos coordenadas. La función $\beta$ es continua. Si w se cambia por v, recortar cada coordenada de una mitad a su nueva capacidad y rellenar el déficit con la holgura disponible cambia la mitad en norma uno a lo sumo $2\|v-w\|_1$. El coste varía a lo sumo en esa misma cantidad. Aplicar en ambos sentidos. Hay máximos y en caso de empate se puede maximizar $\sum w_i^2$.

Restringir a los vértices de peso positivo en uno de estos máximos. En adelante se trabaja sólo en ellos. Poner $B=\beta(w)>0$. Llamar **activas** a todas las mitades básicas de coste B. Los argumentos de §1 sólo requieren máximo local en el soporte.

## 1. Una distribución común sobre las activas

Para cada activa h definir $g=Ah$ y
$$
 a_h=\max_{i:h_i>0}g_i,\qquad b_h=\min_{i:h_i<w_i}g_i .
$$
Mover masa de una coordenada usada a otra con capacidad libre da $4B\le a_h\le b_h$. En efecto $4B$ es la media de los grados g bajo la ley $2h$. Si la coordenada j es parcial, ambos extremos coinciden con $g_j$. Si $a_h=b_h$, su valor es estrictamente mayor que $4B$. De lo contrario todos los usados tendrían grado $4B$ y una coordenada j con capacidad libre y grado $4B>0$ tendría un vecino i usado. Pasar masa s de i a j reduciría el coste en $s^2$.

Para cada activa elegir **arbitrariamente** $\lambda_h$ en el interior relativo de $[a_h,b_h]$. Poner
$$
              L_i(h)=(\lambda_h-g_i)_+,\qquad t_h=\lambda_h/2-2B>0.
$$
Sólo las coordenadas llenas pueden tener carga positiva y $\sum_i w_iL_i(h)=t_h$. Existe una ley sobre las activas tal que
$$
                 \mathbb E L_i=\mathbb E t_h\quad\text{para todo i}.       \tag{1}
$$
La ley puede depender de la elección completa de los umbrales.

Para verlo, si falla, por separación convexa en el subespacio de suma cero hay un vector v de suma cero con $\langle L(h),v\rangle<0$ en cada activa. Pasar a $w+s v$ con s positivo decreciente a cero y elegir minimizadores básicos. Hay una subsucesión con las mismas posiciones llenas, vacías y el mismo pivote si lo hay. Por continuidad y por la descripción de los vértices, las mitades son de la forma $h+s z$ con h activa y $\sum z_i=0$. En coordenadas llenas de h se tiene $z_i\le v_i$, y en las vacías $z_i\ge0$. Por tanto
$$
       \langle g,z\rangle=\sum_i(g_i-\lambda_h)z_i
                        \ge-\langle L(h),v\rangle>0,
$$
contradicción. La separación se aplica a las proyecciones de las filas L. La constante resultante se identifica promediando con w.

En particular cada vértice está lleno en alguna activa. Además el vector $y=2\mathbb Eh$ es otra ley estrictamente positiva, y
$$
             (Ay)_i\ge\mathbb E\lambda_h+4B>8B                       \tag{2}
$$
por $g_i\ge\lambda_h-L_i(h)$. Si el primer término de la cota supera un tercio, en el sentido de que $\mathbb E\lambda_h+4B>1/3$, la plantilla admite una ampliación de grado mínimo superior a un tercio por aproximación racional de y. Completándola a maximal sin triángulos y usando la clasificación de Brandt y Thomassé citada en [Bispo y colaboradores](https://arxiv.org/pdf/2612.17292), la plantilla se envía a Andrásfai o Vega. Para trasladar el corte a w se necesitan los resultados **homomorfos para todo peso**, incluidos los de Vega identificados en [frontera](frontera.md). No basta aplicar un resultado de grado mínimo alto sólo a la ampliación construida con y. Por consiguiente, en un contraejemplo se puede exigir que alguna activa cumpla $b_h+4B\le1/3$, tomando simultáneamente los umbrales tan próximos como se quiera a sus extremos superiores.

## 2. Una fila extra sólo en caso de empate

Tomar como matriz R las filas L de todas las activas y, por cada activa con $a_h=b_h$, una fila adicional indicadora de sus posiciones llenas. Si hay k activas y j de esas tienen empate, hay $k+j$ filas. La fila constante uno está en su espacio lineal por (1).

Sea F el grafo de aristas cuyos dos extremos están llenos en alguna misma activa. Si $v\ne0$ y $Rv=0$, hay una arista de F con $v_i v_j<0$. En efecto la suma de v es cero. Si fallase la conclusión, cambiar las capacidades en la dirección v o en su opuesta eligiendo el signo con $\sum(w_i+s v_i)^2>\sum w_i^2$ para s positivo suficientemente pequeño. Por la elección de w se reduce estrictamente el mínimo. Tomar la misma subsucesión de minimizadores que en §1. La derivada $\langle g,z\rangle$ debe ser cero por la desigualdad de §1.

* Con $a_h<b_h$, la mitad es integral y ambos lados del umbral son estrictos. La igualdad de la derivada fuerza $z_i=v_i$ en las llenas y cero en las vacías.
* En el caso de empate, la suma de v en las llenas se anula. Si existe un pivote parcial en h, seguirá siendo el único de la sucesión y su cambio será cero. Si h es integral, las capacidades nuevas de sus posiciones llenas suman exactamente medio. Cualquier discrepancia en la selección exigiría tanto retirar de una posición llena como añadir en una vacía, con al menos dos coordenadas parciales por cercanía a h y positividad de los pesos. Es imposible.

En todos los casos z se obtiene restringiendo v a las llenas. El coste cuadrático $Q(z)$ es entonces no negativo, contradicción.

## 3. Consecuencias de rango

Las columnas correspondientes a cualquier independiente de F son linealmente independientes por §2. No existe una combinación nula no trivial en que falten aristas de F entre los índices positivos y los negativos. Estas condiciones se mantienen al añadir aristas a F o eliminar columnas.

**Si $B>1/50$, el rango de R es al menos cinco.** En particular $k+j\ge5$, luego hacen falta tres activas o más, y al menos cinco si todos los intervalos de umbral tienen longitud positiva.

En efecto, si el rango es a lo sumo cuatro, completar G a maximal sin triángulos y tomar un representante por clase de gemelos de vecindad abierta idéntica, obteniendo H. Este grafo sigue siendo maximal sin triángulos. Su número de independencia es a lo sumo cuatro, luego tiene a lo sumo trece vértices por $R(3,5)=14$. El caso de un punto es inmediato. Si H se envía por homomorfismo a Clebsch, [Reznikov](https://hexagonmath.org/pdf/2612.03191v1) da el corte requerido para todos los pesos, contradicción. En las restantes posibilidades se usa la [obstrucción de borde del 23, §3](../23/siete.md). Si hay un independiente S de cuatro puntos, las cuatro columnas son una base aun al restringirnos a H. La frontera de S no puede ser un borde módulo dos en el complejo de subconjuntos de H con algún no vecino común externo. La demostración sólo necesita la exclusión de combinaciones nulas con signos separados, ya obtenida en §2.

[El programa](../../experiments/128/rango.py) verifica en el censo de [volumen §4](volumen.md) que cada uno de los doce posibles H cae en una de las dos exclusiones. Desde la raíz, con cores compilado como allí, ejecutar

~~~sh
work/128/cores 13 | python3 experiments/128/rango.py 4 13
~~~

Se reciben los maximales sin gemelos. La rutina sets enumera independientes, el test obstruct conserva los independientes de tamaño cuatro y forma todos los tetraedros del complejo como subconjuntos del complemento de una vecindad cerrada. Cada triángulo de vértices recibe un bit. Se eliminan los bordes de tetraedros por su mayor bit, probando después cada frontera de S contra esa base. Siete grafos encuentran un borde. Los otros cinco se envían a los vectores pares del cubo de dimensión cinco, uniendo pares a distancia cuatro. Se prueba fijando el primer punto en cero, permitido por traslación. La última cuenta del programa, de grafos no excluidos, es vacía.

Como control del límite de esta prueba, el mismo proceso con parámetros 5 y 17 y salida de cores hasta 17, usando $R(3,6)=18$, deja 54 plantillas. Es una reducción condicional por rango. No se concluye que alguna de esas 54 admita una matriz de rango cinco ni que falle el objetivo en ella.
