# Cierres simultáneos de dos recorridos y diferencias con muchas representaciones

29 de diciembre de 2026 UTC. [Revisión independiente de IA](../review-711-34.md) sin objeción invalidante. Resultado parcial para [711](fuentes.md), continuación de [dos saltos](brazos.md) y [pesos](pesos.md). Se obtienen dos condiciones necesarias sobre las concentraciones que los resultados anteriores aún admiten. No se han excluido estas condiciones.

## La tabla y el umbral

Fijar K enteros consecutivos de tiempo $1,\ldots,K$, con $K=L^{1+o(1)}$ y $K\le L$. Tomar J trayectorias
$$
                 Y_i(t)=x_i-jt p_i,\qquad i=1,\ldots,J
$$
con $j\ne0$ entero fijo para la tabla y $p_i$ enteros diferentes. Permitir que j cambie con L. Todas las ordenadas están en una ventana de diámetro $L^{O(1)}$. En una tabla de V casillas $(t,y)$, cada trayectoria marca al menos $\delta K$ casillas $(t,Y_i(t))$, con $\delta>0$ fijo. Una marca indica la presencia de esa trayectoria, de modo que casillas con varias marcas cuentan una sola vez para V. Suponer
$$
        J=L^{a+o(1)},\qquad V=L^{1+a-d+o(1)},\qquad d>0,\quad a\ge1.
