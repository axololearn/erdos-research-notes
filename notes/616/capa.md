# Un núcleo de talla 3t en el problema 616

31 diciembre UTC. [Antecedentes](frontera2.md). Proponemos el siguiente resultado para una familia de r-conjuntos en que toda subfamilia no vacía de unión de talla a lo sumo $3r-3$ tenga un punto común.

**Teorema.** Si la transversal mínima supera t, entero suficientemente grande, y hay un conjunto M de talla $3t$ tal que cada fila contiene al menos $2t$ puntos en M, entonces $3r\ge16t$.

El [criterio previo de López](frontera.md) pide $3|E\cap M|\ge |M|+3t+2$ en todas las filas E. Para esta talla de M exigiría $2t+1$. El resultado no requiere acotar el número de puntos externos. Partimos directamente de la fila que evita cada t-parte de M y usamos toda la transversal también para evitar puntos externos. No se ha deducido la existencia de un M así en el caso general.

## 1. Cuándo son posibles los solapamientos grandes

Suponer lo contrario. Escribir
$$
         k=\lfloor(t-1)/3\rfloor,\quad t=3k+d,\quad
         1\le d\le3,\quad u=t-k .
$$
Así $r\le5t+k$. El exceso de una lista de filas es la suma de tallas menos la de su unión. Toda cuádrupla de intersección vacía tiene exceso a lo sumo $r+2\le5t+k+2$. Cada terna tiene intersección no vacía por [cadena](cadena.md). Se puede trabajar con una familia finita de transversal mayor que t por [medida §2](medida.md). En particular, toda t-parte T de M es el conjunto exacto de omisiones en M de alguna fila que llamaremos plena. Para cualquier fila E escribir
$$
 T(E)=M\setminus E,\quad \delta(E)=t-|T(E)|,\quad L(E)=E\setminus M .
$$
Si cuatro filas no tienen punto común, con c omisiones comunes en M,
$$
        c+\sum\delta(E)+\text{exceso exterior}\le k+2,              \tag{1}
$$
pues su exceso en M es $5t+c+\sum\delta(E)$.

Fijar S de talla k en M. Considerar tres filas que lo evitan y cuyas omisiones son disjuntas fuera de S. Escribir b para la suma de sus tres defectos, a para la talla de la intersección triple exterior, e para su exceso exterior. La intersección triple en M mide $2k+b$. Si $a+b\le k+d$ se puede tomar una cuarta fila que omita toda la intersección triple y además $\min(k,k+d-a-b)$ puntos de S. Por (1),
$$
              b+e\le 2+(a+b-d)_+.                              \tag{2}
$$
Como $e\ge2a$, si $a+b>d$ se tendría $a\le2-d$, incompatible con $a+b>d$ cuando $b=0$. En general (2) da $e\le2$ para $a+b\le d$, y si $a+b>d$ entonces $e\le2+a-d\le4-2d\le2$. En particular si un par de las tres filas comparte tres o más puntos exteriores,
$$
                     a\ge k+d+1-b .                              \tag{3}
$$

## 2. Propagar un par y detenerlo en el mínimo

Llamar grande a una pareja con al menos tres puntos exteriores comunes. Para dos filas plenas cuyas omisiones se cortan exactamente en S, **la pareja no puede ser grande**. De haber una tal pareja, por (3) toda ampliación a una terna de plenas con pétalos disjuntos (las partes omitidas fuera de S) tendría los tres pares grandes.

Esta propiedad se propaga a todas las parejas plenas de pétalos disjuntos para el S fijado. En efecto, sobre $M\setminus S$ hay $3t-k=4u-d$ posiciones, al menos $3u+1$. Con un pétalo de talla u fijo, los demás disjuntos de él están conectados pasando por pétalos sucesivos disjuntos entre sí, pues fuera del fijo quedan al menos $2u+1$ posiciones y se pueden sustituir puntos de uno en uno intercalando un pétalo disjunto de dos consecutivos. También se puede cambiar de fila plena sobre el mismo pétalo pasando por otra parte disjunta y volviendo. Así desde una pareja grande obtenemos todas las que contienen una de sus filas. Aplicando el mismo argumento en todo el conjunto de posiciones llegamos a cualquier pareja de pétalos disjuntos.

