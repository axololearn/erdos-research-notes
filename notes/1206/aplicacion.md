# De la selección por listas al conjunto infinito de cubos

30 de diciembre de 2026. Demostración de [listas, (1)](listas.md), usando [corto](corto.md), las entradas de [poda §1](poda.md) y [proceso](proceso.md). Se gana un factor $(\log x)^{2/3-o(1)}$ sobre el resultado de [Koch, v2](https://doi.org/10.5281/zenodo.25694385) para todos los intervalos $[x,2x)$ de una misma sucesión infinita. Queda abierta la densidad positiva.

## 1. Muestra

Usar las capas y notaciones de listas §1. Cada colisión corresponde a una arista sobre cuatro vértices distintos porque no hay tres cubos positivos distintos en progresión aritmética. Son cercanas las aristas con $h\le .01j$ e $i\ge .989j$. Las demás son lejanas.

Antes de listas, podar los vértices de cada capa l cuyo grado en las cercanas sea mayor que $X_l^{.36}$. El coste es
$$
      \le X_l^{4/(3\cdot .989)-.36+o(1)}=o(X_l)
$$
pues $l\le j\le l/.989$ y el número bruto de colisiones por índice j superior es $O(X_j^{4/3}j^2)$ por Koch. Fijar una selección preliminar de listas sobre lo que queda. Elegir una sucesión positiva $e_l\to0$ que cubra tanto la pérdida de población de listas §1, dando $\ge q_l X_l l^{-e_l}$, como el exponente adicional en (3) de esa nota. Poner
$$
   \theta_l=10\sup_{u\ge2}\left(e_u\min(1,2u/l)\right),\quad
   \delta=1/10000,\quad w=1/9-\delta,\quad
   \pi_l=X_l^{-w}l^{-2/3-\theta_l}/q_l.
$$
Desde una capa suficientemente alta $\pi_l<1$. Muestrear los supervivientes de cada capa l con esa probabilidad, todo independiente. Casi seguramente en toda la cola por Chebyshev la población de cada capa es al menos
$$
                 \tfrac12 X_l^{1-w}l^{-2/3-\theta_l-e_l}.        \tag{1}
$$

## 2. Pérdidas lejanas y ciclos

Borrar el máximo de cada arista lejana muestreada. Por listas (2) tales aristas tienen $h>.01j$. Para $a<X^{.2}$ la pérdida esperada en j es $\le X^{1.2-3.2w+o(1)}$, sumando en a,b como en poda §2. Aquí y después basta $\pi_l\le X_l^{-w+o(1)}$, o uniformemente $\pi_l\le X_l^{-w}X^{o(1)}$ para $l\le j$. Para $a\ge X^{.2}$ tenemos $k-i\le .00005j$ por listas §9. Con $Y=X_k$, el coste en esperanza es por Koch (1)
$$
 \ll X^{-2w+.00005w+o(1)}\sum_{k\le .99j}Y^{4/3-2w}
 \le X^{1.32-3.97995w+o(1)}.
$$
Ambos exponentes son menores que .88.

Para las cercanas borrar un vértice de índice máximo de cada ciclo corto como en poda §4. Si el índice máximo del ciclo es j, todos los índices son $\ge .989^4j>.95j$, pues se atraviesan a lo sumo cuatro aristas. Hay a lo sumo $X^{1+.36(r-1)+o(1)}$ ciclos de longitud r antes de muestrear, por el grado máximo y la cota de dos raíces fijas al cerrar. Para $r=2$ se usan al menos cinco raíces, y para $r=3,4$ basta contar los de $3r$ raíces (los otros contienen uno más corto). Los exponentes de la esperanza están acotados como en poda §4 por $.86+o(1)$. Por Markov y Borel–Cantelli se pierde una fracción tendiente a cero de (1) en todos estos borrados.

## 3. Número de aristas y carga

Para cada terna de índices de aristas cercanas que pasan listas, sea
$$
      U_{ikj}= X^{-2w}Y^{4/3-2w}2^{w(k-i)/2},
      \qquad
      V_{ikj}=U_{ikj}\, j^{-2/3-4\theta_j+e_j}
      \begin{cases}
         1 & h\le L^2,\\
         2^{h/100} & h>L^2 .
      \end{cases}
$$
Aquí $L=\log J$ como en listas. El número esperado de aristas tras muestrear, antes de borrar, es $O(V_{ikj})$. En el primer rango multiplicar (3) de listas por $\pi_k^2\pi_j^2$ con $i=k$. En el segundo usar Koch (1) y multiplicar por $\pi_i\pi_k\pi_j^2$. Los cuatro inversos de q cuestan juntos $\exp(O(L(\log L)^5))=o(2^{h/100})$. En ambos cálculos usar $\theta_l\ge\theta_j$ para $l\le j$ y comparabilidad de los índices.

La varianza es $O(X^{.36}V_{ikj})$ pues sólo las parejas que se tocan contribuyen, cada arista toca $O(X^{.36})$ y basta la probabilidad de la primera. Como $V_{ikj}\ge X^{.87}$ finalmente, por Chebyshev y unión sobre $O(j^2)$ ternas la misma cota $O(V_{ikj})$ para el recuento vale casi seguramente en toda la cola.

A cada vértice de capa l darle peso $p_l=2^{-\delta\lfloor l/2\rfloor}\asymp X_l^{-\delta}$. Para una terna i,k,j, la suma de productos de los cuatro pesos sobre sus aristas queda así acotada por
$$
 \ll X^{-2/9}Y^{10/9} 2^{(k-i)/18+h/100} j^{-2/3-4\theta_j+e_j}
 \le X_i^{8/9}2^{-h/20} j^{-2/3-4\theta_j+e_j}.
$$
En efecto el exponente restante es $-h/9+(k-i)/2+h/100\le-h/20$ por (2) de listas. La envolvente de §1 decrece a cero y cumple $\theta_l\le(j/l)\theta_j$ para $l\le j$, además de $\theta_j\ge10e_j$. En particular $4\theta_j-e_j>\theta_l+e_l$ en nuestras ternas.

Con l y h fijos hay $O(1+h)$ ternas que tocan l, pues $0\le k-i\le h/10$. Sumando geométricamente y dividiendo por $p_l$ se obtiene
$$
      \sum_{v\in I_l}\sum_{e\ni v}\prod_{u\in e-\{v\}}p_u
            \ll X_l^{1-w}l^{-2/3-\theta_l-e_l},
$$
donde los pesos de las raíces se entienden según su capa. Esta cantidad es a lo sumo una constante por la población disponible.

## 4. Selección simultánea

Fijar una realización con todos los controles de cola. Suprimir las capas iniciales necesarias y retirar de cada capa los vértices con suma interior superior a una constante fija suficientemente grande, reteniendo al menos media población. Agrupar las capas $2m,2m+1$ como las dos partes de una capa de índice m en proceso, empezando en un índice par. Tienen cada una más de $2^{.8m}$ vértices por (1) y juntas menos de $2^{2m}$. Las aristas restantes son cercanas, de modo que los índices m extremos en una arista tienen razón menor que dos. El hipergrafo es lineal, sin ciclos de Berge de longitud tres o cuatro, y el peso es exactamente el de proceso.

Por la selección de proceso quedan simultáneamente en cada $I_l$, para l suficientemente grande,
$$
        \gg X_l^{1-w}l^{-2/3-\theta_l-e_l}l^{1/3} X_l^{-\delta}
          = X_l^{8/9}l^{-1/3-o(1)}
$$
raíces sin arista completa. Cada intervalo $[x,2x)$ suficientemente alto contiene una capa completa. Esto prueba el resultado.

## Comprobaciones y dependencias

El [cálculo racional de márgenes](../../experiments/1206/margenes.py) se ejecuta con Python 3 mediante `python3 -O experiments/1206/margenes.py`. Comprueba los vértices del rectángulo de exponentes de corto y las desigualdades estrictas de los índices, ciclos y pérdidas anteriores. En particular la holgura en el decaimiento geométrico es $1/900$. No comprueba las estimaciones asintóticas. En [Lean](lean.md) se han tratado la geometría local de un salto de proceso y la selección de etiquetas a partir de sus presupuestos.

La entrada aritmética para esta versión es la cuenta (1) de Koch y la aplicación de las dos cotas citadas en su §2 a los rectángulos de corto. La cota (2) de Koch sobre las frecuencias sólo interviene en la construcción anterior de poda §3. La poda determinista de la aplicación actual usa únicamente incidencias de parejas de raíces fijas y grados de vértices.
