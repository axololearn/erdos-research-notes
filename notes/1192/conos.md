# Al menos dos ramas para productos de curvas en un toro

30 de diciembre de 2026 UTC. Segunda vuelta del [1192](frontera.md). Se buscó cubrir casi todos los blancos con **una sola** suma transversal y dejar los restantes a una reparación. El siguiente criterio lo impide incluso cuando las direcciones de ceros y polos cambian de una curva a otra. No trata uniones de productos ni conjuntos arbitrarios.

Para $r\ge3$ sea $k=\mathbb F_q$ y sean
$$
 f_i=(f_{i1},\ldots,f_{ir}),\qquad 1\le i\le r
$$
vectores de funciones racionales no nulas de una variable sobre k, con grados de numeradores y denominadores a lo sumo D. Considerar sus valores en el toro partido $T=(k^\times)^r$, en los puntos de la recta proyectiva donde todas las coordenadas sean finitas y no nulas. Para cada i suponer

1. Los puntos de cero o polo de todas las coordenadas son racionales sobre k.
2. Ningún producto $\prod_j f_{ij}^{m_j}$ con enteros $m_j$ no todos cero es constante.

**Teorema.** Si la característica es mayor que $r!D^r$, el producto coordenada a coordenada de las r imágenes omite al menos
$$
               \frac{q^r}{r!D^r}-O_{r,D}(q^{r-1/2})
$$
elementos de T. Basta en realidad que los dos determinantes no nulos elegidos en §2 no se anulen en k. La conclusión se conserva al trasladar el producto. Para la cota principal se podría reemplazar la forma explícita por cualquier constante menor al tomar q grande.

## 1. Conos con los mismos puntos interiores

Sean $A_1,\ldots,A_r$ listas finitas de vectores reales no nulos que por separado suman cero y generan $\mathbb R^r$. Una base transversal elige una posición en cada lista para formar una base. Considerar el cono abierto de combinaciones de sus vectores con todos los coeficientes estrictamente positivos.

**Lema.** Para $r\ge3$ hay dos bases transversales distintas cuyos conos abiertos se cortan.

Supongamos que todos los conos de bases son disjuntos. Se pueden fijar vectores independientes de listas distintas y proyectar las demás al cociente por el espacio que generan. Se suprimen las proyecciones cero y se conservan las etiquetas, incluso si se repiten vectores. Siguen siendo listas generadoras de suma cero, y los conos de sus bases también son disjuntos. Si se cortasen, las dos combinaciones positivas levantadas diferirían sólo en las coordenadas fijas. Se les pueden añadir combinaciones estrictamente positivas de las fijas para que coincidan.

En dimensión dos, para cada vector a de la primera lista hay exactamente un vector de la segunda a cada lado de su recta. Hay al menos uno por generación y suma cero. Si dos estuvieran del mismo lado, sus conos con a se solaparían junto a a. Vale el mismo argumento intercambiando las listas.

Cada lista tiene al menos tres términos. Si una tiene m términos, al menos $m-2$ son paralelos a cada dirección de la otra lista, contando rectas sin orientar. Por dos direcciones independientes, $2(m-2)\le m$. Si $m=4$, tenemos dos vectores en cada una de dos rectas, de signos opuestos por suma cero. La otra lista sólo puede usar esas rectas, por la misma cuenta. Tiene que contener ambos signos en ambas. Intercambiar las dos listas en un cono de base da entonces solapamiento. Quedan dos ternas. Tienen las mismas tres rectas y en cada recta los signos son opuestos entre las dos listas. En efecto las dependencias lineales dentro de esas tres rectas son únicas salvo escala, así que la orientación o se conserva globalmente o se invierte. Si se conservase, dos vectores de rectas distintas podrían intercambiar sus listas conservando el cono.

En dimensión tres, al cocientar por un vector a de cualquiera de las tres listas, cada una de las otras deja exactamente tres términos. Como al inicio tenía al menos cuatro, incluía al menos uno paralelo a a. Así las tres listas tienen el mismo conjunto de rectas. Son por lo menos tres y a lo sumo cuatro, pues al eliminar una quedan tres términos. Si fueran tres, serían independientes, cada una tendría ambos signos por la suma cero y al proyectar quedarían al menos cuatro términos. Si son cuatro, en cada lista hay un vector por recta, ya que al proyectar por una cualquiera quedan exactamente tres. La relación entre cuatro vectores de rango tres vuelve a ser única salvo escala. Dos listas tienen la misma orientación de todas las rectas. Proyectando por una dirección de la tercera, las orientaciones de las otras dos coinciden, contradicción al caso plano.

Para más listas, fijar sucesivamente vectores independientes de $r-3$ de ellas, posible por generación, y aplicar la contradicción en dimensión tres.

## 2. Dos tuplas distintas sobre el cuerpo de series

Para cada i formar la lista de vectores
$$
           a_{i,P}=(\operatorname{ord}_P f_{ij})_{j=1}^r
