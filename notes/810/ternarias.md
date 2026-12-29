# Alcanzar dos tercios con seis filas por cada cifra ternaria

29 de diciembre de 2026 UTC. Construcción y límites para el [problema rectangular](anchas.md). La versión general con m filas y n columnas permite n colores. Cada color ha de ser un emparejamiento y la presencia de dos de sus entradas obliga a que falte al menos una cruzada.

## 1. Resultado

Para todo múltiplo positivo k de 12 hay una matriz de $3k$ filas y $3^{k/2}$ columnas que cumple estas condiciones, con exactamente dos tercios de sus entradas presentes. Si $m\to\infty$ y $6\log_3 n-m\to\infty$, entonces
$$
                       \frac{B(m,n)}{mn}\longrightarrow\frac23 .       \tag{1}
$$
La cota superior procede de [anchas](anchas.md). Para la inferior tomar $k=12\lceil m/36\rceil$, repetir la matriz por columnas con paletas de colores disjuntas, limitarse a m filas y completar las columnas restantes con ceros. Cada fila de la construcción tiene la misma proporción de entradas, y $3^{k/2}/n\to0$.

## 2. Regla local

En el cuerpo $\mathbb F_3$ escribir los signos como $1,-1$. Elegir una matriz E de orden k antisimétrica con todas sus entradas fuera de la diagonal iguales a signos. Sean $v_i$ las filas de $V=E-I$ y W el subespacio generado por esas filas.

Tanto los colores c como las columnas y se indexan por W. Las filas de la matriz de presencia son $(i,a)$ con $1\le i\le k$ y $a\in\mathbb F_3$. El color c se coloca en esa fila exactamente cuando $b=a-c_i\ne0$, y entonces en la columna
$$
                               y=c+bv_i.
$$
Aquí $y_i=c_i-b=a+b$, de modo que y no aparece en la fila $(i,y_i)$. Recíprocamente si $a\ne y_i$ se recupera $b=y_i-a$ y $c=y-bv_i$. Hay dos entradas por triple de filas en cada columna y para cada color. Las proyecciones de W sobre cualquier coordenada son sobreyectivas por la diagonal de V. Así cada fila contiene dos tercios de las columnas.

En una misma terna de filas, las dos entradas de c se excluyen mutuamente en las columnas cruzadas. Entre dos ternas distintas, sean $a=c_i+b$ y $a'=c_j+t$, con $b,t$ signos. La columna de la primera entrada falta en la segunda fila si y sólo si $t=bE_{ij}$. La columna de la segunda falta en la primera si y sólo si $b=tE_{ji}=-tE_{ij}$. Exactamente una de las igualdades es cierta. En ambos casos se sigue también que las columnas asignadas a las dos entradas son diferentes, pues de coincidir ambas cruzadas estarían presentes.

## 3. Ahorro de la mitad de las coordenadas

Para toda elección de signos, la identidad $V+V^\top=-2I$ da $\dim W\ge k/2$. El mismo límite vale si sólo se usan colores y columnas de un conjunto común de palabras no vacío y se conserva la regla de §2, pues se requiere cierre bajo sumar y restar cada fila de V.

Para alcanzar el límite usar un bloque de Paley de orden 12. Sea K antisimétrica sobre los enteros con índices $\{\infty\}\cup\mathbb F_{11}$, $K_{\infty i}=1$ para i finito y $K_{ij}=\chi(j-i)$ en la parte finita. Aquí $\chi$ vale uno en los residuos $1,3,4,5,9$ módulo once, menos uno en los otros residuos no nulos y cero en cero. Se tiene $KK^\top=11I$. En efecto las filas finitas suman cero en su parte finita, y para $i\ne j$ finitos la suma de los productos en la parte finita es $-1$ porque $(t-i)/(t-j)$ para $t\ne j$ recorre todos los residuos salvo uno, el valor 1. El término de la columna infinita aporta uno. Todas las normas al cuadrado son once.

Reducir K módulo tres. Entonces $K^2=I$, y $K\mathbf1=-\mathbf1$ porque las sumas de filas enteras son 11 en la primera y menos uno en las demás. Escribir $k=12h$, tomar una antisimétrica F de orden h con signos fuera de la diagonal y sea J la matriz de unos de orden doce. Usar
$$
                     E=I_h\otimes K+F\otimes J .
$$
Es antisimétrica, sin ceros fuera de la diagonal. Como $J^2=0$ y $KJ+JK=0$ módulo tres, se tiene $E^2=I$. El cuerpo tiene característica distinta de dos, por lo que E se descompone en sus espacios propios de valores uno y menos uno. Tienen la misma dimensión, pues $E-I$ y $E+I$ son opuestas tras trasponer. Se obtiene $\dim W=k/2$.

