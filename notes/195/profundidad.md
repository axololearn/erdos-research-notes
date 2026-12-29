# Cuántos bits hacen falta para detectar las exigencias incompatibles

29 de diciembre de 2026 UTC. Complemento de [la cota de masa](masa.md), con su misma noción de par expuesto, para el [problema 195](https://erdosproblemaday.com/problem/195). La profundidad puede crecer con las etiquetas que se permiten fuera de la ventana central. Se obtiene una cota doble exponencial para el radio necesario si faltan conflictos de pequeña profundidad. [Dictamen](../review-195-15.md). La [inducción en dos hijos](dos-hijos.md) mejora la estimación.

## Profundidad y enunciado

Sea S un conjunto finito de enteros y T un orden binario sobre las etiquetas. Comparar con d bits significa mirar sólo los pares de etiquetas **distintas módulo $2^d$**. Su primer nodo de separación es una clase módulo $2^j$ con $0\le j<d$. Hay $2^d$ hojas a esa profundidad.

Contar en $E_d$ las parejas $a<b$ de S con $a<_T b$, distintas módulo $2^d$, tales que
$$
 3a-2b<2a-b<0\le 2b-a<3b-2a
$$
y las cuatro prolongaciones estén fuera de S. Para las etiquetas $v\ge0$ usar el índice $s=v$ y para las negativas $s=-1-v$. Sea R el máximo de los índices ocupados en los dos lados.

Fijar $Q=2048=2^{11}$, t entero positivo y $K\ge Q$. Suponer que en cada lado, en cada una de las Q clases de índices módulo Q, S tiene al menos $100t$ índices en $[0,K)$ y al menos $100t$ en $[4K,\infty)$. Por ejemplo, si cubre $[-m,m-1]$, se puede tomar $t=\lfloor m/(500Q)\rfloor$ y $K=100Qt$ cuando $t\ge1$.

**Teorema.** Para $d\ge11$ y $j=\lfloor(d-11)/2\rfloor$ se cumple
$$
 E_d<t^2\quad\Longrightarrow\quad
 R\ge K\,2^{\,128\cdot 2^j-1}.                                \tag{1}
$$
Por tanto bastan $2\log_2\log_2(R/K)+O(1)$ bits para detectar al menos $t^2$ parejas. El factor 2 que multiplica el logaritmo iterado corresponde a que en cada paso doblamos el número de hojas locales y al mismo tiempo bajamos un nivel en el árbol.

## Reglas con pérdidas

Suponer $E_d<t^2$. Quitar los vértices de grado al menos t en el grafo contado, incluidos en un conjunto F de tamaño menor que $2t$. Escribir $S_0=S\setminus F$. Para una etiqueta fija de $S_0$ descartar como variable cualquier otra que sea su vecina o que haga que alguna de las cuatro prolongaciones pertenezca a F. Se pierden menos de $9t$ valores porque cada prolongación es inyectiva en la variable. La regla es simétrica en la etiqueta que se fija.

Como en [masa](masa.md), elegir un lado y usar en sus índices el orden T si es el no negativo y el inverso de T si es el negativo, transportándolos por la coordenada correspondiente. Sea U un nodo y M una cota de los índices del otro lado en $S_0$ dentro de U. En cualquier nodo de U cuyos hijos ya se distinguen con d bits, tomar índices no negativos x,y de $S_0$ en su hijo anterior y posterior, respectivamente, con
$$
         y-2x>M+1,\qquad 3y-2x\text{ ausente de } S_0 .         \tag{2}
$$
Excepto para las opciones descartadas, $2y-x$ está ocupado en $S_0$. Las otras dos prolongaciones son del lado opuesto y están más allá de M. Si faltara también $2y-x$ en $S_0$, las cuatro faltarían en S y se tendría una arista contada en $E_d$. En el lado negativo, al pasar de índices a etiquetas se invierten a la vez el orden numérico y las preferencias elegidas. Se permite fijar x y variar y, o fijar y y variar x.

## Un subárbol de partida

Hay un nodo V de 128 hojas módulo Q dentro de algún U, un lado y un parámetro $L\ge\max(M,K)$ tales que en cada hoja de V hay en ese lado al menos $90t$ índices de $S_0$ en $[0,L]$ y alguno al menos $4L$. Éste es el cierre de [masa](masa.md) usado por contraposición, con constantes cambiadas. Lo detallamos para que se vea el número de bits.

De no existir tal V, en el hijo posterior de cualquier U con al menos 512 hojas módulo Q no habría en ese lado ningún índice de $S_0$ mayor que $M+4K$. En efecto, tomar y máximo en ese hijo. Para cada hoja de residuo de índices r en el hijo anterior hay al menos $98t$ testigos $x<K$ en la hoja $2y-r\bmod Q$ y a lo sumo $9t$ pérdidas. El segundo destino $3y-2x$ supera y y sigue en su hijo, por lo que (2) da un índice mayor que $2M+7K$ en r. Repetir dentro del hijo anterior da en cada hoja del primer nieto un índice mayor que $4M+13K$. Bastaría tomar en ese nieto un nodo de 128 hojas con $L=\max(M,K)$, usando los testigos originales para los bajos.

Dividir ahora las Q hojas de **etiquetas** en las dos mitades inicial y final de T, cada una de 1024 hojas. Sea n el máximo índice negativo de $S_0$ en la inicial y p el máximo no negativo en la final. Aplicar la conclusión anterior en la primera mitad y su primer hijo, con $M=n$, y en la segunda mitad y su primer hijo en el orden inverso, con $M=p$. Fuera de las primeras 256 hojas de la primera mitad los índices no negativos de esa mitad no superan $n+4K$. Fuera de las últimas 256 hojas de la segunda, los negativos de esa mitad no superan $p+4K$.

Escoger una etiqueta $a=-1-u$ de la primera mitad y otra $b=w$ de la segunda, en $S_0$ y con $u,w\ge4K$. Fijar la que realiza $\max(n,p)$. Para la variable evitar que $2b-a$ caiga en las primeras 256 hojas y que $2a-b$ caiga en las últimas 256. Quedan al menos $1024-3\cdot256$ hojas posibles por los coeficientes $-1$ y 2, y en cada una al menos $98t$ valores antes de descartar menos de $9t$. Las dos prolongaciones no negativas tienen índices $2w+u+1,3w+2u+2$, la primera en la mitad inicial, la otra en la final. Las dos negativas tienen índices $2u+w+1,3u+2w+2$ en las mitades contrarias. Todas superan $\max(p,n)+4K$, por tanto están ausentes de $S_0$ y se eligieron fuera de F. Resultaría una arista prohibida ya en la raíz. Esto prueba la existencia de V.

## Duplicar las hojas activas en un solo descenso

Supongamos que V es una clase módulo h y que tiene $N\ge128$ hojas activas, es decir, las N clases de índices módulo $D=Nh$ dentro de V, con N potencia de dos y $D\le 2^d$. En cada hoja hay al menos $90t$ índices ocupados en $S_0$ entre 0 y L y alguno de índice al menos $4L$. Seguimos dentro de U con el mismo M y $L\ge\max(M,K)$. Numerar las hojas de 1 a N en el orden del lado elegido, y escribir $Y_i$ para el máximo correspondiente.

Para $i<k$, en el nodo de separación tomar y máximo del hijo posterior y, si r es el residuo de la hoja i, variar los x bajos de residuo $2y-r\bmod D$. Pertenecen al hijo anterior. Se verifica (2) por maximalidad y por $y\ge4L$. Se obtiene
$$
            Y_i-L\ge 2(Y_k-L),\qquad
            R\ge Y_1\ge L+2^{N-1}(Y_N-L).                     \tag{3}
$$
Todos los máximos son estrictamente decrecientes.

Llamar A a la primera mitad de V y B a la segunda. El primer hijo de B ocupa las hojas $N/2+1$ a $3N/4$. Sus dos hijos son C y Z en ese orden. Escribir $a_0=5N/8$, de manera que Z empieza en $a_0+1$. En el primer hijo de Z elegir las tres parejas hermanas de posiciones
$$
  a_0+(1,2),\qquad a_0+(5,6),\qquad a_0+(7,8).
$$
Caben porque $N/16\ge8$. La primera pareja dará índices altos y las otras dos darán bajos. Poner $J=Y_{a_0+5}$.

**Primera reflexión.** Para cada hoja de residuo b de C y cada pareja de residuos $u,u+D/2$ elegida en Z, tomar $90t$ semillas en $[0,L]$ de residuo $2u-b\bmod D$. Pertenecen a C. Para cada semilla $x_0$ probar (2) con los dos máximos z de la pareja como segundo argumento. En efecto $z-x_0$ tiene valuación dos-ádica la de $4h$, pues se separan en C y Z dentro de un nodo módulo $4h$. Por tanto $3z-2x_0$ cae en el segundo hijo de Z y supera sus máximos por (3). Los dos máximos juntos cuestan a lo sumo $18t$ pérdidas. Para al menos $72t$ semillas se obtienen en $S_0$ ambas imágenes
$$
                               y=2z-x_0 .
$$
Las dos corresponden a las dos clases sobre b módulo $2D$ porque difieren en D módulo $2D$. Para z fijo no se repiten imágenes y para máximos distintos los intervalos $[2z-L,2z]$ son disjuntos por (3). Así en **cada** clase sobre b módulo $2D$ hay al menos $144t$ opciones bajas de y, a lo sumo $2J$, y al menos $72t$ opciones altas, de valor al menos $2Y_{a_0+2}-L$. Todas están en C y superan todos los máximos del segundo hijo de B.

**Segunda reflexión.** Para cada hoja de A de residuo r, elegir dos hojas hermanas de C, de residuos $b,b+D/2$. Fijar una sola semilla x de $S_0$ en $[0,L]$ y de residuo $2b-r\bmod D$, por tanto en A. Las cuatro clases sobre las hermanas módulo $2D$ son $b+\ell D/2$ para $\ell=0,1,2,3$. El mapa $y\mapsto 2y-x$ las envía a las cuatro clases distintas sobre r módulo $4D$. Como y está en C, $3y-2x$ está en el segundo hijo de B y supera todos sus máximos. Además $y\ge 2(4L)-L=7L$. Se cumple (2) y ahora, con x fijo, se descartan menos de $9t$ elecciones de y. En cada clase nueva quedan al menos $135t$ imágenes bajas distintas, a lo sumo $4J$, y alguna alta de valor al menos
$$
 4Y_{a_0+2}-3L\ \ge\ 32J-31L\ \ge\ 16J .
$$
Se usó (3) tres veces y $J\ge4L$.

Así A, una clase módulo $2h$, tiene $2N$ hojas activas módulo $4D$ con el nuevo parámetro $4J$. Hasta producir estos índices sólo se usaron comparaciones entre hojas originales distintas módulo D. Para volver a utilizar (3) entre hojas nuevas pediremos $4D\le2^d$.

## Número de bits y límite de la estimación

Al cabo de j pasos, $D=Q4^j$ y $N=128\cdot2^j$. Con j como en (1) se cumple $D\le2^d$, y basta (3) para probar el teorema.

No se puede limitar a priori la profundidad por una constante absoluta aun si se exige que S contenga una ventana central arbitrariamente larga. En efecto, fijar cualquier d, con $H=2^d$, y ordenar las hojas módulo H por T. En la hoja de **etiquetas** i tomar todos los índices no negativos hasta $P_i=K4^{H-i}$ para el lado no negativo, y todos los índices hasta $N_i=K4^{i-1}$ para el negativo. El índice se coloca en esa hoja sólo si su etiqueta tiene el residuo correspondiente. Se puede tomar K entero tan grande como se quiera.

Para $a<b$ y $a<_T b$ en hojas distintas, sea l el último número de hoja del hijo anterior del nodo que los separa. Ese hijo contiene a y la etiqueta $2b-a$, y el posterior contiene b y $2a-b$. Si a,b son ambos no negativos, $2b-a\le 2P_{l+1}\le P_l$, luego está en S. Si ambos son negativos, el índice de $2a-b$ es a lo sumo $2N_l\le N_{l+1}$ y queda también en S.

Si $a=-1-u<0\le b=w$ y $l\le H/2$, entonces $N_l\le P_{l+1}$ y
$$
         2w+u+1\le 2P_{l+1}+N_l+1\le4P_{l+1}=P_l .
$$
Por tanto $2b-a$ está ocupado. Para $l>H/2$ se tiene $P_{l+1}\le N_l$ y el índice $2u+w+1$ de $2a-b$ es a lo sumo $4N_l=N_{l+1}$. Así $E_d=0$. El ejemplo tiene radio a lo sumo $K4^{2^d-1}$ y muestra el orden doble exponencial en la profundidad, sin igualar las constantes del exponente iterado. Sólo se refiere a los pares expuestos en el conjunto sin ordenar. No se afirma que admita una enumeración evitante.
