# Estado de partida del 454

30 de diciembre de 2026 UTC. Para $p_n$ el primo de índice n con $p_1=2$, sea
$$
 H_n=\min_{1\le i<n}(p_{n+i}+p_{n-i}-2p_n).
$$
Se pregunta si $\limsup H_n=\infty$. El [registro comunitario](https://erdosproblems.ai/wiki/problems/primes/E0454), [aiXiv](https://aixiv.online/problems/erdos-454), teorth y la [OEIS](https://oeis.org/A389677) sitúan la cota inferior clásica en dos. El [informe general](https://www.erdosproblemaday.com/report/454) compara la prueba de Pomerance por envolvente inferior con el [análisis de McNew de primos convexos](https://erdosproblems.ai/wiki/library/primes/mcnew_2018_convex_hull_prime_number_graph). El [trabajo de 2026](https://arxiv.org/abs/2605.22752) sobre puntos colineales no presenta en su resumen una estimación del mínimo simétrico.

Se inspeccionaron las seis revisiones locales del portal Erdős Problem a Day relativas a búsquedas de récords. La [revisión de jartox11](https://erdosproblemaday.com/submission/eu6xxx) informa de máximo 484 hasta $10^{12}$, alcanzado en $572057021546$ con el primer mínimo en $i=2$. No se repitió esa enumeración. La primera búsqueda cruzó *Pomerance*, *convex hull*, *prime number graph*, *symmetric differences*, *A389676*, *454* y *limsup*. No basta probar el crecimiento del primer término o de todo un tramo inicial del mínimo.

## 1. Pendientes, modelo de enteros y escala de Selberg

Se contrastó [McNew §§4–5](https://www.nathanmcnew.com/Convex.pdf#page=13), incluido el histograma y su pregunta 5.1 sobre si los centros positivos tienen densidad nula. Antes de ensayar las modificaciones se revisaron también *Cunningham chains*, *doubling*, *pseudo-primes*, *prime number graph*, *midpoint convex* y *perturbation*. No identifiqué una construcción previa que cambiase un conjunto de primos de densidad relativa cero conservando los índices restantes y llevando la diferencia mínima a límite superior dos. Las herramientas de [Jacobsthal](https://doi.org/10.1515/dema-1978-0121), el [resto de Vinogradov y Korobov](https://teorth.github.io/expdb/blueprint/chap-prime_counting_function.html) y la [media de Selberg](https://arxiv.org/pdf/2206.00433#page=2) se toman de la literatura con los alcances indicados en los textos. La variante de Selberg requiere RH. Estas consultas no acreditan prioridad.

## 2. Densidades de McNew y verificación de un anuncio previo

La pregunta 5.1 de [McNew, pág. 14](https://www.nathanmcnew.com/Convex.pdf#page=14) concierne a los dos conjuntos de sus fórmulas (1) y (2), con todos los saltos $1\le i<n$. La segunda parte se refiere a [A028388](https://oeis.org/A028388), los buenos primos. Se buscaron *midpoint convex primes*, *good primes*, *McNew Question 5.1*, *Selfridge*, *Pomerance*, *density*, *upper bounds* y *2026*, además de comprobar el [catálogo](https://erdosproblems.ai/wiki/library/primes/mcnew_2018_convex_hull_prime_number_graph/midpoint_convex_primes_p13). Se verificó el exponente $1/12$ en [Bloom y Sisask, introducción](https://arxiv.org/pdf/2302.07211#page=1). No he encontrado una prueba previa verificada de las dos partes. No afirmo prioridad.

Sí hay un anuncio para los buenos. [L. M. Winslow, §6.2.4, pág. 50](https://rxiv.org/pdf/2412.0150v1.pdf#page=50) afirma incluso para la condición con **sólo** $i=1$ una cota $\pi_{G_1}(x)\ll x/(\log x)^{1+\delta_1}$ con $\delta_1>0$, como primer paso hacia otra afirmación de convergencia de la suma de recíprocos de los buenos. La cota de ese primer paso es falsa, como se ve a continuación. No deduzco nada aquí sobre la suma de recíprocos del conjunto completo.

Poner $d_n=p_{n+1}-p_n$, $L=\log N$, y trabajar con $N\le n<2N$. Por telescopado y el teorema de los números primos, salvo a lo sumo $N/10$ índices, las dos brechas $d_{n-1},d_n$ son a lo sumo $100L$. Para las parejas $a,b\le100L$ de brechas positivas con $|a-b|\le\tau L$ hay en conjunto $O(\sqrt\tau N)$ índices, para $\tau$ pequeño fijo y N suficientemente grande. En efecto la [criba superior de Selberg en Goldston, Pintz y Yıldırım, (3.12)](https://real.mtak.hu/10064/1/pintz.pdf#page=8), con tres desplazamientos $0,a,a+b$ y un corte potencia fija, da por pareja
$$
 O\left(\frac N{L^2}U(a)U(b)U(a+b)\right),\qquad
 U(m)=\prod_{p\mid m}(1+C/p)
$$
con C absoluto, cubriendo el rango de $p_{n-1}\asymp NL$ por intervalos diádicos. Basta acotar los factores excepcionales de la serie singular, pues para $p\nmid ab(a+b)$ el factor no excede uno. La sexta potencia de U tiene media acotada por expansión del producto y $\prod_p(1+((1+C/p)^6-1)/p)<\infty$. Por Hölder la media cuadrática del producto triple sobre la caja completa es acotada. Cauchy en las $O(\tau L^2)$ parejas da la cota.

Para $\tau>0$ fijo suficientemente pequeño se sigue que las diferencias de brechas truncadas a $100L$ tienen suma de valores absolutos al menos $N\tau L/2$. La suma sin valores absolutos es $O(L)$ por telescopado. Así hay $\gg N$ descensos, cada uno de los cuales implica $p_n^2>p_{n-1}p_{n+1}$. Esto contradice la estimación del primer nivel. Nuestra prueba de [alturas](alturas.md) usa saltos crecientes y no invoca tal estimación.

## 3. Cambios de signo

Se consultó también *Erdős Pólya Turán consecutive gaps*, *symmetrical differences primes*, *almost all*, *either sign* y *McNew* antes de [bilateral](bilateral.md). La cuestión de Erdős y Turán recogida por [Pintz](https://arxiv.org/abs/1504.06860) se refiere a cambios de signo al mover el índice en una combinación lineal fija. Aquí se mantiene el centro, se varía el salto en una familia de formas y se controla el número de centros sin ambas oscilaciones. No encontré ya escrito este enunciado con ventana arbitrariamente lenta. La [criba de paquetes](paquetes.md) es de tipo Selberg como en la referencia de §2, con la uniformidad necesaria en el número de desplazamientos probada en la propia nota. Ninguna de estas consultas acredita prioridad.

## 4. Referencias para el modelo

Antes de la última vía se contrastaron nuevamente *prime number graph*, *record primes*, *Cunningham chains*, *convex hull*, *midpoint convex primes*, *symmetric differences* y el registro de 454. Ni el [argumento original de Pomerance](https://math.dartmouth.edu/~carlp/PDF/paper19.pdf) ni la [cuestión de cobertura por rectas](https://arxiv.org/abs/2605.22752) dan una estimación para los dos contadores a todas las distancias con un mismo inicio.

Se buscaron también *Cramér model*, *record gaps*, *prime number graph*, *midpoint convex*, *random walk*, *moving boundary*, *editing*, *Gumbel*, *small prime sieve* y *Chernoff distribution*. [Kourbatov](https://arxiv.org/abs/1401.6959) trata una ley de máximos de **huecos** en el modelo. La condición adicional de supervivencia del segundo contador no es parte de aquella variable. [Groeneboom, Lalley y Temme](https://www.sciencedirect.com/science/article/pii/S0022247X14009895) estudian el máximo browniano con parábola. La nota de carrera establece la existencia y positividad de una constante por aproximaciones normales sin evaluar funciones especiales. Para las limitaciones de Cramér y modelos de criba más amplios véanse [Banks, Ford y Tao](https://arxiv.org/abs/1908.08613). En rueda sólo se retira una clase por cada uno de a lo sumo $\log j$ primos en la banda que empieza en $2^j$. No se transfiere la ley de máximos a un modelo de criba más profunda. No identifiqué un antecedente directo de las conclusiones de las cuatro notas probabilísticas y no afirmo prioridad.
