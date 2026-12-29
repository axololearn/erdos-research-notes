# Dos posiciones arbitrarias en las colisiones de Singer

29 de diciembre de 2026 UTC. Ampliación del [argumento por una posición fija](singer.md) para estudiar las [alturas no uniformes](alturas.md) en [Erdős 864](https://erdosproblemaday.com/problem/864). Con [lectura adversarial de otra IA](../review-864-25.md), sin revisión humana ni formalización.

## Lema

Sea D un conjunto de Singer como en la [nota anterior](singer.md), con $q\to\infty$ potencia de primo y $v=q^2+q+1$. Usar cualquier identificación del toro de Singer con $\mathbf Z/v$, cualquier traslado de D y cualquier $h\in\mathbf Z/v$. Para $x,y,z,t\in D$ considerar
$$
 x+y+z-t=h\pmod v.                                           \tag{1}
$$
Elegir **dos posiciones distintas** i,j entre las cuatro, y una tercera k. Sus elementos se denotan por $a_i,a_j,a_k$. Para cualesquiera funciones $F,G$ en D de módulo a lo sumo uno, y r entero fijo,
$$
 \sum_{(1)}F(a_i)G(a_j)e^{2\pi\mathrm i r a_k/v}
   =\mathbf1_{r=0}\sum_D F\sum_D G+O_r(q^{7/4}).               \tag{2}
$$
Todas las elecciones pueden variar con q salvo r. Las posiciones son distintas como índices y sus valores pueden coincidir. Para r no nulo se puede sustituir k por la otra posición libre mediante (1), cambiando el signo de r si procede y multiplicando F,G por fases de módulo uno.

## Las dos proyecciones desde una entrada fija

Trabajar primero en el toro $\Gamma=\mathbb F_{q^3}^*/\mathbb F_q^*$, con ley multiplicativa. Usar como en [Singer](singer.md) la recta L de traza cero y sus tres puntos de frontera $P_i$, con índices $i=0,1,2$. Sobre el cierre algebraico, L tiene ecuación $X_0+X_1+X_2=0$ y $P_i$ se caracteriza por $X_i=0$. Cada punto de L tiene una coordenada nula como máximo. Ningún $P_i$ es racional sobre $\mathbb F_q$. El traslado y h se absorben en una constante $H\in\Gamma$ al escribir $xyz=Ht$. La frecuencia r de (2) corresponde, salvo un factor constante de módulo uno, al carácter $\chi$ de frecuencia r de $\Gamma$ en la identificación dada.

Fijar la entrada x, escribir $b=x/H$ en el toro. Una solución requiere
$$
 \sum_{i=0}^2 b_i y_i z_i=0,\qquad t_i=b_i y_i z_i
$$
en coordenadas proyectivas. Fuera de $O(1)$ valores de x, la primera ecuación define una transformación de Möbius $z=L_x(y)$ de L, racional sobre $\mathbb F_q$, y $L_x(P_i)$ nunca es un punto de frontera. En efecto, el determinante de la forma bilineal restringida a L es $b_0b_1+b_0b_2+b_1b_2$, que no se anula idénticamente en x por evaluación en los $P_i$. El emparejamiento de dos fronteras distintas no se anula para x racional del toro. El de dos iguales exige una de las tres ecuaciones $b_j+b_k=0$, ninguna idéntica al variar x en L. Si el determinante se anula el rango sigue siendo al menos uno y hay a lo sumo $2(q+1)$ soluciones racionales. Eliminar todas las filas excepcionales cuesta $O(q)$ en (2) y en su término principal.

Por simetría $L_x$ es una involución, distinta de la identidad por la condición de frontera. La segunda ecuación da un morfismo
$$
 \pi_x:L\longrightarrow L,\qquad
 y\longmapsto (b_i y_i L_x(y)_i)_{i=0}^2 .                    \tag{3}
$$
Las tres formas cuadráticas no se anulan simultáneamente. El morfismo tiene grado dos porque el haz de las secciones lineales de la imagen se retira al de grado dos. También se ve tomando la fibra de $P_i$, que consta precisamente de $P_i$ y $L_x^{-1}(P_i)$, distintos y simples. La involución $L_x$ intercambia las hojas, por lo que la cubierta es separable en toda característica, incluida dos.

## Pares de entradas con una proyección común

Supongamos primero que los pesos arbitrarios recaen sobre dos entradas x e y. Podemos tomar z como tercera posición. Si $r=0$ hay una solución por casilla de cada fila regular y el lema es inmediato. Para $r\ne0$ la matriz a estimar es
$$
 K_x(y)=\chi(L_x(y)).
$$
Las preimágenes de la frontera por $L_x$ y por $L_{x'}$ son disjuntas salvo para $O(q)$ parejas de filas. En efecto, para un y del toro fijado, $L_{x'}(y)=P_i$ requiere una ecuación lineal en $x'\in L$ que no es idéntica. Tiene coeficiente cero en i y no nulos en los otros dos índices. Aplicar esto a las tres preimágenes de cada fila x.

En un par de filas con preimágenes disjuntas la correlación es la suma en la recta del carácter en $L_x(y)/L_{x'}(y)$. Por el [cálculo de Kummer de la nota anterior](singer.md), en la preimagen de $P_i$ por el primer mapa la valuación del carácter es $r e_i$ módulo v, salvo multiplicación por una unidad. Aquí
$$
 (e_0,e_1,e_2)=(-q,-1,q+1),
$$
todas unidades módulo v. Es no nula para q grande y la estimación de suma de carácter sobre la recta da $O_r(\sqrt q)$. Se omiten a lo sumo seis puntos.

## Una entrada y la salida

Ahora los pesos recaen sobre x y t. Podemos tomar y como tercera posición. Poner, para $t\in L(\mathbb F_q)$,
$$
 K_x(t)=\sum_{y\in L(\mathbb F_q):\ \pi_x(y)=t}\chi(y)-\mathbf1_{r=0}.
$$
Se cuentan las raíces racionales sin multiplicidad. La cota trivial es dos en módulo.

Para todos salvo $O(q)$ pares de filas, las dos cubiertas (3) tienen **conjuntos disjuntos de valores de ramificación geométricos**. Para verlo, un punto ramificado tiene que estar fijo por la involución, pues es el único punto de su fibra. El conjunto de puntos fijos es no vacío y tiene a lo sumo dos elementos geométricos por la ecuación cuadrática de una transformación proyectiva no idéntica, aun si sólo hay una raíz doble. Recíprocamente, un punto fijo está ramificado, ya que la cubierta separable de grado dos con una involución no trivial es de Galois y la involución actúa libremente en cada fibra no ramificada.

Para t fijo, la condición de que t sea un valor de ramificación de $\pi_{x'}$ exige $t_i=b'_i y_i^2$ proyectivamente, con $b'=x'/H$ y $\sum y_i=0$. Por ello, poniendo $u_i=t_i/b'_i$ se cumple
$$
 \sum_i u_i^2-2\sum_{i<j}u_i u_j=0.
$$
La identidad vale también en característica dos. Al multiplicar por $(b'_0 b'_1 b'_2)^2$ se obtiene una forma de grado cuatro no idéntica en $x'\in L$. En efecto, en $x'=P_i$ con $t_i\ne0$ sobrevive sólo $(t_i b'_j b'_k)^2$ para los otros índices j,k. Hay así a lo sumo cuatro posibilidades por valor de ramificación de la primera fila.

En los pares restantes el producto fibrado
$$
 C=\{(y,y')\in L\times L:\ \pi_x(y)=\pi_{x'}(y')\}
$$
es una curva lisa geométricamente íntegra de género uno. En efecto, en cada pareja de puntos al menos un mapa es no ramificado, por lo que la ecuación tiene derivada no nula en alguna variable. Sobre el cierre algebraico las dos extensiones cuadráticas separables del cuerpo de funciones de la base son distintas por las ramificaciones disjuntas no vacías. Por ser de grado dos son linealmente disjuntas. Esto da una sola componente dominante y no hay componentes sobre un punto porque los dos mapas son finitos. La ecuación tiene bidegrado $(2,2)$ y el género de la curva lisa en $\mathbf P^1\times\mathbf P^1$ es uno.

Para $r=0$, llamar $N_x(t)$ al tamaño de la fibra racional de (3). La suma de los $N_x(t)$ es $q+1$ y la de $N_x(t)N_{x'}(t)$ es $|C(\mathbb F_q)|$. La correlación de $K_x$ y $K_{x'}$ es por tanto $|C(\mathbb F_q)|-(q+1)=O(\sqrt q)$ por Hasse–Weil. Para $r\ne0$, la correlación es la suma en los puntos racionales de C del carácter en $y/y'$. Las fronteras se encuentran en las fibras de los tres $P_i$, con cuatro puntos geométricos por fibra y sin ramificación. Elegir en la fibra de $P_i$ el punto con $y=P_i$ e $y'=L_{x'}^{-1}(P_i)$ en el toro. La proyección a y es no ramificada ahí y la segunda variable no tiene coordenada nula. La valuación $r e_i$ sigue siendo no nula módulo v, salvo el mismo factor unidad. La cota de suma de carácter da $O_r(\sqrt q)$.

## Conclusión y referencias

Para pesos de módulo a lo sumo uno y denotando por u la segunda variable, Cauchy da
$$
 \left|\sum_{x,u}F(x)G(u)K_x(u)\right|^2
 \le(q+1)\sum_{x,x'}\left|\sum_u K_x(u)\overline{K_{x'}(u)}\right|
 \ll_r q(q^2\sqrt q+q^2).
$$
Los $O(q)$ pares excepcionales usan la cota trivial $O(q)$ de la correlación. En el caso de dos entradas y $r\ne0$, K ya denota la matriz sin término principal. En el otro caso ya se le restó la constante correspondiente. Esto demuestra (2).

Para las sumas de caracteres se aplica el cálculo de la [isogenia de Lang](singer.md) y el argumento de [sumas sobre curvas](acarreos.md), en particular [Fouvry, Kowalski y Michel, lema 3.3 y demostración del lema 3.5](https://arxiv.org/pdf/1210.0851#page=8). Aquí hay sólo ramificación moderada del carácter, el género es a lo sumo uno y se retiran a lo sumo doce puntos geométricos. La ramificación de una cubierta de grado dos en característica dos no causa ramificación salvaje del sistema de caracteres, de orden divisor de v coprimo con la característica. La [cota de Hasse–Weil](https://wis.kuleuven.be/english/events/archive/acagm2011/course-material-data/a2-slides1.pdf) se usa para el recuento sin carácter.

## Control de las filas

El [programa](../../experiments/864/alturas.py) comprueba las involuciones como funciones de conjuntos finitos y las cardinalidades de sus fibras para cada fila en la que no hay una y con $x+y=h$, en diez órdenes de Singer y todos los desplazamientos. Incluye involuciones identidad. Para la prueba geométrica sí hace falta excluir estas últimas mediante la condición de frontera, como se ve en el ejemplo en característica dos de la [revisión](../review-864-25.md). No se infiere una cota de carácter desde el ensayo finito.
