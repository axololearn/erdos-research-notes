# Segunda lectura de la obstrucción en grado impar

29 de diciembre de 2026 UTC. Revisé [impares](810/impares.md) y [el código](../experiments/810/odd.cpp) sin recurrir a dictámenes anteriores. No hallé objeción invalidante en la prueba ni en el intervalo numérico. Agrego un criterio complementario.

## 1. Matrices y formas bilineales

* Las $2c$ posiciones en las filas comunes de dos columnas tienen colores distintos porque una coincidencia entre posiciones cruzadas produciría un rectángulo prohibido. La suma fija $d(d-1)$ y el tope entero $(d-1)/2$ fuerzan $m\ge2d+1$, con igualdad en cada intersección si se alcanza. El argumento es simétrico para filas. Fuera de la diagonal elegida, las dos orientaciones de un par no coexisten. Quedan dos huecos por índice y se obtienen las dos primeras identidades.
* $H^\top H=4A^\top A+(m-4d)J=(m+1)I-J$ y lo mismo con los factores al revés. Si $H=I-D+K$, al restar los dos productos se obtiene dos veces el conmutador, que por tanto se anula en característica cero. Las ecuaciones enteras resultantes son las que se reducen después. La recurrencia dentro de un ciclo compara el valor de desplazamiento $t+1$ en x y en $x-1$, dado el desplazamiento $t-1$ constante. De los dos valores iniciales se obtienen ambos tipos de paridad. En cuatro o más vértices de longitud par la cuerda diametral no es hueco, de modo que K no se podría anular en ella.
* La hipótesis de multiplicidad par para todos los largos mayores que tres implica un número impar de triángulos y $m-r\equiv2\pmod4$, por lo que $r\equiv1\pmod4$. En el espacio de los constantes por ciclo la métrica racional diagonal tiene determinante $\prod l_i$. Separar los unos da la clase cuadrática de $\prod l_i/m$. En la parte ortogonal, la restricción tiene cuadrado $-mI$ y la contribución de su determinante es un cuadrado porque $(r-1)/2$ es par. En el autoespacio para menos uno, cada ciclo múltiplo de tres da un bloque de determinante $3q^2$ con la base de períodos indicada. Su número es impar porque todas las demás longitudes contribuyen por pares. El cuadrado del operador es allí $-(m-3)I$. Los dos resultados obligan a que $m/3$ y $(m-3)/3$ sean cuadrados enteros positivos consecutivos, imposible. El paso de racional a entero se justifica multiplicando por nueve y usando que un cuadrado racional que es entero tiene raíz entera si se elige la raíz racional positiva.
* Para una longitud máxima de multiplicidad impar hay un número impar b de ciclos de largo múltiplo de ella. La periodicidad sobre cada uno exige por separado $z^l=1$ para las dos soluciones, pues son linealmente independientes. Su suma por ciclo es cero y su métrica es bilineal, con las entradas fuera de la diagonal iguales a l. La condición $p>m$ basta para no degenerar y asegura característica impar. Para $a\ne0$ el polinomio que anula T tiene raíces distintas y la semejanza con $-T^\top$ fuerza multiplicidades iguales como enteros, no sólo una igualdad de trazas en el cuerpo. El determinante de GT tiene clase $(-1)^b(-a)^b=a^b$, de donde a ha de ser cuadrado incluso cuando b no vale uno. Si a es cero no se necesita diagonalizar.

## 2. Control del intervalo

Ejecuté

    clang++ -O3 -std=c++17 -Wall -Wextra experiments/810/odd.cpp -o /tmp/778odd
    /tmp/778odd

Resultaron 624974998 pares, primo máximo 8704699 y máximo de diez primos probados por largo. Hay 24998 valores de m desde once a 99999 en pasos de cuatro. Para cada uno hay $(m-3)/2$ largos impares de cinco a m. La suma da $24998\cdot25001=624974998$. El inicio del bucle en m respeta ambos residuos impares de L y conserva la condición $m\ge L$.

La criba no rebasa el entero de 32 bits ni en el incremento final de los múltiplos. El primer candidato a primo es estrictamente mayor que 100001 y todos cumplen $p\equiv1\pmod L$. Los factores distintos de L se obtienen al dividir por completo cada factor encontrado. La prueba de orden descarta todos los divisores propios posibles. Las actualizaciones de u,v se ejecutan antes de saltar exponentes no coprimos. El corte tras t mayor que 96 y el límite de primos podrían provocar salida sin resolver, pero nunca descartar un sobreviviente por sí solos. Cada producto usa enteros de 64 bits y la resta de m más uno se normaliza con una sola suma de p porque $p>m+1$. Se incluye cero entre los cuadrados y basta medio sistema de residuos por simetría. El índice de escritura de la compactación nunca es mayor que el de la lectura actual, que se hace por valor. El tamaño cambia sólo tras terminar el bucle.

## 3. Otra restricción de congruencias

Se puede trabajar primero sobre $K=\mathbb Q(\zeta)$ con $\zeta$ primitiva de orden L. La misma cuenta de determinantes en el autoespacio bilineal, válida en característica cero, da que
$$
              (\lambda-1)^2-4q=y^2\quad\text{en }K,\qquad
 \lambda=\zeta+\zeta^{-1},\quad q=(m+1)/4.
$$
Como $m\ge11$, este discriminante es negativo en toda inmersión compleja. Por tanto $u=(\lambda-1+y)/2$ verifica $u+\bar u=\lambda-1$ y $u\bar u=q$, y es entero algebraico por la ecuación mónica correspondiente. Además
$$
           \lambda-1=\frac{1+\zeta^3}{\zeta(1+\zeta)}
$$
es unidad. Para $j=1,3$ el elemento $1-\zeta^j$ es no nulo y su conjugado por el automorfismo de elevar la raíz a su cuadrado es $(1-\zeta^j)(1+\zeta^j)$. Así $1+\zeta^j$ tiene norma uno.

Luego para todo primo r que divida q y sea coprimo con L se exige $-1\notin\langle r\rangle$ en las unidades módulo L. Para justificar la reducción sin presuponer una base integral, el discriminante de la base de potencias de $\zeta$ no es múltiplo de r porque el ciclotómico divide $X^L-1$, separable módulo r. Las coordenadas de cualquier entero algebraico de K en esa base tienen denominadores primos con r por inversión de la matriz de trazas, pues las trazas contra los elementos de la base son enteras. Se puede evaluar módulo r enviando $\zeta$ a una raíz del ciclotómico en la clausura finita. Si $r^j\equiv-1\pmod L$, la conjugación compleja se convierte en la potencia $r^j$ en esa reducción. De $u\bar u=0$ reducido se seguiría que ambos se anulan, imposible por la unidad de su suma. Esto complementa el test finito, sin reemplazarlo ni decidir todos los impares.
