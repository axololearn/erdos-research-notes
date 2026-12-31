# Una condición cuantitativa en la ley de los primeros aciertos

30 de diciembre UTC. [Referencias](frontera.md). Se conserva la activación original del problema 25 y una clase arbitraria por módulo.

## 1. Enunciado

Sean U la unión de todas las clases completas, $U_m$ la unión hasta m, y $\mu$ la probabilidad de Haar. Basta que para algún $\epsilon>0$ se tenga
$$
                    \mu(U\setminus U_m)\ll (\log m)^{-1-\epsilon}
                       \qquad(m\ge3)                                \tag{1}
$$
para que la unión activada tenga densidad **natural** igual a $\mu(U)$. Aquí no ponemos restricción a la factorización de los módulos. Usamos [espectro §2](espectro.md) y las diferencias de [escalas §2](escalas.md).

En $[1,X]$ tomar $f=1_{U_X}$, $Y=\log X$ y expresar las funciones mediante caracteres aditivos del producto de los primos elevados a sus potencias máximas. El peso de un carácter de denominador exacto d es $\log d$. Con $\delta=\epsilon/2$ se tiene
$$
                 \sum_{\log d>T}\sum_{\operatorname{den}\gamma=d}
                         |\widehat f(\gamma)|^2
                                  \ll (1+T)^{-1-\delta}.           \tag{2}
$$
En efecto para T grande aproximar por la unión hasta $\min(X,\exp(T/\log^2 T))$, con error al cuadrado en la ley producto $O((T/\log^2 T)^{-1-\epsilon})$ por (1). Dar a cada bloque de posiciones $[2^j,2^{j+1})$ del primo p el peso $2^{j+1}\log p$. Un soporte de peso u tiene período cuyo logaritmo es a lo sumo u y las clases del aproximante cuestan a lo sumo $4T/\log^2 T$. Así la energía del aproximante en los denominadores indicados es $O(\exp(-c\log^2 T))$ por espectro §2. Esto prueba (2). La misma prueba espectral vale sólo en un grupo de primos, dejando el resto como parámetros. Usaremos también que la clase de soporte exacto de bloques de un carácter se entiende por **proyección**, pues el carácter puede descomponerse en varios soportes de bloques. No mezclamos para un mismo primo cortes en caracteres y en bloques.
La prueba da asimismo (2) para la cola de soportes de bloques bajos de peso $>T$, sin restricción en las altas. Reservar primos $p\le M$ como parámetros y exigir un factor adicional de módulo uno o cero en esas coordenadas sólo reduce la cola en los caracteres de los demás primos.

## 2. Los cocientes acotados

Para R fijo grande considerar los aciertos $q>Xe^{-R}$ en enteros que evitan $U_M$ para M fijo. Tomar $F=1_{U_M^c} f$ y dar cada punto a un solo acierto. Separar como altas las coordenadas de primos mayores que M. Para los primos hasta M reservar en las bajas sólo la mayor potencia $\le M^3$ de cada uno. Su producto P depende sólo de M. Descartar aciertos con potencias superiores en estos primos, a coste $O((1+R)M^{-2})$, pues en la banda los recíprocos de los múltiplos de l suman $O((1+R)/l)$ y aquí hay a lo sumo M primeras potencias prohibidas, todas mayores que $M^3$.

Para un punto restante asignado a q promediar F fijando el residuo módulo P y el residuo módulo la parte alta de q, ambos iguales al de n. Da uno. Tras promediar F en las cifras bajas no reservadas, descomponer por denominadores altos exactos d. Sobreviven las componentes $F_d$ cuyos d dividen q y se evalúan en n. Sumar esas evaluaciones sobre las asignaciones y dividir por X da la masa buscada. Para cada d
$$
           X^{-1}\sum_{n\le X}|F_d(n)|^2
                         \le (1+Pd/X)\|F_d\|_2^2
$$
por el período $Pd$. Las normas sin especificar se toman en Haar. Para cualquier lote de d, Cauchy sobre los pares punto y d da el coste
$$
 \left(\sum_d (1+Pd/X)\|F_d\|_2^2\right)^{1/2}
               \left(O((1+R))\sum_d 1/d\right)^{1/2}.             \tag{3}
