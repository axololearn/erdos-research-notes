# Masa de las frecuencias altas en el problema 312

30 de diciembre de 2026 UTC. Aplicación de [frecuencias](frecuencias.md) con las distribuciones de [Cinna Davis, primos pesados](https://itsdavis.com/solved-conjectures/results/erdos-312-unit-fractions/heavy-primes/) y el cálculo de [Korsky §5](https://arxiv.org/abs/2607.04157v2). [Comparación](frontera.md). A diferencia de un umbral ligado a la masa total, el parámetro relevante es $D=x/L$ y puede haber menos de x primos.

## 1. Propuesta

Sea x grande, $D=x/L\to\infty$, $u=\log D$, $L\ge C\sqrt D\,u$ con C suficientemente grande. Una familia de primos distintos $p\ge e^L$ con multiplicidades $m_p<p$ y sin subsuma en $(1-e^{-x},1)$ satisface
$$
       \#\{p:m_p/p\ge 2/(\sqrt D\,u^2)\}\ll D^{3/2}u^5.           \tag{1}
$$
Por [la cota previa de Davis (2)](https://itsdavis.com/solved-conjectures/results/erdos-312-unit-fractions/heavy-primes/) para los pesados $m_p/p>(\log p)/x$ hay $O(D^2)$ de ellos, así que la masa de todos los pesados en este rango se acota por $O(D^{3/2}u^5)$.

## 2. Elección de las copias y frecuencias centrales

Suponer lo contrario y tomar $T=\lceil C_0D^{3/2}u^5\rceil$ de los primos contados en (1), donde $C_0$ satisface [frecuencias (1)](frecuencias.md). Poner $s=\sqrt D\,u^2$, $N=e^x$. En cada primo se toman independientemente dos cantidades de copias, también independientes entre primos.

* La primera es uniforme en $0,\ldots,\lfloor p/T\rfloor$. La contribución total esperada de estas elecciones a la suma de recíprocos es $\mu\le1/2$.
* La segunda, con probabilidad $\theta=2(1-\mu)/\sum_p(\lfloor p/s\rfloor/p)$, es uniforme en $0,\ldots,\lfloor p/s\rfloor$. En otro caso es cero. Tenemos $s/T\le\theta\le4s/T<1/2$ pues $p\ge 2T$.

Llamar Y a la suma obtenida. Se respeta (1) pues $p/T+p/s\le2p/s$. La media es uno y la varianza $\sigma^2\asymp1/s$ por la varianza condicional del segundo sumando y la cota $2/s$ de cada contribución por primo. Escribir $\psi(t)=\mathbb E \exp(it(Y-1))$ y $z=|t|/(2\pi)$. La comparación de [Korsky](https://arxiv.org/abs/2607.04157v2) da
$$
 \int_{|t|\le\eta s}|\psi(t)-e^{-\sigma^2t^2/2}|\,dt=O(1)
$$
con $\eta>0$ absoluto pequeño. En efecto cada contribución centrada tiene módulo $\le2/s$ y la suma de terceros momentos absolutos es $O(1/s^2)$, suficiente para el error $O(|t|^3s^{-2}\exp(-ct^2/s))$ tras tomar logaritmos. Para el resto basta acotar por $o(1)$ la integral de $|\psi|$ hasta $N^3$.

## 3. Estimaciones auxiliares

Denotemos por $r_p(z)$ el resto de menor valor absoluto, resolviendo empates de modo fijo. De las primeras elecciones se obtiene un factor de módulo $\le\min(1,T/(2|r_p(z)|))$ por primo, tomando uno en cero, por la suma geométrica. Las segundas elecciones dan juntas por [Davis (5)](https://itsdavis.com/solved-conjectures/results/erdos-312-unit-fractions/prime-spectrum/) el factor
$$
 \le \exp\left(-c\theta\sum_p\min(1,|r_p(z)|^2/s^2)\right).       \tag{2}
$$

En $|t|\le N^3$, la medida de frecuencias con al menos la mitad de los residuos de valor absoluto $\le H$ es
$$
                       \le \exp(O(D\log(2+H))).                   \tag{3}
$$
Basta redondear z al entero h más próximo y tomar una muestra sin reposición de $\lceil4D\rceil$ primos. La probabilidad de caer en la mitad favorable es $\ge3^{-\lceil4D\rceil}$ porque $T/D\to\infty$. Para cualquier muestra, una elección de restos enteros acotados por $H+1$ determina h por el teorema chino del resto, pues el producto excede $N^3$. Contar en esperanza y recordar que cada h cuesta longitud a lo sumo $4\pi$ da (3). Este paso no necesita determinantes.

## 4. Integración

Si más de la mitad de los valores absolutos exceden T, separar por la mediana, que se toma como la entrada en posición $\lceil T/2\rceil$ de la lista ordenada. Cuando está entre $2^jT$ y $2^{j+1}T$, $j\ge0$, el primer factor y (3) dan coste
$$
           \exp(O(D(j+1+\log T))-(j+1)(T/2)\log 2).
$$
La suma es $o(1)$ porque $T\gg D\log^2 D$.

En lo restante, con mediana $\le T$, si al menos $T/(4k)$ residuos exceden T en valor absoluto, con $k=\lceil\sqrt D\rceil$, el coste es $\exp(O(Du)-\Omega(T/k))=o(1)$ por las primeras elecciones.

Quedan las frecuencias donde redondear z a h deja al menos $(1-1/(4k))T$ residuos acotados por $T+1\le D^3$. Su medida es $\exp(O(ku))$ a lo sumo por [frecuencias §1](frecuencias.md). Para $|t|\ge\eta s$ y $\kappa=\eta/(4\pi)$ a lo sumo $(2\kappa s+1)4D$ residuos tienen valor absoluto menor que $\kappa s$, contando los primos que dividen enteros positivos a esa distancia de z. Esta cantidad es menor que $T/2$ para D grande. La cota (2) da ahora coste $\exp(O(ku)-\Omega(s))=o(1)$.

Aplicar inversión al sombrero $g(v)=(1-2|v+1/2|)_+$ y comparar $\mathbb E g(N(Y-1))$ con la misma expresión para una normal de media uno y varianza $\sigma^2$. La discrepancia es $O(1/N)$ por las integrales anteriores, la cola normal y el decaimiento cuadrático del transformado de g más allá de $|t|/N>N^2$. La esperanza normal es de orden $\sqrt s/N$. Así hay una subsuma en el intervalo abierto, contradicción que demuestra (1).

## 5. Consecuencias para la masa y el enunciado

La [variante §5](frecuencias.md) permite sustituir $u^5$ por $u^4$ en (1) y en el cargo de masa de los pesados. En efecto, con $T=\lceil C_0D^{3/2}u^4\rceil$ siguen valiendo $T/k\gg D u^4$ y $Ds=o(T)$.

Por tanto, tras comprimir según Korsky y descontar compuestos y primos no pesados según [Davis](https://itsdavis.com/solved-conjectures/results/erdos-312-unit-fractions/frequency-count/), la masa de pesados de logaritmo al menos L es
$$
                   O\left((x/L)^{3/2}\log^4(2x/L)\right)
$$
si $L\ge C(x/L)^{1/2}\log(2x/L)$. Para D acotado se usa directamente la cota previa de Davis $O(D^2)$.

Tomar $x=\max(x_0,\log(1/\Delta))$ con $\Delta>0$ el déficit óptimo y $x_0$ fijo grande. En particular para el multiconjunto original de masa M,
$$
          M\le P_A(x^{1/3}(\log x)^{8/3})+O(x),                     \tag{4}
$$
donde $P_A(L)$ cuenta primos distintos menores que $e^L$ que dividen alguna entrada original. En efecto con este L el cargo es $O(x)$ y cada primo restante contribuye menos de uno, la compresión sólo toma divisores y quitar la suma óptima cuesta a lo sumo uno. La hipótesis sobre L se cumple finalmente.

Si $M>K$ y $P_A(K^{1/3}(\log K)^{8/3})\le K/2$, para K grande se deduce $\Delta<e^{-cK}$ con c absoluto positivo, aplicando (4) en el único caso pendiente $x<K$. La comparación exacta es con [Davis](https://itsdavis.com/solved-conjectures/results/erdos-312-unit-fractions/cube-threshold/) que tiene el exponente 8 de ese logaritmo en vez de $8/3$. La tasa incondicional de la pregunta sigue abierta. La prueba usa estimaciones geométricas de Davis como entradas, sin verificación formal de las mismas.
