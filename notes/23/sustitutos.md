# Cambio de una posición del pentágono

29 de diciembre de 2026 UTC, [problema 23](frontera.md). Conservo las normalizaciones de [núcleo](nucleo.md). Se obtiene una identidad de masa y una condición sobre los cinco grados comunes, aplicable también cuando no hay un pentágono con casi todos los puntos como sustitutos.

## 1. Dos intercambios

En un grafo sin triángulos con al menos un pentágono de masa positiva elegir un pentágono ordenado $Q=(v_0,\ldots,v_4)$ con probabilidad proporcional al producto de las masas. Se permiten ambas orientaciones y las cinco posiciones de inicio. Cada punto tiene cero, uno o dos vecinos en Q. Escribir

* $A_i=N(v_{i-1})\cap N(v_{i+1})$, de masa $a_i$, para los sustitutos de $v_i$,
* $B_i$ de masa $b_i$ para los puntos cuyo único vecino en Q es $v_i$,
* Z de masa t para el resto.

Se entiende que las posiciones se calculan módulo cinco. Sean $A=\bigcup A_i$ y $B=\bigcup B_i$. Usaré $e(U)$ para la masa de aristas en U, $e(U,W)$ para la que cruza entre conjuntos disjuntos. Definir
$$
 F=\sum_i a_i a_{i+1},\quad J=\sum_i a_i b_i,\quad
 G=\sum_i e(A_i,B_i),\quad
 D=\sum_i e(B_i,A_{i+2}\cup A_{i-2}).
$$
Todas las aristas de A van entre posiciones consecutivas. Las de A a B son las contadas por G y D porque las clases que comparten vecino en Q no se tocan.

Afirmo los balances
$$
 \mathbb E D=2\mathbb E(F-e(A)),\qquad
 \mathbb E(J-G)=\mathbb E e(A,Z).                               \tag{1}
$$
Para el primero, partiendo de una arista de $x\in B_i$ a $y\in A_{i+2}$, intercambiar y con $v_{i+2}$. Ahora x pertenece a $A_{i+1}$, el antiguo $v_{i+2}$ pertenece a $A_{i+2}$ y no son adyacentes. Dada una no arista entre estas dos clases del nuevo pentágono, el intercambio inverso reconstruye la arista inicial. Repetir con el signo opuesto da la segunda manera de reconstruir desde una no arista entre posiciones consecutivas. Para el segundo balance, partiendo de una no arista entre $x\in B_i$ e $y\in A_i$, intercambiar y con $v_i$. Ahora x no tiene vecinos en Q y está unido al antiguo $v_i$ que sigue en $A_i$. Esta transformación también se invierte. Los intercambios conservan el producto de las siete masas. Las posiciones distinguidas se recuperan por las etiquetas de la pareja marcada. En el primer balance la no arista designa el extremo a intercambiar de dos maneras, en el segundo una sola.

## 2. Cinco cortes

Representar la pertenencia a uno de los lados en cinco cortes por un subconjunto de las cinco posiciones. Asignar a $A_i$ el conjunto $\{i-1,i+1\}$, a $B_i$ su complemento y a Z todas las posiciones. Una arista cuesta cinco menos la distancia de Hamming entre sus dos subconjuntos. Poner $U=\sum_i e(B_i,B_{i+1})$ y $V=e(B)-U$. En el orden $e(A),G,D,U,V,e(A,Z),e(B,Z),e(Z)$ los ocho multiplicadores de coste son
$$1,\quad 0,\quad 2,\quad 1,\quad 3,\quad 2,\quad 3,\quad 5.$$
Restar la suma de los costes de $3p/2$ y tomar esperanza da por (1)
$$
 5\beta\le3p/2-\mathbb E\left[2F+3J+2U-2e(A,Z)-2e(Z)\right].     \tag{2}
$$
Aquí $d_i$ designa el grado ponderado de $v_i$, así $2F+J=\sum_i a_i d_i$. Por (1), el ahorro dentro de la esperanza también puede escribirse $\sum_i a_i d_i+2G+2U-2e(Z)$ en promedio. En (2) basta que la esperanza sea al menos $3p/2-1/5$ para obtener la meta. Los costes y (2) valen sin exigir regularidad.

## 3. Una condición de varianza para pentágonos dominantes