$$
Aquí el segundo factor usa que por cada q hay a lo sumo $X/q$ puntos activados. Para $d\le X^{1/2}$ el factor $1+Pd/X$ es finalmente menor que dos a M fijo. Agrupar $0\le\log d\le1$ y $T<\log d\le2T$ con T diádico desde 1, cortando si es preciso. Para T grande (2) da $O_R(T^{-\delta/2})$ en (3), sumable. Para cada lote fijo la masa se anula al crecer M pues $\sum_d\|F_d\|_2^2\le\mu(U\setminus U_M)$. Para $X^{1/2}<d\le X$, (3) da $O_{M,R}(Y^{-\delta/2})$ por (2). Así los aciertos de esta zona fuera de $U_M$ son despreciables, primero al crecer X y luego M.

## 3. Tramos de cociente creciente

Para los demás aciertos tomar tramos
$$
              h\le \log(X/q)<2h,\qquad h=R,2R,4R,\ldots,\quad h\le Y.
$$
Poner $W=h/(A\log h)^3$, A una constante grande y R suficientemente grande según A. Escribir $q=bd$ con b en los primos bajos $\le e^W$ y d en los altos. Se puede exigir
$$
            \Omega(b)\le A\log h,\qquad \log b\le W A\log h        \tag{4}
$$
con un descarte de masa $O(h^{-2})$ por tramo. En efecto las sumas de $1/q$ en este tramo ponderadas por $(3/2)^{\Omega(b)}$ o por $b^{1/W}$ son
$$
 \ll h\prod_{p\le e^W}\frac{1-1/p}{1-z_p/p},
                 \qquad z_p=3/2\quad\text{o}\quad z_p=p^{1/W}.
$$
Desarrollar cada peso por divisores con coeficiente $z_p^a-z_p^{a-1}$ en $p^a$ y usar el coste $O(h/l)$ en los múltiplos de l. Ambos productos son $O(W^3)$ por Mertens, $z_p\le e$ y $z_p/p\le0.8$ para W grande. Elegir por ejemplo $A=100$ en Markov. Cada clase activada cuesta como máximo $1/q$.

No se exige evitar ningún prefijo al tratar estos tramos. Asignar a cada punto cubierto por los módulos conservados uno solo de ellos. Aplicar la identidad de diferencias de [escalas §2](escalas.md) al f de §1 sólo en las coordenadas bajas, con escala de corte $D=h/100$ y pesos de bloques **sin normalizar**. Fijar en n las coordenadas bajas y promediar en las altas fijando el residuo de d en n. La suma vale uno por cada punto asignado. Aquí los bloques bajos leídos por b tienen conjunto J con
$$
          w(J)\le4\log b,\qquad
          A_J^2=\left(\sum_{i\in J}\sqrt{w_i}\right)^2
                 \le25\Omega(b)\log b \ll h/\log h,
$$
por la progresión geométrica y (4).

Usamos los soportes bajos por bloques junto con los denominadores altos exactos l, que sobreviven en esa media si y sólo si $l\mid d$. Para cualquier lote de denominadores, incluyendo el trivial, el coste en caras asignadas es
$$
  \frac1X\sum_{n\text{ asignado en h}}\sum_{l\mid d}1_{\{l\text{ del lote}\}}
                    \ll h\sum_{l\text{ del lote}}1/l .             \tag{5}
$$
En el lote $T\le\log l<2T$ para $T=W,2W,\ldots$ el lado derecho es $O(hT/W)$ por Mertens sobre los primos entre $e^W$ y $e^{2T}$. Para uno solo, $l=1$, basta uno por disjunción. Para cada l usado y cada función de denominador alto l y soportes bajos de peso hasta $2D$, la norma cuadrática aritmética es a lo sumo dos veces la de Haar. En efecto $X/l\ge e^h$ y se aplica la misma matriz de Gram de [varios §3](varios.md) con $Z=\exp(2D)$ y el residuo módulo l fijado.

## 4. Coste de los términos

Para $T\ge W$ como en (5), por (2) la energía de f en ese lote es $\ll T^{-1-\delta}$. En el orden cero el multiplicador es de módulo a lo sumo uno. Usar Cauchy sobre puntos y l junto con (5) y la transferencia recién probada. El coste es
$$
                    \ll (h/W)^{1/2} T^{-\delta/2}.                \tag{6}
