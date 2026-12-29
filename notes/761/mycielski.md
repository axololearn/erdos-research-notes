# Una cota lineal para Mycielski generalizado iterado

29 de diciembre de 2026 UTC. [Frontera y antecedentes](frontera.md). Partimos de la observación de [Davis y Codex, Iterated generalized Mycielski graphs](https://itsdavis.com/solved-conjectures/docs/erdos-neumann-lara-research/). Se pueden usar las capas cero y uno de cada paso para duplicar vértices. Ellos lo hacen con conjuntos independientes para producir expansiones completas y obtienen $\Omega(t/\ln t)$ desde una arista. Aquí se utilizan todas las duplicaciones, reteniendo la regla de adyacencia que queda entre las copias y aprovechando las parejas frecuentes de [estrellas §2](estrellas.md).

Un paso de altura $h\ge1$ crea capas $0,\ldots,h$ de copias de los vértices anteriores. Cada arista antigua se conserva en la capa cero y une copias correspondientes en ambos sentidos entre capas consecutivas. Se agrega un ápice adyacente a la última capa. Partiendo de una arista, llamar $G_t$ al resultado de t pasos de alturas positivas arbitrarias. Su cromaticidad es $t+2$ por el teorema de Stiebitz. La cantidad $\delta_4$ maximiza sobre las orientaciones el mínimo de colores para evitar ciclos dirigidos monocromáticos de cuatro, aunque tengan cuerdas. Se cumple uniformemente
$$
 \delta_4(G_t)\ge t/2-O\left((\ln t/\ln\ln t)^3\right).             \tag{1}
$$
Por tanto también el máximo número dicromático tiene orden lineal. Esta cota deja abierto el coeficiente óptimo.

## 1. Copias de cada vértice y plantilla de orientación

Tras r pasos desde un grafo F aparecen vértices $(v,A)$ para cada $v\in F$ y $A\subseteq [r]$, escogiendo la capa uno en los pasos de A y cero en los demás. Por inducción $(v,A)$ es vecino de $(w,B)$ precisamente cuando $vw$ era arista y $A\cap B=\varnothing$. Así se pueden tomar sólo etiquetas A de cardinal k.

Para $3\le k\le r$ poner $\ell=\lceil200k\ln r\rceil$. Usamos una única plantilla de dos lados con las k-partes de $[r]$ en ambos y aristas por disjunción. Para r grande hay una orientación tal que para dos familias de etiquetas en lados opuestos, si una tiene al menos $\ell$ miembros y la otra $d\ge\ell$, y cada miembro de la primera es disjunto de al menos $3d/4$ de la segunda, se tiene un ciclo dirigido de cuatro entre ellas. La propiedad vale leyendo los lados en cualquier orden.

En efecto, basta tomar $\ell$ miembros de la primera. Para una orientación independiente agruparlos en $\lfloor\ell/2\rfloor$ pares. Cada par tiene al menos $d/2$ vecinos comunes en la segunda. Para evitar el ciclo, en los vecinos comunes falta uno de los sentidos del camino dirigido entre los dos miembros. La probabilidad es a lo sumo $2(3/4)^{d/2}\le\exp(-d/8)$ para d grande. Los pares involucran aristas distintas, así que la probabilidad para las familias fijadas es a lo sumo $\exp(-\ell d/24)$. Sumar para los dos órdenes de lados y las a lo sumo $r^{2kd}$ elecciones por d da menos de uno.

Reutilizamos esta plantilla para cada arista de F, con una asignación arbitraria de sus extremos a los dos lados. Se orientan libremente las demás aristas del grafo final. La plantilla no exige ninguna cota sobre el tamaño de F ni sobre las alturas.

## 2. Elección de un color para un vértice

Tomar un entero $1\le q<r$ con
$$
 r-q\ge 10^6(k^3+\ell),\qquad \binom{r-q}k>2q\ell.                \tag{2}
$$
Colorear las copias con q colores sin ciclo dirigido monocromático de cuatro. Para un vértice v de F cada color da una familia de k-partes de $[r]$. Llamarlo débil si hay un símbolo que falta en menos de $\ell$ miembros de la familia. Esto incluye una familia vacía. Para cada débil borrar del alfabeto un tal símbolo, permitiendo coincidencias. Si hay b débiles quedan u símbolos con $u\ge r-b\ge r-q$. Las k-partes de esos u símbolos incluyen menos de $q\ell$ etiquetas de colores débiles si $b>0$, y ninguna si $b=0$. Por (2) quedan más de $\binom uk/2$ etiquetas de colores no débiles. Como $q-b\le u$, algún color no débil da una familia X de todas sus etiquetas, con subfamilia V sobre esos u símbolos tal que
$$
      |V|>\frac1{2u}\binom uk>32k\binom u{k-2}.                    \tag{3}
$$
La última comparación usa $\binom uk/\binom u{k-2}\ge u^2/(4k^2)$ y (2). Retenemos ese color en v. Para cada símbolo de $[r]$ hay al menos $\ell$ miembros de X que lo evitan, aunque no necesariamente en V.

## 3. Incompatibilidad entre vecinos

Supongamos que dos vértices vecinos retienen el mismo color. Denotar sus datos por $(X,V,u)$ y $(X',V',u')$. Los alfabetos de los dos lados pueden diferir y una misma etiqueta puede figurar en ambos. La propiedad de la plantilla de §1 se aplica a subfamilias opuestas sin exigir que sus etiquetas sean distintas entre lados.

Poner $D_j=\binom u{k-j}$ para $j=2,3$, y $J=16kD_3+4\ell$. Usar las mismas definiciones con primas en el otro lado. Una estrella en V con centro x tiene tamaño a lo sumo $4kD_2$. Si no, los $\ell$ miembros de $X'$ que evitan x serían disjuntos de al menos tres cuartos de ella, pues cada uno encuentra a lo sumo $kD_2$ de sus miembros. Sería un ciclo prohibido. La estrella tiene tamaño suficiente para aplicar §1 ya que $D_2\ge u$.

Llamar frecuente a un par contenido en más de J miembros de V. Para cualquier subfamilia R de V sin pares de grado mayor que J se tiene
$$
                         |R|\le 16 k^2 J\le kD_2.                  \tag{4}
$$
En efecto cada estrella de R tiene tamaño a lo sumo $4kJ$, usando las mismas $\ell$ excepciones en $X'$ y el límite J por par. Si se supera $16 k^2 J$, entonces cada miembro de $X'$ encuentra a lo sumo $4k^2 J<|R|/4$ de R, otra contradicción por §1. Para la segunda comparación usar $D_3\le2kD_2/u$. Así $16k^2J\le512k^4D_2/u+64k^2\ell$. Para $k=3$ usar $D_2=u$ y para $k\ge4$ usar $D_2\ge\binom u2$, con (2). El mismo argumento vale en el otro lado.

Por (3) y (4) existe al menos un par frecuente en $V'$. Fijarlo y llamarlo p. Todo par frecuente de V lo corta. Si alguno fuera disjunto de p, entre los más de J miembros que lo contienen se podrían elegir $\ell$ que eviten p, pues se descartan a lo sumo $2D_3$. Cada uno intersectaría a lo sumo $kD'_3$ miembros de $V'$ que contienen p. Éstos son más de $J'$, de nuevo una contradicción por §1. Esto funciona aun para símbolos fuera del alfabeto opuesto, que provocan cero intersecciones.

Quitar de V las dos estrellas de los símbolos de p cuesta a lo sumo $8kD_2$. En lo que queda no hay par de grado superior a J. Por (4), $|V|\le9kD_2$, contra (3). Los colores retenidos dan así una coloración propia de F. Hemos probado que, si $\chi(F)>q$ y se cumplen (2), entonces tras los r pasos se tiene $\delta_4>q$.

## 4. Elección de parámetros

Tomar $k=\lceil\ln t/\ln\ln t\rceil$ y $r=\lceil t/2+10^7 k^3\rceil$, y poner $q=t-r+1$. Para t grande son admisibles y $\ell=o(k^3)$. Se cumple $r-q\ge10^7 k^3$ y
$$
 \ln\binom{r-q}k\ge k\ln((r-q)/k)\ge 2k\ln k=(2+o(1))\ln t
                  >\ln(2q\ell).
$$
El grafo F en el paso $t-r$ tiene cromaticidad $t-r+2=q+1$. Se obtiene $\delta_4(G_t)>q$ y por tanto (1).
