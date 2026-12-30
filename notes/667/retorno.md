# Caminos con visitas al nivel anterior

30 diciembre UTC. [Antecedentes](frontera.md). Esta es la parte combinatoria de una cota para el número de saltos estrictos del 667. Seguimos la recursión de Janzer, Sudakov y Tomon y el empleo de dígitos por ToskElCalcetin y Moyano. La novedad buscada es conservar varios conjuntos a la vez para poder **volver al anterior**. Se controla el coste de parar tras cualquier número exacto de vértices, sin despreciar los caminos a medio recorrer.

## 1. Regla y resultado

Fijar un entero $p\ge 3$ y números reales $0<\beta_i<1$ para $0\le i\le k$, con $\beta=\beta_0$, tales que en cada paso $0\le i<k$
$$
 1+\beta_{i+1}=a_i\beta_i+b_i\beta_{i-1},\qquad
 0<\beta_{i+1}<\beta_i,\quad
 a_i\ge b_i\ge0,\quad b_0=0.                                      \tag{1}
$$
Los dígitos a y b son enteros, y se omite el segundo sumando cuando $i=0$.

Si $p\beta_k\le 2$, para todo X suficientemente grande, todo grafo de al menos $X^{1+\beta}$ vértices e independencia a lo sumo X contiene p vértices que generan al menos
$$
                     (1+\beta)p-4k-8                              \tag{2}
$$
aristas. El umbral de X puede depender de **todos** los datos fijados. En particular los dígitos pueden superar p. No se exige una cota uniforme para iniciar el proceso.

Mediremos el coste de añadir vértices y aristas por $1+\beta$ por vértice menos uno por arista. Sólo se acreditan aristas efectivamente distintas con ambos extremos ya presentes. Se puede omitir cualquier otra.

## 2. Qué se conserva

Al inicio de la etapa i se dispone de dos conjuntos disjuntos de vértices activos $R_i,R_{i-1}$ (sólo el primero si i es cero). Para cada uno,
$$
             |R_j|=\Theta(X^{1+\beta_j}).
$$
Cada vértice de $R_i$ tiene $\Omega(X^{\beta_{i-1}})$ vecinos en $R_{i-1}$ si i es positivo. En todas estas cotas se permiten constantes positivas fijas dependientes de la etapa y de los datos.

Hay además una lista inicial, fuera de ambos conjuntos, que ya podemos incorporar con coste de cualquier prefijo a lo sumo $4i+2$ y coste total a lo sumo $2i$. Para cualquier secuencia de peticiones de vértices activos distintos, uno a uno y en cualquier orden, sabemos añadir cada uno trayendo vértices auxiliares que no están en los conjuntos activos y que no habían aparecido. Se añaden también aristas, ninguna de ellas entre dos activos de esta etapa. Para una petición de $v\in R_j$ las garantías son

* coste incremental total a lo sumo $1+\beta_j$,
* coste incremental hasta **cualquier prefijo de esta petición** a lo sumo $2i+2$.

Puede aportarse un vértice con sus aristas a otros que ya están presentes como una sola operación. Cada petición trae al menos su propio vértice. Las garantías se refieren a peticiones sucesivas sin reiniciar. Al principio basta $R_0$ de tamaño $\lceil X^{1+\beta}\rceil$, la lista vacía e incorporar cada solicitado sin más aristas.

## 3. Preparación de los conjuntos

Se pueden tomar partes $A\subset R_i$ de al menos la mitad de su tamaño y, si procede, $B\subset R_{i-1}$, con grados mínimos
$$
 A\to A,\ B\to A:\quad \Omega(X^{\beta_i}),\qquad
 A\to B:\quad \Omega(X^{\beta_{i-1}}).
$$

Eliminar sucesivamente vértices que violen cualquiera de esas cotas. El umbral interno puede tomarse $|R_i|/(8X)$. Los retirados por esta razón forman por el orden inverso de eliminación un grafo coloreable con a lo sumo $|R_i|/(8X)+1$ colores, luego son menos de $|R_i|/4$. Si al principio el grado hacia $R_{i-1}$ es al menos $d=cX^{\beta_{i-1}}$, pedir hacia B grado al menos $d/2$. Cada retirado de A por esta otra razón perdió al menos $d/2$ aristas hacia puntos antes eliminados de B. Eliminar de B cuando queden menos de $d |R_i|/(8 |R_{i-1}|)$ vecinos en A. En total se han podido perder así menos de $d |R_i|/8$ aristas, suficiente para concluir.

