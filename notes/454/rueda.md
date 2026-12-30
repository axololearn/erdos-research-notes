# Robustez del exponente tras una criba previa

30 de diciembre de 2026 UTC. Ver [antecedentes](frontera.md). Modificamos el [modelo independiente](cramer.md) para evitar divisores pequeños. La rueda se fija antes del muestreo, y sólo se busca la constante de primer orden, sin extrapolar la ley de máximos ni la resistencia.

## 1. Variante

Sobre cada banda $[2^j,2^{j+1})$ con $j\ge10$, elegir arbitrariamente un conjunto de a lo sumo $\lfloor\log j\rfloor$ primos y para cada uno una clase prohibida. Escribir $\delta=\prod_p(1-1/p)$ para la fracción de enteros admisibles en un periodo completo. Seleccionar cada posición x admisible de la banda, de modo independiente, con probabilidad
$$
                 1/(\delta\log x).
$$
Como $\delta^{-1}\le1+\log j$ por $p_i\ge i+1$ para el primo i-ésimo en orden creciente, las probabilidades son válidas. El prefijo anterior se fija arbitrariamente. Por ejemplo podemos retirar en cada banda los múltiplos de los primeros $\lfloor\log j\rfloor$ primos. La rueda puede ser aleatoria e independiente de las pruebas posteriores, condicionando a su elección.

Se cumplen (1) y (2) de [Cramér](cramer.md) con las mismas constantes. Para verlo usamos las escalas $X=(5/4)^m$, $b=5/4,3$, $L=\log X$ y los parámetros $c,\varepsilon,h,H,t$ de esa prueba. Por inclusión y exclusión, en cualquier intervalo de W posiciones contenido en una sola banda de índice j, la cuenta de admisibles es
$$
                   \delta W+O(j^{\log 2}).
$$
En los intervalos de $[X/2,4X]$ el error de una banda es por tanto $O(L^{\log 2})$.

Por suma parcial la media del número de elegidos en cualquier intervalo de $[3,10X]$ difiere de la suma de los $1/\log x$ en $O(L^2)$, incluyendo todas las bandas y el prefijo. Para los intervalos de $[X/2,4X]$, que cortan sólo un número acotado de bandas, el error es $O(L^{\log 2-1}\log L)=o(1)$. La concentración por Hoeffding se conserva salvo el error constante del prefijo. Así el argumento de [Cramér §5](cramer.md) conserva su validez en los saltos $i>H$, al dominar allí la diferencia de medias a cualquier potencia fija de L.

## 2. Medir distancias por posiciones permitidas

Fijar un centro admisible x en $[X,bX)$ y una de las ventanas simétricas de radio $w_r=\lceil20rL\rceil$ de Cramér, con $L^3\le r\le H$, contenida en una misma banda que x. Para estudiar la ley homogénea poner $p=1/(\delta\log x)$ en las posiciones permitidas y prolongar la misma rueda y la misma probabilidad fuera de la ventana. Si en cada lado el i-ésimo éxito se produce en la posición permitida número $K_i$ contando desde el centro excluido, su distancia real es
$$
               (K_i+O(L^{\log 2}))/\delta.
$$
Se aplica la cuenta de posiciones a toda la distancia usando la rueda prolongada. Las diferencias sucesivas de los $K_i$ son geométricas independientes.

Así el suceso de que los primeros r saltos superen o igualen el umbral t se sitúa entre dos sucesos como en Cramér (3), con umbrales enteros redondeados hacia fuera de $\delta t\pm C L^{\log 2}$ para C absoluto suficiente.

Para umbrales no negativos, el coste por el factor geométrico de (3) es $X^{-c+o(1)}$ uniformemente, porque $p=o(1)$ y $p\delta t=t/\log x$. Si c es cero basta la estimación inferior para el umbral positivo y la superior para el negativo. En el segundo caso [resistencia (3)](resistencia.md) sólo pierde una potencia de L. También el coste de un número insuficiente de éxitos es exponencialmente pequeño en r por concentración binomial, pues a cada lado hay $(20+o(1))\delta rL$ posiciones útiles y en ellas tanto la probabilidad fija como la verdadera exceden $1/(2\delta L)$.

