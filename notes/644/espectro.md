# El tamaño de los testigos minimales no puede saltar de una constante a una potencia

29 de diciembre de 2026 UTC. Resultado necesario para cualquier ejemplo de transversal lineal en [Erdős 644](https://erdosproblemaday.com/problem/644). Un **testigo** es una subfamilia de intersección vacía que es minimal por inclusión con dicha propiedad. Por tanto su transversal mínima tiene tamaño dos. Se necesita más de un punto, y al quitar una fila basta un punto para las demás y uno para la fila apartada.

**Consecuencia.** Fijar $0<\epsilon\le1$. Supongamos que H tiene filas no vacías de tamaño a lo sumo k, propiedad $P_7$ y $\tau(H)\ge\epsilon k$. Aquí $P_7$ pide que cualesquiera siete miembros distintos se puedan cortar con dos puntos. Entonces, para cada entero fijo $h\ge2$ y todo k suficientemente grande, hay al menos $\lfloor\epsilon k/4\rfloor$ testigos, disjuntos como colecciones de filas, con las dos propiedades siguientes.

* Sus tamaños son mayores que h y están acotados por una constante que sólo depende de $\epsilon,h$.
* Dentro de cada testigo, cualesquiera a lo sumo h filas tienen en común al menos $c_{\epsilon,h}k$ puntos para cierta constante positiva.

Los testigos de distintos grupos no tienen que usar puntos disjuntos. Hay también una versión con h creciente. Fijar
$$
 0<c<1/\log(10/\epsilon),\qquad 2\le h\le c\log\log k.
$$
Uniformemente en esos h se obtienen tantos testigos como antes, de tamaño entre $h+1$ y $k^{o(1)}$, con intersecciones de hasta h miembros de tamaño al menos $k^{1-o(1)}$.

En particular, para familias con la propiedad de siete y con testigos de tamaño o bien a lo sumo $h(k)=o(\log\log k)$ o bien al menos $k^\delta$ para un $\delta>0$ fijo, se tiene $\tau(H)=o(k)$, aun permitiendo número de Helly lineal. Esto refuerza el [caso de número de Helly acotado](contraccion.md). No se excluyen familias con testigos de tamaños intermedios.

## Cálculo para un solo testigo

Suponer primero H finita con $\tau(H)\ge\epsilon k/2>6$. Escribir
$$
 \alpha=\epsilon/10,\qquad s=h+1,\quad N=\left\lceil32s\alpha^{1-s}\right\rceil,\qquad
 R=2+2\log(1/\alpha)+2Ns\log(6Ns^2).
$$
Si $ke^{-R}\ge2$, probaremos que existe un testigo de tamaño mayor que h y a lo sumo $(2s+6)e^R$, con intersecciones de entre una y h filas de tamaño al menos
$$
       k\min\{e^{-R}/2,\ \alpha^s/4\}.                                    \tag{1}
$$

Como en la [extracción por árbol](extraccion.md#1-mantener-el-coste-de-cubrir-las-filas-originales), tomar una fila B de tamaño m y una subfamilia $\mathcal B$ de transversal mínima $b\ge\alpha k$ sobre los puntos originales, con todas las trazas en B de tamaño al menos $\alpha k$. Esto sólo usa $P_7$. Poner $\theta=\alpha k/m$. Considerar la misma minimización de entropía sobre B, con densidad $\theta$ y momento de orden s. Se usan las filas normalizadas $z_A=(\theta m/|A\cap B|)\mathbf1_{A\cap B}$, el minimizador f de $\mathbb E[f\log(f/\theta)]$ en su envolvente convexa y $F=\mathbb E f^s\ge\theta^s$. Aquí y en lo sucesivo las medias se toman sobre B.

Definir $x=1+\log(k/b)\ge1$. Mientras exista $0\le g\le1$ con $\mathbb E fg\ge F/4$ para la que
$$
 \mathcal D(g)=\{A\in\mathcal B:\mathbb E z_Ag<(1-1/s)\mathbb E fg\}
 \quad\text{cumpla}\quad \tau(\mathcal D(g))>\frac{b}{4(3sx)^{s-1}},
$$
restringir a ella y recalcular. Como en la [contracción, apartados 1 y 3](contraccion.md), hay a lo sumo N pasos y el valor final de x es a lo sumo R. En detalle, al inicio $x\le1+\log(1/\alpha)$ y en un paso crece en a lo sumo $s\log(6sx)$. Si y es el valor final,
$$
 y\le1+\log(1/\alpha)+Ns\log(6sy)
 \le1+\log(1/\alpha)+Ns\log(6Ns^2)+y/2.
$$
La [pérdida de potencial](entropia.md#21-incremento-tras-una-restricción) no depende de Helly. Tenemos por tanto $b\ge ke^{-R}\ge2$ al detenernos.

## La alternativa durante la selección

Fijar $L=\lceil s\log(2k/b)\rceil$. Vamos a elegir $L+1$ filas o a terminar antes con un testigo. Con i filas ya elegidas, $0\le i\le L$, prohibir las familias $\mathcal D(g_J)$ correspondientes a
$$
 g_J=f^{s-1-|J|}\prod_{j\in J}z_{A_j},\quad J\subseteq\{1,\ldots,i\},\quad
 |J|\le s-1,\quad \mathbb E fg_J\ge F/4.
$$
La potencia cero vale uno. Por el mismo conteo de la [selección adaptativa](contraccion.md#2-el-paso-de-selección), como $L+1\le3sx$, todas las prohibiciones juntas se cortan con a lo sumo $b/4$ puntos. En consecuencia la familia de filas permitidas en este paso tiene transversal mínima al menos $3b/4$.

**Primera alternativa.** En algún paso las permitidas tienen intersección no vacía de hasta s en s. Cada intersección de hasta h de ellas corta a todas las permitidas, pues $s=h+1$. Luego tiene al menos $3b/4$ puntos. Tomar una fila A permitida, partirla en a lo sumo $\lceil3k/b\rceil$ bloques de tamaño a lo sumo $\lfloor b/2\rfloor$ y por cada bloque tomar una permitida que lo evite. Se puede porque $\lfloor b/2\rfloor\ge b/3$ y la transversal mínima es mayor que $b/2$. Entre A y las elegidas hay intersección vacía. Al minimizar se obtiene un testigo de tamaño mayor que s y a lo sumo $1+\lceil3k/b\rceil\le5 e^R$ con (1).

**Segunda alternativa.** Si no se dio la primera, en cada una de las primeras L elecciones hay a lo sumo s permitidas de intersección vacía. Tomar una que elimine al menos la fracción $1/s$ de los puntos de B aún comunes a todas las filas anteriores. Tras L elecciones quedan a lo sumo $k(1-1/s)^L\le b/2$ puntos. Una permitida adicional evita todos esos puntos. Así B y las $L+1$ filas tienen intersección vacía. Para todo conjunto de índices J de entre uno y s de las filas elegidas, las pruebas aplicadas dan por inducción
$$
 \mathbb E\left[f^{s-|J|}\prod_{j\in J}z_{A_j}\right]
 \ge(1-1/s)^{|J|}F\ge F/4.
$$
Al quitar el índice mayor se alcanza el umbral de la prueba correspondiente, igual que en la [extracción por árbol](extraccion.md#2-un-árbol-de-elecciones-por-bloques). Por ello toda intersección de hasta s filas elegidas tiene en B al menos $m\theta^s/4\ge k\alpha^s/4$ puntos. Esto sigue siendo cierto para subfamilias de hasta s miembros al añadir B, incluso para B solo. Minimizar da un testigo mayor que s y de tamaño a lo sumo $L+2\le sR+3\le(2s+6)e^R$, con (1).

## Repetición y uniformidad en h

Partir de una familia con $\tau(H)\ge\epsilon k$. Se puede reemplazar por una subfamilia finita de esa misma cota inferior por el [argumento de árbol finito](entropia.md#3-conclusión). Tras retirar j testigos disjuntos como familias, queda transversal mínima al menos $\epsilon k-2j$ por subaditividad. Repetir hasta tener $\lfloor\epsilon k/4\rfloor$ testigos, usando siempre el mismo R.

Para $h\le c\log\log k$, con la cota sobre c del enunciado, se tiene
$$
 R=O_\epsilon((h+1)^3(10/\epsilon)^h)=o(\log k).
$$
En efecto $c\log(10/\epsilon)<1$. Se cumple la condición $ke^{-R}\ge2$, el número de filas por testigo es $k^{o(1)}$ y el coeficiente de k en (1) es $k^{-o(1)}$. El caso de la laguna de tamaños se obtiene por contradicción aplicando la conclusión a $\max(2,\lceil h(k)\rceil)$ en cualquier subsucesión con transversal proporcional a k.


## Mejora de constantes

La [revisión 31](../review-644-31.md#mejora-opcional-de-la-extracción-a-cuatro) muestra que en la primera extracción basta la constante cuatro. En efecto, para transversal T pedir $T/4$ tanto a los tamaños de las trazas como al coste de las filas grandes. Si las pequeñas contienen un testigo de hasta tres filas, la unión D de sus trazas tiene tamaño menor que $3T/4$. Tomar entonces **todas** las filas originales que evitan D. Tienen transversal mayor que $T/4$ y de nuevo un segundo testigo de hasta tres entre ellas violaría la condición de siete. Si no se tenía primer testigo, basta el grupo de trazas pequeñas como antes. En consecuencia, se puede cambiar $10/\epsilon$ por $8/\epsilon$ y $\epsilon/10$ por $\epsilon/8$ en el argumento.
