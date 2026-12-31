# Lectura del cambio de dos coordenadas

31 diciembre UTC. [Laplaciano](25/laplaciano.md) §§1–3 sin objeción. Las cuatro esquinas tienen la misma ley marginal, y al invertir ambas coordenadas se conservan las dos muestras independientes. En el último caso el certificado de v sobrevive en y puesto que la coordenada k no se consulta. Eso permite usar el presupuesto de la franja. Los bloques redondeados siguen por debajo del pago elegido para cada q y la suma geométrica da la escala indicada cuando el exponente está estrictamente entre cero y dos.

## Refuerzo sin niveles

Numerar los certificados en orden y escribir R(x) para el índice del primero observado, infinito en los negativos. Poner u igual a cero en los negativos y $B=\mathbb E u^2$. Usar en **todos** los x
$$
    A(x)=\sum_i w_i\Pr(R(x^i)<R(x)\mid x).
$$
En los negativos A coincide con el valor absoluto de la expresión que se estima. En los positivos basta acotar esta última por u.

En la cuenta del segundo momento de A se pide $R(y),R(z)<R(x)$. Por ello $i\in C(y)$ y $k\in C(z)$. La diagonal, las dos cargas cruzadas y la carga en v cuando se tocan ambos índices cuestan en total a lo sumo $4B$ igual que en el texto. Fuera de las cruzadas, $k\notin C(y)$ e $i\notin C(z)$, luego $R(v)\le\min(R(y),R(z))<R(x)$, lo que exige que el primer certificado de v toque i o k.

Si toca sólo i, se tiene estrictamente $R(v)<R(z)$, pues $i\notin C(z)$ y un mismo índice daría la misma lista. Fijar v, i y la sustitución que lleva a z. Sumar sobre k y su sustitución cuesta a lo sumo $u(z)$ por $k\in C(z)$. Invirtiendo el paso en i y sumando en i con la restricción de orden estricto se obtiene la cota $\mathbb E[u(z)A(z)]$. Lo mismo en la otra dirección, dando
$$
       \|A\|_2^2\le4B+2\sqrt B\|A\|_2,\qquad
       \|\mathcal Lf\|_2^2\le(7+2\sqrt5)B.
$$
No se ha acotado el segundo momento por una suma de normas según la escala. El precio adicional del último caso queda absorbido por el mismo segundo momento de la variable de descensos.

## Adenda de constante cuatro y P25Rank

Lectura de §5 favorable. Los movimientos de una sola coordenada incluyen una identidad por coordenada de modo que la cuenta de cada peso de certificado es completa. Si un movimiento desciende, el certificado recién encontrado tiene que usar su coordenada, también cuando se comparan dos desplazamientos con la misma coordenada. En ausencia de cargos cruzados no puede haber igualdad de rangos, porque los conjuntos de coordenadas certificadas serían idénticos. La conmutación permite entonces cargar al menos una bajada. El producto se suma sobre desplazamientos con sus pesos después de trasladar el origen a lo largo del movimiento correspondiente. La cancelación de los términos mixtos deja tres veces la segunda norma al cuadrado del gasto. En la parte negativa este cuadrado controla toda la contribución porque allí el gasto es cero. Agregar el presupuesto de los positivos da cuatro. Duplicar átomos no cambia el rango ni las coordenadas necesarias del certificado, y las sumas sobre medidas finitas son continuas incluso en el borde.

Leí las siete declaraciones de P25Rank sin recompilar. same, out y back son exactamente los datos anteriores al cargo. Los tres lemas de signo corresponden. square admite también peso cero, cost usa la biyección en x, matrix recorre pares ordenados sin excluir diagonal, y spent tiene el factor tres. La interpretación final para el laplaciano queda correctamente externa.
