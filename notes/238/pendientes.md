# Las pendientes de una matriz de Maier

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Sea $M_H(x)$ la longitud máxima de una cadena de primos consecutivos bajo x, con todas sus diferencias adyacentes mayores que H.

**Proposición condicional.** Si existen ceros de Siegel, en el sentido de [positiva §1](positiva.md), entonces para todo H fijo
$$
                 \limsup_{x\to\infty} M_H(x)/\log x=\infty.
$$
Se trata de una subsucesión bajo una hipótesis adicional. Se necesitan dos pasos más para el 238, tanto la uniformidad en x como prescindir de los ceros excepcionales. No se deduce ninguna de las dos. Suponemos H entero positivo.

## 1. De las columnas a las filas

Por [Ford, Maynard y Tao, lema 3.1](https://arxiv.org/pdf/1511.04468#page=6), para y grande hay un $b_0$ igual a uno o a un primo entre $\gg\log y$ e y, tal que para $W=(\prod_{p\le y}p)/b_0$ (el divisor $b_0$ se toma una sola vez) y $Z=\lceil W^{C}\rceil$ con C absoluto suficientemente grande, cada columna
$$
                    Wz+a,\quad 1\le z\le Z
$$
de residuo reducido $1\le a\le W$ contiene primos con frecuencia $\gg\log y/y$ y dos columnas reducidas distintas contienen parejas simultáneas con frecuencia $\ll (\log y/y)^2$. Se usó $\log Z\asymp y$.

Fijar K grande y $s>0$ pequeño. Para un intervalo de $m=\lceil Ky^2/s\rceil$ posiciones i, elegir una clase prohibida por primo divisor de W y conservar las posiciones que esquiven todas. Llamar S al número conservado y T al número de parejas conservadas a distancia entre 1 y H. Bastará una ley de elecciones con
$$
   \mathbb E S\gg m s/\log y,\qquad
   \mathbb E T\ll_H m s^2/\log^2 y .                         \tag{1}
$$
Constantes uniformes en K y s, que se fijan antes de enviar y al infinito.

Por el teorema chino cada elección da $0\le u<W$ tal que $u+i$ es coprimo con W exactamente en las posiciones conservadas. En las filas $Wz+u+i$, las demás posiciones son compuestas por superar y. Como $m<W$, ajustar la columna reducida mediante un cambio $z\mapsto z+1$ si hiciera falta. Para la cota conjunta al cruzar el final de un período explicamos el detalle adicional. El argumento de criba vale también para dos desplazamientos $a=u+i,b=u+j$ en $[1,2W]$ con $0<b-a\le H$. En la variable z, por cada primo $p>y$ hasta $Z^{1/J}$ con J grande hay dos residuos distintos prohibidos. Los primos de ambas columnas superan ese umbral salvo a lo sumo $O(Z^{1/J})$ filas iniciales. Con nivel $\sqrt Z$, los restos en total son $O(\sqrt Z\log Z)$ por $\sum_{d\le\sqrt Z}2^{\omega(d)}$. El lema fundamental de dimensión dos y Mertens dan la cota requerida.

Promediando también z, el número medio de primos en la fila es $\gg Ky$ y el medio de parejas cortas $\ll_H Ks$. Tras cortar la cadena en cada hueco prohibido, el número de trozos es a lo sumo uno más el número de esas parejas. Por suma sobre las elecciones y filas, alguna cadena tiene longitud $\gg_H Ky/(1+Ks)$ bajo $x=W(Z+2)$, donde $\log x\asymp y$. Tomando $s=1/K$ con K arbitrariamente grande resulta la proposición.

## 2. Aleatorización

Tomar la sucesión de [positiva](positiva.md) con $e=s^2$, $D=\lfloor y^e\rfloor$, $N=mD$. Elegir d uniforme en $[1,D]$, j uniforme en $[N,2N)$ independientemente y considerar
$$
                   A_i=q(j+di)+1,\quad 1\le i\le m .
$$
Si $p\mid W$ y $p\nmid qd$, prohibir la posición con $p\mid A_i$. Para $p\mid W$ que divide $qd$, elegir una clase uniforme independiente, sin condicionar en que divida a $A_i$. Así, para i fijo, si $A_i$ es primo supera y y las últimas condiciones lo conservan con probabilidad al menos $\phi(qd)/(qd)$. Por (1) de positiva la probabilidad de ese primo al variar j es $\gg R_q\delta$, con $R_q=q/\phi(q)$. Como $\phi(qd)/(qd)\ge\phi(d)/(R_qd)$ y
$$
 \mathbb E_d\phi(d)/d\ge1-\sum_{p\le D}1/p^2\gg1,
$$
se obtiene la cota de S al usar $\delta=s/\log y$.

Para una pareja a distancia $h\le H$ las condiciones aleatorias de los primos de $qd$ dan un factor a lo sumo
$$
                     \ll_H (\phi(qd)/(qd))^2 ,                \tag{2}
$$
pues los factores son $1-2/p$ si $p\nmid h$, $1-1/p$ si $p\mid h$. El posible $b_0$ omitido sólo cuesta un factor acotado y $qd<y$ para y grande. Cuando ambos $A_i,A_{i+h}$ son primos, antes de (2) la probabilidad es $\ll_H R_q^2\delta^2$. Basta cambiar $u=j+di$ en la suma, ampliando al intervalo $[N,3N]$ **para cada d** y aplicar (2) de positiva. Por tanto la contribución por pareja es $\ll_H\delta^2$ tras imponer las clases.

## 3. Eliminar filas inútiles antes de contar compuestos

Se retienen **únicamente** las elecciones con $(qj+1,d)=1$. Sin ese corte, un primo de d podría dividir todos los $A_i$ sin estar entre las condiciones deterministas. Para la cota inferior no se pierde nada del recuento de primos auxiliares, pues $A_i$ primo implica el corte. La probabilidad de retención está separada de cero. Para cada primo $p\nmid q$ hasta D la probabilidad de que divida d y $qj+1$ es a lo sumo $(1/p)(1/p+1/N)$, y se suma como antes. Condicionar al corte sólo cuesta una constante absoluta en las cotas superiores una vez acotadas las probabilidades conjuntas con la retención. La ley en (1) es la así condicionada.

Supongamos ahora que se conserva la pareja y $A_i$ es compuesto. En las elecciones retenidas ningún primo de $qd$ divide $A_i$. Por las condiciones deterministas existe un primo l que divide $A_i$ con
$$
             l=b_0>1\quad\text{o bien}\quad
             y<l\le\sqrt{4qN}.
$$
En ambos casos $l\nmid qd$. Para d y l fijos, los j con esa divisibilidad están en una progresión de paso l con $\asymp N/l$ miembros. De ellos queda como máximo una proporción
$$
                  \ll_H \frac{(qd/\phi(qd))^2}{\log^2 y}.     \tag{3}
$$
En efecto, poner $j=j_0+lv$. Para todo primo $p\le y^\alpha$ ajeno a $2qdhlb_0$, con $\alpha>0$ constante absoluta suficientemente pequeña, las dos formas en v excluyen dos clases distintas, ya que su diferencia es $qdh$. Aplicar el lema fundamental con nivel $y^{1/3}$, pues $N/l\ge y^{1-o(1)}$. Los restos suman $O(y^{1/3}\log y)$ antes de normalizar. El producto se acota por Mertens, recuperando como máximo $(1-1/p)^{-2}$ por cada primo omitido respecto al producto de los cuadrados.

Al multiplicar (3) por (2) se cancelan los factores de $qd$. El coste resultante en probabilidad conjunta es
$$
 \ll_H \frac1{\log^2 y}
 \left(O(1/\log y)+\sum_{y<l\le\sqrt{4qN},\ l\ \mathrm{primo}}\frac1l\right)
 \ll_H \frac{e+o(1)}{\log^2 y}
$$
por Mertens y $\log(4qN)/\log y=2+e+o(1)$. Como $e=s^2$ es fijo antes del límite, el coste es $O_H(\delta^2)$. El caso de $A_{i+h}$ compuesto se trata de la misma manera con su divisibilidad en lugar de la primera. Sumando sobre i y h y condicionando resulta (1).
