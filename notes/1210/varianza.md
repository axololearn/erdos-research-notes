# 1210 · Presupuesto de varianza para el proceso de criba

30 de diciembre UTC. [Antecedentes](frontera.md). El resultado controla todas las historias de residuos, pero en cada una controla la media cuadrática **sobre las opciones del paso siguiente**. La última sección precisa qué falta para el problema de Erdős.

## 1. Martingala

Fijar $1\le b<2$. Descartar los d hasta $e^{50}$ y poner $z(d)=d^{1/b}/\log^{20}(2d)$ sobre los restantes. Sean h clases prescritas $h_q\bmod q$ en los primos, $V(x)=\prod_{q\le x}(1-1/q)$ y
$$
 F_Y(h)=\sum_{e^{50}<d\le Y}\frac1d
  \mathbf1_{\forall q\le z(d),\, d\not\equiv h_q\bmod q}.
$$
Como en la comparación de Li, para $h_q=n\bmod q$ se tiene $M(n)\le F_{n-1}(h)+O(1)$. Cada d perdido, salvo los descartados, cuesta a lo sumo $1/(q\log^{20}(2q))$ para un q que no se puede cobrar dos veces. La media bajo clases uniformes independientes es $cb\log\log Y+O(1)$, $c=e^{-\gamma}$, por Mertens con resto y sumación parcial.

Revelar los residuos en orden creciente. En p la diferencia de esperanzas condicionadas al elegir $h_p=a$ es
$$
 D_p(a)=\frac1{V(p)}
  \sum_{e^{50}<d\le Y}\frac{V(z(d))}d
  \mathbf1_{z(d)\ge p}\mathbf1_{\forall q<p,\,d\not\equiv h_q\bmod q}
     (1/p-\mathbf1_{d\equiv a\bmod p}).                            \tag{1}
$$
En efecto, para $z(d)\ge p$ se pasa de promediar también p a comprobar directamente su clase. Sea $\sigma_p^2=p^{-1}\sum_{a\bmod p}D_p(a)^2$. Para toda historia h y todo Y se cumple
$$
                 \sum_p p^b\sigma_p^2\ll_b 1.                     \tag{2}
$$
Más precisamente la contribución de $P\le p<2P$ es $O_b((\log P)^{-16})$ para P grande.

## 2. Distancias no demasiado grandes

Partir en intervalos $D\le d<2D$ diádicos. Se usan sólo $O(\log^2 P)$ intervalos, aquellos con $D<\exp(C\log^2 P)$, dejando los demás para §3. Sólo cuentan los de $D\gg P^b\log^{20}P$. Dentro del intervalo fijar
$$
 w_d=\mathbf1_{e^{50}<d\le Y}\,\log P\,V(z(d))/d
$$
sobre los d admitidos por el corte inferior y cero en los demás. Se tiene $\sum |w_d|^2\ll 1/D$ por Mertens. Los dos indicadores centrales en (1) forman para cada d una condición de **segmento inicial** sobre los p del intervalo de primos, pues los conjuntos que sobreviven decrecen al añadir clases. Así se pueden ordenar los d por la última posición permitida, de mayor a menor, con los segmentos vacíos al final. Los d que contribuyen a un p dado son un prefijo en ese orden.

Para cualquier subconjunto fijo de esos d, de pesos u iguales a w en el subconjunto y cero fuera, la criba grande da
$$
 \sum_{P\le p<2P}\sum_{a\bmod p}
   \left|\sum_d u_d(1/p-\mathbf1_{d\equiv a\bmod p})\right|^2
 \ll \frac{D+P^2}{P}\sum_d|u_d|^2 .
$$
Por Parseval se suman los cuadrados de la suma exponencial en $j/p$, $0<j<p$, con peso $1/p$. Estas fracciones están separadas al menos $1/(4P^2)$. Incluso basta la prueba elemental. Multiplicar el polinomio trigonométrico por una fase para que use frecuencias entre cero y D, promediar su módulo cuadrado en entornos disjuntos de radio $1/(10P^2)$ y sumar la integral del módulo de la derivada de ese cuadrado. Cauchy y Parseval dan $O(D\sum|u_d|^2)$ para esta última.

