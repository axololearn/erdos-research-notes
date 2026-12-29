# Extremos de dos saltos ligados desde una posición común

29 de diciembre de 2026 UTC. Deducción parcial para [Erdős 711](fuentes.md). [Revisión adversarial de IA](../review-711-31.md) sin objeción invalidante. En el [paseo](paseo.md) se podían mover los dos extremos independientemente. Aquí la razón entre los dos saltos se elige a partir de los pasos, antes de sortear una única longitud común.

## Enunciado

Con las hipótesis de [paseo](paseo.md#enunciado), se tienen M pasos primos en $(n/2,n]$, $M=L^{3+o(1)}$, $L\ge n^\epsilon$ para $\epsilon>0$ fijo, progresiones de longitud L en una ventana de diámetro $\le nL$ y unión U de tamaño a lo sumo M. Todos los inicios son libres. Escribir $\alpha_0=1.67513\ldots$ para la mayor raíz de $x^3-4x+2$ y
$$
                 \Lambda=4+3/\alpha_0-1/\alpha_0^2
                         =5.43453\ldots .
$$

**Proposición.** Para cada $\lambda<\Lambda$ fijo hay un entero s fijo con la siguiente propiedad. Se puede elegir una familia E de $L^{5+o(1)}$ parejas ordenadas de pasos distintos $(p,q)$ que se encuentran en una posición x, y asignar a cada pareja un entero $1\le j(p,q)\le s$, de modo que, para $K=\lfloor L/(10s)\rfloor$ y $1\le t\le K$,
$$
                   y=x-j(p,q)t p,\qquad z=x+t q
$$
estén en las respectivas progresiones. Dados $(p,q)$ uniforme en E y t uniforme e independiente entre esos K enteros, se cumple uniformemente en $F\subseteq U^2$ que
$$
                |F|\le L^\lambda\quad\Longrightarrow\quad
                           \Pr[(y,z)\in F]=o(1).                       \tag{1}
$$
La asignación de j y la elección de E no dependen de F. En particular se necesitan al menos $L^{\lambda}$ parejas distintas para cubrir una proporción fija positiva de esas elecciones, para L grande.

Se admiten todas las parejas que se encuentran en los respectivos índices interiores, entre $L/5$ y $4L/5$, tras omitir los encuentros en puntos de grado superior a $L^{1+o(1)}$ con un umbral precisado abajo. No se ha probado el mismo límite con $j=1$ en todos los saltos. Tampoco se ha alcanzado el exponente seis del espacio de llegada.

## Prueba

Fijar $\alpha_0<\alpha<2$ y $\delta>0$ suficientemente pequeños en exceso sobre $\alpha_0$ y cero, respectivamente, para que, con $a=3-1/\alpha+\delta$,
$$
                6-\frac{(\alpha-1)(a-1)}\alpha>\lambda .
$$
Usar el entero s de [la aplicación a transiciones](multiplicidad.md#para-transiciones-entre-pasos).

Hay $(3/5+o(1))ML$ incidencias interiores. Por [(3) de paseo](paseo.md#grados-y-extremos-separados-por-tres), la suma de cuadrados de los grados es $\ll ML+M^2/L$. Retirar los puntos con grado mayor que $(1+M/L^3)L\log L=L^{1+o(1)}$ cuesta $o(ML)$ incidencias. Si $d(x)$ es el número de incidencias interiores conservadas en x, entonces
$$
                 \sum_x d(x)(d(x)-1)\gg M L^2
$$
por Cauchy y $|U|\le M$. Esta suma cuenta parejas ordenadas distintas porque dos pasos primos distintos sólo comparten una posición a lo sumo. Ésa es la familia E. Su tamaño es $L^{5+o(1)}$ y cada primer paso p aparece a lo sumo $L^{2+o(1)}$ veces por el límite de grado.

Por [(4) de multiplicidad](multiplicidad.md#para-transiciones-entre-pasos), para todas las parejas salvo $o(|E|)$ podemos fijar un j entre 1 y s tal que $h=q+jp$ ocurra con ese mismo j en a lo sumo $L^a$ parejas. Elegir el menor j válido y asignar 1 a las excepciones. En todo caso los dos saltos no salen de sus respectivas progresiones por los índices interiores y la restricción sobre K para L grande.

Si (1) fallara, para cierta constante $c>0$ y una subsucesión habría al menos $c|E|$ parejas no excepcionales para las que $(y,z)\in F$ con al menos $cK$ valores de t. Agrupar esas parejas por j,h. Para cada grupo no vacío de tamaño J definir
$$
              W_{j,h}=\{(y,t):1\le t\le K,\ (y,y+th)\in F\},
              \qquad V_{j,h}=|W_{j,h}|.
$$
En cada grupo los p son distintos, pues j,h,p determinan q. Cada pareja del grupo da una progresión de K términos $(x-jtp,t)$ con vector $(-jp,1)$ y al menos $cK$ puntos en $W_{j,h}$. Por [la versión densa del lema de sincronía](listas.md#versión-densa-del-lema-de-sincronía), con $V=V_{j,h}$,
$$
                    JK\le V(1+V/K^2)^{\alpha-1}L^{o(1)} .
$$
Los errores son uniformes por el diámetro polinómico común. Si $V\le K^2$, entonces $V\ge JL^{1-o(1)}$. Si $V>K^2$, resulta
$$
                  V\ge J^{1/\alpha}L^{2-1/\alpha-o(1)}.
$$
En ambos casos, como $J\le L^a$ y $a>1$, se tiene
$$
                V\ge J L^{1-(\alpha-1)(a-1)/\alpha-o(1)}.
$$

Por otro lado cada $(y,z)\in F$ puede intervenir en a lo sumo $s L^{o(1)}$ tablas $W_{j,h}$. Es necesario que $z-y=t h>0$, y esta diferencia de módulo a lo sumo $nL$ tiene $L^{o(1)}$ divisores. Para cada divisor t el entero h está fijado y quedan a lo sumo s opciones de j. Sumando en los grupos obtenemos
$$
 |F| L^{o(1)}\ \ge\ \sum_{j,h} V_{j,h}
       \ \ge\ L^{6-(\alpha-1)(a-1)/\alpha-o(1)},
$$
contradicción. ∎

## Comparación con una única razón

Para $j=1$ fijo se puede usar $J\le M$ en cada grupo h. Sin usar multiplicidad, el mismo cálculo con $a=3+o(1)$ da (1) para cada $\lambda<4+2/\alpha_0=5.19393\ldots$. La extensión a varias razones permite aprovechar que cada transición $(p,q)$ pertenece a una fibra más pequeña para alguna de ellas.
