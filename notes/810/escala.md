# Una escala vacía para contar igualdades aproximadas

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Lema auxiliar para la energía de una familia de permutaciones en una métrica biinvariante. Se usa la estrategia de caminos e inserciones de [Tao, §§4–5](https://arxiv.org/pdf/math/0601431#page=10), con una hipótesis local sobre multiplicidades. El objeto resultante es un grupo **local** discreto, y no se afirma que pueda incrustarse en un grupo global.

## 1. Enunciado

En grupos G con distancia D biinvariante, sea P una lista de a lo sumo n elementos, con a lo sumo C términos en cualquier bola de radio $\sigma>0$. Contar con multiplicidades. Suponer fijos C, $\sigma$, $\delta>0$, y que para n tendiendo a infinito y $\epsilon=\epsilon_n\to0$ se tiene
$$
   |\{(a,b,c,d)\in P^4:D(a^{-1}b,c^{-1}d)\le\epsilon\}|
                                     \ge\delta n^3.                \tag{1}
$$
Aquí la potencia de la lista indica cuatro elecciones. Para los conjuntos de G las potencias denotan productos. Cabe aumentar $\epsilon$ a por lo menos $1/n$. Las constantes siguientes pueden depender de los tres parámetros fijos.

Hay un elemento g y un subconjunto simétrico T de G que contiene la identidad, con $\gg n$ términos de P en $Tg$. Para cada k fijo, $T^k$ se cubre por $O_k(n)$ bolas de radio $O_k(\epsilon)$. Hay un radio $r=o(1)$ con $\epsilon=o(r)$ tal que, identificando en $T^{500}$ elementos a distancia a lo sumo r, se obtiene un grupo local discreto en el cual la imagen $Q$ de $T^2$ es un grupo aproximado de constante acotada y tamaño comparable a n. En particular todos los productos de hasta 200 factores de Q están bien definidos. Para a y b en $T^{500}$ cuyo producto también pertenece a $T^{500}$, la clase del producto es el producto local de las clases. Los términos de P en $Tg$ se pueden restringir a $\gg n$ de ellos con clases distintas al dividir por g a la derecha.

## 2. Cuatro pasos

Llamar popular a una pareja $(a,b)$ de P si $a^{-1}b$ está a distancia $\le\epsilon$ de al menos $\delta n/2$ cocientes de parejas. Cada bola de ese radio contiene a lo sumo Cn cocientes, fijando el primer término. Por (1) hay al menos $\alpha n^2$ parejas populares con $\alpha=\delta/(2C)$. Sus cocientes se cubren por $O(n)$ bolas de radio $2\epsilon$, tomando una familia maximal de centros populares a distancia mutua mayor que $2\epsilon$. Las bolas de radio $\epsilon$ correspondientes son disjuntas.

En el grafo bipartito de parejas populares, completar las dos orillas a n por puntos aislados. Hay un conjunto A de $\gg n$ puntos izquierdos tal que entre cualesquiera dos de ellos hay $\gg n^3$ paseos de longitud cuatro. Para comprobarlo, llamar mala a una pareja ordenada de la izquierda con menos de $\lambda n$ vecinos comunes, $\lambda=\alpha^3/1024$. Elegir uniformemente un punto derecho y tomar su vecindad W. Con probabilidad al menos $\alpha/2$ su tamaño es al menos $\alpha n/2$, por la media. La esperanza de parejas malas internas es a lo sumo $\lambda n^2$. Por tanto podemos tener a la vez ese tamaño y a lo sumo $\alpha^2n^2/128$ parejas malas. De W eliminar los puntos con más de $\alpha n/8$ compañeros malos en W, quedando A. Para unir dos de A hay al menos $\alpha n/4$ puntos intermedios de W que son buenos para ambos y al menos $(\lambda n)^2$ elecciones de los puntos derechos.

Así $A^{-1}A$ se cubre por $O(n)$ bolas de radio $16\epsilon$. En efecto para un paseo $a,b,u,v,c$,
$$
              a^{-1}c=(a^{-1}b)(u^{-1}b)^{-1}(u^{-1}v)(c^{-1}v)^{-1}.
$$
Redondear los cuatro cocientes a los centros anteriores da error total a lo sumo $8\epsilon$ por biinvariancia. Dados a y la lista de centros se recuperan sucesivamente b,u,v con a lo sumo C posibilidades cada uno. Por tanto cada elección fija de extremos a,c produce $\gg n^3$ listas distintas, de $O(n^4)$ posibles. Dos cocientes a distancia mayor que $16\epsilon$ usan listas disjuntas. Basta tomar una familia maximal separada.

## 3. Inserción de factores

Poner $S=A^{-1}$, conservando las multiplicidades, y $L=SS^{-1}$. Por la cobertura recién obtenida, al asignar cada pareja de S a un centro y aplicar Cauchy hay $\gg n^3$ cuádruplas con
$$
                  D(ab^{-1},cd^{-1})\le32\epsilon,
      \qquad\text{es decir}\qquad D(c^{-1}a,d^{-1}b)\le32\epsilon .
$$
Por la misma cuenta de popularidad existen $\beta>0$ fijo y $\gg n^2$ parejas $(c,a)$ en S para las que $c^{-1}a$ queda a distancia $\le32\epsilon$ de al menos $\beta n$ cocientes izquierdos en S. Tomar T como el conjunto de esos valores $c^{-1}a$, incluyendo todos los que cumplen el umbral. Es simétrico por inversión y contiene la identidad tomando $\beta n\le |S|$. Para algún $c_0$ hay $\gg n$ términos $a\in S$ con $c_0^{-1}a\in T$. Luego P tiene $\gg n$ términos en $Tg$ con $g=c_0^{-1}$, y T contiene $\gg n$ elementos separados a distancia mayor que $\sigma$, por selección voraz y la cota C.

Fijar k y una expresión $x=t_1\cdots t_k$ en $T^k$. Fijar también $a_0\in S$. Escoger independientemente para cada factor una de sus $\ge\beta n$ parejas $(b_i,c_i)$ con $D(t_i,b_i^{-1}c_i)\le32\epsilon$. Se aproxima $a_0 x a_0^{-1}$ redondeando a centros de L la lista de k+1 elementos
$$
                  a_0 b_1^{-1},\quad c_1 b_2^{-1},\ \ldots,\quad
                         c_{k-1}b_k^{-1},\quad c_k a_0^{-1}.
$$
El error en el producto es a lo sumo $(32k+16(k+1))\epsilon$. Cada lista de centros deja a lo sumo $C^{2k}$ posibilidades, recuperando primero $b_1$ desde el primer centro y luego $c_1$ desde $b_1,t_1$, y continuando así. Es legítimo mantener fija la expresión de x para esta cuenta. Por tanto se usan $\gg_k n^k$ listas de $O_k(n^{k+1})$ posibles. Como antes se deduce la cobertura afirmada para $T^k$.

## 4. Separar escalas

El conjunto $T^{2000}\cap B(1,\sigma/5)$ se cubre por un número **acotado** de bolas de radio $O(\epsilon)$. En efecto, cubrir $T^{2001}$ por $O(n)$ bolas de radio $C_*\epsilon$. Tomar una familia maximal de elementos del conjunto indicado a distancia mutua mayor que $2C_*\epsilon$. Multiplicar esa familia por la izquierda por cada uno de los $\gg n$ elementos separados de T. Los trasladados de la misma familia conservan las distancias y entre dos familias se mantiene distancia mayor que $3\sigma/5$. Ninguna bola de la cobertura puede recibir dos elementos del total, lo que prueba la afirmación.

En consecuencia se puede tomar $r\to0$ con $\epsilon=o(r)$ tal que ningún elemento de $T^{2000}$ está a distancia en $(r,100r]$ de la identidad. Por ejemplo, ensayar $r=\sqrt\epsilon\,1000^j$ para j desde cero hasta la cota de número de bolas anterior. Para n grande los intervalos están en $[0,\sigma/5]$, y una sola bola de la cobertura acotada no toca dos de ellos en distancias a la identidad.

## 5. Grupo local y tamaño

En $T^{500}$ declarar equivalentes a y b si $D(a,b)\le r$. La separación de escalas da transitividad, pues $a^{-1}b\in T^{1000}$ para cualquier par. Invertir clases mediante inversión de representantes. Declarar $[a][b]=[c]$ si $D(ab,c)\le r$ para algunos representantes de esas clases y dejar sin definir el producto si no existe tal c. Para cualquier otro representante de cada clase la distancia será a lo sumo $4r$, luego a lo sumo r por la separación aplicada en $T^{1500}$. Dos resultados propuestos están a distancia a lo sumo $2r$ y son equivalentes. Si ambas asociaciones de tres factores están definidas, sus representantes finales distan a lo sumo $2r$ cada uno del producto real de los tres, luego son equivalentes. Se cumplen las identidades y las cancelaciones, por biinvariancia y el mismo argumento de distancias. Así se obtiene un grupo local simétrico discreto según [Breuillard, Green y Tao, definición B.1](https://arxiv.org/pdf/1110.5008#page=78).

Escribir U para la imagen de T, de tamaño comparable a n por la separación y la cobertura. Hasta 500 factores de U, cada subpalabra tiene como clase la del producto real de sus representantes en T, y partirla en cualquier sitio da esa misma clase. Esto verifica la definición B.4 de producto bien definido. En particular $U^j$ tiene tamaño $O_j(n)$ para $1\le j\le500$ y es la imagen de $T^j$. Para $Q=U^2$ están definidos los productos de 200 factores. Tomar una familia maximal de traslados disjuntos $xU$ con $x\in U^4$. Hay un número acotado porque caen en $U^5$. Si $y\in U^4$, entonces $yu=xv$ para algún x elegido y $u,v\in U$, luego $y=xvu^{-1}\in xQ$. Los x elegidos y sus inversos están en $Q^3$. Esto verifica las [definiciones 1.1 y 1.2 de Breuillard, Green y Tao](https://arxiv.org/pdf/1110.5008#page=3). En el traslado $Tg$ se pueden elegir representantes distintos entre las clases de U conservando $\gg n$ términos por la cota C. Queda probado el lema.
