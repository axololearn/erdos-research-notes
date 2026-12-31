# Un límite del mecanismo de perfiles para todo cociente

30 de diciembre UTC. [Antecedentes](frontera.md), [notación del contraejemplo de varias clases](perfiles.md). Se prueban las cotas para una época. La restricción importante es que cada clase testifica en al menos un perfil **muchos** éxitos mediante los primos de su módulo.

## 1. Enunciado

Tomar X, L, P, $P'$, H, R, l, u de [perfiles §§2–3](perfiles.md). Elegir los perfiles al azar como allí. Para $1\le q\le X$ llamar admisible al residuo a módulo q si en algún perfil hay al menos l primos $p\in P$ tales que $p\mid q$ y $a\bmod p$ figura en la lista correspondiente. Todas las asignaciones de perfiles §4 son admisibles.

Con probabilidad tendiente a uno, **toda** selección de a lo sumo $\exp(R/4)$ residuos admisibles por q, incluso elegida después de ver todos los perfiles, excluye peso logarítmico normalizado $o(1)$ hasta X, con activación en q. No se impone ninguna cota al cociente n/q. En cambio (4) de perfiles sólo requiere $\exp(10R)$ para el fenómeno opuesto. El contraste no da una cota inferior sobre sistemas que no exigen ese testigo de éxitos.

## 2. Cocientes iniciales

Escribir $n=a+qt$ con $0\le a<q$, $t\ge1$. Tomar
$$
                         T_*=\exp(e^{R/4}).
$$
Los módulos admisibles tienen al menos l primos distintos en P. Con $s=(1/2)\sqrt{R/L}$,
$$
 \sum_{\substack{q\le X\\|P\cap\{p:p\mid q\}|\ge l}} \frac1q
 \le (1+\log X)\exp\{-sl+(e^s-1)\lambda\}.
$$
Se desarrolla el producto de $1+(e^s-1)1_{p\mid q}$ y se usa la suma armónica de múltiplos. Por (2) de perfiles el exponente es a lo sumo $-(1/8-o(1))R$. Este extremo inferior tosco no bastaría para el factor elegido, así que usamos la misma prueba de Stirling con $k=\lceil m+(4/3)\sqrt{LR}\rceil$. Da exponente $-(8/9+o(1))R$, de modo que $l\ge m+(4/3-o(1))\sqrt{LR}$. Sustituyendo s por $(4/3)\sqrt{R/L}$ se gana por tanto un factor $\exp(-(8/9-o(1))R)$. La suma de los términos $t\le2 T_*$ cuesta a lo sumo $1+\log(2T_*)$ veces el recíproco del módulo por clase. Aun pagando $\exp(R/4)$ clases la proporción tiende a cero.

## 3. Una estimación simultánea para progresiones

Con probabilidad tendiente a uno en los perfiles, para todo q hasta X, todo $0\le a<q$, todo perfil y toda potencia de dos $T_*\le T\le X$, hay a lo sumo
$$
                           T e^{-L-R/2}                         \tag{1}
$$
índices $T\le t<2T$ tales que $a+qt$ tiene a lo sumo $2D$ éxitos en los primos de P que no dividen q, con $D=\lfloor R/(10\log L)\rfloor$. No se pide la admisibilidad para esta cuenta.

Para probarlo fijar los datos salvo las listas y usar $z=1/L$. Descartar los primos con $T^{1/L^2}<p\le T$ y los que dividen q. El primer grupo cuesta $O(\log L)$ de suma de $r_p/p$ por Mertens. Entre los divisores de q los primos hasta $(\log X)^2$ cuestan también $O(\log L)$ y los mayores cuestan $o(1)$ porque q tiene $O(\log X)$ divisores primos distintos. Quedan dos grupos, el pequeño hasta $T^{1/L^2}$ y el grande sobre T. Las sumas de $r_p/p$ respectivas, $m_s,m_g$, satisfacen
$$
                   m_s+m_g\ge L+R-O(\log L).
