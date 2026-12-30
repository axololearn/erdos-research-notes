# 243 · Dos pruebas por racha en el límite de las tasas logarítmicas

30 de diciembre UTC. Se utiliza la idea de cribar los cambios de [DotCSV, §§1–3](https://erdosproblemaday.com/submission/vn8hxe). Para separar qué se toma del manuscrito y qué se modifica, aquí se exponen el recuento y los parámetros. El [apéndice de criba](arbol.md) recoge las entradas de árboles y campos. Véase también la [frontera](frontera.md).

## 1. Consecuencias para la tasa

Sea $a_n$ estrictamente creciente de enteros positivos, con $r_n=a_n^2/a_{n+1}\to1$. Cada una de las dos condiciones siguientes implica la irracionalidad de la suma de recíprocos.

* **Banda.** Para constantes $K>0$ y $c_0<2$,
$$
    -K\le(\log n)\,[n(r_n-1)-1]\le c_0
$$
eventualmente. En el extremo inferior basta que la parte negativa de la expresión central tenga momento de orden p uniformemente acotado en los intervalos $[N,2N)$, para algún $p>\max(1,c_0/(2(2-c_0)))$.
* **Desarrollo.** Para cualquier $d\ge2$ y $\epsilon>0$ fijos,
$$
       r_n=1+\frac1n+\frac d{n\log n}
              +O\left(\frac1{n(\log n)^{d-1+\epsilon}}\right).
$$

Se trabaja con coeficiente principal uno. Para la primera afirmación se cambia la frontera superior de 5/3 del antecedente por 2 **a cambio del control inferior**. El desarrollo da otra conclusión cuando el coeficiente secundario llega a 2 o lo supera. Permite perturbaciones arbitrarias dentro del error indicado. No se resuelve el problema sin hipótesis de tasa.

Suponer que la suma es racional de denominador q. Como en Koizumi y Cook,
$$
 D_n=q\prod_{i<n}a_i,\quad C_n=D_n\sum_{i\ge n}1/a_i,\quad
 h_n=C_{n+1}-C_n,\quad M_n=C_n/n.
$$
Son enteros positivos C y D, con
$$
 D_{n+1}=a_nD_n,\quad D_n+C_{n+1}=a_nC_n,\quad
 D_n(D_n+C_{n+1})=C_nD_{n+1}.                                  \tag{1}
$$
La cola vale $a_n^{-1}+O(a_n^{-2})$ por crecimiento cuadrático, así que
$h_n/C_n=r_n-1+O(a_n^{-1})$. En ambos casos $C_n\le n(\log n)^{O(1)}$ para n grande por sumación de logaritmos.

## 2. Productos con restricciones en cada tamaño

Fijado $\eta>0$ pequeño, hay productos P libres de cuadrados arbitrariamente grandes, divisores de $D_n$ para $n>P^2$, tales que, escribiendo Q para su primo mayor y $P_m=\prod_{p\mid P,\,p\le m}p$,
$$
       Q\le P^{1/2+\eta},\qquad \frac m{P_m}\le P^{1/5}
                            \quad(1\le m<Q).                       \tag{2}
$$
La segunda desigualdad servirá para contar la longitud y el valor de una racha conjuntamente.

En efecto, $\operatorname{lcm}(q,a_1,\ldots,a_j)$ limpia los denominadores de la cola, por lo que el cociente de $D_{j+1}$ por este mcm divide $C_{j+1}$. Por (1) el cociente se multiplica en cada paso por el mcd del multiplicador y el mcm anterior. Son $O(\log j)$ los pasos que cuestan al menos dos. Así entre los primeros j multiplicadores se pueden elegir $j-o(j)$ primos distintos mayores que $\sqrt j$, tomando uno por cada paso con factor nuevo y quitando los pequeños. Es el conteo de Bado y DotCSV.

Ordenarlos como $p_1<\cdots<p_s$ y poner $S_i=\sum_{t\le i}\log p_t$. Tenemos $S_s=O(2^j)$ pues $r_n\to1$. Con $\lambda>2$ fijo suficientemente próximo a 2 elegir i que minimice $S_i/\lambda^i$ para $1\le i\le s$. El mínimo tiende a cero y $i\to\infty$. Tomar $P=\exp S_i$. El caso de $Q=p_i$ se sigue de $S_{i-1}\ge S_i/\lambda$.

Si $p_t$ es el primer primo de P mayor que m, poner $k=i-t+1$. Por ordenación $k\log p_t\le S_i-S_{t-1}$. Para $t>1$,
$$
    \log(m/P_m)\le\log p_t-S_{t-1}
       \le S_i\left(\frac1k-\frac{1+1/k}{\lambda^k}\right).
$$
Para $k\ge5$ basta $1/k$. Para $1\le k\le4$ el máximo en $\lambda=2$ es $11/64<1/5$, y vale la cota por continuidad. Si $t=1$ basta $1/i$. Esto prueba (2).

## 3. Lema de ventanas

Tomar $T=P^{1/\beta}$ con $0<\beta<1$ fija y $\ell=\beta(1/2+\eta)<1/2$. Sea
$$
 H\asymp T^c,\qquad 0<\gamma<\min(\beta,c/2),\qquad
                  \operatorname{dist}(H,P\mathbb Z)>T^\gamma.
$$
Suponer que $N\ge e^T$ y que hay $\gg NT^{-A}$ índices n con **distintos** $1\le C_n\ll N T^A$, $n>P^2$, para los que
$$
                     |h_j-H|\le T^\gamma
                   \quad(n\le j<n+BQ).                           \tag{3}
$$
Aquí A es fijo y B entero fijo tan grande como haga falta en función de los exponentes. Probaremos que esto es imposible para P arbitrariamente grande.

En cada ventana separar rachas de saltos iguales v, de longitud m. Si $p\mid P$ y $m\ge p$, entonces $p\mid v$. En caso contrario las alturas al comienzo de estos saltos recorren todas las clases módulo p y al caer en cero la siguiente altura también es cero por (1), imposible. Así $P_m\mid v$. Por la distancia de H no hay racha de longitud Q. Hay al menos B rachas, contando la primera aunque empiece antes y la última aunque siga después. Basta describir las primeras B, truncadas a la ventana.

Para longitud uno el número de valores cuesta $O(T^\gamma)$. Para longitudes arbitrarias, el número de parejas $(m,v)$ es a lo sumo
$$
 \sum_{m<Q}(1+2T^\gamma/P_m)
          \ll Q+T^\gamma P^{1/5}(1+\log Q)
            \le T^{\max(\ell,\gamma+\beta/5)+o(1)}.             \tag{4}
$$

## 4. Criba en los dos primeros saltos

Sea R fijo grande. Para cada racha a partir de la número $R+1$, el primer salto v ocurre en un cambio en el que los R pasos anteriores están determinados por las rachas precedentes. El [lema del árbol](arbol.md) da un polinomio mónico separable de grado acotado, que ha de tener raíz para todos los primos de la altura en el cambio, salvo los que dividan un entero auxiliar $T^{O_R(1)}$. La proporción de elementos sin punto fijo en el grupo de Galois es $1-q_R$ y usamos el ahorro $\alpha=1-2q_R>0.96$, tomando R grande, salvo para $T^{o(1)}$ valores de v dados los pasos anteriores. Aquí se usa $T^\gamma=o(\sqrt H)$. En esos valores excepcionales queda siempre la prueba de primer nivel, de ahorro $1/2$. En efecto con u el salto inmediatamente anterior no se puede tener $uv$ cuadrado. De serlo u y v serían múltiplos de cuadrados por la misma parte libre de cuadrados y dos valores distintos distarían al menos del orden de $\sqrt H$.

Si la racha tiene al menos dos saltos, hay **otra altura** sobre la que cribar, la del segundo salto. Ahora las ecuaciones del árbol dan $x_1=\pm v$ y
$$
                    x_2(x_2+v)=(v+u)x_1.
$$
Los discriminantes son
$$
                 v(5v+4u),\qquad -v(3v+4u).
$$
El positivo no es cuadrado para T grande. Con $e=u-v\ne0$,
$$
      (9v+2e)^2-9v(5v+4u)=4e^2=o(v).
$$
El entero positivo $9v+2e$ distaría menos de uno de un múltiplo entero de tres si el discriminante fuera cuadrado, y tendría que coincidir con él, contradicción. Por signos ambos discriminantes son independientes módulo cuadrados. El producto de las dos cuadráticas separables, sin raíz común, tiene por tanto proporción de elementos sin punto fijo $1/4$. Los primos que dividan $v(v+u)$ se pueden excluir.

Fijar la descripción de B rachas. Cada prueba se hace a una altura $C_n+s_i$ distinta por positividad, con desplazamiento no negativo $s_i\ll_B QH$, determinado por la descripción. Por la [criba uniforme](arbol.md), para esta descripción hay a lo sumo
$$
                   N T^{A-\sum_i\delta_i+o(1)}
$$
alturas iniciales posibles, usando $\log N\ge T$, donde $\delta_i$ son las proporciones de las pruebas usadas. Las primeras R rachas cuestan a lo sumo $T^{2R}$. En las siguientes fijar de antemano si se trata de un valor excepcional y si la longitud es uno. Los costes y ahorros por racha en potencias de T son

|Caso|Coste hasta $o(1)$|Ahorro mínimo|
|---|---|---|
|Excepcional|$\ell$|$1/2$|
|Ordinario de longitud uno|$\gamma$|$\alpha$|
|Ordinario de longitud mayor|$\max(\ell,\gamma+\beta/5)$|$\alpha+1/4$|

Elegir R para que $\alpha>\max(0.96,\gamma)$. Como $\gamma,\beta<1$, la última fila cuesta menos de 1.2. Las tres filas dejan un margen común $\delta>0$. Para B fijo tal que $(B-R)\delta>2A+2R+1$, la suma de las cotas sobre todas las descripciones es $o(NT^{-A})$, contradiciendo (3).

## 5. Extraer las ventanas en la banda

Aumentar $c_0$ a $1<c<2$ con $p>c/(2(2-c))$. En el caso puntual se puede tomar p tan grande como se requiera. Poner $b=c-1$. Elegir
$$
 b<\gamma<\beta<c/2,\qquad \ell=\beta(1/2+\eta)<1/2,\qquad
                         p(\gamma-b)>\ell.
$$
Es posible aproximando ambos exponentes a $c/2$ y $\eta$ a cero. Usamos los P de §2 y $T=P^{1/\beta}$.

Tenemos $h_n\le M_n(1+c/\log n)$ eventualmente, por lo que $M_n\ll(\log n)^c$ y
$$
             M_j\le M_i(1+O(1/\log N)),\qquad N\le i\le j\le2N.
$$
Además $M_n\to\infty$. En caso contrario se puede empezar arbitrariamente tarde con $M_n\le K'$ entero fijo, y por integridad $h_n<K'+1$ implica $h_n\le K'$ y $M_{n+1}\le K'$. Por el argumento de Cook la acotación superior de los saltos implica la recurrencia eventual, excluida por la hipótesis de momento. En efecto en Sylvester $n(r_n-1)\to0$. Para detallar el paso de Cook, un solo salto cero suficientemente tarde fuerza $D_n/C_n=a_n-1$ entero y la misma integridad al paso siguiente. Como $h_n/C_n\to0$ se perpetúa el cero. Sin ceros se tiene $C_n\to\infty$. Los mcd de $(C_n,D_n)$ crecen por divisibilidad y dividen cada salto posterior, por lo que se estabilizan usando los saltos positivos acotados. Tras dividir por el mcd estable, los multiplicadores son coprimos dos a dos en la cola por (1), y los numeradores reducidos evitan todo primo de los multiplicadores anteriores. El teorema chino da un bloque futuro de $K'$ alturas consecutivas prohibidas con otros tantos primos distintos, imposible de cruzar.

Para $N_0=\lceil e^T\rceil$ tomar H el primer semimúltiplo $(m+1/2)P$ por encima de $\max(T^c,M_{N_0})$. Es $\asymp T^c$ y tiene la separación requerida. Hay $N=2^jN_0$ con $M_N<H\le M_{2N}$. Por las dos cotas anteriores $M_n=H+O(T^b)$ en $[N,2N]$. La cantidad de índices con $|h_n-H|>T^\gamma$ es $O(NT^{-p(\gamma-b)})$. En efecto los excesos positivos son imposibles para T grande, y cada déficit de ese tamaño exige
$$
          (\log n)[1-n(r_n-1)]\gg T^{\gamma-b}
$$
por $\log n\ge T$, la estimación de $h_n$ y $M_n\asymp T^c$. Para B fijo, como $Q\le T^\ell$, sólo $o(N)$ inicios quedan a distancia inferior a BQ antes de estos índices o del extremo derecho.

Hay $(1-o(1))N$ alturas distintas entre los índices, pues $C_{2N}-C_N\ge NH$ y cada subida del récord desde N es de a lo sumo $H+O(T^b)$. Por tanto queda la familia imposible de §3, tomando $A>c$.

## 6. Extraer las ventanas en el desarrollo

Ahora $M_n\sim L(\log n)^d$ con $0<L<\infty$, por sumación de las diferencias de $\log M_n$ y convergencia de la suma de los errores, dado que $d-1+\epsilon>1$. Poner
$$
     V_n=M_n(1+d/\log n).
$$
Entonces $h_n=V_n+O((\log n)^{1-\epsilon})$ y
$|V_{n+1}-V_n|\ll(\log n)^{d-1}/n$, usando $M_{n+1}-M_n=(h_n-M_n)/(n+1)$.

Elegir $\max(0,1-\epsilon)<\gamma<\beta<1$ y $\eta$ pequeño para que $\ell<1/2$. Con P y T como antes se puede tomar H semimúltiplo de P en torno a $L(3T/2)^d$ con error a lo sumo P. Hay un primer cruce ascendente de H partiendo de $\lceil e^T\rceil$ y antes de $e^{2T}$. Llamar N al índice de llegada. En $[N,N+N/T^{d+1}]$ todas las alturas tienen saltos $h_n=H+O(T^{1-\epsilon}+T^{-2})$ por la cota de variación. Son estrictamente crecientes en esta ventana, se cumple (3) con $c=d$ y $A>d+2$, y volvemos a la contradicción.
