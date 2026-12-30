# Una parte aleatoria pequeña impide completar muchas plantillas

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). En lugar de calcular por separado los encuentros de cada terna de marcas antiguas con una parábola nueva, dejamos que la nueva parte se elija **después** de ver la antigua.

## 1. Resultado

Sean $K,\delta>0$ fijos. Consideremos una familia determinista de a lo sumo $\exp(o(n))$ plantillas X de enteros, cada una de diámetro a lo sumo $N/2$, cardinal $\le K\sqrt N$ y energía aditiva $\le KN$. Para todo X con estas dos últimas cotas vale
$$
   E(X)=\sum_h|X\cap(X-h)|^2=\sum_s r_X(s)^2,
$$
donde $r_X$ cuenta pares ordenados. Las cotas se cumplen con K absoluto si X tiene a lo sumo dos representaciones sin orden de cada suma.

Tomar $3n$ muestras independientes uniformes de $[1,N]\cap\mathbb Z$, con
$$
           N^{3/8}(\log N)^{3/4}\le n\le N^{2/5}.                   \tag{1}
$$
Existe $\eta=\eta(K,\delta)>0$ tal que con probabilidad $1-o(1)$ vale lo siguiente, simultáneamente para todos los recortes B de la muestra que supriman a lo sumo $\eta n$ marcas y todos los subconjuntos $C\subseteq X$ con $|C|\ge\delta\sqrt N$ de cualquier plantilla de la lista. Hay tres pares con primera entrada distinta en C y segunda entrada distinta en B con la misma suma. En particular si B y una traslación de C se toman disjuntos, su unión falla el tope dos sin orden.

Si además $n=o(N^{2/5})$, podemos exigir que B tenga por sí mismo el tope dos y tamaño $(3-o(1))n$, conservando la obstrucción. Se pueden incluir todas las parábolas con cambios lineales y ajustes de escala de complejidad polinómica, siempre bajo las cotas anteriores. Para diámetro $O(N)$ se corta cada plantilla en un número acotado de intervalos y se reduce $\delta$. La parte nueva queda restringida a una lista de antemano. No se descarta que se puedan escoger las dos partes conjuntamente evitando esa restricción.

## 2. Certificado corto

Escribir $p=\sqrt N$, $m=\lfloor n/(\log N)^{3/2}\rfloor$, y la muestra como tres listas independientes $A_i,B_j,C_k$ de longitud n, sin relación con la notación B y C del enunciado. Normalizar por traslación $X\subseteq [0,N/2]$. Fijar $R\subseteq X$ de tamaño m y un corte de $X\setminus R$ en dos intervalos de índices consecutivos U y V. Sean $u\in U,v\in V,r\in R$. Las incidencias que contamos son
$$
            r+A_i=u+B_j=v+C_k=s,\qquad N/2<s\le N.              \tag{2}
$$
Se conservan los índices aun si las muestras se repiten. En cada incidencia los valores muestreados difieren porque los tres conjuntos son disjuntos.

Para estos R,U,V deterministas, sea F el mínimo número de posiciones de la muestra a borrar para que existan $U'\subseteq U, V'\subseteq V$, ambos de tamaño al menos $\delta p/3$, sin incidencias en $R\times U'\times V'$ tras el borrado. Si alguno de U y V ya tiene tamaño insuficiente, omitimos el ensayo.

Probaremos que $\mathbb E F\gg_{K,\delta} n$ uniformemente. Cambiar una posición modifica F en a lo sumo uno porque siempre se puede añadir esa posición a las borradas. La desigualdad de diferencias acotadas da $\mathbb P(F\le\eta n)\le e^{-c n}$ para ciertas constantes positivas. El número de elecciones de X,R y el corte es $\exp(o(n)+O(m\log N))=\exp(o(n))$. Tras la unión, en cualquier subconjunto deseado de la plantilla podemos fijar m de sus elementos como R y cortar por la mediana de los restantes. Con ello bastará la estimación en esperanza, sin enumerar todos los subconjuntos finales.

## 3. Primera mezcla

