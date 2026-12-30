# Con RH basta cambiar $N^{2/3+o(1)}$ posiciones

30 de diciembre de 2026 UTC. [Problema y fuentes](frontera.md), [versión incondicional](edicion.md). Suponemos RH **en toda esta nota**. En la construcción de edición podemos obtener simultáneamente

$$
  \#\{n\le N:a_n\ne p_n\}\le N^{2/3+o(1)},\qquad
  \max_{n\le N}|a_n-p_n|\le N^{1/2+o(1)} .
$$
Se mantienen la evitación de divisores hasta $(\log n)^\alpha$ para cada $\alpha<1/2$, el límite superior dos para el mínimo simétrico y su separación de las diferencias en los primeros $\exp(bU(n))$ saltos. La cota puntual clásica de RH por sí sola, usada en lugar del resto incondicional de edición, sugeriría la pérdida de exponente $3/4$. Aquí se escogen las alturas con la ayuda de una media cuadrática, conservando la posibilidad de pagar un salto que termine en una zona distinta. No se deduce una respuesta al 454.

## 1. Cartas lineales locales

Para cada cubo m suficientemente grande poner
$$
 G_m(j)=p_m+(j-m)\log p_m,\qquad
 E_m=m^{1/3}+\max_{|j-m|\le 100m^{2/3}}|p_j-G_m(j)|.
$$
Probamos
$$
       E_m\le m^{1/2+o(1)},\qquad
       \sum_{N\le m\le 2N}E_m^2\le N^{1+o(1)},                     \tag{1}
$$
donde sólo se suman cubos. Se usa $\vartheta(t)=\sum_{p\le t}\log p$ y $Z(t)=\vartheta(t)-t$. La cota puntual clásica bajo RH es $Z(t)\ll\sqrt t\log^2t$. Escribir $X=N\log N$, $h=10000N^{-1/3}$.

