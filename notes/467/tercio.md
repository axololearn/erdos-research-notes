# El equilibrio hasta la raíz cúbica y las incidencias únicas

30 de diciembre UTC. [Referencias y enunciado](frontera.md). Se emplean la comparación de criba y la intersección de [Cinna Davis](https://itsdavis.com/solved-conjectures/results/erdos-467-two-prime-covers/balanced-partitions/). Nos interesa hacer arbitrario el reparto de los primos por encima de la raíz cúbica. Una progresión de diferencia p puede ser mucho más larga que p, y para la intersección se necesitan clases omitidas incluso a esos primos más grandes.

## 1. Resultado

Para X entero creciente se asigna a cada primo hasta X un color R o B y una clase arbitraria. Para cada color C poner
$$
 T=\log X,\quad r=1/3,\quad
 V_C(Y)=\prod_{p\le Y,\ p\in C}(1-1/p),\qquad w_C=\sqrt r\, V_C(X^r).
$$
Supondremos para ambos colores solamente
$$
 \sum_{X^u<p\le X^v,\ p\in C}\frac1p\to\frac12\log(v/u)
      \quad (0<u<v\le r\ \text{fijos}),                            \tag{1}
$$
junto a la condición de que
$$
 \lim_{\eta\to0+}\limsup_X
 \sum_{\substack{X^{1-\eta}<p\le X\\p\in C}}
         \frac{V_C(X/p)}{p\, w_C}=0.                                \tag{2}
$$
La condición (2) se cumple en particular si $V_C(Y)/w_C\ll (T/\log(2Y))^\theta$ para $1\le Y\le X^r$ con $\theta<1$ fijo, por la suma diádica de Davis (10), incluso para repartos arbitrarios más arriba.

Sea $E_C$ el número de posiciones de $[1,X]$ no cubiertas por C. Sean $D(h)$ el máximo número de puntos en $[1,h]$ que omiten alguna clase módulo cada primo y $K=\limsup_{h\to\infty}D(h)\log h/h$. Denotar
$$
 \mathcal E=\sum_C \frac{E_C}{Xw_C},\qquad
 I_C=\sum_{\substack{X^r<p\le X/2\\p\in C}}
                  \frac{1}{p \sqrt{1-(\log p)/T}}.
$$
Entonces con $b=2\sqrt{e^\gamma/\pi}$ y una constante absoluta c positiva
$$
 \mathcal E\ge\frac b2 |I_R-I_B|-o(1),\qquad
 \liminf_X\mathcal E\ge c\,\max(1-\pi K/4,0)^2 .                 \tag{3}
$$
Además si $\mathcal E\to0$, para $H=\lfloor X^{2/3}\rfloor$ y $\ell=\lfloor H/\log H\rfloor$ se cumple
$$
              \frac{D(\ell)\log\ell}{\ell}\ge4/\pi-o(1).          \tag{4}
$$
En particular hay una obstrucción incondicional en repartos que sesgan la integral de arriba, y se extiende la consecuencia de Davis sobre el diámetro a una familia mayor de repartos. No se supone ni se prueba $K<4/\pi$.

## 2. Cortar por debajo del tercio

Se usará $a$ fijo con $r-1/100<a\le r$. Sea $Y$ una longitud que satisface $\log Y/T=s+o(1)$ para $s>0$ fijo. El número de posiciones de un intervalo de Y enteros que evitan las clases de C hasta $X^a$, dividido por $Y w_C$, está entre
$$
 \frac{L(s/a)}{\sqrt s}-o(1)\quad\text{y}\quad
 \frac{U(s/a)}{\sqrt s}+o(1).                                     \tag{5}
$$

Estas son las funciones de Davis (4). Para usar aquella estimación prolongar la coloración después de $X^r$ por colores alternados. Los recíprocos en cualquier franja superior se equilibran con error a lo sumo el primer recíproco. Así se cumple su hipótesis (1) completa, la única necesaria para su (4). La criba a $X^a$ no se altera y $V_C(X^a)=(1+o(1))w_C/\sqrt a$. La uniformidad cuando s recorre un compacto de $(0,1]$ y $Y\le X$ sigue por subsucesiones y continuidad. Las clases pueden variar entre intervalos. En particular
$$
 L(1/a)=\int_a^1\frac{U((1-t)/t)}{2t\sqrt{1-t}}\,dt,\qquad
 U(v)=b\quad(0<v\le2),\qquad
 U(2+u)=b+O(u^{3/2})\quad(0<u\le1).
$$
En efecto $L(1)=0$ y $L'(s)=U(s-1)/(2\sqrt{s(s-1)})$ para $s>1$. En particular $L(1+u)\ll\sqrt u$. Integrar entonces $U'(s)=L(s-1)/(2\sqrt{s(s-1)})$ desde dos.

Para cada primo $p>X^a$ de C, sea $A_p$ el conjunto de puntos de su clase en $[1,X]$ que no reciben ninguna clase de C hasta $X^a$. Escribir $t_p=\log p/T$. En el índice de la progresión cada primo pequeño excluye una clase. Por (5), uniformemente para $a<t_p\le1-\eta$ con $\eta>0$ fija,
$$
 \frac{|A_p|}{X w_C}\le \frac{1}{p}
  \left(G_a(t_p)+o(1)\right),\qquad
 G_a(t)=\frac{U((1-t)/a)}{\sqrt{1-t}} .                         \tag{6}
$$

En la cola $\eta<a$ el total normalizado es despreciable al hacer $\eta\to0$ tras el límite en X. Basta la criba superior de dimensión uno a $(X/p)^{1/8}$ en la progresión, que da $|A_p|\ll (X/p)V_C(X/p)$ como en Davis (6) y su argumento de parámetro fijo. Si la longitud queda acotada se usa la cota trivial. Ahora aplicar (2). Análogamente, la parte de $I_C$ por encima de $X^{1-\eta}$ cuesta $O(\sqrt\eta)+o(1)$ porque en $2^j\le X/p<2^{j+1}$ con $j\ge1$ el recíproco sumado cuesta $O(1/T)$ y el peso $O(\sqrt{T/j})$.

Con $a=r$ se tiene $G_r(t)=b/\sqrt{1-t}$. La cuenta de los supervivientes de X en (5), menos las capacidades de (6), da
$$
    \frac{E_C}{X w_C}\ge L(3)- b I_C-o(1).
$$
Por Mertens y la misma estimación de la cola,
$b(I_R+I_B)=2L(3)+o(1)$. Aplicado al menor $I_C$ esto demuestra la primera desigualdad de (3).

## 3. Puntos de cobertura única

Fijar $0<d<1/100$, $a=r-d$ y $J=(a,r-d/2]$. Para cualquier familia de conjuntos de posiciones de un color dividir su recuento por $Xw_C$ y sumar en ambos colores. Denotar por M el recuento así normalizado de los supervivientes de la criba inicial a $X^a$ y por A el de los $A_p$ de todos los primos superiores, con multiplicidad. Las cotas anteriores dan
$$
 M\ge 2L(1/a)-o(1),\qquad A\le \int_a^1 G_a(t)\frac{dt}t+o(1).
$$
La última integral es $2L(1/a)+O(d^{5/2})$. En efecto, para $t\ge1-2a$ las dos U en la comparación de las integrales son b. Para $a<t<1-2a$ sus argumentos son a lo sumo $2+O(d)$ y la longitud del intervalo es $3d$.

Sea $F_p$ el conjunto de posiciones de $A_p$ con **un solo** primo de C sobre ellas. Si la multiplicidad es m positiva, el déficit de A por punto respecto de contar una sola vez es $m-1$, y el coste de eliminar toda multiplicidad mayor que uno es a lo sumo $2(m-1)$. Por tanto, restringiendo la suma de los $F_p$ a $t_p\in J$ y usando (6) para el resto $(a,1]\setminus J$,
$$
 \sum_C\sum_{p\in C,\ t_p\in J}\frac{|F_p|}{Xw_C}
 \ \ge\ A-2(A-M+\mathcal E)
          -\int_{(a,1]\setminus J}G_a(t)\frac{dt}t-o(1)
 \ \ge\ \frac{b}{\sqrt{1-a}}\log\frac{r-d/2}{a}
               -2\mathcal E-O(d^{5/2})-o(1).                       \tag{7}
$$

Los términos con constante implícita en la potencia de d son absolutos. Los $o(1)$ pueden depender de d.

## 4. Enlace con tuplas admisibles

Sea $s_0=2/3$, $H=\lfloor X^{s_0}\rfloor$ y sea $D_C(H)$ el máximo en $[1,H]$ con una clase omitida para cada primo de C hasta H. Escribir
$$
    m_C=\frac{D_C(H)\sqrt{s_0}}{Hw_C}.
$$
Se tiene $m_C\le b+o(1)$ por (5) usando el corte r. Para cada $p\in C$ con $t_p\in J$ se divide su progresión en bloques de H índices consecutivos y a lo sumo un bloque más corto. En cada uno, los índices de $F_p$ omiten una clase para todos los primos de C hasta H salvo posiblemente el mismo p. Aquí se usa la unicidad respecto a todos los primos del color, no sólo a los anteriores al p. Para p se puede borrar la clase menos numerosa entre los índices conservados, que cuesta a lo sumo una fracción $1/p$. El bloque, incluso si se completa el último intervalo sin agregar puntos, aporta a lo sumo $D_C(H)/(1-1/p)$ índices. Hay a lo sumo $(1+o(1))X/(pH)$ bloques uniformemente por $1-t_p\ge s_0+d/2$. Por (1), el lado izquierdo de (7) está acotado superiormente por
$$
       \frac{m_R+m_B}{2\sqrt{s_0}}\log\frac{r-d/2}{a}+o(1).
$$
La masa logarítmica es comparable con d. Luego con constante absoluta $C_0$,
$$
                 2b-m_R-m_B\le C_0(d+\mathcal E/d)+o(1).        \tag{8}
$$

Aplicar la intersección de Davis antes de su (9). Dos traslaciones uniformes independientes de los extremales de longitud H, con inicio entre $2-H$ y $\ell$, cubren simultáneamente en promedio $\ell D_R(H)D_B(H)/(H+\ell-1)^2$ puntos de $[1,\ell]$. La intersección omite al menos una clase por todo primo hasta H y los restantes exceden la longitud. Como $w_R w_B\sim e^{-\gamma}/T$, resulta
$$
          \frac{D(\ell)\log\ell}{\ell}\ge e^{-\gamma}m_Rm_B-o(1).
$$
Si $\mathcal E\to0$ se hace tender d a cero en (8) tras el límite y ambos m tienden a b. Esto prueba (4). Para la segunda parte de (3), usar $m_R m_B\ge b(m_R+m_B-b)-o(1)$ y $b^2=4e^\gamma/\pi$. Se obtiene
$$
      \liminf_X \mathcal E
             \ \ge\ \frac{bd}{C_0}(1-\pi K/4)-d^2
$$
para todo d del intervalo permitido. Basta aumentar $C_0$ si hace falta y tomar $d=b\max(1-\pi K/4,0)/(2C_0)$ si da un valor positivo.

## 5. Cuantificación por subintervalos

La segunda cota de (3) admite el refuerzo
$$
 \liminf_X\mathcal E\ge c'\max(1-\pi K/4,0)^{5/3}
$$
con $c'>0$ absoluto. Usamos una sugerencia de la [revisión del §4](../review-467-colores.md).

Fijar el mismo d y dividir J en $\lceil d^{-1/2}\rceil$ intervalos iguales W. Denotar por $S(W)$ la suma de (7) restringida a W. Por (6) cada diferencia $\int_W G_a(t)dt/t-S(W)$ es al menos $-o(1)$ y la suma de todas está acotada superiormente por $2\mathcal E+O(d^{5/2})+o(1)$ usando (7) antes de sustituir el mínimo de la integral en J. Por promedio ponderado hay algún W tal que
$$
 S(W)\ge\int_W G_a(t)\frac{dt}t
     -O(d^{3/2}+\mathcal E/d)\int_W\frac{dt}t-o(1).
$$
Para este W repetir §4 con $s_0$ reemplazado por $s_*=1-\sup W-d^{3/2}$. Queda un margen fijo $d^{3/2}$ en la partición por bloques y $(1-t)^{-1/2}=s_*^{-1/2}+O(d^{3/2})$ en W. Todos los errores que dependen de W al tomar X grande son uniformes porque sólo hay un número finito de opciones para d fijo.

Con la normalización de §4 correspondiente a $s_*$, resulta entonces
$$
 m_R+m_B\ge 2b-O(d^{3/2}+\mathcal E/d)-o(1).
$$
Ahora (5) con el corte r da $m_C\le U(s_*/r)+o(1)\le b+O(d^{3/2})+o(1)$ porque $s_*=2/3+O(d)$. Intersectando como antes, con el nuevo H y la longitud $\ell$ correspondiente, queda
$$
 1-\pi K/4\le C(d^{3/2}+\liminf_X\mathcal E/d)
$$
para una constante absoluta C. Si el primer miembro es positivo, basta elegir $d^{3/2}=(1-\pi K/4)/(2C)$ tras aumentar C si hace falta. La conclusión (4) conserva su escala fija gracias al argumento de §4.
