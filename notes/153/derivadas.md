# Empaquetamiento de gráficas cuadráticas con traslaciones libres

29 de diciembre de 2026 UTC. Obstrucción a una construcción por bloques para [Erdős 153](https://erdosproblemaday.com/problem/153). Se compara la cantidad de marcas que caben en todos los bloques juntos con la capacidad de un solo dominio de parámetros. Se admiten traslaciones enteras independientes, tamaños de recorte desiguales y mapas cuadráticos entre espacios vectoriales. Ni siquiera es indispensable la unicidad exacta de todas las diferencias. Con [revisión por otra IA](../review-153-17.md).

## Resultado

Fijar enteros positivos r y m. Para cada primo impar p sea $E=\mathbb F_p^r$, $q=p^r$ y $[\,\cdot\,]$ el representante por coordenadas entre 0 y $p-1$. Fijar para ese p una forma lineal entera $\ell$ en $2r$ variables. Para cada $1\le i\le m$ tomar una traslación entera $c_i$, un mapa $P_i:E\to E$ de grado total a lo sumo dos en cada coordenada de salida y un conjunto arbitrario $X_i\subseteq E$. Considerar las marcas
$$
 c_i+\ell([x],[P_i(x)]),\qquad x\in X_i.                      \tag{1}
$$
Se supone que todas las marcas son distintas. Si se trabaja con la unión de imágenes que pueden solaparse, basta escoger una sola preimagen por marca. Los parámetros, los mapas y los recortes pueden cambiar con p.

Sea A un conjunto finito de enteros que contiene las marcas y escribir
$$
 B(A)=\#\{(u,v)\in A^2:u\ne v,\ 
           \#\{(u',v')\in A^2:u'-v'=u-v\}\ge2\}.
$$
Si $B(A)=o(q^2)$ al crecer p, entonces
$$
 \sum_{i=1}^m|X_i|\le q+o(q).                                \tag{2}
$$
En particular sirve para todo conjunto de Sidon, donde $B(A)=0$. La cota es uniforme para r,m fijos si la cota de $B(A)/q^2$ es uniforme. También se obtiene $|A|\le q+o(q)$ si para cada $\varepsilon>0$ se cubren todas salvo $\varepsilon q$ marcas de A mediante $m(\varepsilon)$ gráficas como en (1), para todo p suficientemente grande. Se fija primero $\varepsilon$ y se aplica (2) a las marcas cubiertas. Se puede por tanto usar un número acotado de etiquetas de traslación dentro de cada gráfica separándola en sus clases.

La constante principal uno es exacta ya para $r=1$. Las p marcas $2p[x]+[x^2]$ son de Sidon porque la diferencia entera determina las dos diferencias de coordenadas y, si $x\ne y$, sus residuos $x-y,x^2-y^2$ recuperan x e y en el cuerpo. Se puede repartir esta gráfica en recortes disjuntos y trasladar cada recorte por cualquier múltiplo de un mismo entero mayor que el doble del diámetro original. Una repetición de diferencias obligaría por reducción módulo ese entero a una repetición original.

## Un patrón corto con muchas posiciones

Para cada $\eta>0$ hay $N=N(\eta)$ tal que, si $p>N$, $u,v\in E$ y $D\subseteq E$ satisface $|D|\ge\eta q$, hay al menos $c_\eta q$ parejas $(z,h)\in E\times\{1,\ldots,N\}$ con
$$
 z-hu,\quad z+hu,\quad z-hv,\quad z+hv\quad\text{en }D.      \tag{3}
$$
No exigimos que las cuatro posiciones sean distintas.

Usar la [forma finita del teorema multidimensional de Szemerédi de Furstenberg y Katznelson, teorema 2](https://arxiv.org/pdf/1307.4679#page=1) con dimensión dos, densidad $\eta/2$ y cuadrícula de lado tres. Escoger N para que todo subconjunto de esa densidad en $\{1,\ldots,N\}^2$ contenga una copia homotética de la cuadrícula de lado tres, con paso entero positivo. Para $z_0\in E$ mirar las posiciones $(i,j)$ tales que $z_0+iu+jv\in D$. Su densidad media respecto de $z_0$ es $|D|/q$. Al menos $\eta q/2$ traslaciones tienen densidad al menos $\eta/2$. Para cada una elegir una cuadrícula y tomar su centro trasladado $z=z_0+iu+jv$ y su paso h. Esto da (3). Una pareja $(z,h)$ procede de a lo sumo $N^2$ valores de $z_0$ por las opciones de $(i,j)$. Basta por tanto $c_\eta=\eta/(2N^2)$, uniformemente en u,v y p.

## Derivadas en una dirección

Por ser p impar escribir
$$
 P_i(x)=Q_i(x,x)+L_i(x)+b_i
$$
con $Q_i$ bilineal simétrico de valores en E y $L_i$ lineal. En una dirección $d\in E$ poner
$$
 T_{i,d}(x)=2Q_i(x,d)+L_i(d),\qquad M_{i,d}(x)=2Q_i(x,d).
$$
El primero es afín, con parte lineal $M_{i,d}$. La identidad central, para h entero, es
$$
 P_i(x+hd)-P_i(x-hd)=2h T_{i,d}(x).                          \tag{4}
$$

Si el determinante de $M_{i,d}$ es idénticamente cero en d, la gráfica i aporta $o(q)$ marcas. En efecto para cada desplazamiento $d$ las diferencias $P_i(y+d)-P_i(y)$ están en un traslado de la imagen de $M_{i,d}$, de tamaño a lo sumo $q/p$. Las diferencias completas de coordenadas dan a lo sumo $q^2/p$ etiquetas. Cada etiqueta admite a lo sumo $2^{2r}$ levantamientos de la diferencia de representantes. La forma lineal común fija la diferencia entera para cada levantamiento, pues la traslación desaparece en la misma gráfica. Los pares no repetidos son por tanto a lo sumo $2^{2r}q^2/p$ y los repetidos a lo sumo $B(A)$. Resulta $|X_i|(|X_i|-1)=o(q^2)$.

Quitar las gráficas de ese tipo. En las demás el determinante es un polinomio no nulo de grado a lo sumo r. Como cada uno se anula en a lo sumo $rq/p$ vectores por el recuento elemental de raíces en varias variables, salvo $O_{m,r}(q/p)$ direcciones d todos los $T_{i,d}$ son biyecciones. Llamaremos buenas a estas direcciones. Si queda al menos una gráfica, ninguna dirección buena es cero.

## Empaquetamiento simultáneo y control de acarreos

Supongamos en una subsucesión que las gráficas restantes tienen conjuntamente más de $(1+\gamma)q$ marcas para algún $\gamma>0$ fijo. Para cada buena d considerar las imágenes $D_i=T_{i,d}(X_i)$. Como sus tamaños suman más de $(1+\gamma)q$, alguna pareja de índices distintos i,j cumple
$$
 |D_i\cap D_j|\ge \gamma q/\binom m2.
$$
En efecto, cada posición de multiplicidad positiva s aporta $\binom s2\ge s-1$ a la suma de intersecciones. No puede quedar una sola gráfica en este supuesto. Los índices elegidos pueden variar con d.

Para cada z de la intersección, considerar sus preimágenes únicas $x_i=T_{i,d}^{-1}(z)$ y $x_j=T_{j,d}^{-1}(z)$. Colorear z según la mitad en que cae cada una de las $4r$ coordenadas de
$$
 [x_i],[P_i(x_i)],[x_j],[P_j(x_j)].
$$
Las dos mitades de $[0,p-1]$ son intervalos enteros de tamaños $(p+1)/2$ y $(p-1)/2$. Alguna clase D tiene tamaño al menos $\eta q$ con $\eta=\gamma/(2^{4r}\binom m2)$. Aplicar (3) a
$$
 u=M_{i,d}(d),\qquad v=M_{j,d}(d).
$$
Para cada una de las $\gg_\eta q$ parejas $(z,h)$ obtenidas, definir ahora $x_i=T_{i,d}^{-1}(z)$ y $x_j=T_{j,d}^{-1}(z)$ en todo E. El propio z no necesita pertenecer a D. Las posiciones $x_i\pm hd$ están en $X_i$ porque sus imágenes son $z\pm hu$ en D. De igual modo $x_j\pm hd$ están en $X_j$.

En ambas gráficas la diferencia entre la posición con signo más y la de signo menos tiene residuos de coordenadas
$$
 (2hd,2hz)
$$
por (4). En cada gráfica sus dos extremos caen coordenada a coordenada en la misma mitad por el color común en D. Así las diferencias de representantes pertenecen a $[-(p-1)/2,(p-1)/2]$ y la igualdad modular da igualdad entera. La forma $\ell$ es común y las traslaciones se cancelan. Estas dos parejas de marcas son distintas por la asignación inicial. Cada una tiene extremos distintos por $2hd\ne0$ y la inyectividad sobre las marcas utilizadas. Por tanto hay una repetición contada en $B(A)$.

Para no cobrar demasiadas veces una misma pareja ordenada de la gráfica i, fijar sus extremos. Sus parámetros $x_+,x_-$ están determinados. Fijado además $1\le h\le N$, se recuperan
$$
 d=(x_+-x_-)/(2h),\qquad z=T_{i,d}((x_++x_-)/2).
$$
Para cada d se eligió una sola pareja de gráficas y una sola clase de color. Así el coste de multiplicidad es a lo sumo N. Al sumar sobre las $q-O_{m,r}(q/p)$ direcciones buenas se sigue $B(A)\gg_{\gamma,m,r}q^2$, contradicción. Esto prueba (2).

## Uso y frontera de la conclusión

Si se intenta reunir m bloques de $\alpha q$ marcas cada uno de esta forma, con $m\alpha>1$ fijo, las repeticiones son inevitables aun al dejar distancias enormes entre los bloques. Se usaron únicamente las diferencias internas de cada bloque. El resultado no controla bloques con formas lineales distintas ni demuestra que un Sidon arbitrario admita una cobertura como (1). Tampoco da por sí solo la divergencia del coste de los huecos cuando el número de marcas queda por debajo de q.

### Cambios de coordenadas acotados

Como se observó en la [revisión](../review-153-17.md), se admiten en (1) las formas $\ell\circ H_i$ donde
$$
 H_i=\begin{pmatrix}D_i&0\\ B_i&A_i\end{pmatrix}
$$
es una matriz entera de entradas acotadas uniformemente y $D_i$ es invertible módulo p. En efecto, poner $y=D_i x$ en E. Las nuevas coordenadas son los representantes de $y$ y del mapa cuadrático $B_iD_i^{-1}y+A_iP_i(D_i^{-1}y)$, más p por un vector entero de entradas acotadas. Separar las marcas según ese vector añade un número acotado de traslaciones por gráfica. Esto incluye múltiplos enteros no nulos de la forma común si se mantienen acotados.
