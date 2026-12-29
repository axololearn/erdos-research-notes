# Dimensión de los vecindarios y coloración por diferencias geométricas

29 de diciembre de 2026 UTC. Resultado para la [versión propia bipartita del 810](fuentes.md). El enunciado de Erdős no impone dimensión acotada.

## 1. Dependencia en la dimensión

Sea $D_r(n)$ la mayor densidad de una matriz de orden n con coloración propia de las entradas presentes en a lo sumo n colores, en la que todo rectángulo lleno es multicolor y los vecindarios de las filas tienen dimensión de Vapnik–Chervonenkis a lo sumo r. Esto último significa que no hay $r+1$ columnas sobre las que aparezcan todos los patrones binarios. Para $1\le r\le\sqrt{\log n}$ y n suficientemente grande hay constantes absolutas positivas c y C tales que
$$
                   n^{-C/r}\le D_r(n)\le n^{-c/r}.                    \tag{1}
$$
Más precisamente hay una cota superior $C_1 n^{-1/(2r+1)}$ sin restricción sobre r positivo. Para $r\ge2$ y $n^{1/(r-1)}\ge4$ hay una cota inferior
$$
              \frac{4^{-2(r-1)}}{r}\,n^{-2/(r-1)}.
$$
Para $r=1$ se conoce [la constante](laminar.md).

En la densidad de [las coronas delgadas](coronas.md) la dimensión mínima posible es de orden $\sqrt{\log n}$. Es decir, para cualquier constante positiva suficientemente pequeña a, la menor dimensión que permite
$$
        a(\log n)^{1/4}\exp(-2\sqrt{\log(4/3)\log n})
$$
como densidad o más es $\Theta(\sqrt{\log n})$.

## 2. Aproximación por unos pocos tipos de fila

Sean m filas y n columnas con q colores. Supongamos que podemos cambiar a lo sumo una fracción $\eta$ de las $mn$ entradas del soporte para obtener una matriz con a lo sumo K filas distintas. La densidad $\rho$ original satisface
$$
      \rho\le \eta+\sqrt{2\eta q/n}+qK/(mn).                            \tag{2}
$$
En efecto, para cada fila de la lista de K tomar un rectángulo de filas que usan ese modelo y columnas aceptadas por él. En cada uno con u filas, v columnas, e entradas originales presentes y f ausentes, la [cuenta rectangular](comunicacion.md#2-un-rectángulo-con-errores) con q colores da
$$
                 2 q f\ge (e-q)_+ v .
$$
Omitir los de tamaño cero. Con $x=(e-q)_+$ se tiene $xv\ge x^2/u$ y $\sum u\le m$. Cauchy–Schwarz da
$$
           2q\eta mn\ge\sum xv\ge (\sum x)^2/m .
$$
Como $\sum x\ge(\rho-\eta)mn-Kq$, sigue (2).

Por el [teorema de empaquetamiento de Haussler](https://www.cs.columbia.edu/~djhsu/coms4995-s20/haussler-packing.pdf#page=2), un conjunto de filas de dimensión VC a lo sumo r y distancias de Hamming dos a dos mayores que $\eta n$ tiene cardinal a lo sumo $(A/\eta)^r$ con A absoluta si $r\ge1$ y $0<\eta\le1$. Un conjunto maximal así proporciona los K modelos, asignando cada fila a uno a distancia a lo sumo $\eta n$. Para $m=n=q$ y $\rho>0$ poner $\eta=\rho^2/32$. Por (2),
$$
                   \rho/2\le K/n\le (32A/\rho^2)^r/n .
$$
Se obtiene la cota superior indicada. Incluso para $1\le r\le\sqrt{\log n}$ la constante multiplicativa se absorbe en el exponente como en (1). La desigualdad implica también la necesidad de orden $\sqrt{\log n}$ en el último enunciado del §1.

## 3. Esferas discretas

Sea $s=r-1\ge1$, $b=\lfloor n^{1/s}/2\rfloor$. Tomar como filas y columnas los puntos de $\{1,\ldots,b\}^s$ y como colores las diferencias $z=y-x$ de la columna y la fila. Hay a lo sumo $(2b-1)^s\le n$ colores. Elegir una distancia al cuadrado entre 0 y $s(b-1)^2$ que reciba el mayor número de parejas y conservar sólo éstas. Hay al menos $b^{2s}/(r b^2)$ entradas. Dados dos pares $(x,x+z),(x+v,x+v+z)$ con $v\ne0$, las diferencias de las cruzadas son $z+v$ y $z-v$. No pueden tener ambas la misma norma que z porque
$$
             \|z+v\|^2+\|z-v\|^2=2\|z\|^2+2\|v\|^2 .
$$
La coloración es propia y cumple la condición en rectángulos. Completar con filas y columnas vacías. Usando $n^{1/s}/4\le b\le n^{1/s}$ se obtiene la cota inferior del §1.

Para ver la dimensión, levantar y al vector $(y,\|y\|^2,1)$ de $s+2$ coordenadas. Cada esfera es el conjunto de ceros de una forma lineal no nula sobre esos vectores. Si se realizan todos los patrones en k columnas no vacías, para cada columna hay una esfera que contiene a las demás pero no a ella. Para $k\ge2$ se deduce independencia lineal de los k vectores. El patrón completo obliga a que estén en un hiperplano, luego $k\le s+1$. Las filas agregadas sólo dan el patrón vacío y las columnas vacías no pueden formar parte de una lista con todos los patrones. Para $r\le\sqrt{\log n}$ la pérdida $O(r)$ en el logaritmo se absorbe en $O((\log n)/r)$. Esto prueba la otra mitad de (1).

## 4. Coronas

En la [construcción con coronas](coronas.md#1-paso-de-volumen-a-grafo) se toman puntos x e y en dimensión d y la condición es que $\|y-x\|^2$ pertenezca a un intervalo fijo. La clase lateral del color es automática una vez fijados ambos extremos en sus respectivas clases. La dimensión VC de las filas es $O(d)$, pues la condición equivale a dos semiespacios sobre los puntos levantados en $d+2$ coordenadas. Para detallar el recuento, las formas lineales con desigualdad no estricta en h coordenadas tienen dimensión a lo sumo h. Una dependencia lineal no nula permite pedir el patrón de signos no negativos en los coeficientes positivos y estrictamente negativos en los negativos, cambiando antes el signo de la dependencia para que exista un coeficiente negativo. El producto escalar con la dependencia sería positivo. El [lema de Sauer y Shelah](https://www.cs.columbia.edu/~djhsu/coms4995-s20/haussler-packing.pdf#page=2) da a lo sumo $\sum_{i=0}^h\binom{k}{i}\le(ek/h)^h$ patrones en $k\ge h$ puntos. Para la intersección de dos semiespacios se eleva al cuadrado y se permite otro patrón vacío por las filas aisladas. Con $k=16h$ esto ya es menor que $2^k$. Como $d=O(\sqrt{\log n})$ en la elección final de coronas, se obtiene la suficiencia.