Tomar ahora dos filas E,F que eviten S y se corten lo menos posible. Por [cadena §2](cadena.md), que sólo necesita $r\le 5t+k$ en las cotas de exceso, su intersección tiene talla a lo sumo $(2t+3k+1)/2$. Escribir esta talla como $t+k+h$, con $0\le h\le(k+1)/2$. Los defectos de E y F, más el solapamiento de sus pétalos y la intersección exterior, suman h.

Elegir una fila plena G de pétalo disjunto de ambos, posible por el número de posiciones. Para E y G hay una segunda plena de pétalo disjunto de ambos, la cual forma par grande con G. Así (3) da
$$
        |L(E)\cap L(G)|\ge k+d+1-\delta(E).
$$
También vale para F. La terna E,F,G tiene intersección en M de talla a lo sumo $2k+h$, y fuera a lo sumo la intersección exterior de E y F, no contada en M. Más precisamente la intersección total es a lo sumo $2k+h$, pues G elimina u puntos de la intersección de E,F en M. Es menor que t. Se puede añadir una cuarta fila evitando la intersección. Pero el exceso exterior, contando con G en primer lugar, es por lo menos $2(k+d+1)-h>k+2$, contra (1).

Por tanto si tres filas plenas tienen pétalos disjuntos para el mismo S, se aplica siempre (2) porque $a\le 2$, y su exceso exterior es a lo sumo dos. En particular no pueden compartir dos puntos exteriores las tres.

Elegir en adelante **una sola** fila plena por cada t-parte T de M y escribir $L_T$ para sus puntos exteriores. Para cada partición de M en tres t-partes sus etiquetas $L_T$ tienen intersección común no vacía porque las tres filas se cortan.

## 3. La etiqueta común casi segura no puede tener error demasiado pequeño

Sea x un punto exterior cualquiera. Si $\eta_*$ es la probabilidad de que **alguna** fila plena sobre la t-parte uniforme T de M omita x, entonces
$$
                 1\le(2t+5)\eta_* .                                 \tag{4}
$$
Elegir W uniforme de talla $t-1$ en M. Por la transversal existe una fila H que omite $W\cup\{x\}$. Si es plena, alguna de las $2t+1$ prolongaciones de W admite una etiqueta sin x. En otro caso omite en M exactamente W, con defecto uno. Elegir una k-parte S de W y cubrir los $2t+1$ puntos de $M\setminus W$ con tres u-partes, posible porque $3u=2t+d$. Pedir que las dos primeras sean disjuntas y añadir otra u-parte auxiliar en M fuera de esas dos y de S. Unir cada una con S para obtener cuatro omisiones plenas. Si todas sus filas elegidas llevan x, las dos primeras y la auxiliar tienen exceso exterior a lo sumo dos por §2, luego las dos primeras sólo comparten x fuera de M. Así las tres primeras forman con H una cuádrupla de intersección vacía con k omisiones comunes, defecto total al menos uno y exceso exterior al menos dos, contra (1).

Las elecciones de S y de la cubierta con su auxiliar se sortean simétricamente en los conjuntos correspondientes, sin utilizar H, de modo que cada una de las cuatro omisiones plenas es marginalmente uniforme. La unión de los sucesos de faltar x, incluyendo las prolongaciones de W ordenadas al azar, da (4).

## 4. Densidades de etiquetas múltiples

Cada etiqueta tiene tamaño inferior a $4t$. Para cada punto exterior x sea $\mathcal C_x$ el conjunto de t-partes T con $x\in L_T$. Trabajamos con densidades en la capa de todas las t-partes de M.

