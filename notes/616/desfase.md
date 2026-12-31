# Cualquier desfase constante en el tamaño del núcleo

31 diciembre UTC. Con las hipótesis habituales de 616 sobre las uniones, sea $\tau>t$ y sea a un entero no negativo fijo.

**Teorema.** Para t suficientemente grande en función de a, si existe un conjunto M de $3t-a$ puntos tal que cada fila omite a lo sumo t puntos de M, entonces $3r\ge16t$.

En particular se recupera [capa](capa.md) para $a=0$ sin exigir un error $o(1/t)$ en la concentración de una etiqueta. El argumento nuevo trabaja con **todas** las etiquetas de frecuencia positiva en el límite, de una fila escogida. Para ensayar su eliminación se usa una tercera parte disjunta simultáneamente de dos partes independientes. Las referencias de los insumos están en [capa](capa.md), [partición](particion.md) y [frontera](frontera2.md).

## 1. Intersecciones de etiquetas

Suponer una sucesión de contraejemplos, finitos como en [medida §2](medida.md). Escribir
$$
 k=\lfloor(t-1)/3\rfloor,\quad d=t-3k,\quad r\le5t+k .
$$
La etiqueta de E es $L(E)=E\setminus M$, su defecto es $\delta(E)=t-|M\setminus E|$. Para cada t-parte T de M hay una fila plena cuyas omisiones en M son T exactamente. En una cuádrupla de intersección vacía con c omisiones comunes en M, exceso exterior e (número de incidencias en etiquetas menos talla de su unión), vale
$$
                 c+\sum\delta(E)+e\le k+2+3a.                   \tag{1}
$$
En efecto el exceso dentro de M es $5t-3a+c+\sum\delta(E)$.

Fijar una k-parte J de M. Para tres filas cuyas omisiones son J más tres pétalos disjuntos, sean b la suma de defectos, l la talla común de sus etiquetas, f el exceso exterior. Dentro de M la intersección triple mide $2k+b-a$. Si $l+b\le k+d+a$, una cuarta fila puede omitir toda esa intersección triple, incluidos los l puntos exteriores, y además $\min(k,k+d+a-l-b)$ puntos de J. Por (1)
$$
            2l\le f\le 2+3a-b+(l+b-d-a)_+ .
$$
De aquí $f\le4a+2$, pues en la rama del término positivo $l\le2+2a-d$. Por tanto una pareja con al menos $4a+3$ puntos externos comunes fuerza $l\ge k+d+a+1-b$ en toda terna de este tipo.

Ninguna pareja plena con pétalos disjuntos puede tener ese cruce de $4a+3$. Detallamos la adaptación de [capa §2](capa.md). Si existe una, todas las ternas plenas de pétalos disjuntos que la contienen tienen esa propiedad en cada par, para t grande. Se propaga a todas las parejas plenas para J porque fuera de J hay más de $3(t-k)$ posiciones, y tanto en ese espacio como fuera de un pétalo fijo se puede cambiar de pétalo por pasos de disjunción. En efecto entre dos pétalos que difieren en un punto se intercala otro disjunto de ambos. También se puede volver al mismo pétalo con otra elección de fila.

Tomar E,F de cruce mínimo entre las filas que omiten J. Se tiene
$$
     t+k-a+\delta(E)+\delta(F)\le|E\cap F|\le(2t+3k+1)/2
$$
por el cómputo dentro de M y [cadena §2](cadena.md), con $r\le5t+k$. Elegir una plena G de pétalo disjunto de los de E y F. Para E y G se puede añadir una plena de pétalo disjunto de ambos. Por propagación sus etiquetas y las de G tienen un cruce de al menos $4a+3$. Luego $|L(E)\cap L(G)|\ge k+d+a+1-\delta(E)$ y análogamente para F. La intersección de E,F,G mide a lo sumo $(2t+3k+1)/2-(t-k)<t$, pues el pétalo de G estaba en E y F. Añadir una cuarta fila que evite esa intersección. Contando primero G, el exceso exterior supera $k+2+3a$, pues es al menos
$$
           2(k+d+a+1)-(k+1)/2-a ,
$$
imposible por (1).

## 2. Filas bajo un número acotado de exclusiones

