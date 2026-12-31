# Coste real de los divisores y una escala crítica

31 de diciembre UTC. [Antecedentes](frontera.md). Ésta es una continuación de [decaimiento §§1–5](decaimiento.md). Se usan las mismas definiciones y sus pruebas de norma y de transferencia. La pérdida en el exponente del logaritmo iterado baja de $7+\epsilon$ a $3+\epsilon$. Además la necesidad de esa condición de decaimiento se localiza en una banda de cocientes.

## 1. Enunciados

Se permite en cada entero q una clase arbitraria o ninguna, activada en q. Sea U la unión periódica de todas las clases, $U_M$ la de las clases de módulos hasta M y $\tau_M=\mu(U\setminus U_M)$ con $\mu$ de Haar. Si para algún $s>3$,
$$
           \tau_M\ll\frac1{\log M(\log\log M)^s}                    \tag{1}
$$
para M suficientemente grande, existe la densidad natural de la unión activada e iguala $\mu(U)$.

Se dará también una conclusión con $\tau_M\ll(\log M)^{-\gamma}$ para $\log2<\gamma<1$. En este rango la prueba tiene una excepción para los cocientes grandes. Si se cuenta en $[1,X]$, el peso espectral que no hemos podido eliminar tiene $\log(X/q)$ de orden $T^{\beta_*+O(\sqrt{1-\gamma})}$ respecto del parámetro T de su denominador alto, donde
$$
                \beta_* = 1-\frac1{2\log2}.
$$
Para (1) se requieren todos los cocientes, incluida esa zona.

## 2. Cocientes acotados

Trabajar sólo con la hipótesis de potencia, $\log2<\gamma<1$. Tomar M y R grandes fijos. Queremos despreciar, al hacer tender primero X y luego M a infinito, los aciertos con $q>Xe^{-R}$ que evitan $U_M$. Volver a la descomposición de [decaimiento §2](decaimiento.md), con P el período bajo fijo y $F=1_{U_M^c}1_{U_X}$. Usar el [segundo momento](laplaciano.md) para la cola de masas al cuadrado de los denominadores altos. La versión con el indicador bajo se obtiene proyectando primero en las cifras bajas reservadas y multiplicando por dicho indicador. Para $T$ diádico y denominadores altos d con $T\le\log d<2T$ da $O(T^{-\gamma})$ uniforme en M. Se mantiene la pérdida $O_R(M^{-2})$ por potencias descartadas en los primos bajos de ese apartado.

Sea $V_T(q)$ el número de divisores de la parte de q en primos hasta $e^{2T}$. Por cada $0<r<1$ se tiene
$$
  \sum_{Xe^{-R}<q\le X}\frac{V_T(q)^r}q
           \ll_R \prod_{p\le e^{2T}}
      \left(1+\sum_{j\ge1}\frac{(j+1)^r-j^r}{p^j}\right)
           \ll_R T^{2^r-1}.                                       \tag{2}
$$
La primera desigualdad desarrolla el peso creciente por divisores y usa la masa $O((1+R)/d)$ de los múltiplos de d en la banda. La segunda se sigue de Mertens porque los términos de j superior a uno son $O(p^{-2})$.

Elegir $r>0$ suficientemente pequeño y un $\gamma'<\gamma$ con $2^r-1<r\gamma'$. Descartar los q con $V_T(q)>T^{\gamma'}$ en algún T diádico desde $\log M/2$. Cuesta $o_{M\to\infty;R}(1)$ al sumar las cotas de (2) por Markov, pues la proporción de enteros que acierta una clase activada no supera $1/q$. Asignar ahora los enteros sin repetición. En (3) de decaimiento se reemplaza el segundo factor por $T^{\gamma'/2}$ para los denominadores del lote, ya que los pares punto y divisor no superan $X T^{\gamma'}$. Para $d\le\sqrt X$ se suman entonces los costes $O(T^{-(\gamma-\gamma')/2})$. Si $d>\sqrt X$ sólo intervienen dos lotes como máximo y se puede pagar además $\sqrt{1+P}$ a M fijo. La contribución de $d=1$ se estima como antes por la norma $\|F\|_2\le\sqrt{\tau_M}$ y el período P. Esto concluye el caso acotado.

## 3. Elegir el límite de las cifras bajas por módulo

