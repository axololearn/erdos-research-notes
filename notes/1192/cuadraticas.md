# Coste de teselar por sumas de aplicaciones cuadráticas

29 de diciembre de 2026 UTC. Primer cambio, tras [imagen](imagen.md). Se estudia una suma transversal de r mapas, uno por clase. **No** se presupone una elevación por dígitos ni se permite escoger otras clases después de ver el blanco.

Sea q potencia de primo, $n=q^d$ con $d\ge1$, $N=n^r$, $r\ge2$, $G=\mathbb F_q^{rd}$. Sean $f_i:\mathbb F_q^d\to G$ mapas de grado total a lo sumo dos y $F(x_1,\ldots,x_r)=\sum_i f_i(x_i)$. Poner $A_i=f_i(\mathbb F_q^d)$. Escribimos $E_r(A)$ para el número de parejas de r-tuplas ordenadas de A con suma común permitiendo repeticiones.

## 1. Dicotomía

O bien se omiten al menos $\sqrt N/2$ valores, o bien F es una biyección y
$$
 \max_i\frac{E_r(A_i)}N\ \ge\
 2-\frac nN+
 \frac{q^r-q}{q-1}
 \left(\frac{1-1/N}{r}-\frac{n-1}N\right).
 \tag{1}
$$
Para $q>rd$ la segunda alternativa satisface incluso
$$
 \max_i\frac{E_r(A_i)}N \ \ge\ 1+ q^{r-1}(1-n/N).                \tag{2}
$$
Si d es impar en característica dos, **cada** clase satisface la última cota cuando F es biyectiva, sin la restricción $q>rd$.

Por tanto para $r\ge3$ fijo y $q\to\infty$, una unión de energía $O_r(N)$ no da en este modelo una suma transversal con sólo $O_r(n\log n)$ blancos por reparar. Esto sigue siendo cierto sin fijar d. Si q es fijo y d crece, una cobertura así ha de ser exacta, pero la pérdida en (1) no impide energía lineal.

## 2. Cuantización de las sumas de caracteres

Fijar un carácter aditivo no trivial $\psi$ de $\mathbb F_q$ y parametrizar los caracteres de G como $x\mapsto\psi(\xi\cdot x)$, $\xi\in G$. Poner
$$
 S_i(\xi)=\sum_{x\in\mathbb F_q^d}\psi(\xi\cdot f_i(x)),\qquad
 X_i(\xi)=|S_i(\xi)|^2/n.
$$
Para $g(x)=\xi\cdot f_i(x)$ escribir
$$
 B(h,x)=g(x+h)-g(x)-g(h)+g(0).
$$
Es bilineal sobre $\mathbb F_q$, incluso en característica dos, y sea R su radical en h. Desarrollando el cuadrado con una variable de diferencia,
$$
 |S_i(\xi)|^2
  =\sum_h\psi(g(h)-g(0))\sum_x\psi(B(h,x))
  =n\sum_{h\in R}\psi(g(h)-g(0)).
$$
Fuera de R se usa que una forma lineal no nula toma de forma uniforme todos los valores del cuerpo. En R la última fase es un carácter del grupo aditivo, ya que desaparece la polar. Resulta $X_i(\xi)=0$ o $q^{\dim R}$.

Si F no es biyectiva, su función de multiplicidades difiere de uno y tiene algún carácter no trivial con suma $\prod_i S_i(\xi)\ne0$. El valor absoluto es al menos $\sqrt N$. Si faltan m valores, la suma de los valores absolutos de la diferencia respecto a uno es $2m$. Esto prueba la primera alternativa. También se obtiene de [imagen §4](imagen.md).

## 3. Cuando hay teselación

La biyección implica que cada $f_i$ es inyectivo, de modo que $S_i$ es la transformada de un conjunto. Por Parseval y Fourier en las convoluciones, con $\mathbb E$ promedio uniforme en G,
$$
 \mathbb E X_i=1,\quad X_i(0)=n,\qquad
 E_r(A_i)/N=\mathbb E X_i^r .
$$
En cada carácter no trivial la igualdad $\prod_i S_i(\xi)=0$ obliga a por lo menos un cero. Para alguna clase i la proporción total z de ceros es por tanto al menos $(1-1/N)/r$. Para $x\in\{0,1\}\cup[q,\infty)$,
$$
 x^r\ge x+\frac{q^r-q}{q-1}(x-1)_+ .
$$
En efecto para $x>1$ el cociente $(x^r-x)/(x-1)=x+\dots+x^{r-1}$ crece. La media de $(X_i-1)_+$ es z por la media uno y la ausencia de valores entre cero y uno. Al restringir a $\xi\ne0$ y mantener denominador N se resta $(n-1)/N$ a esa media y $n/N$ a la de $X_i$. El carácter trivial aporta uno a la media de $X_i^r$. Esto da (1).

