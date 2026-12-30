# Separador de cuatro con lados desiguales

29 de diciembre de 2026 UTC. Extensión de [tres](tres.md) sugerida durante la revisión. [Antecedentes](frontera.md). Antes de probarla contrasté además «Erdős 580 host separated by 4 vertices», «Loebl Komlós Sós small separator vertex cut 4», «median host Liu balanced sides exact numerical 2026». Se mantiene la distinción respecto del [resultado asintótico denso](https://www.sciencedirect.com/science/article/pii/S009589561500088X) y de las verificaciones de órdenes pequeños. Uso el [teorema 1.2 de Liu](https://hexagonmath.org/2612.05424v1) en la forma de tres §1.

**Proposición.** Sea G simple de $2k$ vértices con al menos k altos, de grado al menos k. Si admite una partición $L,S,R$ de tamaños $k-3,4,k-1$ sin aristas de L a R, contiene cualquier árbol T de k vértices.

## 1. Casos de una sola región

Suponer que T falta. Sean $a\le b$ los tamaños de las clases del árbol. Por Liu con una hoja añadida se tienen $a\ge6$ y $2\le\ell\le a-4$ para el número de hojas. Cada alto de L es universal en $L\cup S$ y cada alto de R se pierde a lo sumo dos puntos entre los demás de $R\cup S$. Sean l y r sus números respectivos.

Si $l\ge a$, insertar la clase menor en esos altos y completar. Para $r\ge a$ elegir a altos de R y asignarles la clase menor. Quedan $b+3$ plazas en $R\cup S$ para la mayor. Cada vértice v de la mayor deja de tener a lo sumo $2d_T(v)$ opciones por sus vecinos ya asignados. Hay a lo sumo un v con $2d_T(v)>b+2$, pues la suma de grados menos uno en esa clase es $a-1$. De existir, hacer desde el principio la asignación de la clase menor de modo que v tenga alguna opción. En efecto, alguna plaza de las $b+3$ ve al menos $a-1$ altos de los elegidos, pues hay a lo sumo $2a$ ausencias en total. El grado de v no supera $\ell\le a-4$, por lo que podemos asignar sus vecinos entre esos altos.

Hall vale ahora para un vértice. En un conjunto de f vértices de la clase mayor hay uno de grado a lo sumo $1+(a-1)/f$. Para $2\le f\le b-1$ basta $f(b+1-f)\ge2(a-1)$ por los extremos. Para $f=b$ un fallo exigiría al menos cuatro plazas prohibidas a todos y por ello $4b$ prohibiciones, más de las $2(k-1)$ posibles.

## 2. Preparación de las ramas

Quedan $l,r\le a-1$ y $l+r\ge k-4$. Olvidando altos si hace falta se puede tomar $l+r=k-4$. Así $k=2a+\epsilon$, $0\le\epsilon\le2$, $l,r\ge a-3+\epsilon$. Elegir $s\in S$ con al menos $\lceil r/2\rceil$ vecinos altos de R por promedio. Allí se coloca un centroide de T. Las D ramas de tamaños $m_i$ cumplen $2\le D\le\ell\le a-4$, $\sum m_i=k-1$ y $1\le m_i\le \lfloor k/2\rfloor\le a+1$.

En cada rama cubrir las aristas por la raíz y una clase de menor tamaño de cada componente tras borrar la raíz. En empate evitar la clase del hijo de la raíz. El peso $w_i$ de esta cubierta está entre 1 y $(m_i+1)/2$. Dentro de ella las únicas aristas son de la raíz a algunos hijos. Su número es a lo sumo
$$
 t_i=\min(w_i-1,m_i-2w_i+1),
$$
pues cada hijo seleccionado requiere una diferencia de clases de al menos uno y la suma de las diferencias es $m_i-1-2(w_i-1)$.

## 3. Criterio de reparto

Sea $W=\sum w_i$. Buscamos c ramas que enviar a R con sumas m, w, t de las cantidades anteriores, de modo que
$$
 2c\le r+1,\quad 2\le m\le k-2,\quad W-w\le l,\quad w\le r,\quad
 (t=0\ \text{o}\ c+t\le r-2).                                  \tag{1}
$$
El resto cabe en L pues $k-1-m\le k-3$ y basta situar la cubierta en altos. En R se sitúan las c raíces en altos vecinos de s y sus hijos seleccionados en altos, evitando a lo sumo dos ausencias por padre. Si hay algún hijo así, antes del último quedan al menos tres altos sin usar. Los demás puntos de cubierta se colocan en altos arbitrariamente, pues no tocan a otros puntos de ella.

Para los $j=m-w$ restantes, independientes, se permiten las $k+2-w$ plazas de R y de $S\setminus\{s\}$ que estén libres. Cada punto tiene grado a lo sumo $(a+2)/2$, ya que sólo toca a la clase elegida en su componente, de tamaño a lo sumo $a/2$, y quizá a la raíz. Queda por tanto alguna opción para cada punto. Para f puntos, alguno tiene grado a lo sumo $1+(w-c)/f$ por las $m-c$ aristas entre o dentro de los dos grupos de la rama. Para Hall basta
$$ f(k-w-f)\ge2(w-c),\qquad 2\le f\le j.$$
En 2 se usa $2w\le2r\le k-2$. En j basta $k-m\ge2$ y $j\ge w-c$ pues $2w\le m+c$. El resto se deduce por concavidad.

## 4. Existencia del reparto

Para $a\ge15$ ordenar por $w_i$ decreciente, en empate por $m_i$ decreciente. Tomar el menor prefijo no vacío de peso al menos $u=W-l$. Se tiene
$$
 W\le(k-1+D)/2\le(3a+\epsilon-5)/2,\qquad u\le(a+1-\epsilon)/2.
$$
Con una rama, $w\le(a+2)/2\le r-2$ y $m\ge2$ porque no todas son unitarias. Para $c\ge2$ la media de las primeras $c-1$ es al menos $W/D$, luego
$$c\le1+(u-1)D/W\le1+(a-1)(a-4)/(3a-5)\le(a-3)/2\le r/2.$$
Si $c\ge3$, $w\le\lfloor3(u-1)/2\rfloor\le\lfloor3(a-1)/4\rfloor\le r-2$. Si $c=2$ y $w\ge r-1$, las ramas seleccionadas cubren $m\ge2w-2$ puntos, por lo que $D\le k+3-2w$ y $W\le k+1-w$. Así $u\le r+5-w\le6$, luego $w\le2(u-1)\le10<r-1$, contradicción. Queda $w\le r-2$ siempre y $c+t\le w$. El prefijo no agota las ramas porque $c-1$ ramas no alcanzarían u si $c\ge2$, y la última sola no puede pesar más que l. Así $m\le k-2$ y se cumple (1).

Para $6\le a\le14$ el [programa finito](../../experiments/580/desigual.py) lista todos los perfiles de $D$ pares $(m_i,w_i)$ en orden decreciente con las cotas de §2. En cada llamada el primer tamaño está entre el techo del promedio y el máximo admisible dejando un punto a cada rama restante. Se recorren los pesos enteros permitidos y las posibilidades de l y r con la suma indicada. Se ensayan todas las subfamilias no vacías hasta satisfacer (1). Para a de 6 a 14 se comprueban respectivamente 51, 620, 2797, 9197, 25110, 62233, 143302, 314979 y 665521 casos. Los únicos dos fallos abstractos son $k=12,l=5,r=3$ con pares $(6,2),(5,2)$ o $(6,3),(5,2)$. Pero $a=6$ fuerza exactamente dos hojas, luego T es un camino y la rama de tamaño cinco tiene peso tres. Esto termina la prueba.
