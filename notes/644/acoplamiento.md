# Elecciones correlacionadas y una transferencia en dos sentidos

29 de diciembre de 2026 UTC. Extensión de [las sustituciones](sustituciones.md) para [Erdős 644](https://erdosproblemaday.com/problem/644). Los suelos y las familias son finitos y no vacíos. No se permiten miembros vacíos.

## Dos condiciones diferentes

Sea H una familia en V con $P_r$ y sea $\mathcal B$ una familia en X. No suponer ninguna estructura de matroide en esta primera reducción.

1. Supongamos que existe una distribución sobre funciones $f:V\to X$ tal que para cada $B\in\mathcal B$
$$
                 \Pr_f[\exists E\in H,\ f(E)\subseteq B]>1-1/r.         \tag{1}
$$
Entonces $\mathcal B$ tiene $P_r$. En efecto, dadas a lo sumo r filas B, por cota de unión alguna **misma** función sirve para todas. Una transversal de dos puntos de las filas E correspondientes se envía a una transversal de las B.
2. Para cada $x\in X$ fijar un conjunto $U_x\subseteq V$ de tamaño a lo sumo $w_x$. Si para cada $E\in H$ el conjunto $\{x: E\cap U_x\ne\varnothing\}$ contiene algún $B\in\mathcal B$, entonces
$$
                 \tau(H)\le \min_{T\text{ transversal de }\mathcal B}
                                   \sum_{x\in T}w_x .                  \tag{2}
$$
Basta tomar la unión de los $U_x$ para $x\in T$. No se exige que los $U_x$ sean fibras de f.

En particular, cuando $\mathcal B$ es la subfamilia de bases de rango positivo de un matroide cerrada bajo [intercambios preferentes](preferencias.md) y $w_x>0$, la prueba ponderada de [sustituciones](sustituciones.md) da
$$
            \tau(H)\le c_r K +2^{r-1}a W,\qquad
            \tau(H)\le 3K/4+6W\quad (r=7)
$$
con $K$ el máximo peso de una base del matroide, incluyendo las no permitidas, y $W=\max_x w_x$. Los dos requisitos pueden comprobarse con construcciones distintas.

## Productos recortados

Usar los índices I, las bases permitidas $\mathcal A$, los suelos y las familias locales $\mathcal H_i$ de [sustituciones](sustituciones.md). Permitir ahora que la familia real H sea una **subfamilia** del producto descrito allí. Para cada i fijar un entero positivo $p_i$ tal que $\tau(\mathcal H_i)\le p_i k_i$. Pedir una distribución conjunta de emparejamientos locales de tamaño $p_i$. Los emparejamientos pueden estar correlacionados entre sí y no tienen por qué ser maximales. Sus miembros son distintos y disjuntos dentro de cada suelo. Una vez elegidos, etiquetarlos mediante permutaciones uniformes independientes en cada suelo. Denotar el resultado por $D_{ij}$ con $1\le j\le p_i$.

Para cada $A\in\mathcal A$ se requiere que la **esperanza** de la fracción de elecciones en $\prod_{i\in A}\{1,\ldots,p_i\}$ que dan un miembro de H sea mayor que $1-1/r$. Se admite también contar como buena una elección cuya unión contenga un miembro de H. Es una condición sobre los emparejamientos escogidos, no sobre el porcentaje de todo el producto local.

Tomar como $\mathcal B$ las bases permitidas con las copias paralelas de los índices, sin suprimir ninguna combinación de copias. Para (1), enviar a la copia $(i,j)$ todos los puntos de $D_{ij}$, y definir la función arbitrariamente en los puntos restantes. Una elección fija de copias por encima de A tiene la probabilidad requerida por las permutaciones aleatorias. Esto prueba (1). Para (2) fijar una transversal local de tamaño a lo sumo $p_i k_i$ y dividirla en $p_i$ conjuntos de tamaño a lo sumo $k_i$, permitiendo partes vacías. Asignar una parte a cada copia como su $U_x$. Cada miembro real con proyección A corta alguna parte en cada índice de A. Esas copias forman una base permitida. Con $w_{ij}=k_i$ resultan las mismas cotas de la nota anterior. En consecuencia se conserva el límite del máximo normalizado bajo el mismo presupuesto y $W=o(K)$. La construcción uniforme para la cota inferior satisface (1) con probabilidad uno.

Una aplicación directa permite suprimir todos los perfiles de etiquetas cuya suma sea cero módulo un entero $b>r$ cuando algún factor usado por cada base tiene un número de etiquetas divisible por b y se parte de emparejamientos fijos. Entre las elecciones del emparejamiento sobre cada base la fracción suprimida es $1/b$, aunque determinar todas las demás etiquetas restringe la última. Como en todo el enunciado, la cota sobre la transversal requiere que la familia recortada cumpla $P_r$.

## Una variante por etapas

También se pueden permitir fuertes recortes globales. Ordenar los índices I. Para cada i fijar $p_i$ con la misma cota transversal local y una distribución sobre emparejamientos de tamaño $p_i$ en $\mathcal H_i$. Para cada base permitida A y cada prefijo efectivamente prolongable a un miembro de H sobre A, si el índice siguiente de A es i, pedir que
$$
 \Pr[\text{un miembro uniforme del emparejamiento prolonga el prefijo sobre A}]
                         >1-1/r.                                      \tag{3}
$$
Aquí prolongar significa que sigue habiendo al menos una terminación en H. Incluir el prefijo vacío para cada base y exigir que toda A tenga alguna terminación. La distribución local de i es común a todos los prefijos y todas las bases.

Dadas a lo sumo r bases de copias, construir simultáneamente una realización de cada una. Recorrer I y, en el índice i, usar una sola muestra del emparejamiento con un etiquetado uniforme para todos los prefijos que requieren i. Por (3), alguna muestra etiquetada prolonga todos esos prefijos. Fijarla y continuar. Al final cada punto presente determina una sola copia entre todas las filas realizadas. Esto basta para transferir $P_r$. Se repite sin cambios la prueba de (2). La elección del etiquetado depende aquí de las bases a realizar, por lo que no se está afirmando (1).

Por ejemplo, en un alfabeto fijo con $b>r$ etiquetas se puede prohibir en cada posición después de la primera una etiqueta determinada por el prefijo. La fracción total permitida en una base de tamaño s es $(1-1/b)^{s-1}$. Para obtener ejemplos que también tengan $P_r$ con fracciones pequeñas basta intercalar un núcleo obligatorio con $P_r$, tomando como índices de éste un sumando de matroide uniforme con familias locales de un solo punto. Los índices con b etiquetas pueden ser coloops en otro sumando, con una familia local de b conjuntos unitarios disjuntos. Las prohibiciones se aplican entre índices de b etiquetas únicamente. En el núcleo la probabilidad de prolongar es uno. Dos puntos que alcancen las proyecciones del núcleo de r miembros cortan esos miembros completos. Este ejemplo muestra el efecto de (3) sobre la densidad del producto, sin buscar una transversal grande en los índices añadidos.
