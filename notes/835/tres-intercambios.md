# Una permutación de seis puntos para todas las intersecciones

29 de diciembre de 2026 UTC. Consecuencia de la concentración local de [permutaciones](permutaciones.md), con la [identidad de transposición de Bernabeu Navarrete](https://erdosproblemaday.com/submission/8n2wrv). No se presupone que exista una partición.

Sean $k\ge4$ par, $n=2k$ y dos listas $\mathcal A,\mathcal D$ de sistemas $S(k-1,k,n)$ en los mismos puntos. Escribir $B=\binom nk/(k+1)$ y $K=B/(2(n-1))$. Tomar $\pi$ uniforme entre las permutaciones que son producto de tres transposiciones disjuntas. Su soporte consta de exactamente seis puntos.

**Proposición.** Salvo probabilidad
$$
              O\left(|\mathcal A|\,|\mathcal D|
                        \frac{(\log n)^{12}}{n^4}\right),
$$
se cumple simultáneamente para todos $A\in\mathcal A,D\in\mathcal D$
$$
       |A\cap\pi D|\ \ge\ \left(\frac12-\frac{5}{\log_2 n}\right)K .
                                                              \tag{1}
$$
En particular, dadas dos coloraciones del 835 en los mismos puntos, incluso si son iguales, cuando k es suficientemente grande existe una permutación de seis puntos para la cual **cada par de colores** aparece en al menos $(1/8-o(1))\binom nk/(k+1)^2$ bloques al comparar ambas coloraciones. Se detalla también una constante algo mayor para un número fijo de transposiciones mayor que tres.

## 1. Un paso y sus excepciones

Fijar dos sistemas A,D. Si $m=|A\cap D|$ y $m'=|A\cap\tau D|$ con $\tau=(ij)$, denotar por w la cantidad de bloques comunes en que los puntos i,j tienen el mismo indicador de pertenencia. Por complemento $w=2m_{ij}$. La identidad de transposición da
$$
                 m'=2K-m+3w,\qquad m'\ge w .
$$
La segunda desigualdad se debe a que esos bloques no se mueven. En particular, para todos los pasos y con $x=m/K,\ x'=m'/K$ se cumple
$$
          x'\ge 2-x,\qquad x'\ge (x-2)/2,\qquad x'\ge0.           \tag{2}
$$

Poner $\eta=1/\log_2 n$ y trabajar con n suficientemente grande. Fuera de $O((\log n)^6)$ transposiciones se tiene
$$
                  x'\ge 2-2\eta+(1/2-3\eta)x .                   \tag{3}
$$
En efecto, para $x<\eta$ basta $x'\ge2-x$. En caso contrario, $m\ge\eta B/(2(n-1))$. Llamar malas a las parejas con $w<(1/2-\eta)m$. En las otras (3) sale de la identidad exacta.

Para contar las malas aplicar la prueba de patrones de [permutaciones §3](permutaciones.md) con $\delta=1/2-\eta$. Recordamos el paso para uniformar en $\delta$. Si hubiera un bosque de r aristas malas con $2r<k$, fijar $2r$ puntos que lo contengan. Cada bloque común se codifica en esos puntos por un bit por componente y un bit por arista que indica si los extremos tienen igual valor. Asignar peso $2^{-r}\delta^j(1-\delta)^{r-j}$ al patrón con j igualdades. El peso total sobre todos los patrones es uno. Entre los bloques comunes la media de j es como máximo $\delta r$. Por la desigualdad de las medias el peso medio es al menos $2^{-r(1+H_2(\delta))}$. Por el diseño A la multiplicidad de cada patrón no supera $\binom{n-2r}{k-r}/(k+1)$. Por tanto
$$
  \frac{\eta}{2(n-1)}
    \le 2^{-r(1-H_2(\delta))}
       \prod_{j=0}^{r-1}\left(1+\frac1{n-2j-1}\right).
$$
Se tiene $1-H_2(1/2-\eta)\ge 2\eta^2$ por la segunda derivada de la entropía binaria. Tomar $r=\lceil(\log_2 n)^3\rceil$. Se cumple $2r<k$ para n grande, el producto tiende a uno y la derecha es a lo sumo $(1+o(1))/n^2$, contradicción. Un bosque generador del grafo de malas tiene menos de r aristas y cubre a todos los vértices no aislados, a lo sumo $2r$. Esto prueba el número uniforme de excepciones de (3).

## 2. Sólo dos fallos pueden impedir la cota

Elegir sucesivamente las tres transposiciones, cada una uniforme sobre los pares de puntos aún no usados. El producto tiene la ley pedida, pues cada permutación admite seis ordenaciones de sus transposiciones disjuntas. Para el par A,D se compara A con la imagen actual de D. Ésta sigue siendo un sistema en los mismos puntos. Condicionalmente a cualquier prefijo, el riesgo de incumplir (3) en el paso siguiente es $O((\log n)^6/n^2)$, porque aún hay $\binom{n-4}2$ o más elecciones. No se requiere independencia. La probabilidad de dos o más fallos es $O((\log n)^{12}/n^4)$ al sumar sobre los tres pares de pasos y usar dos veces la estimación condicional.

Si el último paso cumple (3), se acaba con $x'\ge2-2\eta$. Si no la cumple y ha habido un solo fallo, los dos primeros pasos sí la cumplen. Al terminar el segundo se llega al menos a
$$
              (2-2\eta)(1+1/2-3\eta)=3-9\eta+6\eta^2.
$$
Aplicando (2) al último paso resulta (1). La cota simultánea sigue por unión sobre las dos listas. En la aplicación a colores cada lista tiene $k+1$ sistemas, así que el error tiende a cero. Además $K/(\binom nk/(k+1)^2)=(k+1)/(2(2k-1))\to1/4$.

Para un número fijo $d\ge3$ de transposiciones disjuntas el mismo argumento permite reemplazar el lado derecho de (1) por $(1-2^{2-d}-o(1))K$, manteniendo el orden de la cota de error con constante dependiente de d. En efecto, d menos uno pasos de (3) desde cero alcanzan $4(1-2^{1-d})-o(1)$ y el último paso conserva al menos la mitad del exceso sobre dos. La cota es asintótica, sin conclusión para $k=16$.
