# Estabilidad del orden por intercalados

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Partimos de una sugerencia de la revisión de [cambios](cambios.md) sobre involuciones que casi conmutan. La prueba se aplica a **cualquier cuadrado latino**, sin exigir involuciones entre las filas ni diseños de Steiner.

Si L tiene orden n e I intercalados, poner
$$
          \delta=\frac{n^2(n-1)-4I}{n^3}.
$$
Si $\delta\le 1/10000$, existe una potencia de dos N con
$$
                     n(1-584\delta)\le N\le n(1+216\delta).           \tag{1}
$$
En particular, a distancia relativa al menos $\rho$ de toda potencia de dos se pierde una proporción al menos $\min(1/10000,\rho/584)$ del máximo formal $n^2(n-1)/4$.

## 1. Aproximación por productos de filas

Escribir H para la distancia de Hamming normalizada de permutaciones, invariante por ambos lados. Usar índices y puntos independientes uniformes para cada promedio salvo que se indique lo contrario. Las filas originales son biyecciones $R_i$ de columnas a símbolos. Entonces
$$
         \mathbb E_{i,j} H((R_i^{-1}R_j)^2,1)=\delta.
$$
Cada par de filas distintas excluye del numerador dos posiciones por cada intercalado y la diagonal aporta cero siempre. Elegir b con media en j a lo sumo $\delta$ y poner $F_i=R_b^{-1}R_i$. Así $F_b=1$, y para todo x los $F_i(x)$ son todos diferentes. En particular $H(F_i,F_j)=1$ si $i\ne j$. Poner $s_i=H(F_i^2,1)$. Se tiene
$$
 e=\mathbb E_{i,j}H(F_i F_j,F_j F_i)\le3\delta,
$$
pues puede reemplazarse $F_i$ por su inversa a la izquierda y $F_j$ por su inversa a la derecha, a coste $s_i+s_j$, y comparar después una permutación con su inversa.

Definir $d(g)=\min_\pi\mathbb E_i H(gF_i,F_{\pi(i)})$ minimizando sobre las permutaciones de índices. Se tiene
$$
                  \mathbb E_i d(F_i)\le 3e\le9\delta.                 \tag{2}
$$
En efecto para i,j y un punto o elegir l por $F_l(o)=F_iF_j(o)$. Para otro índice a comparar
$$
 F_i F_j F_a(o),\quad F_i F_a F_j(o),\quad F_a F_i F_j(o)
               = F_a F_l(o),\quad F_l F_a(o).
$$
Al promediar también o cada paso falla con probabilidad a lo sumo e. En el segundo se usa que $F_j(o)$ es uniforme e independiente de i,a. En el último l es uniforme incluso condicionando a o,j y es independiente de a. Para i,j,o fijos, $F_a(o)$ es uniforme al variar a, de modo que la comparación total acota $H(F_iF_j,F_l)$. Para i,o fijos la asignación de j a l es biyectiva. Minimizar sobre esas asignaciones antes de promediar sólo mejora la cota.

## 2. Un cociente exacto

Sea $\epsilon=1/64$. Llamar bueno a i si $d(F_i)\le\epsilon$ y $s_i\le1/8$. Por (2) hay al menos $(1-584\delta)n$ buenos, incluido b. La función d es simétrica respecto a inversión y subaditiva en el producto por invertir y componer respectivamente las asignaciones.

Sea $T=\{F_j F_i^{-1}:i,j\text{ buenos}\}$. Contiene a 1 y a cada fila buena, es simétrico y $d(g)\le1/32$ para $g\in T$.

* Dados $g,h\in T$, en las dos asignaciones que realizan sus mínimos existe i con suma de costes a lo sumo $1/16$. Como las filas son idénticas o están a distancia uno, $H(g,h)\le1/16$ o $H(g,h)\ge15/16$. La primera alternativa define una equivalencia por la desigualdad triangular y esa separación.
* Para $g,h\in T$ tenemos $d(gh)\le1/16$. En la asignación óptima al menos la mitad de índices tienen coste a lo sumo $1/8$. Hay alguno de estos con i y su imagen j buenos, pues $2\cdot584\delta<1/2$. Entonces $gh$ dista a lo sumo $1/8$ de $F_j F_i^{-1}\in T$.
* Multiplicar clases aproximando así el producto real. Dos opciones con representantes equivalentes dan resultados a distancia a lo sumo $2/8+2/16<15/16$, equivalentes. Para tres factores las dos asociaciones están a distancia a lo sumo $2/8$ cada una del producto real, luego también son equivalentes. La clase de la identidad y las clases de los inversos sirven como tales por poder elegir esos representantes exactos. Se obtiene un grupo de orden N.

## 3. Talla del grupo

Las filas buenas pertenecen a clases distintas y sus cuadrados tienen clase identidad, pues $s_i\le1/8$. De aquí la parte inferior de (1). Para la superior, escoger en cada clase un representante g. Hay al menos $3n/4$ parejas $(i,j)$ de su asignación con $H(g,F_jF_i^{-1})\le1/8$, por $d(g)\le1/32$. Las parejas de clases distintas son disjuntas por separación. Tras exigir i,j buenos quedan al menos $n/2$ parejas por clase pues $2\cdot584\delta<1/4$. Cada una representa la misma clase y tiene coste de transporte a lo sumo $d(F_i)+d(F_j)$. Elegir en cada clase el representante de esas parejas de menor cota. Los nuevos representantes tienen
$$
  \sum_g d(g)\le \frac2n\sum_{i,j}(d(F_i)+d(F_j))\le36\delta n .