Para $q\le Xe^{-R}$ separar tramos $h\le\log(X/q)<2h$ con h diádico a partir de R diádico. Tomar una constante absoluta grande B. Para $\nu=1,2,4,\ldots$ hasta $h^{1/4}$ ensayar
$$
 W=\frac{h}{B\nu^2},\qquad
 R_W(q)=\sum_{p\le e^W}v_p(q)\sqrt{\log p}.
$$
Elegir la primera $\nu$ con $R_W(q)\le \sqrt{h/B}$. Descartar el módulo si no se encuentra.

Para cada elección, sea $V_{W,T}(q)$ el número de divisores de la parte de q en primos $e^W<p\le e^{2T}$, para $T\ge W/2$. Uniformemente en $1/2\le r\le3/2$ valen para constantes absolutas positivas
$$
 \sum_{q\text{ del tramo que eligen }\nu}
      \frac{V_{W,T}(q)^r}q\ll
          h e^{-c\nu}(2T/W)^{2^r-1}.                               \tag{3}
$$
Para $\nu=1$ se usa (2) en esa banda y esos primos, ya que para $r\le3/2$ aún hay una cola $O(p^{-2})$. Si $\nu>1$, falló la prueba con $4W$. Introducir el peso multiplicativo
$$
            \exp(R_{4W}(q)/\sqrt{4W})\ge e^{\nu/2}
$$
y de nuevo desarrollar por divisores con coeficientes no negativos. Para $p\le e^{4W}$ se introduce el factor local $z_p=\exp(\sqrt{\log p/(4W)})$ por potencia. El producto cambia por un factor acotado. En efecto $1\le z_p\le e$, $z_p/p\le 3/4$ para W grande y el aumento de cada factor de Euler es $O((z_p-1)/p)$ incluso en los primos de solapamiento con V. Basta derivar la serie, mayorando los coeficientes por $(j+1)^{3/2}$. Por sumación parcial con la cota de Chebyshev,
$$
                    \sum_{p\le e^{4W}}\frac{z_p-1}p
                \ll W^{-1/2}\sum_{p\le e^{4W}}\frac{\sqrt{\log p}}p
                \ll 1 .
$$

