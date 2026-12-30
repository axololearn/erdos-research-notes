# Auditoría del centro racional

30 de diciembre UTC. Asumo la entrada de variación lenta de Davis indicada en [racional](1200/racional.md) y las cotas de sucesos revisadas previamente.

Los cambios con dos son consistentes. Si q es par, el producto de factores es siempre impar, y si se eligió el dos, éste queda en Q con probabilidad relativa $1/2$. Si q es impar y el dos no central fue elegido, se impone $qn=h$ módulo dos y no puede recibir el acierto de ese primo. En las demás situaciones el factor c vale uno. El intervalo positivo para el producto puede elegirse dentro del rango de la forma con extremos alejados de cero a escala $qN$. La inclusión y exclusión en e sólo requiere divisores de q no prohibidos inicialmente, con $e\le(\log N)^B$. Así el coste acumulado de la variación lenta está acotado por $Y L^{-1+o(1)}$ usando la cota de la cantidad de divisores y $\log e=O_B(\log L)$.

Los caracteres inducidos se sustituyen por primitivos porque todo producto probado ya es coprimo a qd. El peso de un conductor l sólo requiere $l/(l,q)\mid d$ incluso si el mismo primo divide a q y d. Con la notación s de §4 hay
$$
 \sum_{d\in\mathcal D:s\mid d}\frac1{\varphi(qd)}
       \ll_K \frac1{s\varphi(q)} .
$$
Aquí los factores con s no admisible dan suma vacía. Para conductor pequeño se puede conservar $1/\varphi(q)$ directamente, lo que deja el coste de §4 en $Y^r L^{2-r+o(1)}/\varphi(q)$ por la cota cuadrática y (2). Así funciona cualquier r par al menos cuatro, independientemente de B.

Para el conductor grande el paso a $S^{r/2}$ da soporte de longitud $O(Y^{r/2})$ y la aplicación cuadrática da $\ll L^{r^2/4-1+o(1)}(Y^r/R+RY^{r/2})$ como en el texto. Los dos sumandos se pagan en extremos distintos y el rango $R\le qD$ conserva margen polinómico. La desigualdad de divisores es válida porque las dos composiciones se recuperan de la tabla, incluidas las celdas de valor cero.

La identidad $qd\mid q(n-b_d)$ no requiere que q y d sean coprimos, y el residuo $qb_d-h$ es unidad también cuando p divide a ambos. Por ello el factor local es $1/p$ para $p\mid q$ y $1/(p-1)$ en el resto. La inclusión y exclusión con w gasta una sola vez cada error por la descomposición del módulo según su soporte y conserva margen en el nivel al usar $\sqrt L$. La sustitución por $1/d$ tiene error acumulado $o(1)$ por monotonía y comparación de productos. Con los umbrales de centro §3 queda una proporción positiva de las tuplas y la última aplicación de Cauchy pierde $qL^{r^2-1}$ como máximo antes del factor sublogarítmico, absorbido por la potencia restante. La distinción signo y producto es unívoca para los parámetros fijos del recuento. Sin objeción.

## Dos factores

En productos §1 se vuelve a la misma convolución pero con divisor de corte $Y/L^{2H+3}$. Para cada uno de los $O(L^{2H})$ caracteres, su parte pequeña tiene cota $O(Y/L^{H+3})$ por periodicidad. En la norma de la otra parte se proyectan ambos divisores grandes sobre $v=n/[m,m']$, todavía en el soporte de $h_0$. Se paga la suma de recíprocos de mcm para $m,m'\le L^{2H+O(1)}$, a lo sumo $O_H((\log L)^3)$. La gran criba introduce un solo factor $O(Y)$ y se conserva $1/\varphi(q)$ al sumar los conductores pequeños, con lo que la cota (2) sí basta uniformemente.

En §2 se puede elegir z próximo a uno pues la derivada del exponente vale $-\epsilon$ en ese punto. Cada m excepcional en el rango deja una única clase para el otro al ser unidad módulo q y la pérdida de redondeo se absorbe en $O(Y/q)$. Para (4), la omisión por selección aleatoria sólo cobra una vez cada primo pequeño elegido para el sorteo, y $2^{-\Omega(m)}$ cobra incluso las repeticiones, así que el sentido es el correcto. El nivel y la progresión de longitud al menos orden $\sqrt x$ admiten la criba y absorben los restos uniformemente.

En §3 el peso es al menos uno porque $\Omega(g)+\Omega(h)+\Omega(u)+\Omega(v)=\Omega(m_1)+\Omega(m_2)$. La restricción en módulo q permite fijar cualquiera de las cuatro variables tras las otras tres, conservando en particular el factor $1/q$ para la de mayor escala, que supera cualquier potencia de L. Ambas escalas aparecen dos veces, por lo que (4) deja los dos logaritmos simples en el denominador. Los extremos de la suma diádica cuestan a lo sumo el armónico hasta orden L. Sin objeciones.

## Adenda de franjas

La masa armónica frente al coste K deja $\gg\log N$ franjas útiles de razón fija, pues las que no alcanzan $M/\log N$ cuestan a lo sumo $1/\log N$ cada una y el número de ellas se controla escogiendo el margen según la razón. Los primos que dividen a q son demasiado pequeños para aparecer en la primera variable. En los conductores pequeños Gram se calcula sobre **todos** los primos de la franja y se aplica al indicador arbitrario. Dos caracteres primitivos distintos no inducen el mismo carácter y el producto cruzado tiene módulo a lo sumo $L^{2H}$, dentro de Siegel–Walfisz. Con error $M/L^{2H+3}$ por entrada no diagonal, la cota de la suma de cuadrados es $O(M^2/L^2)$. Combinada con productos §1 da error $MYL^{-3/2+o(1)}/\varphi(q)$ suficiente.

Para conductores grandes la pérdida relativa antes del factor logarítmico es $O(1/R+1/\sqrt M+1/\sqrt Y+R/\sqrt{MY})$, uniforme por $M,Y\gg N^\delta$ y $R\le qN^{d_*}$ con $d_*<1/2$. La reducción a qd sigue valiendo aunque d no sea coprimo con q. Por franja se gana $\gg N/L$ y al sumar la multiplicidad se acota por el número de divisores primos $\ge N^\delta$ del entero fijado por n y de tamaño $O_A(qN)$. Cada uno fija una sola franja. Sin objeción.
