# Una matriz densa del 810 no coincide a menudo con productos de un grupo

30 de diciembre de 2026 UTC. [Fuentes y distinción de los casos conocidos](frontera.md). Se generaliza la obstrucción de [una corona §4](una-corona.md) al permitir borrados arbitrarios, cualquier grupo y productos repetidos entre colores. El grupo ambiente no tiene que ser finito.

## 1. Enunciado

Sean a lo sumo n filas, n columnas y n colores. Se permite dejar vacías casillas arbitrarias y sólo se exige que dos esquinas opuestas de un rectángulo lleno nunca compartan color. En un grupo G dar a las filas etiquetas distintas $x_i$, a las columnas etiquetas distintas $y_j$ y a cada color c cualquier valor $z_c$, sin exigir que sean distintos entre colores. Entonces, uniformemente sobre esas elecciones, el número de casillas ocupadas con
$$
                          x_i^{-1}y_j=z_c                              \tag{1}
$$
es $o(n^2)$. En particular, ninguna tabla de grupo, ni siquiera restringida a filas y columnas elegidas arbitrariamente de un grupo de tamaño mucho mayor, da una solución de densidad positiva mediante la regla del producto con sólo n colores.

Para verlo en términos de energía, contar por $a(c,g)$ las casillas de color c y producto $x_i^{-1}y_j=g$. Por (1),
$$
             \sum_c\max_g a(c,g)=o(n^2),\qquad
             \sum_{c,g}a(c,g)^2=o(n^3).
$$
La segunda vale incluso si se permite una paleta original arbitrariamente grande. Para $0<\eta<1$ hay a lo sumo $n/\eta$ pares $(c,g)$ con $a(c,g)\ge\eta n$. Conservar esas casillas y refinar su color a ese par, con valor asignado g. La primera conclusión aplicada con $\lceil n/\eta\rceil$ en vez de n da $o_\eta(n^2)$ tales casillas. Como $a(c,g)\le n$ por inyectividad dentro de cada fila, sus cuadrados suman $o_\eta(n^3)$. Los restantes suman a lo sumo $\eta n^3$ y se hace tender $\eta$ a cero. Esta extensión se obtuvo también en la revisión de órdenes. La primera ya excluye por promedio listas de tamaño acotado de productos por color en una fracción fija de las casillas.

## 2. Conservar casillas en una misma estructura

Supongamos al menos $\delta n^2$ coincidencias para $\delta>0$ fijo y n arbitrariamente grande. En lo sucesivo las constantes pueden depender de $\delta$. Tomar sólo las filas con al menos $\delta n/2$ coincidencias y llamar A al conjunto de sus etiquetas **invertidas**. Esas filas conservan al menos $\delta n^2/2$ coincidencias. Sea B el conjunto de etiquetas de columnas y Z el de los productos asignados a colores.

