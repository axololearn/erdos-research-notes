# Conectividad con diecisiete cuarentavos de las clases

29 de diciembre de 2026 UTC. [Frontera](frontera.md). El método de cortes de componentes y los recuentos básicos de §§1 y 2 son de [José Bernabeu Navarrete, 21 de diciembre](https://erdosproblemaday.com/submission/5kpz2v). Reproducimos las deducciones necesarias para precisar las constantes. La mejora se encuentra en §§3 y 4.

**Teorema.** Sean $k\ge16$ par y $s\ge17k/40$ sistemas $S(k-1,k,2k)$ disjuntos dos a dos en V. En su unión, unir dos bloques cuando comparten $k-1$ puntos. El grafo resultante es conexo.

El antecedente obtenía $s\ge9k/20$ y, para $k=16$, el resultado más fuerte $s\ge6$. La mejora uniforme permite por ejemplo ocho clases en lugar de nueve para $k=18$. No exige que los sistemas formen parte de una partición completa. No decide la existencia de esa partición.

## 1. Caras y núcleos

Supóngase lo contrario. Marcar una componente de azul y el resto de rojo. Distinguir las dos marcas de las s clases originales. Cada cara de tamaño $k-1$ tiene una marca bien definida, pues sus extensiones en las s clases forman una clique.

Recordamos por qué cada bloque y su complemento están en la misma componente. En una componente cualquiera dar peso uno a los bloques de una clase y menos uno a los de otra, y cero a todo lo demás. Los pesos suman cero sobre los bloques que extienden a cada cara, y por doble conteo también sobre los que contienen a un conjunto fijo de tamaño menor. Por inclusión y exclusión el peso del complemento de un bloque es $(-1)^k$ veces su peso. Basta usar como primera clase la del bloque considerado. Para cualquier conjunto Z de tamaño k, el número $g(Z)$ de caras azules en Z coincide con $g(V\setminus Z)$. En efecto,
$$
                     s g(Z)=\sum_{Y\text{ bloque azul}}\binom{|Y\cap Z|}{k-1},
$$
y complementar ambos conjuntos preserva la intersección en tamaño.

Un núcleo R de tamaño $k-2$ es mixto si las caras que lo extienden tienen ambas marcas. Existe alguno porque las caras forman un grafo conexo por intercambios. Los $k+2$ puntos de $V\setminus R$ se dividen por la marca de $R+x$ en dos lados. Cada clase da un emparejamiento perfecto interno a esos lados, por lo que en un núcleo mixto cada lado tiene al menos $s+1$ puntos y $s\le k/2$.

Si x,z están en lados opuestos, entre las $k-2$ caras
$$
                (R\setminus\{j\})+x+z,\qquad j\in R,
$$
cada marca aparece al menos $s-1$ veces. En efecto, los s compañeros de x son distintos y dan bloques con la marca de x. Al complementar esos bloques y borrar z se obtienen s caras distintas de esa marca en $V\setminus(R+x+z)$. Por la igualdad para g hay al menos s de esa marca en $R+x+z$, una de las cuales es $R+x$. Lo mismo para z.

## 2. Dos presupuestos en un enlace

Fijar Q de tamaño $k-3$ y marcar la arista xy del completo en $V\setminus Q$ según la cara $Q+x+y$. Cada clase descompone las aristas en triángulos monocromáticos y no se repite ningún triángulo entre clases. Considerar sólo enlaces no constantes. Sus vértices mixtos, incidentes en ambas marcas, corresponden a núcleos mixtos $Q+v$. Los demás son puros y todos tienen la misma marca. Denominarla roja en este enlace, arbitrariamente si no hay puros.

Escribir u para el número de puros y m para el de mixtos. En un vértice mixto v, sean b y r los grados azul y rojo y $h=r-u$ el grado rojo entre mixtos. En lo que sigue se suma sobre los m vértices mixtos. Valen
$$
 \sum h\ge u(m-u+1),                                                \tag{1}
$$
$$
 \sum bh\le\sum\big[b(b-1-s)+h(h-1-\max(0,s-u))\big].                \tag{2}
$$
Para (1), en una sola clase las um aristas entre puros y mixtos se cubren en pares por triángulos rojos. La tercera arista de cada uno es interna a una de las partes. Así $um/2\le\binom u2+(\sum h)/2$. Para (2), un triángulo de vértices mixtos que use dos marcas se cuenta dos veces en la izquierda. También se cuenta dos veces si, para cada arista orientada vw, se consideran los vecinos de v de la marca de vw que están unidos a w por la otra marca, siempre dentro de los mixtos. Cada arista azul tiene al menos s vecinos comunes azules y cada roja al menos $s-u$ comunes rojos dentro de los mixtos, lo que acota este segundo conteo.

## 3. El tamaño de los enlaces

Poner
$$
 c=(k+2)/2,\quad d=(k-2s)/(k+2),\quad D=3/20,\quad
 a=1/c,\quad y=(m-1-c)/c .
$$
Entonces $0\le d\le D$, $y\le1$, $u=c(1-y)$, $m=c(1+y)+1$. A cada v mixto asociar su desequilibrio relativo z mediante
$$
       b=c(1-z),\quad r=c(1+z),\quad h=c(y+z),\quad |z|\le d.
$$
Llamar $\mu$ a la media de z. De (1) se obtiene
$$
 \mu\ge\frac{(1-y)(2y+2a)}{1+y+a}-y
       \ge L(y)=\frac{y(1-3y)}{1+y},                                \tag{3}
$$
con segunda desigualdad estricta para $y<1$, pues la diferencia es $2a(1-y)/((1+y+a)(1+y))$. El denominador es positivo porque $y\ge-d$.

En (2) reemplazar el máximo por $s-u$, dividir por $mc^2$ y usar $s=c(1-d)-1$. El promedio de la derecha menos la izquierda queda
$$
        0\le d-(1-d)y-2(1-y)\mu+3\overline{z^2}
          \le D-(1-D)y-2(1-y)\mu+3D^2.                            \tag{4}
$$
Puesto que $\mu\ge-D$, resulta $y\le3D$. En $D\le y\le3D$ sustituir $\mu$ por $L(y)$ y multiplicar por $1+y$. El límite superior en (4) se acota así, tras la multiplicación, por
$$
        0.2175-2.6325y+7.15y^2-6y^3.
$$
Es negativo en ambos extremos y no supera la recta que los une. La diferencia con esa recta es $(y-0.15)(y-0.45)(3.55-6y)\le0$. Todos los decimales son exactos.

Queda $y<D$. Para $0.1\le y<D$ volver a (2), esta vez acotando el término con h por $h^2$. Como $-y\le z\le D$, resulta $z^2\le(D-y)z+Dy$. Esto da
$$
  0\le D-y+y^2+(3y-D-2)\mu+3\overline{z^2}
                \le D-y+y^2+3Dy-2(1-D)L(y).
$$
El último miembro multiplicado por $1+y$ es $0.15-2.10y+5.55y^2+y^3$, convexo y negativo en 0.1 y 0.15. Concluimos que **$y<0.1$ en cada enlace no constante**.

## 4. Sumar con un peso dependiente de la mayoría

Poner $\tau=(k-2s)/(k-2)\le 4/25$. Para $k\ge32$ basta $k-2s\le3k/20$. Desde 16 hasta 26, k par, se tiene $k-2s\le2$ y para 28 o 30 se tiene $k-2s\le4$.

Para un núcleo mixto R recorrer los j de R. Cada elección da un enlace con $Q=R\setminus\{j\}$ y vértice distinguido j. El valor $t=|z|$ es constante en esas incidencias, aunque z puede cambiar de signo al variar la orientación local de las marcas. Si $t>0$, entre los pares de puntos en lados opuestos del núcleo al menos una fracción $1-h/r$ tiene en el enlace la marca mayoritaria cuando $z>0$. Esto se debe a los u puros del lado mayoritario rojo. Por §1 la suma en j de las fracciones de mayoría vale a lo sumo $k-2-(s-1)$. Por tanto
$$
       \sum_{j:z>0} (1-h/r) \le (k-2)(1+\tau)/2 .
$$
Multiplicar por $2t(1+t)$ y pasar todo al primer miembro da, incluso para $t=0$,
$$
      \sum_{j\in R}
        \left[z(1+|z|)-\tau |z|(1+|z|)
                     -2[z>0]z(y+z)\right]\le0.                   \tag{5}
$$
Se usó $(1+z)h/r=y+z$ en los términos con z positivo.

En cambio el sumando de (5) tiene media **estrictamente positiva** sobre los vértices mixtos de cada enlace no constante. Basta demostrarlo para $\tau=0.16$, donde el sumando es
$$
 Q_y(z)=
 \begin{cases}
      1.16z(1-z),&z\le0,\\
      z(0.84-2y-1.16z),&z\ge0 .
 \end{cases}
$$
Si $y<0$ todos los z son positivos y se acaba directamente. Si $0\le y<0.1$, la función es cóncava sobre $[-y,D]$ pues la derivada desciende al pasar por cero. Su cuerda entre los extremos tiene pendiente positiva. La media es al menos el valor de la cuerda en $\mu$, estrictamente mayor por (3) que en $L(y)$. Para $y=0$ este último valor es cero. Para $y>0$ su positividad equivale a
$$
      0.15(0.666-2y)(L(y)+y)>1.16 y(1+y)(0.15-L(y)).
$$
La diferencia multiplicada por $(1+y)/y$ es $0.0258+0.0122y-1.894y^2-3.48y^3$, positiva incluso al omitir el término lineal y acotar las dos últimas potencias en 0.1.

Cada incidencia contada en (5) corresponde a un único vértice mixto de un enlace no constante, y recíprocamente. Al sumar en los dos órdenes se produce la contradicción.
