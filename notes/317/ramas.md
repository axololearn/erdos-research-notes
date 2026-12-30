# Polinomios elegidos según los dígitos

La [cota del divisor fijo](divisor.md) persiste con un número de casos que crece casi como el número de puntos de la progresión de ajuste de §2 de esa nota, en el sentido siguiente.

## 1. Enunciado

Fijar r, $C\ge1$ y un grado entero $d\ge1$. Suponer $N\le n_i\le CN$. En el dominio aritmético $\Omega$ de divisor basta exigir una caja de intervalos $I_i\subseteq[-1/2,1/2]$ de longitud $\ge e^{-\sqrt N/3}$, intersectados con $\mathcal S_{n_i}$, como allí. Cubrir $\Omega$ de cualquier forma con
$$
                     J\le \exp(\sqrt N/2)
$$
partes. Para N suficientemente grande hay **una misma parte** en la que, para todo polinomio racional P no constante de grado a lo sumo d en cada variable, el divisor fijo D en esa parte está definido y
$$
                 \log(D/|c|)\le-(\kappa-o(1))W .
$$
Aquí c es el coeficiente principal lexicográfico y $W=\sum_i n_i\alpha_i$ para su monomio $X^\alpha$. El error es uniforme a r,C,d fijos. Por tanto la sola selección entre polinomios de grado fijo según las sumas o los dígitos no resuelve la obstrucción del §4 de divisor mientras se mantenga en cada caso el control real sobre una caja completa de la escala indicada. Para usar la formulación con dígitos basta elegir una representación admisible de cada tupla y asignarla al caso que le corresponda.

## 2. Digitaciones y progresiones

Fijar K. Sea $\mathcal P$ la unión en i de los primos $n_i/(K+1)<p\le n_i$. Crear palabras independientes por primo. La letra de p es la tupla de valores $a_{pi}\in\mathcal S_k$ si $k=\lfloor n_i/p\rfloor$ está entre 1 y K, y $a_{pi}=0$ en los demás casos. Elegirla uniformemente entre las tuplas posibles. Cada alfabeto tiene tamaño a lo sumo $A_K^r$. Formar
$$
                s_i=\sum_{p\in\mathcal P}a_{pi}/p.
$$
Esto da sumas admisibles. Los denominadores para una coordenada son múltiplos de un único primo de $\mathcal P$, pues para N grande ni siquiera el producto de dos de ellos cabe hasta CN. Además $|s_i|=O_{K,C}(1/\log N)$ por el teorema de los números primos.

Tomar el Q común construido en divisor §2 para n=N, de modo que $\log Q\sim\sqrt N$. En cada palabra hay, por cada i, un conjunto de
$L=\lfloor e^{3\sqrt N/5}\rfloor$
enteros consecutivos $|m_i|\le Q$ con $x_i=s_i+m_i/Q$ en $I_i$. En efecto la longitud disponible en la malla es al menos $Q e^{-\sqrt N/3}-1$ y $|m_i/Q|\le3/4$ eventualmente. Como ningún primo usado en Q pertenece a $\mathcal P$, las representaciones anteriores y las de §2 de divisor son disjuntas en denominadores. Los productos de estos conjuntos dan $L^r$ tuplas de la caja por palabra.

Asignar una tupla a una de las partes que la contienen. Para cada palabra escoger una parte que reciba al menos $L^r/J$ de sus tuplas. Alguna parte fija se escoge en un conjunto E de palabras de probabilidad al menos $1/J$.

## 3. Determinantes en las fibras

Para cada palabra de E hay en las tuplas asignadas a esta parte una colección de $(d+1)^r$ vectores m cuya matriz de evaluaciones de los monomios $Y^u$, $0\le u_i\le d$, tiene determinante entero $\Delta\ne0$ y $\log|\Delta|\ll_{d,r}\sqrt N$. Si no tuviera rango completo habría un polinomio no nulo que se anula en al menos $L^r/J$ puntos del producto, más de $rdL^{r-1}$. Esto contradice la cota elemental de ceros, por inducción en r usando el coeficiente superior en la última variable y el límite de d ceros donde éste no se anule. La cota de tamaño se sigue de $|m_i|\le Q$.

