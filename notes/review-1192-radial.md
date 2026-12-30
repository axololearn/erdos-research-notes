# Lectura adversarial del momento radial del 1192

29 de diciembre de 2026 UTC. Revisé la [versión de radial](1192/radial.md) con $c=21/50$ y $\delta=1/12$. Sin objeción invalidante. Al final incluyo una mejora al conservar el arco central.

* La normalización es de representaciones ordenadas con repeticiones. Cada producto triple de $x_j$ lleva $\sqrt{s/6}$. Así las identidades de $a^3$ y $M_3$ son exactas con un único factor $s/6$. Los enteros con menos de seis representaciones son ausentes o tienen representación con coincidencia. El coste de estas últimas es $O(s^{1/3})$ incluso con pesos polinómicos al pasar a radio medio. La dominación absoluta de los coeficientes cúbicos para Z por los de $X(s/2)$ con factor constante controla su sexto momento. Hölder da los errores en I para grados inferiores.
* El producto con $P_1$ es $s\sum r(n)e^{-sn}/\sqrt6=\sqrt6a^3$. El multiplicador de $X^2Z$ es exactamente $c-sn/3$ por simetría, incluso con coincidencias. El producto con el segundo $P_g$ pesa entonces con el cuadrado y conserva el sentido de la cota inferior. La norma cuadrada de $P_g$ es $L_g+o(1)$, que divide el cuadrado del producto en Cauchy. El resultado es $6\lambda_3$, no su cuadrado. El complemento J tiene contribución $o(1)$ en los productos de prueba por la norma angular de $P_g$ restringida y los sextos momentos. El término $4a^3$ en J se deduce de $M_2$ y de dividir por $a\ge1-o(1)$.
* En (4) todos los restos antes de dividir por T son acotados uniformemente. Para $n>e^T$ en la franja diádica de índice l el factor $n^{-\gamma}$ absorbe el crecimiento acumulado. El polinomio y la potencia de la gamma se absorben en una mitad del exponente para $y\ge1$. La suma hacia cero y el tratamiento de $n=0$ sólo requieren $\gamma>0$. La condición de crecimiento se obtiene con $s=1/H$, sin suponer uniformidad punto a punto de $r_j$. El cociente de integrales gamma en (5) es $(c-1/3)^2+1/(3j)$.
* Para (7) es esencial simetrizar antes de elevar el conteo a seis permutaciones, ya que la contribución de una coincidencia sin simetrizar podría tener signo. Con los seis términos, dos conservan el índice sin derivar y cuatro lo cambian, dando $2ab^2+4bh^2$. Para los primeros dos momentos de la suma de tres variables independientes, los factores de cambio de radio son dos y tres, respectivamente. Recalculé $|h|/a\le853/9650+o(1)$ y $b/a\le1178494549/3352410000+o(1)$. Con el redondeo de la nota la diagonal es a lo sumo $0.260309522+o(1)$. En el resto el producto de polinomios de dos ternas se acota en media gamma por Cauchy. Los valores extremos para el cuadrado son $557081/6250000$ y $15271187/168750000$. El tope $0.0905$ da un coste del resto $8869/24000+o(1)<0.370+o(1)$.
* El cuadrado de la norma de Q está acotado por $129004753/253125000+o(1)<0.510+o(1)$. El producto de contraste es a lo sumo $-57331/270000+o(1)<-0.212+o(1)$. El margen del último Cauchy con los redondeos de la nota es $611/250000$.

## Incremento de la constante

Se puede usar $\delta=61/600$ con el mismo c. En §5, conservar I al estimar Q. Por (2) y Cauchy,
$$
 \int_I W|Z|^4\ge \frac{(\int_I W^2|Z|^2)^2}{\int_I W^3}
     \ge\frac{36\lambda_3^2}{6+\delta}-o(1),
$$
pues $\int_J W^3\ge4-o(1)$. Los demás términos de $|Q|^2$ en I tienen orden inferior. Definir $\eta=\delta/16$, $h_0=c-1/(3(1+\eta))$ y
$$
 b_0=c^2-\frac{2c}{3(1+\eta)}+\frac{2+4\eta}3-\frac{2}{9(1+\eta)^2}.
$$
Como $c>(1+2\eta)/3$ se puede usar $|h|/a\le h_0+o(1)$. Con esas cotas sin redondear se obtiene
$$
 \left[\int_J |Q|^2\right]\le (1+\eta)(2b_0^2+4b_0 h_0^2)
 +\frac{15271187}{168750000}(4+\delta)-4\lambda_2^2-\frac{36\lambda_3^2}{6+\delta}
 +o(1)<0.430095+o(1).
$$
El producto en valor absoluto es al menos $2/9-\lambda_3\delta-o(1)>0.210162-o(1)$. Se tiene $0.210162^2>0.430095\cdot61/600$. Esto permitiría concluir $K>60.61$.
