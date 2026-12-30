# Clases que se apartan de un centro racional

30 de diciembre de 2026 UTC. Modelo auxiliar de [altura](altura.md). Para cada primo r fijar un residuo $h_r$. Sea $M_Y(h)$ el máximo de $\sum_{d\in S}1/d$ para $S\subseteq[1,Y]\cap\mathbb N$ con a lo sumo un d en la clase $h_r$ por r. Se toma $d\ge1$. El modelo del problema 1210 corresponde a $Y=n-1$ y $h_r=n\bmod r$.

## 1. Enunciado para una lista infinita fija

Sean $q>0$, $a\in\mathbb Z$ enteros fijos coprimos y
$$
 E=\{r\text{ primo}:r\nmid q,\ qh_r+a\not\equiv0\bmod r\}.
$$
Si $\sum_{r\in E}1/r<\infty$, existe una constante explícita $C\le1$ tal que
$$
             M_Y(h)=(C+o(1))\log\log Y .
$$
Sólo se logra $C=1$ cuando E es vacío. Para E finito el error aditivo es $O_{q,a,E}(1)$. En particular en todos estos casos se obtiene la cota superior con coeficiente uno y error acotado dependiente de los datos. La constante puede ser nula. La estimación no es uniforme al variar a, en particular no sirve tomando $a=-n$.

## 2. Fórmula de C

Sea Q el producto de q por su radical. Elegir independientemente un elemento $c_0$ uniforme en las unidades módulo Q y un $c_r$ uniforme entre las unidades módulo r para cada $r\in E$. El grupo módulo uno se interpreta como trivial. Llamar admisible a un m positivo con todos sus factores primos en E, incluido $m=1$, que cumpla
$$
 mc_0\equiv a\bmod q,\qquad (mc_0-a)/q\not\equiv h_s\bmod s\quad(s\mid q\text{ primo}),\qquad
 mc_r\not\equiv qh_r+a\bmod r\quad(r\in E).
$$
Definir $G=\max q/m$ sobre los admisibles con máximo vacío cero. Entonces $C=\mathbb E G$.

En efecto, para cada m soportado en E la probabilidad de admisión es
$$
             q^{-1}\prod_{r\in E,\ r\nmid m}(1-1/(r-1)).
$$
La condición en $c_0$ deja $\varphi(\operatorname{rad} q)$ de las $\varphi(Q)$ unidades, pues $mc_0=a+qd$ con d libre módulo el radical salvo un residuo por primo. Para $r\mid m$ el lado prohibido es no nulo. La esperanza de la **suma** de todos los pesos es exactamente uno, ya que cada factor local vale
$$
             1-1/(r-1)+\sum_{j\ge1}r^{-j}=1.
$$
Para justificar el producto tomar primero un conjunto finito de primos de E tanto para los factores de m como para las pruebas de admisión y pasar al límite, dominando por $q\sum_m1/m<\infty$ sobre los m soportados en E.

Si E es vacío sólo queda un m. Si no lo es, elegir $r_0\in E$ y comparar $m_1=\prod_{r\in E,\ r\le3} r$ con $m_2=m_1r_0^{\varphi(Q)}$. Dan la misma condición módulo Q. Las restricciones en 2 y 3 si pertenecen a E son automáticas para ambos. Para los demás primos de E se excluyen a lo sumo dos de las $r-1$ unidades. El producto de las probabilidades es positivo por la sumabilidad. Por tanto con probabilidad positiva se pierden pesos al tomar el máximo, de donde $C<1$.

## 3. Cota superior

Ignorar un tramo inicial de coste acotado para que $qd+a>0$ y $qd+a\asymp_q d$. Factorizar $qd+a=mk$ donde m está soportado en E y k no tiene factor en E. Cada primo divisor de k es ajeno a q y aparece para un único d seleccionado a lo sumo. Los términos con k compuesto cuestan $O_q(\sum_p p^{-2})$ usando su menor factor p. Los que tienen $k=1$ cuestan $O_q(\sum_m1/m)$. Quedan $k=p$ primo, cada p a lo sumo una vez. Se puede cambiar $1/d$ por $q/(mp)$ con error $O_{q,a}(p^{-2})$.

Fijar $R\ge K\ge1$. Con $m>K$ el coste es a lo sumo $(q/K)\sum_{p\le qY+|a|}1/p$. En los demás, descartar a coste acotado para q y R los d que caigan en alguna clase prohibida para un divisor primo de q o para $r\in E$ hasta R. Sea $G_{K,R}$ el máximo anterior para $m\le K$ y pruebas de E sólo hasta R. Las coordenadas dadas por los residuos de p son unidades. Mertens en las progresiones de módulo fijo $Q\prod_{r\le R,\ r\in E}r$ da
$$
 \limsup M_Y(h)/\log\log Y\le\mathbb E G_{K,R}+q/K.
$$
Primero enviar R a infinito y luego K a infinito por convergencia acotada.

## 4. Cota inferior

Para $p\le qY/(2K)$ primo ajeno a E y q, salvo los p iniciales para los que $p\le 2|a|+2q$, tomar el m de $G_{K,R}$ dado por sus residuos si el máximo es positivo. Poner $d=(mp-a)/q$, entero en el intervalo para Y grande. Los d son distintos por factorización y cada primo fuera de E y q causa como mucho un choque con la clase, pues debe ser el propio p. Los primos en E omitidos del promedio de Mertens cuestan $O_{q,E}(1)$. Se obtiene así la masa $\mathbb E G_{K,R}\log\log Y+O_{q,a,K,R,E}(1)$ antes de tratar la cola.

Para cada $r\in E$ mayor que R, borrar todo d en la clase $h_r$ con $d\ge r$. Queda a lo sumo uno por esa clase. Cuando R es grande según los datos fijos, para cada $m\le K$ tal borrado exige $p\ge r/(2K)$ y p en una sola clase invertible módulo r. Hasta $2r$ cuesta $O_K(1/r)$ en suma de $1/p$. Para $p\ge 2r$ la [desigualdad de Brun y Titchmarsh](https://arxiv.org/abs/2404.01003) en tramos $[2^jr,2^{j+1}r]$ acota la suma por $O(1/(rj))$ en cada tramo. Como $1/d\ll q/p$, la pérdida en el coeficiente es a lo sumo
$$
               O_{q,a,K}\left(\sum_{r>R,\ r\in E}1/r\right).
$$
Se concluye en el mismo orden de límites. Si E es finito se puede tomar R cubriéndolo y K cubriendo todos los m mínimos de las finitas clases con máximo positivo. También en la cota superior se puede usar G directamente, pues todas las pruebas se imponen con pérdida acotada y cada p sólo permite usar un m. Así se obtiene el error acotado.

## 5. Cuando diverge la suma

Si $\sum_{r\in E}1/r$ diverge, la prueba superior para $k=p$ sigue funcionando y para cada m fijo el producto de probabilidades tiende a cero. Por tanto toda contribución salvo $k=1$ es $o(\log\log Y)$. Si además
$$
        \prod_{r\le qY+|a|,\ r\in E}(1-1/r)^{-1}=o(\log\log Y),
$$
también lo es la parte $k=1$ y por tanto el máximo entero. Cuando E contiene casi todos los primos, el sumando $k=1$ puede retener casi toda la dificultad original.
