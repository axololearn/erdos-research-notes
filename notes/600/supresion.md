# Refuerzo por supresión previa de las posiciones vacías

29 de diciembre de 2026 UTC. Complemento de [prioridad](prioridad.md) y [cociente](cociente.md) para [Erdős 600](https://erdosproblemaday.com/problem/600). Retenemos la notación de ambas pruebas. El objetivo aquí es la pregunta del cociente. Sigue abierta su convergencia a uno.

**Corolario.** Para los mismos $n\ge3000$,
$$
                          F_3(n)\le (25/13) F_2(n).
$$

Ahora elegir $k=\lceil 17n/1000\rceil$, de modo que $17/1000\le p\le 52/3000$. Usar las mismas multiplicidades y la misma proyección. En cualquier pieza ordinaria retirar primero los vértices de multiplicidad cero y conservar sólo las aristas de los triángulos que sobreviven. Usar una sola posición de cada vértice de multiplicidad positiva. En este grafo residual cada arista tiene uno o dos testigos. Ninguna componente auxiliar nueva puede tener por pieza un $K_4$ o un octaedro. En efecto, todas las aristas de una pieza así ya tienen dos testigos dentro de ella. No pudieron tener ningún otro originalmente y habría sido ella misma una pieza excepcional del grafo inicial. Por tanto se puede aplicar la extracción de fracción $6/11$ en todo el grafo residual de esta pieza.

Una arista con un testigo sobrevive con probabilidad al menos $1-3p$. Para una con dos testigos el fracaso requiere la pérdida de al menos un extremo o de ambos testigos. La primera probabilidad es $2p-k(k-1)/(n(n-1))$ y la segunda $k(k-1)/(n(n-1))$. Su suma es $2p$. Si la pieza original tiene $b=|V(H)|\ge4$ triángulos, la fracción de aristas con dos testigos es
$$
       \frac{e(H)}{3b-e(H)}\ge\frac{b-1}{2b+1}\ge1/3
$$
por conexión de H. En esperanza se conserva entonces al menos la fracción
$$
                      (6/11)(1-8p/3)>13/25.
$$
Si $b\le3$, se puede seleccionar antes de las supresiones una fracción al menos $3/5$ de aristas. Para uno o dos triángulos se toma uno y para tres se toman los dos extremos del camino auxiliar. Aun tras las supresiones se conserva en esperanza la fracción al menos $(3/5)(1-3p)>13/25$.

En las piezas excepcionales usar directamente las dos recetas anteriores. El coeficiente cuadrático de la cota de esperanza en [cociente](cociente.md#4-una-composición-que-mantiene-el-orden-total) es a lo sumo
$$
       \max\left\{6+6\frac{n}{n-1},\frac{45}4+\frac{15}2\frac{n}{n-1}\right\}<19.
$$
Por tanto la fracción esperada es al menos $1/2+(3/2)p-19p^2$, creciente en este intervalo, con valor $520009/10^6>13/25$ en el extremo inferior. Sumar sobre todas las piezas prueba el corolario. $\square$
