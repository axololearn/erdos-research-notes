# Intersecciones vacías con testigos acotados

Resultado parcial para [Erdős 644](https://erdosproblemaday.com/problem/644), 29 de diciembre de 2026 UTC. La [reducción cromática de Plasma](https://erdosproblems.ai/wiki/research/erdos_644/helly_and_chromatic_reduction) da $\tau\le\lceil k/2\rceil+1$ cuando toda intersección vacía tiene un testigo de tamaño a lo sumo tres y cada siete miembros admiten una transversal de dos puntos. Allí queda pendiente la sublinealidad para esa clase. Usaremos un argumento de norma mínima en la envolvente convexa de vectores de incidencia. Los logaritmos son naturales.

Todas las familias de la prueba son finitas y sus miembros no vacíos, salvo que se indique expresamente la extensión a familias infinitas. Denotar por $\tau$ el tamaño mínimo de una transversal, con valor cero en la familia sin miembros. Decir que una familia tiene número de Helly a lo sumo h significa que toda subfamilia con intersección vacía contiene una de a lo sumo h miembros con intersección vacía. Escribir $P_s$ para la propiedad de que cualquier selección de a lo sumo s miembros tiene una transversal de tamaño a lo sumo dos.

**Teorema.** Para cada entero fijo $h\ge2$, toda familia H de rango a lo sumo k, número de Helly a lo sumo h y propiedad $P_{2h+1}$ satisface, uniformemente al crecer k,
$$
 \tau(H)=O_h\left(\frac{k}{(\log\log k)^{1/(2h)}}\right). \tag{1}
$$
En particular $\tau(H)=o(k)$ para h igual a tres y siete miembros locales. La condición de Helly no se deduce de la hipótesis local. El resultado no resuelve el problema sin esa condición.

## Un lema sin hipótesis de cubierta local

Sea $\mathcal A$ una familia no vacía en un suelo U de tamaño m, de número de Helly a lo sumo h, con $|A|\ge\alpha m$ para todo A y $0<\alpha\le1$. Escribir $\sigma=\tau(\mathcal A)/m$. Para
$$
 N=\lceil4h^2\alpha^{-2h}\rceil,\qquad C_h=8\cdot5^{h-1},
$$
se tiene la desigualdad finita
$$
 \log m\le h^N\left(\log(1/\sigma)+\frac{\log C_h}{h-1}\right). \tag{2}
$$

### Regularización por la norma

Usar en $\mathbb R^U$ el producto escalar normalizado $\langle f,g\rangle=m^{-1}\sum_{v\in U} f(v)g(v)$. Iniciar con $\mathcal B=\mathcal A$. Mientras se efectúan restricciones, poner $\mu=\tau(\mathcal B)/m>0$ y elegir f de norma mínima en la envolvente convexa de los vectores $\mathbf1_A$ para $A\in\mathcal B$. Sus entradas están en $[0,1]$, su media es al menos $\alpha$ y
$$
 \langle z-f,f\rangle\ge0
$$
para todo z en esa envolvente, por la derivada a la derecha del cuadrado de la norma sobre el segmento de f a z.

Poner $\delta=\alpha^h/(2h)$. Para cada $g:U\to[0,1]$ definir
$$
 \mathcal D(g)=\{A\in\mathcal B:\langle\mathbf1_A-f,g\rangle<-\delta\}.
$$
Si existe g con $\tau(\mathcal D(g))/m>\mu^h/C_h$, reemplazar $\mathcal B$ por esa subfamilia y empezar de nuevo. Todo z en la nueva envolvente cumple $\|z-f\|>\delta$ por Cauchy–Schwarz, pues $\|g\|\le1$. Así
$$
 \|z\|^2=\|f\|^2+2\langle z-f,f\rangle+\|z-f\|^2>\|f\|^2+\delta^2 .
$$
Como las normas al cuadrado no superan uno, hay a lo sumo N reemplazos. En el estado final
$$
 \tau(\mathcal D(g))\le m\mu^h/C_h\quad\text{para todo g},\qquad
 \log(1/\mu)\le h^N\left(\log(1/\sigma)+\frac{\log C_h}{h-1}\right).
 \tag{3}
$$
La segunda desigualdad se obtiene iterando $x\mapsto hx+\log C_h$ sobre $x=\log(1/\sigma)$.

### Una familia contradictoria si la transversal final tiene al menos dos puntos

Suponer $b=\mu m=\tau(\mathcal B)\ge2$. Partir U en L bloques de tamaño a lo sumo $\lfloor b/2\rfloor$, con $L\le4/\mu$. En efecto, $\lfloor b/2\rfloor\ge b/3$ y basta redondear el cociente hacia arriba.

Elegir sucesivamente $A_1,\ldots,A_L$ de $\mathcal B$. En el paso j pedir que $A_j$ evite el bloque j. Para cada $J\subseteq\{1,\ldots,j-1\}$ con $|J|\le h-1$ pedir también que $A_j$ no pertenezca a $\mathcal D(g_J)$, donde el producto es puntual y
$$
 g_J=f^{h-1-|J|}\prod_{i\in J}\mathbf1_{A_i}.
$$
La potencia cero se interpreta como la función constante uno. Hay a lo sumo $(1+L)^{h-1}\le(5/\mu)^{h-1}$ pruebas en este paso. La unión de todas las subfamilias excluidas tiene transversal de tamaño a lo sumo
$$
 (5/\mu)^{h-1}\, m\mu^h/C_h=b/8
$$
por subaditividad. Juntando esa transversal con el bloque j no se alcanza b. Por definición de b hay una fila que evita su unión. Sirve en todas las pruebas requeridas.

Para cualquier conjunto de índices $i_1<\cdots<i_s$ con $1\le s\le h$, comenzar por la media de $f^h$ y sustituir sucesivamente s factores f por las indicadoras elegidas en ese orden. Cada pérdida es a lo sumo $\delta$ por la prueba correspondiente al conjunto de índices previos. La media final de $f^{h-s}\prod_{\ell=1}^s\mathbf1_{A_{i_\ell}}$ es al menos
$$
 m^{-1}\sum_{v\in U} f(v)^h-s\delta\ge\alpha^h-h\delta=\alpha^h/2>0,
$$
por convexidad. Así toda selección de hasta h filas se intersecta. La familia entera tiene intersección vacía, pues cada punto pertenece a un bloque evitado. Esto contradice la hipótesis de Helly, incluso si se ha repetido alguna fila. Resulta $b=1$, por lo que $\mu=1/m$ y (3) da (2).

## Aplicación a las transversales locales

Fijar $A\in H$. Para cualquier real $s\ge0$, sea $\mathcal L$ la subfamilia de filas E con $|E\cap A|\le s$. Entonces
$$
 \tau(\mathcal L)\le hs+1. \tag{4}
$$
Si la subfamilia $\mathcal L$ no es vacía y su intersección es vacía, tomar a lo sumo h filas de $\mathcal L$ de intersección vacía y reunir en B sus trazas en A. Si las filas de $\mathcal L$ que evitan B tampoco tuvieran transversal de tamaño a lo sumo uno, tendrían también un testigo de a lo sumo h filas de intersección vacía. Considerar los dos testigos y A. Un punto de una transversal de dos puntos debe estar en A. Si está en B, deja intacto el segundo testigo. Si está en $A\setminus B$, deja intacto el primero. El otro punto no basta en ninguno de los dos casos. Esto contradice $P_{2h+1}$. Queda probada (4) porque $|B|\le hs$ y basta añadir a lo sumo un punto. Si $\tau(\mathcal L)\le1$ la estimación ya era cierta.

Poner $T=\tau(H)$, suponer $T\ge4$ y usar $s=T/(4h)$. El resto de las filas tiene transversal mínima de tamaño al menos $T/2$. Proyectarlas sobre A, es decir tomar la familia
$$
 \mathcal A=\{E\cap A:E\in H,\ |E\cap A|>s\}.
$$
Su transversal mínima es al menos $T/2$ porque toda transversal de las trazas corta las filas correspondientes. Conserva número de Helly a lo sumo h. Si unas trazas no se intersectan, añadir A a las filas que las originan y tomar un testigo de tamaño a lo sumo h. Aun retirando A del testigo, las trazas de las demás filas tienen intersección vacía.

Aplicar (2) con $m=|A|\le k$, $\alpha=T/(4hk)$ y $\sigma\ge T/(2k)$. Se tiene $m\ge T/2$. Si $T<\sqrt k$ ya vale (1). En otro caso, tomando el logaritmo en (2),
$$
 \log\log k-O(1)\le\log\log m
 \le O_h\big((k/T)^{2h}\big).
$$
En el último paso se usa $k/T\ge1/2$ y se absorbe el logaritmo de $\log(2k/T)+\log C_h/(h-1)$. Esto prueba (1).

Para familias de menos de $2h+1$ miembros bajo la convención de tamaño exacto basta la cota $2h$. El paso a familias infinitas de rango k y miembros no vacíos usa un testigo finito de la imposibilidad de una transversal de cada tamaño entero dado. Si no hay transversal de tamaño b, elegir una fila no cortada en cada nodo de un árbol de altura b y ramificar por los puntos de la fila. Las filas de todos los nodos, incluidos los de profundidad b, impiden una transversal de tamaño b.

