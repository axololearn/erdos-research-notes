# 243 · La forma entera y sus vectores de longitud uno

30 de diciembre UTC. [Antecedentes](frontera.md). Segunda vía. Se supone la racionalidad y se suprime un prefijo de modo que la suma restante sea $u/v\in(0,1)$. Añadir por delante $v-u$ copias del término v. Seguimos llamando $a_i$ a la lista, que suma uno en recíprocos. No se impone orden en el prefijo artificial. Usar los estados de [rachas](rachas.md) con $D_1=C_1=1$ y poner
$$
  R_i=\sum_{\ell\ge i}1/a_\ell,\qquad p_i=a_i-1/R_i=C_{i+1}/C_i>0.
$$
Los $p_i$ tienden a uno y $\log C_i=o(i)$.

## 1. Descomposición integral

Para enteros x con soporte finito usar
$$
 Q(x)=\sum a_i x_i^2-\left(\sum x_i\right)^2,\quad
 z_i=\sum_{\ell\ge i}x_\ell,\quad t_i=z_i-a_i z_{i+1}/p_i .
$$
Entonces
$$
 Q(x)=\sum_i p_i t_i^2 .
$$
En efecto $p_1=a_1-1$ y $p_{i+1}+a_i^2/p_i=a_i+a_{i+1}$. Son las entradas diagonales en la base z. Las entradas vecinas valen $-a_i$. El cambio de x a z es integral e invertible. Por tanto el determinante de la restricción al prefijo de longitud j es $C_{j+1}$. Para todo i,
$$
                p_i t_i-a_{i-1} t_{i-1}\in\mathbb Z,                 \tag{1}
$$
omitiendo el término anterior en $i=1$. Es una coordenada de la matriz de Q en la base z multiplicada por z.

## 2. Criterio de longitud uno

Sea j el último índice de x y k el primero con $t_k\ne0$. Si $k<j$,
$$
                  Q(x)\ge 1/p_k+p_j,                              \tag{2}
$$
pues $p_k t_k$ es entero no nulo por (1), y $t_j=z_j=x_j$. Para j bastante grande esto supera uno, uniformemente en k por la acotación de los pivotes.

Así, si $Q(x)=1$ y j es grande, sólo puede quedar $k=j$. Necesariamente $|x_j|=1$ y $p_j=1$. Por tanto $C_{j+1}=C_j$ y la recurrencia de Sylvester vale desde j si todos los pivotes posteriores distan menos de uno de la unidad. De hecho $1/R_j=a_j-1$ es entero y por inducción $p_i$ es entero igual a uno, $1/R_{i+1}=a_i(a_i-1)$.

En este caso, cambiando el signo, $z_j=1$ y $z_i=a_i z_{i+1}/p_i$ para $i<j$. Como $a_i/p_i=R_i/R_{i+1}$, esto equivale a
$$
               x_j=1,\qquad x_i=(a_j-1)/a_i \quad(i<j).
$$
Recíprocamente $p_j=1$ y la divisibilidad de $a_j-1$ por todos los $a_i$ anteriores producen ese vector. Para una lista de Sylvester eventual se puede elegir un comienzo de cola ya en la recurrencia, con primera suma $1/v$, y completar por $v-1$ copias de v. Entonces existen estos vectores en todos los índices de la cola. Es importante poder elegir el prefijo, pues completar $1/2$ por dos copias de $1/4$ daría una divisibilidad imposible en la cola de Sylvester que comienza por tres.

Este argumento proporciona una reformulación. Bastaría forzar vectores enteros de longitud uno con último índice arbitrariamente grande para alguna de las compleciones de cualquier lista racional. No se conoce ese paso. El crecimiento subexponencial del determinante por sí solo no lo da.

## 3. Dos extremos y el obstáculo de la matriz general

Si $Q(x)=2$ y el primer y último índice no nulo de t son k y j, distintos y ambos grandes, entonces $p_k t_k=\pm1$, $t_j=\pm1$ y
$$
   \sum_{k<i<j}p_i t_i^2=2-1/p_k-p_j=o(1)
$$
al crecer k. En particular, para índices adyacentes $j=k+1$, se necesita
$$
          C_k+C_{k+2}=2 C_{k+1},\qquad
          a_k C_k\equiv\pm C_k\pmod{C_{k+1}}.
$$
La segunda condición se lee en $C_{k+1}t_k=C_{k+1}z_k-a_k C_k z_{k+1}$. No se puede omitir la condición precisa sobre la diagonal. La matriz de tamaño j con diagonal dos y vecinos $-1$ tiene menores $i+1$ y pivotes $1+1/i$ pero sólo representa números pares. La igualdad entre las diagonales y sumas de módulos de los vecinos interiores se cumple en ese ejemplo. Hay que explotar además el crecimiento de los vecinos o la condición de la primera fila.
