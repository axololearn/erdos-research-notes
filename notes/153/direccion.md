# Una dirección común basta aunque las cifras tengan partes lineales

29 de diciembre de 2026 UTC. Ampliación de [las dilataciones](dilataciones.md) para construcciones digitales de [Erdős 153](https://erdosproblemaday.com/problem/153). La altura puede ser una cuadrática ordinaria dividida por p y redondeada hacia abajo. Esta vez no se elige la dirección tras fijar los acarreos. Se mantiene una dirección dada y se fuerza una igualdad de enteros en la proyección transversal que controla el error de la altura.

Con [lectura adversarial de otra IA](../review-153-20.md).

## Enunciado

Sea $d\ge1$ fijo. Para primos p tendiendo a infinito, usar representantes $x\in\{0,\ldots,p-1\}^d$ de $\mathbb F_p^d$. Fijar $v\in\mathbb Z^d$ no nulo, una forma cuadrática homogénea entera H y una forma lineal entera L. Escribir
$$
 \ell(x)=H(x+v)-H(x)-H(v).
$$
Para cada p tomar un centro $c_p\in\mathbb F_p^d$. Suponer que $\ell(c_p)$ es la reducción de un racional fijo $b/q$ con $q>0$. Si $\ell=0$ se toma $b=0$.

Se forman etiquetas enteras mediante la suma de un término de cardinalidad de imagen acotada y una combinación lineal entera de una cantidad acotada de cifras de los tipos siguientes.

* Representantes de polinomios $P_j(x)$ sobre $\mathbb F_p$ de grado total a lo sumo dos que satisfacen $\partial_v P_j(c_p)=0$ simultáneamente. Aquí $\partial_v$ es la derivada en la dirección v. También se puede añadir a cualquier $P_j$ una función arbitraria constante en cada recta paralela a v.
* La cifra alta $\lfloor(H(x)+L(x)+a_p)/p\rfloor$ con $a_p$ entero arbitrario.

Los polinomios, pesos y colores pueden cambiar con p. La etiqueta sobre cualquier selección de entradas en que sea inyectiva y de imagen de Sidon toma $o(p^d)$ valores. Se admite que la forma H sea cero.

Por ejemplo, en dos variables se pueden tomar los controles modulares
$$
 x_1^2+x_2,\quad x_2^2+x_1,\quad x_1x_2
$$
y la cifra alta $\lfloor x_1x_2/p\rfloor$. Vale $v=(1,-1)$ y el centro es $(1/2,1/2)$. Las tres derivadas se anulan allí, con $\ell(x)=x_2-x_1$ sin anularse idénticamente. Las partes lineales de las dos primeras cifras son independientes, así que no hay un vector no nulo que simplemente las elimine a ambas.

## Dilataciones sin acarreo en una coordenada

Sea X una selección con $|X|\ge\alpha p^d$ para algún $\alpha>0$ fijo. Probaremos que hay enteros positivos distintos r,s uniformemente acotados y $\gg p^d$ parejas $x,y\in X$ tales que
$$
 s(x-c_p)=r(y-c_p)\quad\text{en }\mathbb F_p^d,\qquad
 s(q\ell(x)-b)=r(q\ell(y)-b)\quad\text{en }\mathbb Z.       \tag{1}
$$
Si $\ell=0$ basta el argumento de solapamiento de las [dilataciones](dilataciones.md) sobre $X-c_p$.

Si $\ell\ne0$, completar la forma $q\ell$ a un sistema de coordenadas lineales invertible módulo p mediante las $d-1$ componentes de un mapa $\pi$. Esto es posible para p suficientemente grande y la lista complementaria puede ser vacía. La aplicación
$$
 x\longmapsto (q\ell(x)-b,\ \pi(x-c_p))
$$
es inyectiva desde X a $[-Cp,Cp]_{\mathbb Z}\times\mathbb F_p^{d-1}$ para una constante entera fija $C\ge1$. En efecto al reducir la primera componente módulo p se obtiene $q\ell(x-c_p)$. Llamar S a la imagen y W a la caja. La densidad de S en W es al menos $\delta=\alpha/(2C+1)$.

Fijar una lista finita de primos distintos con $D=\sum_r1/r$ suficientemente grande en función de $\delta$. Puede hacerse porque si esas sumas estuvieran acotadas también lo estarían los productos de $(1-1/r)^{-1}$ por $-\log(1-1/r)\le2/r$. Al tomar todos los primos hasta m su producto expandido contiene por lo menos toda la suma armónica hasta m. Tomar ahora p suficientemente grande, mayor que todos los primos de la lista.

Sobre W contar cuántos primos de la lista dividen la coordenada entera. La media es $D+o(1)$ y la media del cuadrado de la desviación respecto de D es a lo sumo $D+o(1)$, por el recuento de múltiplos de cada primo y de cada producto de dos primos distintos en el intervalo creciente. Por tanto la fracción de W con menos de $D/2$ divisores de la lista es a lo sumo $4/D+o(1)<\delta/2$. Para cada r de la lista, tomar $S_r=\{z\in W:rz\in S\}$ con la primera componente multiplicada en los enteros. Cada elemento de S contribuye a tantos $S_r$ como primos de la lista dividen su primera coordenada, pues la otra componente se divide de forma única en el grupo y el cociente entero permanece en la caja. De ahí
$$
 \sum_r|S_r|\ge (D/2)(\delta/2)|W|>2|W|.
$$
Por la suma de las intersecciones por parejas, alguna tiene tamaño $\gg_\delta |W|$. De $rz,sz\in S$ se deduce (1) para las dos preimágenes. Los x obtenidos son distintos y determinan y por la primera igualdad.

## Una progresión con todos los colores fijos

Escribir $N\ge\max(r,s)$ para una cota fija. Colorear los x obtenidos por los datos siguientes para x e y a la vez.

1. Las etiquetas de la parte de imagen acotada y las mitades de los representantes de las cifras modulares, como en la prueba de dilataciones.
2. Los cuartos en que están los residuos de $H+L+a_p$ módulo p, dividiendo los p representantes mediante los intervalos reales $[ip/4,(i+1)p/4)$.
3. El vector entero $(ry-sx-(r-s)[c_p])/p$. Es entero por (1) y sus coordenadas están acotadas en función de N.

En una clase de densidad positiva usar la progresión de la [prueba anterior](dilataciones.md) con la dirección v dada. Hay un centro x e h positivo uniformemente acotado con $x+jhv$ en la clase para $-N^2\le j\le N^2$. Si y es el compañero del centro, el compañero de $x\pm r^2 h v$ es exactamente $y\pm sr h v$ como vector de enteros, por el tercer color. Los términos de índice $\pm r^2$ sólo sirven para localizar esos compañeros. Para la primera pareja se usan los índices $\pm s^2$. Comparar las dos parejas
$$
 x_\pm=x\pm s^2 h v,\qquad y_\pm=y\pm sr h v .
$$
Las cuatro entradas pertenecen a X. Son parejas ordenadas diferentes de extremos distintos por sus diferencias vectoriales.

Para el control $P_j$, la diferencia en la primera pareja vale $2s^2h\,\partial_v P_j(x)$ en el cuerpo. En la segunda vale $2srh\,\partial_v P_j(y)$. La derivada es afín y se anula en $c_p$, por lo que ambas diferencias son iguales por (1). La parte constante en la dirección no altera ninguna. Las mitades de los representantes conservan la igualdad en los enteros.

Para el numerador de la cifra alta, la primera diferencia menos la segunda es
$$
 2sh\big(s\ell(x)-r\ell(y)+(s-r)L(v)\big)
 =2sh(s-r)\big(b/q+L(v)\big).
$$
Es un entero acotado independientemente de p, pues v y h están acotados. La correspondiente resta de las dos diferencias de residuos tiene módulo menor que $p/2$ por el segundo color. Restando ésta al entero acotado se obtiene un múltiplo de p de módulo menor que p para p grande, luego cero. Así las dos diferencias de la cifra alta coinciden como enteros. Finalmente el término de color tiene diferencia cero en ambas parejas. Se contradice la unicidad de diferencias no nulas.

## Alcance

Si se dispone de un centro y una dirección racionales fijos, limpiar el denominador de la dirección permite aplicar la proposición. Para formas modulares variables basta que la proyección indicada del centro sea la de un racional fijo. No se ha supuesto una representación de esta clase para todos los esquemas digitales. En particular tres controles afines en sus derivadas sobre el plano pueden no tener ninguna dirección común de anulación en ningún punto.