Supongamos que todo vértice de masa positiva tiene grado p y todo pentágono de masa positiva domina el soporte, es decir, todo vértice del soporte tiene un vecino en el ciclo. Entonces $t=0$ y $r=\sum_i a_i=5p-1$ por conteo de incidencias. Las igualdades dan
$$5\beta\le3p/2-3pr+4\mathbb E F-2\mathbb E U.$$
Escribir $V_2=\mathbb E\sum_i(a_i-r/5)^2$. El mayor autovalor de la matriz de adyacencia de $C_5$ en el complemento ortogonal de las constantes es $2\cos(2\pi/5)=(\sqrt5-1)/2$, por las raíces quintas de la unidad. Luego $\mathbb E F\le r^2/5+(\sqrt5-1)V_2/4$. En particular
$$
 (\sqrt5-1)V_2\le (1-r)(2r-1)/10 +2\mathbb E U              \tag{3}
$$
es una condición suficiente para el problema. La prueba es autónoma, pues al reemplazar $p=(1+r)/5$ la parte constante de la cota de $5\beta$ es $.3-.3r+.2r^2$. Para $.30\le p\le.3197$ se puede omitir U a costa de reducir el rango. Por ejemplo si $p=.315$ basta $V_2\le.005$. La condición es sobre los grados comunes de los vértices a distancia dos, ponderados por las maneras de completar el pentágono. No se requiere que todos los pares no adyacentes tengan el mismo grado común.

## 4. Un criterio punto a punto en vez del segundo momento

Con las hipótesis de regularidad y dominación de §3, supongamos que en todo pentágono de masa positiva hay al menos tanta masa de sustitutos de cada posición como de puntos que sólo ven esa posición, es decir, $a_i\ge b_i$ para todo i. Si $p\le1/3$, se cumple $\beta\le1/25$. En particular se incluye la banda intermedia completa de densidades bajo estas condiciones estructurales.

Para verlo, fijar Q y escribir $h_i=a_i-b_i=a_{i-1}+a_i+a_{i+1}-p$ y $u=\sum_i h_i=2r-1\ge0$. Para cualquier vector y de cinco coordenadas usar $F(y)=\sum_i y_i y_{i+1}$. Se tiene
$$
 2(F(a)-r^2/5)=4F(h)-\sum_i h_i^2-3u^2/5 .
$$
En efecto, restar las medias de a y h. En la parte ortogonal a las constantes, si T es la adyacencia de $C_5$, se cumple $T^2+T-I=0$ por recuento de caminos de longitud dos. Como h centrado es $(I+T)$ aplicado a a centrado, basta $(I+T)^2(2T-I)=T$ en ese subespacio.

Por la concentración en dos posiciones consecutivas de [núcleo §2](nucleo.md), $F(h)\le u^2/4$ al ser h no negativo. Por el mismo cálculo espectral de §3 también
$$F(h)\le u^2/5+\left(\sum_i h_i^2-u^2/5\right)/3.$$
Ponderar las dos cotas por $1/4$ y $3/4$ respectivamente. La identidad da $4(F(a)-r^2/5)\le u^2/10$. Como $r=5p-1\le2/3$ implica $u\le1-r$, la cota se absorbe en la holgura de §3, usando directamente F antes de acotarlo por la varianza.

La misma prueba permite $a_i\ge b_i-c_Q$ para algún $c_Q\ge0$ dependiente de Q, siempre que $\mathbb E(u+5c_Q)^2\le(1-r)u+20\mathbb E U$. Basta sumar $c_Q$ a las cinco coordenadas de h, pues el centrado es idéntico.

## Reproducción pequeña

El [programa de control](../../experiments/23/sustitutos.py) toma líneas graph6 y usa pesos enteros desiguales, proporcionales a 1 hasta el orden del grafo. Comprueba los balances de (1) por recuento separado y las ocho distancias de Hamming en los tipos presentes. Se usa un solo orden por pentágono, ya que los sumandos son invariantes bajo sus diez simetrías. Con geng -tq de nauty 2.8.9 para órdenes nueve y diez da 1897 y 12172 grafos, de ellos 756 y 6557 con pentágono, y recorre 2606 y 30253 pentágonos respectivamente. Este control no interviene en la prueba.
