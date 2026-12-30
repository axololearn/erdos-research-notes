# Coste mínimo de alterar las comparaciones en Cramér

30 de diciembre de 2026 UTC. Considerar el [modelo independiente](cramer.md), sin suponer nada sobre la veracidad de este modelo para los primos. Se compara con [edición](edicion.md) y [la variante bajo RH](selberg.md). Cada cambio de posición se cobra por el índice, independientemente de cuánto varíe el valor. No usamos una distancia entre conjuntos sin etiquetas.

## 1. Enunciado

Casi seguramente, simultáneamente para **toda** sucesión estrictamente creciente de enteros positivos $b_j$ que puede depender de la sucesión completa $a_j$ del modelo, si
$$
   \beta=\limsup_{n\to\infty}\frac{\log(1+\#\{j\le n:b_j\ne a_j\})}{\log n}<2/3,
$$
entonces
$$
   \limsup_{j\to\infty}
    \frac{\min_{1\le i<j}(b_{j+i}+b_{j-i}-2b_j)}{(\log j)^2}
                 \ge 2/3-\beta .                            \tag{1}
$$
Se necesita así exponente al menos $2/3$ para destruir el límite superior infinito.

Trabajamos en $X=2^m$, con $L=\log X$ y $h,H,t$ de [Cramér §1](cramer.md). Fijar $0<c<2/3$, elegir $\varepsilon>0$ suficientemente pequeño según c y escribir $X\le x=a_j<2X$. Primero buscaremos muchos centros con comparación creciente en la distancia, después habrá que limitar su concentración espacial. Se necesitan ambos controles, pues un mismo extremo cambiado puede intervenir en muchas comparaciones.

## 2. Una separación creciente

En el suceso $F_{2H}(x)$ de [Cramér §3](cramer.md), imponer además en los saltos $L^{10}\le i\le H$ que la diferencia de distancias sea
$$
                       \ge t+\sqrt i/L^4.                      \tag{2}
$$
Condicionada a la selección de x, la probabilidad de este suceso reforzado es $\gg_c X^{-c}/\sqrt H$. Basta verlo con las diferencias de geométricas de parámetro $p=1/\log x$, por el mismo acoplamiento y descarte binomial. Al restar t al primer incremento se paga $(1-p)^t$ como en (3) de Cramér.

Para la caminata simétrica $S_i$ resultante se tiene con $y\ge0$, $n\ge1$
$$
       \Pr(\min_{0\le i\le n}S_i\ge -y)
             \ll \frac{(1+y)\log(2n)}{\sqrt n}.               \tag{3}
$$
En efecto, partir en el primer mínimo como antes. Para que se dé en j positivo el camino revertido debe ser estrictamente positivo hasta j y terminar en $[0,y]$. La primera mitad cuesta $O(j^{-1/2})$ por [Cramér §2](cramer.md). Condicionando por ella la segunda parte cuesta $O((1+y)/\sqrt j)$ por máxima masa puntual. Esta última es $O(1/\sqrt j)$ uniformemente porque la función característica de una diferencia de geométricas es
$$
          \frac{p^2}{p^2+2(1-p)(1-\cos u)}\le e^{-c_0 u^2}
          \qquad (|u|\le\pi,\ p\le1/2),
$$
y basta integrar su potencia de orden al menos $j/2$.

Queda la otra parte del camino con coste $O((n-j+1)^{-1/2})$. Sumar en j, separando en $n/2$ y añadiendo el caso $j=0$, da (3).

Poner ahora $r=2^l$ y considerar la primera visita a $[0,\sqrt{2r}/L^4]$ en $[r,2r)\cap[1,H]$ de una trayectoria que hasta entonces no haya bajado de cero. La probabilidad de llegar viva hasta r es $O(1/\sqrt r)$. En la visita queda al menos H de horizonte y por (3) el coste adicional de no bajar de cero hasta $2H$ es
$$
              O((1+\sqrt r/L^4)L/\sqrt H).
$$
La independencia del futuro se aplica condicionando al instante y al prefijo de la primera visita. Sumando para $r\ge L^{10}/2$ hasta H se pierde $o(1/\sqrt H)$, frente a la probabilidad de supervivencia $\gg1/\sqrt H$. Esto prueba la cota para (2).

Contar como centros marcados los x seleccionados que cumplen el suceso reforzado. La misma prueba de segundo momento de [Cramér §4](cramer.md) sigue vigente, pues sólo se duplica el radio de dependencia y las mayorantes para ventanas pequeñas no cambian. Casi seguramente, para todo X de las escalas indicadas suficientemente grande, hay al menos
$$
                      X^{2/3-c-\varepsilon}                    \tag{4}
$$
centros marcados.

En los saltos $H<i<j$ se tiene simultáneamente
$$
           a_{j+i}+a_{j-i}-2a_j\ge i^2/(X L^3).                \tag{5}
$$
En [Cramér §5](cramer.md) usar el redondeo hacia arriba del miembro derecho en lugar de t. El coste adicional de esa cantidad de posiciones es $O(1+u^2/(XL^3))$ y queda absorbido por la diferencia de medias $\gg u^2/(XL^2)$, con $u=x-a_{j-i}\ge i$. Tanto (2) como (5) se entienden aplicadas simultáneamente a los marcados.

## 3. Densidad en intervalos

Casi seguramente, para X suficientemente grande, **cualquier** intervalo de D índices con $1\le D\le H$ contiene a lo sumo
$$
                         X^{4\varepsilon}\sqrt D              \tag{6}
$$
marcados. Primero probar la cota $X^{3\varepsilon}\sqrt W$ para intervalos de W posiciones enteras de la variable x, con $1\le W\le HL^4$. Sólo se cuentan posiciones en $[X,2X)$.

Elegir un entero fijo $k>4/\varepsilon$ y posiciones distintas $x_1<\cdots<x_k$ en tal intervalo. Para cada i sea $d_i$ la distancia a la más cercana de las otras posiciones. La probabilidad conjunta de que todas sean marcadas está acotada por
$$
           \prod_{i=1}^k\frac{C L^3}{\sqrt{\min(d_i,h)}} .
$$
Si $d_i<100L^4$ basta la unidad. En caso contrario usar $G_{r_i}(x_i)$ con $r_i=\min(h,\lfloor d_i/(61L)\rfloor)$, cuyas ventanas son disjuntas. Se usa la segunda estimación de (4) de Cramér incluso omitiendo la ganancia $X^{-c}$.

Cambiar el mínimo con h por $d_i$ en todos los factores cuesta a lo sumo $(C X^\varepsilon L^2)^k$. Cada $d_i$ es uno de los $k-1$ huecos consecutivos $g_j$. Fijar cuál y después sumar sobre las descripciones posibles. Si un hueco aparece $\nu$ veces, con $\nu\in\{0,1,2\}$, su suma independiente cuesta
$$
               \sum_{g=1}^{W}g^{-\nu/2}\ll L W^{1-\nu/2}.
$$
Hay a lo sumo W elecciones iniciales y las multiplicidades suman k. Por tanto si B es el número de marcados del intervalo,
$$
                \mathbb E\binom Bk
                \le (C X^\varepsilon L^6)^k W^{k/2}.
$$
La probabilidad de superar $X^{3\varepsilon}\sqrt W$ es $\ll_k X^{-2k\varepsilon}L^{6k}$, suficiente para sumar en los $O(X^2)$ intervalos y en las escalas.

Por último casi seguramente el mayor salto de la sucesión hasta índice $6X$, incluyendo desde el cero inicial, es $O(L^2)$ para todo X grande. Basta que haya $6X$ seleccionados hasta $X^2$, lo cual se sigue de la estimación global de Cramér, y que no haya $20L^2$ posiciones consecutivas sin seleccionar allí. Esta última probabilidad de fallo es $O(X^2\exp(-9L))$ por independencia, cubriendo aparte las dos primeras posiciones. Así D índices relevantes ocupan un intervalo de a lo sumo $O(DL^2)$ posiciones y se obtiene (6).

## 4. Coste de mover un extremo

Fijar una realización donde todo lo anterior valga para cada elección racional de parámetros y tomar una sucesión modificada como en §1. Elegir $c<2/3-\beta$ positivo racional y $\varepsilon>0$ racional suficientemente pequeño. Entre los primeros $6X$ índices se cambian $\le X^{\beta+\varepsilon}$ valores para X grande. Cada intervalo maximal consecutivo de r cambios que toque un índice $\le4X$ tiene extremo derecho seguido de un índice intacto antes de $6X$. Usar también el índice auxiliar cero con valor intacto cero si hace falta. Por crecimiento estricto, cada valor cambiado en esa tirada difiere del original en $O(rL^2)$ a lo sumo, al encerrarlo entre los dos valores intactos adyacentes.

Excluir los centros cambiados. Si en una comparación de un centro marcado restante la diferencia baja del umbral $t-1$, al menos un extremo cambió. Asignar el centro a una tirada que contenga dicho extremo, eligiendo una de mayor largo entre las que participan si hay dos. Los dos índices de los extremos son menores que $4X$. La diferencia original era por tanto a lo sumo $t+O(rL^2)$. Para el salto i de tal comparación se tiene
$$
 \begin{array}{ll}
             i\le C r^2 L^{12} &\text{si } i\le H,\\
             i\le C\sqrt{Xr}\,L^3 &\text{si }i>H.
 \end{array}
$$
La primera fila se sigue de (2) y absorbe los saltos menores que $L^{10}$. La segunda es (5) usando $t=O(L^2)$.

Para $i\le H$, todos esos centros de una misma tirada caben en un intervalo de longitud $O(\min(H,r^2L^{12}))$ pues $r\le H$. Por (6), dividiendo en un número acotado de tramos si hace falta, son $O(X^{4\varepsilon}r L^6)$. Para $i>H$ sólo es posible si $C\sqrt{Xr}L^3\ge H$. En ese caso dividir el intervalo de centros posibles en $O(\sqrt{Xr}L^3/H)$ tramos de longitud H. Por (6) el coste es a lo sumo
$$
       O\left(X^{4\varepsilon}\sqrt{Xr/H}\,L^3\right)
              = O(X^{4\varepsilon}r L^6),
$$
pues $r\gg H^2/(XL^6)$ y $H^3\ge X^2$.

El total de centros excluidos o asignados es $O(X^{\beta+5\varepsilon}L^6)$, menor que (4) por elección de $\varepsilon$. En algún centro las comparaciones modificadas son por tanto todas al menos $t-1$. Puesto que $\log j\sim L$ por Cramér, resulta (1) haciendo tender c a $2/3-\beta$ por debajo.

## 5. Bajar por la izquierda sin crear nuevas excepciones

El siguiente procedimiento es determinista. Tomar una sucesión creciente de enteros positivos $a_j$ con
$$
     a_j\sim j\log j,\qquad d_j=a_{j+1}-a_j\le j^{o(1)},
$$
y umbrales enteros $T_j\ge1$ no decrecientes. Se llamará excepcional a j si el mínimo simétrico de $a_j$ excede $T_j$. Por cada excepcional j suficientemente grande considerar la corrección en sus predecesores
$$
 \begin{aligned}
   v_{j,0}&=a_j,\\
   g_{j,r}&=\max(1,d_j-rT_j),\\
   v_{j,r}&=a_j-\sum_{s=1}^r g_{j,s},\qquad 1\le r<j .
 \end{aligned}
$$
Poner $b_i$ igual al mínimo de $a_i$ y de todos los $v_{j,j-i}$ con $j\ge i$ excepcional y suficientemente grande.

Supondremos además que
$$
 a_j-a_{j-r}\ge 2r\qquad
        (j^{o(1)}\le r<j)                                      \tag{7}
$$
en el sentido de que existe una función $\rho(j)=j^{o(1)}$ a partir de la cual r satisface esta desigualdad. Como $\sum_{s\le r}g_{j,s}\le r+d_j^2$, sólo puede cambiar un valor por esta corrección si $r\le \rho(j)+d_j^2=j^{o(1)}$. Así el mínimo se toma entre finitos valores pertinentes y es positivo, empezando en j grande. Además $b_{i+1}\ge b_i+1$ porque cada candidato en $i+1$ se prolonga a i con pérdida de al menos uno.

Si $b_i=a_i$ y el índice no era excepcional, los extremos sólo han bajado y la comparación original de coste a lo sumo $T_i$ sigue sirviendo. Para uno excepcional que permanece intacto, elegir salto uno, de coste a lo sumo $d_i-g_{i,1}\le T_i$. Finalmente si gana $v_{j,r}$ estrictamente sobre $a_i$, con $r=j-i>0$, los vecinos están acotados superiormente por $v_{j,r-1}$ y $v_{j,r+1}$. Así el mismo salto uno cuesta a lo sumo
$$
                g_{j,r}-g_{j,r+1}\le T_j,\qquad j=i+i^{o(1)}. \tag{8}
$$
Estas verificaciones son para i suficientemente grande y permiten cualquier número de solapamientos.

Sea $\gamma$ el límite superior del logaritmo de uno más el número de excepcionales hasta n, dividido por $\log n$. Hay a lo sumo $n^{\gamma+o(1)}$ índices cambiados hasta n. En efecto sólo importan los excepcionales hasta $2n$ y cada uno paga un número subpotencial de posiciones, uniformemente en ese intervalo. La magnitud de cada cambio también es a lo sumo $i^{o(1)}$.

## 6. Exactitud de (1)

Casi seguramente el modelo de Cramér cumple las hipótesis de §5. Para (7) basta observar que la brecha total entre los índices j y $j-r$ para $r\ge j/2$ es suficientemente grande por el equivalente global. Para $r<j/2$ en un bloque $N\le j<2N$ las posiciones correspondientes están entre $N/2$ y $N^2$ para N grande. Si falla (7), un intervalo de $2r$ enteros tiene al menos r seleccionados. La probabilidad para cada intervalo es $\le 2^{2r}(1/\log(N/2))^r$. Sumando para $r\ge\log^2 N$ y en los bloques diádicos basta por Borel–Cantelli.

Para $0\le\beta_0<2/3$ fijar $c=2/3-\beta_0$ y $T_j=\max(1,\lceil c(\log j)^2\rceil)$. Por [Cramér (2)](cramer.md), $\gamma\le\beta_0$, aplicando la cota superior con cualquier $0<c'<c$, pues $\log j\sim\log a_j$, y pasando a $c'\uparrow c$. Aquí se incluye $c=2/3$ por aproximación. Por (8) la sucesión b obtenida tiene límite superior normalizado a lo sumo c. Por (1) necesariamente alcanza c y el exponente efectivo de los cambios es exactamente $\beta_0$.

En el extremo $\beta_0=2/3$ tomar $T_j=2$. Por la misma cota en cero se obtiene $\gamma\le 2/3$ y todos los mínimos simétricos modificados son finalmente a lo sumo dos. Por (1) los cambios tienen exponente exactamente $2/3$. Quedan infinitos mínimos estrictamente positivos, pues para cada pendiente irracional creciente sin cota el mínimo global de $b_i-\lambda i$ existe y es único por $b_i\sim i\log i$ e integridad, sus índices escapan a infinito y toda comparación simétrica da entonces una diferencia positiva en ese índice. Así el límite superior normalizado es cero.

Estas construcciones no requieren RH. Son afirmaciones sobre las realizaciones del modelo de Cramér. Para la sucesión de primos verdaderos, (7) es inmediata por paridad salvo el salto que toca al dos, con margen por el equivalente global. El control subpotencial de todas sus brechas es una hipótesis adicional sin probar. Por otra parte, en el modelo las modificaciones de §5 no garantizan evitación de factores primos pequeños como en [edición](edicion.md).

## 7. Coste en valores modificados sólo a la derecha

Como observó un revisor de §6, allí cabe tomar $T_j=1$ en el extremo. Se obtiene entonces límite superior sin normalizar **exactamente uno**, por la integridad y los centros positivos. Damos ahora una construcción alternativa que permite controlar el número de cambios sin suponer (7) ni tener cota sobre las brechas.

Sea a cualquier sucesión estrictamente creciente de enteros positivos, y $T_j\ge1$ enteros no decrecientes. Para cada excepcional j de §5 marcar la parábola a la derecha
$$
          f_j(r)=a_j+r+T_j r(r+1)/2 \qquad (r=0,1,\ldots).
$$
Tomar $b_i$ igual al menor de $a_i$ y de las $f_j(i-j)$ disponibles con $j\le i$. El resultado es positivo y estrictamente creciente. En efecto la nueva opción en la posición $i+1$ sólo reproduce $a_{i+1}$, y las otras crecieron al menos uno. En i intacto no excepcional se mantiene el testigo original para $T_i$. En i intacto excepcional sirven $b_{i-1}\le a_i-1$ y $b_{i+1}\le a_i+1+T_i$. En i cambiado la parábola ganadora acota sus dos vecinos por arriba y su segunda diferencia es $T_j\le T_i$. Se logra pues en cada i desde dos un mínimo simétrico a lo sumo $T_i$. Si $d_j\le j^{o(1)}$ como en §5, esta parábola cambia a lo sumo $j^{o(1)}$ posiciones, ya que un cambio con $i=j+r$ exige $r^2/2<r\,i^{o(1)}$. Así también se deduce la parte constructiva de §6.

Para todo N sea $\mathcal E_N$ el conjunto de excepcionales hasta N. Se cumple
$$
         \#\{i\le N:a_i\ne b_i\}
             \le 3\sqrt{2a_N \sum_{j\in\mathcal E_N}1/T_j}.  \tag{9}
$$
De cada j con algún descenso estricto causado por su parábola hasta N tomar el tramo real $[j,j+r]$ hasta el último tal descenso. Exige $a_{j+r}-a_j>T_j r^2/2$. Retener ávidamente tramos cerrados disjuntos por orden no creciente de longitud, rompiendo arbitrariamente los empates. La unión de todos está contenida en la de los retenidos ampliados al triple con el mismo punto medio. Cada cambio en i aporta todo el intervalo $[i-1,i]$ a la unión. Sumando sobre los retenidos, $\sum T_jr^2\le2a_N$ por disjunción y se concluye por Cauchy.

En particular para los primos reales y cualquier $\omega(j)\to\infty$ se puede garantizar un mínimo a lo sumo $\log j/\omega_0(j)$ para j grande, donde $\omega_0\to\infty$ se elige suficientemente despacio con $\omega_0\le\omega$, mediante cambios de densidad cero. Basta tomar $T_j=\max(1,\lceil\log j/(\log\log j)^{c/2}\rceil)$ para j grande, extendido monótonamente, con el exponente c de [tasa](tasa.md). Usar $|\mathcal E_N|\ll N/(\log\log N)^c$ y dividir la suma de (9) en $\sqrt N$ para obtener $O(N/(\log\log N)^{c/4})$ cambios. En esta aplicación **todos los cambios disminuyen** el valor de su posición y sólo se alteran índices posteriores a un centro excepcional.
