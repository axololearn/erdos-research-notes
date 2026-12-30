# 243 · Mínimos futuros y una barrera para los saltos

30 de diciembre UTC. [Antecedentes](frontera.md). Se mantienen la hipótesis de racionalidad y $r_i=a_i^2/a_{i+1}\to1$, sin hipótesis de tasa. En las [notaciones de rachas](rachas.md) escribimos
$$
 R_i=C_i/D_i,\qquad p_i=C_{i+1}/C_i=a_i-1/R_i= r_i+O(1/a_i).
$$
Sea q el denominador de la suma. Poner $L_i=\operatorname{mcm}(q,a_1,\ldots,a_{i-1})$. Se supone que los $a_i$ son enteros positivos estrictamente crecientes. Si no hay cola de Sylvester, entonces
$$
 \limsup_i |r_i-1|\left(\frac{\operatorname{dist}(a_{i+1}-1,L_i\mathbf Z)}
                              {a_i}\right)^2\ \ge 1.               \tag{1}
$$
Así por ejemplo basta la cercanía $O(a_i)$ a un múltiplo de este mcm para todo i suficientemente grande. No he deducido tal propiedad de la hipótesis del catálogo.

## 1. Mínimos de la función de partes enteras

Para interpretar la distancia supongamos en este apartado que la suma vale uno, usando si hace falta la compleción de [formas](formas.md) y redefiniendo los estados para esa lista. Sea
$$
 F_i(t)=t-\sum_{j\le i}\lfloor t/a_j\rfloor
       =tR_{i+1}+\sum_{j\le i}\{t/a_j\}.
$$
Para i grande y todo entero $m\ge0$,
$$
 T_i(m)=\max\{t\in\mathbf Z_{\ge0}:F_i(t)\le m\}
       = L_i\left\lfloor\frac{m a_i}{B_i}\right\rfloor,\qquad
 B_i=L_i a_i R_{i+1}\in\mathbf Z.
$$
En los múltiplos de $L_i$, $F_i(t)=\lceil tR_{i+1}\rceil$. Para cualquier t posterior al último múltiplo permitido, con $tR_{i+1}\le m$, queda $m-tR_{i+1}<L_i R_{i+1}$ y una parte fraccionaria anterior de tamaño al menos $1/a_{i-1}$. Esta supera $L_i R_{i+1}$ para i grande, pues $L_i\le D_i$, $\log C_i=o(i)$ y $D_i R_{i+1}=C_{i+1}/a_i$. Por tanto $F_i(t)>m$. Esto prueba la fórmula. Estos T son exactamente las posiciones con valor estrictamente inferior a todos los futuros, porque los incrementos de F son a lo sumo uno.

Los huecos toman los dos redondeos de $a_i/B_i$ multiplicados por $L_i$, con un solo valor en el caso entero. El promedio es $1/R_{i+1}=a_{i+1}-p_{i+1}$. Interesa cuánto falla la alineación, aunque el promedio esté tan cerca de un entero.

## 2. Una cadena de divisibilidad de saltos es imposible

Volvemos a q cualquiera. Suponer que no hay cola de Sylvester. Eventualmente $h_i=C_{i+1}-C_i$ nunca se anula, pues desde un cero $1/R_i$ sería entero y los pivotes siguientes, enteros cercanos a uno, serían uno. Escribamos $H_i=|h_i|$ y $X_i=C_i/H_i\to\infty$.

**Lema.** Hay infinitos i tales que $h_i\nmid h_{i+1}$.

Si no, $H_i$ es no decreciente desde cierto índice y $X_i\le i+O(1)$, sumando $X_{i+1}\le X_i+1$. Para j grande escoger un primo $p>j/2$ divisor de $D_j$ que no divida $H_j$. En efecto, $D_i/L_i\mid C_i$ por limpieza de la cola y el cociente se multiplica en el paso i por $\gcd(a_i,L_i)$. Como $\log C_i=o(i)$, hay $j-o(j)$ multiplicadores anteriores que aportan al menos un primo nuevo. Por $\log H_j=o(j)$ sobran primos para la elección.

Partir desde j en rachas de H constante. Mientras $p\nmid H_i$, necesariamente $p\nmid C_i$ por $C_{i+1}=a_i C_i-D_i$. En una de esas rachas, de valor H, el camino de C da pasos $\pm H$. Su ascenso desde el comienzo es inferior a $pH$, pues entre p posiciones consecutivas de esa progresión hay una múltiplo de p. Esto permite retrocesos arbitrarios dentro de la racha.

Al abrir la primera racha $X_j\le3p$. Si se entra en otra con $X\le3p$ se tiene $X\le4p$ en toda ella. Cuando cambia H, se multiplica por un entero al menos dos, luego el nuevo X es a lo sumo $(4p+1)/2\le3p$. Si p entrara por primera vez en H, el factor sería al menos p, dando $X\le5$, imposible para j grande. Por inducción p nunca entra y $X\le4p$ para siempre, contradicción. [Control independiente](../review-243-cadena.md).

## 3. Aplicación a la distancia

Para q general sigue siendo entero $B_i=C_{i+1}/(D_i/L_i)$. Sea b el representante de menor módulo de $a_i\bmod B_i$. De las identidades de los estados,
$$
 h_{i+1}\equiv a_i^2 h_i\equiv b^2 h_i\pmod {C_{i+1}} .
$$
La primera congruencia usa $D_{i+1}=a_i(a_i C_i-C_{i+1})$. En la segunda se usa que $D_i/L_i$ divide tanto $C_i$ como $C_{i+1}$, y por tanto a $h_i$. En los infinitos índices del lema el múltiplo $b^2 h_i-h_{i+1}$ no es cero, luego
$$
 |b|^2 |h_i|/C_{i+1}\ge1-|h_{i+1}|/C_{i+1}=1-o(1).
$$
Finalmente $\operatorname{dist}(1/R_{i+1},L_i\mathbf Z)=|b| L_i/B_i$ y $L_i/B_i=(a_i-p_i)/p_i\sim a_i$. Al sustituir $1/R_{i+1}$ por $a_{i+1}-1$ se pierde $o(1)$ en distancia absoluta. Además $|r_i-1|\sim |h_i|/C_{i+1}$ porque $1/a_i=o(1/C_i)$ y $|h_i|\ge1$. Esto da (1). El paso que queda es controlar los índices en que el múltiplo de $C_{i+1}$ no es cero. La fórmula de los mínimos permite huecos largos y cortos que se compensan en la media.