## 4. Una restricción sin suponer linealidad

Considerar cualquier matriz de $3k$ filas agrupadas en k ternas, n colores y n columnas en la que cada columna y cada color omitan precisamente una fila de cada terna. No se supone que dos columnas ni dos colores deban omitir patrones distintos. Entonces, para $k\ge1$,
$$
                    n\ge k(k-1)+\frac{9k}{2(k+2)}.                    \tag{2}
$$
Si además cada color que aparece en una columna omite una fila distinta de la de esa columna en **todas** las ternas, entonces $n\ge k(k+2)$.

Llamar $C_i,Y_i$ a los índices omitidos en terna i por un color y por una columna elegidos respectivamente al azar de manera uniforme e independiente. Sus distribuciones marginales son iguales porque una fila ve tantas columnas como colores.

Fijar un color y dos ternas i,j distintas. Hay cuatro parejas entre sus dos entradas en cada terna. Las dos columnas de la primera terna omiten como máximo una fila activa de la segunda cada una, y recíprocamente. Hay que cubrir las cuatro parejas. Por tanto cada una queda cubierta exactamente una vez y cada omisión apunta a una fila activa del color. También las dos omisiones dirigidas desde i hacia j son distintas. En efecto si ambas señalaran la misma fila, la otra fila tendría que omitir dos filas de i. En particular, para todo color c visto en la columna y, sus índices omitidos sólo pueden coincidir en la terna donde se colocó c.

Para filas $(i,a)$, $(j,b)$ de ternas distintas hay igualdad en la cuenta por parejas de [segundo momento, §1](segundo-momento.md#1-dos-matrices-de-segundos-momentos). En efecto cada color presente en al menos una de esas filas contribuye exactamente una entrada suya en las columnas comunes de ambas. Si está en las dos, esto es la cobertura exacta anterior. Si sólo está en una, su columna en ella está presente en la otra, porque la omisión en esa otra terna señala una fila activa. Por ello
$$
   2\,\mathbb P(Y_i\ne a,Y_j\ne b)=1-\mathbb P(C_i=a,C_j=b).
$$
Sumar sobre b, y usar la igualdad de las marginales, da $4(1-p)=3-p$ para $p=\mathbb P(C_i=a)$, luego $p=1/3$. En particular
$$
    2\,\mathbb P(Y_i=a,Y_j=b)+\mathbb P(C_i=a,C_j=b)=1/3.
$$
El caso $k=1$ no requiere estas cuentas. Allí $n\ge2$ por el número de entradas por color. Con la condición adicional, ningún color usado en una columna puede omitir la misma fila que esa columna. Si $n=2$, cada uno de los dos colores aparece en cada columna, pero alguna columna y algún color deben omitir la misma posición por igualdad de las marginales. Así $n\ge3$.

Para $k\ge2$ poner $R=\sum_i\mathbf1_{C_i=Y_i}$. Entonces $\mathbb E R=k/3$ y $\operatorname{Var} R\le2k/9$. Para ver la segunda afirmación, si las nueve probabilidades en Y para un par de ternas son $1/9+\eta_{ab}$, las de C son $1/9-2\eta_{ab}$. Su producto escalar es $1/9-2\sum\eta_{ab}^2\le1/9$, lo que da covarianzas no positivas entre aciertos.

Para cada color hay $2k$ columnas distintas donde aparece. En todas ellas $R\le1$. En cada terna, de sus dos columnas al menos una tiene que omitir la otra fila activa en la terna, por lo que hay al menos k de esas columnas con $R=0$. Con $t=(k+2)/3$ se obtiene
$$
    \frac{k}{n}\big(t^2+(t-1)^2\big)
                     \le\mathbb E(R-t)^2\le\frac{2(k+2)}9.
$$
Reordenando sale (2). Con la hipótesis adicional se puede sustituir el primer miembro por $2kt^2/n$, dando la segunda cota. La separación entre estas cotas cuadráticas y el crecimiento exponencial del §3 queda abierta.

El [dictamen 36](../review-810-36.md#refuerzo-aritmético) da un redondeo más fuerte usando un producto de enteros consecutivos. El [verificador finito](../../experiments/810/wide.py) produce las matrices de ambas construcciones y comprueba todas las parejas de un mismo color para los parámetros indicados en el programa. En 36 filas y 729 columnas inspecciona 201204 parejas.