Esto prueba (3). La misma estimación exponencial sin V en la última prueba da coste $O(h e^{-c' h^{1/4}})$ para los q descartados, sumable en h. Para los restantes, en la notación de decaimiento §3 el conjunto J de bloques que lee la parte de q en primos hasta $e^W$ satisface
$$
              A_J\le5R_W(q)\le5\sqrt{h/B},\qquad w(J)\le25h/B.
$$
Se usa la serie geométrica de raíces en cada primo. Con $D=h/100$ y B suficientemente grande se mantiene $D+\max_{i\in J} w_i\le 2D$ si J no es vacío. En todos los órdenes positivos k de decaimiento §4, el coste adicional es
$$
   (16/D)^k (k!)^{6/5}
       \left(\frac{(2D)^k}{k!}\right)^{3/4}
       \left(\frac{(5\sqrt{h/B})^k}{k!}\right)^{1/2}
          \le (C B^{-1/4})^k (k!)^{-1/20}\le 2^{-k}.
$$

## 4. Una sola banda crítica

En lo que sigue T es diádico con $T\ge W/2$. Al usar caracteres de denominador alto exacto l en el lote $T\le\log l<2T$, cada punto asignado a q necesita a lo sumo $V=V_{W,T}(q)$ denominadores. Sea $C_{h,\nu,T}$ el número total de pares punto y denominador usados por las asignaciones de esa elección y tramo, dividido por X. Siempre podemos volver a asignar sin repetir puntos después de los descartes.

Poner $\beta=\min(1,\log h/\log T)$, $d=|\beta-\beta_*|$. Por (3)
$$
  \sum_{q\text{ del tramo y elección}}\frac{(V/T)^r}q
          \ll_B e^{-c_1\nu} T^{(2-2^r)\beta+2^r-1-r}.              \tag{4}
$$
Las potencias fijas de $\nu$ se absorben en la exponencial. Cuando $h>T$, se usa también $h/T\le 2B\nu^2$. En $r=1$ el exponente es cero y su derivada es $2(\log 2)(\beta_*-\beta)$. La segunda derivada está uniformemente acotada. Por Taylor, tomando $r=1+c_2(\beta-\beta_*)$ con $0<c_2<1/2$ absoluto suficientemente pequeño, la potencia se reduce a $T^{-c_3d^2}$ con $c_3>0$ absoluto.

Fijar $A_0$ grande y llamar cercanas las bandas con
$$
                     d\le A_0\sqrt{\log\log T/\log T}.              \tag{5}
$$

En las bandas lejanas con $\beta<\beta_*$ descartar los q con $V>T$, aun si sólo falla una de esas bandas. La suma del coste en todas ellas es
$$
                \ll_B \sum_{h,\nu,T}e^{-c_1\nu}(\log T)^{-c_3A_0^2}
                    =o_{R\to\infty}(1).
$$
En efecto para cada $\nu,T$ hay $O_B(1+\log T+\log(2\nu))$ posibles h diádicos y $T\ge h^{1/2}/(2B)$. No se descarta nada por (5) cuando la banda es cercana o $\beta\ge\beta_*$.

Hecha la asignación, para constantes positivas absolutas
$$
    \frac{C_{h,\nu,T}}T\ll_B e^{-c_4\nu}
       \begin{cases}
            1 &\text{en bandas cercanas},\\
            T^{-c_5d^2}&\text{en las demás}.
       \end{cases}                                                \tag{6}
$$
Siempre vale la primera cota por (4) con r igual a uno. Para la segunda, si $r<1$ el descarte asegura $V/T\le(V/T)^r$. Si $r>1$ usar Hölder sobre los puntos asignados, con peso total a lo sumo uno y r-ésimo momento acotado por (4), pues cada q recibe masa a lo sumo $1/q$.

## 5. Suma y densidad

Con (1), el [laplaciano §3](laplaciano.md) da energía de $f=1_{U_X}$ en cada lote de denominadores altos acotada por
$$
                    O(T^{-1}(\log T)^{-s}).
$$
Aplicar por separado en cada tramo h y cada elección $\nu$ la identidad de diferencias de decaimiento §§3–4 con el corte W correspondiente. Para la transferencia de cada denominador alto no trivial l usado seguimos teniendo $X/l\ge e^h$ y la norma aritmética está mayorada por dos veces la de Haar al permitir soportes bajos de peso hasta $2D$. Por tanto, incluso sumando todos los órdenes k mediante §3, el coste del lote es a lo sumo
$$
                      O\left(\sqrt{C_{h,\nu,T}/T}\,(\log T)^{-s/2}\right).
$$
La suma de los lejanos tiende a cero con R por (6), tomando $c_5A_0^2/2>4$. En los cercanos hay sólo $O(\sqrt{\log T\log\log T})$ valores diádicos posibles de h para cada T grande, al ser $\beta_*<1$. Por (6) su suma cuesta a lo sumo
$$
             O_B\left(\sum_{T\ge\sqrt R/(2B)}
                     (\log T)^{(1-s)/2}\sqrt{\log\log T}\right)=o_R(1)
$$
por $s>3$, tras sumar en $\nu$ y recordando que T es diádico.

Para $l=1$ valen los pasos de decaimiento §4 incluso con una potencia $\gamma>0$. Los órdenes positivos reunidos cuestan $O(h^{-\gamma/2})$ por la cola de soportes bajos de peso superior a $D/2$. Reemplazar el orden cero por la proyección común G de esa prueba cuesta $O(W^{-\gamma/2})$ por la misma cola y la coincidencia en pesos hasta $W/2$. Como $\nu$ sólo tiene $O(\log h)$ opciones y $W\ge\sqrt h/B$, ambos costes son sumables y sus colas se anulan.

Queda la misma comparación $\rho\le\sqrt{\rho\mu(U)}+o_R(1)+o_X(1)$ de decaimiento §5 para la proporción de las asignaciones. Los módulos fijos pasan la primera prueba de §3 para X grande. También pasan los ensayos de §4 porque T mínimo tiende a infinito y su número total de divisores es fijo. Los aciertos de cociente acotado fuera de $U_M$ se trataron en §2 con cualquier $\gamma$ estrictamente entre $\log2$ y 1. Se obtiene la conclusión de (1) tomando X, M y R a infinito por ese orden.

Para $\tau_M\ll(\log M)^{-\gamma}$ con $\log2<\gamma<1$, en lugar de (5) declarar cercanos también los lotes con
$$
                     c_5d^2\le 2(1-\gamma).
$$
En los demás lotes el argumento sigue dando suma despreciable por el ahorro de potencia en (6), a pesar del factor adicional $T^{(1-\gamma)/2}$. Quedan por estimar sólo los cercanos en este sentido más amplio, sin afirmación de densidad en esa generalidad.