Para (2), el determinante de la matriz de B es un polinomio homogéneo en $\xi$ de grado d o bien es idénticamente cero. El producto de los r determinantes se anula en cada $\xi\ne0$, pues una polar invertible daría $X_i=1$. También se anula en cero. Si $q>rd$, el grado por variable es menor que q y la anulación implica polinomio nulo. Como el anillo es íntegro uno de los determinantes es idénticamente nulo. Para ese i, $X_i^r\ge q^{r-1}X_i$ fuera de cero, lo que da (2). En característica dos la polar es alternada y su rango par. Si d es impar el mismo argumento final se aplica a todos los índices.

## 4. Ensayo de biyección sin recorrer todas las imágenes

Restar si hace falta las constantes de los mapas. Sea $B_i(h_i,x_i)$ la polar vectorial. Para todo desplazamiento no nulo $h=(h_1,\ldots,h_r)$ hay una colisión entre alguna x y $x+h$ si y sólo si
$$
               \sum_i f_i(h_i)\in\sum_i \operatorname{im} B_i(h_i,\cdot).
$$
Ello se sigue de que las variables $x_i$ se eligen independientemente y la suma de imágenes es un subespacio. Para la inyectividad se debe fallar esta pertenencia para cada h no nulo. El criterio en sí no acota las energías.

## 5. Refuerzos de la revisión

Por [la lectura independiente](../review-1192-cuadraticas.md), en (2) se puede admitir $q=rd$. En el borde, el polinomio producto es homogéneo de grado q. Al sustituir $\xi_j^q$ por $\xi_j$ en los términos puros de grado q, los términos resultantes de grado uno no se cancelan entre sí ni con términos mixtos de grado q. Así el representante reducido sólo es nulo si el polinomio era nulo.

Para d par en característica dos, todo radical no trivial tiene dimensión al menos dos por ser alternada la matriz. Se puede reemplazar q por $q^2$ en el cociente $(q^r-q)/(q-1)$ de (1), y $q^{r-1}$ por $q^{2(r-1)}$ en (2). Para obtener (2) en este caso basta $q\ge rd/2$, pues se aplica el mismo argumento al producto de los pfaffianos de las matrices alternadas de tamaño d, homogéneos de grado $d/2$ y cuyo cuadrado es el determinante. No se reemplaza q al definir n ni N.

## 6. Cuando toda diferencia recorre el mismo subespacio de correcciones

Esta variante ataca también q fijo. Sea $L_i:\mathbb F_q^d\to G$ lineal y $C_i\le G$ un subespacio. Suponer
$$
 f_i(x)=L_i(x)+g_i(x),\qquad g_i(x)\in C_i,\qquad
 \{g_i(x+h)-g_i(x):x\in\mathbb F_q^d\}=C_i\quad(h\ne0).
$$
No se exige grado dos en este apartado. La biyección de F equivale a que $L:(x_i)_i\mapsto\sum_i L_i(x_i)$ sea invertible y, tras un orden de las clases,
$$
                          C_i\subseteq \sum_{j>i}\operatorname{im} L_j .
 \tag{3}
$$
En particular $C_r=0$ y la última clase tiene energía $n^{2r-1}$, incompatible con energía lineal incluso si q es fijo.

En efecto si L tiene núcleo no trivial, con h un vector no nulo en él se pueden anular todas las diferencias de g para obtener una colisión de F. Identificar pues G con la suma directa de los dominios por L. Formar un grafo dirigido con flecha $i\to j$ si la proyección de $C_i$ a j no es cero, incluidos lazos. Si hay ciclo dirigido tomar uno de longitud mínima. Para cada i de ese ciclo elegir $c_i\in C_i$ con proyección no nula al sucesor. Ninguna otra flecha entre vértices del ciclo es posible por minimalidad. Así la suma de los $c_i$ tiene proyección no nula sobre **cada** vértice del ciclo, aunque también pueda tenerlas fuera de él. Tomar $h=-\sum_i c_i$ en las coordenadas de L. Para los bloques del ciclo elegir la diferencia de g igual a $c_i$, permitido porque allí $h_i\ne0$. En todos los demás bloques se elige diferencia cero, incluso si $h_i\ne0$. Se obtiene una colisión, imposible. Un orden topológico da (3). En sentido inverso se despejan las variables en orden creciente. La energía final es la de un subespacio de tamaño n, con cualesquiera $2r-1$ entradas determinando la restante.

En particular en dimensión dos sobre $\mathbb F_2$ cada aplicación cuadrática lo cumple tras restar su constante y agrupar los términos lineales, pues la única parte restante es $c_i x_1x_2$. Toda diferencia no trivial del escalar $x_1x_2$ toma ambos valores. No se extiende esto sin prueba a dimensiones mayores ni a aplicaciones con subespacios de diferencias dependientes de h.

La [revisión](../review-1192-cuadraticas.md) señala que la necesidad de (3) usa sólo que cada conjunto de diferencias con $h\ne0$ contenga $C_i$. Para la suficiencia y la energía de la última clase sí se usó $g_i(x)\in C_i$.
