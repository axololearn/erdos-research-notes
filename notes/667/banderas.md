# Cuántas aristas locales conserva la construcción de banderas

30 diciembre UTC. [Fuentes](frontera.md). El objetivo era usar la construcción de Ramsey de [Bradač, §2.2](https://arxiv.org/pdf/2605.28793#page=6) con una selección más exigente para obtener dos exponentes iguales en el 667. Se obtiene una barrera a ese método.

## 1. Enunciado

Sea $d\ge3$ fijo y Q una potencia de primo que tiende a infinito. Una bandera en $\mathrm{PG}(d,Q)$ es un par $(x,H)$ de punto e hiperplano que lo contiene. Retener cada bandera independientemente con probabilidad $Q^{-(d-1)}$. En cualquier orden total de las retenidas, entre dos de ellas $(x,H)$ anterior a $(y,K)$ poner arista si y sólo si
$$
                         x\in K,\qquad y\notin H.
$$
Es la orientación hacia delante de Bradač, identificando el vector que representa un hiperplano con su normal.

**Teorema.** Para cada entero $h\ge2$ fijo, con probabilidad tendente a uno, para *todo* orden y *todo* subconjunto retenido de tamaño al menos
$$
                    Q^{d-\eta_d},\qquad \eta_d=1/(100hd),
$$
su grafo contiene el completo d-partito con h vértices por parte. Las partes son incluso sucesivas en el orden. La probabilidad de fallo es $O_{d,h,B}(Q^{-B})$ para cada B fijo.

El grafo completo de banderas en cualquier orden carece de $K_{d+1}$. En efecto la forma de cada hiperplano de una clique se anula en los puntos propios y anteriores pero no en el siguiente, por lo que cada punto aumenta la dimensión lineal del espacio generado. Todos están en el último hiperplano, de dimensión vectorial d. En particular la copia del teorema debe ser inducida.

## 2. Encontrar h banderas en una misma recta

Sean $\mathcal L$ las rectas. Para una recta L llamamos haz al conjunto de banderas con $x\in L\subset H$. Hay
$$
 (1+o(1))Q^{2d-1}\ \text{banderas},\qquad
 (1+o(1))Q^{2d-2}\ \text{rectas},\qquad
 (1+o(1))Q^{d-1}\ \text{banderas por haz}.
$$
Cada bandera aparece en $(1+o(1))Q^{d-2}$ haces. En efecto por un punto hay $(Q^d-1)/(Q-1)$ hiperplanos y otras tantas rectas. Dentro de un hiperplano dado hay $(Q^{d-1}-1)/(Q-1)$ rectas por el punto. El número de hiperplanos por una recta es el mismo, y hay $Q+1$ puntos por recta.

Con la misma garantía de probabilidad que en §1, todo subconjunto U de la muestra de tamaño al menos $Q^{d-1/(20h)}$ contiene h banderas de puntos distintos en cada uno de al menos
$$
                         Q^{2d-2-1/4}                              \tag{1}
$$
haces distintos, entendiendo que las banderas pueden cambiar de un haz a otro.

Para probarlo tomar el hipergrafo h-uniforme G de **todas** las banderas, cuyas aristas son esos grupos de h en un haz, con puntos distintos. Dos puntos distintos determinan la recta, así que
$$
 e(G)\asymp Q^{2d-2+h(d-1)},\qquad
 \bar d(G)\asymp Q^{h(d-1)-1},\qquad
 \Delta_j(G)\ll Q^{(h-j)(d-1)}\quad(2\le j\le h),
$$
donde $\Delta_j$ es el máximo codegrado de un conjunto de j banderas. En la primera cuenta la restricción a puntos distintos sólo pierde una proporción $o(1)$.

Aplicar [Saxton–Thomason, corolario 3.6](https://arxiv.org/pdf/1204.6595#page=14) con
$$
 \tau=Q^{-(d-1)-1/(10h)},\qquad \epsilon=Q^{-1/10}.
$$
En su función de codegrados cada término se acota, salvo factor dependiente de h, por
$$
       \frac{\Delta_j}{\bar d\,\tau^{j-1}}\ll
         Q^{2-d+(j-1)/(10h)}=o(\epsilon).
$$
Su cláusula adicional para conjuntos con pocas aristas garantiza que todo U con $e(G[U])\le Q^{-1/100}\epsilon\tau^h e(G)$ queda en un contenedor. La familia tiene logaritmo de cardinal $O_h(Q^{d-1/(10h)}(\log Q)^2)$ y cada contenedor induce a lo sumo $\epsilon e(G)$ aristas.

Ningún contenedor tiene tamaño al menos $Q^{2d-1-1/(12h)}$. De tenerlo, su ocupación media por haz sería $\mu\gg Q^{d-1-1/(12h)}$. Cada haz con ocupación $s\ge\mu/2$ aportaría $\gg_h s^h$ aristas, porque las banderas con un mismo punto en él suman $O(Q^{d-2})=o(\mu)$. Tales haces llevan al menos la mitad de la masa. Sumando $s^h\ge s(\mu/2)^{h-1}$ se obtendrían $\gg Q^{-1/12}e(G)$ aristas, contradicción.

Por tanto en la muestra la ocupación esperada de un contenedor es a lo sumo $Q^{d-1/(12h)}$. La cola binomial a partir de $Q^{d-1/(20h)}$ es a lo sumo $\exp(-Q^{d-1/(20h)})$ para Q grande, suficiente para unir sobre todos los contenedores. Así todo U de ese tamaño induce $\gg Q^{2d-2-21/100}$ aristas. Como la ocupación esperada por haz es acotada, salvo probabilidad de fallo menor que cualquier potencia inversa, todos tienen a lo sumo $\log Q$ banderas de la muestra, por la cota binomial $(e\mu'/t)^t$ para superar t con media $\mu'$. Dividir por $(\log Q)^h$ prueba (1).

## 3. Cómo completar antes y después del haz

En adelante fijar la muestra con las propiedades de §2 y sus duales. Las siguientes cotas simultáneas se verifican también con la probabilidad de §1. Cada punto y cada hiperplano aparecen a lo sumo $\log Q$ veces, pues la media es acotada. Para cualquier L y cualquier hiperplano J, hay
$$
         O_d(Q^{d-3}\log Q)
$$
banderas de la muestra con $H\supset L$ y $x\in J$. En efecto, si $H\ne J$ hay $O(Q^{d-2})$ puntos en $H\cap J$ y $O(Q^{d-2})$ posibilidades para H. El caso $H=J$ ya está cubierto por el grado de J. La media es $O(Q^{d-3})$, lo que da la afirmación por la misma cola binomial que antes. Siempre hay sólo un número polinómico de condiciones para d fijo.

Denotemos $\eta=\eta_d$. Si A y C son dos familias de la muestra de tamaño $\ge Q^{d-\eta}/5$, para todas las rectas L salvo
$$
                    O_d(Q^{2d-2}Q^{-1+2\eta}\log Q)                 \tag{2}
$$
se tienen simultáneamente
$$
 \#\{a\in A:x_a\in L\}\gg Q^{1-\eta},
 \qquad
 \#\{c\in C:H_c\supset L\}\gg Q^{d-2-\eta}.                       \tag{3}
$$
Es una afirmación determinista, aunque A y C se elijan conociendo el orden y la muestra.

Para la primera cuenta usar los pesos $a_x\le\log Q$ de los puntos. Para L uniforme, cada punto cae en L con probabilidad $\pi\asymp Q^{1-d}$. Las covarianzas para dos puntos distintos son no positivas porque el número de puntos es fijo y todas las parejas son equivalentes. Así la varianza es a lo sumo $\pi\sum a_x^2\le(\log Q)\pi|A|$. La media es $\pi|A|\gg Q^{1-\eta}$. Para la segunda cuenta usar hiperplanos, que contienen a L con probabilidad $\asymp Q^{-2}$. También aquí hay un número fijo de hiperplanos por L y las parejas distintas son equivalentes. La media es $\gg Q^{d-2-\eta}$ y la varianza es a lo sumo la media por $\log Q$. Aplicar Chebyshev a cada una da (2).

Dividir un subconjunto ordenado del teorema en tres bloques sucesivos A, B, C tan iguales como sea posible. Por (1) aplicado a B y (2) hay una recta L que cumple (3) y cuyo haz contiene h banderas de B. Fijar éstas como segunda parte. Para la primera elegir h banderas de A con punto en L, evitando los puntos de las h de B y los hiperplanos que contengan L. Esto descarta a lo sumo $(h+1)\log Q$ banderas por el grado de cada punto y el tamaño del haz. Tenemos todas las aristas hacia la segunda parte, pues cada hiperplano elegido en A corta a L exactamente en su propio punto.

De C tomar las banderas cuyo hiperplano contiene L y cuyo punto no pertenece a ninguno de los $2h$ hiperplanos ya elegidos. Quedan $\gg Q^{d-2-\eta}$ por la cota inicial de esta sección. Todos los puntos anteriores pertenecen a L y hay todas las aristas hacia esta familia. En $d=3$ basta elegir h miembros para terminar.

## 4. El segundo caso base, dimensión cuatro

Ahora dividir en cuatro bloques sucesivos A, B, C, D tan iguales como sea posible. Por (1), (2) y sus duales se tienen dos familias de tamaño al menos $Q^{6-1/4}/2$ cada una.

* Rectas L con $\gg Q^{1-\eta}$ puntos de A contados con multiplicidad y con h banderas de B fijadas en su haz.
* Planos M con $\gg Q^{1-\eta}$ hiperplanos de D que contienen M contados con multiplicidad y con h banderas de C fijadas en su haz dual, es decir $x\in M\subset H$.

Hay $\gg Q^{-4}uv$ incidencias $L\subset M$ entre estas familias de tamaños u y v. En efecto, si E es la matriz de incidencia de rectas frente a planos y T la de rectas frente a puntos, se tiene
$$
 EE^\top=TT^\top+Q^2 I,\qquad
 T^\top T=(Q^3+Q^2+Q)I+\mathbf 1\mathbf 1^\top.
$$
Dos rectas distintas tienen un plano que las contenga exactamente cuando se cortan, y dos puntos distintos están en una única recta. La matriz E tiene sumas constantes $Q^2+Q+1$ en filas y columnas. Fuera de las constantes su norma es $O(Q^{3/2})$. Al separar las medias de las indicadoras, el término principal es asintótico a $Q^{-4}uv$ y el error $O(Q^{3/2}\sqrt{uv})$ es menor en orden.

Evitar que algún hiperplano elegido en B contenga M cuesta $O(hQ)$ incidencias por L. Evitar que algún punto elegido en C esté en L cuesta $O(hQ)$ por M. En conjunto es $o(Q^{-4}uv)$, de modo que queda una incidencia admisible. Hay todas las aristas de las h elegidas en B a las h elegidas en C, pues $H_b\cap M=L$ y $x_c\notin L$.

Escoger en A como en §3, evitando además que los hiperplanos contengan los h puntos de C. El coste extra es $O(h\log Q)$ con la probabilidad de §1. Para cada punto fijo fuera de L hay $O(Q^3)$ banderas ambientales con punto en L e hiperplano por el punto fijo, y cada una se retiene con probabilidad $Q^{-3}$. En D tomar h banderas con hiperplanos que contienen M y puntos fuera de los $3h$ hiperplanos elegidos. El coste es también $O(h\log Q)$, pues para un hiperplano fijo distinto del hiperplano de la bandera hay $O(Q)$ hiperplanos por M y $O(Q^2)$ puntos en la intersección, y la igualdad está cubierta por el grado del hiperplano fijo. Como las primeras tres partes tienen todos sus puntos en M, se termina la construcción.

## 5. Bajar dos dimensiones

Para $d\ge5$ aplicar §3 y tomar el cociente por el subespacio vectorial de dimensión dos que representa L. Cada bandera restante del bloque C tiene hiperplano que contiene L y punto fuera de L. Así da una bandera en $\mathrm{PG}(d-2,Q)$. Para cualesquiera dos de ellas se preserva la incidencia punto-hiperplano en ambos sentidos. Hay exactamente $Q^2$ preimágenes por bandera del cociente, pues se levanta el hiperplano de manera única y cada representante del punto admite esas elecciones de vector que sumar.

Para cada L fija, la proyección de **toda** la muestra que cumple esas dos condiciones, sin repetir imágenes, es una muestra independiente con probabilidad a lo sumo $Q^2 Q^{-(d-1)}=Q^{-((d-2)-1)}$ por bandera. La conclusión del teorema es hereditaria al quitar vértices, así que por inducción se aplica a esa proyección. Las multiplicidades están simultáneamente acotadas por $\log Q$ por las colas binomiales anteriores. Las dos afirmaciones valen para todas las rectas a la vez por unión sobre un número polinómico de casos, tomando B suficientemente grande en la hipótesis inductiva.

Elegir una bandera por imagen en la parte restante de C conserva al menos un orden $Q^{d-2-\eta_d}/\log Q$ de banderas. Supera el umbral $Q^{d-2-\eta_{d-2}}$ por $\eta_{d-2}>\eta_d$. La copia del cociente con las $d-2$ partes finales se levanta sin perder aristas y completa la construcción.