Por [Cully-Hugill y Dudek, teorema 1](https://arxiv.org/pdf/2206.00433#page=2) se tiene para $0<s\le h$ y N suficientemente grande
$$
        \int_{X/8}^{8X}|Z(te^s)-Z(t)|^2dt\ll s X^2\log^2 X .
$$
En efecto $e^s-1\le2h$ queda bajo su umbral fijo. Para pasar al máximo en $0\le s\le h$ tomar $J=\lceil2\log_2 X\rceil$ subdivisiones binarias sucesivas de $[0,h]$. Cualquier $[0,s]$ se descompone en a lo sumo una celda por nivel $0,\ldots,J$ más una fracción final de longitud $\le h2^{-J}$. Esta última produce error $O(\log X)$ al recorrer un intervalo de longitud menor que uno. El cuadrado del incremento total se domina por $J+2$ veces la suma de cuadrados sobre **todas** las celdas de todos los niveles, incluida una cota $O(\log^2 X)$ para la fracción final. Para la celda de inicio a y longitud b el cambio de variable $u=te^a$ cuesta un factor acotado y se aplica la estimación anterior con s igual a b. Cada nivel paga en total $O(h X^2\log^2 X)$. El mismo argumento con celdas en $[-h,0]$ da, sumando,
$$
  M(t)=\sup_{|s|\le h}|Z(te^s)-Z(t)|,\qquad
  \int_{X/4}^{4X}M(t)^2dt\ll h X^2\log^4X.                       \tag{2}
$$
El término de la última fracción queda absorbido pues $hX\to\infty$.

Para cada m del bloque, los índices de su ventana tienen primos en $[X/2,3X]$. Además
$$
 |p_j-p_m|\le |j-m|\log(3X)+O(\sqrt X\log^2 X)
              < 300 X N^{-1/3}
$$
por la cota puntual de Z y la suma de logaritmos. Al restar $(j-m)\log p_m$ de la diferencia de las dos funciones $\vartheta$, queda un error $O(N^{1/3})$ por variación del logaritmo. Esto da la primera parte de (1). Para la segunda integrar sobre los intervalos
$$
                     I_m=[p_m,p_m+X N^{-1/3}].
$$
Son disjuntos para N grande. En efecto dos cubos consecutivos distan por lo menos $3N^{2/3}$ y la diferencia de sus primos es al menos ese número por $\log(X/2)$ menos $O(\sqrt X\log^2 X)$ por la misma cota puntual. Para $t\in I_m$ los dos argumentos $p_j,p_m$ se escriben $te^s$ con $|s|\le h$. Por tanto
$$
                          E_m\ll N^{1/3}+M(t).
$$
Elevar al cuadrado e integrar sobre los intervalos disjuntos da (1) por (2) al dividir por $XN^{-1/3}$.

## 2. Perfiles con altura propia

Proceder como en [edición §§2–3](edicion.md), con los cambios siguientes.

* Los centros iniciales m son ahora los cubos consecutivos del apartado anterior. Poner $L=\log m$ y redondear $LE_m$ hacia arriba a una cantidad D de la forma $6r$, con r potencia de dos. Así $LE_m\le D<2LE_m$. Tomar A cerca de $p_m-D$ y elegir B, s aproximando la pendiente $\log p_m$. Se mantienen P y R de edición.
* Cada zona cerrada $[l,h]$ de edición tiene longitud $O(Ds)=m^{1/2+o(1)}$ como cota superior.
  Aquí h denota el extremo derecho, sin relación con la longitud angular de §1. Las zonas son disjuntas. Se conservan los dos valores extremos de los verdaderos primos y en las marcas se aplican las mismas fórmulas que en edición. No hace falta resto de curvatura porque se usa la recta $G_m$. Las profundidades medidas desde ella son $D+o(D)$ en los dos centros y $D-4t+O(1)+O(P)$ con error adicional de módulo a lo sumo $.01(1+t)$ en las dos filas de prolongación. Dado que $P=m^{o(1)}=o(D)$ y $4r=2D/3$, todas las marcas tienen profundidad entre $.32D$ y $1.02D$. Las dos terminales quedan entre $.32D$ y $.35D$. En particular **toda marca z queda por debajo de $p_z$**, pues $E_m=o(D)$.
* El llenado de los segmentos y sus pendientes se comprueban igual, dado que los extremos l y h se apartan de $G_m$ a lo sumo $E_m$. El coste de modificar toda la zona es $O(Ds)$ posiciones y $|a_j-p_j|\ll D$ dentro de ella. Para un bloque de centros en $[N,2N]$ la suma de longitudes es
$$
        \ll N^{o(1)}\sum_m E_m\ll N^{o(1)}
                     \left(N^{1/3}\sum_m E_m^2\right)^{1/2}
                     \le N^{2/3+o(1)}
$$
por (1). Sumando por bloques se obtienen las dos cotas anunciadas.

## 3. Saltos de índices intactos

Las diferencias dentro del interior de cada zona se tratan exactamente como en edición, con $.35D$ en la cota terminal. Tomar ahora n fuera de esos interiores. Para el cubo más próximo m se cumple $0<|m-n|\le 4m^{2/3}$. Considerar el salto hacia m, con otro extremo $k=2n-m$.

Afirmo que $a_k\le G_m(k)+E_m+O(L)$. Para un primo conservado o una marca se sigue de $a_k\le p_k$. Si k es interior de un segmento, aun de la zona de un cubo distinto, sus dos extremos caen a distancia $o(m^{2/3})$ de k por la cota uniforme sobre longitudes. Por tanto pertenecen a la ventana de m. En ambos extremos el valor es a lo sumo el primo original, luego a lo sumo $G_m+E_m$. La misma recta mayorante sirve por interpolación en k antes del ajuste de coste $O(L)$. Esto prueba la afirmación sin tener que comparar la profundidad de esa otra zona con D.

La diferencia simétrica es por ello a lo sumo $-D+o(D)+3E_m+O(L)<0$, ya que $a_n=p_n\ge G_m(n)-E_m$. Se concluye como en edición por soporte de pendiente irracional, usando ahora $a_j=F(j)+o(j)$ por las dos cotas del inicio y el teorema de los números primos con resto.
