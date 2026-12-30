# Coincidencias forzadas más allá de la raíz

30 de diciembre UTC. Usamos la idea del corte por multiplicidad de [David](frontera.md) para una franja de módulos de anchura polinómica. Cada par de clases de estos primos grandes puede no coincidir nunca. Si existiera una cubierta de coste cercano a uno, harían falta al menos tantas coincidencias como en la media independiente, ya dentro de una cola intermedia de las multiplicidades.

## 1. Enunciado

En una secuencia con coste $K\to1$ y $o(N)$ posiciones sin cubrir, sea $3/(2e)<t<1-1/e$, por ejemplo $t=3/5$. Tomar R cualquier conjunto de los primos utilizados en $(\sqrt N,N^t]$. Sea $h=|R|$, $m_R=\sum_{p\in R}1/p$ y U la multiplicidad de estas clases en una posición uniforme. Para $L\ge1$ con $LE=o(1)$, usando E de [perfil](perfil.md) §1, vale
$$
   \mathbb E\left[U(U-1)\mathbf1_{L<U\le2\sqrt h}\right]
                     \ge m_R^2-o(1).                                \tag{1}
$$
Se puede tomar $L\to\infty$. Si R incluye toda la franja, $m_R\ge1-\log(3/(2t))-o(1)>0$ por Mertens y la masa despreciable hasta la raíz cúbica ya comprobada en perfil §3. El conjunto de posiciones con $U\ge2$ aporta $o(1)$ al primer momento.

## 2. Demostración

Fijar $1/e<a<1-t$. Sea W la multiplicidad de los primos elegidos hasta $N^a$ y m su coste. Por Mertens $m\ge1+\log a-o(1)$ y por recuento de pares
$$
 \mathbb E WU= m m_R + o(1),\qquad
 \mathbb E W(W-1)\le m^2+o(1)
$$
con errores respectivos $O(N^{a+t-1})$ y $O(N^{2a-1})$. En $U\le L$ el primer producto tiene contribución a lo sumo $2LE$, pues si ambos factores son positivos se tiene $W+U\le 2(M-1)$ para M la multiplicidad global.

Salvo el caso trivial $h=0$, en las b posiciones con $U>2\sqrt h$ contar I incidencias con R. Dos posiciones distintas tienen diferencia divisible por a lo sumo un primo de R. Contando pares de posiciones con una misma clase y por Cauchy,
$$
                   I^2/h\le I+b(b-1)\le I+I^2/(4h).
$$
Así $I\le 4h/3$. Como $W\le N^a$ la contribución a la media mixta desde este extremo también es $o(1)$.

En las posiciones restantes con $W>0$ el segundo momento de W, restringido a ellas, es a lo sumo $m^2+o(1)$, pues el coste de la diagonal es $O(E)$. Lo mismo vale para el coste de la diagonal de U. Aplicar Cauchy a la media mixta restante y dividir por $m^2$ da (1). La cota es para toda la unión polinómica elegida y no implica una cota puntual sobre cada intervalo diádico de primos.
