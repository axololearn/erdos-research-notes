# El juego de cliques exige respuestas adaptativas durante un número lineal de turnos

29 de diciembre de 2026 UTC. Borrador matemático de IA para la parte (i) del [778](https://erdosproblemaday.com/problem/778). Sin revisión humana ni formalización.

## Enunciado y modelo

Existe una constante absoluta $c>0$ con la propiedad siguiente, por ejemplo $c=10^{-13}$. Para $n$ suficientemente grande, en cualquier posición de $K_n$ con a lo sumo $cn$ aristas ya coloreadas y turno de Alice, Bob no puede garantizar un empate mediante un emparejamiento fijo del resto de las aristas.

En este modelo Bob toma siempre la compañera de la arista que acaba de tomar Alice. Si queda una arista sin pareja, Alice la deja para el final. En particular se admite una apertura enteramente adaptativa durante $\lfloor cn/2\rfloor$ rondas, con elección de parejas dependiente de todo el historial. La afirmación es sobre cada posible continuación prescrita. No hace falta anunciar a Alice las parejas para descartar que esa continuación sea ganadora, pues contra cada estrategia fija basta exhibir una partida adversa.

La escala lineal importa. Si de entrada todas las aristas de un emparejamiento perfecto de vértices fueran azules en orden par, permutar los extremos de cada una daría una involución sin aristas fijas en el resto. Tomando imágenes de aristas, Bob copiaría en azul cada clique roja. Esta posición ilustrativa no tiene por qué ser legal tras igual número de jugadas de cada color.

## 1. La selección de los vértices

Escribimos $\pi$ para la involución de las aristas emparejadas. Agregamos a las precoloreadas, en rojo, la arista sin pareja si la hay. Hay entonces a lo sumo $t=cn+1$ aristas precoloreadas y sus extremos forman un conjunto $W$ de tamaño a lo sumo $2t$. Fijamos

$$s=\lfloor\sqrt n/100\rfloor,\qquad \eta=10^{-6}.$$

Para cada $u\in W$ sea $G_u$ el grafo cuyas aristas tienen por imagen una arista incidente con $u$. Tiene a lo sumo $n-1$ aristas. De $V\setminus W$ retiramos todo vértice de grado superior a $\eta n$ en alguno de estos grafos, quedándonos con $P$ de tamaño mayor que $0.99n$. Se retiran a lo sumo $2|W|/\eta$ por grados. Dentro de $P$ están emparejadas todas las aristas, aunque sus imágenes no tienen por qué seguir dentro.

Para $x,y$ distintos de $P$ llamamos $h(x,y)$ al número de $z\in P\setminus\{x,y\}$ con $\pi(xz)=yz$. Esta función simétrica satisface

$$\sum_{y\ne x}h(x,y)\le n-1,$$

pues para cada $z$ hay como mucho una pareja asignada a $xz$. Diremos que un triángulo es admisible si sus tres $h$ son a lo sumo $n/100$ y entre sus aristas no hay dos emparejadas.

**Lema de extensión.** Para cada terna admisible $T$ hay dos conjuntos $S_1,S_2$ de $s$ vértices de $P$ con intersección exactamente $T$. Cada $S=S_i$ cumple las dos condiciones

1. Entre las aristas de $S$ no hay dos emparejadas.
2. Para todo $u\in W$, el grafo $G_u[S]$ tiene a lo sumo $s/10$ aristas.

**Demostración.** Se permite evitar, aparte de $T$, cualquier lista fija de a lo sumo $s$ vértices. Con ello basta hacer la elección dos veces.

Partiendo de $A=T$, cuando $a=|A|<s$ añadimos al azar uniforme un nuevo vértice permitido $w$. Exigimos que se mantenga la condición 1 y que $\sum_{x\in A}h(x,w)\le 10a$. Esta última restricción descarta a lo sumo $n/10$ candidatos. Por construcción

$$\sum_{\{x,y\}\subset A}h(x,y)\le 3n/100+5s^2.$$

Esto acota los descartes por dos aristas nuevas emparejadas. Los conflictos entre una arista vieja y una nueva descartan a lo sumo $\binom a2$ candidatos, pues la nueva debe tener exactamente un extremo fuera de $A$. Contando también la lista prohibida y los vértices ya elegidos quedan siempre al menos $n/2$ candidatos.

En particular, para $k$ vértices dados fuera de $T$ la probabilidad de incluirlos todos es a lo sumo $(2s/n)^k$, sumando sobre las posibles posiciones de sus selecciones. Comprobamos la condición 2 simultáneamente. Los límites siguientes se entienden para $n\to\infty$ y se aplican a cada $G=G_u[P]$.

* Hay a lo sumo $2\sqrt s$ vértices de grado mayor que $n/\sqrt s$ en $G$. La probabilidad de incluir ocho de ellos fuera de $T$ es a lo sumo $(4s^{3/2}/n)^8=O(s^{-4})$. Con probabilidad tendente a uno, en ninguno de los grafos se incluyen más de diez de estos vértices contando los de $T$, por la cota de unión sobre $|W|\le n$.
* Para cada vértice de $G$ el número de vecinos elegidos fuera de $T$ llega a $k$ con probabilidad a lo sumo $\binom{\deg_G(v)}k(2s/n)^k\le (2\mathrm e s\deg_G(v)/(nk))^k$. Para grado a lo sumo $\eta n$ tomamos $k=\lfloor s/400\rfloor-3$. Para grado a lo sumo $n/\sqrt s$ tomamos $k=\lfloor s^{3/4}\rfloor-3$. Ambos límites son $o(n^{-2})$. Así, salvo probabilidad $o(1)$ en total, se tienen simultáneamente cotas $s/400$ y $s^{3/4}$ en los respectivos grados inducidos, contando la terna.
* Los diez vértices de grado inicial alto cubren a lo sumo $s/40$ aristas inducidas. Si se excediera $s/10$ en total, el resto, aun borrando los vértices de $T$, tendría al menos $s/20$ aristas para $s$ grande y grado máximo $s^{3/4}$. Por elección voraz contendría un emparejamiento de $k=\lfloor s^{1/4}/40\rfloor$ aristas con todos sus extremos fuera de $T$. Cada grafo tiene a lo sumo $n^k/k!$ candidatos, con probabilidad total a lo sumo $(4s^2/n)^k/k!\le 1/k!$ de que ocurra alguno. La suma sobre todos los grafos es $o(1)$.

Así existe una elección que cumple ambas condiciones. Esto prueba el lema.

## 2. Forzar una clique roja y limitar las azules

Para cualquiera de los conjuntos $S$ del lema, Alice puede elegir en rojo las $M=\binom{s}{2}$ aristas de $S$ y obligar a que el conjunto $F=\pi(E(S))$ sea azul. Las parejas libres se orientan de manera independiente y uniforme, con una arista roja y una azul. Toda orientación se realiza jugando las aristas rojas una por una.

Si $F$ no es el conjunto de aristas de una clique de tamaño $s$, Alice tiene una continuación ganadora. En efecto, para cada conjunto $U$ de $s$ vértices escribimos $d(U)=M-|F\cap E(U)|$, que bajo este supuesto siempre es positivo. Si $j=|U\cap W|$, entre las aristas de $U$ incidentes con esos $j$ vértices hay a lo sumo $js/10$ de $F$, por la condición 2. Luego

$$d(U)\ge j(s-(j+1)/2)-js/10\ge js/3.$$

Las aristas azules previas en $U$ son a lo sumo $\min(j^2/2,t)\le j\sqrt{t/2}\le js/100$. Así la probabilidad de que $U$ sea azul es a lo sumo $2^{-0.9d(U)}$, ya que dos aristas emparejadas dentro de $U$ o una arista roja previa la harían cero, y de otro modo cada arista pendiente necesita una elección independiente. En particular esta probabilidad es a lo sumo $1/2$ por integridad del número de elecciones pendientes.

Sea $U_0$ un minimizador de $d$. Si $b=|U\setminus U_0|>0$, usando $|F|=M$ obtenemos

$$2d(U)\ge d(U)+d(U_0)\ge M-\binom{s-b}{2}\ge b(s-1)/2.$$

La suma de probabilidades sobre todos los demás $U$ es a lo sumo $\sum_{b=1}^s n^{2b}2^{-0.9b(s-1)/4}=o(1)$. Sumando el $1/2$ de $U_0$ queda probabilidad positiva de que ninguna clique azul alcance $s$.

Por consiguiente, si Bob ganase con el emparejamiento, la imagen de cada $S_i$ del lema sería exactamente una clique de $s$ vértices. Sus dos conjuntos de aristas imagen se intersecan en las tres aristas imagen de $T$, pues $\pi$ es inyectiva. La intersección de dos cliques que comparten exactamente tres aristas es un triángulo. Por tanto **la imagen de todo triángulo admisible es un triángulo**.

## 3. La arista que debería ser su propia pareja

Para $x\in P$ consideremos la familia $\mathcal A_x$ de las $|P|-1$ aristas imagen de las $xy$ con $y\in P\setminus\{x\}$. En ella hay a lo sumo $300n$ pares disjuntos. En efecto, sólo pueden proceder de ternas $xyz$ no admisibles. A lo sumo 100 vecinos por vértice infringen la cota en $h$, así que a lo sumo $100n+50n$ ternas por $x$ se pierden por alguna de las tres cotas. Además $xy$ sólo puede estar emparejada con una arista, dando menos de $2n$ ternas por $x$ con un conflicto de parejas al contar las aristas incidentes con $x$.

Por promedio hay una arista $ab\in\mathcal A_x$ disjunta de a lo sumo 1000 miembros. Entre las demás que tocan a $a$ o a $b$, sin contar $ab$, el grupo mayor tiene al menos $0.4n$ aristas. Cada miembro del menor es disjunto de todos salvo a lo sumo uno del mayor. El menor tiene por tanto a lo sumo 1000 miembros. Resulta que existe un vértice $\sigma(x)$ incidente con todas salvo a lo sumo 2000 aristas de $\mathcal A_x$. La función $\sigma:P\to V$ es inyectiva, pues dos familias distintas se intersecan en una sola arista y una estrella tiene a lo sumo $n-1$ aristas.

Marcamos el par ordenado $(x,y)$ si $\pi(xy)$ no toca a $\sigma(x)$. Cada $x$ emite a lo sumo 2000 marcas. Descartamos de $P$ los vértices que reciben más de $10^{-4}n$ marcas, a lo sumo $2\cdot10^7$ vértices. Llamamos $Q$ al conjunto restante. Para cada $x\in Q$, salvo a lo sumo $0.001n$ excepciones $y\in P\setminus\{x\}$, se cumple

$$\pi(xy)=\sigma(x)\sigma(y). \tag{1}$$

En efecto, basta que no esté marcado ninguno de los dos sentidos. Para $x\in Q$ tal que $\sigma(x)\in Q$, elegimos dos $y$ distintos con $y,\sigma(y)\in Q$ y (1) válida tanto para $xy$ como para $\sigma(x)\sigma(y)$. Hay más de $0.9n$ opciones por inyectividad y las cotas de descarte. Aplicando $\pi^2=1$ y tomando la intersección de las dos aristas se concluye $\sigma^2(x)=x$. En $Q$ hay a lo sumo $0.001n+1$ puntos fijos, pues para dos puntos fijos distintos (1) sería imposible.

Tomemos ahora $x,y\in Q$ con $x\ne y$, $\sigma(x)=y$, $\sigma(y)=x$, lo cual es posible por esas mismas cotas. Para un $z\in P\setminus\{x,y\}$ con (1) válida para $xz,yz$ tenemos

$$\pi(xz)=y\sigma(z),\qquad \pi(yz)=x\sigma(z).$$

Luego $h(x,y)\le 0.002n+0.001n+1+|P\setminus Q|<n/100$, pues sólo los puntos fijos o las excepciones contribuyen. Elegimos $z\in Q$ no fijo con ambas igualdades y con $h(x,z),h(y,z)\le n/100$. Se excluyen a lo sumo 200 vértices más por estas últimas condiciones. La terna es admisible, pues $\sigma(z)\notin\{x,y,z\}$ por inyectividad y las dos imágenes mostradas no son aristas de la terna. Para completar su triángulo imagen sólo queda $xy$. Así $\pi(xy)=xy$, contradicción.

Esto demuestra la afirmación. No se ha descartado que Bob combine respuestas en parejas con otras decisiones a lo largo del juego, ni que fije un emparejamiento tras una apertura suficientemente larga.
