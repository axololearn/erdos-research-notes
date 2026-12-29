# Todas las capas interiores en una oreja

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Por una oreja de un polígono convexo se entiende el triángulo de un vértice con sus dos vecinos. Todos los conjuntos están en posición general.

## 1. Equivalencia proyectiva

Sea $m\ge2$. En un conjunto sin $m+2$ en posición convexa son equivalentes las condiciones siguientes.

1. Tras un cambio proyectivo que conserva el tipo de orden, se tienen primero por abscisa los puntos de una m-copa P y todos los demás puntos, al menos uno, la prolongan por la derecha.
2. La envolvente tiene exactamente $m+1$ vértices y todos los puntos interiores están dentro de la misma oreja.

En efecto, en el primer caso sean $p_1,\ldots,p_m$ los puntos de P, E el resto y z el último punto de E. Los puntos de P seguidos de z forman una copa, así que son extremos de su propia envolvente. Para cada $q\in E$ anterior a z, [el criterio de prolongación](prolongaciones.md) aplicado a qz sitúa a $p_1$ por encima de esa recta y a $p_m$ por debajo. Esto equivale a que q está por debajo de $p_1z$ y por encima de $p_mz$, pues $q<z$ por abscisa. Como q prolonga la copa está por encima de $p_1p_m$. Queda estrictamente dentro del triángulo $p_1p_mz$. Éste es el de la oreja en z.

A la inversa, orientar la envolvente en sentido antihorario y nombrar sus vértices $p_1,\ldots,p_m,z$ con la oreja en z. Por una afinidad positiva tomar $p_1=(0,0)$, $p_m=(1,0)$ y $z=(0,1)$. Los demás vértices tienen $x>0$ e $y<0$, y sus pendientes $y/x$ crecen estrictamente según su orden. Los interiores tienen $x,y>0$ y $x+y<1$. Usar
$$
                 X=\frac{y-\epsilon}{x+\epsilon^2},
       \qquad    Y=\frac{1}{x+\epsilon^2}.
$$
La transformación homogénea tiene determinante uno y los denominadores son positivos. Las orientaciones se conservan y por tanto también la convexidad de todo subconjunto. Cuando $\epsilon$ tiende a cero por valores positivos, las abscisas extremas de $p_1,z$ tienden respectivamente a menos y más infinito. Los demás puntos tienden en X a sus pendientes vistas desde $p_1$, todas distintas por posición general. Se obtiene el orden pedido para $\epsilon$ suficientemente pequeño. Las ternas de dos puntos de P en orden creciente y un interior tienen signo positivo, ya que todo el triángulo de la oreja está en el semiplano cerrado de z respecto de la cuerda de esos dos puntos y los interiores caen estrictamente en ese lado. También son positivas las ternas de P en orden y las que acaban en z. Esto prueba el primer enunciado.

La restricción a veintiocho prolongaciones en un contraejemplo de 33 puntos es pues exactamente la de una envolvente hexagonal con sus 27 interiores en una sola oreja. Por [perfil](perfil.md), existen 32 puntos sin heptágono con 26 interiores en una oreja de un hexágono. La equivalencia es en papel.

## 2. Restricción con dos orejas adyacentes

**Proposición asistida.** Supongamos que 33 puntos en posición general tienen envolvente hexagonal y todos sus interiores están simultáneamente en dos orejas adyacentes. Si no tienen siete en posición convexa, existen tres interiores tales que las tres rectas que determinan por parejas evitan el segmento común a las dos orejas, esto es, el lado del hexágono que tienen en común.

Escribimos la envolvente como en §1, con $m=5$ y las orejas en z y $p_5$. Por §1 los puntos quedan en orden de abscisa P, los 27 interiores I y por último z. Las condiciones de lado respecto de una recta se conservan por el cambio, y una recta por dos interiores corta el segmento si y sólo si sus extremos están en lados opuestos. La segunda oreja impone $[p_4,i,z]>0$ para cada interior i. Aquí los corchetes son el determinante de orientación. De hecho i está del mismo lado de $p_4z$ que $p_5$.

Para $i<j$ en I llamar Y a la pareja si $[i,j,z]>0$, y X si el signo es negativo. Por [prolongaciones](prolongaciones.md), $[p_5,i,j]<0$, así que X equivale a que la recta evita el lado $p_5z$. Las parejas X son las inversiones relativas al orden angular desde z. En particular si ij y jk son X también lo es ik, pues desde z todos los puntos están en un mismo semiplano y ese orden es transitivo.

En caso de fallo de la proposición, una cadena de parejas X consecutivas tiene como máximo dos puntos. Asignar a i el número $d_i$ de puntos de la mayor de esas cadenas terminada en i. Entonces $1\le d_i\le2$ y cada pareja X hace crecer este número estrictamente.

## 3. Catorce formas y dos niveles

En $E=I\cup\{z\}$ usar los rangos O y W de [prolongaciones](prolongaciones.md). Para cada pareja Y de I se tiene $O_{ij}\ge2$ al añadir z y $O_{ij}+W_{ij}\le5$. Asociarle la celda
$$
                    (O_{ij}-1,W_{ij})
              \quad\text{en}\quad
        \{(u,v):u,v\ge1,\ u+v\le4\}.
$$
Sea $D_i$ el conjunto de las celdas de parejas Y que empiezan en i, junto con todas las celdas menores o iguales en ambas coordenadas. Sus alturas de columna son una terna no creciente acotada por $(3,2,1)$, con catorce posibilidades incluida la vacía.

