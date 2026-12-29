# Una obstrucción por longitudes de ciclos en grado impar

29 de diciembre de 2026 UTC. Resultado parcial para la [variante de coloraciones perfectas](perfectas.md) de [Erdős 810](fuentes.md). Se estudia la igualdad en la cota impar de [Gyárfás, Sárközy y Wagner](https://doi.org/10.1016/j.disc.2026.115005). Su [resumen](https://eurekamag.com/research/102/778/102778796.php) registra también los valores exactos en grados tres, cinco y siete.

**Teorema.** Sea d impar, $d\ge5$. Si $f(d)=m=2d+1$, existe un entero impar $5\le L\le m$ con la propiedad siguiente. Para **cada** primo $p>m$ con $L\mid p-1$ y **cada** elemento z de orden L en $\mathbb F_p^\times$, el número
$$
                       (1-z-z^{-1})^2-(m+1)                               \tag{1}
$$
es un cuadrado en $\mathbb F_p$, contando el cero.

**Corolario asistido por ordenador.** Para todo d impar entre 5 y 49 999 se tiene $f(d)\ge 2d+2$.

El criterio es general. La verificación finita del corolario no prueba la misma desigualdad para todos los grados impares.

## 1. Matriz y huecos

En una coloración perfecta de grado impar d, dos columnas con c filas comunes consumen $2c$ colores distintos en esas filas. Por tanto $c\le(d-1)/2$. La suma de c sobre las demás columnas para una columna fija vale $d(d-1)$ y así $m\ge 2d+1$. En la igualdad, todas las parejas alcanzan el máximo. Lo mismo se cumple para las filas.

Poner un color en la diagonal y escribir A para la matriz de incidencia cero-uno. Para $i\ne j$ puede estar presente a lo sumo una de las posiciones $(i,j),(j,i)$. Escribir D para la matriz de las parejas en que faltan ambas. El grafo D es 2-regular, pues cada índice tiene $d-1$ entradas y $d-1$ salidas fuera de la diagonal. Con I la identidad y J la matriz de unos,
$$
 A+A^\top=I+J-D,\qquad
 A^\top A=AA^\top=\tfrac{d+1}2 I+\tfrac{d-1}2 J .
$$
Se deduce que $H=2A-J$ es normal, con $H^\top H=(m+1)I-J$. Escribir $K=A-A^\top$. Como $H=I-D+K$, la normalidad implica que D conmuta con K. Se obtiene
$$
 K^\top=-K,\qquad K{\bf 1}=0,\qquad DK=KD,\qquad
 K^2=J-(m+1)I+(I-D)^2.                                                    \tag{2}
$$

Todos los ciclos de D son impares. En efecto, dentro de una componente de longitud l indexada cíclicamente, los valores $K_{x,x+t}$ son constantes en x para cada t. Para $t=0,1$ son cero. De la conmutación en $(x,x+t)$ se obtiene
$$
 K_{x-1,x+t}-K_{x,x+t+1}=K_{x,x+t-1}-K_{x+1,x+t}.
$$
La constancia para $t-1$ da la de $t+1$. Si l fuese par, las posiciones opuestas tendrían entradas cero por antisimetría, imposible porque $l\ge4$ y las posiciones opuestas no son huecos.

## 2. Por qué alguna longitud mayor que tres tiene multiplicidad impar

Usaremos el hecho siguiente sobre un subespacio de dimensión $2s$ con producto bilineal simétrico no degenerado de matriz G. Si un operador T es antisimétrico respecto de G y $T^2=-h I$ con h racional positivo, entonces
$$
                             \det(G)h^s
$$
es un cuadrado racional, trabajando en una base racional. En efecto $\det T=h^s$ por las multiplicidades iguales de las raíces complejas conjugadas. La matriz $GT$ es antisimétrica y por ello su determinante es un cuadrado. Esta última propiedad en cualquier cuerpo de característica distinta de dos se obtiene separando por congruencia un bloque de dos por dos con diagonal nula y entradas opuestas. Si la forma es degenerada, el determinante cero también es cuadrado.

Sean $l_1,\ldots,l_r$ las longitudes de las componentes. Hay un número impar de componentes porque m es impar. Si todas las longitudes mayores que tres ocurriesen con multiplicidad par, la longitud tres ocurriría un número impar de veces. En tal caso
$$
         \prod l_i=3\cdot(\text{cuadrado}),\qquad
         m-r=\sum_i(l_i-1)\equiv2\pmod4 .
$$
Como $m=2d+1\equiv3\pmod4$, resulta $r\equiv1\pmod4$.

En el espacio U de vectores constantes en cada ciclo, D actúa como 2. Este es todo el espacio propio para 2, por la recurrencia de segundo orden alrededor de cada ciclo. K preserva U y su intersección V con el ortogonal del vector de unos. En U el determinante del producto escalar en la base de indicadores es $\prod l_i$. Al separar la recta de los unos, de norma al cuadrado m, el determinante en V es $\prod l_i/m$ salvo un factor cuadrado racional no nulo. Por (2), en V se tiene $K^2=-m I$. Como $(r-1)/2$ es par, el hecho anterior implica que $3/m$ es un cuadrado racional y por tanto $m/3$ es el cuadrado de un entero. Aquí se puede usar que si $3m$ es un cuadrado entero su raíz es múltiplo de tres.

Ahora considerar el espacio propio para $-1$ de D. La ecuación de recurrencia da exactamente los vectores de período tres y suma cero por período en los ciclos de longitud múltiplo de tres, y cero en los otros ciclos. En un ciclo de longitud $3q$ usar los dos vectores con períodos $(1,-1,0)$ y $(0,1,-1)$. El determinante de la métrica en ese bloque es $3q^2$. El número de bloques es impar por la suposición sobre multiplicidades. En este espacio (2) da $K^2=-(m-3)I$. Luego $3(m-3)$ es un cuadrado, de donde $(m-3)/3$ también es un cuadrado entero. Dos cuadrados enteros positivos no difieren en uno. Esta contradicción termina el paso.

## 3. Un test por reducción módulo un primo

Elegir la mayor longitud $L\ge5$ con multiplicidad impar. El número b de ciclos de longitud múltiplo de L es impar, incluidos los de longitudes mayores, cada una con multiplicidad par.

Tomar p y z como en el teorema y poner $\lambda=z+z^{-1}$. En el cuerpo finito se conserva (2). En un ciclo de longitud l, la recurrencia
$$
                      v_{t-1}+v_{t+1}=\lambda v_t
$$
tiene las dos soluciones independientes $z^t,z^{-t}$. Sobre el ciclo hay que imponer periodicidad de período l. Ambas soluciones sobreviven exactamente si $L\mid l$, y en otro caso no hay soluciones no nulas. El espacio propio E de D para $\lambda$ tiene dimensión $2b$. Los vectores indicados en cada ciclo tienen suma cero y matriz de producto escalar bilineal
$$
                        \begin{pmatrix}0&l\\l&0\end{pmatrix}
$$
por suma geométrica, pues $z^2\ne1$. Como $p>m$, la matriz G de la métrica en E es no singular y su determinante es $(-1)^b$ por un cuadrado no nulo.

K preserva E. Su restricción T satisface $T^2=a I$, con a dado por (1), y $GT$ es antisimétrica. Si $a=0$ la conclusión ya vale. Si no, sobre una clausura algebraica T es diagonalizable con raíces $\pm\sqrt a$. Son igualmente frecuentes porque $T^\top=-GTG^{-1}$, de modo que $\det T=(-a)^b$. El determinante de $GT$ es así $a^b$ por un cuadrado no nulo y debe ser un cuadrado. Como b es impar, a es un cuadrado en el cuerpo de partida. Esto prueba el criterio.

## 4. Cálculo finito

[odd.cpp](../../experiments/810/odd.cpp) recorre los enteros impares L de cinco a 99 999. Para cada uno empieza con todos los $m\equiv3\bmod4$ entre $\max(11,L)$ y 100 000. Usa una criba de Eratóstenes para enumerar primos p de la forma $1+kL$ mayores que 100 001. Halla una raíz z de orden L comprobando $z^L=1$ y $z^{L/q}\ne1$ para cada divisor primo q de L. Prueba algunas potencias $z^t$ con t coprimo con L. Para cada potencia forma (1) para todos los m aún pendientes y descarta únicamente los m para los que el valor no figura en la tabla de cuadrados módulo p. La tabla incluye cero y se obtiene elevando al cuadrado desde 0 hasta $(p-1)/2$. Los topes de búsqueda no se usan para certificar un descarte. Si queda un solo par sin refutar el programa falla.

La matriz de residuos se indexa por un valor entre cero y $p-1$. Las operaciones modulares usan enteros con signo de 64 bits para los productos. El mayor cuadrado intermedio está acotado por $(2\cdot 40\,000\,000)^2<2^{63}$. En el filtrado de candidatos se sobreescribe un prefijo de la lista de m ya leída, sin cambiar su tamaño hasta el final de cada pasada.

~~~sh
c++ -std=c++17 -O3 experiments/810/odd.cpp -o /tmp/ep810-odd
/tmp/ep810-odd
~~~

Se descartaron 624 974 998 parejas. El mayor primo usado fue 8 704 699 y en ninguna longitud hicieron falta más de diez primos. Para todo d en el corolario se ha excluido $m=2d+1$, y la cota previa para grado impar completa la prueba.
