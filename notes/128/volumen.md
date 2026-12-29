# Control simultáneo de los dos costes

29 de diciembre de 2026 UTC. Para un grafo simple H con pesos no negativos $w_e$ en sus aristas, definir
$$
 f_w(x)=\sum_{ij\in E(H)} w_{ij}x_i x_j,\qquad
 L_w(H)=\min_{x\in[0,1]^{V(H)}}\max\{f_w(x),f_w(1-x)\}.
$$
Con pesos unitarios escribir L. No se exige igualdad de cardinales. La parte mayor basta para el 128.

## 1. Reducción al volumen

Si $m=\sum_e w_e$ y $d_i$ es el grado ponderado, la diferencia de costes es $\sum_i d_i x_i-m$. Si es positiva, reducir todas las $x_i$ proporcionalmente hasta anularla. El coste mayor no aumenta. Si es negativa, operar con $1-x$. La compacidad da un óptimo con igualdad, incluso si $m=0$. En éste podemos redondear arbitrariamente las coordenadas de grado cero. Para dos coordenadas fraccionarias de grado positivo variar $(x_i,x_j)$ en dirección $(d_j,-d_i)$ hasta uno de los dos extremos permitidos. Se mantiene la igualdad y el coeficiente cuadrático del coste es $-w_{ij}d_id_j\le0$, tomando peso cero en las no aristas. Se elige un extremo que no aumente el coste y disminuye el número de coordenadas fraccionarias. Por tanto basta compartir un solo vértice.

Si $m>0$, basta enumerar S elegido íntegramente, y un pivote $i\notin S$ con $0\le g=m-\sum_{j\in S}d_j\le d_i$, $d_i>0$. En el caso integral existe tal pivote de proporción cero porque los grados fuera de S suman m. El coste común es
$$
 f_w(1_S)+\frac{g}{d_i}\sum_{j\in S}w_{ij}.
$$
L es monótono al añadir aristas directamente por su definición, aun si el plano de igualdad cambia.

## 2. Valores extremos

La tabla da el número de maximales sin triángulos de orden n, el máximo de L sobre **todos** los grafos sin triángulos de ese orden y el número de maximales que lo alcanzan. Se cuentan clases de isomorfía, incluidos los grafos con gemelos. Es una prueba por censo computacional, sin formalización de la exhaustividad en Lean.

| n | Maximales | Máximo $B_n$ | Casos maximales |
|---|---|---|---|
|2|1|0|1|
|3|1|0|1|
|4|2|0|2|
|5|3|1/2|1|
|6|4|1/2|1|
|7|6|2/3|1|
|8|10|1|2|
|9|16|4/3|1|
|10|31|2|2|
|11|61|2|6|
|12|147|5/2|2|
|13|392|3|4|
|14|1274|7/2|1|
|15|5036|9/2|1|
|16|25617|14/3|1|
|17|164796|16/3|2|
|18|1337848|6|8|

## 3. Aplicación a orden arbitrario

Sea G de N vértices con un homomorfismo a H, sin triángulos de orden n entre 2 y 18. Para cada arista de H sea $w_{ij}$ el número de aristas entre sus dos fibras en G dividido por $N^2$, en orden decreciente $w_{(1)},w_{(2)},\ldots$, completando con ceros. Basta que para $B=B_n$, $b=\lfloor B\rfloor$ se tenga
$$
 \sum_{i=1}^b w_{(i)}+(B-b)w_{(b+1)}\le1/50. \tag{1}
$$
También vale con cualquier cota mejor para L del H concreto. En particular basta que todos los productos de tamaños relativos de fibras adyacentes sean $\le1/(50B)$ para $B>0$.

En efecto, trasladar a cada fibra el valor $x_i$ de un óptimo unitario. Los coeficientes $z_{ij}=x_ix_j$ están entre cero y uno y suman a lo sumo B, también para el complementario. Para $t=w_{(b+1)}$ se tiene
$$
 \sum_e w_e z_e\le tB+\sum_e(w_e-t)_+,
$$
que es exactamente el lado izquierdo de (1) como cota. Por tanto las dos partes cuestan a lo sumo $N^2/50$. En la de masa mayor disminuir coordenadas hasta masa $\lfloor N/2\rfloor$ y redondear en G por la misma concavidad de §1 con dirección $(1,-1)$ hasta que todas sean enteras. Esto da la mitad requerida sin condiciones de regularidad dentro de los pares de fibras. El control simultáneo era antes del redondeo. Incluso con aristas fuera de la plantilla, basta cargar su masa total al lado izquierdo de (1).