$$
Escribir $s_t,g_t$ para los números de éxitos en ambos grupos.

Condicionar en todas las listas del grupo pequeño. Uniformemente,
$$
             \sum_{T\le t<2T} z^{s_t}
                    \le 2T\exp(-(1-z)m_s).
$$
En efecto, el paso q es invertible en cada primo y se aplica la cuenta de Bonferroni de perfiles §4 con pesos $1-z$ por cada suceso, equivalentes a retener cada prueba con probabilidad $1-z$. Con $\lceil100L\rceil$ y el orden siguiente, el error de truncar el producto de los promedios es $o(e^{-3L})$ en proporción. El error de contar clases es a lo sumo $(3T^{1/L^2})^{100L+4}=T^{o(1)}$ en cantidad, despreciable por el umbral $T_*$.

Poner $Y_t=z^{s_t+g_t}$. Entonces
$$
 \sum_t\mathbb E Y_t\le 2T\exp(-(1-z)(m_s+m_g))
                 \le T\exp(-L-R+O(\log L)).
$$
Para cualquier subconjunto J del intervalo se tiene
$$
              \mathbb E\prod_{t\in J}Y_t\le\prod_{t\in J}\mathbb E Y_t.
$$
Basta comprobarlo en un primo grande por independencia entre primos. Sus residuos $a+qt$ son distintos por $p>T$. Cada factor de ese primo vale $z+(1-z)1_{\rm fallo}$. Al desarrollar basta que k fallos prefijados tengan probabilidad a lo sumo $(1-r_p/p)^k$, cierto por muestreo sin reposición de los k residuos frente a una lista uniforme de tamaño $r_p$.

Por convexidad $e^y\le1+(e-1)y$ en $[0,1]$. Así $\mathbb E e^{\sum Y_t}\le\exp((e-1)\sum\mathbb E Y_t)$. Si falla (1), entonces
$$
        \sum Y_t> T e^{-L-R/2} z^{2D}
                        \ge T e^{-L-7R/10}.
$$
La probabilidad condicional es a lo sumo $\exp(-T e^{-L-7R/10}/2)$ para L grande. La cota sobrevive sin condicionar y permite la unión sobre $O(X^2H\log X)$ opciones, pues $\log T_*=e^{R/4}$ crece más deprisa que cualquier múltiplo de L. Queda (1).

## 4. Sumar toda la época

Los enteros donde algún perfil excede u pesan en esperanza $o(\log X)$, por (3) de perfiles aplicada a un entero fijo. Por Markov su peso sigue siendo $o(\log X)$ con probabilidad tendiente a uno, uniformemente en la selección de clases. En los demás enteros excluidos bajo una clase admisible, el perfil que dio la admisibilidad tiene a lo sumo $u-l=2D$ éxitos entre los primos de P que no dividen q. En cada tramo de §3 su peso es a lo sumo $e^{-L-R/2}/q$ por clase. Tras las $O(\log X)$ escalas, el presupuesto $\exp(R/4)$ y la suma de los recíprocos de q hasta X, se obtiene $O(e^{-R/4})$ después de normalizar por $\log X$. Sumando §2 se concluye.

Las dos propiedades, el cubrimiento de [perfiles §4](perfiles.md) y este límite al recortar clases, pueden exigirse simultáneamente con probabilidad tendiente a uno por Markov en ambas. Para perfiles elegidos de manera no aleatoria no se ha probado la conclusión uniforme de §3.

## 5. Verificación finita

[profiles.py](../../experiments/25/profiles.py) comprueba con fracciones exactas 8848 productos mixtos para subconjuntos de residuos prefijados con p igual a 3, 5, 7 u 11 y listas de uno o dos residuos. También compara las expansiones con pesos no constantes y prueba 1531 pares de cotas de §3 de [perfiles](perfiles.md) en seis primos. La prueba finita adicional en [Lean](lean.md) no requiere fijar esos parámetros.
