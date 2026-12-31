# El índice de toda elección casi máxima

31 de diciembre UTC. [Antecedentes](retorno.md). El [argumento de compresión del wiki](https://erdosproblems.ai/wiki/research/erdos_963/proof_sketch) en la sección «A proved compression when a nearly maximum subset has large index» limita al orden $d+1$ los cocientes correspondientes a subconjuntos disociados de talla $d-1$ en el primer fallo. Vamos a sustituirlo por $(\log_4(21/8))d+3$, mediante una recurrencia de pesos de palabras. Se combinan las formas de raíz usada en [siete](siete.md) y el recuento ponderado de PROOF §2.8 de Ozols. En particular no se considera nuevo el método de mayorar una cola de palabras por un momento exponencial.

## 1. Una restricción sobre todos los desequilibrios

Trabajamos con reales distintos, permitiendo ambos signos. Fijar un entero $q\ge3$ y exigir que toda relación ternaria tenga suma de coeficientes múltiplo de q. Sea $B_k(q)$ el supremo de cardinales para conjuntos así de dimensión disociada no mayor que k. Es finito porque no hay cero ni parejas opuestas y una selección disociada máxima engendra el conjunto por palabras ternarias.

Usaremos las cotas
$$
 B_k(q)\le 2B_{k-1}(q)+G_k(q),\qquad
 G_k(q)=\sum_{s\equiv1\bmod q,\ s\ne1}
              [z^s]\,(1+z+z^{-1})^k.                               \tag{1}
$$
En efecto, si hay k disociados, seguir una rama del árbol binario de cifras variables hasta un nodo V que aún los tiene pero ninguno de sus dos hijos los tiene. Se puede trabajar con enteros por proyección racional que evite crear relaciones ternarias como en [escalones](escalones.md), y se usa $k\ge2$. Entonces $|V|\le 2B_{k-1}(q)$. Fijar k disociados D dentro de V. Cualquier elemento exterior y tiene una representación por una palabra en D. Esta palabra tiene suma de coeficientes uno módulo q, pero la igualdad a uno en enteros es imposible por la primera cifra que separó a y de V. En efecto al restar a todos los elementos un representante de V la igualdad a uno haría que el único término de valoración mínima fuera el de y. Por ello todos los puntos exteriores reunidos cuestan a lo sumo $G_k(q)$, incluidos los de los cortes anteriores. Si no hay k disociados basta directamente $B_{k-1}(q)$.

Si $q>k+1$ el límite vale el afín, pues cualquier selección afín de talla $k+1$ sería disociada. En particular para $q\ge8$ vale $B_6(q)\le22$ por [veintitrés](veintitres.md). Para $k\ge7$ y $q\ge8$ resulta
$$
   \frac{B_k(q)}{2^k}
     \le \frac{22}{64}+\sum_{i=7}^k 2^{-i}G_i(q)
     \le \frac{22}{64}+\frac{17}{4}\frac{21}{13}
                     4^{-q}(21/8)^k.                             \tag{2}
$$
Se evalúa el polinomio en 4 para la cola $s\ge1+q$ y en $1/4$ para $s\le1-q$. Después se suma una progresión geométrica.

## 2. Aplicación

Suponer que el primer fallo se da en dimensión d con un conjunto P de $2^d$ positivos, luego $d\ge7$ por [siete](siete.md). En todo conjunto disociado T de talla $d-1$ el cociente de la red engendrada por P entre la engendrada por T es cíclico. En efecto dos clases no nulas distintas incluso tras cambio de signo permitirían añadir dos puntos a T. Así los elementos exteriores a la red de T van a una única clase salvo signo.

Si el cociente es no trivial, los puntos en la red de T tienen dimensión a lo sumo $d-1$ pues cualquier exterior puede añadirse. Por minimalidad hay más de $2^{d-1}$ exteriores. Orientarlos hacia el mismo generador, lo cual mantiene distintos sus valores y conserva la dimensión. Si el índice es infinito, toda relación es equilibrada y se contradice el límite afín $22\cdot2^{d-6}$. Si su orden q cumple $q\ge d\log_4(21/8)+3$, entonces $q\ge8$ y toda relación tiene suma de coeficientes múltiplo de q. Pero (2) da
$$
           \frac{B_d(q)}{2^d}\le\frac{22}{64}+\frac{357}{52\cdot64}
                        < \frac12,
$$
contradicción. Queda la restricción
$$
                   q< d\log_4(21/8)+3.
$$
No excluye el caso de red completa, ni los pequeños cocientes.

## 3. Primera escala

En las dos primeras escalas el cálculo exacto de (1) obliga respectivamente a $q\le6$ para d igual a siete y $q\le7$ para d igual a ocho. Cuando $q=7$ se puede empezar con $B_5(7)\le13$, y $G_6(7)=1$, $G_7(7)=7$ dan $B_7(7)\le61$. Para $q=8$ se tiene $G_7(8)=1$, $G_8(8)=8$, luego $B_7(8)\le45$ y $B_8(8)\le98$. Para q aún mayor se usa la cota afín en la etapa anterior y a lo sumo una palabra en la última. Estas cotas sobre los cocientes no resuelven esas dos escalas.

## 4. Quitar el índice seis

Supongamos d=7 y q=6. Se puede enviar la red L de P a enteros respetando el mapa de L al cociente de orden seis y conservando exactas las relaciones ternarias. Basta fijar las imágenes de una base libre de L con los residuos impuestos y añadir múltiplos de seis que eviten una lista finita de hiperplanos propios. Las dimensiones de todos los subconjuntos se conservan.

Así se tienen al menos 65 enteros distintos congruentes a 1 módulo seis tras orientar los exteriores. Dividirlos por el residuo módulo doce. Cada parte tiene dimensión afín a lo sumo siete, porque en ocho términos de la parte, la suma de coeficientes de cualquier relación debe ser cero. En particular las dos tienen a lo sumo 44 puntos por [veintitrés](veintitres.md).

Llamar D a la mayor y V a la otra. Partir D por la primera cifra binaria variable en B y W, con B la mayor. Cada hijo carece de siete afínmente disociados y tiene a lo sumo 22 puntos. Como $|D|\ge33$, tenemos $|B|\ge17$, luego contiene seis afínmente disociados F por el umbral de catorce.

Para cada $w\in W$, el conjunto $F\cup\{w\}$ es afínmente disociado y por tanto disociado. Cada $v\in V$ ha de ser combinación ternaria suya, con suma de coeficientes −5 o 7 al trabajar módulo doce. Escribir $P_j(F)$ para las palabras de suma j evaluadas en F y S para la suma de F. Descartar los a lo sumo seis elementos de V en $P_{-5}(F)$ y llamar V' al resto. Para todos los pares $v\in V',w\in W$ queda
$$
              v+w\in P_{-4}(F)\qquad\text{o}\qquad v-w\in\{S,-S\}.
$$
La primera alternativa proporciona a lo sumo $\binom62+6=21$ sumas. En la tabla de sumas crecientes recorrer la primera fila y después la última columna, sin repetir la esquina. Se obtienen $|V'|+|W|-1$ sumas estrictamente crecientes. A lo sumo cuatro pueden deberse a la segunda alternativa. Quedan al menos $65-22-6-5=32$, contradicción.

Así en la primera escala se tiene índice a lo sumo cinco.

## 5. Para los impares

En 65 impares positivos sin ocho disociados también se excluye el caso de seis disociados con mcd q igual a cinco, tras normalizar por el mcd del total. En efecto, hay a lo sumo 32 impares de la lista divisibles por cinco por la prueba para 33 impares de [siete](siete.md), pues cualquier exterior prolonga una selección de ese grupo. Los demás se orientan a una misma clase módulo diez por la razón del §2 y la paridad, dando D de tamaño entre 33 y 44 y dimensión afín a lo sumo siete. Ahora V es la lista completa de los divisibles por cinco. El residuo de v es cinco veces el de D, con lo que la suma de coeficientes en las siete posiciones debe ser −5 o 5.

Repetir el corte binario de D en B y W de §4. Si D usa dos clases módulo veinte, éstas son exactamente B y W. Si usa una sola, tanto B como W tienen esa clase. Sea r el residuo de B módulo veinte. Orientar V de modo que todos sus miembros tengan residuo $5r$ módulo veinte, posible al ser impares divisibles por cinco. Una representación de v en F sin w exige ahora suma de coeficientes 5. Retirar pues los a lo sumo seis elementos de $P_5(F)$, quedando V'. Toda representación con w exige la misma suma 5 si W tiene clase r y en caso contrario suma −5, porque la clase se altera en diez para cualquiera de los signos de w. En el primer caso se tiene $v-w\in P_4(F)$ o $v+w=S$. En el segundo, $v+w\in P_{-4}(F)$ o $v-w=-S$. Las sumas crecientes de V' con $-W$ o W respectivamente dan la misma contradicción que en §4, con sólo dos pérdidas a lo sumo en lugar de cuatro.

Para q impar mayor que cinco los exteriores se orientarían todos a una sola clase de orden $2q$ y en siete posiciones no se podría representar un elemento divisible por q a menos que $q=7$. En ese caso sólo se admiten dos valores, ambas sumas con todos los signos iguales, pero se necesitan al menos 21. En consecuencia todo mcd de seis disociados en tal conjunto primitivo de impares es uno o tres.

## 6. Aplicación del caso impar a todo índice cinco

Para d=7 y una elección T del §2 de índice cinco se procede como en §4, proyectando a enteros y respetando la aplicación al grupo de orden cinco. Dividir por la mayor potencia de dos común preserva la partición en múltiplos de cinco y exteriores, que aún se pueden orientar a una sola clase módulo cinco. Hay al menos 65 impares en el total por [siete](siete.md), pues cualquier impar se añade a una selección disociada de pares. Entre esos impares hay a lo sumo 32 múltiplos de cinco, puesto que cualquier exterior, incluso par, se puede añadir a una selección disociada de múltiplos de cinco. Se han usado dos entradas distintas de siete, para 64 positivos y para 33 impares, aplicándolas a los valores absolutos.

Escoger 65 impares. Satisfacen las hipótesis del cálculo de §5 para D y V, sin exigir encontrar seis disociados dentro de V. En efecto D tiene al menos 33 puntos y se orienta en una clase módulo diez. Luego la misma prueba lleva a contradicción. Así **todo índice de §2 es a lo sumo cuatro cuando d=7**.