## 4. Comprobación del censo

[cores.cpp](../../experiments/128/cores.cpp) empieza con la única arista. En un maximal sin triángulos de orden al menos tres, quitar un vértice de grado mínimo d con vecindad S. Completar el resto a maximal sin triángulos sólo puede añadir aristas dentro de S, porque cada otra no arista sigue teniendo un vecino común. Para reconstruirlo desde ese padre P enumerar S no vacío de tamaño $d\le\delta(P)+1$, pues los grados anteriores al borrado son a lo sumo los del padre más uno. Borrar todas las aristas interiores a S, añadir el nuevo vértice con vecindad S y exigir que los grados antiguos sigan al menos d. Hace falta que S domine el exterior y que cada miembro de S alcance todos los vértices antiguos exteriores en uno o dos pasos. Esto basta, pues entre exteriores no se perdió ningún camino de longitud uno o dos y entre miembros de S se pasa por el vértice nuevo. Se identifica por forma canónica de nauty.

[volumen.cpp](../../experiments/128/volumen.cpp) ensaya primero vecindades independientes, completándolas por menor razón entre grado hacia S y grado total. Luego enumera subconjuntos de volumen a lo sumo m por orden de grados decrecientes. En cada nodo permite cualquier pivote exterior, incluso si se había omitido al formar S. Se poda si el coste interior ya alcanza el récord o si el volumen restante más el grado máximo no cubre g. En órdenes 17 y 18 basta parar al encontrar coste estrictamente menor que 5 porque existen ejemplos por encima. En órdenes menores se pide la búsqueda completa.

[ver.py](../../experiments/128/ver.py) comprueba los dos costes de cada testigo por diferencias de aristas y extrae un extremal por orden. [capas.cpp](../../experiments/128/capas.cpp) vuelve a obtener el óptimo de dichos ejemplos por un algoritmo separado. Precalcula el coste de cada subconjunto por recurrencia. Si los costes de S y su complemento son $a\le b$, al pasar el pivote i del segundo al primero el máximo se minimiza en la fracción $\min(1,(b-a)/d_i)$. El caso opuesto se obtiene invirtiendo los papeles y la orientación de la transferencia. Esta verificación adicional confirma el valor máximo de cada orden. Las multiplicidades en la última columna dependen de la búsqueda de volumen. Los dos programas dieron las mismas primeras cuatro columnas para las 32601 filas hasta orden 16.

Desde la raíz del proyecto con nauty 2.8.9 compilado para palabras de 32 bits, incluyendo los objetos W1 usados por geng, se reproduce con

~~~sh
mkdir -p work/128
D=work/128
P=experiments/128
A=work/nauty2_8_9
clang++ -std=c++20 -O3 -I"$A" "$P/cores.cpp" "$A"/{nautyW1,nautilW1,naugraphW1,schreier,naurng}.o -o "$D/cores"
clang++ -std=c++20 -O3 "$P/volumen.cpp" -o "$D/volumen"
clang++ -std=c++20 -O3 "$P/capas.cpp" -o "$D/capas"
"$D/cores" 18 todo > "$D/t18.dat"
head -n 32601 "$D/t18.dat" | "$D/volumen" > "$D/v16.dat"
"$D/volumen" 300 todo < "$D/t18.dat" > "$D/full.dat"
(cat "$D/v16.dat"; tail -n +32602 "$D/full.dat") > "$D/todo.dat"
python3 "$P/ver.py" "$D/t18.dat" "$D/todo.dat" > "$D/extremales"
"$D/capas" < "$D/extremales"
~~~

Los enteros exactos bastan para todas las comparaciones. El decimal de capas sólo se usa para mostrar el resultado. Los ficheros grandes se generan localmente.

## 5. Una familia concreta

Con índices desde 0 y el bit de orden j para el vecino j, tomar el siguiente H.

~~~
18 30 188673 123009 138273 72257 107144 181520 136484 68290 148784 74440 57624 57496 7206 6726 6246 132404 66250
~~~

[ejemplo.py](../../experiments/128/ejemplo.py) lo encuentra en la fila de índice 198176 del censo. Tiene 53 aristas, grado 4 en 0 y 6 en los demás, sin triángulos, maximal sin gemelos, independencia 6, sin 3-coloración y corte máximo 44. Se puede verificar con la línea anterior como entrada. Para el t entero al menos 11, ampliar cada vértice t veces menos el 0, que se amplía $t+1$ veces, poniendo todas las aristas permitidas. Entonces $N=18t+1$ y $300t(t+1)\le N^2$ porque $24t(t-11)+1\ge0$. La cota $B_{18}=6$ da (1). Para este H en particular capas da $14/3$ y admite un margen mayor.