$$
por puntos P de cero o polo. Cada lista suma cero al incluir el infinito si corresponde. Si no generase el espacio real, por integralidad habría un vector entero no nulo ortogonal a toda la lista. El correspondiente producto de funciones carecería de ceros y polos, contra la segunda hipótesis. Por el lema hay dos elecciones distintas de puntos cuyos conos se cortan. Los determinantes de las dos matrices U de columnas elegidas no son cero y tienen valor absoluto a lo sumo $r!D^r$.

Elegir un vector racional en la intersección abierta y multiplicarlo por un entero positivo para obtener w entero con $w=U m$ y m de entradas enteras estrictamente positivas en cada una de las dos elecciones. Podemos evitar $w=0$. Con una coordenada local $u_i$ en el punto elegido escribir
$$
 f_{ij}=u_i^{U_{ji}} b_{ij}(u_i)
$$
con $b_{ij}$ unidades de $k[[u_i]]$. Buscamos preimágenes de $Y_j=t^{w_j}z_j$ en $k((t))$ con $z\in T$. Sustituir $u_i=t^{m_i}v_i$ y dividir por $t^{w_j}$. El sistema reducido módulo t es
$$
          z_j=\left(\prod_i b_{ij}(0)\right)\prod_i v_i^{U_{ji}}.
$$
El homomorfismo monomial de T a T de cada matriz es o biyectivo o tiene núcleo de tamaño al menos dos. Si ambos son biyectivos, cualquier z da una solución por elección, con distintos puntos de reducción en al menos una coordenada. Si alguno no lo es, tomar z en la imagen trasladada de ése y dos soluciones distintas para esa misma elección.

En las dos soluciones el jacobiano reducido es invertible, pues equivale a U tras escalar filas y columnas por unidades. Se levantan a soluciones con $v_i\in k[[t]]^\times$ resolviendo un sistema lineal con ese jacobiano en cada grado, también para exponentes negativos por ser unidades. Las tuplas siguen siendo distintas. El jacobiano de la aplicación original de producto F es invertible en las dos, porque sobre $k((t))$ sólo se han hecho cambios locales invertibles y reescalados no nulos.

## 3. De dos ramas a una proporción de omisiones

En el producto de dos copias del dominio de F considerar las ecuaciones $F(x)=F(y)$ en el abierto donde $x\ne y$ y ambos jacobianos son invertibles. El esquema es liso de dimensión r en ese abierto por el criterio jacobiano. El punto de §2 sobre $k((t))$ pertenece a una componente geométricamente irreducible definida sobre k. En efecto, el mismo punto sobre $\bar k((t))$ pertenece a una sola componente geométrica por lisura. Frobenius en los coeficientes, fijando t, la estabiliza por unicidad.

Se puede trabajar en cartas afines de las dos copias. Al eliminar denominadores las r ecuaciones tienen grado a lo sumo $2rD$. Por Bézout la clausura de la componente en la carta tiene grado acotado en función de r,D. Los denominadores, las exclusiones de ceros, las condiciones jacobianas y la exclusión de la diagonal sólo retiran subvariedades propias de grado acotado. Para la última puede conservarse una desigualdad de coordenadas que se cumpla en el punto elegido. Por [Lang–Weil en la forma de Cafure y Matera, teorema 7.1](https://arxiv.org/abs/math/0405302) hay al menos $q^r-O_{r,D}(q^{r-1/2})$ parejas ordenadas distintas sobre k en ese abierto.

Para cada blanco b, sean $d_b$ las preimágenes racionales con jacobiano invertible. Se tiene $d_b\le r!D^r$. Como observa [la segunda revisión](../review-1192-ramas.md), se puede homogeneizar el numerador y el denominador de cada fracción hasta grado D en una carta que contenga las soluciones simples, trabajando sobre la clausura algebraica. Estas soluciones son puntos aislados en el producto de r rectas proyectivas de r ecuaciones de multigrado $(D,\ldots,D)$. En la inmersión de Segre de ese producto se trata de secciones por hipersuperficies ordinarias de grado D, pues todo monomio agrupa sus factores en D monomios de multigrado $(1,\ldots,1)$. Por la misma razón la función de Hilbert del producto vale $(s+1)^r$ en grado s y su grado es $r!$. Al cortar por cada hipersuperficie, la suma de los grados de las componentes aumenta a lo sumo por un factor D. Esto es Bézout para las componentes no contenidas y las demás se conservan. Se obtiene la cota aun si hay componentes positivas fuera del abierto. Por tanto
$$
 r!D^r\sum_b (d_b-1)_+\ge\sum_b d_b(d_b-1)
                   \ge q^r-O_{r,D}(q^{r-1/2}).
$$
El dominio tiene a lo sumo $(q+1)^r$ tuplas racionales. Cada unidad de exceso en el lado izquierdo antes del factor reduce en una unidad el máximo de blancos cubiertos por todas las tuplas. Restar de $(q-1)^r$ concluye, pues $(q+1)^r-(q-1)^r=O_r(q^{r-1})$.
