# Diecinueve cortes óptimos no pueden tener correlaciones pequeñas

30 de diciembre de 2026 UTC. [Comparación](frontera-sdp.md). En una plantilla finita simple de masas no negativas de suma uno, usar la densidad ordenada $p=\int A$ y el coste no ordenado $\beta$ de [parejas](parejas.md). Un corte f toma valores $\pm1$, con correlación $\langle f,g\rangle=\sum_i w_i f_i g_i$ sin centrar. Se identifica un corte con su negativo al tomar valores absolutos.

**Teorema.** Para toda familia de 19 cortes óptimos, en cualquier grafo,
$$
 p\le \frac9{176}+\frac{54}{11}\beta
              +\frac{171}{176}\cdot\frac{1}{171}
              \sum_{i<j}\langle f_i,f_j\rangle^2.               \tag{1}
$$
Si el grafo es un contraejemplo al 23, entre cualesquiera 19 cortes óptimos hay dos con correlación absoluta **mayor que $1/30$**. En consecuencia bastan a lo sumo 18 cortes óptimos de referencia para que cada óptimo esté correlacionado por encima de $1/30$ en valor absoluto con al menos uno de ellos. No se afirma que haya a lo sumo 18 óptimos ni que la matriz de sus cargas tenga rango a lo sumo 18.

## 1. Productos de signos

Para k cortes óptimos y vértices x,y sea t el número de esos cortes que los separan. Definir
$$
 P_j(t)=\binom{k}{j}^{-1}\sum_{i=0}^j(-1)^i\binom ti\binom{k-t}{j-i}.
$$
Es la media del producto $f_S(x)f_S(y)$ donde $f_S=\prod_{i\in S}f_i$ y S tiene j índices. Por tanto $\int P_j\ge0$ sobre dos vértices independientes, por ser media de cuadrados. Además
$$
 \int P_2=R:=\binom k2^{-1}\sum_{i<j}\langle f_i,f_j\rangle^2,
 \qquad \int A(1+P_1)=4\beta,\qquad \int A(P_1-P_j)\le0.
$$
La segunda igualdad es la definición del coste y la última desigualdad usa que cada producto de signos vuelve a ser un corte. No se requiere que el corte producto sea óptimo.

Para $k=19$ poner
$$
 H=63+1197P_2-285P_1-969P_3-6P_{19}.
$$
Para $0\le t\le19$ se cumplen las dos desigualdades enteras
$$
 H\ge0,\qquad H+1512(1+P_1)+8(P_1-P_{19})\ge1232 .
$$
Se verifican sustituyendo $P_1=(19-2t)/19$, $P_2=((19-2t)^2-19)/342$, $P_3=((19-2t)^3-55(19-2t))/5814$ y $P_{19}=(-1)^t$, o directamente con [krawtchouk.py](../../experiments/23/krawtchouk.py). Usar la primera en las no aristas, incluida la diagonal, y la segunda en las aristas. Integrar da $1232p\le63+1197R+6048\beta$ y se obtiene (1).

## 2. Aplicación a la franja pendiente

