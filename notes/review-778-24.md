# Revisión de discrepancia bilateral y momentos ponderados

29 de diciembre de 2026 UTC. Revisé [bilateral](778/bilateral.md) contra [promoción](778/promocion.md), [exposición](778/exposicion.md) y [reloj](778/reloj.md). No encontré objeción invalidante. Al final propongo una variante para revisión separada.

## Presupuestos y corrección bilateral

Los parámetros existen porque $\frac12+\kappa<y/2<1$. La pérdida relativa de la masa inicial del núcleo es $x^{-1/2+o(1)}$ con error multiplicativo sobre $x^{-1/2}$ que tiende a cero, pues $kh/n=\frac12\log x+o(1)$ y $k(h/n)^2=o(1)$. La potencia de la repetición en la penalización ternaria es $4\sigma+\ell-2+m=m+\ell/2-3/2<0$. El número de neutras es a lo sumo $1+L$ incluyendo la apertura y los centros promovidos son una fracción a lo sumo $2\ell/y+o(1)<1$.

Las dos orientaciones de R introducen cargas simples de signos opuestos. Su producto para una misma orientación en dos aristas es no negativo, incluso para una activa exterior y otra interior. Si la roja es neutra no se paga ningún factor suyo. En el promedio anterior a la azul se puede desechar la orientación positiva y queda un débito de $\rho |A\cap F|R_A^-/M$. La azul aumenta el valor del término negativo o lo deja igual, de modo que el pago posterior por $1-e^{-2\rho |A\cap F|/M}$ basta. Esto exige que F sea el anterior a la azul, como dice la nota. En la cuenta I la contribución desde la apertura activa roja tiene signo negativo. La desigualdad de suma de capacidades de promoción sólo pide el valor común c, y no necesita que I sea de orden menor que $N/x$.

La fórmula (1) sale con $\alpha=1-I/N$, ya que el error positivo en la carga de parejas es $O(x^{-4})aT$ y el error firmado inferior de la suma es $-o(x^{-6})aT$. Para los signos de (2), poner $B_A$ igual al exceso de azules grandes interiores sobre rojas grandes en A. El exponente lineal antes del descuento para el signo positivo es $\rho(-B_A-p_A I_0)$. Para el otro signo el descuento es a lo sumo $2\rho L |A|/(Nx^{-\nu})$, que después de dividir por $\rho$ da $O(\eta|A|)$. El reemplazo de $I_0$ por I tiene ese mismo coste por el factor $p_A$. El término cuadrático es $O(\rho^2 n^2)$ en el logaritmo. Las reservas cambian la suma de $r_e$ a lo sumo en $2J$ respecto de $|A|+B_A$. Esto da (2), incluyendo la dirección del centrado.

## Estimaciones ponderadas

Para la primera de (3) la esperanza del error relativo es proporcional a $\eta\mathbb E\binom{|Y|}2=O(\eta(\sum t_u)^2)$, y el error absoluto de $O(n^{3/2})$ sigue de ese orden. En la segunda el tamaño de la suma de incidencias en el conjunto aleatorio es $O(b\sum t_u)$ en esperanza. Al normalizar la carga de parejas el factor es $\alpha T/S=1+O(x^{-4})$, y en ternas es $\alpha^3 T/S=1+O(\log x/x)$. Las pérdidas de (5) al cambiar $b_{uv}$ se pagan sobre términos no negativos, lo que justifica el error relativo incluso si $\bar t$ tiende a cero.

En (6) el momento mixto antes del factor dos tiene denominador $k^2$ y usa pesos acotados por uno. La diagonal de $D_u^2$ se paga por
$$
 \frac{1}{k^3\delta}\mathbb E\sum_{u\in C}D_u
      \ll \frac{\bar t+x^{-4}}{k\delta}=O(1/k).
$$
En las ternas la suma principal de las tres expansiones es $b^{-1}\sum w_ut_u^2\le\bar t=O(\delta)$. En efecto se puede usar (3) para cada u porque $0\le R_{uv}^*<4$ para n grande. El error absoluto de (3) se amplifica a lo sumo por $1/\delta$ y el de (4) se aplica sólo a una suma $O(\delta)$. El balance histórico tiene error relativo $O(x^{\nu-1}\log x)$ en $\bar t/\delta$. La cuenta de Cauchy tras dividir por $\delta$ da
$$
 O\left((k\delta)^{-1/2}+x^{-\sigma/2}+x^{-2}/\delta\right).
$$
Cualquiera de estas pérdidas, la de (5) y la del balance se absorben con una potencia pequeña uniforme en F. El uso de la ley final de bases es legítimo por la simultaneidad de las cotas.

## Cierre

