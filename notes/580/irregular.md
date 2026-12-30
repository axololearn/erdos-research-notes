# Todos los árboles en una banda con excepciones lineales

29 de diciembre de 2026. [Problema 580 y fuentes](frontera.md). Aplicamos el [injerto](injerto.md) y los [intercambios](intercambios.md). La condición sobre los grados sigue siendo adicional a la del problema.

## 1. Resultado

Sean k, d, q enteros positivos con $120q\le d\le k/3$. En un grafo hay dos conjuntos disjuntos no vacíos H y O, con grado total al menos k para cada punto de H. Para cada una de las tres cuotas
\[
    d_H(x)\ge k-d\quad(x\in H),\qquad d_O(x)\ge d\quad(x\in H),
           \qquad d_H(y)\ge d\quad(y\in O)                             \tag{1}
\]
permitimos a lo sumo q excepciones, cada una con pérdida a lo sumo q. Se pueden elegir excepciones diferentes para las tres cuotas.

**Proposición.** Cabe todo árbol de k vértices. En particular para $k=360q$ y $d=120q$ el número y el tamaño de las excepciones pueden crecer linealmente en k.

Sea T el árbol, con clases A, B de tamaños $a\le b$, con $\ell_A$ y $\ell_B$ hojas y $\ell=\ell_A+\ell_B$. Escribimos $\sigma=d-1-\ell$ y N para el árbol de no hojas. Si $\sigma+q\le0$, basta insertar N por grado mínimo en H, pues $|N|-1\le k-d-q$, y añadir las hojas al final.

## 2. Si $\sigma\ge5q$

Tomar el prefijo S de [injerto §2](injerto.md), con $s=|S|$ y $n=|N_T(S)|$. Existe porque $d\le b+1$. Sea M el número de hojas de A no adyacentes a S. Tenemos
\[
 s=\sigma+\ell_A-M=d-1-\ell_B-M,\qquad
 s+1\le n\le d-1-(b-a)-M.                                       \tag{2}
\]
El árbol cruzado tiene lados de tamaños n y s en H y O. Con las letras de [intercambios §1](intercambios.md) las pérdidas e, f y los números de malos r, u son a lo sumo q. Para j vértices de B la suma de los grados en T es a lo sumo $2j+\ell_B-(b-a)-1$, y en A es a lo sumo $2j+\ell_A+(b-a)-1$. Se suma solamente el exceso positivo por encima de dos en cada clase.

* Si $r>0$ se tiene $s>d-q$ y por (2) $\ell_B<q$. Así $f+r+D_B(e-1)<5q<n$.
* Si $u>0$ se tiene $n>d-q$, luego $M+(b-a)<q$. Así $e+u+D_A(f-1)\le4q+\ell_A+(b-a)-1<s$, por $\sigma\ge5q$ y (2).

Entonces se inserta el primer árbol por intercambio. En la segunda fase $m=k-d+1$ altos en total y $L=m-n\ge k-2d+2\ge d+2$ pendientes. Para la cuota interior $m-1$, otra vez $e,r\le q$. Las dos cotas de [intercambios §2](intercambios.md) se cumplen si hay algún malo, porque
\[
 e+D(r)\le3q+\ell-2,\qquad 1+e+r+D(e-1)\le4q+\ell-3,
\]
ambas inferiores a $d+2$ por la hipótesis sobre $\sigma$. Se completa la inserción y luego se añaden las hojas pendientes.

## 3. Si $0<\sigma+q<6q$

Aquí no se requiere acotar cuántos puntos son excepcionales. Se usan sólo los mínimos $k-d-q,d-q,d-q$. Hay al menos $k-2\ell>k-2d-2q$ puntos de N sin ninguna hoja vecina en T. La cuenta un poco más precisa para el cálculo siguiente es
\[
              k-2\ell\ge k-2d-2q\ge k(1/3-1/180).
\]
Marcar todos estos puntos de la clase que más tenga. Hay $c\ge59k/360$ marcados, independientes en T.

Buscamos una zona conexa de N de a lo sumo $w=d-q$ puntos que incluya $\sigma+q$ marcados con todos sus vecinos. Recorrer cíclicamente cada arista de N una vez en cada sentido siguiendo el recorrido doble de un árbol. En una de las apariciones de cada marcado v intercalar $d_N(v)$ repeticiones consecutivas de v inmediatamente después de esa aparición. La longitud P del período resultante es a lo sumo $3(|N|-1)$, porque la suma de los grados marcados es a lo sumo $|N|-1$. Además $P\ge 2(|N|-1)>w$.

