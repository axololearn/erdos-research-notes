# Siete sumandos independientes en 128 reales

30 de diciembre UTC. Candidata finita. [Antecedentes y enlaces](frontera.md). Por disociación entendemos ausencia de combinación ternaria nula no trivial. En la versión afín sólo se prohíben las de suma de coeficientes cero. Usamos del wiki los teoremas afines de ocho y catorce puntos, la clasificación de siete sin cinco afines y de [He](https://worldresearchstate.com/research/papers/WRS-P002239/v/1/paper.pdf) que 32 enteros positivos dan seis disociados. Adoptamos de He la orientación de signos y el uso de intersecciones. Aquí las intersecciones y el caso extremo son distintos.

**Proposición.** Todo conjunto de 128 números reales distintos contiene siete disociados.

Basta excluir 64 enteros positivos distintos sin siete disociados. En efecto hay al menos 64 valores absolutos positivos y podemos mapearlos a positivos enteros distintos conservando todas las relaciones ternarias nulas por aproximación racional de las coordenadas en una base sobre los racionales y limpiando denominadores. Dividir por la potencia de dos común. Hay algún impar, y a los pares disociados se les puede añadir un impar. Así hay a lo sumo 31 pares y al menos 33 impares. Probaremos que esto es imposible.

## 1. Entradas finitas

Si D es un conjunto de d números distintos, sea M(D) la intersección, sobre sus quíntuplas F afínmente disociadas, de los conjuntos de valores de formas ternarias de suma de coeficientes tres en F. Son sumas de tres, o suma de cuatro menos el quinto. Usaremos
$$
 d=8,9,10,11\quad\Longrightarrow\quad |M(D)|\le 9,5,1,0
$$
respectivamente, y que trece puntos sin seis afínmente disociados forman progresión aritmética. En §§4–5 se detallan los cálculos finitos.

## 2. Dos colores y la siguiente cifra

Orientar individualmente los signos de los impares para que sean 1 o 3 módulo ocho. No cambia la disociación ni hay coincidencias. Sea X la clase más numerosa e Y la otra, con tamaños x e y. El residuo de Y ya es el triple del de X módulo ocho en ambos casos. Tenemos $x\ge17$. Cada conjunto de siete en X debe tener una relación equilibrada por el módulo ocho. Partir X por la primera cifra binaria no constante, en D de residuo r y B de residuo r+q módulo 2q, con q potencia de dos al menos ocho, $d=|D|\ge e=|B|\ge1$. Seis afínmente disociados en una parte, más uno en la otra, darían siete afínmente disociados por esa cifra. Por tanto
$$
                13\ge d\ge9,\qquad e\ge4,\qquad x\le26,\quad y\ge7 .
$$

Para cada F como en §1 dentro de D y cada v en B, los seis de $F\cup\{v\}$ son disociados por la reducción módulo ocho y la primera cifra. Cada $z\in Y$ debe ser combinación ternaria de ellos. La suma de coeficientes es 3 o −5 por el módulo ocho. Se obtiene esta tabla exhaustiva en residuos módulo 2q, escribiendo $S=\sum F$ y $P_j(F)$ para las formas de suma de coeficientes j en F.

|Residuo|Necesidad|
|---|---|
|$3r$|$z\in P_3(F)$|
|$3r+q$|$z-v\in P_2(F)$ o $z+v\in P_4(F)$|
|$-5r$|$z=-S$|
|$-5r+q$|$z+v\in -P_4(F)$|

Cuando q=8 coinciden primera y cuarta fila, y segunda y tercera. En esos casos hay disyunción. Para la última fila se requiere $z+B\subseteq F-S$ si no hay alternativa para esa F.

**Caso d=13.** Por §1 escribir $D=c+h[0,12]$ con h positivo y los índices enteros. Para F dada por índices I escribimos $P_j(I)$ en esos índices. Fijar v en B. En las filas primera y cuarta, poniendo $X_0=(z-3c)/h$, $T_0=(-z-v-4c)/h$, se exigiría para cada I
$$
 X_0\in P_3(I)\quad\text{o}\quad T_0\in P_4(I).
$$
El [cálculo directo](../../experiments/963/progression.py) lo excluye. En las filas segunda y tercera poner $s=(z-v-2c)/h$, $t=(z+v-4c)/h$. Se requiere $s\in P_2(I)$ o $t\in P_4(I)$ salvo para I con una suma fija $(-z-5c)/h$. El mismo cálculo deja $s\in\{9,11,12,13,15\}$. Sólo cinco posibles z para v fijo, imposible.

## 3. Cierre para d a lo sumo doce

Tenemos $e\ge5$. Para $e\ge6$ la cuarta fila no sirve por cardinalidad para toda B. Para $e=5$ necesariamente d=12, y si no se cumple la primera fila para una F, la cuarta exigiría $F=z+B+S$. Sumando se determina S, luego hay a lo sumo una tal F. Eliminar un punto de esa F deja once puntos y M vacía. Por tanto, en todos los casos los z de primera fila están en M(D), y si la cuarta fila es distinta no hay z de esa fila.

Las sumas S de las F no son todas iguales. En efecto partir D de nuevo por la primera cifra variable. Cada parte tiene a lo sumo siete por el teorema afín de ocho y el argumento de añadir un punto. Así hay una de tamaño al menos cinco y otra de tamaño al menos dos. Cuatro afínmente disociados en la primera (en cinco ordenados basta evitar la igualdad de extremos con los dos interiores) y dos elecciones de acompañante en la otra dan sumas distintas. Por tanto si la tercera fila es separada tampoco aporta valores.

Si $e\ge8$, intercambiar D y B da a lo sumo $|M(B)|$ puntos de segunda fila. En efecto $3(r+q)\equiv 3r+q$. Si $b(i)$ es la cota de §1 prolongada por cero, tenemos $d+b(d)\le14$ para $9\le d\le12$ y $e+b(e)\le17$. Total a lo sumo 31, absurdo.

Queda $5\le e\le7$ y $10\le d\le12$. Sea W la parte de Y de segunda fila. Por lo anterior
$$
               |W|\ge33-d-e-b(d)\ge14 .
$$
Si $q>8$, X es constante módulo 16 y W tiene residuo 3r módulo 16. Cada punto de X es combinación ternaria de unos seis afínmente disociados fijos en W, que son disociados. Sólo sirve la suma de coeficientes −5 pues $-5\cdot 3r\equiv r$. Deja a lo sumo seis puntos de X, absurdo. Si $q=8$, W tiene residuo $3r+8$ y el mismo argumento se aplica a B pues $-5(3r+8)\equiv r+8$. En particular $e\le6$, luego $|W|\ge15$.

Partimos W por su primera cifra variable. Cada parte tiene a lo sumo trece, por la extracción afín de seis y añadir uno. Usar cinco afínmente disociados G en la mayor, de tamaño al menos ocho, y acompañarlos de dos maneras distintas por puntos u y v de la menor. Si $T=\sum G$, cada punto de B distinto de $-T$ debe pertenecer a
$$
                 (G-u-T)\cap (G-v-T).
$$
Hay a lo sumo dos, pues tres diferencias dirigidas iguales en G darían dos parejas disjuntas con la misma diferencia (sobre la recta las aristas del mismo paso positivo forman caminos). Se deduce $e\le3$, contradicción.

## 4. Cómo se certifican las secciones

En ambos programas C++ se usa un cono inicial apuntado descrito por desigualdades lineales homogéneas y sus rayos extremos. Se corta por ecuaciones sucesivas. Para cada rayo se guarda el conjunto de desigualdades iniciales estrictas, con bits adicionales para las brechas consecutivas cuya positividad exigimos. Estos últimos también proceden de desigualdades del cono inicial, incluso si son redundantes. Hay solución estricta en el cono si y sólo si la unión de los soportes cubre todos esos bits, por suma de los rayos.

Una ecuación que se anula en todos los rayos ya vale. Si tiene ambos signos admite una solución estricta, de otro modo sólo en el subcono de los rayos nulos. Al seccionar se conservan éstos y se añaden los cruces con las caras bidimensionales de signos opuestos. Dos rayos forman una de esas caras precisamente cuando ningún tercero tiene soporte contenido en la unión de sus soportes. En efecto la cara mínima la definen las igualdades comunes en las desigualdades originales, y cada corte añade sólo ecuaciones. Todo rayo extremo nuevo debe estar en una cara anterior de dimensión dos porque una ecuación baja la dimensión a lo sumo en uno en el interior relativo. Se usan enteros, controlando los productos en 64 bits y simplificando por máximo común divisor con aserciones activas. La búsqueda toma alguna cláusula aún no cumplida, preferentemente con pocas alternativas, y recorre todas sus ecuaciones admisibles. Un corte siempre baja la dimensión.

**Trece puntos.** Basta el caso entero, único usado. Tras separar por la primera cifra variable quedan siete y seis, ambos sin cinco afines. Por el [teorema de los siete puntos](https://erdosproblems.ai/wiki/research/erdos_963/proof_sketch) y tras centrar, los siete son $0,\pm a,\pm b,\pm(a+b)$ con $0<a<b$ (de las tres magnitudes la mayor es suma de las otras). [shape.cpp](../../experiments/963/shape.cpp) toma los seis restantes en orden con corte de signo en 0,1,2,3 por reflexión y los dos parámetros ordenados. Los rayos iniciales son prefijos negativos unitarios, sufijos positivos unitarios y los dos rayos de los parámetros. Impone las colisiones de dos parejas en cada cinco de los seis. Para tres de cada color deben coincidir diferencias o sumas de una pareja de cada color, pues una relación de soporte seis viola la cifra de la partición y una de soporte cuatro debe usar dos de cada color. Se añaden también las relaciones equilibradas necesarias en cada reparto 4+2. Al terminar, [shape_check.py](../../experiments/963/shape_check.py) descarta los conos con dos coordenadas idénticas como funciones de los rayos. Los demás son rayos únicos de puntos consecutivos. Se visitaron 860, 1284, 2285 y 2597 nodos, quedando 62 hojas con repeticiones entre ramas.

## 5. Intersecciones

En [intersection.cpp](../../experiments/963/intersection.cpp) trasladar todos los puntos restando un tercio de un valor común para poder suponer que cero pertenece a M. Los rayos iniciales son de nuevo prefijos y sufijos. Para cada cinco índices se exige una colisión entre parejas o una de las quince formas igual a cero. Cuando cada cláusula se cumple idénticamente en el cono, el procedimiento verify selecciona la primera quíntupla sin colisión idéntica. Existe por el resultado afín de ocho aplicado a un punto genérico. Se exploran por separado todas las subsecciones donde esa quíntupla degenera por colisión. En el resto sólo interesan sus formas, agrupadas por identidad en todo el cono.

Para una forma aún posible se busca una quíntupla en que ni una colisión ni una representación de ese valor sean idénticas en el cono. Si se encuentra, se recurre con cada una de esas igualdades. Fuera de tales secciones se puede descontar la forma. Sobrecontar por coincidencias especiales entre formas es inocuo. Cuando quedan a lo sumo tantas formas como la cota, se termina esa rama. La salida da corte de signo, nodos de la primera fase y si se halló alguna hoja que supere la cota. En las cuatro pruebas finales no la hay.

Para la [comprobación en la progresión](../../experiments/963/progression.py), hay 408 quíntuplas admisibles. Probar como primer parámetro los de la unión de las primeras formas y uno simbólico exterior basta. Para éste se comprueba la intersección vacía de todas las segundas formas. En la comprobación de s puede borrarse cada suma de índices de 0 a 50, o ninguna tomando cero, que no se alcanza.

Ejecutar desde experiments/963 conservando las aserciones.

```sh
c++ -O3 -std=c++20 shape.cpp -o ./shape963
./shape963 | python3 shape_check.py
python3 progression.py
for pair in 8:9 9:5 10:1 11:0; do
  c++ -O3 -std=c++20 -DSIZE_N=${pair%:*} intersection.cpp -o ./inter963
  ./inter963 ${pair#*:}
done
```

El paso de siete en 128 da el piso hasta 255. El argumento no se ha extendido a ocho en 256.
