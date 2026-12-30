# Qué longitudes habría que neutralizar antes de una selección voraz

30 diciembre UTC. [Antecedentes del giro](frontera.md). La idea era evitar por diseño casi todas las longitudes y terminar por una selección que consultase las sumas de las restantes. Probamos una condición suficiente para el segundo paso y una limitación cuantitativa del primero.

## 1. Selección con una familia fija de peligros

Sea $F\subseteq\{2,3,\ldots\}$. Si para algún entero $m\ge1$
$$
      D_m=\sum_{\substack{k\in F\\ k\equiv1\bmod m}}\frac1k<1,
$$
hay una lista estrictamente creciente de enteros positivos con densidad natural inferior al menos $(1-D_m)/m$ en la cual ninguna suma consecutiva de longitud en F es otro término. Esto cubre toda F con serie recíproca convergente, tomando m grande.

Examinar por orden todos los enteros positivos de clase uno módulo m. Aceptar el candidato salvo si ya es una suma de k consecutivos aceptados con $k\in F$. La consecutividad anterior es definitiva, pues sólo se añaden términos mayores al final. Por positividad la igualdad prohibida se habría detectado al examinar la suma. Sólo hay que considerar la subfamilia $F_m$ que entra en $D_m$ por congruencia. Para cada k fijo todo bloque de suma a lo sumo X comienza con un valor a lo sumo $X/k$ y cada valor inicial determina a lo sumo un bloque de esa longitud. Hay a lo sumo $X/(km)+1$ de ellos. Además $|F_m\cap[1,X]|=o(X)$ por convergencia de la serie, separando una cabeza fija y usando $1/k\ge1/X$ en el resto hasta X. La cuenta de rechazos termina la prueba.

## 2. Frecuencia de las longitudes forzadas

Sea $\alpha=p/b$ racional, b entero positivo. Para toda coloración de los positivos con r colores y todo entero Q positivo, existe $\lambda>0$ tal que el conjunto $G_\lambda$ de longitudes $k>1$, $k\equiv1\bmod 2bQ$ para las que
$$
     x,\quad x\pm (k-1)/2,\quad kx+(k-1)\alpha
$$
son positivos del mismo color para un conjunto de x de densidad natural superior al menos $\lambda$, tiene **densidad natural inferior positiva**. La cota inferior para la densidad de G puede depender de la coloración.

Usaremos la siguiente observación. Si G tiene densidad inferior cero y $f_1,\ldots,f_s$ son formas afines enteras de pendiente positiva, hay T positivo tal que ningún $f_i(T)$ pertenece a G. En efecto para X arbitrariamente grandes con $|G\cap[1,X]|=o(X)$ tomar $1\le T\le c X$ con c fijo suficientemente pequeño. Cada forma gasta a lo sumo $o(X)$ valores de T por inyectividad, descartando también una cantidad acotada de imágenes no positivas.

Supongamos pues densidad inferior cero para $G_\lambda$ con todo $\lambda>0$. Repetir [extremos §§1–2](extremos.md), con $K=1$. Fijar las r cotas para a y las densidades sucesivas por §1 de esa nota y palomar, partiendo de densidad $1/(3r)$ y sin depender de los pasos elegidos. En la etapa inicial usar $N/2<z\le N$ y pasar a una subsucesión infinita de N con el mismo color frecuente.

Sea $\eta>0$ una cota inferior común de las densidades sucesivas. En la etapa j ya se tienen fijados $M_i$ hasta $M_j$, iguales en toda la subsucesión conservada. Usar la observación para $G_{\eta/(3M_j)}$ con la lista finita
$$
     f_{i,a}(T)=Y_{ij}(1+2bQ M_j a T),
       \qquad 0\le i\le j,\qquad 1\le a\le L_j ,
$$
donde $L_j$ es la cota de §1 de extremos. Elegir T fijo con todas las imágenes fuera del conjunto. Tomar ahora los pasos $d_i=bQ T Y_{ij}^2$. Están fijados antes de tomar N suficientemente grande en la subsucesión, así que se cumple el requisito de tamaño para aplicar §1. Con el a producido tomar $y=1+2bQ M_j a T$. Entonces $M_i a d_i=Y_{ij}(y-1)/2$ como se requiere para conservar los extremos. Pasar a una subsucesión infinita de N con el mismo a y el mismo color del nuevo centro tras palomar. Así $M_{j+1}=M_jy$ queda fijado.

Cuando el color recién elegido coincide con alguno de índice anterior i se llega a contradicción. La longitud $k=f_{i,a}(T)$, fija en la subsucesión, tiene al menos $\eta N$ centros distintos $x=X_i(z)\le2M_j N$ para N grande, con la propiedad de los cuatro colores. Luego $k\in G_{\eta/(3M_j)}$, contra su elección. La parada ocurre en a lo sumo r transiciones.

## 3. Consecuencia para modelos locales

En [extremos §§3–4](extremos.md), para una o varias ordenadas racionales relativas a la pendiente correspondiente y para cada Q, hay $\lambda>0$ tal que las longitudes mayores que uno congruentes a uno módulo Q que producen colisión en una proporción superior de comienzos de al menos $\lambda$ tienen densidad natural inferior positiva.

En efecto, si ese conjunto tiene densidad inferior cero para toda cota positiva, repetir §2 usando la familia de longitudes con colisión de proporción superior al menos $\eta/(3M_j)$ como conjunto a evitar en la etapa j. Tomar denominador común y colores vectoriales como en extremos §4. Al parar, todos los cocientes, multiplicadores y longitudes son fijos. Las excepciones por cambio de etiqueta y por discrepancia de las ventanas suman $o(N)$ sobre la subsucesión. La coordenada elegida en la prueba de extremos da por integridad una colisión para cada uno de los restantes $\eta N-o(N)$ o más comienzos distintos, todos hasta $2M_jN$. Esto da la contradicción requerida.

En particular la serie recíproca sobre las longitudes peligrosas diverge incluso restringida a la clase uno módulo cualquier entero. La selección de §1 no se puede justificar reduciendo el problema a una paleta fija que sólo deje sin proteger longitudes de serie convergente según el criterio de §2. Una selección que cambie los modelos locales o la paleta al insertar o retirar términos escapa a esta obstrucción.

## 4. Formas afines que cubren todos los parámetros

De hecho, tanto en §2 como en §3 se puede pedir que para algún $\lambda>0$ haya una lista finita de formas afines enteras de pendientes positivas $u_i$ y constantes positivas $v_i$ con
$$
     \forall T\ge1\quad\exists i\qquad u_iT+v_i\in G_\lambda ,
$$
usando en §3 la correspondiente familia de longitudes de colisión. En la prueba sólo se ha usado la consecuencia de densidad inferior cero que permitiría evitar simultáneamente cualquier lista de estas formas para cada $\lambda>0$. Negar la nueva conclusión da exactamente esa posibilidad. Las formas de la prueba tienen $v_i\equiv1\bmod 2bQ$ y $2bQv_i\mid u_i$, así que se pueden pedir también esas condiciones. En una familia fija de s formas tales que $u_i+v_i\le C$, la imagen de al menos una de ellas por cada $1\le T\le X/C$ pertenece al conjunto hasta X, y cada imagen se cuenta a lo sumo s veces. Esto recupera la densidad inferior positiva.
