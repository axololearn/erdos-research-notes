# Certificados de corte por cocientes de masas

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Usamos la normalización $p=2\sum_{ij\in E}w_iw_j$, con pesos no negativos de suma uno y cada arista contada una vez.

## 1. Alcance

Para toda plantilla simple sin triángulos de orden a lo sumo **17** y toda elección de masas existe un corte que deja aristas de peso total a lo sumo $1/25$. Esto cubre cualquier grafo que tenga un homomorfismo a tal plantilla, con orden de partida arbitrario. Es una deducción del censo de §3 y del [teorema 2 de Balogh, Clemen y Lidický](https://arxiv.org/pdf/2103.14179#page=2) para la zona densa, tomado como resultado externo. El censo usa la biblioteca nauty.

El resultado propio del censo, sin la referencia a Balogh y colaboradores, es el siguiente. En toda plantilla **maximal** sin triángulos del rango y con cualesquiera masas no negativas hay un corte de coste a lo sumo
$$
                 \frac{800}{3197}\sum_{ij\in E}w_iw_j.                \tag{1}
$$
Esta formulación tampoco exige que las masas sumen uno.

Para pasar a la primera afirmación, completar primero la plantilla a maximal sin triángulos sin introducir vértices. Calcular p en la plantilla **completada**. Si $p\le3197/10000$, usar (1). Para $p>3197/10000$, aproximar por masas racionales que conserven la desigualdad estricta. Ampliar cada vértice con un número de copias proporcional a su masa en órdenes arbitrariamente grandes. Se obtiene la hipótesis de densidad del teorema 2. Desde un corte de la ampliación elegir al azar una copia por clase positiva, independientemente. Por esperanza el coste mínimo en la plantilla de masa racional es a lo sumo $1/25$. El paso al límite es válido porque hay un número finito de cortes. Finalmente se desechan las aristas añadidas.

Para un homomorfismo agregar las masas de cada fibra y dar después el mismo lado a toda la fibra. Las aristas cobradas en la plantilla dominan el coste de las presentes. En particular la clase de grafos cubiertos contiene ampliaciones no uniformes de orden arbitrario. En (1) se permite fundir vértices con la misma vecindad abierta. Son independientes y al fundirlos se conservan exactamente los dos costes, el total y el monocromático del corte levantado. La plantilla reducida sigue maximal porque para dos no vecinos se mantiene un vecino común, representado incluso si se han fundido dos copias suyas. Las plantillas de orden uno o dos son inmediatas.

## 2. Árbol del certificado

Indexar filas por aristas e. Cada columna ordinaria es un corte y lleva un uno en las aristas que éste deja sin cortar y cero en las demás. En un nodo interior se fijan dos vértices distintos i, j y enteros u, v entre 1 y 12. Se distinguen los dos casos
$$
 v w_i\ge u w_j,\qquad u w_j\ge v w_i .
$$
Cubren todas las posibilidades, sin divisiones por pesos que pudieran ser nulos. En el primer hijo, para cada vecino común x, se añade una columna con v en ix, $-u$ en jx y ceros en las restantes filas. Al multiplicar por los pesos de aristas y sumar da $(vw_i-uw_j)w_x\ge0$. En el segundo hijo se intercambian simultáneamente i con j y v con u. Las columnas auxiliares se heredan sólo en el subárbol correspondiente.

En cada hoja se da una combinación entera no negativa de las columnas disponibles. Denotar por W la suma de los coeficientes de cortes ordinarios y por $a_e$ la entrada e de la combinación completa. Exigir
$$
 W>0,\qquad 3197\max_e a_e\le800W.
$$
La media con coeficientes normalizados por W de los costes de los cortes es a lo sumo $\sum_e a_e w_e/W$, donde $w_{ij}=w_iw_j$. Se deduce (1). La diferencia frente a una cubierta de cortes ordinaria es que la mezcla depende de las comparaciones entre masas. En particular las columnas con signo se justifican para productos de pesos de vértice, sin pretensión de servir para pesos arbitrarios de arista.

## 3. Reproducción

Se aplica el censo [cores.cpp](../../experiments/128/cores.cpp) con la justificación de [volumen](../128/volumen.md). En él se conservan los gemelos para generar el orden siguiente y sólo se omiten al emitir las filas. Para nauty 2.8.9 y los objetos de 32 bits indicados allí, desde la raíz del proyecto ejecutar

```sh
D=work/23
A=work/nauty2_8_9
mkdir -p "$D"
clang++ -std=c++20 -O3 -I"$A" experiments/128/cores.cpp "$A"/{nautyW1,nautilW1,naugraphW1,schreier,naurng}.o -o "$D/cores"
clang++ -std=c++20 -O3 -march=native experiments/23/ratios.cpp -o "$D/ratios"
"$D/cores" 17 | "$D/ratios"
```

En [ratios.cpp](../../experiments/23/ratios.cpp), prepare enumera las aristas y obtiene las máscaras de cada corte al invertir un vértice de una máscara anterior, con un vértice fijo para evitar la duplicación. La máscara con todos al mismo lado se omite, lo cual sólo reduce la oferta. solve y la elección de las razones en step son búsquedas heurísticas en punto flotante. El éxito sólo se declara mediante certify y la conjunción de los dos hijos en cada bifurcación. Se redondea a enteros no negativos, se comprueban las entradas con signos y el máximo. Cada peso usado es a lo sumo $10^{11}$, hay a lo sumo 63 sumandos de módulo a lo sumo $12\cdot10^{11}$ y el factor final es 3197, dentro de los enteros de 64 bits con signo. Se exige que todas las filas de entrada tengan a lo sumo 63 aristas y que no se desactiven las aserciones. La elección de pivotes puede cambiar entre plataformas. Un fallo de búsqueda no certificaría nada. No es necesario confiar en la optimalidad de la búsqueda ni en una tolerancia numérica.

Con límite 17 se leyeron 25 380 filas incluida la arista y se certificaron todas. Una sola de ellas necesitó bifurcación, la plantilla J de [cuarto](cuarto.md).

## 4. Extensión a dieciocho vértices

El objetivo $1/25$ se deduce también para todas las plantillas sin triángulos de orden **18**, añadiendo como referencia externa el [teorema de los tres colores de Davis y Codex](https://itsdavis.com/solved-conjectures/results/erdos-23-vega/three-colours/). Se usa exclusivamente en la última fila excepcional. No se afirma (1) para esa fila.

Repetí con argumento 18 de cores en vez de 17. El programa ratios devuelve estado no nulo por una sola fila sin certificado. El detalle de las filas de orden 18 es de 232 453 certificadas, de las cuales 616 por bifurcación. De las 257 834 acumuladas una sola quedó sin certificar. El máximo en casos certificados fue de 46 773 nodos y de profundidad 47 en la búsqueda final de cada caso. En esta ejecución, la fila 153 264, numerada desde uno, era la única marcada failed. La fila completa es
```
18 159744 9476 18946 18704 9736 83008 43040 253952 229386 229396 135218 135244 101377 211 173 5056 5024 3969
```
Una partición en conjuntos independientes, con índices desde cero, es
$$
 \{0,5,7,8,9,11\},\quad \{1,4,6,12,14,17\},\quad \{2,3,10,13,15,16\}.
$$
Basta comprobar en cada máscara que no está encendido ningún bit de la misma clase. Por tanto la cota de tres colores se aplica para toda ponderación. La afirmación sobre homomorfismos sigue con el mismo levantamiento. El uso del teorema externo es independiente de que la búsqueda con razones quede sin resolver para esta fila. Un fallo de búsqueda tampoco implica que (1) sea falsa.

La comprobación de la última fila se puede repetir con [last.py](../../experiments/23/last.py). Guardar la salida de cores 18 en all18.dat, la salida ordinaria de ratios para esa entrada en ureport y el canal de diagnósticos en uerr. Verificar primero que el ejecutable no se interrumpió y que los únicos avisos son retry o failed. Ejecutar sin desactivar las aserciones
```sh
python3 experiments/23/last.py all18.dat ureport uerr
```
El guion compara las filas sin certificado con la plantilla indicada arriba y comprueba su coloración. No comprueba por sí solo la generación de las filas ni sustituye las verificaciones enteras de ratios.
