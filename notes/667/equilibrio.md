# Una condición necesaria para cada salto, simultánea en vértices y aristas

30 diciembre UTC. [Antecedentes](frontera2.md). Al intentar probar una igualdad en el 667 en seis vértices se obtiene el siguiente criterio para buscarla. Si un paso es estricto, todo grafo con independencia próxima a la óptima en la familia más permisiva ha de contener muchas configuraciones que impiden el paso a la familia estricta, incluso después de imponer cotas simultáneas sobre todas sus concentraciones. No se encontró una igualdad.

## 1. Lema finito

Sea G un grafo simple de orden n e independencia a. Fijar una lista $\mathcal C$ de configuraciones distintas, cada una un conjunto de h aristas de G, con $h\ge2$. Se toman sus vértices como los extremos de las aristas incluidas. Suponer que **todo subgrafo** de G que evita contener un miembro completo de la lista admite una coloración propia con k colores, $k\ge1$.

Poner $L=\log(2k)$ natural. Para cualquier real
$$
                    2\le t\le\frac{n}{16ak L}                           \tag{1}
$$
existe una sublista $\mathcal D$ con las propiedades siguientes.

* Tiene al menos $c_h n L t^h$ miembros, con $c_h=1/(2^{h+6}h)$.
* Cada vértice figura en a lo sumo $\lceil L t^h\rceil$ miembros.
* Cada conjunto de j aristas, $1\le j\le h$, figura en a lo sumo $\lfloor t^{h-j}\rfloor$ miembros.

De hecho vale para toda sublista maximal por inclusión sujeta a los dos topes.

## 2. Coloraciones de una muestra

Tomar una sublista maximal como en §1. Si tiene tamaño menor al afirmado, borrar los vértices que ya alcanzan su tope. Se borran menos de $2hc_h n$ por incidencias, por lo que quedan $N\ge n/2$ vértices. En su inducido retener cada arista independientemente con probabilidad $1/t$.

En cualquier coloración con k colores de los N vértices, cada clase de tamaño m tenía al menos $m(m/a-1)/2$ aristas antes de la retención, por Turán. Sumando sobre las clases y aplicando Cauchy se tienen al menos
$$
           \frac{N}{2}\left(\frac{N}{ak}-1\right)\ge 3NLt
$$
aristas monocromas por (1). Si la muestra evita todas las configuraciones, es k-coloreable. Por unión sobre las coloraciones la probabilidad de evitar es a lo sumo
$$
              k^N e^{-3NL}\le e^{-n L}.                                  \tag{2}
$$

Llamar saturados los conjuntos J de aristas entre los N vértices que ya aparecen $\lfloor t^{h-|J|}\rfloor$ veces en la sublista, con $1\le |J|\le h$. Toda configuración entre los N contiene un J saturado. Las ya elegidas se saturan a sí mismas y las otras no se pueden agregar por maximalidad, sin que ningún vértice suyo alcance el tope. Cada conjunto saturado de tamaño j pesa
$t^{-j}\le 2t^{-h}\lfloor t^{h-j}\rfloor$. Por doble conteo,
$$
           \sum_{J\text{ saturado}}t^{-|J|}
                  \le 2^{h+1}t^{-h}|\mathcal D|.
$$

Los eventos de no retener por completo cada J son decrecientes. La probabilidad de evitarlos todos en el sentido de que falte al menos una arista de cada J es, por la desigualdad de Harris, al menos
$$
         \prod_{J\text{ saturado}}(1-t^{-|J|})
               \ge \exp(-2^{h+2}t^{-h}|\mathcal D|)>e^{-nL},
$$
usando $1-x\ge e^{-2x}$ para $0\le x\le1/2$. Para recordar la desigualdad de Harris, dos indicadores decrecientes tienen covarianza no negativa por inducción en las coordenadas. Basta condicionar al último bit, aplicar inducción en cada valor y observar que ambas medias condicionales decrecen en ese bit. Luego se agrupan los eventos uno tras otro. Como faltar en cada J excluye todas las configuraciones, se contradice (2).

## 3. Criterio en términos de exponentes