Los prefijos cambiantes cuestan un factor $O(\log^2 P)$. Agrupar d por la última posición y rellenar con grupos vacíos hasta potencia de dos. Cada prefijo se escribe como unión de $O(\log P)$ intervalos del árbol binario de grupos. Cauchy da un factor $O(\log P)$ y se acota sumando las energías de todos los nodos. En cada nivel cada d se usa una sola vez. El multiplicador restante $1/(V(p)\log P)$ está acotado. Por tanto, para este D, la contribución de las diferencias restringidas a la izquierda de (2) es
$$
             \ll P^{b-2}\log^2 P\,(1+P^2/D).
$$
Finalmente Cauchy entre los $O(\log^2P)$ intervalos y suma geométrica en $1/D$ dan $O(P^{b-2}\log^6P+\log^{-16}P)$.

## 3. Cola

En $D\ge\exp(C\log^2P)$ se tiene $z(d)\ge p$. Para cada clase a recorrer la progresión de d en el intervalo. Cada $q<p$ excluye una sola clase de índices. Por el lema fundamental de criba, en cualquier prefijo del intervalo de d la cantidad de sobrevivientes en esa progresión es
$$
       L\,V(p-)/p + O((D/P)e^{-c_0\log D/\log P}+\sqrt D),
$$
donde L es el número de d del prefijo antes de imponer ninguna condición, $V(p-)=\prod_{q<p}(1-1/q)$ y $c_0>0$ absoluto. Basta usar nivel $\sqrt D$ con resto por módulo a lo sumo uno sobre la progresión, como en [Tao (4)](https://terrytao.wordpress.com/2015/01/29/254a-supplement-5-the-linear-sieve-and-chens-theorem-optional/). La media sobre las p clases obedece a la misma fórmula. Como $V(z(d))/(d V(p))$ es decreciente y a lo sumo $1/D$, el error de (1) de este intervalo es
$$
       O(P^{-1}e^{-c_0\log D/\log P}+D^{-1/2})
$$
por sumación parcial. Con C absoluto suficientemente grande se suman todos los intervalos con coste $O(P^{-5})$ por clase. Esto concluye (2).

## 4. Listas cortas

Dado $\epsilon>0$, marcar las clases para las que $D_p(a)>\epsilon/p$. La suma de los tamaños de estas listas para $P\le p<2P$ es
$$
              O_{b,\epsilon}(P^{3-b}/\log^{16}P)
$$
por (2) en ese intervalo. Por tanto el tamaño medio por primo es a lo sumo $O_{b,\epsilon}(P^{2-b}/\log^{15}P)$. La lista depende de Y y de las clases anteriores, sin intervención de las siguientes.

Además $D_p(a)\le C_1/p$ uniformemente. Hasta $d\le p^{10}$ sólo se conserva la parte positiva en (1). Para $D\le d<2D$ que contribuyan se tiene $D\ge p$ para p grande. El número que evita una clase por $q<p$ es $O(D/\log p)$ por la criba superior con primos hasta $p^{1/3}$. La parte positiva cuesta por tanto $O(1/(p\log p))$ por intervalo. Por encima de $p^{10}$ la estimación de §3 sigue siendo válida desde allí y al sumar los errores hay que conservar el factor $V(p-)\ll1/\log p$ en el término exponencial de la criba. Resulta $O(1/p)$ también en esta parte.

Para $1<b<e^\gamma$ y $\epsilon<1-cb$ bastaría que, con $Y=n-1$, los primos para los que el propio $n\bmod p$ pertenece a la lista tuviesen suma recíproca $o(\log\log n)$ uniformemente. De hecho basta un coeficiente menor que $(1-cb-\epsilon)/C_1$. Las clases de fuera cuestan a lo sumo $\epsilon\sum_{p\le Y}1/p$. Cerca del extremo $b=e^\gamma$ el exponente del tamaño medio de las listas baja hacia $2-e^\gamma$.

Que las listas sean pequeñas por sí solo no controla una trayectoria entera. La reducción aún requiere una propiedad específica de las listas (1) y de su selección por un mismo n.

## 5. Máximo en Y y elecciones adaptativas

En (1) poner $D_{p,Y}$ para indicar la dependencia en Y. Para cualquier historia escribir $A_p(a)=\sup_Y |D_{p,Y}(a)|$ y $\tau_p^2=p^{-1}\sum_{a\bmod p}A_p(a)^2$. Para $P\le p<2P$ resulta
$$
                    \sum p^b\tau_p^2\ll_b\log^{-12}P .              \tag{3}
$$
En §2 tomar los pesos sin el corte Y y dividir también en prefijos diádicos según el orden natural de los d. En el intervalo D, para cada pareja p,a, pueden escogerse los dos prefijos, por tiempo final y por valor de d, antes de aplicar Cauchy. Usar las intersecciones de nodos de los dos árboles, poniendo los pesos a cero fuera de la intersección. Hay $O(\log P\log D)$ piezas por descomposición de un par de prefijos y en la suma completa sobre nodos cada d se usa $O(\log P\log D)$ veces. El coste extra respecto de §2 es $O(\log^2 D)=O(\log^4 P)$. La cola de §3 ya era uniforme sobre prefijos.

Considerar cualquier proceso que elija $h_p$ en orden de primos y para el que
$$
     \max_{a\bmod p}\Pr(h_p=a\mid h_q,\ q<p)
                     \le K p^{b-2}\log^8(2p)                        \tag{4}
$$
casi seguramente para una constante fija K. Se garantiza que $\sum_p A_p(h_p)$ tiene esperanza acotada sólo en función de K y b. En efecto, condicionalmente al pasado la media del cuadrado es a lo sumo $K p^{b-1}\log^8(2p)\tau_p^2$. Luego por Cauchy, la suma de las medias condicionadas de los módulos en el bloque es a lo sumo
$$
 \sqrt K \left(\sum p^b\tau_p^2\right)^{1/2}
            \left(\sum\frac{\log^8(2p)}p\right)^{1/2}
             \ll_{K,b} \log^{-5/2} P.
$$
Aquí se usa la cota de Chebyshev para el número de primos del bloque. Al sumar bloques y tomar esperanza se concluye.

Para todo h, $F_Y(h)-\mathbb E_{\rm Haar} F_Y=\sum_p D_{p,Y}(h_p)$ por telescopado, cualquiera que haya sido la ley de elección. Haar designa residuos uniformes independientes. El límite de cada $D_{p,Y}$ existe por §3, así que bajo (4) también converge la suma centrada casi seguramente y en media absoluta.

Sea $M_Y(h)$ el máximo del peso armónico en $1\le d\le Y$ cuando se permite a lo sumo un d elegido congruente con cada $h_p\bmod p$. La comparación inicial es válida para este modelo. Al tomar $b=e^\gamma$ se obtiene
$$
           \mathbb E\sup_{Y\ge3}(M_Y(h)-\log\log Y)_+\ll_K 1 .
$$
En particular la cota de Erdős vale con una constante aleatoria finita aun con elección adaptativa entre sólo $\lceil p^{2-e^\gamma}\rceil$ opciones equiprobables por primo. La conclusión es casi segura en este modelo.

## 6. Dos límites del argumento

* Un entero fijo no satisface (4). Incluso con n uniforme en un intervalo finito, en cuanto el producto de los primos anteriores supera la longitud del intervalo los residuos anteriores determinan n. La escasez por sí sola no basta ni si se conserva la dependencia sólo del pasado. Por ejemplo, se puede marcar únicamente el residuo de la menor solución no negativa de las congruencias anteriores. Un entero positivo n acierta esa lista para todos los primos mayores que $2\log n$ para n grande, por el teorema del número primo.
* En (2) no se puede sustituir la varianza por el cuadrado del incremento realizado. Para $b=1$, $n=\prod_{q\le X}q-1$ sobre primos y $Y=n-1$, se cumple
$$
 \sum_{p\le X}p\,D_{p,Y}(n\bmod p)^2
 \ \ge\ (1-c)^2\log\log X-O(1).
$$
En efecto, la suma sin pesos de esos incrementos es la diferencia entre la media de $F_Y$ con residuos hasta X fijados en $-1$ y su media inicial bajo Haar. Como en DotCSV §6 fórmula (11), los términos por encima de X sólo afectan la diferencia en $O(1)$. Para la cota inferior basta descartar la contribución condicionada desde X a $X^{10}$ perdiendo una media inicial acotada. Para los d superiores, la esperanza condicional de cada indicador es $V(z(d))/V(X)$ multiplicado por el indicador de evitar las clases hasta X. En cada intervalo diádico de inicio D, el lema fundamental a nivel $\sqrt D$ y sumación parcial dan una diferencia de medias de la suma armónica de $O(V(X)e^{-c_0\log D/\log X}+D^{-1/2})$, sumable con total acotado. Hasta X se admiten todos los $d=r-1$ con r primo hasta X sobre el umbral inicial. Así la suma de los incrementos es al menos $(1-c)\log\log X-O(1)$ y Cauchy concluye.
