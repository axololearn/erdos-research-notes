# Multiplicidades y martingala

30 diciembre 2026 UTC. [Ramas §5](261/ramas.md). No hallé defecto invalidante. Cada W de h bits tiene una única clase por ser qW impar, y cada uno de sus dos levantamientos tiene la misma propiedad. Da la martingala sin independencia entre familias de testigos. La descomposición en primeros cruces mantiene la esperanza de los valores finales. Al desarrollar (4), el término cruzado tiene factor $2^h$ después de dividir y se anula. La clase z que realizan todos los Y de una misma suma es única. El tiempo h queda determinado al principio del bloque porque ya se conocen los t bits. Se puede condicionar en los primeros h bits sin alterar la uniformidad de los t siguientes. Así (5) no requiere independencia entre bloques. El número de bloques y la aplicación a X tienen los márgenes indicados.

## Extensión combinatoria propuesta

Para cada entero fijo $d=2^k-2$ con $k\ge2$, tomar los m positivos grandes con $m+1\equiv k\pmod{2d}$. Poner
$$
              j=\frac{2^{m+1}-d-2}{2^d+1}-m+d .
$$
Es entero pues $2^{2d}\equiv1\pmod{2^d+1}$. Entonces
$$
        j2^{-j}=\sum_{i=1,\ i\ne m-d}^m(j+i)2^{-j-i}.
$$
En efecto la suma completa menos el término inicial, multiplicada por $2^{j+m}$, es $2^{m+1}-(j+m+2)$, igual a $(j+m-d)2^d$.

Para cualquier conjunto finito D de esos d, los inicios j tienen $\log_2 j=m+1-d-\log_2(1+2^{-d})+o(1)$, y la misma fórmula vale para los finales $j+m$. Esas fracciones son distintas módulo uno entre sí y de las de los bloques originales. Por ello desde m suficientemente grande todos los bloques son disjuntos, incluso entre escalas adyacentes, y de cada d entran $(\log_2 t)/(2d)+O_D(1)$ bloques enteros hasta t. Esto permite $M_t\gg_D t^{1+\sum_{d\in D}1/(2d)}$, en particular el exponente 5/4 con sólo d igual a dos. Conviene contrastar si hay identidades anteriores aún mejores en la literatura de sumas.

## Escrituras redundantes

[Propuesta](261/bloques.md). Los dos lados de (2) quedan disjuntos y no vacíos porque el término principal es positivo, y el coeficiente de cada término desplazado está entre −1 y uno. El defecto al restar la escritura redundante de la suma completa, con denominadores despejados, es $2^{m+1}-2+S-D(n+m)$, nulo. Para D igual a uno se entiende escritura vacía. Como D es impar, las clases de logaritmos no coinciden para dos D distintos. El corte en t ignora sólo un número acotado de extremos por D al fijar la lista de estos enteros. La recurrencia del programa es la de bajar el bit inicial y añadir dos veces el número representado en la llamada hija por el desplazamiento. La condición del bucle de potencias cubre exactamente un período, sin suponer que se alcanzan todas las unidades. Repetí bloques.py y obtuve 123413538 millonésimos redondeados hacia abajo. El exponente 123 y su paso a la martingala se sostienen.

## Acarreos en bloques §§3–4

Veredicto favorable para la versión con $\gamma=\log_{64}5$. Restar un acarreo en j y sumar dos en $j-1$ conserva D−1 y sustrae $2^j$ de S. Las transiciones permitidas por las cifras alternas son ascensos desde índice par, descensos desde índice impar, o permanencia. La posición $6r-1=k-2$ todavía permite bajar. Con $D=(2^k+1)/3$ se tiene $9(2-S_0)=3k-3D(3k-8)$, y tras agregar $(D-k)/3$ a $2-S_0$ queda $(3-k)D$. Basta el periodo $2k$ aunque no sea mínimo, y $r/(2k)\ge1/13$ desde $k=13$. Una longitud real $L\ge2k$ contiene al menos $\lfloor L/(2k)\rfloor$ periodos completos en enteros consecutivos y por tanto al menos $L/26$ respuestas. Los extremos se desplazan en $O(k+m)$ uniformemente. Sólo si las potencias iniciales de dos coincidieran en la fracción de centros y también los dos denominadores impares podría anularse la diferencia. El mínimo $t^{3/8}$ basta y el traslado de las escalas de logaritmos se sostiene.

Llegué por separado a la misma mejora que en §5. La primera entrada de la potencia de la matriz es exactamente $F_{6a+1}$ con $F_1=F_2=1$, puesto que es el cuadrado de la matriz usual de Fibonacci antes de elevar a $3a$. Los dígitos bajos no ocasionan préstamos en la expresión final de $C_0$. Hay $r-a-1\gg k$ índices limpios en cada k construido, que bastan para conservar una constante en la densidad. El exponente $\log_2((1+\sqrt5)/2)$ pasa.