Para ij de tipo Y se tiene $D_i\not\subseteq D_j$. En efecto si $(u,v)\in D_j$, hay una pareja jk con rangos al menos $u+1,v$. Según el signo de ijk, o bien $O_{ij}\ge u+2$ o bien $W_{ij}\ge v+1$. Por ello $D_j$ no contiene la propia celda de ij. Es la inyección por ideales de [Moshkovitz y Shapira](frontera.md) restringida a estas parejas. Por tanto los 27 puntos tienen 27 tipos distintos $(d_i,D_i)$ de 28 disponibles, y sólo puede faltar uno.

## 4. Exclusión finita

El [generador](../../experiments/107/orejas.py) indexa E de 0 a 27, con z en 27, y usa estas cláusulas. Sólo hace falta que toda configuración geométrica que incumpla el enunciado dé una asignación que las satisfaga.

* Las variables de ternas de E son verdaderas para signo positivo. Las variables row expresan que O o W, en ese orden, llegan a una longitud dada en aristas. Se exige longitud uno, monotonicidad, suma de rangos a lo sumo cinco y prolongación hacia la izquierda según el signo de ijk. Además, si el signo es positivo, $O_{ik}\ge O_{jk}$ y $W_{jk}\ge W_{ik}$ porque la pendiente ik es menor que jk, y análogamente con ambos rangos permutados en el caso negativo.
* Las variables f representan $[p_t,i,j]>0$, equivalente a $a_{ij}\ge t$. Se impone $W_{ij}\le a_{ij}\le5-O_{ij}$ y la condición de la segunda oreja del §2. Para cada cuaterna de E y las formadas por $p_t$ y una terna de E con $2\le t\le4$, los cuatro signos en orden lexicográfico no pueden alternar sobre tres posiciones, por la [regla de los cuatro signos](triangulo.md).
* Las variables chain registran las cadenas entre extremos fijos. Para cada selección de intermedios se impone su existencia si todos los signos consecutivos son los correctos. Se excluyen una copa y un arco de tres y cuatro aristas, en cualquier orden, con los mismos extremos. Se juntarían en un heptágono porque los interiores de ambas cadenas quedan en lados opuestos de la cuerda.
* Las variables d codifican cotas inferiores de $d_i$ y las shape codifican celdas de $D_i$. Se impone el cierre hacia abajo, una terna de alturas por punto y las implicaciones de §3 para parejas Y. Las variables st expresan el tipo y las missing los tipos ausentes. Se prohíben tipos repetidos y dos ausentes simultáneos.

Para reproducir con CaDiCaL 3.0.1 y C++17, desde la raíz y con aserciones activadas, se puede pasar la traza textual directamente al [lector RUP](../../experiments/107/rup.cpp) de [triángulo §3](triangulo.md).

~~~sh
mkdir -p work/107
python3 experiments/107/orejas.py > work/107/orejas.cnf
c++ -O3 -std=c++17 experiments/107/rup.cpp -o work/107/rup
cadical -q --lrat --no-binary work/107/orejas.cnf - | work/107/rup work/107/orejas.cnf /dev/stdin
~~~

La fórmula tiene 13 375 variables, 616 942 cláusulas y SHA-256 `d72c51fbdf6f9822a48cff9ffa1f27b7627a73bdcb4b0656d23f6dc45a237add`. Se obtuvo UNSAT y se comprobó la traza hasta la cláusula vacía 1 573 676. El lector se detiene en la contradicción, sin requerir lo que siga en la salida. No se formalizó en Lean. El resultado deja abiertos los casos en que sólo hay una oreja o en que sí existe el trío de interiores de la proposición.

## 5. Basta una oreja

**Refuerzo.** Si los 27 interiores del hexágono están en una sola oreja de vértice z y no hay heptágono, para **cada** uno de los dos lados del hexágono que inciden en z hay una terna de interiores cuyas tres rectas de parejas evitan ese lado. Las ternas pueden ser distintas.

Para el lado $p_5z$ repetir §§2–4 omitiendo las 27 condiciones $[p_4,i,z]>0$. Ningún otro paso emplea la segunda oreja. El significado de X se conserva porque $[p_5,i,j]<0$ procede del criterio de prolongación. Para el otro lado reflejar el plano y cambiar el orden en que se nombran los vértices. En particular, cada recta de interiores separa a $p_1$ de $p_5$, por lo que corta exactamente uno de esos dos lados.

El [mismo programa](../../experiments/107/orejas.py) con la opción `--una` elimina precisamente esas cláusulas. La fórmula tiene 13 375 variables y 616 915 cláusulas, con SHA-256 `90511434041af47efbf52a04c9f03a49faa3442750dc06b44efc5c221a15cc3d`. CaDiCaL declaró UNSAT. En esta ejecución la traza original no pasa el lector RUP estricto. Entre las referencias de la cláusula 935774 aparece la 935519 ya satisfecha. El [filtro](../../experiments/107/filtra.cpp) recorre las pistas de cada cláusula y emite sólo pasos de propagación efectiva hasta conflicto. No es necesario confiar en él, pues la salida se sometió de nuevo al lector estricto, que exige la contradicción en cada paso usando sólo cláusulas previas y comprobó la cláusula vacía 1 284 058.

~~~sh
python3 experiments/107/orejas.py --una > work/107/una.cnf
cadical -q --lrat --no-binary work/107/una.cnf work/107/una.lrat
c++ -O3 -std=c++17 -Wall -Wextra experiments/107/filtra.cpp -o work/107/filtra
work/107/filtra work/107/una.cnf work/107/una.lrat | work/107/rup work/107/una.cnf /dev/stdin
~~~

Esta restricción es necesaria en un supuesto contraejemplo de una oreja. No excluye la presencia de ambos tríos.
