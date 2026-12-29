# Un solo prefijo que cubre un intervalo central impone exigencias binarias incompatibles

29 de diciembre de 2026 UTC. Refuerzo del [resultado para cadenas](cadena.md) mediante el [descenso de hojas](descenso.md) y una comparación entre los dos signos. Problema [195](https://erdosproblemaday.com/problem/195). El alcance es la condición de parejas del [método de dos colas de Davis](https://github.com/1337isnot1337/solved-conjectures/blob/675654f67f240d08a3d9f348ec715cf3192c9b31/research/erdos-195-signed-monotone-progressions/SPLIT-TAILS.md). La [lectura adversarial](../review-195-12.md) propone además reducir el intervalo a $[-136,135]$.

## Teorema

Sea P cualquier palabra finita de enteros distintos. Una etiqueta se dice ocupada si figura en P y libre si no. Para cada pareja a,b que figura en ese orden en P, formar
$$
 c=2b-a,\qquad d=3b-2a .
$$
Si c,d están libres y ambos son no negativos, exigir $d<_T c$. Si están libres y ambos son negativos, exigir $c<_T d$. Ignorar los demás casos. Aquí T es un orden binario de las **etiquetas** enteras. En cada clase módulo una potencia de dos se da prioridad a uno de sus dos hijos, las subclases módulo la potencia siguiente. Dos enteros se comparan en la primera bifurcación que los separa.

**Si P cubre todos los enteros de $-2560$ a $2559$, dos exigencias se contradicen en un mismo nodo.** No hay condición sobre qué términos aparecieron primero en P, las etiquetas fuera de ese intervalo, ni siquiera sobre las progresiones internas de P.

En efecto, si ninguna pareja de exigencias se contradice, se pueden elegir las preferencias de T por separado en cada nodo. Supondremos que T satisface todas las exigencias para llegar a una contradicción. Son exactamente las de [la nota de cadenas](cadena.md). En una prolongación que evitara las progresiones ordenadas de cuatro, cada pareja libre considerada tendría que aparecer en el orden d,c. El teorema impide que el orden futuro tenga las restricciones T sobre los no negativos libres y T inverso sobre los negativos libres, aun intercalando los dos signos. No descarta un orden futuro arbitrario.

## Una reflexión que vale en ambos lados

En el lado no negativo usar índices $s=v$ de las etiquetas v. En el negativo usar $s=-1-v$. En ambos casos extender esa coordenada afín a todos los enteros, de modo que los índices del lado elegido sean $s\ge0$ y los del opuesto, $s=-1-u$, con u el índice no negativo de ese otro lado. El orden del lado elegido es el transporte de T si es el no negativo y de T inverso si es el negativo. Sus preferencias en los índices son binarias. El lado opuesto se compararía con todas las preferencias cambiadas. Estas transformaciones afines conservan las progresiones y los niveles de separación.

Sea U un nodo cualquiera. Supongamos que en U todos los índices ocupados del lado opuesto, medidos en su propio lado, son a lo sumo M, con $M\ge0$. Dicho de otra manera, en las coordenadas del lado elegido no hay índices ocupados en U menores que $-1-M$. Tomar un subnodo de U, incluso U mismo, con hijo anterior A e hijo posterior D según el lado elegido. Si x e y son índices no negativos ocupados en A y D respectivamente y
$$
                           y-2x>M+1 ,
$$
entonces
$$
            2y-x\ \text{está ocupado}\quad\text{o}\quad
            3y-2x\ \text{está ocupado}.                         \tag{1}
$$
Si la etiqueta de y precediera a la de x en P, las prolongaciones $2x-y,3x-2y$ tendrían índices menores que $-1-M$ y estarían en D y A respectivamente. Serían libres, en el lado opuesto y en el orden prohibido. Por tanto en P figura primero la etiqueta de x. Si faltaran ambas prolongaciones de (1), estarían libres en A y D respectivamente, en el lado elegido y de nuevo en el orden prohibido. Todos los destinos pertenecen al subnodo de partida por las congruencias.

## Descenso con 32 hojas, sin reescalar los índices

Un nodo V dentro de U tiene 32 hojas al bajar cinco niveles. Si V es una clase módulo h, las hojas son clases módulo $32h$. Afirmamos que es imposible que, para algún $L\ge\max(M,2)$, **cada** hoja contenga un índice ocupado entre 0 y L y otro al menos $4L$ en el lado elegido. El parámetro M se mantiene en todas las restricciones porque trabajaremos con los índices originales.

Numerar las hojas por el orden del lado elegido y llamar $Y_i$ al máximo ocupado en la hoja i de ese lado. Para $i<j$ se cumple
$$
                            Y_i\ge2Y_j-L.                        \tag{2}
$$
En el nodo donde divergen las hojas i y j, tomar y máximo ocupado de todo el hijo posterior en el lado elegido. Vale $y\ge Y_j\ge4L$. Si r es el residuo de índices de la hoja i, elegir $x\le L$ no negativo ocupado, congruente con $2y-r$ módulo $32h$. Está en el hijo anterior porque $2y-r$ es congruente con r en el módulo de los hijos. Tenemos $y-2x\ge2L>M+1$. El destino $3y-2x$ sigue en el hijo posterior y supera y, luego falta por maximalidad. Por (1) el destino $2y-x$ está ocupado en la hoja i, como se quería.

Considerar las parejas de hojas hermanas $(17,18)$ y $(23,24)$, situadas en el primer hijo del hijo posterior de V. Poner $J=Y_{23}$. Por cinco comparaciones consecutivas de (2),
$$
                 Y_{18}-L\ge 32(J-L),\qquad Y_{18}\ge24J ,
$$
pues $J\ge4L$. Para cada hoja de residuo r en la primera mitad de V y cada pareja, sean b y $b+16h$ los residuos de las hermanas módulo $32h$. Usar un mismo x no negativo ocupado, $x\le L$ y $x\equiv 2b-r\pmod{32h}$, para los máximos y de ambas hermanas. Como $y-x$ es un múltiplo impar de h, el destino $3y-2x$ difiere de y en $2h$ módulo $4h$. Está en el segundo hijo del hijo posterior de V, entre las hojas 25 y 32. Todas sus máximas son menores que y por (2), así que falta este destino. Por (1) quedan ocupados los dos valores $2y-x$, que sobre r representan las dos clases distintas módulo $64h$.

Con la pareja 23,24 se obtiene así, en cada hoja nueva, un índice ocupado a lo sumo $2J$. Con la pareja 17,18 se obtiene uno al menos $2Y_{18}-L\ge 8J$. El hijo anterior de V, dividido a su vez en 32 hojas, reproduce la misma hipótesis con $2J$ en lugar de L y el mismo M. Tiene estrictamente menos índices no negativos ocupados porque el hijo descartado no estaba vacío. La finitud de P lo impide. Éste es el [descenso](descenso.md) expresado en los módulos sucesivos.

## Dónde caben los máximos muy grandes

Fijar $Q=512$ y hablar ahora de las hojas módulo Q, siempre distinguiendo si se nombran por el residuo de etiqueta o de índice. En cualquier nodo U formado por al menos 128 hojas, tomar un lado y un límite M para los índices del lado opuesto en U. Entonces **en el hijo posterior de U para el lado elegido, ningún índice ocupado de ese lado supera $M+4Q$**.

En caso contrario tomar y máximo del lado elegido en el hijo posterior. Para cada hoja del hijo anterior, de residuo de índices r, tomar $x\in[0,Q-1]$ congruente con $2y-r\bmod Q$. Está ocupado por la cobertura del intervalo central y pertenece al hijo anterior. Como $y-2x>M+1$, (1) y la maximalidad de y fuerzan la presencia en esa hoja de $2y-x>2M+7Q$. Aplicar la misma operación en el hijo anterior de U. Su hijo posterior ya tiene máximos mayores que $2M+7Q$. Cada hoja de su hijo anterior recibe por tanto un índice mayor que $4M+13Q$.

Este nieto de U tiene al menos 32 hojas módulo Q. Elegir en él un subnodo formado por exactamente 32 hojas. Con $L=\max(M,Q)$ cada una tiene un índice entre 0 y L por la cobertura y otro al menos $4L$ por las dos reflexiones. Esto contradice el descenso.

## Una pareja entre los dos lados

Volver a las hojas de **etiquetas** módulo Q ordenadas por T. Denotar por E las 256 primeras y por B las 256 últimas. Son los dos hijos de la raíz. Poner
$$
 p_B=\max\{v\in P:v\ge0,\ v\in B\},\qquad
 n_E=\max\{-1-v:v\in P,\ v<0,\ v\in E\}.
$$
La cobertura da índices al menos $4Q$ de ambos lados en cada hoja al usar $[4Q,5Q-1]$ en cada coordenada. En particular existen esos máximos.

Aplicar la cota anterior en E a los no negativos y luego en su primer hijo, con $M=n_E$. Fuera de las **primeras 64 hojas de E** ningún no negativo ocupado en E supera $n_E+4Q$. En B tomar el lado negativo y $M=p_B$. Sus preferencias son inversas, de modo que fuera de las **últimas 64 hojas de B en T** ningún índice negativo ocupado en B supera $p_B+4Q$.

Elegiremos una etiqueta negativa $a=-1-n$ en E y una no negativa $b=p$ en B, ambas ocupadas y con $p,n\ge4Q$. Si $p_B\ge n_E$ fijar $p=p_B$ y dejar elegir la hoja de a en E. Si $n_E>p_B$ fijar $n=n_E$ y dejar elegir la hoja de b en B. Se puede conseguir a la vez que
$$
 \begin{aligned}
       2b-a&\text{ no caiga en las primeras 64 hojas de E},\\
       2a-b&\text{ no caiga en las últimas 64 hojas de B}.
 \end{aligned}                                                 \tag{3}
$$
En efecto, como funciones del residuo variable módulo Q, las dos expresiones tienen coeficientes $-1$ y 2, en algún orden. Cada residuo descartado tiene a lo sumo una o dos preimágenes respectivamente. De las 256 hojas candidatas se excluyen a lo sumo $64+128=192$. En la hoja elegida tomar el índice variable de $[4Q,5Q-1]$.

Las prolongaciones de la pareja a,b son positivas, de valores
$$
            2p+n+1 \quad\text{en E},\qquad
            3p+2n+2 \quad\text{en B}.
$$
Las de la pareja b,a son negativas, de índices
$$
            2n+p+1 \quad\text{en B},\qquad
            3n+2p+2 \quad\text{en E}.
$$
Como uno de p y n es $\max(p_B,n_E)$ y el otro es al menos $4Q$, los cuatro índices superan $\max(p_B,n_E)+4Q$. Los segundos destinos respectivos están libres por definición de los máximos. Los primeros están libres por (3) y las cotas de las hojas no excepcionales.

Si en P va a antes de b, las prolongaciones positivas en E y B exigen que T dé prioridad a B. Si va b antes de a, las prolongaciones negativas en B y E también exigen que T dé prioridad a B. En ambos casos se contradice la prioridad de E. Esto termina la prueba. ∎