$$
Para cada orden positivo k el mismo argumento sobre punto, l y subconjunto de J da la misma cota con factor adicional $2^{-k}$. En detalle, los términos sólo usan soportes bajos entre $D/2$ y $D+\max w(J)\le2D$. El factor de Cauchy del punto y l se multiplica por $(\max A_J^k/k!)^{1/2}$ y el de la energía por
$$
             (16/D)^k(k!)^{6/5}((2D)^k/k!)^{3/4}
$$
por escalas (3), cuya prueba no cambia al reemplazar el 1 de $S+1$ por $\max w(J)$. El producto de ambos factores adicionales es $\le2^{-k}$ para R suficientemente grande. Para $l=1$ en esos órdenes positivos basta la cola de soportes bajos de peso $>D/2$ de §1 y el coste es $O(2^{-k} D^{-(1+\delta)/2})$.
Al sumar (6) en T y los costes en k se obtiene una cantidad sumable en h diádico, cuya cola tiende a cero con R.

Queda el orden cero para $l=1$. Reemplazarlo en **todos** los tramos por un mismo polinomio G, la proyección de f en bloques de todos los primos hasta peso $Y/20$. Los multiplicadores del término que queda y de G coinciden en todos los soportes de peso $\le W/2$ y son acotados por uno. La diferencia tiene norma en Haar $O(W^{-(1+\delta)/2})$ por §1. Sus denominadores son $\le e^{Y/20}$, también para el recorte en los bajos porque $D\le Y/100$. La misma comparación de Gram con $l=1$ da esta estimación bajo la medida aritmética. El coste del reemplazo sumado en h es por tanto $o_{R\to\infty}(1)$.

## 5. Conclusión

Si $\rho$ es la proporción asignada en los tramos de §3, por disjunción y Cauchy la contribución de G es a lo sumo
$$
       \sqrt\rho\,(1+o_X(1))\|G\|_2\le
                     (1+o_X(1))\sqrt{\rho\mu(U)} .
$$
Así $\rho\le\sqrt{\rho\mu(U)}+o_{R\to\infty}(1)+o_X(1)$. Para X suficientemente grande según M y R, todo acierto **activado** de módulo hasta M pertenece a los tramos de §3 y no fue descartado, pues (4) es automática para q fijo y h grande. Las posiciones excepcionales de $U_M$ anteriores a la activación no superan M. Por tanto fuera de las asignaciones sólo hay que añadir el descarte de §3, los aciertos de §2 fuera de $U_M$ y a lo sumo M enteros. Tomar primero X, luego M y finalmente R hacia infinito da la cota superior $\mu(U)$. La inferior es inmediata por prefijos finitos.

## 6. Refinamiento en el exponente uno

La condición (1) puede reemplazarse por
$$
                \mu(U\setminus U_m)
                 \ll\frac1{\log m\,(\log\log m)^{7+\epsilon}}
                        \quad(\epsilon>0,\ m\text{ grande}).       \tag{7}
$$
En §1 cortar en $\exp(T/(B\log T))$, B fijo suficientemente grande según la constante de espectro §2 para que el término exponencial sea $O(T^{-2})$. La cota (2) para T grande queda ahora
$$
                   \ll\frac{1}{T(\log T)^{6+\epsilon}}.
$$
En (3) los costes en T diádico se reemplazan por $O_R((\log T)^{-3-\epsilon/2})$, sumables, y el lote $d>X^{1/2}$ da $o_{M,R}(1)$. En §3 usar $W=h/(B_1\log^2 h)$ con $B_1$ fijo suficientemente grande, conservando $A=100$ en (4). La misma estimación de los descartes es válida. Ahora $A_J^2\le25 A^2 h/B_1$ y $w(J)\le4A h/(B_1\log h)$, así que el factor $2^{-k}$ de §4 se mantiene para $B_1$ suficientemente grande.

La nueva (6) se acota por
$$
                O\big((\log h)(\log T)^{-3-\epsilon/2}\big).
$$
Sumada por T diádico desde W cuesta $O((\log h)^{-1-\epsilon/2})$, sumable en h diádico. Los términos de $l=1$ conservan una potencia de ahorro en h por las nuevas colas, tanto para k positivo como para reemplazar el término de orden cero por G. Así el argumento de §5 sigue aplicando.
