# Pocas etiquetas de gran carga después de exigir muchos vértices en un conjunto pequeño

29 de diciembre de 2026 UTC. Lema candidato de IA para [Erdős 778 (i)](https://erdosproblemaday.com/problem/778), con [lectura adversarial de IA](../review-778-25.md). Sin revisión humana o formal. Este resultado trata los pesos **rojos** de conjuntos de s vértices del núcleo. Sólo necesita $x=\log n$, $s=2\log_2 n+O(\log x)$ y $A_s=\binom ns 2^{-\binom s2}\le n^2$.

## Enunciado

En un núcleo B de a lo sumo n vértices, cada arista empieza libre, puede pasar a roja o azul una sola vez y puede quedar libre indefinidamente. Para un conjunto C de s vértices sea $w(C)=0$ si contiene azul y $w(C)=2^{-j}$ en otro caso, con j la cantidad de aristas que aún están libres en él. Una arista reservada que no cambie de estado en este cálculo permanece libre.

Para cada uno de a lo sumo n centros exteriores v se pueden etiquetar vértices u de B, una sola vez cada pareja $(v,u)$, en instantes arbitrarios intercalados con las jugadas del núcleo. Sean $w_{vu}$ los pesos en ese instante. Fijar constantes $D_0>0$, $0<c<1/10$ y poner
$$
                D=\lceil D_0 n/s\rceil,\qquad d=\lfloor c s\rfloor,
                \qquad \theta=n^{-1/100}.
$$
Existe un potencial no negativo Z de valor inicial $O(n^{-4})$ que sólo cambia en jugadas de B. Cada término activo se duplica si se toma en rojo una arista que aún exige y se anula si se toma en azul. Etiquetar sólo detiene exigencias, sin cambiar valores. Si en cierto instante $Z<1$, entonces simultáneamente para todo centro v y todo $H\subseteq B$ de tamaño a lo sumo D, hay a lo sumo $C_0 n/s$ etiquetas u de v con
$$
               \sum_{C\ni u,\ |C\cap H|\ge d} w_{vu}(C)
                       \ \ge\theta,                                    \tag{1}
$$
con $C_0$ fijo dependiente sólo de $D_0,c$ y n suficientemente grande. No se presupone que H esté decidido al etiquetar.

Esta forma permite sumar Z, con coeficiente, al potencial de defensa en [bilateral](bilateral.md). Z no exige ninguna arista exterior y las cargas dobles tienen signo favorable. En concreto puede añadirse a W con coeficiente uno sin cambiar su presupuesto inicial ni las otras conclusiones. El propio argumento de cotas superiores da entonces $Z<1$ en todos los prefijos tramitados.

## 1. Términos detenidos

Para un centro v y una lista ordenada de r testigos $(C_j,u_j)$, con $u_j\in C_j$ y etiquetas distintas dentro de la lista, considerar la unión G de las aristas de sus cliques. El término empieza en
$$
                        4\theta^{-r}2^{-|G|}.
$$
Se exige una arista mientras pertenezca a un testigo de la lista cuya etiqueta aún no se ha puesto en v. Si ya se pusieron las r etiquetas, el valor del término es al menos
$$
                        4\theta^{-r}\prod_j w_{vu_j}(C_j).               \tag{2}
$$
Si el producto es positivo, cada arista común pagó, como máximo, una vez el factor $1/2$ por seguir libre en su última exigencia, frente a una o varias en el producto. No se anula ningún término por una jugada posterior a su última exigencia.

Fijar por ahora un centro y H. Para cada etiqueta que cumple (1) escoger al azar un solo testigo C con probabilidad proporcional al peso en (1), independientemente entre etiquetas, usando la historia ya fijada. Para cualquier lista especificada de estos testigos, la probabilidad conjunta de elegirla es a lo sumo la cantidad en (2) dividida por cuatro. El potencial contendrá dos familias de listas. Si $Z<1$, por la cota de la unión se pueden hacer elecciones evitando todas las listas vigiladas. A continuación se prueba que, sin dichas listas, no hay más de la cantidad indicada de etiquetas.

## 2. Componentes con intersecciones de al menos tres puntos

Conectar dos testigos escogidos si sus conjuntos se cortan en tres o más vértices. Construiremos la primera familia de listas de modo que en su ausencia la unión de cada componente esté contenida en a lo sumo 32 bloques de tamaño a lo sumo $s+32$. Las listas incluyen todos los centros. El coste inicial total es $O(n^{-5})$.

Recorrer una componente empezando por cualquier testigo y tomando cada siguiente adyacente a alguno anterior. Con el primer conjunto se abre un bloque. Si un testigo está contenido en un bloque existente, omitirlo de la lista que se construye. De otro modo el conjunto C del nuevo testigo tiene $l\ge3$ vértices en la unión de los bloques anteriores, ya que la unión contiene todos los conjuntos recorridos. Las aristas usadas por los testigos **no omitidos** anteriores están contenidas en la unión de los completos sobre los bloques. Acumular los costes enteros siguientes desde cero.

* Si $l\le0.8s$, abrir con C un nuevo bloque y sumar $\min(32,l-2)$.
* Si $l>0.8s$ y algún bloque anterior contiene al menos $0.75s$ vértices de C, ampliarlo con C, sumando $\min(32,z)$ donde z es el número de vértices de C fuera de él. Aquí $z\ge1$.
* En el otro caso sumar 32 y parar.

Detenerse tan pronto se llegue a 32. La primera familia del potencial incluye todas las listas así construibles que alcancen ese umbral, con todas las elecciones de etiquetas distintas. Basta admitir todas las secuencias de conjuntos que cumplan las reglas para los testigos no omitidos. Si no hay una lista vigilada hasta el fin de la componente se obtienen los bloques afirmados, dado que cada incorporación cuesta al menos uno. Antes de llegar al umbral dos bloques distintos comparten $O(1)$ vértices, porque al formarse el posterior tenía a lo sumo 33 en la unión previa y las ampliaciones han añadido a lo sumo 31.

Para verificar el coste sumar primero la masa de la raíz con su centro y etiqueta, a lo sumo $4n s A_s/\theta=n^{3.01+o(1)}$. Para cada incorporación con coste entero j, la suma de sus factores $\theta^{-1}2^{-\#\text{aristas nuevas}}$ sobre todas las opciones es a lo sumo $n^{-0.4j+o(1)}$.

En el primer caso, antes de $\theta^{-1}$ y el factor s por la etiqueta, a l fijo se tiene la cota
$$
         A_s\,(O(s^2)/n)^l 2^{\binom l2}.
$$
Su logaritmo es convexo entre $2+j$ y $0.8s$, con máximo a lo sumo $(-j+o(1))x$ por los dos extremos. En el segundo caso las opciones son a lo sumo $\binom{s+32}{s-z}n^z$. Las aristas desde los z puntos al resto de C son nuevas salvo $O(z)$, porque los otros bloques sólo ven $O(1)$ vértices del bloque ampliado. Como $z\le s/4$, esto da como máximo
$$
         \binom{s+32}{s-z} n^z2^{-z(s-z-O(1))}
                                \le n^{-0.5z+o(1)z}.
$$
En el último caso la suma de los tamaños de las intersecciones con los bloques es $\le s+O(1)$ y cada uno es menor que $0.75s$. A lo sumo $(0.75+o(1))s^2/2$ aristas de C ya se habían usado. Las opciones para los vértices viejos son a lo sumo $2^{O(s)}$ y las de los nuevos $n^{0.2s}$. El producto con $2^{-(0.25-o(1))s^2/2}$ decae como $\exp(-\Omega(x^2))$. En los tres casos se absorben la etiqueta, el factor $1/\theta$, la elección de bloque e índices y las sumas de términos. La longitud es a lo sumo 33. El coste total está por debajo de $n^{3.01-0.4\cdot32+o(1)}$ en orden de magnitud, suficiente.

Por tanto si hay K etiquetas que cumplen (1), en ausencia de listas de la primera familia se pueden escoger al menos $K/(32(s+32))$ de los testigos muestreados con intersecciones dos a dos de a lo sumo dos vértices. Tomar uno por componente. Se ha usado que cada etiqueta es un vértice distinto de la unión.

## 3. Reducción por grados de aparición

Tomar $D_i=\lfloor D/2^i\rfloor$ para $i\ge0$ mientras $D_i\ge d$. Fijar una constante A suficientemente grande según c y poner
$$
              r_i=\lceil A D_i/x\rceil .
$$
Supondremos que existe una familia de $m\ge 8 A D_i/x$ testigos con intersecciones a lo sumo dos y que tocan cada uno un conjunto $H_i$ de tamaño a lo sumo $D_i$ en al menos d puntos. Al inicio se toma $H_0=H$. Es suficiente tomar $K>C_0 n/s$ con $C_0$ suficientemente grande para obtener esa hipótesis en cero mediante la sección anterior.

Para cada punto u denotar por $m_u$ su multiplicidad en los m conjuntos. Llamarlo frecuente si $m_u>2sm/D_i$. El conjunto de frecuentes tiene tamaño a lo sumo $\lfloor D_i/2\rfloor$. Si al menos $m/2$ testigos lo tocan en d o más vértices, pasar a ellos y tomar como $H_{i+1}$ el conjunto de frecuentes. Se conserva la hipótesis. Este paso no es posible si $D_{i+1}<d$. Así eventualmente al menos $m/2$ testigos contienen menos de d vértices frecuentes.

En este segundo caso tomar una muestra uniforme sin reemplazo de $r_i$ de los últimos testigos. Es posible porque A se toma también lo bastante grande para $A D_i/x\ge2$. Entre ellos contar pares de testigos que comparten una arista que tiene algún extremo no frecuente. El número esperado es a lo sumo
$$
       O\left((r_i/m)^2\sum_{u\text{ no frecuente}} m_u^2\right)
               \ll r_i^2 s^2/D_i\ll_A r_i x.                              \tag{3}
$$
Aquí se usa que un par de testigos comparte como máximo una arista. Fijar una muestra con ese límite. Ordenarla arbitrariamente. En cada incorporación llamar t al tamaño de un emparejamiento máximo en las aristas del nuevo testigo ya presentes en la unión anterior. Entre las aristas repetidas que unen dos vértices frecuentes hay a lo sumo $2dt$. En efecto las que unen frecuentes tienen sus extremos en menos de d puntos del nuevo testigo, y un emparejamiento máximo en ese subgrafo tiene a lo sumo t aristas y sus extremos lo cubren. Todas las demás repeticiones juntas se acotan por (3).

## 4. Listas de la segunda familia

Para cada centro v, índice i y elección de $H_i$ de tamaño a lo sumo $D_i$, incluir en Z las listas de $r_i$ testigos con etiquetas distintas cuyas bases tocan $H_i$ en por lo menos d vértices cada una. Exigir adicionalmente que, con $e_j$ el número de aristas repetidas al incorporar la base de índice j y $t_j$ el tamaño de emparejamiento definido arriba,
$$
                       \sum_j (e_j-2dt_j)\le C_A r_i x,                   \tag{4}
$$
para una constante suficientemente grande de (3). Esto incluye las listas que se acaban de extraer, sin tener que codificar el conjunto de frecuentes ni la selección previa.

Fijados todos los testigos anteriores, su unión tiene a lo sumo $O_A(n x^2)$ aristas. A t fijo las opciones para las t aristas de un emparejamiento en la unión son a lo sumo $(O_A(n x^2))^t$. Fijados sus $2t$ vértices, los demás se pueden tomar de cualquier parte. Si $2t\le d/2$, se exige además que al menos $d-2t$ de los restantes pertenezcan a $H_i$. Por muestreo sin reemplazo esto cuesta un factor a lo sumo
$$
      \binom{s}{d-2t}\left(\frac{D_i}{n-s}\right)^{d-2t}
                 \le \exp(O(x))\,(D_i/n)^{d/2}.
$$
Se puede ampliar B hasta n para la cota. Al dividir por $\binom ns$ el coste de fijar los $2t$ vértices es a lo sumo $(s/(n-s))^{2t}$.

Para sumar las masas de listas, (4) permite multiplicar cada factor $2^{-\binom s2}$ por $2^{2dt}$ y hacer un único pago adicional $2^{C_A r_i x}$. Para cada incorporación el factor de elegir el emparejamiento, fijar sus vértices y pagar $2^{2dt}$ cuesta a lo sumo
$$
                  (O_A(x^4)/n)^t 2^{2dt}\le n^{-t/2}
$$
para n suficientemente grande, porque $d\le c s$ y $4c<0.4$. Si $2t>d/2$, esto paga $(D_i/n)^{d/8}$ por sí solo. En el otro caso ya se consiguió una potencia mayor por el recuento en $H_i$. Sumando sobre t, la etiqueta, el factor $1/\theta$ y la masa inicial $A_s$, cada incorporación cuesta a lo sumo
$$
                    \exp(O_A(x))(D_i/n)^{d/8}.
$$
El pago adicional se absorbe en $\exp(O_A(x))$ por incorporación.

Hay a lo sumo $\exp(2D_i\log(en/D_i))$ posibilidades de $H_i$. Como $d\gg_c x$, elegir A grande da $r_i d/8\ge 10D_i$. Se tiene $\log(n/D_i)\ge\log x-O_{D_0}(1)$, que tiende a infinito. El coste total para ese centro e índice es entonces a lo sumo $\exp(-5D_i\log(n/D_i))$ para n grande. Como $D_i\ge d\gg_c x$, la suma en centros e índices es $o(n^{-5})$.

Quedan construidas ambas familias de listas. Si $Z<1$, la elección de la sección 1 evita ambas, y el exceso de etiquetas impondría una lista de la segunda por las secciones 2 y 3. Esto prueba el lema.

## Alcance

Un centro puede activar en la primera etapa las aristas de carga proyectada grande cuando ya hay d vecinos rojos registrados en cada base que aporta al umbral. El lema limita a $O(n/s)$ las aristas **jugadas** en esa condición en el centro, incluso si se eligen después de observar el historial. El resultado sólo controla pesos de bases interiores de tamaño s. Para una clique roja q con varios centros su proyección interior puede tener menos vértices, lo que cambia la masa inicial y el recuento de solapamientos. Tampoco basta por sí mismo limitar las cargas de bases individuales para controlar las descripciones de varias cliques usadas en la defensa.
