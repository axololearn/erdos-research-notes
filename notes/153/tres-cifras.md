# Tres cifras cuadráticas fijas no bastan para proteger la altura de producto

29 de diciembre de 2026 UTC. Obstrucción completa para una familia digital propuesta como refutación de [Erdős 153](https://erdosproblemaday.com/problem/153). Se permiten todos los términos lineales en los controles, incluso si las derivadas no pierden rango en ningún punto.

Con [lectura adversarial de otra IA](../review-153-21.md).

## Enunciado

Sea p un primo que tiende a infinito. En la caja de entradas $x=(u,v)\in\{0,\ldots,p-1\}^2$ considerar las cuatro cifras
$$
 [P_1(x)]_p,\quad [P_2(x)]_p,\quad [P_3(x)]_p,\qquad
 T(x)=\left\lfloor\frac{uv+au+bv+c_p}{p}\right\rfloor .
$$
Los corchetes son representantes entre cero y $p-1$. Los polinomios $P_j$ son de grado total a lo sumo dos con coeficientes enteros **fijos**, a y b enteros fijos y $c_p$ entero arbitrario. Cada etiqueta es una combinación lineal entera de las cifras con pesos arbitrarios comunes a las entradas, más un término que toma un número acotado de valores. No se exige que el valor de la etiqueta determine las cifras.

**Proposición.** Todo conjunto de Sidon contenido en las etiquetas tiene tamaño $o(p^2)$. Por tanto tampoco basta una cantidad acotada de estas reglas para obtener orden $p^2$ de marcas de Sidon. Se puede elegir una regla por marca y una sola entrada por etiqueta usada.

Suponer, en contra, que una selección X de densidad al menos $\alpha>0$ da etiquetas distintas de Sidon. Sea $Q_j$ la parte homogénea de grado dos de $P_j$. Trabajar primero sobre los racionales y escribir r para la dimensión del espacio generado por las tres $Q_j$.

## Desplazamientos cortos

Si para algún vector entero no nulo w la aplicación lineal
$$
 x\longmapsto\big(\partial_w Q_1(x),\partial_w Q_2(x),\partial_w Q_3(x)\big)            \tag{1}
$$
tiene rango a lo sumo uno, es imposible tal X. En efecto hay $\gg p^2$ parejas $x,x+hw$ en X con un mismo h positivo acotado en función de $\alpha$. Para verlo, considerar $X+jw$ para $0\le j\le J$ con $(J+1)\alpha>2$. Están en una caja de tamaño $p^2+O_{J,w}(p)$, de modo que alguna intersección de dos trasladados tiene el tamaño requerido.

Sobre esas parejas, las tres diferencias de residuos tienen a lo sumo p valores conjuntos módulo p porque su parte lineal en x es h veces (1), de rango a lo sumo uno también módulo p. Al tomar diferencias de representantes hay a lo sumo ocho levantamientos por valor conjunto. Las diferencias de T son acotadas, pues el numerador cambia en $O_{h,w,a,b}(p)$, y el término adicional de color tiene una cantidad acotada de diferencias. En total sólo hay $O(p)$ diferencias enteras de las etiquetas en las parejas consideradas. Esto contradice la unicidad de diferencias no nulas.

En particular queda excluido $r\le1$. Podemos suponer que (1) tiene rango dos para cada dirección racional no nula, limpiando denominadores.

## Rango dos

Tras permutar, sean $Q_1,Q_2$ independientes y $Q_3=\lambda Q_1+\mu Q_2$. Entonces $P_3-\lambda P_1-\mu P_2$ es afín. Escoger $w\in\mathbb Z^2$ no nulo que anule su parte lineal. Como (1) tiene rango dos y su tercera fila depende de las dos primeras, se puede resolver de manera única sobre los racionales
$$
 \partial_w P_1(c)=\partial_w P_2(c)=0.
$$
Por la elección de w también $\partial_w P_3(c)=0$. Para p suficientemente grande se reducen el centro y los coeficientes módulo p sin problemas de denominadores. El [lema de una dirección común](direccion.md) se aplica con $H(u,v)=uv$, dirección w y centro c. Su condición de proyección se cumple por ser c un vector racional fijo. Esto contradice la densidad de X.

## Rango tres

Ahora $uv$ es combinación racional de las $Q_j$. Por tanto hay una combinación racional fija de los $P_j$ de la forma
$$
 G(u,v)=uv+\lambda u+\mu v+\nu .
$$
El número de valores de G en la caja es $o(p^2)$. En efecto, si q limpia los denominadores se tiene
$$
 q^2G=(qu+q\mu)(qv+q\lambda)+q^2(\nu-\lambda\mu).
$$
Los factores son enteros de valor absoluto $O(p)$. Basta el [teorema de la tabla de multiplicar de Erdős](https://ecroot.math.gatech.edu/3225/erdos_mult.pdf#page=1) para los factores positivos, añadiendo el cero y ambos signos.

Para cada valor de G hay sólo una cantidad acotada de valores de T, porque $uv+au+bv-G=O(p)$ en toda la caja y $c_p$ es común. Partir X en clases de $(G,T)$, en número $m=o(p^2)$. Si dos entradas están en la misma clase, las tres diferencias de controles módulo p satisfacen la relación lineal homogénea no trivial dada por G, salvo a lo sumo los primos finitos de los denominadores o que anulan todos sus coeficientes. De nuevo hay a lo sumo ocho levantamientos por terna modular, y la cifra T tiene diferencia cero. El término de color sólo cuesta un factor acotado. El número total de diferencias de etiquetas posibles entre entradas de una misma clase, considerando todas las clases conjuntamente, es por tanto $O(p^2)$.

En cambio, por Cauchy hay al menos $|X|^2/m-|X|$ parejas ordenadas distintas dentro de clases, una cantidad cuyo cociente entre $p^2$ diverge. Por inyectividad de la selección y la condición de Sidon sus diferencias tendrían que ser todas distintas. Esto excluye el último caso.

## Una prueba breve del único hecho sobre productos

Para ver que hay $o(N^2)$ productos distintos de dos enteros de 1 a N, fijar una lista de primos de suma de inversos D arbitrariamente grande, como en [la prueba de dirección](direccion.md). En los enteros hasta N y hasta $N^2$ el número de primos de la lista que dividen al entero tiene media $D+o(1)$ y segundo momento de la desviación respecto de D a lo sumo $D+o(1)$. Así, salvo fracción $O(1/D)+o(1)$, un factor tiene al menos $7D/8$ divisores de la lista y un entero hasta $N^2$ tiene menos de $3D/2$. El número medio de primos de la lista que dividen ambos factores, al elegir éstos de forma independiente entre 1 y N, está acotado por $\sum_{r\ge2}r^{-2}$. Salvo fracción $O(1/D)$ de parejas, se comparten a lo sumo $D/4$ de esos primos. Fuera de las excepciones, el producto tiene al menos $3D/2$ divisores de la lista. Los productos excepcionales por los factores se acotan por el número de parejas excepcionales y los demás por la cantidad de enteros excepcionales hasta $N^2$. Hacer tender primero N y después D a infinito da la afirmación.

## Límites

La prueba no cubre controles con coeficientes enteros que crecen sin restricción con p. Tampoco excluye funciones no cuadráticas en las cifras bajas ni otra elección de altura. En particular no resuelve el problema de los huecos fuera de esta familia.
