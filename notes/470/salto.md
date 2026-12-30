# Los saltos grandes seguidos por primos de tamaños próximos

30 de diciembre UTC. Esta continuación de [los intervalos](ocho.md) no exige que el siguiente primo sea menor que la franja ya construida. Introduce una restricción sobre el resto de los primos.

**Proposición.** Pongamos $m=1155=3\cdot5\cdot7\cdot11$, $N=p_1\cdots p_t$ con primos distintos en orden creciente, $P=p_1\ge10^6$, $p_t\le2P$, $n=mN$. Si n es abundante e impar y su exceso $E=\sigma(n)-2n$ satisface $E\ge3700P$, entonces es suma de divisores propios distintos.

Esta afirmación deja abierta en particular la banda de excesos menores. El salto desde 11 puede ser mucho mayor que $\sigma(m)=2304$. La condición de abundancia impone a su vez límites al tamaño de P por la escasez asintótica de primos en $[P,2P]$.

## 1. Una franja con los divisores del primer nivel

Para m los divisores propios tienen suma 1149. Las sumas de subconjuntos cubren de 0 a 1149 salvo 2 y 1147. Se verifica comenzando con el conjunto que sólo contiene cero y, para cada divisor en orden, tomando su unión con el trasladado por ese divisor. Los quince divisores son 1, 3, 5, 7, 11, 15, 21, 33, 35, 55, 77, 105, 165, 231 y 385. Al incluir m los huecos de 0 a 2304 son 2, 1147, los enteros de 1150 a 1154, 1157 y 2302. En particular están disponibles todos los múltiplos de tres de 0 a 2304 **excepto 1152**. Esta excepción se detectó en la revisión de la primera versión.

Por abundancia,
$$
  1-\frac tP\le \prod_{i=1}^t\frac{p_i}{p_i+1}<\frac{384}{385},
  \qquad t>P/385 .
$$
Pongamos $Q=p_t-P$, de modo que $3(t-2)\le Q\le P$ ya que en seis enteros consecutivos a lo sumo dos son primos mayores que tres. Sean
$$
  g=\gcd(Q,p_3-p_2,\ldots,p_{t-1}-p_2),\quad
  h=\lceil 19Q/(20(t-2))\rceil,\qquad b=h+\lceil (2P+1000)/Q\rceil.
$$
Se cumplen $g\le380$, $h\le375$ y $b\le375$. En efecto $g$ es par y $g(t-3)\le Q$, luego $g<386$. En los casos 382 y 384 no es múltiplo de cinco. Entre los $1+\lfloor Q/g\rfloor$ elementos que a lo sumo tiene la progresión de paso g desde $p_2$ en ese tramo, al menos uno de cada cinco sería múltiplo de cinco. Se tendría $t-2\le 4(1+P/382)/5+1$, imposible. Para b basta evaluar
$$
           19Q/(20(t-2))+(2P+1000)/Q+2
$$
en ambos extremos de $[3(t-2),P]$ por convexidad. Allí es menor que 375 en virtud de $t>P/385$ y $P\ge 10^6$.