Fijar dos clases $\mathcal A\subseteq\mathcal B$ hereditarias y cerradas bajo supresión de aristas. Se supone que hay miembros de todo tamaño y que, para grafos grandes de $\mathcal B$, la condición de estar en $\mathcal A$ equivale a excluir una familia fija de grafos de h aristas sin vértices aislados. Denotar por $u\ge v$ los exponentes de las independencias mínimas respectivas, siempre límites inferiores. Para
$$
                        0<\delta<u-v
$$
todo grafo G de $\mathcal B$ de orden n suficientemente grande con $a=\alpha(G)\le n^{u-\delta-\epsilon}$, donde $0<\epsilon<u-v-\delta$ es fija, contiene una familia como en §1 con $t=n^\delta$, $L\asymp_\epsilon\log n$. Se toman todas las copias de la familia prohibida como lista inicial, contando una sola vez cada conjunto de aristas.

En efecto, cualquier subgrafo de G que evita las copias admite, para n grande, $k=\lceil n^{1-u+\epsilon/2}\rceil$ colores. Cada inducido suficientemente grande de m vértices en ese subgrafo pertenece a $\mathcal A$, luego tiene un independiente de al menos $m^{u-\epsilon/4}$. Borrar tales conjuntos como clases sucesivas consume $O_\epsilon(n^{1-u+\epsilon/4})$ colores sumando por intervalos diádicos para m, lo cual permite también terminar con los vértices restantes uno por uno. Con este k se cumple (1).

En particular **hay salto si y sólo si** para algún $\delta>0$ y todo n grande, los grafos de $\mathcal B$ con $a\le n^{v+\delta}$ tienen siempre una familia de al menos $c_h n^{1+h\delta}\log 2$ copias con los topes de §1 para $t=n^\delta$ y $L=\log(2n)$ en el tope de vértices. Basta en la ida tomar $3\delta<u-v$ y $\epsilon=\delta$ en la aplicación anterior. Para la vuelta ya basta la presencia de alguna copia porque los grafos de $\mathcal A$ no las admiten. El sentido útil, para buscar una igualdad, es poder refutar el salto exhibiendo grafos sin esa abundancia equilibrada, aunque contengan copias.

Los pasos originales del 667 se obtienen con $\mathcal A=(p,r)$, $\mathcal B=(p,r+1)$ y $h=r+1$, usando la [notación en el complemento](frontera.md). Se excluyen todas las formas con h aristas en a lo sumo p vértices, completando con vértices arbitrarios si hay menos.

## 4. Aristas con muchas configuraciones

Hay un segundo certificado. En §1 fijar cualquier $t\ge2$. Definir H sobre los vértices de G tomando las aristas de G que figuran en **más** de $t^{h-1}/2$ miembros de $\mathcal C$. Entonces
$$
                \alpha(H)\le ak(1+4t\log k).                   \tag{3}
$$
El enunciado local funciona también cambiando primero G por su inducido en cualquier conjunto de vértices y restringiendo allí las configuraciones. Las cargas de ese nuevo H se calculan sólo con configuraciones contenidas en el conjunto elegido.

Sea U independiente en H y $m=|U|$. En $G[U]$ tomar una muestra de aristas de probabilidad $p_0=1/t$, ahora **condicionada** a no contener configuraciones de la lista. Para cualquier conjunto de f aristas, la probabilidad de que falten todas es a lo sumo
$$
                        \exp(-p_0 f/2).
$$
En efecto, revelar sucesivamente su ausencia. Tras cualquier lista de ausencias, la ley es de la misma forma sobre las aristas que quedan, con las configuraciones que sobreviven. Para comprobar la probabilidad condicional de presencia de una arista e, condicionar primero sólo a evitar las configuraciones que no la contienen. Esto no afecta a e. En las restantes aristas la probabilidad de que alguna configuración que usa e se complete al ponerla es a lo sumo
$$
              (t^{h-1}/2)p_0^{h-1}=1/2.
$$
Se usa que la presencia de todas las otras aristas de una configuración es creciente y lo ya condicionado es decreciente, de modo que Harris permite usar la probabilidad sin condicionar. Así la masa de presencia de e compatible con todas las restricciones es al menos $p_0/2$, y normalizar sólo la aumenta.

La muestra condicionada es siempre k-coloreable. Por tanto al unir sobre las coloraciones y usar la misma cota para las aristas monocromas que en §2 resulta
$$
                  1\le k^m\exp\left[-\frac{m}{4t}
                                    \left(\frac m{ka}-1\right)\right].