Usaremos esta forma del [teorema 1.6 de Tropp](https://arxiv.org/pdf/1004.4389#page=5). Si $Y_i$ son matrices rectangulares independientes no negativas de dimensiones a lo sumo N y sumas por fila y columna acotadas por una constante absoluta, y $\sum_i\mathbb E Y_i$ tiene sumas por fila y columna $O_K(D)$ con $D/\log N\to\infty$, entonces
$$
        \left\|\sum_i(Y_i-\mathbb E Y_i)\right\|_{2\to2}=o(D)
$$
con probabilidad $1-o(1)$. En efecto la norma de cada matriz es acotada por Schur. La suma de varianzas en cada lado está dominada en orden semidefinido por $\sum_i\mathbb E(Y_iY_i^t)$ o su análoga con las transpuestas primero. Ambas tienen sumas por fila $O_K(D)$ por las dos hipótesis. Basta tomar umbral $D(\log N/D)^{1/4}$.

Sea $J=(N/2,N]\cap\mathbb Z$. Para cada una de las tres listas, con alta probabilidad todos los trasladados de $X,-X$ reciben un número acotado de posiciones. En efecto hay $O(N)$ traslaciones relevantes, y la probabilidad de al menos 20 posiciones en una vale a lo sumo $(Knp/N)^{20}=O_K(N^{-2})$. Además, simultáneamente para todo $v\in V$ al menos $n/3$ posiciones k cumplen $v+C_k\in J$ con alta probabilidad por la cota binomial.

Fijar la tercera lista cumpliendo estas condiciones. Para cada $B_j$ formar la matriz de filas U y columnas V
$$
 Y_j(u,v)=\#\{ k:u+B_j=v+C_k\in J\}.
$$
Cada fila tiene suma acotada porque $C_k$ debe caer en $u+B_j-X$ y cada k determina v. Cada columna también porque $C_k$ debe caer en $X+B_j-v$. Las matrices son independientes bajo el condicionamiento, y
$$
 M(u,v)=\mathbb E\left(\sum_jY_j(u,v)\mid(C_k)_k\right)
       =\frac nN\#\{k:v+C_k\in J\}\in[n^2/(3N),n^2/N].
$$
En particular con $D_1=pn^2/N\gg N^{1/4}$, con alta probabilidad $Y=\sum_jY_j$ cumple $\|Y-M\|=o(D_1)$.

También necesitamos sumas por fila y columna de Y de orden $O_K(D_1)$ simultáneamente. Basta aplicar Bernstein escalar a las sumas en cada fila y columna. Los sumandos son independientes acotados bajo el mismo condicionamiento y la suma de varianzas es $O_K(D_1)$. La pérdida $O_K(Ne^{-c_KD_1})$ es despreciable.

## 4. Segunda mezcla

Fijar B y C, ahora como listas, donde todo lo anterior vale, incluida la cota sobre traslaciones para la segunda lista. Para cada $A_i$ poner
$$
 Z_i(u,v)=\#\{(r,j,k):r+A_i=u+B_j=v+C_k\in J,\ r\in R\}.
$$
También tiene sumas acotadas por fila y columna. En efecto para u dado, $B_j\in R+A_i-u$ da a lo sumo una cantidad acotada de j. Cada j determina r y s y hay a lo sumo una cantidad acotada de k en $s-V$, cada uno con su v determinado. Se intercambian los roles para las columnas.

Por la uniformidad de cada $A_i$,
$$
 Z=\sum_i Z_i,\quad \mathbb E(Z\mid B,C)=\frac{mn}N Y,\quad D_2=\frac{mn}N D_1\gg(\log N)^{3/2}.
$$
Así la segunda aplicación de la estimación matricial da
$$
             \|Z-(mn/N)M\|=o(D_2)
$$
con alta probabilidad. En particular el número de incidencias en cualquier recorte $U',V'$ del tamaño requerido es al menos
$$
         \frac{\delta^2}{27}pD_2-o(pD_2)\gg_{K,\delta} W,
         \qquad W=pD_2=m n^3/N .                                 \tag{3}
$$
Aquí la norma se aplica a los dos indicadores de los recortes. Todo lo que precede ocurre con probabilidad $1-o(1)$ para el ensayo fijo, con estimaciones uniformes en los datos. No se ha hecho una unión exponencial con esas pérdidas.

## 5. Carga de una posición

Para cada una de las $3n$ posiciones b sea $L_b$ su número de incidencias de (2) antes de recortar U,V. Demostraremos
$$
                 \mathbb E L_b^2\ll_K (W/n)^2.                   \tag{4}
$$
Fijar su valor. Cada terna $(r,u,v)$ prescribe entonces exactamente un valor para cada una de las otras dos posiciones de su incidencia, o es imposible. Al desarrollar el cuadrado hay tres casos según los índices compartidos entre las dos incidencias aparte de b.

1. Ninguno. La contribución es a lo sumo $O_K(m^2p^4n^4/N^4)$, de orden $(W/n)^2$.
2. Uno. Las dos ternas deben tener la misma diferencia entre las entradas que corresponden a las dos posiciones comunes. Hay a lo sumo $KN$ opciones de esas cuatro entradas por energía de X. Las otras dos entradas cuestan $O_K(p^2)$. Esto da $O_K(Np^2n^3/N^3)$ y su cociente con $(W/n)^2$ es $O_K(N/(m^2 n))$.
3. Ambos. Las dos ternas son traslaciones una de otra. Con $D_S(h)=|S\cap(S-h)|$, el número de opciones se acota por
$$
   \sum_h D_R(h)D_U(h)D_V(h)\le m\sum_h D_X(h)^2\le m K N.
$$
La contribución es $O_K(m N n^2/N^2)$ y el cociente $O_K(N/(mn^2))$.

Por (1) ambos cocientes son acotados. Este argumento trata igual las posiciones de las tres listas y cuenta colisiones de valores aun cuando los índices difieren.

Por (4) y Markov, con probabilidad al menos $3/4$ se cumple $\sum_bL_b^2\ll_K W^2/n$. En intersección con (3), con probabilidad al menos $1/2$ para N grande, cualquier borrado que suprima las incidencias en algún recorte admisible cumple
$$
               W\ll_{K,\delta}\sum_{b\ \mathrm{borrada}} L_b
                  \ll_K (\#\mathrm{borradas})^{1/2} W/\sqrt n.
$$
En consecuencia $\mathbb E F\gg_{K,\delta}n$, como se quería.

## 6. Borrado interno y limitación

Las muestras tienen valores distintos con alta probabilidad porque $n^2/N=o(1)$. Tres representaciones sin orden distintas de una misma suma usarían entonces seis posiciones distintas o cinco si una representación es diagonal. Para un patrón fijo la probabilidad de las igualdades es a lo sumo $N^{-2}$, al revelar el primer par, que tomamos diagonal si existe, y una posición de cada otro par. Hay $O(n^6/N^2)=o(n)$ conflictos en esperanza si $n=o(N^{2/5})$. Borrar una posición por conflicto cuesta $o(n)$ con alta probabilidad y el resultado de §1 sigue impidiendo una extensión densa por cualquier plantilla prescrita.

El umbral del método llega cuando el certificado de tamaño m debe tener $m n^3/N^{3/2}\gg\log N$ con cociente divergente para la segunda mezcla, pero la unión requiere $m\log N=o(n)$. No se calcula el umbral verdadero ni se demuestra una restricción universal para antiguos bloques deterministas.

## 7. Mejora del extremo inferior

Se puede sustituir el extremo inferior de (1) por $C_*(K,\delta) N^{3/8}(\log N)^{1/4}$. Se combinan dos ajustes propuestos en las revisiones.

Tomar $m=\lfloor a n\rfloor$ con a fijo pequeño. La segunda mezcla admite error $\epsilon D_2$ en lugar de $o(D_2)$ para $\epsilon>0$ fijo bastante pequeño según K y $\delta$, pues $D_2\ge (a/2)C_*^4\log N$ y se puede elegir $C_*$ suficientemente grande. Así (3) tiene margen al menos $\delta^2 W/54$ finalmente. Los dos cocientes en §5 tienden a cero para a fijo. En consecuencia $\eta,c$ de §2 se pueden fijar dependiendo sólo de $K,\delta$, con el umbral de N dependiente también de a.

En vez de unir sobre R, elegirlo al azar uniforme dentro de X, independientemente de las muestras. Si éstas son malas para X, fijar a partir de ellas un recorte y un subconjunto infractor. La probabilidad de que R quede en tal subconjunto es al menos $(\delta/(2K))^m$, pues $m=o(p)$. Entonces algún corte de la plantilla sirve para el ensayo fallido. Integrando en el orden inverso, la probabilidad de muestras malas para X es a lo sumo
$$
                 (2K/\delta)^m (1+Kp)e^{-c n}.
$$
Basta fijar a pequeño según c y las constantes y luego $C_*$. Sigue disponible una pérdida exponencial en n para la unión por plantillas, incluso con $\exp(c_0n)$ de ellas para cierta $c_0=c_0(K,\delta)>0$.
