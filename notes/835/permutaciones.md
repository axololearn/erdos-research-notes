# Cuántas transposiciones pueden separar dos sistemas

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Usamos la [identidad de Bernabeu Navarrete](https://erdosproblemaday.com/submission/8n2wrv) con las convenciones de [orientaciones](orientaciones.md).

Sea $k\ge16$ par, $n=2k$ y sean A y D sistemas $S(k-1,k,n)$ en los mismos puntos. Llamar $B=\binom nk/(k+1)$ a la talla de cada uno, $H=A\cap D$, $m=|H|$, $K=B/(2(n-1))$, $r_0=\lceil\log_2 n\rceil$.

**Proposición.** Entre todas las transposiciones de los puntos, las que dejan a A y la imagen de D disjuntos forman un grafo que es unión de grafos bipartitos completos e independientes aislados. El rango de un bosque generador, esto es, su número de aristas, no pasa de $r_0$. Por tanto hay a lo sumo $\lfloor(r_0+1)^2/4\rfloor$ transposiciones de ese tipo.

Si ya eran disjuntos, entre todos los ciclos de tres puntos hay a lo sumo
$$
  \left\lfloor\binom n2 (r_0-1)/3\right\rfloor
$$
que mantienen esa propiedad. Entre los productos de dos transposiciones disjuntas hay a lo sumo
$$
  \left\lfloor\binom n2 \bigl(\lfloor(r_0+1)^2/4\rfloor-1\bigr)/2\right\rfloor .
$$
Para $k=16$ los tres límites son respectivamente 9, 661 y 1984.

## 1. El grafo y el bosque

Para $\tau=(ij)$ y $m_{ij}$ el número de bloques de H que contienen i y j se tiene
$$
                    I(A,\tau D)=2K-m+6m_{ij}.                       \tag{1}
$$
Si la izquierda es cero, $m_{ij}=0$, pues esos bloques no se mueven. Además $m=2K$. Recíprocamente, con $m=2K$ basta $m_{ij}=0$. Como H es cerrado por complemento, esta última condición significa que las dos columnas de i y j en la matriz de incidencias de H son complementarias. Por tanto, si hay alguna arista, cada componente no trivial se forma con las dos clases de columnas de un par de vectores complementarios, y es bipartita completa.

Supongamos que el grafo contiene un bosque con r aristas, $2r<k$. Fijar un conjunto de $2r$ puntos que contenga todos los vértices incidentes con esas aristas. Los patrones de pertenencia de un bloque común sobre estos puntos deben respetar las r restricciones de valores opuestos. Hay $2^r$ patrones, pues en cada una de las r componentes del bosque sobre $2r$ puntos, incluidos los aislados, basta elegir una raíz y su valor.

Sobre menos de k puntos, la distribución de un bloque uniforme de A coincide con la de un k-subconjunto uniforme. Esto se sigue de la definición de diseño e inclusión-exclusión. Por tanto, para un patrón con s puntos presentes hay $\binom{n-2r}{k-s}/(k+1)$ bloques en A. El binomial es máximo en $s=r$. Al cubrir los $m=B/(n-1)$ bloques de H resulta
$$
 \frac1{n-1}\le 2^r\frac{\binom{n-2r}{k-r}}{\binom nk}
             =2^{-r}\prod_{j=0}^{r-1}\left(1+\frac1{n-2j-1}\right).
                                                                      \tag{2}
$$
Tomar $r=r_0+1$. Para $k\ge16$ se cumple $r\le(k-1)/2$. Por ejemplo $2k\le2^{(k-3)/2}$ para k par desde 16, y por ser k par basta usar $2k\le2^{(k-4)/2}$, que también vale y se mantiene al pasar de k a $k+2$. El producto de (2) es a lo sumo $\exp(r/(n-2r+1))<\exp(1/2)<2$. Como $2^r\ge2n$, hay contradicción.

Una componente bipartita completa con $s+1$ vértices usa s aristas en el bosque y aporta a lo sumo $\lfloor(s+1)^2/4\rfloor$ aristas. Para s y t positivos se cumple $(s+1)^2+(t+1)^2\le(s+t+1)^2$. Sumando, resulta el límite indicado.

## 2. Dos pasos desde sistemas disjuntos

Si A y D son disjuntos, fijar una primera transposición $\tau$. Al aplicar la proposición a A y $\tau D$, la propia $\tau$ es una arista del grafo, pues restaura D. Las demás aristas que tocan uno de sus extremos son a lo sumo $r_0-1$. En efecto, en una componente completa bipartita el número de esas aristas es el orden de la componente menos dos. El producto de una segunda transposición de esa clase con $\tau$ es un ciclo de tres puntos, y cada ciclo tiene exactamente tres factorizaciones ordenadas así. Las parejas sin punto común dan productos de transposiciones disjuntas y cada producto tiene dos factorizaciones ordenadas. Esto prueba las dos cotas restantes.

## 3. Si sólo se exige reducir la intersección

Fijar $0<\delta<1/2$. El grafo de las transposiciones con $I(A,\tau D)\le\delta m$ tiene un bosque generador de tamaño a lo sumo
$$
                 \frac{\log_2 n+O_\delta(1)}{1-H_2(\delta)},
             \qquad H_2(x)=-x\log_2x-(1-x)\log_2(1-x).
$$
En particular tiene $O_\delta(\log^2 n)$ aristas. Para $\delta<1/3$ es además libre de triángulos, pues toda asignación binaria sobre una terna da valores iguales en alguna pareja y cada igualdad designa bloques comunes no movidos, a lo sumo una fracción $\delta$ de H.

En efecto, una sola arista ya exige $m\ge B/((n-1)(1+\delta))$ por (1). Para un bosque de r aristas como en la sección 1 cada bloque de H tiene un patrón de valores sobre las r raíces y un indicador por arista que señala si ambos extremos tienen el mismo valor. Estos datos determinan el patrón completo sobre los $2r$ puntos. Para cada arista, a lo sumo $\delta m$ bloques tienen allí un uno, porque no se mueven.

Si un patrón tiene j indicadores uno, darle peso $2^{-r}\delta^j(1-\delta)^{r-j}$. La suma de los pesos sobre todos los patrones es uno. En H la media de j es a lo sumo $\delta r$, de modo que la media geométrica de los pesos es al menos $2^{-r(1+H_2(\delta))}$. Por la desigualdad de las medias, la suma de pesos de los m bloques es al menos m por ese factor. Por el tope de multiplicidad por patrón ya probado, la suma es a lo sumo $\binom{n-2r}{k-r}/(k+1)$. Así
$$
 \frac1{(n-1)(1+\delta)}
 \le 2^{-r(1-H_2(\delta))}
       \prod_{j=0}^{r-1}\left(1+\frac1{n-2j-1}\right).
$$
Para $r=\lceil(\log_2 n+2)/(1-H_2(\delta))\rceil$ el producto tiende a uno y $2r<k$ para n grande. Se obtiene una contradicción. El grafo está contenido en las cliques sobre cada componente y por tanto aporta a lo sumo el binomial de dos sobre el orden del bosque sin aislados, que es $O_\delta(\log^2 n)$.

Las estimaciones son necesarias para dos clases de la partición, incluso cuando no se conoce ninguna acción de grupo sobre todos los colores. No impiden la existencia de las dos clases.
