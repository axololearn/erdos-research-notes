# Corrección de las cargas por pendiente recuperada con las mismas dos plantillas

29 de diciembre de 2026 UTC. Ampliación de [dos plantillas](dos-plantillas.md), motivada por la [objeción de la revisión independiente](../review-734-12.md). Esta corrección elimina una desigualdad de conteos de incidencias, sin demostrar unicidad individual. La [revisión de IA](../review-734-13.md) aportó la rectificación del final.

## El defecto de la primera asignación

Para dos puntos de una misma celda i en grupos distintos $x\ne x'$ se recupera la pendiente física
$$
 a=\frac{y-y'}{x-x'}-i
$$
si fueron cubiertos por un bloque de cualquiera de las dos plantillas. En una celda llena, para cada a hay $p(p-1)p^3$ parejas ordenadas que requieren esa pendiente. Se eligen x y x' distintos, una de las dos coordenadas y, y libremente z y z'.

Con la asignación original, la cantidad de incidencias de pareja que ofrecen las dos plantillas juntas para ese valor de a es
$$
 p^2\sum_{e,u}T_{i,(e,a),u}(T_{i,(e,a),u}-1)
 =p^3(t_0^2+t_1^2-t_0-t_1)+2Wp^2,
$$
donde $t_e=t_{(e,a)}$. Esta cuenta es válida aunque se recorten los grupos de las últimas celdas, siempre que i sea una de las celdas llenas. En la primera distribución de tamaños todos los t superan $0.52p$ para p grande porque $0.7-\sqrt{3/100}>0.52$. Además $\gg p$ de los t superan $0.86p$ por los índices $0.95p\le j\le p-128$ de la primera progresión y el miembro mayor de cada pareja. Para $\gg p$ pendientes se tiene entonces $t_0^2+t_1^2\ge(0.86^2+0.52^2)p^2=1.01p^2$. Hay $\gg p^5$ incidencias de exceso para cada una. La multiplicidad máxima dos da $\gg p^6$ parejas dobles dentro de cada celda llena. Por la carga exacta también hay otras tantas ausentes. Esta observación es del revisor y se refiere a la asignación anterior a la corrección que sigue.

## Cambio de etiquetas

Agrupar los $2p$ números $t_L$ en sus parejas naturales de suma d, y escribir ahora $L=(e,j)$ con $j\in K$ índice de pareja y $e=0,1$. En [la versión de tolerancia](tolerancia.md) los números mayores se mantienen en la plantilla cero. No se cambia ningún $F_{i,x,L,u}$. En la fórmula de las etiquetas físicas usar
$$
 a=j+u,\qquad
 y=(a+i)(x-u)+e i^2+v,\qquad
 z=\beta_e\big((x-u)^2+2\nu i a\big)+w.
$$
Para cada e el cambio $(j,u)\mapsto(a,u)$ es biyectivo. Por ello siguen válidas las pruebas de inyectividad dentro de cada plantilla y de intersección a lo sumo cuatro. El conteo de cargas y tamaños no dependía de las etiquetas. Tampoco cambia el argumento de la tolerancia por grupos, que sólo necesita el número de columnas activas en cada plantilla.

Para cada i y a fijos, al recorrer u el índice $j=a-u$ pasa por todas las parejas. Así
$$
 \sum_{e,u} T_{i,(e,a-u),u}=pd=R,
$$
$$
 \sum_{e,u} T_{i,(e,a-u),u}^2
 =\sum_L t_L^2+2d\sum_u\delta_i(u)+2\sum_u\delta_i(u)^2
 =p^3+2W.
$$
La oferta para a pasa a ser exactamente $p^2(p^3+2W-R)=p(p-1)p^3$, igual a la demanda. Por tanto las incidencias de parejas ordenadas se equilibran **para cada pendiente a en cada celda llena**.

## Qué exigiría la unicidad en esa celda

Para $x\ne x'$ fijar $v_0=(x+x')/2$ y $w_0=(z-z')/(2(x-x'))$. Dada la pendiente física a, las dos columnas candidatas tienen
$$
 u_e=v_0-w_0/\beta_e,\qquad j_e=a-u_e.