Tomar una ventana cíclica de w posiciones. Un marcado v cuenta si su aparición elegida y todas las repeticiones están en ella de manera consecutiva. Cuenta para al menos $w-d_N(v)$ inicios, incluso si esta cota sale negativa. Así la media de los recuentos es al menos
\[
     \frac{cw-(|N|-1)}{P}
       \ge\frac{(59/360)119q-1}{3}\ge6q.
\]
Elegir una ventana suficiente y $\sigma+q$ de sus marcados que cuenten. Los puntos recorridos en la ventana forman un conjunto conexo. Se pueden añadir todos los vecinos de los marcados elegidos sin superar w puntos porque las repeticiones de cada uno dan tantas plazas como su grado. Los marcados elegidos no tienen hojas originales adjuntas.

Situar esta zona en el huésped, poniendo en O exactamente los $\sigma+q$ elegidos y en H los restantes. Cada arista del árbol se realiza por crecimiento, porque no hay aristas entre elegidos, el grado interno en H es al menos w y ambos grados cruzados también. Prolongar después por H todas las no hojas pendientes. No hay obligación de salir de ninguno de los elegidos. El total final en H en esta etapa es
\[
             k-\ell-\sigma-q=k-d-q+1.
\]
Se cumple la cuota interna y toda hoja original tiene padre en H. Esto termina la prueba.

## 4. Limitación

Si $d\ge k/2+q$, los grados cruzados mínimos $d-q$ bastan por sí solos. Se ponen todas las no hojas de B en O y sus vecinos en H, ya que son como mucho $a-1$ y a respectivamente. Siguen fuera de esta prueba en particular el intervalo intermedio entre las dos bandas y los perfiles de pérdidas sin control suficiente.

## 5. Ampliación hasta una banda de anchura 64q

Las mismas conclusiones valen si
\[
                 120q\le d\le k/2-64q.                          \tag{3}
\]
Basta tratar $k/3<d\le k/2-64q$. Cuando $\sigma\ge5q$ no cambia la primera fase del §2. Para la segunda fase de [intercambios §2](intercambios.md), escribamos $J=\sum_{v\in (B\cap N)\setminus S}(d_T(v)-2)$. Ya en (2) se puede tomar la igualdad exacta
\[
 n=d-1-(b-a)-M-J.
\]
Al terminar el cruce faltan los siguientes números de no hojas de cada clase,
\[
 L_B=b-\ell_B-s=b-d+1+M,\qquad
 L_A=a-M-n=b-d+1+J.                                            \tag{4}
\]
En la segunda fórmula, los n ya situados de A incluyen $\ell_A-M$ hojas.

Tomar una extensión mínima imposible como en intercambios. Si sólo hay hijos directos, todos son de B y $L_B\le L-e$ por (4). Así se puede crecer sin intercambio. En el otro caso tomar el penúltimo z, retirar sus hijos y usar su padre p. Entre los $m-1-e-r$ vecinos buenos ocupados de p quedan por lo menos $L_A-1-e-r$ ocupados por puntos móviles de A, pues se descartan a lo sumo n fijos y $L_B$ de B. Esto sigue siendo cierto aunque en la extensión mínima se hayan omitido algunos de estos puntos.

Cualquiera de esos candidatos que falle por usar un vecino de árbol no adyacente a la posición de z lo hace por uno de los a lo sumo $e-1$ lugares de la prueba de intercambio, distintos del propio z. Ese vecino es móvil de B. En efecto todos los posibles vecinos de una no hoja móvil de A en el árbol recortado son de B y no están en S, pues de otro modo ya habría sido puesta en el cruce. Por tanto el número de descartes es a lo sumo $2(e-1)+J$. Por (3) y (4) queda
\[
 L_A-1-e-r-2(e-1)-J=b-d+2-3e-r>0.
\]
Se intercambia y se concluye. No es preciso acotar aquí el grado máximo ni el número de hojas.

Si $0<\sigma+q<6q$, en el recorrido del §3 se dispone de $c\ge(k-2d-2q)/2\ge63q$ marcas y $w=d-q\ge k/3-q\ge 3k/10$, pues $k\ge360q$. Así la media de marcas completas es al menos $(63q\cdot3/10-1)/3$. Este valor es mayor que $6q-1$, y bastan $\sigma+q\le6q-1$. El resto del argumento es el mismo.
