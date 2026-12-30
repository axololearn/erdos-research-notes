# Dos caminos con las mismas posiciones inicial y final

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Sea $p=2m+1$ primo. Sean $B$ seis residuos distintos no nulos de suma cero sin parejas de opuestos. Esta nota reduce la construcción de un ciclo para $\mathbb F_p^*\setminus B$ a un problema suficiente en un intervalo de enteros.

## 1. Dilataciones simultáneas

Si $p\ge251$ se puede multiplicar por un mismo residuo no nulo de modo que los representantes centrados $b_i$ tengan suma entera cero y
$$
                D=\max_i|b_i|\le3p/8.
$$
Si $p\ge503$ hay, posiblemente con otro múltiplo, representantes de suma entera cero con
$$
                S=\sum_{b_i>0} b_i\le m-1.
$$
En el segundo caso también $D\le m-1$, pues S es el valor absoluto de la suma de las entradas negativas. No se impone que haya tres entradas de cada signo.

Escribir los residuos iniciales como $a_i$. En cinco coordenadas tomar el retículo de los vectores enteros tales que para algún t se tenga $x_i\equiv t a_i\pmod p$ en las cinco. Su índice es $p^4$ por la imagen de dimensión uno módulo p. Completar con $x_6=-\sum_{i=1}^5 x_i$, automáticamente congruente con $t a_6$.

Para la primera afirmación usar el cuerpo centralmente simétrico $|x_i|\le R$ para las seis coordenadas. Su volumen en las cinco primeras es $(2R)^5\cdot11/20$. En efecto, tras reescalar el cubo a $[0,1]^5$ queda la condición de que la suma esté entre dos y tres. Restando volúmenes de símplices y corrigiendo los topes individuales por inclusión-exclusión se obtiene $(3^5-6\cdot2^5+15)/5!=11/20$. Con $R=3p/8$ el volumen supera $2^5 p^4$ ya desde $p=251$.

Para la segunda usar las dos desigualdades convexas
$$
 \sum_{i=1}^5\max(x_i,0)\le R,\qquad
 \sum_{i=1}^5\max(-x_i,0)\le R.
$$
La mayor de ambas sumas es la suma positiva al incluir la sexta coordenada. Por ortantes el volumen es
$$
  R^5\sum_{j=0}^5\frac{\binom5j}{j!(5-j)!}
       =R^5\binom{10}5/5!=21 R^5/10.
$$
Para $R=(p-3)/2$ supera $2^5p^4$ desde $p=503$, porque $p(1-3/p)^5$ es creciente allí y $21\cdot250^5>320\cdot503^4$.

En cada caso el teorema de Minkowski sobre cuerpos convexos da un vector no nulo. Como cada coordenada tiene valor absoluto menor que $p/2$, la clase t no es cero y los representantes son los centrados. Se obtienen las cotas indicadas y las seis magnitudes son distintas. También se puede tomar cualquier $R<p/2$ superior respectivamente a $(20/11)^{1/5}p^{4/5}$ o $(320/21)^{1/5}p^{4/5}$.

## 2. La condición suficiente en enteros

Para $D\le d\le m-1$ sea $T_d$ el conjunto de los enteros no nulos de $[-d,d]$ quitando los $b_i$. Supóngase que se encuentran dos caminos simples U y V en $[0,d]$, ambos desde cero, tales que los pasos de U y los opuestos de los pasos de V den entre todos $T_d$ una vez cada elemento. La igualdad de sus puntos finales se sigue de que $T_d$ tiene suma cero. No hay que evitar cruces entre los caminos. Tampoco se exige que tengan la misma longitud.

En $[0,m-1]$ empezar en cero con la lista P de magnitudes $m-1,m-2,\ldots,d+1$ de signos alternados empezando por más. Los extremos se retiran uno a uno, quedando al final un intervalo de $d+1$ vértices consecutivos, con el punto actual en un extremo y los otros d vértices sin visitar. Si se está en el extremo menor, prolongar dos copias de P por U y por V. Si se está en el mayor, usar los pasos de $-V$ y de $-U$. Las extensiones permanecen en el intervalo restante por traslación o reflexión. En ambos casos los caminos completos X e Y son simples y tienen el mismo punto final, y
$$
                 X,\quad m,\quad -\operatorname{rev}(Y),\quad -m
$$
es un ciclo con las etiquetas correctas, pues la copia de Y trasladada por m se recorre en sentido contrario en $[m,2m-1]$. El cero inicial sólo se repite en el último paso, que se permite. Deshacer la dilatación preserva la conclusión.

En consecuencia bastaría resolver la condición entera con $d=D$ para toda sextupla de suma cero y magnitudes distintas. Para los primos hasta 251 se dispone del [censo independiente de este criterio](seis.md). La mera partición en signos iguales con recorridos monótonos no basta, pues hay que distribuir también todas las parejas intactas de magnitudes hasta d.
