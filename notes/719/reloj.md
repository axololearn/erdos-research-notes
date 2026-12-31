# Bloques completos que comparten caras con multiplicidad arbitraria

30 diciembre 2026 UTC. [Antecedentes](frontera3.md). Sea $4\le k\le10$. En una familia de filas de tamaño k queremos empaquetar filas sin repetir cara de tamaño $k-1$ y cubrir las filas con tales caras. Denotamos los óptimos por $\nu,\tau$. Para la familia de todos los símplices de un grafo de uniformidad $k-1$, la desigualdad $\tau\le(k-1)\nu$ basta para 719, borrando una cubierta. Aquí se exige una estructura particular de las filas.

## 1. Hipótesis

Tenemos B bloques con $k+1$ vértices cada uno. Las filas son la unión de todas las listas de k-subconjuntos de cada bloque. Sean $C=\binom{k+1}2$ y N el número de caras distintas en la unión. Sea $q\ge2$ el número máximo de bloques que contienen una misma cara. Suponemos

* $N\le1.001CB/q$ (incluye el caso de multiplicidad constante),
* para una fracción al menos $1-10^{-4}$ de los bloques, la bola de radio $2h$ en el grafo bipartito de incidencia bloques-caras es un árbol. Se usa el h de §4. Basta cintura $>4h+1$.

Entonces $\tau\le(k-1)\nu$. Para q igual a uno la conclusión es inmediata bloque a bloque. En cada bloque numeramos las filas por la posición omitida y las caras por los pares omitidos, de modo que una fila usa la estrella de una posición en el completo de $k+1$ posiciones. Cubriendo estas posiciones por pares sale $\tau\le B\lceil(k+1)/2\rceil$.

Por [orden §2](orden.md), $\tau\le c_k N$ con $c_4=4/9$, $c_5=11/27$, $c_k=\min(98/243,1/3+(2/3)^{k-1})$ para $k\ge6$. En efecto se eligen las caras activas descartadas por los colores aleatorios. Para prolongar la regla de caras de talla cinco a tallas mayores se toma la decisión sobre sus cinco mayores elementos en un orden fijo. Entre las caras de cada fila aparecen todas las elecciones de cinco entre los seis mayores. Así basta probar
$$
  \frac{2q\nu}{(k+1)B}\ge1.001 A,\quad
  A=\min\left(\frac{kc_k}{k-1},\frac{2q\lceil(k+1)/2\rceil}{(k+1)(k-1)}\right).
$$

## 2. Activación

Completamos el grafo de incidencia hasta que cada cara tenga q vecinos, añadiendo a cada plaza vacante un bloque nuevo con una posición de par asignada a esa cara y las otras $C-1$ asignadas a caras nuevas. Iterar indefinidamente. Sólo para las decisiones de empaquetamiento, los bloques auxiliares utilizan las mismas estrellas abstractas, sin ninguna condición de realización. Las bolas arbóreas lo siguen siendo.

Cada bloque se activa en un instante uniforme en $[0,1]$ y recorre las posiciones en una permutación uniforme. Elige la primera estrella con todas sus caras libres, si existe, y ocupa esas caras definitivamente. Tiempos y órdenes son todos independientes. Al final conservamos sólo elecciones de bloques originales. Ni siquiera podría repetirse la misma fila, pues ello repetiría caras.

Hay a lo sumo $[C(q-1)]^j$ caminos de j pasos entre bloques vecinos por alguna cara, partiendo de una raíz. Para imponer tiempos estrictamente decrecientes desde la raíz y a lo sumo T en todo el camino, la probabilidad por camino es a lo sumo $T^{j+1}/(j+1)!$ (cero al repetir). Con $T=1$ resulta que cada decisión requiere casi seguramente una exploración finita de activaciones anteriores. En una bola arbórea de radio $2h$ podemos copiar estos datos desde el árbol infinito birregular de grados $C,q$, asignando pares de forma compatible desde la raíz. La probabilidad de elegir estrella antes de T cambia a lo sumo en
$$
                    [C(q-1)]^h T^{h+1}/(h+1)!,                  \tag{1}
$$
pues sin tal cadena de longitud h las exploraciones son idénticas. La asignación de pares en cada bloque del árbol no afecta a la ley en la raíz por simetría de los pares y de las ramas.

## 3. Probabilidades en el árbol

Separar una cara y considerar una de sus ramas, en la que el bloque vecino ve esa cara libre al activarse. Sea $X(t)$ la probabilidad de que el bloque no haya propuesto usarla hasta t. Para el cálculo en la raíz sin activar, cada cara adyacente sigue libre con probabilidad $y=X(t)^{q-1}$. En efecto, la primera propuesta que llega desde cualquiera de las otras $q-1$ ramas es el primer consumo real, porque hasta entonces las decisiones coinciden con las tomadas por separado. Son independientes las propuestas hipotéticas de ramas distintas. También lo son las disponibilidades en distintas caras de la raíz.

Condicionando en activación en t, la probabilidad de éxito por inclusión-exclusión es
$$
 R(y)=\sum_{j=1}^{k+1}(-1)^{j+1}\binom{k+1}j y^{C-\binom{k+1-j}2}.
