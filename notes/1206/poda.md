# Una selección infinita con ganancia de una raíz cúbica del logaritmo

30 de diciembre de 2026. [Antecedentes](frontera.md). Usamos las entradas aritméticas de [B. L. Koch, v2, §§2–3](https://doi.org/10.5281/zenodo.25694385), con los lápices de cónicas y la idea de fase de [Davis y OpenAI Codex](https://itsdavis.com/solved-conjectures/results/erdos-1206-sidon-cubes/). Aquí la selección final se hace con el [proceso de tasas](proceso.md), simultáneo en todas las capas.

**Conclusión.** Existe un conjunto infinito A de enteros positivos con todos los $a^3+b^3$ distintos para $a,b\in A$, $a≤b$, tal que
$$
        |A\cap[x,2x)|\gg x^{8/9}(\log x)^{-2/3}
$$
para todo x suficientemente grande. Es una mejora en un factor $(\log x)^{1/3}$ sobre la cota inferior anunciada por Koch. Queda abierta la densidad positiva.

## 1. Entradas y fase

Usar $B_j=[X,2X)$ en los enteros, $X=2^j$. Para controlar todos los intervalos de duplicación dividimos en dos partes en $\sqrt 2 X$. Dos partes consecutivas constituyen un intervalo de duplicación con extremos en la progresión geométrica, por lo que cualquier intervalo de duplicación contiene una parte completa.

Por el teorema clásico de las tres potencias cúbicas en progresión aritmética, las colisiones corresponden a las aristas
$$
       a<b<c<d,\qquad a^3+d^3=b^3+c^3.
$$
Con $d\in B_j$ se tiene $c>d/2^{1/3}$, $b^3>d^2$. Dos vértices fijados admiten $X^{o(1)}$ aristas hasta $2X$ por el divisor de la suma o diferencia de los cubos restantes y la determinación cuadrática de la pareja. Tomamos de Koch (1) y (2), respectivamente,
$$
 \#\{e:d\in B_j,b≤Y\}\ll Y^{4/3}j^2,\quad
 \#\{e:d\in B_j,h_1a^3+h_2b^3+h_3c^3=t\}≤X^{1+o(1)}.        \tag{1}
$$
La segunda vale uniformemente en t entero y $0<\max |h_i|≤j$.

Seguir a Koch y exigir fase en cada $n\in B_i$, $i≥2$,
$$
      \|αn^3+β-(\log i)/8\|_{\mathbb R/\mathbb Z}<1/(200i),
$$
con $α,β$ independientes uniformes en el círculo. Si $a≥X^{1/5}$ y todas las fases pasan, entonces $b<4a$. En efecto, sean $l,k,i,j$ los cuatro índices. Se tiene $l≥j/6$ e $i≥j-1$ para j grande. Al restar las fases se obtiene
$$
 |\log(k/l)-\log(j/i)|≤.6/j,
$$
sin vuelta en el círculo por $\log 6<4$. Si $k-l≥2$, la primera cantidad logarítmica es al menos $2/j$ mientras la segunda es a lo sumo $1/(j-1)$.

## 2. Muestra y pérdidas lejanas

Fijar $δ=1/10000$, $w=1/9−δ$. De los vértices que pasan la fase muestrear cada uno independientemente con probabilidad $2^{-wi}$ en $B_i$. En ambas partes de cada capa quedan $\asymp X^{1-w}/j$ casi seguramente para j grande. Las fases de dos enteros distintos son independientes por el endomorfismo sobreyectivo del toro, así que basta Chebyshev y suma de las probabilidades.

Borrar el mayor vértice de cualquier arista muestreada que tenga $a<X^{1/5}$ o $b<X^{.99}$. En el primer caso aun ignorando fases, la esperanza de pérdidas en j es a lo sumo
$$
     X^{-2w+o(1)}\sum_{a<X^{1/5}, b<2X}(ab)^{-w}
         ≤ X^{1.2-3.2w+o(1)}.
$$
En el segundo caso restante usamos $b<4a$ y (1). Para b en $B_k$, $Y=2^k$, se paga $O(X^{-2w}Y^{4/3−2w}j^2)$. El total es $O(X^{1.32−3.98w} j^2)$. Ambos exponentes son menores que .88, por lo que casi seguramente estas pérdidas son despreciables por Markov y Borel–Cantelli.

## 3. Control simultáneo de las aristas cercanas

En la muestra, antes de borrar, para $j≥k≥.99j−1$ se tienen casi seguramente para j suficientemente grande las cotas
$$
 \#\{e:d\in B_j,b\in B_k,b<4a\}
   \ll M_{jk}=X^{-2w}Y^{4/3−2w}/j.                         \tag{2}
$$
Repetimos la cuenta de frecuencias de Koch para justificar la uniformidad. Para cada arista en cuestión mayorar las tres pruebas de fase de a,b,c por el producto de tres copias de
$$
     P(t)=2\left|j^{-1}\sum_{u=1}^j e^{2πiut}\right|^2,
$$
con t el argumento correspondiente. La parte real de cada sumando es mayor que $1/\sqrt 2$ dentro de la ventana. Omitir la fase de d y conservar los cuatro indicadores independientes de muestreo, definidos también para vértices que no pasen las fases. Llamar $Z_e$ al término, $Z$ a la suma.

Salvo $X^{1+o(1)}$ aristas por (1) con t cero, la media de las tres copias es $(2/j)^3$, al integrar en α, pues sólo sobrevive la terna de frecuencias cero. En las excepcionales basta ocho. Como $Y^{4/3}≥X^{1.32}/3$, la primera cota de (1) da $\mathbb EZ\ll M_{jk}$.

Para cada e hay a lo sumo $X^{1+o(1)}$ aristas f que comparten una raíz o una frecuencia no constante del toro con signo opuesto, por (1) y los $O(j^6)$ pares de ternas, o fijando una segunda raíz. Incluso si la componente en α es cero y la componente en β no lo es, la terna de frecuencias del otro producto no puede ser nula, de modo que se aplica (1) con t cero. Si no se da ninguno de los dos sucesos la covarianza se anula por integración. Compartir dos raíces deja sólo $X^{o(1)}$ posibilidades y $\mathbb E Z_e Z_f≤8\mathbb E Z_e$. Para las demás parejas que contribuyen a la varianza se requieren al menos tres elecciones nuevas, de índices $≥.99j-3$. Luego
$$
 \operatorname{Var} Z\ll X^{1−2.97w+o(1)}M_{jk}.
$$
Basta Chebyshev a nivel $M_{jk}$, ya que $M_{jk}≥ X^{.87}$ finalmente y sólo hay $O(j)$ índices k.

## 4. Ciclos

En el hipergrafo determinista de aristas cercanas ($b<4a,b≥X^{.99}$) descartar, antes de aplicar cualquier aleatoriedad, los vértices de índice i cuyo grado exceda $2^{.36i}$. Las aristas que los contienen tienen índice mayor j entre i y $(i+3)/.99$, por lo que (1) acota el número de descartes por
$$
 2^{(4/(3·.99)-.36+o(1))i}=o(2^i).
$$
Son descartes deterministas, de modo que la población restante satisface la misma concentración inicial en ambas partes y no aumentan las otras cotas.

Borrar en cada ciclo de longitud dos, tres o cuatro de la muestra un vértice de máximo índice. Para longitudes tres y cuatro basta considerar ciclos simples en que las únicas intersecciones son vértices únicos consecutivos todos diferentes. Cualquier otro ciclo de Berge de estas longitudes contiene uno más corto. En longitud dos son dos aristas que comparten al menos dos vértices.

Si el índice máximo del ciclo es j, cada vértice del mismo tiene índice $≥.95j$ para j grande, por propagación a lo sumo cuatro veces de $i≥.99j−3$ dentro de cada arista. Para longitud r hay a lo sumo
$$
            O(X^{1+.36(r-1)+o(1)})
$$
ciclos antes de la muestra. Empezar por un vértice de enlace, recorrer las primeras $r−1$ aristas desde el enlace anterior con a lo sumo $X^{.36}$ opciones y tres salidas en cada paso, y cerrar con dos vértices fijados. En longitud dos hay al menos cinco vértices y en tres y cuatro hay $3r$ vértices. Aun ignorando las fases el coste esperado en j tiene exponente a lo sumo
$$
       1+.36(r-1)-.95 w\begin{cases}5&r=2,\\3r&r=3,4\end{cases}
$$
más $o(1)$. Los tres son menores que .86, así que el borrado es despreciable simultáneamente por el mismo argumento de §2.

## 5. Grado ponderado

En lo que queda dar a cada vértice de índice i peso $p_v=2^{-δi}$. Por (2) la suma de los productos de los cuatro pesos para j,k fijados es
$$
 \ll M_{jk}(XY)^{-2δ}=j^{-1}X^{-2/9}Y^{10/9}.
$$
Si i es el índice de un vértice de una de esas aristas, entonces $i=j+O(1)$ o $i=k+O(1)$. En el primer caso sumar geométricamente en $k≤j$ y en el segundo en $j≥k$. Por tanto en cada parte de la capa i
$$
 \sum_v\sum_{e\ni v}\prod_{u\in e-\{v\}}p_u\ll 2^{δ i}2^{8i/9}/i,
$$
del orden a lo sumo de la población de la parte. Fijar una realización con los controles anteriores, suprimir los índices iniciales necesarios y después los vértices cuya suma interior supera una constante fija suficientemente grande. Se retiene al menos media población y sólo bajan los grados ponderados.

Se cumplen así todas las hipótesis de [proceso](proceso.md). Las proporciones elegidas proporcionan por parte
$$
     \gg (2^{(1-w)i}/i)i^{1/3}2^{-δ i}=2^{8i/9}i^{-2/3}
$$
vértices simultáneamente y ninguna arista completa, como se quería.
