# Separación cuantitativa de las paletas al conmutar aproximadamente

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Se estudia la obstrucción de [Davis](https://itsdavis.com/solved-conjectures/results/erdos-810-typical-latin/commutation/) del 810. En esta primera parte se permite cualquier matriz coloreada propia. No hace falta la condición de los rectángulos.

## 1. Resultado finito

Sea A una matriz de unos y ceros de orden n, con un color asignado a cada uno, de modo que no se repita en la misma fila o columna. No se limita aquí el número de colores. Escribir $M_c$ para cada matriz de color. Identificar filas y columnas por una biyección cualquiera y usar los mismos índices a cada lado. Definir
$$
 D=\sum_c\|M_c A^\top-A^\top M_c\|_F^2,
$$
el número de discrepancias de ceros y unos entre ambos productos, sumado sobre los colores.

Para $0<\theta\le1$ se pueden borrar a lo sumo
$$
                      7\theta n^2+4D/(\theta^2 n)                        \tag{1}
$$
entradas de modo que las restantes se dividan en bloques cuadrados principales disjuntos. Cada bloque B, de orden $m_B>\theta n$, usa una paleta asignada de $d_B\le m_B$ colores, permitiendo repeticiones entre paletas de bloques distintos. Si quedan $e_B$ entradas en él,
$$
             \sum_B(m_Bd_B-e_B)\le 5\theta n^2+2D/(\theta^2 n).           \tag{2}
$$
El segundo coste es la suma de los déficits en tamaño de los emparejamientos respecto a cubrir todos los vértices del bloque. En particular para $0<D\le n^3$ se pueden tomar ambos costes de orden $n D^{1/3}$.

## 2. Contar las discrepancias de soporte

Ver una entrada $(i,j)$ como un arco $i\to j$, admitiendo lazos. Sean $O_i,I_i$ las paletas de salida y entrada, con tamaños $a_i,b_i$. Poner
$$
            L=\sum_{i\to j}(|O_i\setminus O_j|+|I_j\setminus I_i|).
$$
Entonces $L\le D$. Para $c\in O_i\setminus O_j$ y $i\to v$ de color c, el producto $A^\top M_c$ vale uno en $(j,v)$ y $M_c A^\top$ vale cero porque j no emite c. Para $c\in I_j\setminus I_i$ y $u\to j$ de color c, el producto $M_c A^\top$ vale uno en $(u,i)$ y el otro cero. En cada caso el color y la posición recuperan el arco original por propiedad de emparejamiento, y los dos casos tienen sentidos opuestos.

Usar $|X\triangle Y|=2|X\setminus Y|+|Y|-|X|$. Sumando a lo largo de los arcos resulta
$$
 \sum_{i\to j}(|O_i\triangle O_j|+|I_i\triangle I_j|)
        + \sum_i(a_i-b_i)^2 =2L\le 2D .                                  \tag{3}
$$
En efecto el segundo sumando recoge la contribución de las diferencias de tamaños con signo cambiado. El control es simultáneo para las dos paletas aunque al final sólo se use la de salida.

## 3. Agrupar por caminos

Quitar los arcos cuya suma de las dos distancias de paleta en (3) supera $\theta^2 n$. Se pierden a lo sumo $2D/(\theta^2 n)$ arcos. Contar el propio vértice como vecino si lleva lazo, y retirar aquellos con a lo sumo $\theta n$ vecinos contados así. Se pierden entonces a lo sumo $2\theta n^2$ arcos para todo $\theta>0$. Cada componente superviviente contiene más de $\theta n$ vértices.

Dos vértices de una misma componente están a distancia menor que $3/\theta$ en el grafo subyacente. Sobre un camino mínimo contar los entornos de los vértices en las posiciones $0,3,6,\ldots$. Son disjuntos y cada uno tiene más de $\theta n$ puntos. La desigualdad triangular da entonces distancia entre paletas originales de salida a lo sumo $3\theta n$ dentro de cada componente.

Sea $r_i$ el número de arcos perdidos por la fila i en las dos retiradas. Su suma no supera $2\theta n^2+2D/(\theta^2n)$. En cada componente B tomar una fila p con $r_p$ mínimo dentro de B. Dar a B la paleta de salida que **conserva** p. Borrar de cada fila i superviviente todos los arcos de colores fuera de esa paleta. Son a lo sumo $3\theta n+r_p$ por fila, cuya suma sobre las componentes no supera $3\theta n^2+\sum_i r_i$. Añadiendo las dos retiradas iniciales se obtiene (1). Los colores asignados a B que no están en la fila i final son a lo sumo $3\theta n+r_i$. Al sumar se obtiene (2).

## 4. Una componente grande

Suponer al menos $\delta n^2$ entradas para $\delta>0$ fija y $D=o(n^3)$. Usar por ejemplo $\theta=(D/n^3+1/n)^{1/3}$ truncado a uno. Como $\sum_B m_B\le n$, algún bloque de orden m tiene paleta de tamaño $d\ge(\delta-o(1))n$. En particular $m\ge d=\Omega(n)$ y en ese bloque quedan $md-o(m^2)$ entradas. Si todo rectángulo lleno tenía sus cuatro colores distintos, eso sigue valiendo. Por [mitad](mitad.md) en este caso $d\le(1/2+o(1))m$, pues ahora se usan a lo sumo m colores.

El defecto D del bloque recalculado con sus entradas es $o(m^3)$. En efecto quitar una entrada de la matriz original puede cambiar en cada producto a lo sumo n posiciones por actuar como entrada de su propio color y n en total por actuar como entrada de A, usando la coloración propia en la fila o columna pertinente. Así el defecto global aumenta a lo sumo cuatro veces n por cada borrado, y tomar un bloque de la matriz final no aumenta la suma. Este cálculo no requiere que las paletas de componentes distintas sean disjuntas.

## 5. Completar los emparejamientos

Suponer ahora que todos los rectángulos llenos tienen cuatro colores distintos. En §4, a costa de borrar otras $o(m^2)$ entradas y descartar $o(m)$ colores, se pueden completar los emparejamientos a permutaciones disjuntas del mismo bloque. No se promete la condición de los rectángulos sobre las entradas añadidas.

En efecto, llamar s al techo de la raíz cuadrada del déficit total de (2) en el bloque más uno. Retirar los colores en que faltan más de s posiciones y si hace falta otros colores arbitrarios para que su número d cumpla $2d\le m-s$. Se han retirado sólo $o(m)$ colores por (2) y $d_{\rm inicial}\le(1/2+o(1))m$. Ahora cada color tiene al menos $m-s$ entradas.

Mientras algún color c no sea una permutación, tomar una fila u y una columna v donde falte. Si la celda $(u,v)$ está libre se puede usar. En cualquier caso, entre las entradas $(x,y)$ del color c encontrar una tal que $(u,y)$ y $(x,v)$ estén libres. En efecto, cada uno de los dos requisitos elimina a lo sumo $d-1$ candidatos, y $2(d-1)<m-s$. Sustituir $(x,y)$ por esas dos entradas de c. Se conserva la propiedad de coloración propia, no se toca ningún otro emparejamiento, y el déficit total baja en uno. Al final se han hecho $o(m^2)$ cambios. Sólo se toma en cuenta el color de la celda al retirarla o añadirla. Si se reemplaza uno por otro se contabilizan ambos cambios.

Escribir N para el orden final y G para su soporte. Sus d permutaciones $f_c$ satisfacen
$$
   \sum_c |\{(i,j):G(i,j)\ne G(f_c i,f_c j)\}|=o(N^3).                   \tag{4}
$$
En efecto añadir y retirar entradas varió el defecto en $o(N^3)$ por §4. Para una permutación la discrepancia en la posición $(j,f_c i)$ de los dos productos es justamente la diferencia indicada. Las $o(N^2)$ entradas añadidas bastan como conjunto de borrado para recuperar la condición de los rectángulos.

Así, una familia densa con $D=o(n^3)$ se reduce a una familia casi invariante de permutaciones disjuntas con borrado subcuadrático. El recíproco en esta escala también vale. Si $d=\Omega(N)$, (4) y la posibilidad de ese borrado se cumplen en una familia de permutaciones disjuntas, el soporte tras el borrado es propio, denso, sin rectángulos defectuosos y con $D=o(N^3)$, de nuevo por el cambio acotado del defecto. Ambas implicaciones se entienden a lo largo de las sucesiones pertinentes.
