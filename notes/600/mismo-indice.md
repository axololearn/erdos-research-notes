# Duplicar el orden con más del doble de aristas, sin subir el índice

29 de diciembre de 2026 UTC. Variante del [levantamiento de tres colores](diagonales.md) para [Erdős 600](https://erdosproblemaday.com/problem/600). Sea $F_r(a)$ el máximo número de aristas entre grafos de orden a en que cada arista está en entre uno y $t=r-1$ triángulos. Llamamos testigos de una arista a sus vecinos comunes.

**Proposición.** Simultáneamente para todos los enteros $r\ge3$ y $a\ge1$ se tiene
$$
              F_r(2a)\ge \frac{103}{50} F_r(a).                           \tag{1}
$$
Para $r=2$ se obtiene
$$
              F_2(2a)\ge \left(\frac{19}8-O(1/a)\right) F_2(a) .           \tag{2}
$$
En particular (1) también vale para $r=2$ si $a\ge7$. La prueba de (1) disminuye la probabilidad de las diagonales y cuenta cuántas de las propuestas suprimidas para reparar una sobrecarga se suprimen a la vez para reparar otra. Para (2) sólo se usan las posiciones de tamaños uno, dos y tres en cada triángulo.

## 1. Un testigo por arista

Sea H admisible para $F_2(a)$. Sus aristas se particionan en triángulos. Sustituir cada vértice por un conjunto independiente de posiciones. Sobre cada triángulo se puede poner cualquier grafo tripartito de esas tres partes con exactamente un testigo por arista. En efecto, todo triángulo se proyecta a uno original y cada pareja de partes adyacentes determina el único triángulo original que las usa.

Para a par elegir uniformemente la mitad de las etiquetas con tres posiciones y dejar las demás con una. Sobre los triángulos con cero o una etiquetas triples usar un triángulo. Con dos triples, unir la posición sencilla a los extremos de un emparejamiento de tres aristas entre las otras partes, incluyendo el emparejamiento. Hay tres triángulos y cada arista se usa una vez. Para tres triples usar el producto con $K_3$, es decir tres colores en cada parte y aristas entre partes distintas y colores distintos. Hay seis triángulos y cada arista tiene un testigo.

La esperanza del número de triángulos colocados por triángulo inicial, para $a\ge4$ par, es
$$
       1+2\cdot\frac12+3\frac{\binom{a/2}3}{\binom a3}
                  =2+\frac{3(a-4)}{8(a-1)}.
$$
Se usó simetría para la probabilidad de al menos dos etiquetas triples.

Si a es impar y al menos cinco, reservar una etiqueta al azar con dos posiciones y dividir las demás como antes. Condicionado a que el triángulo incluya la reservada, se pueden usar uno, dos o tres triángulos según las otras dos etiquetas sean ambas sencillas, una de cada tamaño o ambas triples. Basta unir una posición de una parte a los extremos de un emparejamiento del tamaño indicado entre las restantes, eligiendo esa primera parte adecuadamente. La esperanza condicional es dos por simetría. Con probabilidad $(a-3)/a$ el triángulo omite la etiqueta reservada, y el caso par con $a-1$ da una esperanza total de al menos
$$
                2+\frac{a-3}a\,\frac{3(a-5)}{8(a-2)} .
$$
Esto prueba (2) y las cotas finitas anunciadas.

## 2. Variar la probabilidad diagonal

Supongamos en adelante $t\ge2$. Usar la construcción de [diagonales, §§2–4](diagonales.md#2-colores-por-vértice-y-tipos-de-arista) en $\lambda=2$. Cada vértice recibe dos de tres colores, con omisiones independientes. Una arista privada tiene un solo testigo original. Las otras se llaman múltiples. El tipo de un triángulo es el número de sus aristas privadas. Mantener las elecciones de la nota citada sobre los tipos cero, dos y tres. El número de testigos de cada arista sobre privadas es a lo sumo dos. En un triángulo de tipo uno poner las propuestas diagonales con la nueva probabilidad
$$
                              \rho=3/10 .
$$
Antes de eliminar propuestas, la media de copias por arista privada es cuatro para el tipo tres, $7/3$ para el tipo dos y
$$
                           P_0=\frac{16}9+\frac43\rho
$$
para el tipo uno. Incluso sin propuestas, cada múltiple aporta en esperanza al menos $64/27$ aristas con algún testigo, pues se conserva la cobertura inicial por los dos testigos originales prefijados como en (4) de la nota citada.

Para cada múltiple e sea k su número de triángulos de tipo uno. En cada copia suya de colores distintos **limitar a k el total de sus testigos que proceden de esos k triángulos**, incluso si le queda margen en otros triángulos. Al corregirlos así, cada copia tendrá a lo sumo t testigos. La fórmula (7) de la nota citada muestra que, condicionando a la presencia de la copia, la cantidad a suprimir es $(S_k)_+$ para una suma de k variables independientes con ley
$$
     \mathbb P(R=1)=3/30,\quad
     \mathbb P(R=0)=20/30,\quad
     \mathbb P(R=-1)=7/30 .
$$
En efecto, el primer suceso exige que w tenga ambos colores solicitados y salga la moneda. El tercero exige que falte el color del producto y no salga la moneda. Elegir uniformemente entre las propuestas que la afectan un subconjunto del tamaño que necesita cada copia. Son suficientes porque el producto solo ya respeta la cota k. Las elecciones se hacen de forma independiente por copia una vez fijado el grafo con propuestas. Sólo se borra la unión. Las aristas privadas restantes mantienen todos sus testigos. Por último retirar aristas sin testigo, como en diagonales.

## 3. Cuenta inicial y déficit en k igual a tres

Poner $C=103/50$ y $L_k=\mathbb E(S_k)_+$. Cobrar por ahora cada elección de borrado, aun si se repite. Asignar a cada múltiple la mitad de la contribución media de cada privada de tipo uno que la utiliza. Estas privadas se cuentan en dos múltiples, de modo que el margen esperado frente a C por arista original, agrupando en la múltiple e y sus k medias privadas, es al menos
$$
              R_k=\frac{64}{27}-C+\frac k2(P_0-C)-\frac83 L_k .           \tag{3}
$$
El último factor usa la media $6(2/3)^2$ de copias de e. Las demás privadas superan ya C.

Se tiene
$$
              R_3=-1/540,\qquad R_k\ge k/1620\quad(k\ne3).               \tag{4}
$$
Para $k\ge19$ se usa $\mathbb E2^R=59/60<1$ e independencia, de donde $L_k\le1/2$ por $j_+\le2^{j-1}$ para j entero. Con esa cota, (3) supera $k/1620$ en 19 y tiene mayor pendiente. Para $0\le k\le18$ se puede calcular directamente, empezando en $c_{0,0}=1$ y tomando cero fuera del soporte,
$$
     c_{k+1,j}=3c_{k,j-1}+20c_{k,j}+7c_{k,j+1},\qquad
     L_k=\sum_{j>0} j c_{k,j}/30^k.
$$
El [control exacto](../../experiments/600/check_diagonals.py) comprueba estas diecinueve desigualdades como fracciones enteras.

## 4. Dos copias sobrecargadas que piden la misma supresión

Repartir los márgenes de (4) en las incidencias de las múltiples con los triángulos de tipo uno. Una múltiple con $k=3$ cobra un déficit de $1/1620$ por incidencia. Para toda otra múltiple con $k>0$ hay al menos $1/1620$ de superávit por incidencia. Sólo puede quedar un déficit en un triángulo de tipo uno si sus dos múltiples tienen $k=3$. Sea éste el caso, con privada yw y múltiples xy y xw.

Fijar dos colores distintos i,j y escribir h para el restante. Exigir los siguientes sucesos.

1. La posición $x_i$ está presente. Las etiquetas y,w omiten ambas el color i. La propuesta $y_jw_j$ se hace.
2. En los otros dos triángulos de tipo uno de xy y en los otros dos de xw, cada vértice testigo original de la múltiple correspondiente tiene el color h.

La probabilidad conjunta es al menos
$$
                      \rho\,\frac19(2/3)^5 .
$$
Los otros testigos son ajenos a x,y,w. Si alguno se repite en las dos listas, se le pide el mismo color, lo que aumenta la probabilidad. En cada una de las copias $x_i y_j,x_i w_j$ los tres triángulos de tipo uno aportan ya un testigo del producto inicial, incluido el de color h de w o de y. La propuesta indicada añade otro a cada copia. Ambas deben por tanto seleccionar al menos un borrado, entre a lo sumo tres propuestas por copia. Condicionadas a todos los colores y propuestas, con probabilidad al menos $1/9$ ambas seleccionan la misma propuesta indicada.

Para un mismo triángulo y una propuesta dada, su color j está fijado y el color i sólo puede ser la omisión común de y,w. Triángulos distintos de tipo uno no comparten la privada. Por ello al sumar estos ahorros sobre los seis pares i,j y todos los triángulos implicados, cada éxito se refiere a una propuesta diferente. Si una propuesta fue seleccionada en dos o más copias, la unión de las supresiones ahorra al menos una frente a la cuenta de (3). Se ahorran así en esperanza por cada uno de esos triángulos al menos
$$
           6\rho\,\frac19(2/3)^5\,\frac19
                 =\frac{32}{10935}>\frac2{1620} .
$$
Esto cubre el déficit restante y prueba (1). El ensayo se ejecuta desde la raíz mediante

    python3 -I -B experiments/600/check_diagonals.py

## 5. Cortes casi equilibrados con el mismo índice

Por muestreo de n vértices entre $2b$ en un óptimo, conservando sólo las aristas en algún triángulo superviviente, para $a\le b$ y $n=a+b$ se deduce
$$
              F_r(n)\ge\frac{\binom n3}{\binom{2b}3}\frac{103}{50}F_r(b)
                   \quad (b\ge7).
$$
Dado que $F_r(a)\le F_r(b)$, si $b\to\infty$ y $a/b\ge99/100$, se tiene para todo r
$$
                   F_r(a)+F_r(b)\le(99/100)F_r(a+b).
$$
En efecto $2/[(199/200)^3(103/50)]<99/100$. Por ello para r fijo incluso sin ninguna hipótesis sobre la ganancia al subir el índice, los óptimos de $F_r(n)$ tienen $\Omega_r(F_r(n))$ aristas en todos los cortes de esa franja. Basta quitar el corte y las aristas sin testigo, con coste total a lo sumo $2r-1$ veces el tamaño del corte.

## 6. Refinamiento del ahorro de supresiones

La [revisión 39](../review-600-39.md) observó que en el suceso del apartado 4 se eligen **todas** las propuestas que afectan a las dos copias, porque sus contribuciones de producto ya llenan la capacidad asignada. Se puede eliminar el factor $1/9$ por las dos selecciones y hacer la cuenta para k y l arbitrarios y positivos. Se obtiene
$$
                 F_r(2a)\ge\frac{829}{400}F_r(a)
$$
para $r\ge3$ en todo orden y para $r=2$ si $a\ge7$, en este último caso por el apartado 1.

En detalle, para $t\ge2$ cambiar a $\rho=1/3$ y $C=829/400$ en las secciones 2 a 4. Se tiene $P_0=20/9$ y la distribución de R sobre $-1,0,1$ tiene pesos $2,6,1$ sobre nueve. En particular $\mathbb E 2^R=1$ y sigue valiendo $L_k\le1/2$. La fórmula (3) con esos cambios da $R_0>0$. Para cada triángulo de tipo uno, con sus dos múltiples de cargas k y l, el suceso del apartado 4 exige el tercer color en los otros $k+l-2$ testigos, o menos si se repiten. Al cumplirse, ambos borrados incluyen con certeza la propuesta indicada. El mismo argumento de no repetición da un ahorro por ese triángulo de al menos
$$
             6\rho\,\frac19(2/3)^{k+l-1}.
$$
Basta por tanto que
$$
                \frac{R_k}k+\frac{R_l}l+\frac29(2/3)^{k+l-1}\ge0
                    \qquad(k,l\ge1).                                     \tag{5}
$$
Con $L_k\le1/2$ la cota inferior para $R_k/k$ es creciente y en 19 vale $8357/410400$. Entre uno y 19 el menor valor exacto es $-1447/116640$, de módulo menor que esa cota. Para ambas cargas en ese rango el mínimo del lado izquierdo de (5) es $5179/15746400$ y se alcanza en $k=l=4$. Las verificaciones por enteros y fracciones se incluyen en la función de comprobación de supresiones repetidas del [mismo ensayo](../../experiments/600/check_diagonals.py).