La presencia de H impide homomorfismos a grafos sin triángulos de orden menor. En efecto, una identificación afectaría a dos no vecinos con vecindades distintas. Si uno tiene un vecino ausente del otro, ese vecino y el otro tienen un vecino común por maximalidad, produciendo un triángulo en la imagen. Tampoco hay homomorfismo de H a ningún grafo sin triángulos con grado mínimo ponderado estrictamente mayor que un tercio de su masa. Cada vecindad del destino tiene preimagen independiente de tamaño a lo sumo 6. Promediar sobre el vértice del destino según sus pesos daría tamaño medio estrictamente mayor que $18/3$. Esto excluye también Andrásfai y Vega de todo índice por las ampliaciones regulares de [Łuczak, Polcyn y Reiher](https://arxiv.org/abs/2002.01498).

La independencia relativa es a lo sumo $(6t+1)/N$, el grado mínimo es $4t$ y contiene el pentágono de clases $(0,1,8,6,4)$. Con $m=53t^2+4t$ se tiene $.1956<2m/N^2<.391$, así como $m>3N^2/25$. Cualquier corte cruza a lo sumo $44t^2+4t$ aristas, pues tras quitar una copia de 0 el tamaño del corte es multiafín en las fracciones elegidas de cada clase y puede maximizarse en un vértice del cubo. Por tanto $4N^2(44t^2+4t)<25m^2$. Se evitan así los criterios de densidad de van Diest, de independencia explícita próxima a .4, de colores y corte de Martini y los de imágenes pequeñas y Vega de los [antecedentes](frontera.md). El margen no efectivo de van Diest no permite decidir por su enunciado el alcance exacto. No se afirma imposibilidad de otros métodos para esta familia.

## 6. Once clases ampliables a la vez

El dictamen de [Órdenes](../review-128-censo.md) sugirió seguir el testigo concreto de capas al añadir un vértice a la clase 0. Con S de máscara 68302 y $x_{12}=5/6$ se obtienen los dos costes $(14/3)t^2$ y $(14/3)t^2+tz$ al cambiar el tamaño de 0 a $t+z\ge0$. La segunda diferencia entre $N^2$ y 50 veces el coste es $(z-7t)^2+(125/3)t^2$. Para la primera usar $N\ge17t$. Así el ejemplo de §5 admite cualquier tamaño de esa clase si sólo se pide la conclusión del 128.

Un reparto distinto permite ampliar once clases a la vez. Tomar
$$
 S=\{1,2,3,6,7,9,11,12,16\},\qquad
 F=\{0,2,3,5,7,12,13\}.
$$
Dar tamaño t a las siete clases F y tamaños arbitrarios **al menos t** a las otras once. Entonces cada parte S y su complementaria cuesta como máximo $N^2/52$ y por tanto se obtiene una mitad con esa cota. También sirve tomar tamaños cualesquiera $u_i$ de suma N cuando existe $t\ge0$ tal que
$$
 \max_{i\in F}u_i\le t,\qquad u_{11}+u_{16}\le N-16t,\qquad
 u_4+u_{10}+u_{15}\le N-15t.
$$
El primer caso satisface estas dos últimas condiciones por suma de tamaños de las demás clases.

En efecto, las aristas interiores a S son $(2,7),(2,16),(3,11),(3,12),(7,12)$ y las del complemento $(0,4),(5,13),(5,15),(10,13)$. Los costes respectivos son a lo sumo
$$
 3t^2+t(u_{11}+u_{16})\le t(N-13t),\qquad
 t^2+t(u_4+u_{10}+u_{15})\le t(N-14t).
$$
Se concluye por $N^2-52t(N-13t)=(N-26t)^2$. Aquí ni siquiera se necesita partir una clase para controlar las dos cargas. La comparación con los antecedentes de §5 se hizo sobre su subfamilia, pues algunas elecciones muy desiguales en esta ampliación sí cumplen otros criterios.

La búsqueda de la última partición se reproduce con [once.py](../../experiments/128/once.py) leyendo la única línea de §5. Se limita a partes de coste unitario a lo sumo 5 y a clases ampliables de grado interior a lo sumo uno que no comparten aristas interiores entre sí. Las once clases proceden de maximizar en esa búsqueda, sin afirmar optimalidad entre todos los métodos.