$$
Es creciente por acoplamiento de las caras disponibles. Por simetría el consumo de una cara concreta tiene probabilidad $kR(y)/C$. Forzándola libre esta probabilidad se divide por y. Esto reproduce la rama separada, así que integrando sobre el instante de activación, para $X>0$,
$$
 X'(t)=-\frac{2R(X^{q-1})}{(k+1)X^{q-1}},\qquad X(0)=1.
$$
Aquí X es continua porque el tiempo es uniforme. La probabilidad de éxito de la raíz hasta T es por tanto $\int_0^T R(X^{q-1})dt=(k+1)(1-X(T)^q)/(2q)$. Para conseguir $1-X^q=z=A+.001$ basta que
$$
         \frac{k+1}{2q}\int_{1-z}^1 \frac{ds}{R(s^{1-1/q})}< T.             \tag{2}
$$
Sólo necesitamos la ecuación en el tramo anterior a alcanzar el objetivo positivo $X^q=1-z$.

## 4. Márgenes

Se usa $T=\min(1,U/q)$ y $h=3CU$. [El verificador](../../experiments/719/reloj.py), ejecutado con `python3 -O experiments/719/reloj.py`, da la siguiente cota estricta para el miembro izquierdo de (2) dividido por T.

| k | U | h | cota |
|----|----|-----|------|
|4|4|120|.889|
|5|4|180|.853|
|6|4|252|.980|
|7|6|504|.886|
|8|7|756|.966|
|9|7|945|.914|
|10|8|1320|.922|

Se suman 256 rectángulos de extremo izquierdo, redondeando cada potencia hacia abajo a millonésimas por comparación de enteros, evaluando R exactamente y redondeando su inverso hacia arriba a millonésimas. Para $q\ge U$ basta sustituir la potencia por s y A por su primer argumento. El código toma como U el techo del mayorante así obtenido para el tiempo multiplicado por q. Para $2\le q<U$ comprueba cada entero por separado.

El mismo programa verifica $U(CU)^h/(h+1)!<10^{-6}$, con lo que (1) es menor que $10^{-6}/q$. Sumando sólo sobre las buenas raíces y tomando esperanzas, el miembro izquierdo de la meta de §1 es al menos
$$
 (1-10^{-4})(A+.001-2\cdot10^{-6}/(k+1))>1.001 A,
$$
pues $A\le.6$. No se obtiene aquí un argumento para bloques con muchos ciclos cortos o para familias arbitrarias de filas.

## 5. Extensión a todo k mayor

Para $k\ge11$ vale la misma conclusión modificando los márgenes del §1 a $N\le(1+.001/k)CB/q$ y una fracción buena al menos $1-.001/k$. Sirven
$$
 U=\lceil(k+1)(5/3)^k\rceil,\qquad h=3CU.
$$
El interés se sitúa antes del [régimen general conocido](pendiente.md). No se necesita ya una tabla.

Sea $w=(2q)^{-1/(k-1)}$. Elegir cada cara activa independientemente con probabilidad $1-w$ y añadir una cara por fila descubierta cuesta en media a lo sumo
$$
 (1-w)N+(k+1)Bw^k\le (1+.001/k)(1-w+w/k)CB/q.
$$
Así en §1 podemos tomar $A=\min(kc_k/(k-1),k/(k-1)-w)$, con factor $1+.001/k$. Poner $z=A+.01/k$ y $v=1-z$. Se tiene $v\ge.60$ usando $c_k\le1/3+(2/3)^{10}$ y $v\ge w-1.01/(k-1)$. Por lo tanto
$$
       (k-1)\log(1/v)\le D:=\log(2q)+1.01/v,
$$
pues $\log(w/v)\le(w-v)/v$.

El recuento de estrellas disponibles tiene esperanza $(k+1)y^k$ y segundo momento igual a esa esperanza por $1+ky^{k-1}$, pues dos estrellas comparten una cara. Por Cauchy,
$$
        R(y)\ge\frac{(k+1)y^k}{1+ky^{k-1}}.
$$

Para $a=k/(q(k-1))\le.55$, el tiempo de (2) queda acotado por
$$
 \frac1{2q}\int_v^1(s^{-k(1-1/q)}+k/s)\,ds
 \le \frac{e^{1.01/v}}{k-1}\frac{e^{-aD}}{1-a}
       +\frac{1.1D}{2q}.                                        \tag{3}
$$
En efecto $k(1-1/q)-1=(k-1)(1-a)$. La función $e^{-aD}/(1-a)$ decrece en $0\le a\le.55$ para $D\ge\log4+1.01$.

* Para $q=2$, $v>.769$, $a\ge.5$. El primer sumando es menor que $.23$ y el segundo menor que $.75$.
* Para $q=3,4$, $v>.710$, $a\ge.25$. El primero es menor que $.29$. El segundo es menor que $.60$ por descenso de $(\log t+1.01/.710)/t$ para $t\ge6$.
* Para $q\ge5$, sustituir la fracción exponencial por uno. El primero es menor que $.54$ y el segundo menor que $.44$.

El tiempo es además menor que $U/q$ usando $R(y)\ge y^k$ por una sola estrella. Esto prueba (2) con $T=\min(1,U/q)$. En (1) queda a lo sumo $U(e/3)^h/q<10^{-6}/q$ usando $h!\ge(h/e)^h$, $h\ge198U$ y $U\ge12$. La conclusión resulta de
$$
 (1-.001/k)(A+.01/k-2\cdot10^{-6}/(k+1))>(1+.001/k)A.
$$
