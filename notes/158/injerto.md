# Extender cualquier bloque por una parte de Sidon

30 de diciembre de 2026 UTC. [Comparación](frontera.md). La ampliación es determinista en el sentido de existencia para **cada** bloque de partida. Usamos una parábola de orientación adecuada, dejando sólo un subconjunto que evita tres representaciones de una suma mixta.

## 1. Enunciado

Para N suficientemente grande, sea $B\subseteq[1,N]$ de cardinal n y a lo sumo dos representaciones sin orden por suma, contadas las dobles. Existe una parte de Sidon $C\subset[3N,4N)$ tal que $B\cup C$ mantiene el tope dos y
$$
   |C|\gg \sqrt N\left(\frac{\log(2+D)}D\right)^{1/2},
      \qquad D=1+n^3/N.                                        \tag{1}
$$
Las constantes son absolutas. Así siempre se puede añadir una parte de orden raíz mientras $n=O(N^{1/3})$. El [resultado de muestras y contenedores](envases.md) lo impide en general para tamaños $n=N^{3/8+\epsilon}$ con $0<\epsilon<1/40$. Se dejan sin determinar los exponentes intermedios.

Las tres clases de sumas $B+B,B+C,C+C$ quedan separadas por posición. Fijar un primo p comparable a $\sqrt N$ con $2p^2<N$, por Bertrand. Como $n\ll\sqrt N$, tenemos $n\ll p$. Podemos suponer $D\asymp 1+n^3/p^2$ en las comparaciones.

## 2. Configuraciones en la parábola

Sea $\Gamma=\{(t,t^2):t\in\mathbb F_p\}$. Es de Sidon pues la suma y la suma de cuadrados determinan la pareja sin orden, y sus ternas distintas no son colineales.

Elegir $L\in\mathrm{GL}_2(\mathbb F_p)$ uniforme y aplicar a $L^{-1}\Gamma$ la inyección
$$
                (u,v)\mapsto 3N+2p[u]_p+[v]_p
$$
con residuos entre cero y $p-1$. La imagen X está en la franja indicada y sigue siendo de Sidon por ausencia de acarreo. Cada diferencia entera h de dos elementos de X prescribe de manera única sus dos diferencias enteras de dígitos, en $[-(p-1),p-1]$, por la separación $2p$. Escribir $v(h)$ para el vector de esas diferencias módulo p. Si h no admite tales dígitos simplemente se descarta esa opción.

Fijados vectores distintos no nulos $u,v$, la probabilidad de que $0,Lu,Lv$ admitan traslación a $\Gamma$ es $O(1/p)$. Si son dependientes no hay opción. Si forman una base hay a lo sumo $p^3$ elecciones de la terna receptora y cada una fija L, entre $(p^2-1)(p^2-p)$ matrices. Una vez fijada L, la traslación es única por unicidad de diferencias.

Con otro vector w distinto de los anteriores y de cero, la probabilidad de una traslación común para los cuatro puntos es $O(1/p^2)$. En efecto, para $w=au+bv$, si la imagen del origen tiene abscisa t, las otras tres deben tener abscisas $t+x,t+y,t+ax+by$. Al exigir la relación en la segunda coordenada se obtiene
$$
                    a x^2+b y^2=(a x+b y)^2.                    \tag{2}
$$
Este polinomio homogéneo no es idénticamente nulo, pues de lo contrario $a,b\in\{0,1\}$ y $ab=0$. Hay a lo sumo $2p$ parejas con $x\ne0$ por las raíces en $y/x$ y a lo sumo p elecciones de t.

## 3. Ternas y solapamientos

Sobre X colocar la arista $\{x,y,z\}$ de tres elementos distintos cuando $x+a=y+b=z+c$ para ciertos $a,b,c\in B$. Hay en esperanza $O(n^3/p)$ aristas, ya que cada terna antigua fija las diferencias vectoriales $v(a-b),v(a-c)$ respecto de x, distintas y no nulas en toda realización. Hay a lo sumo una traslación para esos vectores al pasar a la parábola.