Para la suma de triángulos en H, la función de grados internos satisface la cota requerida porque en cualquier $Y\subset H$ su suma es la suma sobre los interiores de H e Y menos la del interior de $H\setminus Y$, tomando cada arista no orientada una vez en cada interior. El error de la diagonal $O(|H|)$ se absorbe en $O(n^{3/2})$. La estimación $o(|H|^2)$ vale uniformemente para $|H|\asymp n/x$. La cota de Cauchy con $y'<2$ es positiva incluso si $y'$ está próximo a dos pero fijo. Al cambiar por M, las aristas exteriores $hn$ son $o(H)$ por $m<1$. En el otro caso basta $\ell>m$. Las demás pérdidas en n conservan márgenes de potencia fija.

## Una vía para permitir cualquier tamaño fijo del conjunto evitable

Propongo una penalización adicional que permite prescindir de la restricción $y'<2$. Este añadido necesita lectura independiente. Deja sin cambio las ternas para (6), la discrepancia, los pagos por reservas y los coeficientes de la segunda fase.

Para cada H de tamaño $\lfloor y'n/s\rfloor$ con $y'>0$ fijo elegir $p=1-e^{-y'}/2$. Usar las n-tuplas ordenadas de bases que tocan H y tienen soportes **disjuntos en aristas**. Restar por cada una
$$
           (pT)^{1-n}\Big(\prod_C z_C\Big)w\left(\bigcup_C C\right).
$$
La fracción de bases iniciales que tocan H es $1-e^{-y'}+o(1)<p$. Antes de la selección, la esperanza tras seleccionar de la masa simple en esas bases es esa fracción de $T_0$. Las bases de una tupla son distintas, la probabilidad de selección entra multiplicativamente y la unión tiene peso producto. Extender la suma a todos los productos tras aplicar la probabilidad de selección da coste $O(T_0 e^{-\Omega(n)})$ por H. Hay $\binom b{\lfloor y'n/s\rfloor}=\exp(o(n))$ elecciones de H.

Tras el recorte la masa de **todas** estas penalizaciones nuevas es a lo sumo $S/n$ al sumar la desigualdad de cada base. Los recortes y las cotas de cargas individuales y dobles anteriores siguen válidos porque las penalizaciones son positivas antes de restarse y cada una que exige una arista contiene una base que la exige. El factor de actualización en un aumento es exactamente
$$
 (1+g)^{1-n}\prod_{C}\left(1+g-\frac{j_C}M\right)
    = 1+g-\frac{\sum j_C}{M}+O(x^{O(1)}/n^2).
$$
Para verlo, sacar $1+g$ de cada factor y usar $\sum j_C/M\le n a/M=x^{O(1)}/n$. Al no repetir aristas la suma de los $j_C$ es la cantidad en la unión. Multiplicar el error por $S/n$ da $x^{O(1)}$ por aumento. Sustituir en el incremento los valores tras la azul por los previos cuesta a lo sumo $n x^{O(1)}$ por la carga de la azul, multiplicado por $O(x^{O(1)}/n)$, nuevamente $x^{O(1)}$. Por ello en (8) de reloj hay que admitir error absoluto polilogarítmico. A lo largo de todos los ciclos el error relativo es a lo sumo $n^2x^{O(1)}/T_0=o(x^{-6})$.

Al cambio si la masa $Z_H$ de bases que tocan H superase $p'T$ para $p<p'<1$, elegir n de ellas independientemente con probabilidades proporcionales a la masa. Condicionadas las anteriores disjuntas, el riesgo de tocar alguna de sus aristas es a lo sumo $n a\max S_e/Z_H\le x^{O(1)}/n$ en cada elección, por (6) de reloj. La probabilidad de una tupla admisible es al menos $\exp(-x^{O(1)})$. Por tanto su penalización sumada es al menos
$$
              pT\,(p'/p)^n \exp(-x^{O(1)}),
$$
que contradice $S/n$. Como $S/T=1+o(1)$, queda una fracción positiva evitando H y se puede retirar después la masa de $z_C>2$. La prueba admite todos los H más pequeños por inclusión.

Esto permite elegir $h=\lfloor c n\log x/s\rfloor$ con c positivo fijo pequeño y pedir
$$
          c+\kappa<m<\ell<1,\qquad m<\nu<1,\qquad y'>y>\ell/c .
$$
La fracción de promociones es entonces a lo sumo $\ell/(cy)+o(1)<1$ y la masa inicial suficiente por $m>c+\kappa$. Así se llega a cualquier $\kappa<1$ fijo si y se elige suficientemente grande. La nueva penalización no elimina el obstáculo de $m<1$ en la cuenta del segundo tramo y en la concentración de aristas históricas de baja densidad.
