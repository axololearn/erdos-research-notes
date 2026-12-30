# Densidad cero para la unión de los tiempos de elección

30 de diciembre de 2026 UTC. [Fuentes](frontera.md). Usamos la recursión de restos de Borwein y Loring y la ventana de [Yu §§2 y 3](https://zenodo.org/records/25107538/files/main.pdf).

## 1. Enunciado

Una elección en K para un número real x es un prefijo de dígitos $\delta_1,\ldots,\delta_{K-1}$ que admite continuaciones de
$$
                    x=\sum_{i\ge1}i\delta_i2^{-i}
$$
tanto con $\delta_K=0$ como con $\delta_K=1$. Se permiten colas constantes. Poner
$$
  i_1=1,\qquad i_{j+1}=i_j+2^{i_j},\qquad
  t=i_r,\qquad H=2t+2^t-1,\qquad r\ge1.
$$

**Proposición.** Para todo entero positivo impar q hay a lo sumo
$$
                         (2q+1)2^{H-1-r}                         \tag{1}
$$
clases módulo $2^H$ que, en su conjunto, contienen a todos los K en que existe una elección para **algún** $x=p/(q2^v)$ con p entero y $0\le v\le K-H$. Para los últimos índices K de sumas finitas con esos denominadores bastan $2^{H-1-r}$ clases. El prefijo, el numerador, el exponente v y la trayectoria pueden depender de K.

En particular, si $w(K)\to\infty$ y se permite $0\le v\le K-w(K)$, la unión de los tiempos de elección tiene densidad superior de Banach cero. En efecto, fijar r. Salvo un número finito de excepciones el conjunto está en las clases de (1), cuya proporción es a lo sumo $(2q+1)/2^{r+1}$. En intervalos de longitud creciente el efecto de las excepciones y de los restos de periodos se anula uniformemente en el origen. Luego hacer crecer r. Esta conclusión también vale al tomar una unión finita sobre q.

## 2. Una congruencia con muchos testigos

Para la continuación que escoge uno en K, definir
$$
        c=q2^K\left(x-\sum_{i=1}^K i\delta_i 2^{-i}\right).
$$
Es entero y pertenece a $[0,2q]$. En efecto es no negativo, y la continuación que escoge cero puede aportar a partir de $K+1$ a lo sumo $(K+2)2^{-K}$, mayor en sólo $2\cdot 2^{-K}$ que el término K. Para un último índice de suma finita vale directamente $c=0$, aun sin invocar la otra continuación.

Para $1\le l\le K-v$ escribir $W=\sum_{a=0}^{l-1}2^a\delta_{K-a}$, impar, y $S(W)=\sum_{a=0}^{l-1}a2^a\delta_{K-a}$. Al quitar los dígitos anteriores queda
$$
              qKW\equiv qS(W)-c\pmod{2^l}.                        \tag{2}
$$
Para cada W impar de l bits, admitiendo ceros iniciales, y c, hay una única clase de K. Al acortar la palabra por arriba esa clase se proyecta a la que da la palabra más corta.

Elegir el único $h\in[t,t+2^t)$ con $h\equiv K\bmod 2^t$ y poner $l=h+t\le H$. Entonces para cada $j\le r$ el bit de posición $a_j=l-i_j$ se puede invertir libremente en (2). En efecto $1\le h\le a_j<l$ y
$$
                  K-a_j=K-h-(t-i_j)\equiv0\pmod{2^{i_j}},
$$
porque $i_j\le t$ y todos los incrementos de $i_j$ hasta t son divisibles por $2^{i_j}$. El cambio $\pm q2^{a_j}(K-a_j)$ es múltiplo de $2^l$. Son r posiciones distintas, de modo que existen al menos $2^r$ palabras impares distintas para el mismo K. Sólo se afirma que son testigos de la congruencia.

## 3. Suma sobre longitudes variables

Fijar c. Para cada h del intervalo anterior, sea $B_h$ el número de palabras impares de t bits que por (2) dan $K\equiv h\bmod 2^t$. Se tiene
$$
                    \sum_h B_h=2^{t-1}.
$$
Puesto que los t bits bajos determinan el residuo, hay $2^{l-t}B_h$ palabras de l bits para ese h, cada una correspondiente a una sola clase módulo $2^l$. La multiplicidad del §2 deja a lo sumo $2^{l-t-r}B_h$ clases utilizables para una elección. Cada una se levanta a $2^{H-l}$ clases módulo $2^H$, luego el total para el c fijo es a lo sumo
$$
                \sum_h 2^{H-l}2^{l-t-r}B_h=2^{H-1-r}.
$$
Esto da las dos afirmaciones al variar c.

## 4. Límites

Para cualquier representación de $n/2^n$ de al menos dos términos aplicar la segunda afirmación con $q=1,v=n$. Los posibles últimos índices K de todas ellas con $K-n\ge w(K)$ tienen densidad superior de Banach cero. Ese mismo límite se cumple incluso sin imponer el requisito sobre el tramo. Para n grande todos los índices son mayores que n por decrecimiento. Si $d=K-n$, la suma de los primeros d términos después de n tiene que ser al menos $n2^{-n}$, de donde $2^{d+1}\ge K+2$. Así se puede tomar $w(K)=\log_2(K+2)-1$. Un mismo índice final puede servir para varios n y se permiten índices finales inmensos frente al inicio. Por tanto la estimación no resuelve la pregunta finita.

En la notación de Yu, para un cero en su órbita de 1 hay una elección en K con $c=1$ y el cero está en $K-1$. La criba da densidad uniforme cero incluso al reunir todas las órbitas diádicas con los márgenes indicados. No decide si hay infinitas elecciones en una sola órbita, ni mejora el límite de visitas conocido para una trayectoria fija.

## 5. Cota cuantitativa por bloques de Borwein y Loring

Se puede sustituir la tasa de (1) por la siguiente, para todo entero $H\ge2$ elegido libremente. La proporción de clases módulo $2^H$ para una elección como en §1 es
$$
                           O\left(\frac{2q+1}{\log H}\right),        \tag{3}
$$
con constante absoluta. Para últimos índices el factor $2q+1$ se omite.

Fijar c y tomar K uniforme módulo $2^H$. Para cada $1\le h\le H$, sea $Z_h$ el número de W impares de h bits que cumplen (2) módulo $2^h$. Su media es $1/2$. Sus valores forman una martingala respecto a los bits bajos de K. En efecto, cada W tiene dos prolongaciones y cada prolongación escoge exactamente una de las dos clases que levantan la de K. El cero es absorbente. En particular, para cualquier $M>0$,
$$
      \mathbb P(\text{algún }Z_h\ge M)\le 1/(2M).
$$
Esto sale sumando por las clases disjuntas del primer paso en que se alcanza M. En cada una de ellas la media final sigue siendo al menos M.

Sea t un entero entre 2 y $H/2$. Sea $M_t$ la máxima multiplicidad de una suma de subconjunto de
$$
                          j2^{t-j},\qquad 1\le j\le t ,
$$
como entero. Si $h\ge t$, $h+t\le H$ y $K\equiv h+t\bmod 2^t$, entonces **desde toda clase de K módulo $2^h$ con $Z_h>0$ existe un levantamiento con $Z_{h+t}\ge M_t$**. Para comprobarlo, fijar un testigo W y un representante K de dicha clase. Poner $W'=W+2^hY$, $K'=K+2^h z$, con Y,z de t bits, y $Y=\sum_{a=0}^{t-1}y_a2^a$. Al dividir por $2^h$ la nueva condición es
$$
 \frac{qKW-qS(W)+c}{2^h}
       +qWz + q\sum_{a=0}^{t-1}(K-h-a)2^a y_a
                    \equiv 0\pmod{2^t}.                              \tag{4}
$$
El término cruzado se anula porque $h\ge t$. El último sumatorio antes del factor q usa precisamente los coeficientes indicados, módulo $2^t$, al escribir $j=t-a$. Tomar un mismo valor realizado por $M_t$ elecciones de Y. Todas admiten el mismo z, pues $qW$ es impar. Este suceso cuesta a lo sumo t bits de K.

Partir los pasos a partir de t en $B=\lfloor (H-t)/(2^t+t)\rfloor$ bloques consecutivos de longitud $2^t+t$. Al comienzo de cada bloque con índice inicial g ya se conoce $K\bmod 2^t$, de modo que se puede elegir $g\le h<g+2^t$ con $K\equiv h+t\bmod2^t$. Si no se ha llegado a cero ni a $M_t$ hasta h, la probabilidad condicional de alcanzar $M_t$ antes de terminar el bloque es al menos $2^{-t}$ por (4). Si ya se alcanzó alguno de los dos umbrales, se abandonó antes el intervalo abierto. Por inducción sobre los bloques
$$
          \mathbb P(Z_H>0)\le \frac1{2M_t}+(1-2^{-t})^B .           \tag{5}
$$

Para cada $m\ge1$ con $2^{m+1}-2\le t$, usar la igualdad de Borwein y Loring entre el término $n=2^{m+1}-m-2$ y la suma de los términos de $n+1$ a $n+m$, tras multiplicar por $2^t$. Incluye para $m=1$ la coincidencia entre los índices 1 y 2. Los bloques son disjuntos pues el siguiente empieza en $2^{m+2}-m-3>2^{m+1}-2$. Las elecciones independientes de los dos lados dan
$$
                  M_t\ge 2^{\lfloor\log_2(t+2)\rfloor-1}>(t+2)/4 .
$$
Con $t=\lfloor(\log_2 H)/3\rfloor$ para H grande, $B2^{-t}\gg H^{1/3}$, lo que da (3) sumando sobre c. Se puede aumentar la constante para los demás H.

En particular el número de enteros hasta X que son últimos índices de alguna representación finita de la pregunta de Erdős es $O(X/\log\log X)$. Desechar los índices menores que $\sqrt X$ y elegir $H=\lfloor(\log_2 X)/3\rfloor$, permitido por el margen del §4. Cada clase cubre a lo sumo $X2^{-H}+1$ enteros.

## 6. Por qué el recuento inverso no basta

Si todos los n admitieran solución, podrían elegirse los K con dispersión arbitraria. En efecto, para $n\ge3$ sustituir el último término de una solución por cualquier solución suya. Todos los términos entrantes son posteriores al último, así que no hay colisiones y se conserva una suma finita con final estrictamente mayor. Se puede repetir hasta pasar cualquier umbral, incluso si éste se elige en función de finales asignados antes a otros n. Se pueden asignar así finales distintos con separaciones crecientes a cualquier velocidad prescrita. Los casos pequeños se reducen por sustitución tras alcanzar un final al menos tres.

La hipótesis de solución universal también da una forma opuesta de concentración. Empezar en n y tomar sucesivamente un final de solución del índice anterior. Una misma K de esta cadena es final posible para **todos** los miembros anteriores, por la sustitución anterior. No habría por tanto una cota constante de multiplicidad inversa. En el sentido de Yu, desde el estado firmado $-1$ que permitiría salir en K, la alternativa de seguir por dentro da $s_K=K-2$, precisamente la condición inicial para K. La criba no excluye estas cadenas, pues no acota el primer final de un inicio ni el primer regreso de una trayectoria.
