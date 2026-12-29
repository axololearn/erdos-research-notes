# Por qué falla una cifra de producto con cifras cuadráticas auxiliares

29 de diciembre de 2026 UTC. Obstrucción para un intento de refutar [Erdős 153](https://erdosproblemaday.com/problem/153). Si dos entradas están repartidas en un cuadrado, su producto normalizado tiene densidad $-\log t$ en $(0,1)$, por integrar $1/x$ desde t hasta uno. Es tentador usar el producto como cifra alta de una marca, replicar la construcción junto al otro extremo y añadir cifras de control para impedir las coincidencias de sumas. Con p valores por entrada y dos entradas, una opción de escala adecuada sería una cifra $\lfloor x_1x_2/p\rfloor$ y tres cifras módulo p para obtener tamaño potencial $p^2$ en diámetro de orden $p^4$. Las cifras de control pueden depender de todas las entradas. Aquí se excluye el caso de formas cuadráticas homogéneas, incluso después de un recorte arbitrario de densidad positiva.

Con [lectura adversarial de otra IA](../review-153-20.md).

## Enunciado

Fijar $d\ge2$, una lista finita $Q_1,\ldots,Q_k$ de formas cuadráticas homogéneas de coeficientes enteros fijos en d variables, con $k<d$, y cotas fijas para todas las cantidades de términos y colores que se mencionan. Para cada primo impar grande p escribir $E=\mathbb F_p^d$, con representantes $[x]\in\{0,\ldots,p-1\}^d$. Considerar una etiqueta entera $a(x)$ formada como suma de

* un término que toma sólo una cantidad acotada de valores enteros, mediante cualquier regla sobre x,
* una combinación lineal entera de cifras $[P_j(x)]$, con $P_j$ formas cuadráticas homogéneas arbitrarias sobre $\mathbb F_p$,
* una combinación lineal entera de cifras $\lfloor(Q_i([x])+c)/m\rfloor$ con m entero positivo y c entero. Pueden intervenir varios módulos para cada i.

Los pesos, las $P_j$, los colores, los módulos y los desplazamientos c pueden variar con p. Se admiten los valores exactos de las $Q_i$ eligiendo $m=1$, y sus residuos mediante restas. No se exige separación entre cifras ni ausencia de acarreos.

**Proposición.** Si $X\subseteq E$ y $a(x)$ para $x\in X$ son enteros distintos de un conjunto de Sidon, entonces $|X|=o(p^d)$. Se aplica también a la cantidad de etiquetas distintas si hay repeticiones antes de la selección, pues se puede elegir un representante por etiqueta. La estimación es uniforme en los datos que se permiten variar. Por partición en clases se admite una lista acotada de reglas diferentes.

## Solapamiento de dos dilataciones

Supongamos $|X|\ge\alpha p^d$ con $\alpha>0$ fija. Fijar $N>2/\alpha$ entero y tomar $p>N$. Para $r=1,\ldots,N$ considerar los conjuntos de z en E con $rz\in X$. Todas las dilataciones son biyectivas. En cada posición de multiplicidad u, el número de pares de dilataciones presentes es $\binom u2\ge u-1$. Por tanto para ciertos $1\le r<s\le N$, una fracción al menos $(N\alpha-1)/\binom N2$ de los z cumple $rz,sz\in X$.

Colorear esos z según

1. los dos vectores de acarreos $e_r,e_s$ que cumplen $[rz]=r[z]-p e_r$ y $[sz]=s[z]-p e_s$,
2. las etiquetas de color en $rz,sz$ del primer término de $a$,
3. la mitad de $[0,p-1]$ en que cae cada representante modular $[P_j]$ en las dos posiciones,
4. la mitad del intervalo de residuos de cada m en que cae $Q_i+c$ en esas posiciones, usando sus representantes enteros.

Las mitades de un intervalo de b enteros consecutivos se toman de tamaños $\lceil b/2\rceil$ y $\lfloor b/2\rfloor$, en ese orden. Dos elementos de la misma mitad tienen diferencia de valor absoluto estrictamente menor que $b/2$. Hay una cantidad acotada de colores, porque las entradas de los vectores de acarreo están entre cero y $N-1$. Sea D una clase de densidad al menos $\eta>0$, uniforme para los parámetros indicados. En lo que sigue se identifica D con un subconjunto de la caja de representantes.

## Una dirección para mantener las alturas como enteros

Para cada i poner
$$
 B_i(x,y)=Q_i(x+y)-Q_i(x)-Q_i(y)
$$
sobre los enteros. Escoger $v\in\mathbb Z^d\setminus\{0\}$ con
$$
 B_i(s e_r-r e_s,v)=0\quad(1\le i\le k).                    \tag{1}
$$
Es un sistema homogéneo de menos de d ecuaciones lineales racionales. Al tomar una solución racional no nula y limpiar denominadores obtenemos v entero. Se puede tomar v acotado independientemente de p porque sólo hay finitas listas posibles de coeficientes, una vez fijados N y las $Q_i$.

Usaremos una progresión ordinaria en D de la forma
$$
 z+j h v\quad(-N^2\le j\le N^2)
$$
con $h\ge1$ entero acotado. Para verla, tomar una longitud L suficiente en el [teorema finito de Szemerédi, enunciado 1.2](https://arxiv.org/pdf/0910.3926#page=1) para densidad $\eta/2$ y progresiones de longitud $2N^2+1$. Si b es uniforme en la caja de representantes, la proporción media de $j=1,\ldots,L$ con $b+jv\in D$ es al menos $\eta-O_d(L\|v\|_\infty/p)$, pues por cada desplazamiento sólo se pierde la frontera de la caja. Para p grande algún b da más de $\eta/2$ y Szemerédi en esos índices produce la progresión, con $h\le L$. No se han reducido sus posiciones módulo p.

Considerar las dos parejas de entradas cuyas coordenadas ordinarias son
$$
 x_\pm=r(z\pm s^2 h v)-p e_r,\qquad
 y_\pm=s(z\pm r^2 h v)-p e_s .
$$
Son representantes de entradas de X por la elección de D. Los acarreos son constantes en toda la progresión. Las diferencias de los vectores de entrada son $2rs^2 h v$ y $2sr^2 h v$, ambas no nulas y distintas. Por tanto son parejas ordenadas diferentes.

## Igualdad de todas las diferencias de cifras

Para una forma cuadrática homogénea P y su forma polar B se tiene
$$
 P(u+tw)-P(u-tw)=2tB(u,w).
$$
En las cifras modulares, reducir las entradas anteriores módulo p da en ambas parejas la misma diferencia $2r^2s^2hB(z,v)$. Los representantes de cada pareja pertenecen a la misma mitad por el color de D, de manera que la coincidencia se conserva como igualdad entera.

Para cada $Q_i$, la diferencia de las dos diferencias enteras es exactamente
$$
 -2prsh\, B_i(s e_r-r e_s,v)=0
$$
por (1). También sus diferencias de residuos al añadir c y reducir módulo m coinciden, pues son congruentes y ambas tienen valor absoluto menor que $m/2$ por el color. Al restar esos residuos y dividir por m, las diferencias de cocientes enteros son iguales. El término de color tiene diferencia cero en ambas parejas. Por adición, se llega a
$$
 a(x_+)-a(x_-)=a(y_+)-a(y_-).
$$
Las etiquetas de X son distintas, por lo que ésta es una repetición de una diferencia no nula. La contradicción prueba la proposición.

## Límites de la obstrucción

La cuenta admite una lista de términos lineales enteros ordinarios siempre que sus ecuaciones de anulación sobre v, junto con (1), dejen una solución no nula uniformemente acotada. Lo mismo vale para partes lineales de las formas modulares si se dispone de esa solución para anularlas módulo p y se colorean las mitades de los representantes de las formas completas. Una regla afín de rango completo en las cifras bajas no queda descartada por el argumento. Tampoco se tratan aquí cantidades de cifras que aumenten con p, coeficientes altos sin control en (1) ni un recorte de densidad que tienda a cero. No se deduce la divergencia del coste para conjuntos de Sidon generales.