Fijar también un entero $h\ge0$ constante. Para cada parte W de M de talla $t-h$ asignar una fila $H_W$ que evite W, arbitrariamente. Afirmamos que cuando $|W\cap W'|=k$ se tiene
$$
                 |L(H_W)\cap L(H_{W'})|\le C_{a,h}             \tag{2}
$$
para una constante independiente de las elecciones.

En efecto, tomar $J=W\cap W'$ y una plena G sobre J con pétalo disjunto de todas las omisiones de ambas fuera de J. Dentro de M la triple intersección mide a lo sumo $2k+2h-a$ contando sólo W, W' y las omisiones de G. Si el cruce de etiquetas de las dos H excede
$$
            C_{a,h}=4a+2+4h ,
$$
su cruce triple con la etiqueta de G debe tener talla mayor que $k+d+a-2h$. En caso contrario, añadiendo una cuarta como en §1 se obtendría para la talla l del cruce triple exterior
$$
              2l\le f\le2+3a+(l+2h-d-a)_+
$$
y $f\le C_{a,h}$. Pero un cruce triple de esa magnitud deja a $H_W,G$ con más de $4a+2$ puntos exteriores comunes. Añadir a este par otra plena con pétalo disjunto de sus dos pétalos, posible por la talla disponible. Por §1 hay al menos $k+d+a+1-h$ puntos comunes de las tres etiquetas, imposible para las dos plenas.

Por [Frankl y Rödl, como en capa §4](capa.md), para cualquier elección de $C_{a,h}+1$ puntos exteriores, la proporción de W que los llevan todos en su etiqueta es exponencialmente pequeña. Se aplica a dos copias de la misma familia en $3t-a$ puntos, con tamaño $t-h$ e intersección prohibida k. Tanto k como las dos diferencias relevantes son de orden lineal.

## 3. Las listas de frecuencia positiva

Fijar una plena para cada T de talla t. Ordenar los puntos exteriores por frecuencia decreciente $p_i$ en las etiquetas de las plenas elegidas, añadiendo posiciones vacías. Por §2 con $h=0$, salvo para una fracción exponencialmente pequeña de T, aparecen a lo sumo $C_{a,0}$ índices con $p_i\ge t^{-24}$. En efecto $\sum p_i\le 4t$ y se aplica unión sobre un número polinómico de elecciones. Para cualquier otro h y elecciones de $H_W$ vale lo mismo con $C_{a,h}$ y sus propias frecuencias $q_i$. En particular
$$
       \sum_{p_i\ge t^{-24}}p_i=O_a(1),\qquad
       \sum_{q_i\ge t^{-24}}q_i=O_{a,h}(1).
$$

Para T y W uniformes condicionadas a ser disjuntas,
$$
   \lim_{N\to\infty}\limsup_{t\to\infty}
    \Pr(\text{ambas etiquetas llevan algún mismo índice }i>N)=0.       \tag{3}
$$
Por [partición (1)](particion.md) la probabilidad para cada índice es a lo sumo $C'_{a,h}p_i^\alpha q_i^{1/2}$ con $\alpha>3/4$. Para aplicar el lema, ampliar el conjunto a $3t$ y tomar dos partes disjuntas de talla t. Condicionar a que ambas caigan en M cuesta una constante, y reduce cada densidad inicial al imponer pertenencia a M. En la segunda parte borrar h puestos uniformes. Para el suceso sobre la parte restante se aplica el lema por promedios, por ejemplo integrando los superniveles de su probabilidad condicional y usando concavidad de la raíz.

Si $p_i<t^{-24}$ o $q_i<t^{-24}$, extraer de esa potencia un exponente $\alpha-1/2$ y usar Hölder en las potencias restantes de suma uno. El total es $O_{a,h}(t^{1-24(\alpha-1/2)})$. En los demás sumandos extraer ese exponente de $p_i=O_a(1/N)$ y usar Hölder con las dos sumas acotadas.

Se tiene la misma conclusión (3) para **dos partes de talla t** con intersección fijada $j=k+O(1)$. Para $p_i<t^{-24}$ usar que condicionar dos partes independientes a esa intersección cuesta $O(\sqrt t)$ por Stirling, de modo que basta sumar $O(\sqrt t)p_i^2$. Para las demás se usa $p_i^2+O(p_i/t)$ por [capa §5](capa.md). El cálculo sigue igual en $3t-a$ puntos, cambiando $2t$ a $2t-a$ en los denominadores y en el tamaño de la esfera. Los dos primeros grados siguen dando $O(1/t)$ y la traza cuadrática $O(\sqrt t)$ para esos j.

Pasar a una subsucesión en la que la ley de presencia en toda lista inicial fija de índices para T tenga límite. Las leyes se extienden a una ley sobre partes de los naturales por consistencia. La parte aleatoria tiene casi seguramente talla a lo sumo $C_{a,0}$ por §2 aplicado a cada lista inicial. Sea h el máximo de las tallas de probabilidad positiva. Entonces
$$
                            h\ge a+1.                           \tag{4}
$$
En efecto para dos partes disjuntas de talla t el cruce de etiquetas tiene al menos $a+1$ puntos, pues el cruce de filas es transversal y sólo contiene $t-a$ puntos de M. Aplicar (3) tomando plenas en ambos lugares.

## 4. El vecino común

Fijar un conjunto I de h índices de probabilidad positiva para la ley límite, posible por ser numerable su soporte. Para t grande esos índices designan puntos exteriores reales. Sea $\mathcal A$ la colección de T cuyas plenas llevan todos esos puntos. Tiene densidad con límite positivo. Para cada W de talla $t-h$ elegir $H_W$ que evite W y los h puntos de I, posible por la transversal.

Para W uniforme se tiene, salvo probabilidad $o(1)$,
$$
                         \delta(H_W)\ge 2(a+1)-h.              \tag{5}
$$
Supóngase que falla con probabilidad acotada inferiormente en una subsucesión. Tomar W y T **independientes** y uniformes, e imponer ese fallo y $T\in\mathcal A$. Hay probabilidad al menos constante de que ambas cosas sucedan y además $|W\cap T|>t/4$, pues esta última condición tiene probabilidad $1-o(1)$ por concentración hipergeométrica.

Cuando $|W\cap T|>t/4$, añadir una t-parte V uniforme disjunta de ambas. Quedan más de $t+t/5$ posiciones elegibles, así V evita también las a lo sumo h omisiones adicionales de $H_W$ con probabilidad al menos una constante positiva. Bajo el **solo** condicionamiento $|W\cap T|>t/4$ las parejas T,V y W,V son uniformes disjuntas por simetría. Se puede aplicar (3) antes de pedir el fallo, la pertenencia a $\mathcal A$ y esta última exclusión.

Por tanto se puede exigir simultáneamente todo lo anterior y que los dos cruces de etiquetas con V estén en los primeros N índices, con N fijo suficientemente grande que incluya I. Para ese N, salvo probabilidad $o(1)$, cada una de las plenas de T y V lleva a lo sumo h índices en esa lista inicial. En T son justamente I. La etiqueta de V debe incluir en I al menos $a+1$ puntos por el cruce con la plena de T. Debe llevar además al menos $a+1-\delta(H_W)$ puntos **fuera** de I por su cruce con $H_W$, ya que sus omisiones dentro de M son disjuntas y por tanto el cruce en M mide $t-a+\delta(H_W)$. Esto exige más de h índices de la lista en V, imposible. Queda demostrado (5).

## 5. Una cuádrupla

Poner
$$
 v=\max(0,\lceil(h-a-d)/3\rceil),\qquad j=k-v .
$$
Tomar tres t-partes aleatorias por permutación uniforme de un ejemplo con intersecciones dos a dos iguales a un mismo conjunto J de talla j. Los tres pétalos disjuntos de talla $t-j$ ocupan al menos $2t-a+h$ posiciones pues $3(t-j)=2t+d+3v$. Se puede añadir W de talla $t-h$ que contenga J y todo lo que quede fuera de los pétalos, escogiendo simétricamente entre las opciones. Cada marginal es uniforme.

Las tres partes de talla t están simultáneamente en $\mathcal A$ con probabilidad acotada inferiormente por una constante positiva. Para verlo usar [capa §4](capa.md) con j en vez de k y dimensión fija suficientemente grande.
En esa construcción el número de posiciones comunes tiende linealmente a infinito para la dimensión fijada y el resto de la división está acotado. Por tanto hay espacio también en $3t-a$. Para una permutación uniforme la fracción esperada de puntos con parte en $\mathcal A$ supera en una constante positiva la fracción máxima sin rectas, por Ellenberg–Gijswijt, luego con probabilidad al menos constante hay alguna recta de tales puntos. Al elegir una recta uniforme se pierde a lo sumo un factor fijo y se obtiene la distribución de las tres partes requerida.

Por (3) para intersección j se puede exigir además que las dos primeras plenas sólo compartan fuera de M los puntos de I, con la misma elección de N grande y el máximo h en la ley límite, como en §4. También podemos pedir (5) sin perder todas las posibilidades. Entonces las tres plenas y $H_W$ tienen intersección vacía, pues sus omisiones cubren M y la última evita I. Pero la contribución exterior de las tres primeras es al menos $2h$, y por (1) y (5)
$$
     k+2+3a\ge j+2h+2a+2-h,
$$
o sea $h-a\le v$, contra $h-a\ge1$ y $d\ge1$. Esto prueba el teorema.

El argumento no permite defectos negativos en las filas, ni se ha obtenido uniformidad para a creciente.