En el grupo cíclico de orden $Q/g$ consideremos $A=\{(p_i-p_2)/g:2\le i<t\}$. Tiene $t-2$ elementos, contiene cero y genera el grupo. Su suma h veces es todo el grupo. En efecto si el estabilizador H de $hA$ fuera propio, por el [teorema de Kneser](https://www.sfu.ca/~mdevos/notes/comb_numb/notes6.pdf) aplicado en el cociente se tendría
$$
  |hA|\ge h(|A+H|-|H|)+|H|.
$$
Si A toca al menos tres clases, la diferencia del paréntesis es al menos $2|A|/3$, imposible pues $g\ge2$. Tampoco puede tocar una sola por generación y presencia del cero.

Supongamos que toca exactamente dos clases y que $j=[G:H]$, siendo G el grupo cíclico anterior. La misma desigualdad da $j\ge h+2$ porque la suma no llena el grupo. Los $t-2$ primos interiores pertenecen a dos progresiones de paso $d=gj\ge1.9Q/(t-2)$. Como $t-2\le2(1+Q/d)$, se deduce $d\le2Q/(t-4)<780$. Existe un primo $\ell$ entre 3, 5, 7 y 11 que no divide d, ya que su producto es 1155. En cada progresión, una posición de cada $\ell$ es múltiplo de $\ell$ y queda excluida. Por tanto
$$
 t-2\le 2\left(\frac{10}{11}(1+Q/d)+1\right)
 \le \frac{200}{209}(t-2)+4<t-2 ,
$$
donde se usó $t>10^6/385$. Así se justifica la reducción del número de sumandos h.

Para cada entero $z$ de $[hQ,hQ+2P+1000]$ congruente con $h(p_2-P)$ módulo g, la conclusión anterior permite elegir con repetición h primos interiores cuya suma de incrementos $p_i-P$ es congruente con z módulo Q. Esta suma está entre 0 y $hQ$. Añadimos b primos de los extremos, usando tantas copias de $p_t$ como indique la diferencia dividida por Q y completando con copias de P. Obtenemos una suma de $h+b$ primos igual a $(h+b)P+z$. Las multiplicidades son a lo sumo 375 para cada primo.

Con cada $p_i$ se dispone de los divisores $a p_i$ para todo divisor a de m. Por la comprobación inicial podemos realizar tres veces la suma construida. Son admisibles para cada multiplicidad todos los incrementos del 0 al 8 y el incremento de 385. La primera opción da una multiplicidad a lo sumo 383 y la segunda entre 385 y 760. En ambos casos se elige directamente la representación del coeficiente total en cada primo, evitando el hueco de 1152.

Al añadir el intervalo de 3 a 1146 de los divisores de m, los valores sucesivos de z producen intervalos contiguos o solapados, pues $3g\le1140$. Su unión comienza en
$$
        L\le3+3((h+b)P+hQ+g-1)\le3700P
$$
y tiene longitud al menos $1144+3(2P+1000-2(g-1))>6P$. Se usan los incrementos de 0 a 8 en los primeros cien primos, de paso $3p_i\le6P$. La longitud crece en al menos $2400P$ y permite entonces para cada uno de los demás primos el incremento opcional de 385, pues $1155p_i\le2310P$. El intervalo sigue comenzando en L y su longitud supera $1155(t-100)p_2$.

## 2. Niveles superiores

La longitud disponible ya supera $2p_1 p_2$ por $1155(t-100)>2P$. Para cada divisor propio d de N compuesto podemos añadir el bloque de valores obtenidos con $ad$ para $a\mid m$. Con longitud previa al menos $2d$ se pueden usar todos los divisores propios de m en el bloque, pues las sumas tienen hueco máximo dos. Con longitud previa al menos $6d$ podemos usar también md, ya que la longitud crece primero en $1149d$.

El primer d es $p_1p_2$. Se deja su término md para después de añadir los divisores propios del segundo bloque de dos primos. Este segundo d es a lo sumo cuatro veces el primero. Con ambos intervalos disponibles ya se pueden añadir los dos términos pendientes, primero el menor y después el mayor. Todos los demás bloques de dos primos se pueden completar directamente.

Se sigue en orden creciente del valor de d. Para $d$ de tres primos, todos los bloques de dos han aportado al menos $2304\binom t2 P^2>6(2P)^3$. Para d con $4\le j\le t-1$ factores se consideran todos los divisores de N obtenidos al quitar a d dos primos y añadir uno de los que no estaban en d. Son distintos y están entre $d/(4P)$ y $2d/P$, de modo que sus bloques ya se incorporaron. La aportación total es al menos
$$
          \frac{2304}{4P}\binom j2(t-j)d\ge \frac{2304}{4P}6(t-4)d>6d .
$$
El mínimo de $\binom j2(t-j)$ en ese intervalo se alcanza en un extremo, como se ve por el cociente de valores sucesivos.

Para el bloque de N sólo se requieren los divisores propios de m. Ya se dispone de longitud $>2N$ sólo con los bloques de $N/p_i$, por $2304t/(2P)>2$. Al incorporar todos los bloques a partir del de $p_1p_2$ se añadió a la longitud del intervalo la suma de **todos** los divisores propios de n salvo los de los niveles cero y uno. La suma de estos dos niveles es
$$
                   2304(1+\sum_i p_i)\le2304(1+2Pt)<1155N=n ,
$$
pues $t\le P+1$ y $N\ge P^3$. El extremo superior supera por tanto a $\sigma(n)-n-n=E$. Si $E\ge3700P$ está en la franja obtenida. El complemento de los divisores usados suma n.

## Comprobación de que el caso se presenta

[Programa de control](../../experiments/470/salto.py). Tomar los primos consecutivos desde 1000003 hasta 1036249, incluidos los extremos, da 2648 primos y con la semilla un entero de 52857 bits. Se comprueban exactamente las hipótesis, incluida la cota inferior sobre el exceso. Justo antes del último primo todavía hay déficit. Al tratarse de un producto libre de cuadrados, eliminar el mayor primo deja el mayor cociente de suma de divisores entre número que se obtiene al quitar un primo. Por tanto todos sus divisores propios son deficientes. [Salida](../../experiments/470/salto.txt).