En particular todo P del enunciado toma algún valor no nulo, pues $P(s+Y/Q)$ no es idénticamente cero. Por la adjunta, para cada primo p y todo vector Y racional con denominadores coprimos con p,
$$
          v_p(P(s+Y/Q))\ \ge\ v_p(D)-v_p(\Delta).                 \tag{1}
$$
En efecto los coeficientes de $\Delta P(s+Y/Q)$ en Y son combinaciones enteras de los valores asignados a la parte. Basta una palabra fija de E y su determinante $\Delta_0$ para deducir en **todos** los primos
$$
 v_p(D)\le v_p(c)+v_p(\Delta_0)+ r v_p(d!).                     \tag{2}
$$

En efecto se aplica la extracción de divisor §3 en Y en los nodos consecutivos de 0 a $\alpha_i$. El término superior es $c Q^{-\sum_i\alpha_i}$ y la pérdida de los factoriales es a lo sumo $r v_p(d!)$. También se puede descartar el término no positivo proveniente de Q.

## 4. Simultaneidad en los primos

Hay una lista de $O_{K,r,C}(\log N)$ palabras de E tal que, salvo para $O_{K,r,C}(\sqrt N)$ primos, todas las letras de cada p aparecen en la lista. Para verlo, poner $b=1/A_K^r$ y usar la ley condicionada a E. Si para m primos alguna letra tiene probabilidad condicional inferior a $b/2$, elegir una tal letra por primo. El número de aciertos en estos primos tiene esperanza condicional a lo sumo $mb/2$. Por Markov, con probabilidad condicional al menos un tercio hay a lo sumo $3mb/4$ aciertos. Sin condicionar, la probabilidad de esto es a lo sumo $\exp(-mb^2/8)$ por Hoeffding y la independencia inicial. Como $1/(3J)\le \exp(-mb^2/8)$ se obtiene $m=O_{K,r}(\sqrt N)$. En los demás primos basta tomar suficientes muestras independientes condicionadas a E. La probabilidad de omitir una letra en l muestras es a lo sumo $(1-b/2)^l$, y hay a lo sumo $CNA_K^r$ pares de primo y letra.

Descartar también los primos de $\mathcal P$ divisores de algún determinante de esta lista. El peso total en $\log p$ de los primos descartados es $O_{K,C,r,d}(\sqrt N\log N)=o(N)$.

## 5. Ganancia de valuación

Para cada p de $\mathcal P$ no descartado, cada letra y cualesquiera enteros $u_i$, se cumple
$$
             v_p(P((a_{pi}/p+u_i)_i))\ge v_p(D).
$$
Basta usar (1) en la palabra seleccionada con esa letra y tomar
$Y_i=Q(a_{pi}/p+u_i-s_i)$, que es racional con denominador coprimo con p. Lo crucial es que una letra ya incluye todas las coordenadas. Por ello se dispone del producto cartesiano completo de las posibilidades de cada coordenada a efectos de la extracción.

Aplicar divisor §3, distribuyendo $\alpha_i+1$ nodos entre los trasladados de los enteros por $a_{pi}/p$ y tomando enteros consecutivos dentro de cada grupo. Como $p>d$, dentro de un grupo las diferencias son unidades. Los demás pares tienen diferencia de valuación $-1$. Si $k_i=\lfloor n_i/p\rfloor$, queda
$$
 v_p(D)\le v_p(c)-
   \sum_{i:\ 1\le k_i\le K}\alpha_i(1-1/A_{k_i}).
$$
En las coordenadas restantes sólo se usaron los enteros consecutivos, sin penalización.

Sumando estas desigualdades y (2) para los demás primos, se obtiene el resultado por el mismo cálculo con primos de divisor §3. El coste de (2) fuera de $v_p(c)$ es $O_{r,d}(\sqrt N)$ en total. El coste de los primos descartados en la suma de ganancias es $o(N)$ para K fijo. Como $W\ge N$, se puede tomar K arbitrariamente grande. Para la uniformidad simultánea se puede elegir la parte que minimiza el peor error normalizado entre los polinomios, pues para cada K la parte construida sirve para todos ellos.
