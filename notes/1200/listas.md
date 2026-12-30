# Listas de residuos obligatorias en una cobertura arbitraria

30 de diciembre UTC. [Antecedentes](frontera.md). Se investiga el coste de la dependencia entre las clases. La afirmación determinista permite cualquier mecanismo para elegirlas. La probabilística admite toda ley simultánea, incluso no uniforme.

## 1. Enunciado

Tomar $\sqrt N\le y<N$ y cualesquiera primos elegidos hasta N, una clase $b_p$ por cada uno, con coste total acotado por K fijo. Denotar por $z$ la fracción de posiciones de $[1,N]$ que quedan al usar sólo los primos hasta y, por $z'$ la fracción al final, y por m la masa $\sum_{p>y}1/p$ de los primos elegidos por encima de y. Poner $L=\log N$ y suponer N grande.

Dividir $(y,N]$ en franjas $(Q,2Q]$ con $Q=2^j y$, truncando la última. Usar las franjas en cualquier orden. Al llegar a la franja de p se le puede asignar una lista $A_p$ de residuos determinada sólo por p y por el conjunto de posiciones todavía libres **al comienzo de la franja**, de tamaño
$$
                              |A_p|\le p^2 L^5/N .                   \tag{1}
$$
Sea b el coste de los primos elegidos mayores que y para los que $b_p\in A_p$. Entonces
$$
                        z'\ge z e^{b-m}-b-O(1/L).                   \tag{2}
$$
Todas las constantes aquí son absolutas.

Para una ley conjunta arbitraria de elecciones permitir en cada primo también la omisión. Escribir $B_p$ para el símbolo correspondiente entre las $p+1$ opciones y $H_p$ para la entropía condicional de $B_p$ dada la elección de todos los símbolos hasta y y de los de las franjas anteriores, con logaritmos naturales. Se tiene
$$
 \sum_{y<p\le N/2}\frac{\log(p+1)-H_p}{p\log(N/p)}
        \ge \mathbb E b - O((\log L)^2/L).                          \tag{3}
$$
En particular, para $y=N^\theta$ con $\theta\ge1/2$ en alguno de los rangos de [uniforme](uniforme.md) o [retardo](retardo.md), si $\mathbb E z'=o(1)$ a coste acotado por K casi seguramente, entonces el lado izquierdo está separado de cero para **todo** orden de las franjas. En efecto en esos rangos $z\gg_{K,\theta}1$ y $m\le\log2+o(1)$, y basta (2). No se condiciona en ninguna opción de la propia franja.

## 2. Preparar cada lista

Para el conjunto libre T al comienzo de una franja escribir $s=|T|/N$ y
$$
                 d(p,a)=\frac pN|T\cap(a\bmod p)|-s .
$$
Por Parseval sobre cada primo y la [gran criba aditiva](https://kskedlaya.org/ant/chap-largesieve.html) para los indicadores de T,
$$
  \sum_{Q<p\le 2Q}\frac1p\sum_{a\bmod p}d(p,a)^2
    \le \frac{(N+4Q^2)|T|}{N^2}\le 5Q^2/N .
$$
En efecto el sumando por primo es la suma de cuadrados de las sumas de exponenciales sobre T en las frecuencias $a/p$ no nulas, dividida por $N^2$. Las frecuencias de todos esos primos están separadas en el círculo por $1/(4Q^2)$.

Tomar en $A_p$ todas las a con $d(p,a)>1/L$, salvo que su número exceda (1), caso en que se toma la lista vacía. Cada p con ese exceso consume al menos $QL^3/N$ en el lado izquierdo. El coste recíproco de tales primos es $O(L^{-3})$ por franja y por tanto $O(L^{-2})$ en total, aunque cada franja haya sido precedida por elecciones distintas.

## 3. Integrar el coste

Sean $m_j,b_j$ las partes de m y b en la franja j. Fuera de las listas y de los excesos, la fracción de posiciones eliminada en la franja por cada clase es a lo sumo $(s+1/L)/p$. Para cada lista o exceso basta $1/p+1/N$. Así la fracción al salir de la franja es al menos
$$
                    s(1-m_j+b_j)-b_j-e_j
$$
con $e_j\ge0$ y $\sum e_j=O(1/L)$ por lo anterior, por $m=O(1)$ y por $\pi(N)/N=O(1/L)$. Cada $m_j=O(1/L)$ por el teorema de los primos. Componer las desigualdades, minorando por $-b-\sum e_j$ el coste acumulado de las restas y usando
$\prod(1-m_j+b_j)=e^{b-m}+O(1/L)$, da (2).

## 4. Entropía

Condicionar a cualquier historia de probabilidad positiva anterior a la franja. Sea $t_p$ la probabilidad condicional de acertar en la lista, contando la omisión como fallo. La entropía de $B_p$ en esa historia se acota por
$$
 \log 2+t_p\log(p^2L^5/N)+(1-t_p)\log(p+1),
$$
separando el bit de acierto del símbolo dentro de la parte correspondiente. Por tanto al promediar,
$$
           \log(p+1)-H_p\ge (\mathbb E t_p)\log(N/p)-5\log L-\log 2.
$$
Para $\sqrt N<p\le N/2$,
$$
               \sum_p \frac1{p\log(N/p)}\ll\frac{\log L}L ,
$$
por agrupar en $2^i\le N/p<2^{i+1}$, con masa $O(1/L)$ por grupo y $i\ge1$. El coste omitido en $p>N/2$ es $O(1/L)$. Sumar da (3).

Así una cobertura casi completa requiere fallar la uniformidad condicional en proporción cuantitativa. Esto no impide una ley concentrada en una asignación excepcional. Por ejemplo la entropía condicional puede anularse si todas las elecciones se fijaron de antemano.