$$
Sería preciso que la suma de los dos productos de indicadores
$$
 \sum_{e=0}^1 F_{i,x,(e,j_e),u_e} F_{i,x',(e,j_e),u_e}
$$
fuera uno para cada pareja. Esto no puede ocurrir. Para comprobarlo, fijar i y a. Reindexar los dos subconjuntos de columnas por $h=u_0$ en la primera y $h=-\beta_1u_1$ en la segunda. Puesto que $\beta_0=1$ y $\beta_1=2$, la segunda coordenada h correspondiente a la primera es
$$
 -\beta_1u_1=-u_0-(\beta_1-1)v_0=-h-v_0.
$$
Se obtiene el sistema de [rigidez de dos opciones](rigidez.md) en el grupo diedral $K\rtimes\{\pm1\}$ de orden $2p$. La multiplicación izquierda por $(-v_0,-1)$ lleva $(h,+1)$ a $(-h-v_0,-1)$ e intercambia de vuelta ambas columnas. Para x fijo cada traslación se usa una sola vez al variar $x'\ne x$. Las filas son los p valores de x. La rigidez exigiría $p-O(1)$ columnas completas. Sin embargo cada columna tiene menos de p grupos activos en la celda por (3) de la nota de partida, tanto allí como en la versión de tolerancia fija. Esto excluye la unicidad para las dos plantillas actuales aun después de corregir las cargas por pendiente.

## Variante con intercambio de coordenadas

Como alternativa para explorar la unicidad, intercambiar y y z en la segunda plantilla después de calcular las fórmulas de las coordenadas, manteniendo la primera igual. Ya no se recupera una pendiente común de ambas. La inyectividad en cada plantilla se conserva por permutación. También la cota de cuatro puntos comunes se mantiene para $p>5$. En efecto las ecuaciones de igualdad tienen, como partes homogéneas de grado dos en i y x, $ix-2x^2$ y $x^2-ix-i^2$. La primera se escribe
$$
 (x+c)i=P(x)
$$
con P de término principal $2x^2$. Sustituir $i=P(x)/(x+c)$ en la otra y multiplicar por $(x+c)^2$ da un polinomio en x de grado cuatro, de coeficiente principal $1-2-4=-5$. Para $x=-c$ sólo puede haber soluciones si $P(-c)=0$. Entonces la cuártica es divisible por $(x+c)^2$ y se obtienen como máximo dos valores adicionales de i en esa fibra por la segunda ecuación. En total hay a lo sumo cuatro soluciones.

Esta variante conserva las conclusiones originales y la tolerancia por grupo. Una coordenada común oculta impide la unicidad, como se prueba al final.

## Contraste finito de las tres asignaciones

El [programa](../../experiments/734/dos_plantillas.py) comprueba con enteros las ecuaciones de los dos niveles de la tabla en dos ejemplos pequeños. Se eligen los índices triangulares y las perturbaciones de signo directamente, en lugar de la receta asintótica. Para p igual a 31 hay dos celdas de 31 grupos y no se recorta. Para p igual a 41 hay cuatro celdas con 41, 41, 20 y 20 grupos completos conservados antes de los grupos parciales. Se contrastan las sumas de cada capa, los márgenes redondeados, las cargas de todos los puntos frente a cada celda antes de la restricción y, para la asignación de pendientes corregida, el conteo por a. Las cargas dependen sólo del grupo, por lo que basta una comprobación por grupo.

Para p igual a 31 se enumeran también todas las parejas de grupos distintos y todas las diferencias posibles entre las etiquetas de sus puntos. Al comparar el vector de multiplicidades $(0,1,2)$, el original da $(386753,1043745,386753)$, el corregido $(390793,1035665,390793)$ y el intercambio de coordenadas $(391986,1033279,391986)$. Esto ilustra que el equilibrio agregado no asegura menos colisiones. La cota de cuatro se contrasta por muestreo de parejas de columnas y enumeración de sus traslaciones relativas. Ejecutar `python3 -B experiments/734/dos_plantillas.py` para reproducir la [salida](../../experiments/734/dos_plantillas.txt).

## Rectificación tras examinar el intercambio

El revisor de la prueba de dos plantillas observó una obstrucción más general que también alcanza el intercambio. Aunque la pendiente definida por la coordenada y ya no sea común, hay **otra coordenada común**. En cada plantilla e aplicar a las etiquetas $(y,z)$ una transformación afín de matriz invertible $M_e$, incluso elegida por celda. En una celda i, para grupos x y $x'$ distintos, la diferencia de las etiquetas transformadas dividida por $x-x'$ es
$$
 h_e+w_e v_0,\qquad
 h_e=M_e(a+i,-2\beta_e u),\qquad
 w_e=M_e(0,2\beta_e),\qquad v_0=(x+x')/2.
$$
Para cada e, $h_e$ recorre $K^2$ sin repetir cuando se recorren las columnas. La condición entre las dos columnas es $h_1=h_0+w v_0$, con $w=w_0-w_1$. Si w es no nulo, restringir a cualquier recta afín paralela a w. Parametrizar $h_0=h_*+w t$ y $h_1=h_*-w t'$ en esa recta. Se exige $t'=-t-v_0$, exactamente la reflexión ya excluida por rigidez. Si w es cero, para cada h fijo se tendrían dos subconjuntos de los p grupos, de modo que cada par esté en exactamente uno de los subconjuntos. Si los dos fueran propios, tomar un grupo fuera del primero y otro fuera del segundo da un par sin cubrir si son distintos. Si son iguales, ese grupo no está en ninguno y tampoco se cubren sus parejas. Por tanto uno debe ser completo, imposible. Aquí sólo se usa una celda llena, sin suponer que aplicar transformaciones distintas por celda conserve la inyectividad fuera de esa celda.

Se excluye así la unicidad en la variante de intercambio y sus análogas afines. La variante conserva todas las cotas parciales probadas antes.
