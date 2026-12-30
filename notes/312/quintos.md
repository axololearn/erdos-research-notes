# Déficit de orden exponencial en la raíz por el logaritmo a cinco cuartos

30 diciembre UTC. [Fuentes](frontera.md). Para toda lista finita de enteros positivos con repeticiones de masa $K=\sum 1/a$ grande, el déficit óptimo por debajo de uno satisface
$$
                   \Delta\le \exp(-c\sqrt K\,(\log K)^{5/4})         \tag{1}
$$
con c absoluto positivo. Esto usa los lemas de compresión y recuento de [Davis](https://itsdavis.com/solved-conjectures/results/erdos-312-unit-fractions/prime-spectrum/), las entradas geométricas externas indicadas en [proyecciones](proyecciones.md) y [tensores](tensores.md), y el [lema de rango](potencias.md). En particular se toma como entrada el preprint de Chen y Yuan sobre la conjetura de Bost. La tasa previa de Davis tiene exponente logarítmico uno. Sigue abierto el exponente lineal pedido en el problema.

## 1. Contar por umbral de multiplicidad

El caso $\Delta=0$ está resuelto. Supongamos $\Delta>0$ y pongamos $x=\log(1/\Delta)$, $L=\log x$, $D=x/L$. Podemos tomar x arbitrariamente grande cuando K lo es por la cota anterior de Davis. Tras quitar una subsuma óptima y comprimir como en [la reducción de Davis](https://itsdavis.com/solved-conjectures/results/erdos-312-unit-fractions/frequency-count/), todos los nuevos denominadores primos p tienen $m_p<p$ copias. Salvo $O(x)$, la masa se concentra en los primos con $m_p/p>\log p/x$, en total $O(D^2)$ primos por [Davis §4](https://itsdavis.com/solved-conjectures/results/erdos-312-unit-fractions/prime-spectrum/). No hay subsuma de déficit menor que $e^{-x}$ entre ellos porque se levantaría a la lista original.

Para $L^{-1/2}\le\lambda\le1$ afirmamos
$$
                 \#\{p:m_p/p\ge\lambda\}\ll D^2/(\lambda^2L).       \tag{2}
$$
No se exige aquí que los primos contados sean pesados. Si hubiera al menos $2T$ con
$$
                     T=\left\lceil C_0D^2/(\lambda^2 L)\right\rceil,
$$
tomar T de los mayores. Todos ellos son al menos $P=c_0T\log T$ por la cota de los primos, con $c_0$ absoluto positivo. La constante absoluta $C_0$ se elige suficientemente grande al final, antes de hacer crecer x.

## 2. Repetir la selección geométrica con este P

Tomamos los mismos B y $U_d$ con los T primos elegidos. Se satisfacen las hipótesis de [proyecciones](proyecciones.md) pues $x\le T\le x^2$ para x suficientemente grande en función de $C_0$, y $m_p\ge\max(x,p\log x/x)$. Para $j\ge4D$ la suma de los máximos de $U_d$ en (3) de proyecciones es $o(1)$. En efecto (5) de proyecciones la acota por
$$
                      O((x\cdot x^{1/4}+T)/P)=o(1)
$$
tomando aparte $j>x$. Los primeros $\lfloor D/L^2\rfloor$ índices aportan también $o(1)$. El primer ancho es $\gg D/L$ por la cuenta de divisores de proyecciones §4. En efecto para ancho menor que $D=o(x)$ da $\gg T/D\gg D/L$ directamente. Así para todo índice (4) da $U_d\ll L/D$.

En particular, existe una dimensión $D/L^2\le d\le4D$ con $U_d\gg 1/D$, con constante independiente de $C_0$. Por [tensores §3](tensores.md), trasladando entre coordenadas una masa $\lambda$ en lugar de $L^{-1/8}$, se obtiene una red $\Gamma$ de dimensión $n\le d+1$, con covolumen al menos $2^d$, todas sus subredes con covolumen al menos uno, y vectores
$$
       w_p\equiv h\bmod p\Gamma,\qquad \|w_p\|\le R=C_3 D/\lambda,
                       \qquad\|h\|\le e^{2x}.
$$
Se conserva la primera coordenada uno y la generación lineal por los $w_p$ junto con h. La constante $C_3$ es absoluta e independiente de $C_0$. Elegir éste de modo que $P\ge 2R^2$.

## 3. Contradicción y suma

[Tensores §4](tensores.md) implica que las filas solas generan, $n\gg d/L\gg D/L^3$, y en cada subespacio de dimensión a lo sumo $n/3$ hay $O(D)$ etiquetas. Para el último paso basta $P^{2/3}>R$. Por §5 de la misma nota el rango b de los $w_p\otimes w_p$ satisface, si $a=b-1\ge1$,
$$
                      2^a\le(P/R^2)^a\le 1+a e^{4x}
$$
y por tanto $b=O(x)$. Aquí interviene la entrada de Chen y Yuan. Todas las cotas están ahora dentro del [lema de rango](potencias.md) con $N=T$ y por ejemplo $A=20$, ya que $\log n\sim L$ y $R\le n^3$. Para el volumen de filas independientes se toma la subred que generan. Se obtiene la contradicción que prueba (2).

Integrando el recuento de etiquetas pesadas, hasta $L^{-1/2}$ por el recuento global de Davis y después por (2), se obtiene
$$
 K\ll x+D^2 L^{-1/2}
      +\int_{L^{-1/2}}^1 D^2/(\lambda^2 L)\,d\lambda
   \ll x^2/L^{5/2}.
$$
De aquí $\log K\ll L$ y (1).

## 4. Promedio sobre parejas

Una mejora observada también por Grafos. Uniformemente para $L^{-1}\le\lambda\le1$ se tiene
$$
                   \#\{p:m_p/p\ge\lambda\}\ll D^2/(\lambda L).    \tag{3}
$$
Repetir §§1–2 con $T=\lceil C_0D^2/(\lambda L)\rceil$. Las mismas cotas hasta $U_d\gg 1/D$ siguen valiendo, en particular porque $T\gg D^2/L$ y $\lambda\ge1/L$. En la notación de [tensores §3](tensores.md), conservar los vectores $v_p$ antes de fijar el ancla $p_0$. Inicialmente $\|v_p-v_q\|\ll D/\lambda$.

Poner $s=\lfloor1/\lambda\rfloor$. Dados s pares disjuntos de etiquetas $p_i,q_i$ y signos $\epsilon_i$, se cumple
$$
       \Big\|\sum_{i=1}^s\epsilon_i\lambda(v_{p_i}-v_{q_i})\Big\|\le C_2D.
$$
En efecto tomar dos repartos de masa uno que asignan $\lambda$ a uno de los dos índices de cada pareja según el signo y al otro en el segundo reparto. El resto idéntico se coloca en otra etiqueta, pues es menor que $\lambda$. Ambos pertenecen al cuerpo de partida en coordenadas $t_p/p$. Promediando los cuadrados sobre los signos se obtiene
$$
            \lambda^2\sum_{i=1}^s\|v_{p_i}-v_{q_i}\|^2\le C_2^2D^2.
$$
Por tanto no hay s parejas disjuntas a distancias mayores que $2 C_2D/\sqrt\lambda$. Quitar los extremos de una colección maximal de tales parejas, en total $O(L)$, deja diámetro a lo sumo esa cota.

Fijar $p_0$ entre las etiquetas que quedan y formar los $w_p$ y h para **todas** las etiquetas originales. Con $R_0=C_3D/\lambda$ se puede aplicar tensores §4 a todas ellas sin necesidad de $P\ge2R_0^2$, puesto que sólo requiere $P^{2/3}>R_0$, que sigue de $P\gg D^2$ y $R_0=O(DL)$. Así en el ambiente n original se conservan el control de subespacios y $D/L^3\ll n\ll D$. Para las etiquetas restantes tenemos $\|w_p\|\le R_1=C_4D/\sqrt\lambda$. Elegir $C_0$ de forma que $P\ge2R_1^2$. La estimación del segundo tensor de §3 se aplica ahora sólo a estas etiquetas con ese radio, independientemente de que generen o no todo el espacio. Son $N=T-O(L)$ etiquetas y aún satisfacen las hipótesis del lema de rango con el mismo n y $A=20$. Esta contradicción da (3).

Por integración como antes, esta vez cortando en $1/L$,
$$
     K\ll x+D^2(1+\log L)/L,\qquad
     \Delta\le\exp\left(-c'\sqrt K\,
             \frac{(\log K)^{3/2}}{\sqrt{\log\log K}}\right).     \tag{4}
$$
Para la inversión basta usar $\log K\ll L$ y monotonía eventual de $v^3/\log v$. No se cubre el exponente lineal.

## 5. Un techo de multiplicidad con pocas excepciones

Hay una constante absoluta $C_5$ tal que, entre los primos con $m_p/p\ge D^{-1/2}$, sólo $O(D^{1.99}\log D)$ satisfacen $m_p\ge C_5D^2$. En efecto fijar $D^{-1/2}\le\lambda\le1$ y considerar los que tienen $\lambda\le m_p/p\le 2\lambda$ y esa cantidad de copias. Si hubiera $T=\lceil D^{1.99}\rceil$ tomar T de ellos. Se prueba una contradicción como en §§2–4, con los ajustes siguientes.

* El nuevo mínimo es $P=C_5D^2/(2\lambda)$ por la hipótesis sobre $m_p$, independientemente de la cantidad de primos en esta escala. Los primeros $\lfloor D^{0.99}/L\rfloor$ índices de (3) de proyecciones aportan $O(1/L)$ por la cota $\gg T/D$ del primer ancho, y lo aportado por los de índice al menos $4D$ es $o(1)$ como antes. Hay pues una dimensión $D^{0.99}/L\le d\le4D$ con $U_d\gg1/D$.
* El recorte por parejas quita $O(D^{1/2})$ sitios. Se conserva $P^{2/3}>R_0$ por $R_0\ll D/\lambda$ y $D\lambda\to\infty$. Con $C_5$ suficientemente grande resulta $P\ge2R_1^2$. Así $D^{0.99}/L^2\ll n\ll D$, $R_1\ll D^{1.25}$ y el rango en grado dos es $O(DL)$.
* El total restante $N\sim D^{1.99}$ está entre $n^{1.98}$ y $n^{2.02}$ pues $0.99\cdot2.02=1.9998>1.99$. El rango y el coste de las etiquetas en subespacios de dimensión hasta $n/3$ están por debajo de $n^{1.02}$ porque $0.99\cdot1.02>1$. El volumen y la coordenada uno no cambian. Es imposible por [potencias §6](potencias.md).

Basta sumar sobre $O(\log D)$ intervalos de razones, tomando el primero desde $D^{-1/2}$ y duplicando cada extremo inferior hasta pasar uno.

## 6. Qué impide sumar el segundo momento sobre todas las escalas

La barrera está en familias con $L^{-1}\le\lambda_p=m_p/p\le 1$ y $p$ comparable a $D^2/\lambda_p$. La cuenta por primos por sí sola admitiría un número del orden de $D^2/(\lambda L)$ etiquetas en cada escala de razón dos de masa $\lambda$. En una sola proyección se podría esperar controlar $\sum_p\lambda_p^2\|v_p-v_0\|^2$ usando perturbaciones de todas las escalas a la vez. Mostramos que el diámetro de la región y su dimensión no bastan para esto.

Consideremos como modelo $D=q^2$ con q primo grande, $L=\log D$ en este ejemplo, equivalente al tamaño anterior. Para cada $\lambda=2^{-j}$ entre $1/L$ y $1$ crear $\lfloor D^2/(\lambda L)\rfloor$ etiquetas de capacidad $\lambda$. Hay $O(D^2)$ etiquetas, menos de $q^5$. Usar [el sistema de DeVore](https://doi.org/10.1016/j.jco.2007.04.002). Asignar a cada etiqueta i un polinomio distinto de grado a lo sumo cuatro sobre el cuerpo de q elementos, tomar la indicatriz de su gráfica en el plano finito y dividir por $\sqrt q$, obteniendo $u_i\in\mathbb R^D$. Son unitarios con $0\le\langle u_i,u_j\rangle\le4/q$ si $i\ne j$. Poner $v_i=D u_i/\sqrt{\lambda_i}$.

Para cualquier elección simultánea $0\le b_i\le\lambda_i$ con $\sum b_i\le1$,
$$
 \Big\|\sum_i b_i v_i\Big\|^2
 \le D^2\left(\sum_i b_i^2/\lambda_i+
        \frac4q\left(\sum_i b_i/\sqrt{\lambda_i}\right)^2\right)
 \le D^2(1+4L/q).
$$
El diámetro de toda la región es $O(D)$ y lo sigue siendo para cualquier promedio de elecciones adaptadas. Pero para cualquier ancla a,
$$
        \sum_i\lambda_i^2\|v_i-a\|^2\gg
                D^2\sum_i\lambda_i\gg D^4\log L/L .
$$
En efecto, en cada escala las distancias cuadradas entre etiquetas distintas son al menos $D^2/\lambda$ y la suma de distancias cuadradas al centroide es la suma de distancias cuadradas sobre parejas no ordenadas dividida por la cantidad de puntos. Así se reproduce simultáneamente el coste de (4).

No se propone una familia compatible con las congruencias, ni se garantiza la cota de volumen de la proyección. El ejemplo descarta que baste sumar el diámetro mediante signos aleatorios y la restricción de masa total, incluso en dimensión D. Queda como problema específico usar el volumen o la congruencia para excluir este régimen de escalas simultáneas.

## Balance del 30 de diciembre a las 16:27 UTC

El resultado de mayor alcance es (4), con las entradas externas de §1. La tasa de (1) se conserva como escalón intermedio. [Primera lectura](../review-312-rango.md) comprobó §§1–5 y el lema de potencias, [segunda lectura](../review-312-local.md) comprobó el lema, §§1–4, el límite de §6 y la formalización parcial. [Tercera lectura](../review-312-potencias.md) del argumento de rango. La [nota de Lean](lean.md) distingue los seis lemas compilados de P312Powers de la prueba en papel. No se ha formalizado (4).

El [ensayo finito](../../experiments/312/parejas.py) verificó 144 promedios de signos y fórmulas de centroide con enteros y fracciones, y comprobó intersección máxima cuatro en muestras de 150 polinomios para cada primo 5, 7, 11, 41, 97. Tras interrumpir un primer muestreo que formaba la lista completa, se seleccionan directamente 150 índices sin materializarla. No se infiere de estos ejemplos la validez de las cotas generales.

El problema original sigue abierto en estas notas. Para volver conviene explotar simultáneamente volumen y congruencias, intentando rebajar el umbral de multiplicidad de §5, no sólo sumar las varianzas de las escalas.
