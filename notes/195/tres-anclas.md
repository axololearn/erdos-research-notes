# Tres anclas para una proporción positiva de dobles invertidos

29 de diciembre de 2026 UTC. Refuerzo de [dobles](dobles.md) para [Erdős 195](https://erdosproblemaday.com/problem/195). El agente revisor del 600 sugirió los pesos según la paridad en la franja superior y la compensación por sumas parciales en las demás. El revisor y el autor de la nota de dobles propusieron a la vez la propagación de parejas vecinas. Se detalla aquí la demostración para su contraste.

**Teorema.** En el enunciado de [dobles](dobles.md) bastan las anclas $0,1,2$ y la inversión obtenida usa una de ellas. En la consecuencia para m etiquetas consecutivas del prefijo se puede usar $c\lfloor m/3\rfloor N$ parejas y $N-2\le y-e\le3N$. La constante absoluta positiva puede cambiar.

Basta volver a demostrar las estimaciones (2) con $e=0$ y (3) de la primera sección de esa nota. Conservamos las notaciones $R,N$ y la hipótesis de que hay $o(N)$ valores y excepcionales. En la franja $2N\le j<6N$ consideramos los movimientos
$$
 E_e(j)=2j-e\quad(2N\le j<3N,\quad e=0,1,2),\qquad
 C(j)=\lceil2j/3\rceil\quad(3N\le j<6N).
$$
Para C se toma $e=j\bmod 3$ y $y=(j+2e)/3$. Entonces $3y-2e=j$ y $2y-e=C(j)$. Por (1) de dobles, salvo $o(N)$ índices y un número acotado de efectos de borde, cada movimiento aumenta débilmente R.

## 1. Pesos

Escribir $s=j/N$. Distinguir las tres franjas
$$
 J_0=[4,6),\qquad J_1=[8/3,4),\qquad J_2=[2,8/3).
$$
En $J_k$ poner $b=(3/2)^k s/10$, de modo que $0.4\le b<0.6$. La masa asignada a j será $w_k(j,b)/j$. La función $w_k$ es periódica en j de período $2^{k+1}$, y se define por
$$
\begin{aligned}
 w_0(2i,b)&=2-b,& w_0(2i+1,b)&=b,\\
 w_k(2i,b)&=\tfrac23\big(w_{k-1}(3i,b)+w_{k-1}(3i-1,b)\big),&
 w_k(2i+1,b)&=\tfrac23 w_{k-1}(3i+1,b).
\end{aligned}
$$
La recurrencia da exactamente las densidades de llegada de C. En efecto, un destino par $2i$ tiene los dos orígenes $3i,3i-1$ y uno impar $2i+1$ tiene el origen $3i+1$. El cociente destino sobre origen es $2/3+O(1/N)$. Los orígenes de $J_1$ están en $J_0$ y los de $J_2$ en $J_1$, salvo un número acotado de extremos. En cada paso el parámetro b cambia en $O(1/N)$.

Para $2\le s<3$ sólo hay $k=1,2$. Dividir el numerador $w_k(j,b)$ en tres partes. Dar a $E_1$ la parte $p=(2/3)^k b=s/10$, a $E_2$ la parte L y a $E_0$ la parte D. La tabla muestra los valores **multiplicados por $3^k$**. El índice i es el residuo de j módulo $2^{k+1}$.

| k | i | $3^k w_k$ | $3^k L$ | $3^k D$ |
|---|---|---|---|---|
| 1 | 0 | 4 | 1 | $3-2b$ |
| 1 | 1 | $2b$ | 0 | 0 |
| 1 | 2 | 4 | $3-2b$ | 1 |
| 1 | 3 | $4-2b$ | $2-2b$ | $2-2b$ |
| 2 | 0 | $16-4b$ | $7-4b$ | $9-4b$ |
| 2 | 1 | $4b$ | 0 | 0 |
| 2 | 2 | $16-4b$ | $9-4b$ | $7-4b$ |
| 2 | 3 | 8 | 2 | $6-4b$ |
| 2 | 4 | $8+4b$ | 3 | 5 |
| 2 | 5 | $8-4b$ | $4-4b$ | $4-4b$ |
| 2 | 6 | $8+4b$ | 5 | 3 |
| 2 | 7 | 8 | $6-4b$ | 2 |

Sustituyendo se comprueba $L_i+D_i+p=w_k(i,b)$ y $D_i+L_{i+1}=1-p$ para b fijo, con índices cíclicos. Así llega a $2j-1$ una masa de $p/j$ y a $2j$ una de $(1-p)/j+O(1/N^2)$. Son precisamente las masas prescritas en $J_0$ con ese error, pues el parámetro del destino es $2p+O(1/N)$. En los puntos a distancia acotada de un extremo de franja o de su imagen, en particular de $s=16/3$ por el cambio de k al cruzar $s=8/3$, basta el error $O(1/N)$ por punto. Todas las partes utilizadas son de tamaño acotado por debajo por una constante positiva antes de dividir por j, salvo las dos entradas cero de cada período.

Multiplicar las diferencias de rango destino menos origen por las masas correspondientes de cada flecha y sumar. La diferencia total de masas entrantes y salientes en valor absoluto sumado sobre los sitios es $O(1/N)$ por lo anterior. El total ponderado de los descensos de rango es $o(1)$ por la escasez de excepciones. Por tanto
$$
       \sum_{j\to j'\ \text{de masa positiva}} |R(j')-R(j)|=o(N). \tag{7}
$$
Aquí entran todos los movimientos C, todos los $E_1$ y los $E_0,E_2$ de los índices con $i\ne1$.

## 2. Propagación de parejas vecinas

Partir de $(j,j+1)$ dentro de la franja. Aplicar sólo flechas de masa positiva. Si coinciden los destinos, detener. Si no, hacer que sigan siendo vecinos.

* En C se produce coincidencia exactamente para $j\equiv2\bmod3$ y en los otros dos casos quedan vecinos.
* En E, cuando ambas filas tienen todas sus salidas, usar $E_0$ a la izquierda y $E_2$ a la derecha para llegar a $2j$. Si la primera sólo permite $E_1$, usarlo y aplicar $E_2$ en la segunda. Si la segunda sólo permite $E_1$, aplicar $E_0$ en la primera. Las dos restricciones no pueden aparecer a la vez dentro de la misma franja.

Fijar K pasos. Se descartan $O_K(1)$ orígenes cerca de los bordes, de forma que en los pasos considerados ambos índices tengan la franja indicada por el itinerario continuo de $j/N$ bajo la rotación B de dobles. Para justificarlo se divide el dominio por las preimágenes de los extremos de las franjas y de 3 bajo las primeras K iteraciones. En cada intervalo se siguen aplicaciones de pendientes $2,2/3$, con error de redondeo acotado en cada paso. Quedan a distancia $O_K(1/N)$ del itinerario continuo. Cada aplicación continua parcial tiene pendiente positiva fija, así que las exclusiones de índices enteros cerca de sus extremos suman $O_K(1)$.

En cada intervalo restante, al fijar inicialmente el residuo de j módulo 8, se pierde al menos un tercio de las parejas supervivientes en cada paso C, salvo errores de redondeo en la cuenta. En efecto, tras n pasos, de los cuales l son C, en cada clase inicial módulo $8\cdot3^l$ que sobrevive el menor índice actual es una función afín de j de pendiente $2^n/3^l$. Esto vale al empezar. Su residuo módulo 8 está fijado, así que la regla de E es constante en la clase. En C, al dividir la clase en tres módulo $8\cdot3^{l+1}$, el índice actual cambia en incrementos de $8\cdot2^n$, coprimos con tres. Una subclase se funde y en las otras dos la regla afín queda determinada, probando la inducción.

Como E nunca se aplica dos veces seguidas, tras K pasos sobreviven a lo sumo
$$
              4N(2/3)^{\lfloor K/2\rfloor}+O_K(1)
$$
parejas. El error acumulado en las que se fundieron se controla por suma telescópica en las dos trayectorias hasta coincidir. Cada flecha interviene a lo sumo $O_K(1)$ veces, pues el grado de entrada es acotado. Por (7) la suma de esos errores es $o_K(N)$. Primero haciendo crecer N y después K, y usando el error trivial uno en las supervivientes, se obtiene (3) de dobles.

Finalmente, en la primera línea de (2) de dobles basta cambiar $2y-1$ por $2y$ usando (3) y la estimación (7) para $E_1$. La segunda con $e=0$ procede de (7) en $j=3y$. Las secciones 2 a 4 de [dobles](dobles.md) se aplican ahora sin cambios. Esto termina el refuerzo.

La [lectura independiente](../review-195-tres-anclas.md) señaló la excepción de $16/3$ ya incluida arriba. [P195Weights](../../lean/Erdos/P195Weights.lean) verifica las identidades y el soporte de la tabla para b racional en el intervalo abierto entre cero y uno.
