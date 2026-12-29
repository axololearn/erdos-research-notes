# Arcos parabólicos con dos alturas posibles y extensiones elegidas después

29 de diciembre de 2026 UTC. Candidata parcial para [Erdős 153](https://erdosproblemaday.com/problem/153). Aplica el método de pendientes de [Cinna Davis con OpenAI Codex, §2, fórmula (4)](https://itsdavis.com/solved-conjectures/results/erdos-153-sidon-gaps/exponential-patterns/) a un arco parabólico propio. La dificultad de los acarreos al proyectar los enteros en grupos finitos se supera para casi toda elección de las alturas de las marcas, sin imponer ramas a la extensión. A diferencia de [recortes](recortes.md), no hace falta que las diferencias del patrón en el grupo cubran casi todas las clases. Los bits de altura y el subconjunto retenido desempeñan papeles distintos.

## 1. Resultado

Sea p primo impar, $0<α<1$ fijo y $C≥4$ fijo. Fijar enteros $4p≤R≤Cp$, una cuadrática $Q(x)=ax^2+bx+c$ sobre $\mathbb F_p$ con $a\ne0$ y un intervalo I de al menos $αp$ índices consecutivos en $[0,p-1]$. Elegir bits uniformes independientes $ε_x$ para $0≤x<p$ y formar
$$
              B=\{Rx+[Q(x)]_p+pε_x:x\in I\},
$$
con representantes mínimos no negativos. El conjunto B es de Sidon en los enteros para cualquier elección. En efecto, la diferencia de dos marcas determina la diferencia de índices por el tamaño de R y después la suma de los índices módulo p por la fórmula de Q, salvo para la diferencia cero. Esto determina ambos índices.

Con probabilidad tendente a uno vale **simultáneamente** para todos los conjuntos de Sidon enteros finitos A que contengan salvo r omisiones un trasladado de B, y para todo intervalo real J de longitud L,
$$
                   |A\cap J|\ll_{α,C} L/p+p^{2/3}+r .             \tag{1}
$$
Se permiten tanto omisiones como adiciones elegidas después de observar todos los bits. Los bits pueden ser los mismos para todos los parámetros $R,Q,I$ a p fijo. Basta que sean independientes en subfamilias de a lo sumo $K_0(\log p)^2$ posiciones, con $K_0$ suficientemente grande según $α,C$.

En particular si $r=o(p)$ y $n=|A|$ se tiene
$$
           Q(A)\gg_{α,C}\frac{p^2}{n^2}\log\frac p{p^{2/3}+r},    \tag{2}
$$
donde Q(A) es la media cuadrática sin raíz de los huecos consecutivos de las sumas distintas de A, incluidos los dobles. Usar (1) en $[0,2L]$ tras situar el mínimo de A en cero. El diámetro supera $c_αp^2$ para p grande por las diferencias distintas. Para $p(p^{2/3}+r)≤L≤c_αp^2/2$ hay $O_{α,C}((L/p)^2)$ sumas en ese intervalo. Los huecos al recortar por $[L,2L]$ cubren una longitud L, luego sus cuadrados cuestan al menos una constante por $p^2$ por Cauchy. Sumar sobre L diádicos de ese rango sólo subdivide los huecos, y dividir por $n(n+1)/2$ prueba (2). Se obtiene divergencia para $n=O(p)$ y $r=o(p)$.

## 2. Aristas y posiciones de los bits

Eliminar de A la traslación común. Escribir las marcas de $(A\setminus B)\cap J$ como $Rz+y$ con $0≤y<R$. Tomar $D=\lceil L/R\rceil+1$, de modo que el diámetro de los z es a lo sumo D. Si $D>αp/16$, la cota trivial $1+\sqrt{2L}$ por diferencias distintas basta para (1) cuando p es grande. Por lo tanto suponemos $D≤αp/16$. Los puntos de B en J son a lo sumo $D+1$. Dividir las alturas y en $O_C(1)$ tramos de longitud en enteros a lo sumo $\lfloor p/3\rfloor$. Fijar un tramo y llamar P al conjunto de sus parejas $(z,y)$ y k a su cardinalidad. Podemos restar constantes enteras de cada coordenada de P, quedando en $[0,D]\times[0,p/3]$, pues sólo importan diferencias.

Suponer, hacia una contradicción, que
$$
                    k≥K(D+p^{2/3}+r)                               \tag{3}
$$
con K suficientemente grande según α. La reducción de P al grupo $G=\mathbb F_p^2$ es inyectiva y de Sidon. En efecto, ninguna diferencia de coordenadas se confunde con otra al reducir módulo p, por sus rangos. Una pareja de diferencias de coordenadas determina la diferencia entera, no nula para puntos distintos, y por tanto la pareja ordenada de marcas. En particular $k≤p$.

Para una pareja de puntos de P con $d=z-z'\ne0$ y $v=y-y'$, las diferencias modulares de la parábola completa se realizan en los índices
$$
      x=\frac{v}{2ad}-\frac{b}{2a}+\frac d2,\qquad
      x'=\frac{v}{2ad}-\frac{b}{2a}-\frac d2.                     \tag{4}
$$
Considerar el grafo de todas las parejas que tienen a x y $x'$ en I y $x-x'=d$ como enteros. Las etiquetas no ordenadas $\{x,x'\}$ son distintas, por la propiedad de Sidon de P en G. Una posición x aparece en a lo sumo $2D$ etiquetas. En cada arista, fijar una de las cuatro asignaciones de bits a la etiqueta que asegure
$$
                [Q(x)]_p-[Q(x')]_p+p(ε_x-ε_{x'})=v.              \tag{5}
$$
Existe porque la diferencia solicitada y la de los representantes difieren en un múltiplo de p de valor absoluto menor que $2p$. La regla puede ser, por ejemplo, primera asignación en orden lexicográfico de los dos bits en los índices crecientes. Una arista que verifica su asignación y cuyos dos índices se conservaron contradice Sidon en A, porque reproduce una diferencia no nula de dos marcas ajenas a B.

Hay al menos $c_0 k^2$ aristas, con $c_0>0$ sólo según α. En la fórmula (4) de Davis tomar multiplicadores $λ_d=(2ad)^{-1}$ para $0<|d|≤D$, distintos y no nulos. Tomar el peso triangular de radio $s=\lfloor αp/8\rfloor$ centrado en un índice medio de I desplazado por $b/(2a)$ módulo p. Para evitar el problema de la división modular por dos cuando d es impar, **usar sólo una clase de paridad de z**, la más numerosa, de tamaño $m≥k/2$. Para d par el término $d/2$ en (4) tiene representante centrado de módulo a lo sumo $D/2$ y ambos índices caen entonces en I sin desbordar sus extremos si el peso es positivo. El recuento de parejas ordenadas con peso, y por tanto una cota inferior para el doble del número de aristas, es al menos
$$
           (s/p)(m^2-m-p)-2Dm-p\sqrt{2D}.
$$
Aquí la cuenta de parejas de la misma columna es a lo sumo $m+p$ por la unicidad de las diferencias verticales. Las hipótesis requeridas en Davis son justamente esta unicidad sobre columnas, un intervalo de primeras coordenadas de diámetro D y la distinción de multiplicadores. Como $D≤k/K$ y $p≤(k/K)^{3/2}$, la cota basta al aumentar K.

## 3. Recortar concentraciones de etiquetas

Trabajar en G. Sea $U=\{(x,Q(x)):x\in I\}$. Para cada signo por separado examinar
$$
                      J_t=P\cap(t\pm U),\qquad t\in G .
$$
Dos conjuntos para t distintos se cortan en a lo sumo un punto, por Sidon de U. Llamarlos grandes si tienen más de $2\sqrt k$ puntos. Si hay m grandes y la suma de sus tamaños es S, Cauchy en los k puntos da $S^2≤k(S+m^2)≤kS+S^2/4$, por tanto $S≤4k/3$. Borrar una arista si para cualquiera de los dos signos hay una de estas traslaciones grandes que lleva su etiqueta a su pareja de puntos en P. Cada traslación induce a lo sumo $D|J_t|$ aristas, por el grado $2D$ en las etiquetas. Se borran a lo sumo $8Dk/3$ aristas. Al elegir K grande quedan $e≥c_1 k^2$ con $c_1=c_0/2$.

Para cada posición de bits x, las aristas restantes cuya etiqueta la contiene forman en P un grafo de grado máximo $4\sqrt k$. Dados un punto de P y x, la correspondencia entre ambos fija t para cada uno de los dos signos. Sólo quedan las traslaciones pequeñas. Ésta es la cuenta de [recortes §2](recortes.md#2-quitar-concentraciones-de-las-etiquetas) en el grupo.

## 4. Una matriz pequeña testifica muchos ensayos disjuntos

Tomar $s=\lceil B_0\log p\rceil$ para una constante suficientemente grande. Elegir un subconjunto Y de P de tamaño s uniformemente. El número N de aristas restantes con ambas puntas en Y tiene media $e s(s-1)/(k(k-1))≥c_1s^2/2$. Llamar Z al número de parejas no ordenadas de esas aristas cuyas etiquetas se tocan. Por cada arista restante hay a lo sumo $16\sqrt k$ otras que compartan con ella un punto de P y además una posición de bits, y a lo sumo $4D$ que compartan una posición. Una pareja de aristas que comparte un punto exige tres puntos de Y y una pareja disjunta cuatro. La probabilidad de tenerlos todos es a lo sumo $(s/k)^3$ y $(s/k)^4$, respectivamente. Así
$$
          \mathbb E Z≤e\{16\sqrt k(s/k)^3+4D(s/k)^4\}
                    =o(s^2)
$$
uniformemente en el rango (3).

Las omisiones se admiten aun elegidas en función de los bits. Fijarlas por ahora en un conjunto arbitrario de tamaño r. En el **grafo anterior a los borrados**, sean M las aristas inducidas por Y que tocan una posición omitida. Por el grado en etiquetas,
$$
            \mathbb E M≤2Dr(s/k)^2≤(2/K^2)s^2.
$$
Existe entonces Y de tamaño s con
$$
                   N-Z-16M≥c_1s^2/4 .                              \tag{6}
$$
En la matriz de parejas de Y reconstruir todo el grafo del §2, **sin** aplicar el recorte del §3 y **sin** quitar omisiones. Elegir de modo determinista un máximo conjunto de aristas con etiquetas disjuntas, rompiendo empates por orden lexicográfico y denotando su tamaño por m. Al eliminar a lo sumo Z aristas de las N se obtiene tal conjunto, por lo que $m≥N-Z$. Además, a lo sumo M de las elegidas están afectadas por alguna omisión. Por (6) se tiene $m≥c_1s^2/4$ y $M≤m/16$.

## 5. Decisión simultánea de los bits

Para cada Y posible la regla del §4 fija las m aristas y las asignaciones del §2 sin mirar los bits. Hay a lo sumo $(p^2)^s$ elecciones de Y tras normalizar coordenadas, y un número polinómico en p de elecciones de $R,Q,I,D$. En las m aristas con etiquetas disjuntas, el número de asignaciones verificadas sigue la distribución binomial de parámetros m y $1/4$, pues se requieren a lo sumo $s^2$ bits distintos. La probabilidad de que se satisfagan menos de $m/8$ es a lo sumo $\exp(-m/32)$ por Chernoff. Por unión y tomando $B_0$ suficientemente grande, con probabilidad tendente a uno se satisfacen al menos $m/8$ para todas las elecciones con $m≥c_1s^2/4$. Esto vale también con la independencia limitada enunciada. Se puede ignorar cualquier Y que no cumpla los requisitos del §2 para construir el grafo, pues su verificación no requiere los bits.

En particular para el testigo de (6) queda una arista que cumple su asignación y no toca ninguna posición omitida. Esto contradice (5) junto con la unicidad de diferencias en A y termina la prueba. La regla de unión sobre las matrices pequeñas no enumera los posibles conjuntos A ni los posibles borrados. La selección de Y probada en (6) es una afirmación determinista para cada uno de éstos.

## 6. Límite de la conclusión

La condición de independencia sobre conjuntos pequeños de posiciones es suficiente. También se admite cualquier palabra de bits que pase la comprobación finita de la unión del §5. La comprobación usa $p^{O_α(\log p)}$ matrices posibles. Para implementar la selección en cada una basta un emparejamiento máximo en el grafo de posiciones de las etiquetas. Esta nota no establece el resultado para bits prefijados como todos cero. Tampoco proporciona una restricción para extensiones que no contengan un patrón adecuado.
