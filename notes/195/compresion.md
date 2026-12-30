# Cuando las inversiones de dos signos son escasas, se comprimen las cuatro posiciones

30 de diciembre de 2026 UTC. [Fuentes](frontera.md). Usamos los dos sentidos de lectura del 195. El rango R de una etiqueta es su posición entera en el orden inducido en $[-N,N]$, entre 1 y $2N+1$. La amplitud de una familia de etiquetas es su rango máximo menos el mínimo.

## 1. Cuatro rangos

Consideremos órdenes sin progresiones aritméticas de cuatro términos en orden. Para $x,z>0$ enteros con $2x+z,x+2z\le N$ poner
$$
                  a=2x+z,\quad b=x,\quad c=-z,\quad d=-(x+2z).
$$
Se dice que hay inversión simultánea si $a\prec b$ y $d\prec c$. Es la situación de [Roma-Shem §10](https://github.com/Roma-Shem/erdos-195-partial-results/blob/main/notes/t2_analysis.md).

**Proposición.** Si por una sucesión de órdenes con $N\to\infty$ hay $o(N^2)$ inversiones simultáneas, para cada $h_N=o(N)$ no negativo se pueden tachar $o(N)$ etiquetas de modo que, uniformemente, toda cuaterna del tipo indicado que sobreviva y cumpla
$$
             R(a)\le R(b)+h_N,\qquad R(d)\le R(c)+h_N                 \tag{1}
$$
tiene amplitud $o(N)$. Incluso puede usarse algún $h_N\to\infty$, aunque la amplitud resultante puede ser de orden mayor que $h_N$.

El enunciado se aplica en particular a restricciones de una enumeración hipotética. La supresión no cambia los rangos usados en (1). La forma cuantitativa por contraposición es que para $\delta>0$ fijo, $\delta N$ cuaternas disjuntas de amplitud $\ge\delta N$ con (1) para $h_N\le\epsilon N$ obligan a $\epsilon N^2$ inversiones simultáneas, con $\epsilon>0$ dependiente de $\delta$, para N grande.

## 2. Tres rangos y una sola separación

Para verlo, usar cualquier familia de $\gg N$ ternas disjuntas de etiquetas $(u,v,w)$ de una progresión de paso no nulo. Supongamos que u y v son positivas y w negativa, o bien con los tres signos cambiados. Supongamos también que los cuartos términos $2w-v$ son distintos entre sí, de módulo a lo sumo N, y que
$$
 R(u)\le R(v)+o(N),\qquad R(v)\le R(w)+o(N),
$$
uniformemente, con al menos una de las dos desigualdades estricta y con margen $\gg N$ en el sentido creciente. Entonces hay $\gg N^2$ inversiones simultáneas.

Usamos la inyectividad adicional del cuarto término para conservarlo dentro de la ventana al mezclar. Descartando como máximo $2\lambda N+2$ ternas, queda margen $\lambda N$ para el extremo, con $\lambda>0$ fijo suficientemente pequeño. Seleccionar por palomar una subfamilia de tamaño lineal con todos los v en un intervalo de longitud $\lambda N/4$ y todos los w en otro. Cualquier mezcla conserva el extremo en la ventana. Pasar a una misma elección de signos y de desigualdad con margen macroscópico.

Si $R(w)-R(v)\gg N$, subdividir los rangos de v en intervalos más cortos que un cuarto de esa separación garantizada. Conservar una sola celda de tamaño lineal. Todos los w quedan después de todos los v y u de la subfamilia. Ordenarla con $R(v_i)$ creciente. Aplicar el [lema triangular robusto](../84/triangular.md#4-forma-robusta) a las tres listas
$$
                         -u_i,\quad 2v_i,\quad w_i.
$$
Son inyectivas, de etiquetas de módulo $O(N)$, y las dos primeras suman la tercera término a término. Se obtiene $-u_j+2v_k=w_l$ para $\gg N^2$ parejas $j<k$, sin restricción sobre l. Descartar las $o(N^2)$ de diferencia de rangos $R(v_k)-R(v_j)$ no mayor que el error permitido. Entonces $u_j\prec v_k\prec w_l$.

Si $R(v)-R(u)\gg N$, conservar en cambio una celda de rangos de v donde todos los u queden antes de todos los v y w. En el mismo orden de índices usar las listas
$$
                          2v_i,\quad -w_i,\quad u_i.
$$
Se obtiene $2v_j-w_k=u_l$ para $\gg N^2$ parejas $j<k$. Salvo $o(N^2)$ excepciones, $u_l\prec v_j\prec w_k$.

En ambos casos la terna resultante empieza por el extremo del mismo signo que su segundo término. Para impedir una cuaterna en orden, el extremo restante debe preceder al tercer término. Se tiene una inversión simultánea. Los centros recuperan la terna y por inyectividad los índices de las dos entradas usadas, de modo que la cuenta es cuadrática.

## 3. Paso a las cuatro posiciones

Si hay $\gg N$ cuaternas disjuntas como en (1) de amplitud $\gg N$, al menos una de las dos ternas $(a,b,c)$ o $(d,c,b)$ sirve en §2 para una subfamilia de tamaño lineal. Esto se entiende pasando a subsucesiones. Si para algún $\rho>0$ hay $\gg N$ distancias de centros al menos $\rho N$, tomar la terna que tiene sus dos centros en orden creciente, conservando una elección que se repita linealmente. En caso contrario se conserva una proporción tendiente a uno de las cuaternas con distancia de centros $o(N)$, mediante un umbral decreciente suficientemente lento. Por la amplitud lineal, una de las dos comparaciones de (1) debe tener margen lineal en el sentido creciente para una subfamilia de tamaño lineal. Sirve la terna que empieza por ese extremo.

Por tanto para cada $\delta>0$ fija un empaquetamiento maximal de cuaternas de amplitud $\ge\delta N$ que cumplan (1) consta de $o(N)$ miembros. Tachar sus etiquetas las alcanza todas. Haciendo tender $\delta$ a cero suficientemente despacio se obtiene la afirmación uniforme. La contraposición cuantitativa sigue tomando una sucesión con $\epsilon\downarrow0$ si fallara. No se deduce que la cantidad de inversiones simultáneas sea sublineal.

## 4. Un mismo orden auxiliar con linealmente muchas excepciones comprimidas a todas las escalas

Para todo entero fijo $H\ge0$ existe un orden lineal de todos los enteros sin cuaternas en orden, con segmento inicial formado por $[-H,H]$, tal que para todo N suficientemente grande

* hay a lo sumo $O(N)$ inversiones simultáneas con extremos en $[-N,N]$,
* entre ellas hay $\gg N$ cuaternas disjuntas, con ambos centros de magnitud $\gg N$ y amplitud $O(1)$ en el rango de la ventana.

Las constantes pueden tomarse absolutas. El tipo de orden no es el de los naturales.

Sea T el orden binario que compara primero el bit de unidades, luego el de dos y así sucesivamente, con cero antes de uno, usando residuos no negativos también para enteros negativos. En toda progresión no constante las comparaciones contiguas por T alternan según el primer bit que cambia, la valoración del paso. Elegir $q_0$ potencia de dos, $q_0\ge100(H+1)$, y $q_i=32^i q_0$. Trabajar en un árbol de clases residuales. En la raíz se adelantan todas las etiquetas de $[-H,H]$ en orden inverso a T, luego se recorre cada una de las clases módulo $q_0$ por T usando sólo las etiquetas restantes.

En una clase $r\bmod q$, $0\le r<q$, $q=q_i$, actuar como sigue.

* Si la clase no contiene ninguna etiqueta ya adelantada en los niveles superiores y $q/4\le r<3q/4$, adelantar allí las dos etiquetas $r-2q,r+q$ en orden inverso a T.
* En cualquier caso ordenar las etiquetas restantes de la clase por subclases módulo $32q$ según T, repitiendo la regla en cada subclase.

Una etiqueta adelantada deja de participar en las pruebas posteriores de comparación, pero se recuerda su presencia al decidir si se permiten nuevos adelantos en su clase. El orden está bien definido porque toda pareja acaba separándose por residuos. En toda terna de etiquetas basta el primer nodo donde se distinguen sus posiciones, ordenando la eventual pareja que sigue junta dentro de su parte. Alguna clase infinita precede a otra, lo que impide el tipo requerido para una enumeración.

**Ausencia de cuaternas.** Fijar una progresión de paso no nulo y mirar las cuatro etiquetas desde la raíz mientras siguen en una misma clase. Si ninguna se adelanta y se separan por subclases, toda comparación vecina se decide por T, pues el paso no es múltiplo del módulo nuevo. Esto excluye el orden indicado. Si se adelantan algunas, para una cuaterna prohibida éstas tendrían que ser un segmento inicial de la progresión. Tres o más son imposibles por alternancia en T inverso. Con dos, su diferencia no es múltiplo del módulo que sigue, por $2H<q_0$ en la raíz y por $3q<32q$ después. Así la comparación de los dos últimos términos se hace por T y se opone a la de los dos primeros, que se hizo por T inverso.

Con un único adelanto, las tres etiquetas restantes se comparan por T en sus dos saltos contiguos. En efecto mientras no se separen por residuos siguen en una clase que también contiene al primer término, así que no se permite adelantar ninguna de las tres. Al separarse, los dos saltos quedan decididos a la vez y sus comparaciones son opuestas. Esto termina la prueba para los dos sentidos del paso.

**Coste.** En una inversión simultánea al menos una comparación extremo-centro difiere de T por la alternancia. Para cualquier pareja que difiera de T, la primera de sus etiquetas en el orden construido fue adelantada, en un nodo que contiene también la segunda. En nuestro caso esa primera etiqueta es el extremo, necesariamente de mayor magnitud que el centro. Si está en el segmento de la raíz hay $O(H^2)$ posibilidades de pareja. En un nivel de módulo q, el extremo tiene magnitud menor que $2q$ y mayor que q. El centro es congruente módulo q y de menor magnitud, con a lo sumo cuatro opciones. Cada pareja determina la cuaterna. Resultan $O(q)$ posibilidades en ese nivel, y sólo interesan los $q<N$. Su suma es $O(N)$, incluyendo la raíz para $N\ge (H+1)^2$.

**Empaquetamiento.** Tomar q máximo con $2q\le N$, entre los módulos indicados. Así $N/64<q\le N/2$. A lo sumo
$$
                   2H+1+2\sum_{q_j<q}q_j <q/4
$$
clases de este nivel contienen algún adelanto anterior. Quedan al menos $q/4$ clases donde se adelantan los extremos de
$$
                   r-2q,\quad r-q,\quad r,\quad r+q.
$$
Sus centros tienen magnitudes al menos $q/4$. Las cuatro etiquetas pertenecen al mismo nodo y ninguna fue adelantada antes, luego todas las etiquetas que se interponen en la ventana también pertenecen a ese nodo. Su número incluyendo las cuatro es a lo sumo $1+2N/q<129$. Las cuaternas son disjuntas, con ambos extremos antes de ambos centros. Esto prueba la afirmación.

La construcción admite anclas tempranas como conjunto, con orden prescrito por T inverso. No permite sustituir ese orden por cualquier palabra, ni proporciona una sucesión coherente de prefijos exhaustivos al hacer crecer H.

[Comprobación finita](../../experiments/195/comprimir.py) independiente de la prueba. Ejecutar desde la raíz con Python 3 y aserciones activas. Se enumeran las progresiones crecientes y se prueban las dos orientaciones. Las columnas son H, N, q, número total de inversiones simultáneas y número de ellas para la plantilla de paso q con amplitud hasta 128.

~~~text
python3 experiments/195/comprimir.py 2 1024
2 1024 512 256 256
python3 experiments/195/comprimir.py 0 8192
0 8192 4096 2112 2048
~~~

Lecturas independientes de [las dos desigualdades](../review-195-compresion.md) y [la construcción](../review-195-empaquetar.md). Se explicitó la separación por subsucesiones sugerida en la primera lectura. La [aplicación a solapes](solapes.md) utiliza pasado finito y la [aplicación a un período](periodo.md) determina la escala correcta por valoración del paso.