La comparación con el modelo variable sigue ambos pasos de §3 de Cramér. Para $r=H$ la monotonía dentro de la banda da la cota inferior por acoplamiento en los sitios permitidos. Para $r\le h$ la perturbación absoluta de cada probabilidad admisible es $O(r/(\delta XL))$, de modo que el coste en el exponente del momento de orden $\lceil L\rceil$ del cociente de leyes es $O(L^2r^3/(\delta X^2))=o(1)$ incluso sin ahorrar en el número de posiciones. Se concluye en la notación de (4) de Cramér
$$
 \Pr(F_H(x))\ge X^{-c+o(1)}H^{-1/2},\qquad
 \Pr(G_r(x))\le X^{-c+o(1)}r^{-1/2}\quad(L^3\le r\le h).
$$
Cada desigualdad requiere sólo que su propia ventana quepa en la banda.

## 3. Extremos de las bandas

Para la cota inferior conservar sólo los centros a distancia $>w_H$ de ambos bordes. El número de sitios admisibles entre ellos es $X^{1+o(1)}$ por la cuenta de §1. Sus probabilidades de selección son $X^{o(1)}$ y la prueba de segundo momento de Cramér §4 se mantiene con pérdidas $X^{o(1)}$ en los dos términos de la varianza y en la media. Todos los márgenes son potencias fijas.

Para la superior, en cada centro a distancia $d\ge100L^4$ de los bordes usar $r=\min(h,\lfloor d/(61L)\rfloor)$. Al sumar en x se obtiene a lo sumo $O(X/\sqrt h+\sqrt h L)$ para la suma de $1/\sqrt r$, pues sólo hay $O(1)$ bordes en la región de interés y para los centros cercanos basta sumar $O(\sqrt{L/d})$ hasta $61hL$. En los $O(L^4)$ sitios restantes basta que, para lograr t, las t posiciones posteriores al centro estén vacías por [carrera §1](carrera.md). Su probabilidad es $\le X^{-c+o(1)}$ incluso cruzando bordes, por la estimación de medias de §1 y $1-v\le e^{-v}$. Así se conserva la cota de esperanza $X^{2/3-c+\varepsilon/2+o(1)}$, suficiente para concluir igual que en Cramér §5.

## 4. Los mismos patrones con dos límites superiores opuestos

Para la rueda que retira los múltiplos de los primeros $\lfloor\log j\rfloor$ primos existen dos sucesiones crecientes de enteros positivos, iguales término por término salvo a lo sumo $N^{2/3+o(1)}$ posiciones hasta N, con estas propiedades.

* En ambas todo primo fijo deja finalmente de dividir los términos.
* El límite superior del mínimo simétrico vale dos en una de ellas y en la otra es infinito con el exponente de Cramér.
* Para cualquier $k$ fijo y cualquier conjunto de k desplazamientos enteros fijos $h_1,\ldots,h_k$ distintos, el número de $1\le n\le X$ con todos los $n+h_i$ presentes es en ambas
$$
  (\mathfrak S+o(1))X/(\log X)^k,\quad
  \mathfrak S=\prod_p(1-\nu_p/p)(1-1/p)^{-k},
$$
donde $\nu_p$ es el número de residuos distintos de los desplazamientos módulo p. Para $\mathfrak S=0$ sólo hay un número finito de tales n.

En efecto para la muestra de §1 la esperanza en una banda se calcula salvo $O_h(1)$ posiciones de borde por inclusión y exclusión. La densidad de posiciones que admiten toda la lista es $\prod_{p}(1-\nu_p/p)$ sobre los primos de la rueda con error en la cuenta $\le(1+k)^{\lfloor\log j\rfloor}$ en cualquier subintervalo por el teorema chino. Cada posición válida tiene probabilidad $(1+o(1))/(\delta\log n)^k$. La serie singular truncada tiende a la completa pues para p suficientemente grande $\nu_p=k$.