$$
La [sincronía densa](listas.md#versión-densa-del-lema-de-sincronía) exige $d\le c(a-1)$, donde
$$
             \alpha_0=1.67513\ldots,\quad c=1-1/\alpha_0 .
$$
En efecto, si $a-d\le1$ ese lema fuerza $d\le0$. En otro caso se deja tender $\alpha$ a $\alpha_0$ por arriba.

Llamar coincidencia a una terna $(s,i,i')$ con $i\ne i'$ cuyas dos trayectorias marcan una misma casilla de tiempo s. Sus diferencias cumplen
$$
                D=p_i-p_{i'}\ne0,\qquad x_i-x_{i'}=jsD .
$$
Suponer que
$$
                         e=1-a+3d>0.                              \tag{1}
$$

* Hay al menos $L^{3+4d-o(1)}$ rectángulos ordenados de dos tiempos distintos s,t. Sus cuatro trayectorias distintas marcan exactamente las cuatro combinaciones de dos ordenadas distintas del tiempo s y dos del tiempo t. Para todo entero fijo $m\ge2$ también hay al menos $L^{1+2(a-d)+me-o(1)}$ configuraciones ordenadas de dos ordenadas en el tiempo t y m en el tiempo s con las $2m$ combinaciones marcadas.
* Para todo $1<b<1+e/c$ hay por lo menos $L^{1+a+d-o(1)}$ coincidencias ordenadas cuyo par $(s,D)$ tiene **al menos** $L^b$ representaciones por coincidencias. Por tanto en los puntos $(p_i,x_i)$ abunda la misma diferencia vectorial $(D,jsD)$ con representación múltiple. Las coincidencias contadas se pueden exigir con las dos trayectorias marcadas también en al menos $\delta^2 K/16$ tiempos comunes distintos de s.

Estas afirmaciones no dependen de la primalidad de los parámetros.

## Prueba

Eliminar las secciones de tiempo con más de $2V/(\delta K)$ casillas. Cada trayectoria mantiene un conjunto $T_i$ de al menos $\delta K/2$ tiempos marcados. Escribir $W_t$ para las ordenadas de la tabla restante a tiempo t. Así
$$
                    \sum_t |W_t|^2\le 2V^2/(\delta K).
$$

Para cada casilla con r marcas, sumar en t el número de pares ordenados de sus trayectorias marcadas también a tiempo t. Si $n_t$ son los números de trayectorias de esa casilla que marcan en t, entonces $\sum n_t\ge r\delta K/2$. Descontando repeticiones de la trayectoria y la elección $t=s$ de la propia sección,
$$
                  \sum_{t\ne s}n_t(n_t-1)
                  \ge r^2\delta^2 K/4-rK-r^2.
$$
Para $r\ge16/\delta^2$ y $K\ge16/\delta^2$ esto es al menos $r^2\delta^2 K/8$. Como cada par puede contribuir a lo sumo K, hay $\gg_\delta r^2$ coincidencias en esa casilla con al menos $\delta^2K/16$ tiempos comunes adicionales. Las casillas de r menor absorben $O_\delta(V)=o(JK)$ marcas. Cauchy en las demás da un conjunto de
$$
            P\gg_\delta J^2 K^2/V=L^{1+a+d+o(1)}
$$
coincidencias con tantos tiempos comunes. Usaremos todas las que cumplen este requisito.

Para cada una y cada tiempo común adicional registrar $(t,y,y',s,D)$ con $y=Y_i(t)$ e $y'=Y_{i'}(t)$. Se tiene
$$
                         y-y'=j(s-t)D\ne0 .
$$
Dado $(t,y,y')$, la cota del número de divisores de la diferencia no nula da $L^{o(1)}$ elecciones de s, incluido el signo de $s-t$, y D queda fijo. Por tanto el número N de registros distintos es a lo sumo
$$
               L^{o(1)} V^2/K= L^{1+2(a-d)+o(1)}.                    \tag{2}
$$
El número con multiplicidades es $\gg_\delta PK\ge L^{2+a+d-o(1)}$. El cociente es al menos $L^{e-o(1)}$. Las multiplicidades por debajo de $2m$ aportan una fracción $o(1)$ del total por (1). Para cada multiplicidad $\nu\ge2m$ hay $\gg_m\nu^m$ elecciones ordenadas de m representaciones diferentes. Hölder da al sumar al menos
$$
             \gg_{\delta,m} (PK)^m/N^{m-1}
                   \ge L^{1+2(a-d)+me-o(1)}
$$
elecciones. Dos representaciones de un mismo registro tienen ordenadas distintas en s, pues por dos casillas a tiempos distintos pasa a lo sumo una trayectoria. Cada una usa una trayectoria por cada ordenada de t. Las $2m$ trayectorias son distintas por el mismo motivo. Esto prueba la primera afirmación, con $1+2(a-d)+2e=3+4d$ cuando $m=2$.

Para la segunda, agrupar las P coincidencias por $(s,D)$. En un grupo de tamaño R las primeras trayectorias son distintas porque $p_i-D$ determina la segunda. Las primeras marcan en al menos $\delta^2 K/16$ tiempos la tabla
$$
     \{(t,y): t\ne s,\quad y\in W_t,\quad y-j(s-t)D\in W_t\}
$$
de tamaño $V_{s,D}$. La suma de estos tamaños sobre grupos no vacíos cumple la misma cota (2), por el mismo argumento de divisibilidad, aun admitiendo casillas adicionales. Si $R<L^b$, la sincronía densa con $\alpha>\alpha_0$ y $c'=1-1/\alpha$ implica
$$
                   V_{s,D}\ge R K L^{-c'(b-1)-o(1)} .
$$
En efecto, para $V_{s,D}\le K^2$ da $V_{s,D}\ge RK L^{-o(1)}$, y para $V_{s,D}> K^2$ da $R^{1/\alpha} K^{2-1/\alpha}L^{-o(1)}$ como límite inferior. La cota es uniforme por el diámetro y las densidades fijas. Así las coincidencias en grupos menores de $L^b$ suman a lo sumo
$$
                 L^{2(a-d)+c'(b-1)+o(1)}=o(P)
$$
al tomar $\alpha$ suficientemente cerca de $\alpha_0$ para que $c'(b-1)<e$. Esto concluye la prueba.

## Traducción a progresiones primas

Usar E de [dos saltos](brazos.md), $B\to\infty$ subpolinómico y $K=\lfloor L/(10B)\rfloor$. Para un j de $1$ a B separar las parejas por $h=q+jp$. En un grupo h cada $p_i$ aparece a lo sumo una vez. La ordenada $Y_i(t)$ y su compañera $Z_i(t)=Y_i(t)+th=x_i+tq_i$ están en U. Una coincidencia a tiempo s marca dos encuentros en el mismo instante, de $p_i,p_{i'}$ en $Y_i(s)$ y de $q_i,q_{i'}$ en $Z_i(s)$. En efecto $q_i-q_{i'}=-jD$. Los pasos primos de estas dos parejas son cuatro distintos. Si $p_i=q_{i'}$, esa progresión contendría ambas ordenadas y por tanto $p_i$ dividiría $sh=s(q_i+jp_i)$, imposible. El otro cruce se excluye igual.

Para un rectángulo de dos tiempos, las cuatro ordenadas de las Y dan un ciclo simple de longitud ocho en el grafo bipartito de posiciones y pasos. Las ordenadas en tiempos distintos no pueden coincidir porque hay una trayectoria por cada combinación y su pendiente es no nula. Los cuatro pasos primos de este ciclo son distintos. Las Z dan otro ciclo simple de longitud ocho con las mismas combinaciones de trayectorias. No se requiere que ambos ciclos sean disjuntos entre sí. En la tabla de los puntos $(p_i,x_i)$ las cuatro esquinas forman un paralelogramo, pues la aplicación lineal $(p,x)\mapsto(x-jsp,x-jtp)$ es invertible.

Más precisamente, fijar
$$
             a_0=3-1/\alpha_0,\qquad \lambda<6-(a_0-1)/3 .
$$
Para casi todos los j, si a lo largo de una subsucesión un conjunto $F\subseteq U^2$ de a lo sumo $L^\lambda$ parejas capta una proporción fija positiva de las elecciones de una pareja en E y un tiempo en $[1,K]$, entonces, pasando a otra subsucesión, existe una tabla h como la anterior con
$$
                    a\le a_0,\qquad d\ge 6-\lambda .
$$
En particular vale (1) y se aplican ambas conclusiones.

Para verificar la interpretación de «casi todos», por [pesos, §2](pesos.md#2-un-índice-para-todas-las-transiciones) se puede omitir una proporción $o(1)$ de los j y para los restantes descartar uniformemente $o(|E|)$ parejas en los grupos con más de $L^{a_0+o(1)}$ parejas. Basta aplicar la estimación de malas con exceso fijo $1/k$ sobre $a_0$ y hacer crecer k lentamente por diagonalización. En cada j restante, conservar las parejas con una proporción de aciertos en F de al menos la mitad de la proporción global supuesta. Hay $L^{5+o(1)}$ de ellas. Para cada h presente usar de tabla todas las casillas $(t,y)$ con $(y,y+th)\in F$. Sumando los tamaños de las tablas se obtiene a lo sumo $L^{o(1)}|F|$ por divisores de $z-y=th$. Por promedio ponderado hay una tabla con $V/(JK)\le L^{\lambda-6+o(1)}$, con J el número de trayectorias conservadas en ella. Extraer una subsucesión convergente de los exponentes de J y V. Si $a\le1$, sincronía densa contradice $d>0$ directamente. Así $a>1$ y valen las condiciones indicadas. La elección se puede hacer para cualquier secuencia de j no omitidos.

## Barreras

El umbral $6-(a_0-1)/3=5.5323\ldots$ excede el $5.43453\ldots$ de [dos saltos](brazos.md). Para obtener la mejora de dispersión hace falta descartar los rectángulos o las diferencias múltiples demostradas aquí. Contar dos trayectorias opuestas del rectángulo y un tiempo no basta. Dadas las dos y t, las dos ordenadas opuestas a tiempo t difieren en $j(s-t)D$ con D el salto entre trayectorias adyacentes correspondiente. Hay $L^{o(1)}$ posibilidades para s y las otras esquinas quedan determinadas. La cota $J^2 K L^{o(1)}$ sólo obliga a $d\le(a-1)/2$.

También es insuficiente fijar un primer extremo y t y proyectar las parejas $(q,p)$ restantes a $q+ip$. Para $L^2$ parejas y hasta L repeticiones por p, la potencia fraccionaria sólo impone sobre la mayor imagen el exponente $(2-(2-\alpha))/\alpha=1$. Un cálculo inicial que sumaba indebidamente $1/\alpha$ a ese exponente queda descartado.

## Se pueden realizar los cierres con primos

Sin pedir la cota sobre la unión U, la estructura de dos ordenadas frente a m puede darse con $m\gg n/(\log n)^4$. En efecto elegir primos $p\in(0.55n,0.65n)$ y $q\in(0.75n,0.85n)$. Por el teorema de los números primos y promedio hay un h con $\gg n/(\log n)^2$ parejas de suma h. En las primeras coordenadas hallar por promedio una diferencia positiva D con $\gg n/(\log n)^4$ representaciones. Retener al menos un tercio de ellas con extremos disjuntos, pues cada vértice es incidente en a lo sumo dos parejas de esa diferencia. Llamar b a cada extremo inferior retenido. Tomar $p=b+v$, $q=h-p$ para $v=0,D$ y $j=1$. Fijar $1\le s<t\le L/10$ y situar el encuentro en
$$
                          x=t b+s v .
$$
En tiempo s la ordenada es $(t-s)b$, y en tiempo t es $(s-t)v$. Todas las combinaciones están presentes. Las progresiones de longitud L se pueden centrar en x, usando el índice $\lfloor L/2\rfloor$, y caben en diámetro $nL$ para L grande. La variación de los centros es a lo sumo $0.01nL$, y a cada lado bastan $0.85nL/2$. Así la obstrucción no puede consistir sólo en la existencia de un rectángulo de este tipo con gran m. La cuenta requerida a lo largo de muchos tiempos es más fuerte.

El [ensayo finito](../../experiments/711/rectangulos.py) usa $n=1000$, $L=101$, $s=3$, $t=5$, $h=1500$, $D=4$ y $b\in\{613,643,673,739\}$, con todos los centros trasladados por $-5\cdot613$. Comprueba los pasos primos, el diámetro, las diferencias, los dos ciclos de cada rectángulo, la identidad del paralelogramo y la concordancia entre la búsqueda directa y los registros con multiplicidad. Para los diez tiempos y estas ocho trayectorias, se obtienen 256 registros de multiplicidad uno, doce de multiplicidad dos y dos de multiplicidad cuatro. Se cuentan 48 rectángulos ordenados. Las 16 progresiones dan una unión de 1576 puntos, fuera de la hipótesis de Hall.

    python3 -B experiments/711/rectangulos.py