Se tiene $|A|,|B|\asymp n$ y al menos $\delta n^2/2$ parejas de $A\times B$ con producto en Z, de tamaño a lo sumo n. Aplicar [Tao, teorema 5.4, de (ii) a (iv)](https://arxiv.org/pdf/math/0601431#page=17) en G discreto. Existe un grupo aproximado simétrico Q de constante acotada y tamaño comparable a n, y a en G con $|A\cap aQ|\gg n$. No hace falta que el segundo conjunto provisto por ese teorema conserve ninguna casilla.

Cada fila de $A\cap aQ$ conserva su grado original de coincidencias. Por promedio hay $\gg n$ columnas de etiqueta $y$ con $\gg n$ coincidencias entre esas filas, con el mismo umbral para todas las columnas escogidas. En particular
$$
                          |a Q y\cap Z|\gg n .
$$
Escoger una familia maximal disjunta de conjuntos $aQy$ de esas columnas. Por el corte con Z tiene tamaño acotado. Todos los y seleccionados por grado caen en los traslados $Q^2 b$ asociados a los representantes b de la familia, pues $a q y=a q' b$ implica $y=q^{-1}q'b$. Alguno de esos traslados da $\gg n^2$ coincidencias con las filas de $A\cap aQ$.

Reescribir las etiquetas originales como $x_i=u_i a^{-1}$ e $y_j=v_j b$, con $u_i\in Q$, $v_j\in Q^2$. El producto original es $a u_i^{-1}v_j b$. Descartar los productos asignados a más de T colores. Hay a lo sumo $n/T$ de ellos y cada uno aparece en a lo sumo n coincidencias por inyectividad de las etiquetas de columnas. Para T constante suficientemente grande quedan $\gg n^2$ coincidencias. Ordenar por separado los colores de cada producto y conservar en todos los productos un mismo índice de color por promedio. Queda un conjunto
$$
                        E\subset Q\times Q^2,\qquad |E|\gg n^2
$$
de casillas ocupadas en que la igualdad de $u_i^{-1}v_j$ implica igualdad de color.

## 3. Direcciones que conmutan

Para cada m fijo, si n es suficientemente grande, hay $t_1,\ldots,t_m$ que conmutan dos a dos y cuyos $2^m$ productos de subcolecciones son distintos y pertenecen a $Q^4$. En efecto [Breuillard, Green y Tao, teorema 2.10](https://arxiv.org/pdf/1110.5008#page=13) da en $Q^4$ una nilprogresión de clases laterales P de rango acotado, en forma normal de constante acotada y de tamaño $\gg n$. Según la definición 2.8 es la preimagen de una nilprogresión en un cociente por un subgrupo finito H. Como P contiene H, si H es suficientemente grande según m contiene un subgrupo abeliano de tamaño mayor que $4^m$ por [el argumento de Sylow](orbitas.md#2-un-cubo-de-elementos-que-conmutan). En ese subgrupo se escogen los elementos sucesivamente evitando los cocientes entre dos productos previos.

Si H no supera ese umbral, algún parámetro de longitud de la progresión en el cociente crece sin cota al crecer n, pues rango y número de palabras de longitud acotada están acotados. Por la propiedad de inyectividad local de la forma normal, para n suficientemente grande se obtienen potencias consecutivas distintas desde 0 hasta $2^m-1$ de un mismo generador en la progresión del cociente. Levantar el generador a t y tomar $t_i=t^{2^{i-1}}$. Las potencias concretas pertenecen a P por tratarse de una preimagen completa. Incluso si se usa la formulación local de la definición 2.9, el entorno W del cociente normaliza H y satisface $WH=W$. En cada producto definido de clases hay representantes cuyo producto está en W y por esas dos propiedades todos los representantes dan productos en esa misma clase. Por inducción las potencias de t consideradas están en W y en la preimagen P. Se trabaja en un grupo ambiente global.

## 4. El rectángulo

Para $S\subset[m]$ escribir $t_S$ para el producto de los $t_i$ correspondientes, incluyendo $t_\varnothing=1$. Usar el alfabeto de cuatro pares de bits. Una palabra indica dos subconjuntos S y T al leer las dos coordenadas. Para cada palabra contar los pares de bases
$$
 (u,v)\in Q^5\times Q^6\quad\text{con}\quad (t_S u,t_T v)\in E .
$$
Hay exactamente $|E|$ porque cada casilla de E determina sus bases por multiplicación inversa y éstas caen en los conjuntos anunciados. Así, para ciertas bases al menos una fracción constante de las palabras da casillas de E. Esa constante no depende de m pues $|Q^j|=O_j(n)$ y sólo se usan exponentes fijos.

Tomar m suficientemente grande para esa fracción en [Hales–Jewett de densidad](https://arxiv.org/abs/0910.3926). En una línea con conjunto variable no vacío I, si la casilla de letra variable 00 es $(u',v')$, las otras tres son
$$
                  (t_I u',v'),\quad (u',t_I v'),\quad (t_I u',t_I v').
$$
Aquí se usa la conmutación sólo entre las direcciones. Es un rectángulo no degenerado por $t_I\ne1$, y las esquinas primera y última tienen el mismo producto y el mismo color. Contradicción.

El resultado no exige que productos ajenos a (1) estén fuera de Z, ni que dentro de E se usen todas las apariciones de un mismo producto. Tampoco da una reducción de una matriz propia arbitraria a una de esas tablas. La hipótesis de coincidencias sigue siendo esencial para esta prueba.
