# Ningún prefijo de la segunda semirrecta admite cobertura arbitraria

29 de diciembre de 2026 UTC. Obstrucción para la [estrategia de empalme](empalme.md) del problema [195](https://erdosproblemaday.com/problem/195). La [lectura adversarial](../review-195-10.md) propone también el refuerzo que descarta ya 35 índices consecutivos desde cero. La idea de comparar las hojas consecutivas surgió en la [revisión de los momentos](../review-195-9.md). Damos la prueba sin invocar una estimación de momentos. La afirmación concierne al modelo de [las dos colas binarias de Davis](https://github.com/1337isnot1337/solved-conjectures/blob/675654f67f240d08a3d9f348ec715cf3192c9b31/research/erdos-195-signed-monotone-progressions/SPLIT-TAILS.md). No decide la pregunta para una enumeración arbitraria de los enteros.

## Teorema

Sea P un prefijo finito de enteros distintos. Le siguen los enteros no negativos libres en un orden binario T y después los negativos libres en T inverso. Se comparan dos enteros en la primera bifurcación de sus clases módulo potencias de dos, con preferencia independiente en cada nodo. Supongamos que el orden total evita las progresiones aritméticas en orden de cuatro términos, para ambos signos del paso.

1. Si P sólo tiene negativos, no puede contener todos los enteros de $-160$ a $-1$.
2. Para P arbitrario, si P cubre de $-B$ a $-1$ y contiene $a$ términos no negativos, entonces $B<160(a+1)$. En particular la condición E((0)) del empalme es falsa.

## Comparación de dos hojas

En el primer caso, tomar $s=-1-v$ como índice de la etiqueta v y $S=\{s\ge0:-1-s\in P\}$. El árbol de la última cola se transporta por esta biyección a las coordenadas s. La primera cola usa las preferencias opuestas en esas coordenadas. Para todo nodo, E designa su hijo anterior en el orden de la última cola y B su hijo posterior.

Si $x\in E\cap S$, $y\in B\cap S$ y $2x<y$, resulta
$$
                 2y-x\in S\quad\text{o}\quad3y-2x\in S.                 \tag{1}
$$
En efecto, si la etiqueta de y se puso antes que la de x, los índices siguientes $2x-y,3x-2y$ son negativos, están libres y pertenecen a B y E, en ese orden en la primera cola. Si x se puso antes que y, al faltar los dos destinos de (1) éstos quedarían en E y B en ese orden en la segunda cola. En ambos casos se formaría una progresión.

Fijemos $Q=32$. Supongamos que, para algún $L\ge1$, cada hoja módulo Q contiene un elemento de S a lo sumo L y otro al menos $4L$. Numerar las hojas de 1 a 32 por el orden de la segunda cola y llamar $Y_i$ al máximo en la hoja i. Para cualesquiera $i<j$ se tiene
$$
                              Y_i\ge2Y_j-L .                        \tag{2}
$$
Para demostrarlo, trabajar en el nodo donde se separan esas dos hojas. Escribir r para el residuo de la primera y comenzar con $y=Y_j$. Tomar un x de S a lo sumo L en el residuo $2y-r\bmod Q$. Pertenece a E, pues es congruente con r módulo la potencia de dos de los hijos. El primer destino de (1) cae en la hoja r. Si no está en S, el segundo destino está en S, es estrictamente mayor que y y sigue en B. Repetir con ese nuevo y. La finitud obliga a alcanzar el primer destino en algún paso y prueba (2).

## Dos pares de hojas hermanas

En la raíz, E comprende las hojas 1 a 16. El hijo anterior de B comprende las hojas 17 a 24. Usar dentro de él las parejas de hermanas $(17,18)$ y $(23,24)$. Los residuos de dos hermanas difieren en 16 módulo 32. Poner $M=Y_{23}$. Por (2),
$$
                 Y_{18}-L\ge 2^5(M-L),\qquad Y_{18}\ge24M
$$
pues $M\ge4L$.

Para cada residuo r de E y cada una de las parejas, llámense b y $b+16$ sus residuos módulo 32. Tomar **un mismo** índice $x\le L$ en S con $x\equiv 2b-r\pmod{32}$. Para cada y igual al máximo de una de las dos hermanas queda forzado
$$
                               2y-x\in S .                          \tag{3}
$$
En efecto, el otro destino $3y-2x$ tendría el bit de paridad de y pero diferiría de y en el siguiente bit, ya que $y-x$ es impar. Estaría en el hijo posterior de B, en una de las hojas 25 a 32, cuyas máximas son menores que y por (2). Además $3y-2x>y$. Esto excluye el otro destino.

Los dos valores de (3) son congruentes con r módulo 32 y difieren en 32 módulo 64. Por tanto para cada una de las dos clases módulo 64 sobre r hay un valor de S a lo sumo $2M$ por la pareja 23 y 24, y otro al menos $2Y_{18}-L$ por la pareja 17 y 18.

## El descenso y la consecuencia para prefijos mixtos

Si E es la clase e módulo dos, con $e\in\{0,1\}$, pasar a
$$
                  S'=\{t\ge0:e+2t\in S\}.
$$
La ordenación de las etiquetas correspondientes se obtiene restringiendo a $v=(1-e)+2j$ y sustituyendo v por j. El índice local es $t=-1-j$. La restricción conserva las dos semirrectas, el árbol bajo ese hijo, la inversión de las preferencias y la ausencia de progresiones. Las 32 hojas de $S'$ tienen cada una un elemento a lo sumo M y otro al menos $Y_{18}-(L+1)/2\ge4M$. Hemos recuperado la misma hipótesis con $M$ en el papel de L. Pero $|S'|<|S|$, ya que se quitó la clase B, no vacía. Esto contradice el descenso en los naturales. Si P cubriera todos los índices $0,\ldots,159$, la hipótesis inicial valdría con $L=32$, usando los intervalos $[0,31]$ y $[128,159]$.

Para la segunda parte, tomar $q=a+1$. Hay una clase $r\bmod q$, $0\le r<q$, sin términos no negativos de P. La sustitución $r+qj\mapsto j$ preserva la separación de signos. También preserva el carácter binario de los órdenes inducidos aunque q no sea potencia de dos. Si $q=2^h u$ con u impar, dos índices j que se separan en el bit k se envían a etiquetas que se separan en el bit $k+h$. Cada nodo de los índices se envía a un nodo de las etiquetas y sus dos hijos a hijos distintos. Así los órdenes siguen siendo inversos en las dos colas. La progresión en los índices se elevaría a una de etiquetas. Si $B\ge160q$, la clase restringida contendría los 160 negativos iniciales, imposible por la primera parte.

En E((0)) basta fijar una sola demanda de no negativos. El supuesto límite H da $a\le H+1$ para todas las prolongaciones y se puede pedir $B=160(H+2)$. La reducción condicional precedente sigue siendo una implicación válida, pero esa hipótesis no permite construir la enumeración. ∎
