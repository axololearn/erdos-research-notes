# Los dos sentidos de un ciclo de tres puntos

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Esta nota parte de la [identidad de transposiciones de José Bernabeu Navarrete](https://erdosproblemaday.com/submission/8n2wrv). El argumento usa cualquier par de sistemas, no necesariamente miembros de una partición completa.

Sean $k\ge4$ par y A,D dos sistemas $S(k-1,k,2k)$ sobre un mismo conjunto V, permitiendo intersección o coincidencia. Escribir
$$
 B=\frac1{k+1}\binom{2k}k,\quad
 K=\frac{B}{2(2k-1)},\quad
 I(A,D)=|A\cap D|=2L .
$$
Todo sistema tiene B bloques y es cerrado por complemento, como se recuerda en [tres bloques, sección 2](triples.md). Así L es entero y también K, pues
$K=\binom{2k-2}{k-1}/(k(k+1))$ y, por ejemplo, $2K$ es la diferencia entre dos enteros pares en la identidad de transposición de abajo.

## 1. Una forma alternante

Para $i,j,l$ distintos sea $N_{ij,l}$ el número de conjuntos T de $k-1$ puntos fuera de $\{i,j,l\}$ con $T+i\in A$, $T+j\in D$. Definir
$$
                c_{AD}(i,j,l)=N_{ij,l}-N_{ji,l}.
$$
Con la convención de valor cero para puntos repetidos, c es alternante en los tres puntos, cambia de signo al intercambiar los dos sistemas y cumple
$$
 \sum_{l\in V} c_{AD}(i,j,l)=0,\qquad
 c_{AD}(i,j,l)\equiv K-L\pmod 2 \quad (i,j,l\ {\rm distintos}).          \tag{1}
$$

Para probar la alternancia falta $c_{AD}(i,j,l)+c_{AD}(i,l,j)=0$. Escribir $a_i(T)=[T+i\in A]$ y análogamente $d_i(T)$. Sea $r_D(T)$ el número de extensiones de T en D que omiten los tres puntos. Tenemos $d_i+d_j+d_l=1-r_D$. La suma a anular es por tanto
$$
                  \sum_T(a_i-d_i)-\sum_T(a_i r_D-d_i r_A).
$$
El primer sumatorio es cero por las cuentas de un diseño para la pertenencia de i y la ausencia de j,l. Para el segundo,
$$
  \sum_T a_i(T)r_D(T)
  =\sum_{\substack{S\in D\\S\cap\{i,j,l\}=\emptyset}}(1-[S\in A]).
$$
En efecto, al fijar S las posibilidades de T se obtienen quitándole un punto. El conjunto $S+i$ contiene exactamente un bloque de A. La derecha es simétrica al intercambiar A y D, pues ambos tienen igual número de bloques que evitan los tres puntos. La suma en l de (1) se anula porque cada transición $T+i\in A,T+j\in D$ sin excluir l tiene exactamente $k-1$ opciones de l exterior a $T+i+j$. El complemento intercambia los dos sentidos de la transición.

Denotar por $I_{ij}$ el número de bloques comunes que contienen ambos puntos. La identidad citada para $\tau=(ij)$ es
$$
          I(A,D)+I(A,\tau D)=2K+6I_{ij}.
$$
En $I(A,\tau D)$ hay $2I_{ij}$ bloques con ambos puntos o ninguno. Los otros se reparten a partes iguales entre los dos sentidos de la transición por complemento. El número de transiciones en un sentido es $N_{ij,l}+N_{ji,l}$, pues para las que usan l basta complementar. Por tanto
$$
                 N_{ij,l}+N_{ji,l}=K-L+2I_{ij}.
$$
Restar en vez de sumar da la misma paridad y prueba (1).

## 2. Intersecciones con los dos ciclos

Tomar $\sigma$ que envía $j\mapsto i$, $l\mapsto j$, $i\mapsto l$. Los bloques que no se mueven son los que contienen los tres puntos o ninguno. En $I(A,\sigma D)$ los que contienen exactamente uno contribuyen $N_{ij,l}+N_{jl,i}+N_{li,j}$. Los que contienen dos contribuyen lo mismo por complemento. La diferencia con la permutación inversa es por tanto
$$
 I(A,\sigma D)-I(A,\sigma^{-1}D)=6c_{AD}(i,j,l)
                     \equiv 6(K-L)\pmod {12}.                         \tag{2}
$$
Esto también se aplica después de una permutación arbitraria del segundo sistema.

Si k es potencia de dos, K es impar. En efecto, $v_2\binom{2k}k$ es el número de unos binarios de k por Legendre y los denominadores $k+1$ y $2k-1$ son impares. Para dos sistemas disjuntos entonces todos los c sobre tres puntos distintos son impares. Dado un par ordenado de puntos, las orientaciones positivas y negativas según el tercero tienen igual suma en valor absoluto por (1), y ninguna se anula. En particular las dos intersecciones en (2) nunca son iguales.

Para $k=16$ se tiene $K=570285$. El resultado módulo tres de Bernabeu Navarrete da que dos sistemas cualesquiera tienen intersección múltiplo de seis, pues $3\mid B$. Así, partiendo de dos disjuntos, en cada ciclo de tres puntos y su inverso una de las intersecciones es múltiplo de doce y la otra es seis módulo doce.

## 3. Rango y restricciones a simetrías

Supóngase k potencia de dos y A,D disjuntos. Para cada i fijo la matriz alternante entera $(c_{AD}(i,j,l))_{j,l\ne i}$ tiene rango $2k-2$ sobre los racionales y sobre el cuerpo de dos elementos. La suma de cada fila es cero. Al reducir módulo dos la matriz es uno fuera de la diagonal y cero en ella, de orden impar $2k-1$. Su núcleo consta exactamente de los múltiplos del vector constante. De aquí también la afirmación racional por los menores.

En una partición completa, para cada terna fija la matriz alternante sobre los $k+1$ colores dada por $(c_{AD}(i,j,l))_{A,D}$ tiene rango k sobre ambos cuerpos. Al sumar una fila se obtiene cero, pues en cada T hay exactamente un color para $T+j$ y para $T+i$, y las sumas de $a_i$ y $a_j$ son iguales por las cuentas de diseño. Se concluye por el mismo argumento.

Una permutación que preserve individualmente dos sistemas disjuntos no puede estabilizar una terna de puntos e inducir en ella una transposición. Una que intercambie los dos sistemas no puede estabilizar una terna e inducir una permutación par en ella. Ambas conclusiones se siguen del signo de c, sin presuponer un grupo que actúe sobre los demás colores. Por ejemplo, si A y una imagen $\pi A$ son disjuntos y $\pi^2 A=A$, entonces $\pi$ no puede tener tres puntos fijos ni un ciclo de longitud tres.

Ninguna de estas condiciones excluye los sistemas asimétricos de la pregunta.

### Extensión de la revisión a las potencias

La [segunda lectura](../review-835-orientaciones.md) añade lo siguiente. Si una permutación de orden par conserva individualmente A y D, su potencia de orden dos no tiene puntos fijos. En efecto, una transposición de la involución junto con un fijo contradiría la propiedad de las ternas. Luego todos sus ciclos tienen la misma valoración 2 de su tamaño que el orden de la permutación. Esto vale también si intercambia A y D y el orden es divisible por cuatro. Si intercambia las clases y el orden es dos módulo cuatro, la involución intercambia las clases y deja fijos a lo sumo dos puntos. Son justamente los puntos de los ciclos impares de la permutación original, así que no hay ciclos impares o hay dos puntos fijos.