Sumando las bandas y sus fracciones hasta X se obtiene la media indicada. Las anteriores a $\sqrt X$ cuestan $O(\sqrt X)$, y en las posteriores se puede usar $\log n\sim\log X$ tras retirar hasta $X/(\log X)^{k+2}$. La suma de los errores polinómicos en j es despreciable. La varianza es $O_k(X)$ pues cada suceso sólo comparte variables con a lo sumo $k^2$ otros. Chebyshev en $X=m^2$, Borel–Cantelli e interpolación monótona dan la fórmula casi segura, simultánea por numerabilidad. El caso de serie nula sale de la criba eventual.

Ahora aplicar la construcción de [Selberg §§2–3](selberg.md) a la muestra, con $G_m(i)=a_m+(i-m)\log a_m$. No se requiere RH para esta aplicación a enteros aleatorios. Casi seguramente, para todo cubo m suficientemente grande,
$$
     m^{1/3}+\max_{|i-m|\le100m^{2/3}}|a_i-G_m(i)|\le m^{1/3+o(1)}.
$$
En efecto $a_m\sim m\log m$. Para $w=|a_i-a_m|$ la concentración simultánea de §1, con potencias diádicas comparables a $m\log m$ o las escalas de razón $5/4$, da
$$
   |i-m|=\frac{w}{\log a_m}
           +O\left(\sqrt w\log m+\log^2 m+\frac{w^2}{m\log^3m}\right)
$$
por derivación del término de media. Como $w=o(m\log m)$, primero se deduce $w=O(m^{2/3}\log m)$ absorbiendo los errores para w superior a $\log^6 m$. Volviendo a la fórmula se obtiene la cota.

Se cumplen así ambas cotas (1) de Selberg con margen en la puntual. Su construcción usa en los términos intactos sólo estas comparaciones geométricas, el crecimiento estricto y la evitación de divisores pequeños. El último requisito se pide aquí sólo para cada primo fijo y lo cumplen tanto los intactos como las marcas y el llenado. No se exige en los intactos la escala de exclusión de primos de [edición](edicion.md). Para los modificados se mantiene el mismo procedimiento, y todas las zonas siguen disjuntas con longitud $m^{1/3+o(1)}$. La sucesión resultante tiene el mínimo de límite superior dos. Las dos listas de valores hasta $X+\max|h_i|$ difieren en a lo sumo $X^{2/3+o(1)}$ sitios, por crecimiento entero y la cuenta de índices modificados. Cada discrepancia puede cambiar a lo sumo k de los sucesos. Así se conserva la fórmula.

En conclusión, las asintóticas de tuplas **fijas**, incluso junto a la evitación eventual de los primos fijos, no bastan para deducir el 454 para una sucesión general. No se considera aquí la hipótesis uniforme sobre tuplas crecientes de [Banks, Ford y Tao](https://arxiv.org/abs/1908.08613).

Para el último paso de Selberg §3 en la muestra, basta $a_j/j\to\infty$ para garantizar minimizadores únicos a pendientes irracionales y su fuga a infinito. Todos los términos finalmente son impares, y los pares de índices de los saltos cortos en centros grandes son ambos finales. Si se usa la paridad para **todos** los saltos en un minimizador, el único problema sería tocar el prefijo fijo. Se evita tomando desde el comienzo el prefijo vacío. Con esta elección todos los términos de la muestra y de su edición son impares. Otra verificación es que la concentración simultánea e integración de la media dan $\#\{j:a_j\le x\}=\operatorname{li}(x)+O(\sqrt x\log x)$, suficiente para el equivalente con error utilizado en Selberg.
