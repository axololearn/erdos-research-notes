# El tamaño de la recta que conecta dos ramas de un haz necesita rango alto

29 de diciembre de 2026 UTC. Resultado parcial sobre [Erdős 734](https://erdosproblemaday.com/problem/734), sin imponer campo, coordenadas, simetría ni plantillas. La cuestión general queda abierta. La [revisión independiente de otra IA](../review-734-8.md) no halló fallos. Sin revisión humana ni formalización.

## Enunciado

En un conjunto X de n puntos, las rectas son subconjuntos de tamaños entre dos y n−1 y cada par de puntos distintos está en una única recta. Escribir $q=\sqrt n$. Suponer que el número b de rectas es $O(n)$ y que la mayor recta tiene tamaño $O(q)$. Estas dos propiedades se deducen de la cota pedida en el problema, como se verifica al final.

Elegir cualesquiera valores reales $c_L\in[-1,1]$ para las rectas. Llamar $\mu$ a la media de $c_{xy}$ sobre todos los pares ordenados de puntos distintos, donde el subíndice xy denota la recta de x e y. Una observación es una terna ordenada no colineal $(p,x,y)$ uniforme. El punto p define un haz, la familia de rectas que pasan por él. Las ramas $A=px$ y $B=py$ son distintas.

Para cada p y cada pareja ordenada de ramas distintas A y B se permite **una matriz diferente** W de filas $A\setminus\{p\}$ y columnas $B\setminus\{p\}$. Puede elegirse después de conocer el diseño y todos los valores. Sea $W(p,x,y)$ la entrada correspondiente. Si las matrices tienen rango real a lo sumo r, con $r\ge1$, entonces
$$
 |\mathbb E[(c_{xy}-\mu)W(p,x,y)]|
 \ll (r/q)^{1/4}\left(\mathbb E |W|^2\right)^{1/2}. \tag{1}
$$
Las constantes sólo dependen de las dos cotas de tamaño de la primera frase. Se puede tomar valor absoluto por separado en la suma sobre cada matriz antes de promediar, pues multiplicar una matriz por un signo no cambia su rango.

**Consecuencias.** Si cada cardinalidad aparece $O(q)$ veces, se puede elegir un umbral t tal que al codificar $c_L=1$ para $|L|\ge t$ y $c_L=-1$ en otro caso, $|\mu|=O(1/q)$. En efecto, la masa de cada tamaño en la ley de xy es $O(q^3/n^2)=O(1/q)$. Para cualquier colección de predicciones con entradas en $\{-1,1\}$ de rango a lo sumo r por matriz, la fracción de aciertos es a lo sumo
$$
 \tfrac12+O((r/q)^{1/4}).
$$
En particular se necesita rango de orden q para ganar una constante. Es rango real del predictor binario, no rango de signos de un umbral aplicado posteriormente.

También se puede usar la longitud $|L|/q$ después de reescalar por una constante fija. Si el predictor es $\mu+W$, su error cuadrático medio no mejora el de $\mu$ en más de $O((r/q)^{1/2})$, al expandir el cuadrado y completar cuadrados usando (1). Se admite la predicción óptima separada en cada haz y rama. En particular, si $r=o(q)$, la mejora óptima sobre la constante tiende a cero para todos salvo $o(n)$ puntos p. Para esta última afirmación se aplica Markov a la mejora no negativa, pues $W=0$ es elegible en cada matriz y por cada p hay $(1-o(1))n^2$ ternas admisibles uniformemente. En efecto, se excluyen a lo sumo $O(q)n$ pares por las ramas del haz.

El antecedente de [López Sanz sobre rangos de tablas](https://github.com/llopez-s/erdos-734-incidence-bounds/tree/main/block-tables) usa, para cada bloque, los conteos de sus puntos frente a dos particiones de todo X. Aquí la matriz tiene un valor por pareja de puntos de dos ramas concretas, dado por una tercera recta.

## Demostración

El número de observaciones es
$$
 T=\sum_{x\ne y}(n-|xy|)=n^3+O(q^5).
$$
Escribir $d_x$ para el número de rectas por x. Retirar de las posibles filas y columnas de las matrices los puntos de grado mayor que $2\sqrt b$, llamados pesados. Si son h y suman S incidencias, contar los pares de esos puntos por recta y aplicar Cauchy da
$$
 S^2\le b(S+h(h-1))\le bS+S^2/4.
$$
Por tanto $S=O(b)$ y $h=O(q)$. Las observaciones con x o y pesado tienen proporción $O(1/q)$, y su contribución a (1) está acotada por $O(q^{-1/2})(\mathbb E |W|^2)^{1/2}$. No se excluye a p como punto base.

Sea Y el conjunto de puntos restantes. Sobre Y consideremos la matriz simétrica $K(x,y)=c_{xy}-\mu$ con cero en la diagonal. Vamos a probar, usando normas de conteo,
$$
 \operatorname{tr}(K^4)=O(q^7). \tag{2}
$$
Si N es la matriz de incidencia de los puntos de Y con todas las rectas, $NN^*=J+\operatorname{diag}(d_x-1)$, donde J es la matriz de unos. Sea P la proyección perpendicular a las constantes de Y. Entonces $\|PN\|_{\rm op}\ll\sqrt q$ y $\|N\|_{\rm op}\ll q$. Además
$$
 K=N\operatorname{diag}(c_L-\mu)N^*-D
$$
con D diagonal de norma $O(q)$ por la cota de grados en Y. Resulta $\|PK\|_{\rm op}=O(q^{3/2})$, y por simetría lo mismo para KP. Si $Q=I-P$, la norma de QKQ es el valor absoluto de la suma de todas las entradas de K dividida por $|Y|$. La suma original sobre X era cero y se borraron $O(q^3)$ entradas acotadas, así que esta norma es $O(q)$. De $K=PK+QKP+QKQ$ se deduce $\|K\|_{\rm op}\ll q^{3/2}$. Su norma de Frobenius al cuadrado es $O(q^4)$, lo que prueba (2).

Para dos rectas cualesquiera A y B, sea $K_{AB}$ la restricción a las filas de $A\cap Y$ y columnas de $B\cap Y$. Para una matriz U, escribir $S_4(U)=\operatorname{tr}((UU^*)^2)$. La identidad decisiva es
$$
 \sum_{A,B} S_4(K_{AB})=\operatorname{tr}(K^4)+O(q^7). \tag{3}
$$
En efecto, al desarrollar la izquierda el término $K_{xy}K_{x'y}K_{x'y'}K_{xy'}$ se multiplica por el número de rectas por x y x' y por el número de rectas por y e y'. Para índices distintos dentro de cada pareja ambos factores son uno. Si sólo coincide una pareja, hay a lo sumo $O(n^3)$ términos con coeficiente $O(q)$. Si coinciden ambas hay $O(n^2)$ con coeficiente $O(q^2)$. Las entradas son acotadas. Ésta es la única estimación combinatoria de cuarto momento necesaria.

Cada pareja ordenada de rectas distintas que se cruzan corresponde a un único punto base. Su submatriz $K_g$ para la observación excluye además a p. Quitar filas y columnas no aumenta $S_4$, por contracción de los valores singulares bajo proyecciones ortogonales. Como $S_4$ es no negativo, (2) y (3) dan $\sum_g S_4(K_g)\ll q^7$. Hay a lo sumo $b^2=O(q^4)$ matrices.

Sea $W_g$ la submatriz del predictor para esa pareja de ramas. Proyectar $K_g$ al espacio de columnas de $W_g$ y aplicar Cauchy en las componentes singulares da
$$
 |\langle K_g,W_g\rangle|\le \|W_g\|_F r^{1/4}S_4(K_g)^{1/4}.
$$
En detalle, para la proyección ortogonal R sobre aquel espacio,
$\|RK_g\|_F^2=\operatorname{tr}(R K_gK_g^*)\le\sqrt r\,S_4(K_g)^{1/2}$.
Sumando y volviendo a aplicar Cauchy dos veces queda
$$
 \sum_g |\langle K_g,W_g\rangle|
 \ll (T\mathbb E|W|^2)^{1/2}\,r^{1/4}\, b^{1/2}(q^7)^{1/4}.
$$
Dividir por $T\asymp q^6$ y sumar los errores de puntos pesados prueba (1).

## Paso desde la pregunta original

Bajo $M\le Cq$ hay $O_C(n)$ rectas de tamaño hasta $\lceil q\rceil$, y las mayores también son $O(n)$ por recuento de pares. El número de incidencias I satisface $I^2\le b(n(n-1)+I)$, luego $I=O_C(q^3)$. Para una recta de tamaño $n-m\ge n/2$, al menos $m(n+1-2m)$ pares entre esa recta y su exterior son bloques de tamaño dos. En efecto, cada otro bloque que la toque y contenga $j\ge2$ puntos fuera aporta j pares cruzados y consume $j(j-1)\ge j$ pares exteriores ordenados. El mínimo de la expresión en $1\le m\le n/2$ es al menos $n/2$, imposible para n grande. Para cualquier recta de tamaño $k<n/2$, cada punto exterior pertenece a k rectas distintas que la tocan, así que $k(n-k)\le I$ y $k=O_C(q)$. Véase también [Davis, recuento de incidencias](https://itsdavis.com/solved-conjectures/results/erdos-block-size-multiplicity/profiles/).

## Límite

No se demuestra que un diseño abstracto deba admitir un predictor de rango pequeño. La condición de baja complejidad que (1) excluye es una restricción verdadera sobre posibles construcciones, no una solución del problema general.