$$
Usar de nuevo sus asignaciones, sin exigir ahora que i,j sean buenos. Contar las parejas de coste a lo sumo $1/6$ da al menos $n(1-6d(g))$ por clase y sigue habiendo disjunción entre clases. Como hay $n^2$ parejas posibles, resulta $N\le n+216\delta n$.

Finalmente más de tres cuartas partes del grupo tienen cuadrado identidad por (1) y las filas buenas. Para cualquier elemento x de cuadrado identidad hay más de la mitad de elementos y tales que y y xy tienen cuadrado identidad. Todos conmutan con x, por lo que su centralizador es el grupo entero. El centro tiene más de la mitad y por tanto el grupo es abeliano. El núcleo del cuadrado también tiene más de la mitad, luego el grupo es elemental abeliano de exponente divisor de dos. Esto demuestra (1).

En el problema 835 esto restringe cada cuadrado de [cambios](cambios.md) cuando k está lejos de las potencias de dos. Falta una cota inferior de intercalados impuesta por la coloración para que tal restricción pudiera llevar a una contradicción.

## 4. La tabla y un ajuste de constantes

La [revisión](../review-835-estabilidad.md) propuso la siguiente optimización. Para $\delta\le1/1600$ se puede tomar
$$
                  (1-33\delta)n\le N\le (1+90\delta)n .
$$
El grupo de orden N permite etiquetar por separado, inyectivamente, subconjuntos de filas, columnas y símbolos, de al menos $(1-252\delta)n$ elementos en cada clase. En al menos $(1-799\delta)n^2$ casillas están presentes las tres etiquetas y la etiqueta del símbolo es la suma de las otras dos en el grupo.

En §2 tomar como buenos sólo los índices con $d(F_i)\le1/28$, perdiendo a lo sumo $252\delta n$. La dicotomía de distancias en T es ahora $\le1/7$ o $\ge6/7$. Redondear con radio $21/100$, pues
$$
   1-\frac{1/7}{21/100}=\frac{47}{147}>\frac{504}{1600}.
$$
La independencia de los representantes y la asociatividad usan $2(21/100)+2/7<6/7$ y $4(21/100)<6/7$. Para §3 usar en las dos rondas el umbral $2/5$, pues $4/5<6/7$ y $1-5/28-504/1600>1/2$. Así se conserva $\sum_g d(g)\le36\delta n$ y se obtiene la cota superior con 90. Las filas buenas con $s_i\le21/100$ tienen clase de cuadrado identidad y hay al menos $(1-257\delta)n$, más de las tres cuartas partes de N.

Para la cota con 33, si $d(F_i)\le(2/5)(1-504/1600)=.274$, en su asignación hay alguna pareja j,l de índices buenos con $H(F_i,F_l F_j^{-1})\le2/5$, por promedio entre las parejas buenas. Dos filas de este tipo no se pueden asociar a una misma clase porque $4/5+1/7<1$. Se retienen al menos $(1-9\delta/.274)n\ge(1-33\delta)n$ filas.

Por último, en la comparación de §1 elegir o de modo que para $F_l(o)=F_iF_j(o)$ se tenga
$\mathbb E_{i,j}H(F_iF_j,F_l)\le9\delta$.
Para cada i bueno etiquetar la fila i por la clase de $F_i$. Hacer lo mismo para la columna $F_i(o)$ y el símbolo $R_b F_i(o)$. Son etiquetas inyectivas en cada lista. En la casilla de fila i y columna $F_j(o)$ el símbolo es $R_b F_l(o)$. Para i,j uniformes también l es uniforme, y la fracción de casos con alguno de los tres índices malo es a lo sumo $756\delta$. En el resto basta $H(F_i F_j,F_l)\le21/100$ para que se cumpla la ecuación de grupo. La pérdida adicional es a lo sumo $9\delta/(21/100)<43\delta$.

## 5. Recuperar más etiquetas que sólo las filas buenas

La adenda de la [misma lectura](../review-835-estabilidad.md) permite mejorar 799 a 116 y 33 a 32 sin alterar el grupo obtenido. Para cada fila i con $b_i=d(F_i)/.685\le.42$, elegir una pareja buena j,l en su asignación con
$$
               H(F_i,g_i)\le b_i,\qquad g_i=F_l F_j^{-1}\in T.
$$
Basta promediar en las parejas buenas, al menos $.685n$. Etiquetar por la clase de $g_i$, en las mismas tres listas de posiciones del cierre de §4. La inyectividad usa $2(.42)+1/7<1$. Hay al menos $(1-32\delta)n$ etiquetas pues $9/(.685\cdot.42)<32$.

Con la misma base o de §4 y l definido allí, si
$$
                 H(F_iF_j,F_l)+b_i+b_j+b_l\le .42,
$$
existen las tres etiquetas y $H(g_i g_j,g_l)\le.42$. El redondeo del producto en T queda a distancia a lo sumo $.42+.21<6/7$ de $g_l$, luego coincide la clase. La proporción de fallos no pasa de $(9+27/.685)\delta/.42<116\delta$.
