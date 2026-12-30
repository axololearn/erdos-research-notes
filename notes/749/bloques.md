# Diferencias compartidas en progresiones de escalas

30 de diciembre de 2026 UTC. [Problema 749 y comparación bibliográfica](frontera.md). Se estudia el intento de construir un conjunto denso en la escala de raíz tomando sucesivos bloques de Sidon, o bloques con pocas coincidencias de diferencias a distancias intermedias. El obstáculo afectará a las sumas entre bloques separados por una potencia del tamaño.

## Alternativa

Sea A un conjunto de enteros no negativos con $r_A\le g$ contando pares ordenados y $\liminf A(X)/\sqrt X>0$, donde $A(X)=|A\cap[0,X]|$. Fijar una base entera R suficientemente grande en función de esos datos, un número $0<\eta<1/2$ y dos enteros $k,l\ge2$. Para H entero grande escribir
$$
   I=\{i:H^{1+\eta}\le R^i\le H^{2-\eta}\},\qquad
   B_i=A\cap(R^{i-1},R^i],\quad
   D_i(d)=|\{x:x,x+d\in B_i\}|.
$$
Sea $J=|I|\asymp\log H$. Hay un $c>0$ tal que para cada $C>0$ fijo se cumple una de las siguientes opciones para H suficientemente grande.

1. $\sum_{i\in I}\sum_{d=1}^H D_i(d)^2>C H J$.
2. Hay $\gg_{C}J^2 H^2$ pares de progresiones de longitudes k y l respectivamente
$$
        i_0+u h\in I,\qquad d_0+v s\in[1,H]
        \quad(0\le u<k,\quad0\le v<l)
$$
con $h\gg_C J$, $s\gg_C H$, de modo que
$$
                D_{i_0+u h}(d_0+v s)\ge1
                \quad\text{para todo }u,v.                         \tag{1}
$$
Los símbolos de comparación pueden depender también de los parámetros fijos y del crecimiento de A. En cada una de las dos direcciones el incremento es positivo. Podemos exigir además $d_0\gg_C H$. El mismo c se usará en la prueba para la cantidad de parejas necesaria por bloque.

En particular, si se usan bloques con multiplicidad de diferencias acotada, la segunda alternativa se obtiene directamente contando el soporte. No es necesario pedir la primera cota de energía para ese caso. Más generalmente, si para k y l fijos no existen configuraciones con ambos pasos proporcionales a través de una sucesión de H, en ella el cociente de la primera suma por $H J$ tiende a infinito.

## Prueba

Para todo X grande hay constantes $a,b>0$ con $a\sqrt X\le A(X)\le b\sqrt X$, por la hipótesis y porque $A(X)^2\le g(2X+1)$. Para R grande $\lvert B_i\rvert\ge a\sqrt{R^i}/2$. Con $X=R^i$ dividir $(0,X]$ en $\lceil X/H\rceil$ intervalos de largo a lo sumo H. El número de parejas distintas dentro de los mismos intervalos da por Cauchy
$$
    \sum_{1\le d\le H}D_i(d)
    \ \ge\ \tfrac12\left(\frac{|B_i|^2}{\lceil X/H\rceil}-|B_i|\right)
    \ \ge\ cH
$$
con $c=a^2/32$ y H grande. En efecto $\sqrt X\le H^{1-\eta/2}$. Si falla la primera opción, el conjunto de entradas no nulas de la matriz de $D_i(d)$ ocupa al menos $c^2 HJ/C$ por Cauchy. Una cota uniforme de las entradas también implica densidad positiva sin apelar a sus cuadrados.

Recordemos por qué para longitud k fija toda parte de densidad $\delta>0$ en un intervalo de m enteros contiene $\gg_{\delta,k}m^2$ progresiones de longitud k. Tomar L fijo del teorema de Szemerédi para densidad $\delta/4$ y longitud k. Para cada paso entero $1\le h\le\delta m/(8L)$, dividir cada clase módulo h consecutivamente en grupos de L y descartar los grupos finales incompletos. Estos cuestan a lo sumo $Lh$ posiciones. Hay $\gg_{\delta,L}m$ grupos de densidad al menos $\delta/4$, cada uno con una progresión. Cada progresión obtenida puede corresponder a lo sumo a L pasos h, pues su paso es $jh$ con $1\le j<L$, y para h dado a un solo grupo. Esto demuestra el recuento citado.

Una fracción positiva de los d tiene sección de índices de densidad positiva. Por el recuento hay $\gg HJ^2$ incidencias entre esos d y progresiones de índices. Como sólo hay $O(J^2)$ progresiones, $\gg J^2$ de ellas tienen una fracción positiva de los d comunes. Aplicar de nuevo el recuento, esta vez con l en la coordenada d. Se obtienen $\gg J^2 H^2$ pares. Eliminar los de $h<\rho J$ o $s<\rho H$ o $d_0<\rho H$ cuesta $O(\rho J^2H^2)$ para $\rho>0$ fijo y H grande. Elegirlo suficientemente pequeño prueba (1).

Para dos bloques distintos elegidos y una diferencia común d, si los testigos son $x,x+d$ e $y,y+d$, se tiene $x+(y+d)=(x+d)+y$. Son dos representaciones sin orden diferentes. En particular, para $\gg J^2$ progresiones de índices hay $\gg H$ diferencias comunes, y por cada par fijo de sus bloques esas diferencias producen $\gg_g H$ sumas distintas con dos representaciones. En efecto una suma fija tiene a lo sumo $g^2$ pares de representaciones ordenadas y éstos determinan d al especificar en primer lugar el sumando del bloque menor. Ello descarta estrategias que exijan inyectividad entre cualesquiera bloques de escalas tan separadas y que a la vez tengan multiplicidad interna de diferencias acotada.

## Por qué la concentración sigue siendo posible localmente

Para un primo impar p sea $S=\{2p j+(j^2\bmod p):0\le j<p\}$ usando restos usuales. S es de Sidon, pues la igualdad de sumas fija la suma de índices al dividir entre $2p$ y la suma de cuadrados módulo p. Queda determinado el producto y por ello la pareja de raíces módulo p. Sus puntos son menores que $2p^2$ y están separados por más de p.

En $B=S+4p^2 S$ hay $p^2$ elementos dentro de $[0,8p^4]$ y cada suma ordenada tiene multiplicidad a lo sumo cuatro al separar las dos cifras sin acarreo. Para $H=p^3$ las diferencias positivas hasta H se producen dentro de la misma copia de S. Por tanto sólo hay $p(p-1)/2$ diferencias de ese rango y cada una ocurre p veces. La energía corta dividida por H es $(p-1)/2$. La misma concentración del soporte vale para $p^{2+\delta}\le H\le p^3$ con $0<\delta<1$. Así la cota global de sumas en un bloque denso no obliga por sí sola a la dispersión que usa el argumento. Esta familia finita tampoco prueba que sea posible pegar los bloques en un único conjunto con tope constante.

El [test finito](../../experiments/749/producto.py) comprueba todos los pares ordenados en ocho de esos productos, para los primos de 3 a 23. [Valores reproducibles](../../experiments/749/producto.txt). La [lectura adversarial](../review-749-bloques.md) cubre la prueba en papel, sin formalización de la aplicación de Szemerédi.