Para $i<k$, usar una sucesión de $a_i+b_i$ letras
$$
                   (BA)^{b_i} A^{a_i-b_i}.                        \tag{3}
$$
La raíz se coloca antes de la palabra en A. Cada letra tiene un conjunto propio de candidatos en A o B, todos disjuntos. Reservar además una parte de A para el siguiente nivel y otra para la raíz. Se obtiene que las cotas de grado hacia cualquier parte correspondiente se conservan hasta un factor constante y cada parte retiene una fracción constante de su conjunto. En efecto repartir en cada conjunto uniformemente al azar entre su número fijo de partes, independientemente por vértice. Las colas de Chernoff para tamaños y grados fallan con probabilidad exponencialmente pequeña en una potencia positiva de X, y hay un número polinómico de condiciones.

## 4. Expansión y colisión

Fijar una raíz. En la letra siguiente alcanzar todos los candidatos vecinos de los alcanzados en la letra anterior, empezando por la raíz. Dar a cada alcanzado un solo padre entre ellos. Esto forma un árbol, ya que las partes son disjuntas. Si en alguna letra un candidato z tiene al menos p posibles padres distintos, detenerse **antes** de asignarle uno y proceder como sigue.

Iniciar la lista de §2, pedir la raíz y z, y después recorrer desde la raíz los caminos a p padres distintos, uno tras otro. De cada camino sólo se pide el sufijo nuevo. Por cada pedido del sufijo añadir también la arista del árbol al padre. Al llegar al final acreditar la arista a z en esa misma operación. Son aristas distintas entre activos, adicionales a las de §2. Todos los sufijos son no vacíos porque sus finales están en una misma letra. El coste de un sufijo terminado es a lo sumo cero. En efecto la suma de los $\beta_j$ de sus letras no supera uno porque cualquier prefijo propio de (3) pesa a lo sumo $1+\beta_{i+1}-\beta_i<1$, y aún hay que descontar la última arista a z.

Hay así al menos p vértices. Parar exactamente en el p-ésimo. Tras la inicialización y los dos pedidos iniciales el coste es a lo sumo $2i+4$, y los sufijos completos no lo aumentan. Durante un sufijo se añade a lo sumo uno por las letras completadas y $2i+2$ por la petición incompleta. También si se para antes de los sufijos queda un coste a lo sumo $4i+7$. Esto da (2).

## 5. Sin colisión

En ausencia de la colisión, en una letra de tipo j el número de alcanzados se multiplica al menos por una constante positiva por $X^{\beta_j}$, contando las aristas entre las dos partes y usando la cota de p posibles padres. Por tanto en la última letra hay $\Omega(X^{1+\beta_{i+1}})$ alcanzados. Tomar una selección $R_{i+1}$ de ese orden. Como nuevo $R_i$ tomar la parte reservada de A. El grado de $R_{i+1}$ hacia ésta tiene la cota pedida por terminar la palabra en A.

Incorporar a la lista inicial la petición de la raíz. El coste total pasa a ser a lo sumo $2i+2$ y el de cualquier prefijo a lo sumo $4i+2$ por la cota burda de §2. Esto basta para la siguiente etapa.

Cada petición en la parte reservada se hace directamente a la lista previa. Cada petición en $R_{i+1}$ se sirve recorriendo su camino desde la raíz y pidiendo a la etapa anterior sólo el sufijo nuevo, con una arista al padre por cada nueva letra. Se conserva el árbol de caminos ya pedidos, cerrado bajo tomar prefijos. Sus interiores no están en ninguno de los dos nuevos conjuntos activos, ni pueden haber sido añadidos como auxiliares de los pedidos de la etapa anterior, que los consideraba activos. El coste del pedido es a lo sumo la suma de los pesos de la palabra, $1+\beta_{i+1}$. Hasta una interrupción dentro de un pedido anterior se paga a lo sumo dos por las letras completas y $2i+2$ por el pedido interrumpido. También se conserva la ausencia de aristas acreditadas entre dos activos nuevos.

## 6. Final

Si se llega a i igual a k, tomar en A una estrella de p hojas por §3. A la lista inicial añadir el centro y después sucesivamente las hojas acreditando sus aristas al centro. El coste de las hojas completas es en total a lo sumo $p\beta_k\le2$. Basta parar al llegar a p vértices. En todo prefijo el coste es a lo sumo $2k+2+2+(2k+2)$ o se ha parado en la lista inicial. Esto termina (2).
