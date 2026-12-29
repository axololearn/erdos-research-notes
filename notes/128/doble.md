# Repetir la separación en dos capas independientes

29 de diciembre de 2026 UTC. Candidata para el caso de cintura impar al menos siete. Sea
$$
 k=12+8\sqrt2,\qquad 4k=48+32\sqrt2=93.2548\ldots
$$
En todo grafo simple de n vértices sin triángulos ni pentágonos existen $0\le z_i\le1$ de suma $n/2$ con
$$
 Q_G(z)=\sum_{ij\in E(G)}z_i z_j\le n^2/(4k).
$$
En particular hay $\lfloor n/2\rfloor$ vértices con esa cota. Disminuir la masa hasta el piso y ajustar dos coordenadas fraccionarias cada vez en dirección $(1,-1)$. Por concavidad en esa dirección hay un extremo que no aumenta el coste. No se deduce la misma cota para el techo.

Los [antecedentes](frontera.md) dan denominador 90 sin restricciones adicionales y 98, valor óptimo, en casos especiales. Tomo de [ToskElCalcetin](https://erdosproblemaday.com/submission/3gp8t7) la primera separación, las partes complementarias y el promedio de grados de vecindades. El cambio consiste en separar de nuevo las capas dentro del resto, con un término lineal libre en ese promedio, y controlar la densidad que queda entre las dos elecciones de masa. Una verificación polinómica exacta se detalla al final.

## 1. La primera separación e inducción

El caso vacío es inmediato. Sea D el grado máximo, A la vecindad de un vértice que lo tiene y J el conjunto de vértices alcanzados desde él en dos pasos, permitiendo volver al inicial. A y J son independientes y disjuntos. Cualquier fallo daría un paseo cerrado impar de longitud a lo sumo cinco y por tanto un ciclo impar de longitud a lo sumo cinco. No hay aristas desde A al resto C. Si $D=0$ o alguna de A, J tiene tamaño al menos $n/2$, ya está. En otro caso poner
$$
 c=|C|,\quad H=G[C],\quad q=(n/2-D)/c,\quad p=1-q,\quad
 y=D/c,\quad e=|E(H)|/c^2 .
$$
Aquí $0<p,q<1$. Dentro de H normalizar masas y costes dividiendo por c y $c^2$, respectivamente. Para un vector $\xi$ de masa q y coste f en H tomar A completo más $\xi$, o bien J completo más $1-\xi$. Los costes divididos por $c^2$ son f y a lo sumo $f+py-e$. En efecto cada vértice de C tiene a lo sumo $D-\deg_H(i)$ vecinos en J. Al expandir el producto complementario se cancelan los términos lineales de las aristas de H. Basta por tanto conseguir
$$
 f\le (q+y)^2/k+(e-py)_+. \tag{1}
$$

Por inducción en H existe media parte de coste a lo sumo $1/(4k)$. Si $q\le1/2$, multiplicar sus coordenadas por $2q$ y se obtiene (1). En adelante $0<p<1/2$ y $s=1-2p$. Llamar w a la más barata de esa media parte y su complemento. Tomar $\xi=s+(1-s)w$. Su coste exacto es
$$
 se+(1-s)Q_H(w)/c^2-s(1-s)Q_H(1-w)/c^2
 \le se+p^2/k. \tag{2}
$$
Cuando se emplea $Q_H$ sin reescalar se indica explícitamente el divisor.

## 2. Dónde es necesario mejorar (2)

Suponer que (1) falla para todo vector admisible. Al minimizar su lado derecho sobre $y\ge0$, el mínimo está en $d=e/p$ o en $0\le y_0=kp/2-q<d$, o bien en cero si $y_0<0$. El valor en cero excede e, imposible. En el caso interior, la diferencia entre el valor mínimo y (2) crece con e con pendiente $2p$. Ya en $e=py_0$ es positiva, pues multiplicada por $k/p$ vale
$$
 k\bigl[sq+p\bigl(k(4p-1)/4-1/k\bigr)\bigr].
$$
El corchete es $1-(3+k/4+1/k)p+(2+k)p^2$. Su discriminante es negativo, pues $23<k<24$.

De modo que es suficiente refutar el fallo para el objetivo
$$
 B=(q+d)^2/k,\qquad z=B-se,\qquad 0\le z<p^2/k .
$$
En efecto, $(q+d)^2\ge4qd$ y $4q\ge kps$, esta última por el discriminante nulo del cuadrático $4(1-p)-kp(1-2p)$. La cota estricta viene de (2). Así
$$
 d^2+(2q-kps)d+s<0,\qquad 2/k<1/(kp)<d<kps<3. \tag{3}
$$
Esto da $2z<ep$ y $B<e$. Escribir $u=(e-B)/p>0$.

## 3. El vértice y sus dos capas en H

Sea $a=2e$, $\lambda=5z/p$. Para un vértice de H, sea h su grado dividido por c y S la suma de los grados de sus vecinos dividida por $c^2$. Elegirlo de modo que
$$
 S\ge ah+(h-a)^2-\lambda(h-a). \tag{4}
$$
Las medias de ambos lados son iguales a la media de los grados normalizados al cuadrado, porque la media de h es a. En particular $h>0$.

La primera capa I de vecinos es independiente. Si $h\ge p$, retirar de I la proporción $p/h$ dejando el resto del grafo completo. Sale $f=e-pS/h\le B$. En efecto al restar $uh$ al lado derecho de (4) queda
$$
 (h-a-2z/p)^2+az/p-4z^2/p^2\ge0
$$
por $2z<ep$. Por tanto $h<p$. Definir
$$
 r=p-h,\qquad U=q-h,\qquad M=\max(U/2,U-B/u).
$$
La segunda capa L, con masa b, es independiente y disjunta de I. Tampoco hay aristas entre I y el resto R. Es la misma separación de §1 dentro de H. Si $b\ge q$ el coste puede ser cero. En otro caso la masa $l=1-h-b$ de R supera r. Llamar E al coste interior de R. Como I es independiente, el coste total fuera de I es $e-S$. Tomando todo L y la proporción $1-r/l$ de R se obtiene
$$
 B<(1-r/l)(e-S-rE/l)
 \quad\Longrightarrow\quad
 e-S>B+r(B+E)/l. \tag{5}
$$

Afirmo que $(B+E)/l\ge B/M$.

* Si $b\le p$, entonces $l\ge U$. Tomar I completo y la proporción $U/l$ de R. Esto cuesta $EU^2/l^2>B$, luego $(B+E)/l\ge2B/U$.
* Si $b\ge p$, quitar la proporción $p/b$ de L del grafo entero. El coste $e-p(e-E)/b>B$ obliga a $E>e-ub=u(l-l_0)$, donde $l_0=U-B/u$ y $l\le U$. Para $l\le l_0$ basta $E\ge0$. Para $l>l_0$ se tiene $(B+E)/l>u+(B-ul_0)/l$. Si el coeficiente de $1/l$ es no negativo, sustituir l por U da $2B/U$. Si es negativo, $l_0>0$ y sustituir l por $l_0$ da $B/l_0$.

## 4. El último cálculo

Sustituir (4) en (5) y usar la afirmación da
$$
 z+(a-h)^2+\lambda(a-h)-ar+rB/M<0. \tag{6}
$$
Poner
$$
 x=r/p,\quad T=2d-1+x,\quad V=(1-p+d)^2,\quad
 Z=V-kspd,\quad W=kpd-V,\quad
 F=Z(1+5T)+kp^2(T^2-2dx).
$$
Tenemos $a-h=pT$, $V=kB$, $W=kpu>0$, $Z=kz$. El lado izquierdo de (6) multiplicado por k es $F+rV/M$. Ahora se usa la comprobación exacta siguiente en el paralelepípedo
$$
 0\le p\le1/2,\quad 0\le d\le3,\quad 0\le x\le1,\quad 23.31\le k\le23.32 .
$$
El valor declarado de k está dentro por elevación al cuadrado. Al menos una de las siguientes alternativas se cumple en cada punto.

1. $Z-p^2\ge0$.
2. $F\ge0$.
3. $FU+2rV\ge0$ y además se cumple una de $2pV-WU\ge0$ o $F(WU-pV)+rVW\ge0$.

La primera contradice (3) y la segunda (6). Para la tercera, si $2pV\ge WU$, entonces $M=U/2$ y se aplica la primera desigualdad de 3. De lo contrario $M=(WU-pV)/W$ y se aplica la última. En ambos casos contradicen (6).

## 5. Verificación de las alternativas

El programa [certifica.py](../../experiments/128/certifica.py), ejecutable con Python 3 sin dependencias, da 58 hojas con profundidad máxima 15. Trabaja con enteros exactos. En cada polinomio sustituye $p=P/2$, $d=3D$, $x=X$, $k=(2331+K)/100$, multiplicando por un denominador común positivo. Convierte cada monomio de exponente j en una coordenada al grado máximo n en esa coordenada mediante los coeficientes $\binom{i}j/\binom n j$ para $i\ge j$ y cero antes. La identidad correspondiente se comprueba por el binomio tras extraer la potencia j. Se multiplica por un múltiplo común de los denominadores por cada una de las cuatro coordenadas.

Al ser no negativas las bases de Bernstein, un polinomio se declara no negativo sólo si todos sus coeficientes son no negativos. Si aún no se cumple la disyunción se biseca el intervalo de una coordenada en el orden cíclico P,D,D,P,X. Se toman para las dos mitades el borde izquierdo y el derecho en orden inverso de la sucesión de promedios adyacentes, elevando ambas listas al mismo denominador $2^n$. Esta es la subdivisión de de Casteljau en el punto medio y se obtiene también por el binomio. El programa exige certificar ambas mitades y aborta si la profundidad excede 65. La variable K permanece libre en el intervalo indicado, sin subdivisión.

Una [segunda implementación](../../experiments/128/control_doble.py) comprueba los mismos polinomios por interpolación racional en cada caja. Con grado común da 53 hojas y profundidad 15. El [dictamen](../review-128-doble.md) explica la diferencia y [estabilidad](estabilidad.md) mejora el denominador a 93.26.
