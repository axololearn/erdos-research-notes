# Obstrucción mínima a cortar tres cuartos

29 de diciembre de 2026 UTC. [Frontera](frontera.md). Para un grafo H con aristas sea $\rho(H)$ la mayor r para la que una distribución sobre los cortes corta cada arista con probabilidad al menos r. Para un grafo sin aristas tomar uno. Es el recíproco de la cubierta fraccionaria por cortes de [Šámal](https://arxiv.org/abs/0911.2589) en el caso no vacío. Dar una distribución implica inmediatamente que se puede cortar al menos esa fracción con cualesquiera pesos no negativos de arista, incluidos pesos nulos.

## 1. Clasificación

En los grafos simples sin triángulos de orden a lo sumo diecisiete se cumple exactamente una de las siguientes alternativas.

* No contienen como subgrafo W definido abajo. Entonces $\rho(H)\ge3/4$.
* Contienen W. Entonces $\rho(H)=104/139<3/4$.

En particular el primer orden de fallo es diecisiete y hay una única obstrucción mínima por subgrafos salvo isomorfismo en esos órdenes. Es un resultado por censo computacional. No presupone el teorema de densidad de Balogh y colaboradores.

Para definir la plantilla maximal J, sus vecindades en orden del 0 al 16 se codifican por los enteros
```
98688 43012 86018 83984 45064 74816 49696 30721 26113
72000 39200 1674 1684 434 460 1107 557
```
El bit j indica la presencia del vecino j. Hay 39 aristas. En orden lexicográfico por extremo mayor y luego por extremo menor asignar pesos enteros
```
5 6 4 4 4 4 2 4 2 5 6 3 2 2 4 5 1 4 4 4 5 4 1 4 5 4 4 1 4 4 4 4 4 0 4 4 4 4 0
```
W es el subgrafo de las 37 aristas con peso positivo. Los pesos suman 139 y el mínimo sin cortar, sobre los $2^{16}$ cortes salvo inversión, es 35. Si una distribución cortase cada arista de W con probabilidad superior a $104/139$, por esperanza se obtendría un corte de coste sin cortar menor que 35. Esto prueba la cota superior para todo grafo que contenga W. En sentido opuesto, en J una lista de 32 cortes con multiplicidades de suma 278 deja cada arista sin cortar a lo sumo 70 veces. Ambas comprobaciones, incluida la lista, están en [witness.py](../../experiments/23/witness.py).

## 2. Exhaustividad

Una distribución sirve también al quitar aristas, y al desdoblar vértices en copias independientes con los mismos vecinos, dando a todas las copias el lado del original. Como en [censo](censo.md), se completa a maximal y después se funden gemelos. En cada plantilla maximal sin gemelos salvo J el programa obtiene una distribución con tasa $3/4$. Si la plantilla reducida es J, no hubo gemelos pues J ya tiene 17 vértices. En ese caso, si faltaba en el grafo original alguna arista de W, éste es subgrafo de J menos esa arista. Se comprueban también las 37 posibilidades de esa eliminación al mismo nivel $3/4$. Si no faltaba ninguna sirve la lista de J y la cota opuesta de W. Cubrimos todas las posibilidades sin exigir que las ampliaciones maximales sean únicas.

Con el mismo generador de [censo §3](censo.md), compilar [quarter.cpp](../../experiments/23/quarter.cpp) y ejecutar sin desactivar aserciones
```sh
D=work/23
clang++ -std=c++20 -O3 -march=native experiments/23/quarter.cpp -o "$D/quarter"
"$D/cores" 17 | python3 experiments/23/witness.py "$D/quarter"
```
Obtuve
```
39 139 35
read 25416 failures 0
```
Son $25380-1+37$ filas. La búsqueda permite reintentar con la numeración inversa de vértices, sin alterar el grafo abstracto. En certify de quarter.cpp sólo se comprueba con enteros que la masa sea positiva y que el peso de columnas que dejan cada arista sin cortar sea a lo sumo su cuarta parte. El máximo de 63 términos de peso hasta 40000 multiplicados luego por cuatro cabe en entero de 32 bits. Las máscaras de cortes se interpretan directamente en los extremos de cada arista. El proceso es reproducible y la comprobación de los enteros es local en cada grafo. No se exige que el programa lineal halle el óptimo.

## 3. Diferencia con los pesos de vértices

El ejemplo muestra por qué una mezcla de cortes fija a tasa $1-800/3197$ puede fallar. En efecto $35/139>800/3197$. Cuando los pesos en aristas son productos, en [censo](censo.md) se distingue por desigualdades entre las masas de los vértices para J. La obstrucción por sí sola no es un contraejemplo al 23.

**Refuerzo para productos en J.** La tasa $3/4$ es válida para todos los productos de pesos no negativos en la plantilla J completa. De hecho el árbol de [product.py](../../experiments/23/product.py) tiene nueve nodos, con cinco hojas en que el máximo de cada fila es estrictamente menor que el cuarto de la masa ordinaria total. En el caso de peso total positivo la tasa es estrictamente mayor que $3/4$. Este árbol utiliza el argumento de [censo §2](censo.md) con el factor 4 en lugar de $3197/800$. Cada tupla de cuatro enteros $(i,j,u,v)$ abre una bifurcación por $v w_i\ge u w_j$ y su opuesta. Las listas representan hojas y los índices a partir de 65536 son columnas auxiliares en orden de incorporación. Para verificar sin búsqueda ni aritmética aproximada ejecutar

```sh
python3 experiments/23/product.py
```

Los pares masa y máximo de fila son
```
40067417 10000002
40096034 10000002
40056714 10000005
40013839 10000002
40070066 10000001
```

Se concluye que en toda plantilla **maximal** sin triángulos de orden a lo sumo diecisiete y pesos producto se puede cortar al menos tres cuartas partes del peso total. Esta última afirmación no se extiende por simple eliminación de aristas de J porque las columnas auxiliares pueden tener signos.

**Todos los subgrafos.** Los tres árboles adicionales incorporados tras el primero en product.py certifican por separado los casos de borrar sólo la primera arista de peso nulo del testigo, sólo la segunda, o ambas. Corresponden a todos los subgrafos de J entre W y J distintos de J, con la numeración de §1. Son tres, tres y dos hojas. Sus pares adicionales son
```
40113639 10000001
40002239 10000003
24 6
32 8
40051460 10000002
40006792 10000002
16 4
32 8
```
Si una plantilla H de hasta diecisiete vértices sin triángulos contiene W, cualquier completación maximal es necesariamente isomorfa a J, pues de otro modo admitiría una distribución a tasa $3/4$ contradiciendo el testigo de W. En la numeración de esa completación, si faltara en H alguna de las 37 aristas positivas, también serviría una de las 37 distribuciones de §2. Sólo quedan entonces los cuatro casos verificados. Se concluye la tasa de al menos tres cuartos para **todos** los grafos sin triángulos de hasta diecisiete vértices con productos de pesos en las aristas. No se requiere normalización. La distribución puede depender de los pesos.
