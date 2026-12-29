# Un núcleo que crece en cada turno exterior

29 de diciembre de 2026 UTC. Prueba candidata con [lectura adversarial de IA](../review-778-21.md), sin revisión humana ni formalización. Se estudia la construcción azul del juego [778 (i)](https://erdosproblemaday.com/problem/778) en la franja crítica, en la variante en que basta a Bob construir la clique aunque Alice consiga una mayor. El punto de partida es el [cambio de tablero](corte.md). La cuenta que sigue no usa un control rojo de las cliques de Alice.

## Teorema

En el completo de orden n, Alice reclama una arista roja y Bob una azul por turno, alternadamente y empezando Alice. Usar
$$
 x=\log n,\qquad A_s=\binom ns 2^{-\binom s2},\qquad
 f(n)=2\log_2 n-2\log_2\log_2 n+2\log_2\mathrm e-3.
$$
Para n suficientemente grande y s entero con $|s-f(n)|\le2$, si
$$
                           A_s\ge n^2/x^{0.001},                           \tag{1}
$$
Bob puede conseguir una clique azul de tamaño s. Se permite juego libre de Alice sobre cualquier arista aún disponible.

La estrategia usa un corte fijo. En la primera parte sólo Bob se restringe a jugar en su núcleo. Cada turno de Alice en el exterior permite aumentar una masa objetivo. Se mantienen cotas de carga en cada pareja y terna de vértices. Al cambiar de estrategia, esas cotas permiten usar el incremento incluso para centros exteriores que Alice haya empezado a cerrar. No se afirma prioridad del resultado.

## 1. Parámetros y estados

Fijar $h=\lfloor 0.040 n\log x/s\rfloor$ vértices exteriores. Llamar B al núcleo de los otros $b=n-h$ vértices y poner
$$
 k=s-1,\quad N=\binom b2,\quad a=\binom k2,\quad g=a/N,\qquad
 L=\lceil 0.044 (\log x)/g\rceil .
$$
Una base C es un conjunto de k vértices de B. Su soporte son las a aristas que induce. La masa total inicial de las bases es
$$
 T_* =\binom bk 2^{-a}=(1+o(1)) x^{-0.040} A_s s2^k/n .
$$
En efecto $\binom bk/\binom{n-1}k=\exp(-kh/n+o(1))$. Como $2^k\asymp n^2/x^2$, por (1) podemos empezar con objetivo
$$
                        T_0=n^3/x^{1.042}<T_* .
$$

Después de la apertura roja se toman ciclos de una azul en B y la roja siguiente, que puede ser exterior. Denotar por M el número de aristas libres en B. Si en un ciclo la roja es exterior, lo llamaremos ciclo de aumento y guardaremos el conjunto F de las M aristas libres del núcleo **antes** de la azul. En ese ciclo se multiplica el objetivo T por $1+g$. Si la roja está en B no se cambia T. La apertura roja no cuenta como ciclo de aumento. Al acabar el primer ciclo con
$$
                  M\le N x^{-0.060}\quad\text{o}\quad
                  \text{número de aumentos}=L                               \tag{2}
$$
se cambia de estrategia. En (2) se usa M al final del ciclo. Cada ciclo puede completarse porque al empezar hay más de $Nx^{-0.060}$ aristas libres del núcleo. Antes y en el cambio se cumple
$$
        T_0\le T\le (1+o(1))n^3/x^{0.998},
        \qquad L/N=O((\log x)/x^2).
$$
Usaremos $x^{O(1)}$ para potencias acotadas, incluso grandes, independientes de n.

Para cada arista e del núcleo escribir $r_e=0,1,2$ si es roja, libre o azul, respectivamente. Para un conjunto de aristas D poner
$$
              w(D)=2^{-|D|}\prod_{e\in D}r_e .
$$
Así un soporte vivo, sin rojo, pesa $2^{-j}$ si le quedan j libres. Cuando se usa w sobre bases o uniones de bases se toman las aristas de sus soportes, sin añadir aristas entre bases.

## 2. Multiplicadores y potencial

Se conserva una lista sin repeticiones de bases, que se podrá acortar. Cada base tiene un multiplicador $z_C$ y cada arista uno $b_e$, inicialmente uno. En cada aumento con conjunto F y $M=|F|$ se aplican, **después de la roja**, las actualizaciones
$$
 z_C\gets z_C(1+g-j_C/M),\qquad b_e\gets b_e(1-\mathbf1_{e\in F}/M),
 \qquad j_C=|F\cap E(C)|.                                                  \tag{3}
$$
Todas las cantidades son positivas para n grande. En todo momento
$$
             z_C\le 2x^{0.044},\qquad
             b_e=1+O(L x^{0.060}/N)=1+O(x^{-1.9}).
$$
Escribir $u_C=z_C w(C)$ y $S=\sum_C u_C$. Para $i=2,3$ fijar
$$
 \mu_i=T\binom ki/\binom bi,\quad
 d_2=\lceil x^{10}\rceil,\quad d_3=\lceil x^{1/2}\rceil,\quad
 \epsilon_2=x^{-4},\quad \epsilon_3=x^{-1/5}.
$$
Para X un conjunto de i vértices, escribir $r_X=\prod_{e\in E(X)}r_e$ y
$$
              H_X=(1+\epsilon_i)\mu_i
                 \begin{cases} b_e & i=2,\ E(X)=\{e\},\\ 1&i=3.\end{cases}
$$

De S se restan las siguientes penalizaciones para formar P.

1. Por cada pareja no ordenada de bases distintas C,D con $l=|C\cap D|\ge3$, restar
$$
       \frac{T_0}{T}(x^{-40}+x^{50}\mathbf1_{l\ge4}) z_C z_D w(C\cup D).\tag{9}
$$
2. Para cada X de tamaño i igual a dos o tres, tomar todas las $d_i$-tuplas **ordenadas** de bases con $C_j\cap C_l=X$ para cada dos índices distintos. Por cada tupla restar
$$
       \big(2^{\binom i2} H_X\big)^{1-d_i}
                 \left(\prod_j z_{C_j}\right) w\left(\bigcup_j C_j\right).  \tag{4}
$$
Si todos los pesos son positivos, (4) equivale a $\prod_j u_{C_j}/(r_X H_X)^{d_i-1}$ por la intersección común exacta.

**Inicialización.** Se puede elegir la lista con
$$
                            P\ge(1-o(x^{-6}))T_0 .                         \tag{5}
$$
Seleccionar cada base independientemente con probabilidad $T_0/T_*$. El valor esperado de S es $T_0$. Para parejas con $3\le l\le k/2$, el coste condicionado a una primera base, respecto de su peso, antes de coeficientes, está acotado por $T_0(k^2/b)^l 2^{\binom l2}$. Sumado desde un entero fijo j hasta $k/2$ es $O(T_0 x^{2j}/n^j)$, separando el primer término y usando convexidad del logaritmo desde $j+1$. Aplicar con $j=3,4$. Para $l>k/2$ y $v=k-l\ge1$ usar $(kn)^v2^{-kv+v(v+1)/2}$, cuya suma es $n^{-1+o(1)}$ por la misma convexidad. Así tras los coeficientes la pérdida relativa es $o(x^{-6})$. Para (4), antes de seleccionar, la suma de los pesos simples de las bases por X multiplicada por la probabilidad de selección vale $\mu_i$. Las bases de cada tupla son distintas. Extendiendo la suma de productos a todas las tuplas tras introducir los factores de probabilidad, la esperanza de la penalización por X es a lo sumo $\mu_i(1+\epsilon_i)^{1-d_i}$. Sumar en X y en i da de nuevo $o(x^{-6})T_0$.

## 3. Recorte y cotas de carga

Tras la inicialización, tras la apertura y al acabar cada ciclo después de los cambios (3), retirar sucesivamente cualquier base cuya eliminación de la lista no disminuya P, hasta que no exista tal base. Se quitan con ella todos los términos donde figure. Tras este recorte, cada base tiene peso positivo, y la suma de las penalizaciones que la usan es menor que $u_C$. La lista vacía permitiría las cotas siguientes, pero quedará excluida por el límite inferior de P.

Poner $S_X=\sum_{C\supset X}u_C$. Se tiene
$$
                    S_X\le(1+2\epsilon_i)\mu_i r_X
                         \begin{cases} b_e&i=2,\\1&i=3.\end{cases}          \tag{6}
$$
Si $S_X>r_X H_X>0$, muestrear $d_i$ bases independientemente con pesos proporcionales a $u_C$ entre las que contienen X. La probabilidad de que dos muestras sean iguales es a lo sumo $2x^{0.044}/S_X$. La de que sean distintas y compartan al menos un vértice adicional es a lo sumo $2x^{40}T/(S_X T_0)$ para $i=2$ y $2x^{-50}T/(S_X T_0)$ para $i=3$. En efecto, las penalizaciones de parejas entre esas bases suman a lo sumo $S_X$ por el recorte y $w(C\cup D)\ge w(C)w(D)$. Tenemos $\mu_2\gg n x^{0.958}$ y $\mu_3\gg x^{1.958}$. Por tanto tras multiplicar por $\binom{d_i}2$ ambas cotas siguen siendo $o(1)$. La probabilidad de una tupla admisible es al menos $1/2$. Entonces su penalización sumada es al menos $S_X^{d_i}/(2(r_X H_X)^{d_i-1})$ y a lo sumo $S_X$ por recorte. Usar $2^{1/(d_i-1)}(1+\epsilon_i)\le1+2\epsilon_i$ prueba (6). Si $r_X=0$ no hay bases vivas por X.

Para el control de la suma en parejas hace falta conservar $b_e$. En un estado tras el recorte, sean $F_t$ los conjuntos guardados hasta aquí y $M_t=|F_t|$. Sea m el número de aumentos y $e_0\in\{0,1\}$ el indicador de apertura en B, cero si no se ha jugado todavía. Por el balance de colores,
$$
             \sum_e r_e=N+m-e_0,\qquad
             \sum_{e\in F_t}r_e=M_t+O(L) .
$$
En la segunda cuenta, las jugadas posteriores al registro de $F_t$ ocurren en él si están en B, y sólo los aumentos desequilibran esos ciclos. Desarrollar el producto de (3) hasta primer orden, con resto uniforme $O((L x^{0.060}/N)^2)$, da
$$
 \frac1N\sum_e r_e b_e
 =1+O\left(N^{-1}+\frac{L^2 x^{0.120}}{N^2}\right)
 =1+o(x^{-3}).
$$
Como $\sum_e S_e=aS$, donde $S_e$ se refiere a los dos vértices de e, se obtiene
$$
                          P\le S\le (1+o(x^{-3}))T.                         \tag{7}
$$

## 4. Juego en B y recuento de cada aumento

Usar un potencial auxiliar de discrepancia dentro de B. Para todos los subconjuntos Y de B incluir un término de valor inicial $\exp(-4n)$, multiplicándolo por $1+\rho$ si Alice juega en Y y por $1-\rho$ si juega Bob en Y, con $\rho=n^{-1/2}$. Para cada Y incluir también otro término con las mismas reglas usando las aristas del corte de Y en B en lugar de sus aristas interiores. Denotar la suma de esos términos por R.

Para una arista libre u de B, $P_u$ restringe los términos con sus signos a los que requieren u, y $R_u$ es $\rho$ veces la suma de los términos que la contienen. Para dos aristas libres distintas u,v se usan las dos restricciones y el factor $\rho^2$ en R. Comenzar cada ciclo eligiendo en B una arista u que maximice $P_u+R_u$. Durante las dos jugadas se mantienen fijos T, los multiplicadores, la lista y los coeficientes. Sólo después se realizan los cambios ya indicados y el recorte.

Dos observaciones sobre cargas antes de las jugadas, en el estado recortado.

* La suma de valores absolutos de los términos de P requeridos por u es a lo sumo $2S_u\le n x^{O(1)}$ por el recorte y (6). En efecto, cada penalización que exige u contiene al menos una base que la exige.
* Se cumple $P_{uv}\le x^{O(1)}$. Si la suma de pesos simples por ambas aristas es y, las parejas correspondientes comparten al menos tres vértices, y se resta al menos $(T_0/T)x^{-40}(y^2-2x^{0.044}y)/2$. La cuadrática resultante tiene máximo acotado por una potencia de x.

Si la respuesta roja v está en B, el cambio en $P-R$ antes de recortar es
$$
                   (P_u+R_u)-(P_v+R_v)-P_{uv}+R_{uv}\ge -x^{O(1)} .
$$
El recorte sólo mejora la cota. La apertura roja inicial cuesta a lo sumo $n x^{O(1)}$ por la primera observación y el valor inicial de R.

**Si v es exterior**, no se modifica ningún valor por la roja. Antes de (3), el cambio en $P-R$ es $P_u+R_u$, al menos
$$
                  \frac1M\sum_{e\in F} P_e.
$$
Escribiendo y para cada término de P, con signo y antes de la azul, y $j(y)$ para la cantidad de aristas de F en su soporte, este límite es $\sum_y y j(y)/M$.

Veamos que la actualización (3), incluido $T\gets(1+g)T$, añade a P por lo menos
$$
                    gP-\sum_y y j(y)/M-O(x^{O(1)}/n),                     \tag{8}
$$
donde P en el lado derecho tiene el valor anterior a la azul. Aquí y en lo sucesivo la notación $O(x^{O(1)}/n)$ permite cualquier potencia fija suficientemente grande.

Para una base simple el factor de actualización es $1+g-j(y)/M$. Para una penalización con l bases, considerar el término como unidad con signo negativo. En las tuplas $l=d_i$ el factor por el cambio de T es $(1+g)^{1-l}$. Los multiplicadores de las bases dan
$$
             1+lg-\sum_{C\text{ de la tupla}}j_C/M+O(x^{O(1)}/n^4).
$$
En las tuplas de parejas de vértices hay además el factor $(1-\mathbf1_{e\in F}/M)^{1-l}$ por la actualización de $b_e$. Así el factor total es
$$
           1+g-\frac{\sum_C j_C-(l-1)\mathbf1_{i=2,\ e\in F}}{M}
                       +O(x^{O(1)}/n^4)
          \le 1+g-j(y)/M+O(x^{O(1)}/n^4).
$$
Para $i=2$ se descuenta exactamente la repetición de la única posible arista común. Para $i=3$ no se descuenta nada y la desigualdad tiene el sentido útil por el signo negativo.

En las penalizaciones de parejas de bases, el factor $T_0/T$ de (9) da también la potencia $1-l$ de $1+g$ con l igual a dos. Las repeticiones de aristas no se descuentan y el mismo límite superior de factor es válido.

Todos los desarrollos anteriores son uniformes porque las longitudes de tupla están acotadas por una potencia de x y $g,\ a/M\le x^{O(1)}/n^2$. La suma de valores absolutos antes de jugar es a lo sumo $2S$ por recorte. Al aplicar (3) los valores ya incluyen la jugada azul. Reemplazarlos en el cálculo del incremento por los valores antes de ella cuesta a lo sumo $n x^{O(1)}$ veces $x^{O(1)}/n^2$, ya que sólo cambiaron los términos requeridos por u. Con (7) esto da el error de (8).

Sumando, en cada ciclo de aumento se consigue
$$
               (P-R)_{\rm nuevo}\ge (1+g)(P-R)_{\rm viejo}
                                            -O(x^{O(1)}/n),
$$
pues $R\ge0$. Dividir siempre por el objetivo T del momento. Hay a lo sumo $N$ ciclos y $T\ge T_0$. En consecuencia al terminar cada recorte
$$
                   P-R\ge (1-o(x^{-6}))T .                                 \tag{10}
$$
Esto usa (5) y que $N x^{O(1)}/T_0=o(x^{-6})$. Por (7) se deduce $R\le 2T$, suficiente para que en cada Y el exceso de jugadas rojas sobre las azules sea $O(n^{3/2})$. En efecto el logaritmo de su término en R es $-4n+\rho(\#\mathrm{rojas}-\#\mathrm{azules})+O(\rho^2 n^2)$.

## 5. Los pesos guardan información sobre todos los tiempos anteriores

En esta sección fijar el momento del cambio, usar la lista ya recortada y escoger al azar una base C con probabilidad $u_C/S$. Escribir $r_{uv}=r_e$ si $e=uv$ y $r_{uu}=0$, y usar los mismos subíndices para $S_e$. Las matrices son simétricas. Para todo $Y\subseteq B$ se tiene
$$
       \sum_{u,v\in Y} r_{uv}\ge |Y|(|Y|-1)-O(n^{3/2}).
$$
El exceso interno azul se acota por el desequilibrio global y las cotas inferiores para el complemento y el corte. Por tanto
$$
            \left|\sum_{u,v\in Y} r_{uv}-|Y|^2\right|
                         =O(L+n^{3/2})                                    \tag{11}
$$
uniformemente. Para pesos $0\le t_u\le2$ esto implica
$$
            \sum_{u,v}t_ut_v r_{uv}=(\sum_u t_u)^2+O(L+n^{3/2}).
$$
Basta incluir cada u independientemente en Y con probabilidad $t_u/2$ y tomar esperanzas, absorbiendo $O(n)$ en la diagonal.

Las cotas de parejas (6), (7) y (10), y su prueba por la suma de $r_e b_e$, dan
$$
       \sum_e |S_e-\mu_2 r_e b_e|=o(x^{-3})\,a T.                          \tag{12}
$$
En efecto la suma de los excesos positivos está acotada por $O(x^{-4})aT$ y la diferencia de masas totales es $o(x^{-3})aT$. Si se omite $b_e$ se obtiene un error $O(x^{-1.9})aT$.

### Distribución de los vértices de C

Escribir $S_u^*=\sum_{C\ni u}u_C$ para un vértice u. De (11), incluyendo las cotas para cortes, se deduce
$$
                 \sum_u\left|\sum_v r_{uv}-b\right|
                                  =O(L+n^{3/2}).
$$
En efecto la suma de las desviaciones en cualquier subconjunto se expresa por el interior y el corte, y se pueden usar los conjuntos de signos. Sumar (12) por vértice y usar $\sum_v S_{uv}=(k-1) S_u^*$ da
$$
             \sum_u |S_u^*/S-k/b|=O(k x^{-1.9}).
$$
Así para coeficientes $0\le t_u\le2$ arbitrarios,
$$
 \mathbb E\left(\frac1k\sum_{u\in C}t_u-\frac1b\sum_{u\in B} t_u\right)^2
                                                  =O(1/x).                \tag{13}
$$
El primer momento está dado por la cota anterior. En el segundo la diagonal cuesta $O(1/k)$, fuera de ella se usan (12) sin $b_e$ y la versión ponderada de (11).

### Distribución de las aristas de C

Sea F cualquier conjunto de aristas de B. Escribir
$$
 t_{uv}=r_{uv}\mathbf1_{uv\in F},\qquad
 t_u=b^{-1}\sum_v t_{uv},\qquad
 D_u=|\{v\in C:uv\in F\}| .
$$
Se tiene
$$
      \mathbb E\left[\frac1k\sum_{u\in C}(D_u/k-t_u)^2\right]
                                                  \ll x^{-1/5}.            \tag{14}
$$
En efecto el término de $t_u^2$ da $b^{-1}\sum_u t_u^2+O(x^{-1.9})$. Para $D_ut_u$ usar (12) sin $b_e$ y obtener el mismo principal tras dividir por $k^2$, con error $O(1/x)$. Para $D_u^2$, tras dividir por $k^3$ la diagonal cuesta $O(1/k)$. Fuera de ella, (6) de ternas da la cota superior
$$
 \frac{1+O(x^{-1/5})}{b^3}
             \sum_{u,v,w} t_{uv}t_{uw} r_{vw}
             \le b^{-1}\sum_u t_u^2 + O(x^{-1/5})
$$
por (11) ponderada, aplicada para cada u. Las sustituciones de cocientes de factoriales descendentes por potencias cuestan error relativo $O(1/k)$.

Por Cauchy, (13) y (14), si $j_C=|E(C)\cap F|$,
$$
             \mathbb E\left|j_C/a-b^{-2}\sum_{u,v} t_{uv}\right|
                                                        \ll x^{-1/10}.
$$
Para cualquiera de los conjuntos $F_t$ del historial se cumple $\sum t_{uv}=2M_t+O(L)$ por el balance posterior al registro. Luego, **en la ley de las bases al cambiar**, uniformemente en t,
$$
             \mathbb E|g-j_C/M_t|\ll g x^{-0.040}.
$$
Aquí $M_t\ge Nx^{-0.060}$ y $b^2=2N+b$. Sumar sobre los aumentos y usar (3) y $Lg=O(\log x)$. Como los sumandos son pequeños, $|\log(1+u)|\le2|u|$ en el intervalo usado, y resulta
$$
                           \mathbb E |\log z_C|=o(1).                       \tag{15}
$$
En particular se pueden retirar las bases con $z_C>2$ perdiendo $o(S)$ de masa. No se ha supuesto independencia entre la lista y el historial, pues (13) y (14) valen para todo conjunto F fijado tras jugar.

## 6. Evitar los vecinos ya tomados por Alice

Para todo conjunto H de $\lfloor1.16 n/s\rfloor$ vértices del núcleo, en la misma ley anterior a retirar las bases con $z_C>2$, poner $Z=|C\cap H|$. Escribir $F_j=\mathbb E[Z(Z-1)\cdots(Z-j+1)]$, $y=1.16$. Se cumple uniformemente
$$
                  F_1=y+o(1),\qquad F_2\ge y^2-o(1),\qquad
                  F_3\le 4y F_2+o(1).                                     \tag{16}
$$
La primera igualdad viene del error total en los vértices, que es $o(1)$. Para la segunda, el error absoluto de (12) al dividir por S sigue siendo $o(1)$ pues $a=O(x^2)$. El factor $b_e=1+o(1)$ se quita en las aristas internas de H con error $o(1)$ por $\mu_2 |H|^2/S=O(1)$. Por tanto
$$
           F_2= (\mu_2/S)\sum_{u,v\in H} r_{uv}+o(1) .
$$
Usar la cota inferior de discrepancia con error $O(n^{3/2})=o(|H|^2)$. Para el tercer momento, las dos aristas desde el tercer punto aportan un factor a lo sumo cuatro a $r_X$. Por (6) su contribución está acotada tras sumar por
$$
        (1+2\epsilon_3)(\mu_3/S)4|H|\sum_{u,v\in H} r_{uv}
                   \le 4y F_2+o(1),
$$
ya que $\mu_3/\mu_2=(k-2)/(b-2)$ y $F_2=O(1)$.

Por Cauchy aplicado a $Z\sqrt{(Z-1)_+}$ y $\sqrt{(Z-1)_+}$,
$$
 \Pr(Z=0)=1-F_1+\mathbb E(Z-1)_+
    \ge 1-F_1+\frac{F_2^2}{F_3+2F_2}
    \ge 1-y+\frac{y^2}{4y+2}-o(1)>0.03
$$
para n grande. La misma cota inferior de probabilidad vale para H más pequeño por inclusión. Después de eliminar las bases de (15) de multiplicador superior a dos, queda al menos $0.02 S$ de masa sin tocar H, uniformemente en H.

Cada vértice exterior v tiene como vecinos rojos en B un conjunto $H_v$. La suma de sus tamaños es a lo sumo $1+L$. Como $(1+L)/(hn/s)\to 0.044/0.040=1.1$, al menos una fracción positiva fija de los h centros tiene $|H_v|\le1.16 n/s$. Conservar sólo esos centros. Para cada uno tomar las bases retenidas que no toquen $H_v$.

## 7. Completar una clique

Cada pareja elegida $(v,C)$ da una candidata de tamaño s. Requiere las aristas de C junto con las k desde v a C, todas estas últimas libres. Cada candidata lleva coeficiente $z_C/2\le1$. Su peso simple es su coeficiente por w del soporte, ahora sobre el tablero completo. El potencial final Q suma estos pesos simples y resta, para cada pareja no ordenada de candidatas distintas que compartan al menos dos aristas, dos veces el producto de sus coeficientes por el peso w de la unión. Al empezar esta etapa, la suma simple es
$$
                             \gg h2^{-k} S .
$$
Las penalizaciones suman $o(h2^{-k} S)$, según las cuatro cuentas siguientes. En las cuentas superiores se pueden permitir centros y bases que no se eligieron, asignando formalmente peso $2^{-k}$ a los k radios de cada base y teniendo en cuenta los radios comunes.

1. Misma base en centros diferentes. Como $z_C\le2$ en las candidatas, el coste es $O(h^2 2^{-2k} S)$, suficiente pues $h2^{-k}=o(1)$.
2. Bases distintas de intersección l de al menos tres vértices y centros distintos. El coste es a lo sumo $O(h^2 2^{-2k}x^{41} S)$ por la primera penalización del núcleo, su factor $T_0/T$ y el recorte, que limita la suma de penalizaciones por S. De nuevo $h2^{-k}x^{41}=o(1)$.
3. Bases distintas en un mismo centro con $l\ge3$. Con $l=3$ se usa la misma cuenta con $O(h2^{-2k+3}x^{41}S)$. Con $l\ge4$ usar el coeficiente grande de (9) y $2^{-2k+l}\le2^{-k}$ para obtener $O(h2^{-k}x^{-49}S)$.
4. Sólo falta $l=2$ en un mismo centro, pues con $l\le1$ allí o $l\le2$ en centros distintos se comparte a lo sumo una arista. Para $l=2$ la arista común de las bases da $w(C\cup D)\le2w(C)w(D)$. Entonces el coste es a lo sumo $O(h2^{-2k}\sum_e S_e^2)$. Por (6) y $\sum S_e=aS$ es $O(h2^{-2k}\mu_2 a S)$, suficiente pues $2^{-k}\mu_2 a=o(1)$ en todo el rango de T.

Así $Q\gg h2^{-k}T$. Si el cambio fue por el número de aumentos, $T=(1+o(1))n^3/x^{0.998}$ y $Q/n^2\to\infty$. Si fue por el número de aristas libres, el número de jugadas restantes es a lo sumo $Nx^{-0.060}+hn$, mientras $Q\gg n^2 x^{-0.042}\log x$. En ambos casos Q supera al número de jugadas restantes para n suficientemente grande.

Ahora Bob abre y maximiza $Q_u$ entre las aristas libres, sin restricción al núcleo. Para u,v libres distintas la suma t de los pesos simples que las requieren tiene sumandos a lo sumo $1/4$. El peso de cada unión de dos de esas candidatas es al menos cuatro veces el producto de sus pesos antes de coeficientes. Por tanto
$$
                      Q_{uv}\le t-4(t^2-t/4)\le1/4 .
$$
Cada ciclo azul y roja pierde a lo sumo $1/4$ en Q por la misma cuenta de cargas que en la sección 4. Tras el último ciclo Q sigue positivo, luego queda una candidata sin aristas rojas. Si sólo resta una arista, pertenece a Bob, lo que completa igualmente la candidata. $\square$

## Alcance

Aquí la discrepancia auxiliar sólo vigila el núcleo. Una roja fuera de B deja inalterado ese potencial y permite pagar íntegramente el aumento. Si se incorpora además el potencial de [reservas en cascada](cascada.md) para impedir las cliques rojas de tamaño $s+1$, aquella roja puede elevar el potencial de defensa. La prueba anterior aún no paga simultáneamente ese gasto y el aumento. El teorema auxiliar no resuelve el juego de comparación.