$$
Esto prueba (3). En las condiciones asintóticas del §3, trabajando sobre una sucesión con $a=n^{v+o(1)}$ y tomando $k=n^{1-u+o(1)}$ mediante la misma coloración voraz, para $t=n^\delta$ se obtiene
$$
                   \alpha(H)\le n^{1-(u-v)+\delta+o(1)} .
$$
El exponente $h-1$ del umbral corresponde al número de otras aristas que requiere cada configuración que pasa por e. No se ha impuesto que los sucesos de retención sean independientes bajo la ley condicionada.

## 5. Consecuencia para seis vértices

Sea $u=\gamma(4,3)=\gamma(6,6)$ y $v=\gamma(6,7)$. Por [Ivaj, teorema C](https://github.com/Ivaj1/erdos-667-implies-159/blob/ba763ef7132bec686902d2e703453e1c48f71221/PROOF.md), se puede trabajar en las clases sin $C_3,C_4$ para u y sin $C_3,K_{2,4},K_{3,3}-e$ para v. La única configuración a eliminar es ahora el cuadrado.

Si $u>v$, tomar en esta última clase cualquier sucesión con $a=n^{v+o(1)}$ y fijar $0<\delta<u-v$. Poner $t=n^\delta$. Las dos consecuencias siguientes son simultáneas.

* Hay $\Omega(n t^4\log n)$ cuadrados, sin usar ningún vértice más de $O(t^4\log n)$ veces ni arista más de $t^3$ veces, por §3. Aquí $u\le2/3$ por la cota aleatoria de [Ivaj K1](https://github.com/Ivaj1/erdos-667-implies-159/blob/ba763ef7132bec686902d2e703453e1c48f71221/PROOF.md). Una proporción positiva de los vértices figura en $\Omega(t^4\log n)$ de esos cuadrados por el tope superior y la media. Por cada vértice así hacen falta $\Omega(t^2\sqrt{\log n})$ vecinos en el soporte, porque dos vecinos suyos determinan como mucho dos de los cuadrados que lo usan. En efecto el codegrado máximo es tres.
* Hay un subgrafo de independencia a lo sumo $n^{1-(u-v)+\delta+o(1)}$ tal que cada arista suya pertenece en el grafo original a más de $t^3/2$ cuadrados. Esto es (3). En particular hay un subgrafo no vacío de grado mínimo $n^{u-v-\delta-o(1)}$ o mayor formado por tales aristas, por la cota de coloración voraz mediante degeneración.

Se pueden escoger más de $t^3/4$ de los cuadrados por arista de la segunda conclusión sin repetir vértices fuera de ella. Dada la arista xy, formar el bipartito de las aristas entre $N(x)\setminus\{y\}$ y $N(y)\setminus\{x\}$. Sus dos partes son disjuntas por ausencia de triángulos. El bipartito no tiene camino simple de longitud tres, pues daría nueve aristas salvo una de un $K_{3,3}$ al añadir x e y con sus cinco aristas. Además tiene grado máximo dos por el codegrado. Así es una unión de estrellas de a lo sumo dos aristas y vértices aislados. Cada arista del bipartito corresponde a un cuadrado por xy, y elegir una por estrella basta.

En la misma clase, al tomar $w=\gamma(5,5)$ en lugar de u, la única configuración que se necesita suprimir es $K_{2,3}$, por el mismo [teorema C](https://github.com/Ivaj1/erdos-667-implies-159/blob/ba763ef7132bec686902d2e703453e1c48f71221/PROOF.md). Si $w>v$, para $0<\delta<w-v$ las dos conclusiones se obtienen con $t^6$ en vez de $t^4$, $t^5$ en vez de $t^3$ y w en vez de u, contando esos bicompletos en vez de cuadrados. El número de vecinos en el soporte exigido ahora es $\Omega(t^3\sqrt{\log n})$. Para verlo, cada bicompleto por xy corresponde a una estrella de dos aristas completa en el bipartito anterior. Las estrellas son disjuntas y por tanto dos aristas fijas incidentes pertenecen juntas a lo sumo a un bicompleto. También las copias por xy de la segunda conclusión son disjuntas fuera de xy.
