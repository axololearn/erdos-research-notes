# El coste adicional de una meta domina un exponente de sumas y diferencias

30 de diciembre de 2026 UTC. [Erdős 195](https://erdosproblemaday.com/problem/195). Se usa la noción de prefijo y alcanzabilidad de [demora](demora.md), motivada por [8qc3x6, §3](https://erdosproblemaday.com/submission/8qc3x6). Un orden auxiliar es admisible si no presenta en orden ninguna progresión de cuatro enteros con paso no nulo. La flecha $2b-a\to3b-2a$ se añade por cada $a\prec_P b$ en el prefijo P cuando ambos extremos quedan fuera de P. Escribir $D_P(0)$ para el conjunto de puntos alcanzables desde cero por un camino no vacío.

Denotar por $E(P)$ el mínimo número de puntos de $\mathbb Z\setminus(P\cup D_P(0))$ que preceden a cero en un orden admisible con prefijo P. Consideramos sólo prefijos que no contienen cero y que admiten al menos una prolongación admisible con cero en posición finita.

## 1. Resultado

Para variables racionales conjuntamente distribuidas $U,V$ con soporte finito, escribir $h_s=H(U+sV)$ y $h_\infty=H(V)$ con entropía natural. Sea $\sigma$ el supremo de $h_4/\max(h_0,h_1,h_\infty)$ con denominador positivo. Es la constante $\mathrm{SD}(\{0,1,\infty\};4)$ en la notación de [Tao, (1.1)](https://arxiv.org/pdf/2511.15135).

**Proposición.** Para todo $\gamma<\sigma$ hay prefijos de longitud arbitrariamente grande con
$$
        |D_P(0)|\le |P|,\qquad E(P)> |P|^\gamma .
$$
En el grafo inicial todo camino que empieza en cero tiene longitud a lo sumo tres. Se puede tomar en particular $\gamma=467/250=1.868$.

El resultado es una transferencia de la desigualdad de proyecciones al tiempo de entrada. No se afirma optimalidad de 1.868 ni mejora de los exponentes conocidos de sumas y diferencias. La cota de entrada es forzosa incluso para una eventual enumeración con dicho prefijo, pero la prolongación que muestra su finitud es auxiliar.

## 2. Una plantilla de conjuntos

Tomar conjuntos finitos no vacíos $X,Y$ de enteros y otro conjunto $R\subseteq2X-Y$. Sea $w$ un entero. Todos los puntos mencionados en esta frase pertenecen a la clase $1\bmod9$. En esta clase llamar dígito a $(v-1)/9\bmod54$. Los dígitos de $Y,w,X$ deben ser respectivamente $0,1,22$. Pedimos además la condición
$$
       y,y',y''\in Y,\qquad y''=4y'-3y\quad\Longrightarrow\quad y=y'=y''. \tag{1}
$$
Las expresiones con varias letras denotan todas las sumas o diferencias indicadas, y los múltiplos son dilatados. Definir
$$
\begin{aligned}
 P={}&(-2Y,-Y,3Y-2w,2Y-w,3w-2X,R,2w-X),\\
 Q={}&(P,2Y-X,X,\{w\},Y,\{0\}).
\end{aligned}
$$
Cada conjunto constituye un bloque, con una sola copia de cada punto. El orden interno se fijará en §3. Los bloques son disjuntos por las clases y dígitos exhibidos allí.

**Grafo inicial.** En la primera clase módulo nueve, los dos primeros bloques tienen residuos $-2,-1$ y el resto de P residuo 1. Sólo la pareja $(-2y,-y)$ da una flecha desde cero, de destino $y$. Para emitir desde un punto de residuo 1, ambos puntos de P que generan la flecha han de tener residuo 1, por los residuos y el orden de los bloques. Dentro de esa clase, los cinco dígitos de P son
$$
                         52,53,13,44,34 .
$$
En orden, sólo $(52,53)$ y $(13,34)$ pueden tener $2j-i\in\{0,1,22\}\pmod {54}$, con resultados $0,1$ respectivamente. Dos puntos del mismo dígito tampoco sirven. En el primer caso el origen es $4y'-3y$ y si cae en Y, por (1) el destino es $w$. En el segundo caso el origen es $w+2(x-x')$, y si es $w$ el destino es $x=x'$. Por tanto el cono es exactamente $Y\cup\{w\}\cup X$ con las flechas
$$
                 0\to y\to w\to x \qquad (y\in Y,\ x\in X).
$$
Así $|D_P(0)|=|Y|+1+|X|\le |P|=4|Y|+2|X|+|R|$.

**Coste.** Las flechas obligan a colocar todo X antes de $w$ y todo Y después de $w$ pero antes de cero. Si $2x-y\in R$, la progresión $(2x-y,x,y,2y-x)$ obliga además a colocar $2y-x$ antes de $y$. Luego
$$
 E(P)\ \ge\ |\{2y-x:x\in X,\ y\in Y,\ 2x-y\in R\}|.              \tag{2}
$$
La prolongación con Q da $E(P)\le |2Y-X|$. En particular hay igualdad en ambas cuando $R=2X-Y$.

## 3. Prolongación admisible

Se repite el primer nivel de [demora, §4](demora.md) usando el dígito exterior $v+2\bmod9$ en el orden $0,1,3,2$ para Q y $3,2,7,0,5,6,8,1,4$ para la cola. La única pareja excepcional es $-y,0$, con $y$ ya antes de cero. En la clase de dígito exterior tres los órdenes de los dígitos interiores son los siguientes.

~~~
 I   52 53 13 44 34 32 22 1 0
 T   50 32 14 44 49 25 8 52 26 13 40 22 42 20 47 24 7 34 10 37
     38 31 43 16 11 4 2 28 5 29 46 35 23 41 9 36 1 45 19 3 6
     33 39 51 21 53 17 27 15 0 18 30 12 48
~~~

Cada clase terminal usa orden binario por el primer bit de menor peso distinto en la cola y su inverso dentro del prefijo Q. Las progresiones enteramente en esa clase se excluyen por alternancia como en demora. Para paso interior no nulo, [el verificador](../../experiments/195/proyecciones.py) comprueba las siguientes afirmaciones recorriendo los 2862 casos de inicio y paso y las parejas y ternas de I.

* No hay cuatro dígitos en progresión en orden en T ni tres últimos en orden en T con primero en I.
* Para $i,j$ en orden en I, el dígito $3j-2i$ precede en T a $2j-i$ salvo posibles excepciones $(34,1)$ y $(22,0)$. Para $2w-x,w$ el punto siguiente $x$ ya ha aparecido antes de $w$. Para $x,y$ lo mismo vale porque $2y-x$ está en el primer bloque añadido después de P.
* Las únicas ternas en progresión en orden en I son $(52,53,0),(13,34,1),(44,22,0)$. Las dos últimas terminan en las parejas excepcionales. La primera exigiría $y''=4y'-3y$ y por (1) el cuarto punto sería $w$, ya anterior a Y.

Estos pasos excluyen todos los repartos entre prefijo Q y cola. Una progresión de paso no nulo en el nivel examinado siempre tiene dígitos consecutivos distintos. No se usa que 54 sea primo. La tabla se encontró por SAT y se comprueba sin el buscador.

## 4. Transferencia de entropía

Por continuidad se pueden tomar probabilidades racionales y, despejando denominadores, variables enteras. Fijar una ley conjunta con $h_4>\gamma\max(h_0,h_1,h_\infty)$ y denominador positivo en el cociente. Para $m$ múltiplo del denominador común de las probabilidades, considerar todas las palabras de parejas $(u,v)$ con las multiplicidades exactas $m\Pr(U=u,V=v)$. Para $s=0,1,4,\infty$ escribir $W_s$ para las palabras de las proyecciones respectivas. Cada $W_s$ contiene exactamente todas las permutaciones de una de sus palabras, de modo que por el cociente de factoriales
$$
                  \log |W_s|=m h_s+O(\log m).
$$
En particular los vectores de $W_\infty$ tienen la misma norma euclídea.

Sea $L$ un entero mayor que $100(1+\max(|u|,|v|))$ sobre el soporte y $f(z)=\sum_{i=1}^m z_i L^{i-1}$. Usar
$$
 X=1+9(22+54 f(W_0)),\qquad
 Y=1-9\cdot108 f(W_\infty),\qquad w=10,\qquad
 R=1+9(44+108 f(W_1)).
$$
Por linealidad se tiene $R\subseteq2X-Y$. En (1), al quitar las constantes y el factor común, la igualdad de enteros se lee coordenada a coordenada por la elección de L. Como una combinación convexa estricta de dos vectores distintos de igual norma tiene norma menor, $v'=(v''+3v)/4$ fuerza los tres iguales. Esto comprueba (1). La inyectividad de f en los conjuntos usados se ve por la misma reducción módulo L.

Cada pareja de palabras de tipo conjunto prescrito produce $2x-y\in R$ y
$$
                    2y-x=1+9(-22-54f(u+4v)).
$$
La parte derecha de (2) es al menos $|W_4|$. Se concluye al comparar los exponentes de crecimiento con $|P|=4|W_\infty|+2|W_0|+|W_1|$.

## 5. Un ejemplo numérico exacto

Para cada fila $(u,b,c)$ de la tabla añadir peso c a cada una de las parejas $(u,-b),(u,b-u)$, sumando pesos si coinciden.

~~~
 0 -1  5
 0  0  6
 1 -1  5
 1  0 25
 2  0 12
 2  1 13
 3  1  5
~~~

Son $N=142$ unidades. Si $C_s$ es el producto de $j^j$ sobre los tamaños positivos j de las fibras de la proyección s contando multiplicidades, $Nh_s=\log(N^N/C_s)$. El [programa](../../experiments/195/proyecciones.py) comprueba con enteros que $C_s^{467}>C_4^{250}N^{217N}$ para $s=0,1,\infty$. Esto prueba la desigualdad estricta requerida.
