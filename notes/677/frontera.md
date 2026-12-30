# Mínimos comunes múltiplos en dos bloques separados

30 de diciembre de 2026 UTC. [Ficha](https://erdosproblemaday.com/problem/677) · [Bloom](https://www.erdosproblems.com/677) · [Teorth](https://github.com/teorth/erdosproblems) · [Examen de Plasma](https://erdosproblems.ai/wiki/problems/integer_sequences/E0677).

Para $x\ge0$ y $k\ge1$ enteros sea $M(x,k)=\operatorname{mcm}(x+1,\ldots,x+k)$. La pregunta es si
$$
        n,m\in\mathbb Z_{\ge0},\quad m\ge n+k
             \quad\Longrightarrow\quad M(n,k)\ne M(m,k).
$$
Los dos largos se exigen iguales. Las coincidencias con longitudes distintas no son contraejemplos. Se revisaron las fichas, los dictámenes del portal, manuscritos y depósitos de diciembre. No localicé una prueba convincente para todo k. La búsqueda de antecedentes no certifica prioridad.

## Qué se conoce

* [Danesh y Bianchetti](https://ijmttjournal.org/public/assets/volume-72/issue-9/IJMTT-V72I9P101.pdf) tratan hasta cuatro y transportan potencias primas al intervalo de diferencias. [Julsgaard](https://doi.org/10.6084/m9.figshare.35163202) trata cinco y seis mediante ecuaciones en curvas. Véanse su [texto de aiXiv](https://aixiv.online/pdf/2612.03214) y el [dictamen](https://erdosproblemaday.com/submission/63rdn6). No se han reproducido esos cálculos aquí.
* [Kapre](https://hexagonmath.org/pdf/2612.05245v1) anuncia $m-n\ge17k+2$ y separaciones de cocientes de términos respecto de fracciones de altura pequeña. Leí sus teoremas con los alineamientos. [Leyva](https://erdosproblemaday.com/submission/cdundx) controla la cuña lineal. [González Mesa y colaboradores](https://github.com/adriangmweb/erdos-677-lcm-separation/tree/f8b656ead0796e699afe9d69f544e149a03e5e3c) demuestran $m-n>(k/2)(m/k)^{1/\sqrt3}$ con dos proyecciones de las posiciones, sobre suma y diferencia, y cuatro pesos cuadráticos. Leída la explicación y el [dictamen de Lean](https://erdosproblemaday.com/submission/9jbhte), sin recompilarlo.
* [Colección de Cheung y Perplexity Computer](https://github.com/Ethan-prog-netizen/erdos-677-partial-results-2026-12/blob/d99f88b116363d7368f333fd7855248c8886ad88/ep677/Erdos_677_Partial_Results.tex), en particular §§1, 5 y los límites de §9. Su teorema F, para $n\ge k^{2k^4}$, fuerza que las $k^2$ celdas de máximos comunes divisores tengan excesos no triviales, y para $n\ge k^{10k^4}$ controla cada logaritmo individual alrededor de $k^{-1}\log(n+i)$. Usa un sistema de coeficientes pequeños, contacto de orden alto con la curva de productos y una cota por resultante que asegura que el valor auxiliar no sea cero. Antecedente de Julsgaard sobre series de rama para siete. Además hay exclusiones de alturas finitas enormes para siete y para varios k pequeños. [Versión 1.5 del trabajo de zonas](https://doi.org/10.5281/zenodo.25294912) y [lectura de una versión anterior](https://erdosproblemaday.com/submission/q9mw3a). Anuncian exclusión para $\log k\ge30000$ y $m\le k^{4+4\sqrt6/3}$, además de exclusiones para $\log k$ muy grande en función del exponente.
* Se contrastaron también *LCM collision*, *auxiliary polynomial*, *height*, *Bézout*, *Siegel lemma*, *shared prime powers*, *block grid*, *separation* y los informes sobre las curvas en ocho y sobre ecuaciones de longitudes distintas. Quedan fuera del objetivo los métodos que sólo dan finitud para cada k.

## Notación de la rejilla

Sea $L_k=M(0,k)$, $P_k(x)=\prod_{i=1}^k(x+i)$ y $D_k(x)=P_k(x)/M(x,k)$. Para una igualdad se tiene
$$
 \frac{P_k(m)}{P_k(n)}=\frac{D_k(m)}{D_k(n)}=\frac ba>1,\qquad
         a,b\mid L_k/k\quad ((a,b)=1).
$$
La variación de la valoración en cada potencia de primo de hasta k es a lo sumo uno y es cero si divide a k. Para las potencias mayores queda a lo sumo una aparición en cada bloque. Con $g_{ij}=(n+i,m+j)$ y $u_{ij}=g_{ij}/(g_{ij},L_k)$ se tiene
$$
  (u_{ij},u_{hl})=1\quad((i,j)\ne(h,l)),\qquad
  \prod_{i,j}u_{ij}=M(n,k)/L_k .
$$
Son las reducciones de la colección anterior. Interesa explotar todos los pares $(i,j)$ a la vez.

## Antes del giro aritmético

22:49–22:50 UTC. Búsquedas por *Hensel*, *every ratio*, *local densities*, *p-adic obstruction*, *Jacobi symbols*, *disjoint blocks*, *Hilbert*, *congruences*, *valuation* y *Pascal triangle*. No encontré que la mera solubilidad en todas las completaciones, imponiendo el mcm local, se haya usado para zanjar el 677. La obstrucción módulo cuatro de [Julsgaard en razón 3 para cinco](https://aixiv.online/pdf/2612.03214#page=12) exige información sobre coordenadas en el grupo de Mordell–Weil. No se debe confundir con probar sólo la ecuación de productos y las condiciones originales en la completación correspondiente. Tampoco basta disponer de una raíz en cada cuerpo si se busca una raíz entera.

Para el estudio de los órdenes de los factores de la fila de binomiales hay antecedentes generales de Kummer y [Rowland](https://ericrowland.github.io/papers/Binomial_coefficients%2C_valuations%2C_and_words.pdf). Interesan los préstamos consecutivos posibles al restar un entero a $k-1$ en base p. Usar la fórmula factorial directamente. No se presupone que la descripción de las valoraciones sea nueva.

## Altura efectiva y criticidad

En la última parte se contrastaron las palabras *effective height*, *abc*, *Belyi*, *Mordell*, *factorial polynomial*, *separated variables*, *critical values* y *rising factorial*. Los resultados de Kummer y de equidistribución local no proporcionan una cota superior. En particular el recuento de Cheung y Perplexity Computer §8 distingue el número de alturas de su tamaño. Para el paso a alturas elegimos usar como entrada externa [el teorema para enteros de EffectiveABC](https://math.mit.edu/~drew/abc/logs/EffectiveABC.lean), con [registro de las comprobaciones](https://math.mit.edu/~drew/abc/index.html). La desigualdad exige $0<\eta<1/2$. No se usa una hipótesis de abc sobre cuerpos numéricos.

La deducción de desigualdades de radicales por Belyi es un argumento conocido, véanse las referencias de [críticos](criticos.md). También se leyeron [Brindza y Pintér (1997)](https://matwbn.icm.edu.pl/ksiazki/aa/aa82/aa8237.pdf), en particular su criterio por discriminantes y sus pruebas numéricas para la derivada. No atribuir novedad al uso de los valores críticos, al teorema de finitud, ni a que los primeros ejemplos no tengan dilataciones racionales entre estos valores. Para el refinamiento [uniforme en el factor real](extremos.md) se consultaron las fuentes de [definibilidad](https://doi.org/10.1112/S0024611500012648) y del [método del determinante](https://people.maths.ox.ac.uk/pila/Ovals.pdf). Los tres límites de la interpolación de la altura se tratan por separado.