Para dos aristas diferentes que compartan pareja $\{x,y\}$, ordenar los puntos de modo que
$$
              x+a=y+b=z+c,\qquad x+a'=y+b'=z'+c'.
$$
El coste de escoger $a,b,a',b'$ es la energía de B, pues $a-b=a'-b'$. Ésta es a lo sumo $4n^2$ por el tope de representaciones ordenadas. Fijando también c y $c'$ quedan tres diferencias vectoriales obligadas desde x, no nulas y distintas en toda realización. Aunque dos diferencias enteras pudieran dar un mismo vector al reducir los dígitos, tal coincidencia haría imposible tener cuatro puntos distintos en X. Por (2) y unicidad de la traslación se obtienen en esperanza
$$
       O(n^4/p^2)=O(p D)
$$
parejas de aristas con dos vértices comunes. No se exige que los dos testigos antiguos sean disjuntos. Por promediación podemos fijar L para que la suma de las cantidades de aristas y de solapamientos sea $\le K p D$ con K absoluto.

## 4. Selección final

Retener independientemente cada vértice con probabilidad $q=\gamma D^{-1/3}$ para $0<\gamma<1$ absoluto suficientemente pequeño. Tenemos $pq\gg p^{2/3}$, y en esperanza quedan a lo sumo $KpDq^3$ aristas y $KpDq^4\le pq/32$ solapamientos. Por Markov y concentración binomial existe resultado con al menos $pq/2$ vértices, a lo sumo $8KpDq^3$ aristas y a lo sumo $pq/4$ solapamientos. Borrar un punto por cada solapamiento da un hipergrafo lineal de ternas de grado medio $O(Dq^2)=O(D^{1/3})$ con $\gg pq$ vértices.

Por la cota de Duke, Lefmann y Rödl, en su forma de grado medio recogida en [Dutta, Mubayi y Subramanian, fórmula (2)](https://homepages.math.uic.edu/~mubayi/papers/HypIndSetFinal3.pdf#page=3), un hipergrafo lineal de ternas con v vértices y grado medio d tiene un independiente de tamaño $\gg v\sqrt{\log(2+d)/(1+d)}$. Para grado acotado esto resulta también de retener una proporción pequeña y borrar una marca por arista restante. Aplicando la estimación decreciente en d obtenemos un conjunto C de tamaño
$$
       \gg pq\sqrt{\log(2+D)/D^{1/3}}
         \gg p\sqrt{\log(2+D)/D}.
$$
La ausencia de aristas en C garantiza que no hay tres sumas mixtas iguales, pues fijando una de las entradas de la suma la otra queda determinada. Esto prueba (1).

## 5. Una sucesión prolongable desde prefijos arbitrarios

Sea $f(N)=N^{2/5}(\log N)^{1/5}$. Para cada $K>0$ fijo y todo N suficientemente grande, cualquier B como en §1 de tamaño $n\le K f(N)$ admite una prolongación infinita A con tope dos y con
$$
          A\cap[1,N]=B,\qquad A(X)\gg_K f(X)\quad(X\ge4N).
$$
En efecto (1) permite añadir $\gg_K f(N)$ elementos, pues al evaluar el lado derecho en el máximo n considerado se tiene $D\asymp_K N^{1/5}(\log N)^{3/5}$. Tomar en cada paso un número $\lfloor c_K f(N)\rfloor$ de esos elementos, con $c_K$ bastante pequeño para que el tamaño total no pase de $K f(4N)$. Repetir con $4N$ en vez de N. En cada intervalo $[4N,16N]$ ya sirve lo añadido en $[3N,4N)$, y cualquier coincidencia de sumas se verifica en un prefijo finito.

[La construcción de Davis](https://itsdavis.com/solved-conjectures/results/erdos-158-two-representations/power/) tiene mejor exponente para una sucesión individual. Aquí interesa la garantía uniforme sobre el prefijo prescrito, con continuación ya en la escala siguiente. Ni siquiera con esta garantía se llega al crecimiento de raíz en todas las escalas.