Por §2 la densidad de $\mathcal C_x\cap\mathcal C_y\cap\mathcal C_z$ para tres puntos distintos es $\exp(-\Omega(t))$. Se aplica el [teorema de intersección prohibida de Frankl y Rödl, enunciado 7 en Keevash y Long](https://arxiv.org/pdf/1402.6294) a dos copias de esa familia, con universo $3t$, fracción $1/3$ e intersección prohibida k, que dista linealmente tanto de cero como de t.

Para x e y distintos, la densidad de $\mathcal C_x\cap\mathcal C_y$ es $o(1)$ uniformemente. Lo probaremos para toda familia que no contenga tres t-partes con intersecciones por parejas iguales a un mismo conjunto S de talla k, como aquí impone el §2. Utilizamos el [teorema de Ellenberg y Gijswijt](https://arxiv.org/abs/1605.09223) sobre progresiones en espacios sobre el cuerpo de tres elementos.

Fijar dimensión j positiva y escribir $q=3^j$. Entre los hiperplanos afines de $\mathbb F_3^j$, cada punto pertenece a $b=(q-1)/2$, dos puntos distintos a $a=(q/3-1)/2$, y hay $3b$ en total, contando las direcciones de los funcionales salvo múltiplo. Tomar
$$
       u=l(b-a)+v,\qquad 0\le v<b-a .
$$
Por cada punto formar una t-parte que incluya l copias de cada hiperplano que lo contiene, v posiciones privadas y $k-la$ posiciones comunes. Esto es posible para t grande según j, pues $a/(b-a)=1/2-3/(2q)$ y $k=u/2+O(1)$ hacen que $k-la$ tienda a infinito. El total usado es
$$
       3lb+qv+(k-la)=3t+(q-3)v-2(k-la)\le3t
$$
pues v está acotado según j. Los tres puntos de cualquier recta dan tres t-partes prohibidas, pues cada hiperplano que contiene dos de ellos también contiene el tercero. Por permutación uniforme de M la densidad media en estas q partes es la densidad original. Ninguna permutación permite preimagen con una recta, de modo que la densidad se acota por la máxima de un conjunto sin progresiones en esa dimensión. Hacer crecer j después de t prueba el resultado.

## 5. Dos promedios en la capa

Para $0\le j<t$, dado T tomar U uniforme condicionado por $|T\cap U|=j$. La norma del promedio así definido en funciones de media cero, en segunda media respecto a la capa uniforme, es
$$
               \le 1/2\quad(j=0),\qquad O(1/t)\quad(j=k).          \tag{5}
$$
Damos las cuentas para evitar una dependencia de convenciones espectrales.

El operador es simétrico. Sean $V_i$ los espacios generados por los indicadores de contener una i-parte I fija, para $0\le i\le t$. Son anidados al sumar sobre prolongaciones. Su dimensión es $\binom{3t}i$. En efecto esos indicadores son independientes. En cualquier relación nula, restar las evaluaciones sobre dos t-partes iguales salvo el intercambio de a por b, para todas las elecciones de los $t-1$ puntos restantes. Por inducción en $t$ sobre las partes de tamaño $t-1$ del universo sin a ni b, los coeficientes de I que difieren en tal intercambio coinciden. Aquí se usa la misma afirmación para universo de talla al menos $2t$, con caso trivial $i=0$. Por conexión todos los coeficientes son iguales, luego nulos.

El promedio del indicador de I, si T contiene exactamente l de sus puntos, vale
$$
            \frac{(j)_l(t-j)_{i-l}}{(t)_l(2t)_{i-l}},
$$
con factoriales descendentes. Desarrollar según los indicadores de contener subconjuntos de I. Por inclusión y exclusión el coeficiente del propio I es la diferencia de orden i de esos valores, calculada en cero. Así en $V_i\ominus V_{i-1}$ el operador actúa por ese escalar, al ser simétrico y respetar la filtración.

Para $j=0$ y $i\ge1$ sólo queda el término en cero, de valor absoluto a lo sumo $2^{-i}$. Para $j=k$ e $i=1,2$ cada valor es $3^{-i}+O(1/t)$, de donde sale la cota por cancelación. Para $i\ge3$ la multiplicidad es al menos una constante por $t^3$ por resta de dimensiones. La suma de los cuadrados de todos los valores propios, contados con multiplicidad, es por simetría
$$
        \binom{3t}t\bigg/\left(\binom tk\binom{2t}{t-k}\right)
               =O(\sqrt t)
$$
por Stirling, al distar k una constante de $t/3$. Esto basta para (5).

## 6. Un punto exterior en casi todas las filas plenas

Poner $p_x=\Pr(T\in\mathcal C_x)$. Así $\sum p_x\le 4t$. Llamar frecuentes los puntos con $p_x\ge t^{-24}$. Salvo probabilidad $O(t^{-5})$, dos t-partes disjuntas uniformes no comparten ningún punto exterior no frecuente en sus filas elegidas. En efecto por [partición (1)](particion.md), con $a>3/4$, la probabilidad es a lo sumo
$$
           C\sum_{x:\ p_x<t^{-24}} p_x^{a+1/2}
               \le 4Ct\cdot t^{-24(a-1/2)}.
$$
Por §4, salvo en una parte exponencialmente pequeña de la capa, cada etiqueta contiene a lo sumo dos puntos frecuentes, tomando unión sobre las ternas de esos $O(t^{25})$ puntos. Por tanto la suma de $p_x$ sobre ellos es a lo sumo $2+o(1)$.

Tomar $\epsilon\to0$ tan despacio que $\epsilon\ge t^{-24}$ y el segundo tope de §4 sea $o(\epsilon^2)$. Hay $O(1/\epsilon)$ puntos con $p_x\ge\epsilon$. Por unión de parejas casi toda etiqueta contiene a lo sumo uno de ellos. Además dos t-partes disjuntas al azar tienen con probabilidad $1-o(1)$ un punto común de esa talla en sus etiquetas. Siempre hay uno común por prolongación a una partición. Para descartar los frecuentes de menor talla repetir la cota anterior, ahora con $(2+o(1))C\epsilon^{a-1/2}$.

Asignar a cada parte T el punto único de esa talla si existe y un símbolo especial en otro caso. Las dos partes disjuntas llevan con probabilidad $1-o(1)$ el mismo símbolo no especial. Una clase de símbolos de densidad p tiene probabilidad a lo sumo $p^2+p(1-p)/2$ de contener a ambas por (5), aplicándolo a su indicador centrado. Sumando, necesariamente hay un símbolo de densidad $1-o(1)$ y no es el especial. En particular hay x con
$$
                  \eta=1-p_x=o(1).
$$
Es único con $p_x>3/4$ por §4. Todas las estimaciones son uniformes en las elecciones de las filas.

## 7. Corregir el error

Para cada $y\ne x$ sea $q_y=\Pr(T\in\mathcal C_x\cap\mathcal C_y)$. Tenemos
$$
                       q_y=O(\eta+1/t).                         \tag{6}
$$
En efecto tomar al azar tres t-partes con sus tres intersecciones iguales a un mismo conjunto de k elementos. Se pueden sortear por permutación uniforme de cualquier ejemplo. Si las dos primeras llevan x e y, la tercera no lleva x por §2, pues de otro modo el exceso exterior sería al menos tres.
Cada pareja se distribuye como en (5) con $j=k$. Aplicar esa cota primero a las dos primeras, luego a la primera y la tercera, siempre tras centrar los indicadores. Resulta
$$
   q_y^2-O(q_y/t)\le q_y\eta+O(\sqrt{q_y\eta}/t).
$$
Si $q_y\le\eta$ ya tenemos (6), y de otro modo basta dividir por $q_y$.

Volver a tomar T,U disjuntas uniformes. La probabilidad de que ninguna tenga x es $O(\eta^{a+1/2})$ por partición. Si T carece de x y U lo tiene, deben compartir algún y. Podemos exigir que sea frecuente y que T lleve a lo sumo dos puntos frecuentes, salvo un error $O(t^{-5})$. Para cada y frecuente distinto de x poner
$$
 e_y=\Pr(T\notin\mathcal C_x,\ T\in\mathcal C_y,                   |L_T\cap\{\text{frecuentes}\}|\le2).
$$
Entonces $\sum e_y\le 2\eta$ y $\sum q_y\le 2+o(1)$ sobre esos y. Por partición aplicada a las dos familias de densidades $e_y,q_y$, y por Hölder,
$$
 \eta\le O(t^{-5}+\eta^{a+1/2})+C\sum_y e_y^a q_y^{1/2}
       \le O(t^{-5}+\eta^{a+1/2}+\eta^a(\eta+1/t)^{a-1/2}).
$$
En el último paso se extrajo el máximo de $q_y^{a-1/2}$ antes de usar los exponentes $1/a$ y $1/(1-a)$. Si $\eta$ fuese al menos una constante positiva por $1/t$ en una subsucesión, todo el último miembro sería $o(\eta)$ pues $2a-1/2>1$. Luego $\eta=o(1/t)$.

Por último cambiar la elección de una fila plena a la vez, hasta tener una que omita x en toda t-parte que lo permita. No cambia la identidad del punto dominante. En efecto el anterior sigue con densidad mayor que $3/4$ pues sólo cambia un término entre $\binom{3t}t$, y hay unicidad a ese umbral. Al final obtenemos $\eta_*=o(1/t)$, contradicción con (4). Esto prueba el teorema.