Si $\beta>1/25$, poner $\lambda=1/(25\beta)<1$. Se tiene $\lambda p\ge.2486$ por la parte de poca densidad del [teorema 2 de Balogh, Clemen y Lidický](https://arxiv.org/pdf/2103.14179), en los términos de [frontera](frontera.md). En efecto para $\lambda<t\le1$ multiplicar las masas por $\sqrt t$ y añadir un aislado con la masa sobrante. Sigue siendo un contraejemplo por tener coste $t\beta>1/25$, así que $tp>.2486$. Pasar al límite.

Multiplicar (1) por $\lambda$ y usar $\lambda<1$. Queda
$$
 .2486<\frac{99}{400}+\frac{171}{176}R .
$$
Con todas las correlaciones absolutas a lo sumo $1/30$, el lado derecho ni siquiera llega a $.2486$. Tomar una familia maximal por inclusión de óptimos con esa propiedad. Tiene a lo sumo dieciocho miembros y cada óptimo restante viola el límite respecto de alguno de ellos.

## 3. Otros tamaños y controles

El mismo programa da cotas para cualquier ley uniforme sobre k cortes óptimos, con $6\le k\le20$. Cada registro tiene datos $(k,L,a,b,r,d,j,u)$ y comprueba en todos los puntos enteros entre cero y k las dos desigualdades
$$
 H=a+rP_2-\sum_i u_iP_i\ge0,\qquad H+b(1+P_1)+d(P_1-P_j)\ge L.
$$
Los multiplicadores son no negativos, luego $Lp\le a+rR+4b\beta$. Se imprime el límite $(a+4b/25)/L$ para $\lambda p$ en un contraejemplo si las correlaciones se anulan. Por ejemplo para seis se obtiene $207/650$, para ocho $3009/10400$ y para doce $27/100$. No se necesita la estimación superior de densidad de la literatura para (1) ni para estas variantes. Se usa la inferior sólo al deducir la obstrucción universal a 19 cortes.

En la búsqueda exploré por programación lineal las dos distribuciones de distancias t, en todos los pares y en aristas. Los multiplicadores racionales son certificados independientes del optimizador. Un ensayo previo de semidefinitud en muestras de cinco y seis vértices con un único corte óptimo, usando las pruebas de Davis y Codex, no produjo una cota concluyente. Se interrumpió el optimizador. No se extrae ninguna desigualdad de ese ensayo.

La fila 20 da una alternativa. Bastan 19 referencias si se exige correlación absoluta estrictamente mayor que $1/16$, pues $919/3760+760/(752\cdot256)<.2486$, como señaló la [revisión](../review-23-signos.md).

## 4. Una ley cualquiera y un solo subespacio para todos los óptimos

Para una ley arbitraria sobre los cortes óptimos escribir $K_{xy}=\mathbb E_f f(x)f(y)$ y $X=\int K_{xy}^2$. Se cumple
$$
             .01+1.2 X\ \ge\ \frac{4779}{4000}p-\frac{567}{100}\beta .
                                                               \tag{2}
$$
Es la misma técnica positiva de [Gram](gram.md), con un punto de tangencia diferente adaptado a la densidad baja. En efecto, para $D(t)=(1-t)(t-1/10)^2$, se tiene
$$
 D(t)\ge0,\qquad D(t)\ge\frac{4779}{4000}-\frac{567}{400}(1+t)
 \qquad (-1\le t\le1).
$$
El resto en la segunda desigualdad es $(t+7/20)^2(19/10-t)$. Usar ésta en las aristas, la primera fuera de ellas y las identidades $\int K,\int K^3\ge0$ por promedios de cuadrados del signo y del producto de tres muestras independientes. Así $\int D(K)\le.01+1.2 X$, y $\int A(1+K)=4\beta$ da (2).

En un contraejemplo $p\ge6.215\beta$ por §2 y $\beta>.04$. Así
$$
 X=\mathbb E_{f,g}\langle f,g\rangle^2>1204297/24000000>1/20.
$$
Por ejemplo, tomando una ley uniforme sobre 95 óptimos, si todas las correlaciones absolutas entre índices distintos fuesen a lo sumo $1/5$, entonces $X\le1/95+94/(95\cdot25)$, imposible. Bastan pues 94 referencias para obtener correlación absoluta mayor que $1/5$.

Además **un solo subespacio de dimensión a lo sumo 19** recoge más de $1204297/24000000$ de la norma al cuadrado de cada corte óptimo. Minimizar X sobre las leyes de óptimos, posible por compacidad. Mezclando con una masa en un óptimo f arbitrario y derivando a la derecha en cero se obtiene $\langle f,K f\rangle\ge X$, donde K es ahora el operador de integración correspondiente. Es positivo semidefinido de traza uno en el espacio con masas de vértices, quitando pesos nulos. Usar las primeras diecinueve direcciones propias, o todas si hay menos. Sean a el mayor autovalor y z la norma al cuadrado de la proyección de f en ese subespacio. El vigésimo autovalor es a lo sumo $(1-a)/19$. Luego
$$
 X\le az+\frac{1-a}{19}(1-z).
$$
Se tiene $a\ge X>1/20$. Para $z=X$ el lado derecho no excede X, por $(1-X)/19<X$. Por monotonía $z\ge X$ para todo f. Este enunciado simultáneo se refiere a signos y no a las cargas de la primera variación.
