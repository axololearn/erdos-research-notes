# Intervalos con razón dos y un pequeño exceso

29 de diciembre de 2026 UTC. Complemento al [resultado para razones estrictamente menores que dos](intervalos.md) en el problema [Erdős 600](https://erdosproblemaday.com/problem/600). Aquí admitimos barreras de ganancia menores y una medida de los centros en función de la densidad. Usar $F_r(n)$ para el máximo de aristas de un grafo simple de orden n con entre uno y $r-1$ triángulos en cada arista. Poner
$$
 p(n)=2F_2(n)/n^2,\qquad u(n)=\log(F_3(n)/F_2(n)),\qquad g(n)=F_3(n)-F_2(n).
$$

**Teorema.** Sean $\phi,\psi$ funciones no negativas y no crecientes sobre los enteros desde 3, con
$$
               \sum_{n\ge3}(\phi(n)+\psi(n))/n<\infty .
$$
Sea S el conjunto de enteros $x\ge3$ tales que
$$
             g(j)\ge F_2(j)\phi(j)
             \qquad (x\le j\le 2x\exp(\psi(x)),\quad j\in\mathbb Z).
$$
Entonces uniformemente para $N\ge M\ge3$ se tiene
$$
        \sum_{\substack{M\le x\le N\\x\in S}}\frac1x
               \ge\log\frac{p(M)}{p(N)}-O_{\phi,\psi}(1).                     \tag{1}
$$
En particular la suma diverge para M fijo, pues $p(N)\to0$ por el [lema de remoción](vecindades.md#enunciado). Por ejemplo se puede tomar $\phi(n)=\psi(n)=(\log n)^{-1-\epsilon}$ para cualquier $\epsilon>0$. La ventana cubre todo el intervalo de x a $2x$ y más de $2x/(\log x)^{1+\epsilon}$ unidades adicionales en longitud real. En el [antecedente de Juanfran Alcántara](https://erdosproblemaday.com/submission/grz42y) para $r=2$ aparecen ese exponente de ganancia y ventanas de radio $n/(\log n)^{1+\epsilon}$.

## 1. Comparar órdenes separados por más de una duplicación

Para $n\ge2m$, n par y $m\ge3$ se cumple
$$
                         F_3(n)\ge(2n/m) F_2(m).                            \tag{2}
$$
Tomar un óptimo G para $F_2(m)$. Dar a cada vértice multiplicidad $2k$ o $2k+2$, con $k=\lfloor n/(2m)\rfloor\ge1$, suma n y orden aleatorio uniforme de las multiplicidades. Cada vértice da una fibra de posiciones independientes. Para cada triángulo de G se fabrica un grafo sobre las tres fibras, usando sólo aristas entre ellas. La unión mantiene los números de triángulos por arista dentro de cada pieza porque toda arista y todo triángulo se proyectan a una arista y un triángulo de G, y cada arista de G determina el único triángulo de su pieza.

Dentro de una pieza colocar $k-1$ copias disjuntas de $K_{2,2,2}$ usando dos posiciones de cada fibra en cada copia. Las partes restantes son de tamaño 2 o 4.

* En $2,2,2$ tomar la tripartita completa, con 12 aristas.
* En $4,2,2$ llamar A y B a las dos partes pequeñas. Poner sus cuatro aristas mutuas. Dos vértices de la parte grande se unen a toda A y a un vértice diferente de B cada uno. Los otros dos se unen a toda B y a un vértice diferente de A cada uno. Hay 16 aristas. Los pares de A a B tienen dos testigos y las demás aristas tienen uno o dos.
* En $4,4,2$ unir las dos partes grandes por un ciclo alterno de longitud ocho y conectarlas completamente con la pequeña. Hay 24 aristas y cada una tiene dos testigos.
* En $4,4,4$ tomar dos copias disjuntas de $K_{2,2,2}$, con 24 aristas en total.

En cada caso se producen al menos dos aristas por posición contando todas las posiciones de las tres fibras. La esperanza por triángulo de G es al menos $6n/m$. Como hay $F_2(m)/3$ triángulos, se obtiene (2). Para n impar se puede usar $n-1$ y un aislado.

Junto con la [duplicación parcial](signos.md) para $m\le n\le2m$, para todo $n\ge m\ge3$ esto da
$$
       -\log p(n)+\log p(m)
           \le u(n)+\big(\log(n/(2m))\big)_++O(1/m).                         \tag{3}
$$
En efecto para $n\ge 2m$ resulta $2F_3(n)/n^2\ge p(m)(2m/n)(1-1/n)$. Para $n\le2m$ la pérdida absoluta de densidad es a lo sumo $2/(3n^2)$ y $p(m)\ge 2\cdot 3\lfloor m/3\rfloor/m^2$ por triángulos disjuntos.

## 2. Una cadena de órdenes y el coste de sus saltos

Llamar malo a un entero $j\ge3$ con $g(j)<F_2(j)\phi(j)$, de modo que $u(j)\le\phi(j)$. Construir una lista creciente que empieza en M y acaba en N. Desde el orden actual m elegir el mayor malo en $(m,\min(2m,N)]$ si existe. Si no existe, elegir el primer malo en $(2m,N]$. Si tampoco existe, pasar directamente a N y terminar.

Salvo el paso terminal a un N que no es malo, el orden dos pasos después de m supera $2m$, porque al elegir el último malo hasta $2m$ no quedó otro hasta esa cota. Por tanto cada intervalo $[2^k M,2^{k+1}M)$ contiene a lo sumo dos posiciones de la lista, aparte de la posible excepción terminal. La suma de los errores $O(1/m)$ en (3) queda acotada. También la de $u(n)$ sobre los órdenes de llegada, usando $u(n)\le\phi(n)$ en los malos y $u(N)=O(1)$ por [extracción](cociente.md) si el último es bueno. En efecto por monotonía y la hipótesis de sumabilidad está acotada uniformemente en M la serie $\sum_{k\ge0}(\phi+\psi)(2^kM)$, comparando cada término después del primero con la suma ponderada del intervalo diádico anterior.

Para cada paso $m\to n$ con $n>2m$ no hay malo estrictamente entre m y n. En consecuencia todos los enteros
$$
                         m<x<(n/2)e^{-\psi(m)}
$$
están en S, pues $2x e^{\psi(x)}<n$. La suma de $1/x$ en este intervalo es al menos $\log(n/(2m))-\psi(m)-O(1/m)$, incluso cuando está vacío, por comparación con la integral desde $m+1$. Los intervalos usados son disjuntos. Como la suma de los $\psi(m)$ está acotada, al sumar (3) se obtiene (1). El caso $N=M$ es inmediato.

## Contraste con los dictámenes individuales del 600

29 de diciembre de 2026, 18:46 UTC. Se leyeron los nueve dictámenes disponibles del portal y sus rectificaciones frente a las notas ya distribuidas, sin repetir aquí las verificaciones externas.

* [Alcántara](https://erdosproblemaday.com/submission/grz42y) llega a ventanas de radio $n/(\log n)^\beta$ con ganancia relativa $1/(\log j)^\beta$ en centros de suma recíproca divergente, $\beta=1+\epsilon$ para dos y $\beta=2+\epsilon$ para los demás índices. Su cota superior de extracción en un paso es $O(\log r/r)$ y anuncia una barrera $\Omega(\log\log r/r)$ que el portal dejó sin verificar. Son antecedentes explícitos de [extracción](extraccion.md), [intervalos](intervalos.md) y [mínimos móviles](moviles.md). La diferencia del resultado de esta nota es cubrir hasta $2x$ en el primer índice. En extracción la construcción de palabras binarias alcanza el orden $\log r/r$ en el ejemplo inferior de un paso. Para los demás índices, mínimos móviles conserva la ganancia de exponente $2+\epsilon$ con radio de exponente $1+\epsilon$.
* [Segunda prueba del límite superior infinito](https://erdosproblemaday.com/submission/xnx5kb). El autor retiró la pretensión de novedad de esa conclusión al advertir la implicación de Alcántara. Es antecedente explícito para copiar una vecindad de un vértice y para la suma telescópica con denominador $n(n+1)$. No confundir ese paso con el análisis de numerosas copias simultáneas o con reemplazos en el mismo orden.
* [Balsa](https://erdosproblemaday.com/submission/me24gk) corrige la supresión de un vértice de grado mínimo, que podía dejar aristas sin testigo. El dictamen actualizado confirma por exclusión directa la fila de doce, ya publicada por Albayrak. [Las cinco celdas de órdenes 13 a 15](https://erdosproblemaday.com/submission/vk7buw) y [el caso de dieciséis](https://erdosproblemaday.com/submission/ujgeu9) incluyen $e(n,3)=40,45,52,58$ respectivamente. [Beltran](https://erdosproblemaday.com/submission/2sdyr9) confirma el caso de trece y añade listas sin certificación de exhaustividad en el dictamen. [Aleznox](https://erdosproblemaday.com/submission/ywd740) confirma las cinco primeras celdas de trece.
* [Martini](https://erdosproblemaday.com/submission/277r4u) y [Nino Research](https://erdosproblemaday.com/submission/dvwh83) estudian $r=n-4,n-5,n-6,n-7$ mediante complementos, con excepciones iniciales y tablas específicas. Estas fórmulas de índice variable y los cálculos pequeños no cubren las estimaciones de ventanas para índice fijo.

No se detectó que los nueve dictámenes resolvieran alguna de las dos preguntas completas. La comparación se limita a los materiales consultados.
