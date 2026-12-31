# Predicción en un corte elegido al ver los factores menores

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). El objetivo de esta nota es que no se pierda la suma de los errores al probar muchos cortes de [información](informacion.md). Da una aplicación a reglas crecientes con anticipación que también puede crecer.

## 1. Condición de parada

Se mantiene la notación $\mathcal Q,U,U_m,\tau_m$ de [información](informacion.md). Supongamos que se dispone de un procedimiento sobre los órdenes de divisibilidad de un módulo q en los primos sucesivos. En cada corte entero m podemos decidir parar en función de los órdenes hasta m, incluido m si es primo. Una vez que para, escribe una lista de a lo sumo A candidatos al residuo de la clase de q sobre $b=q_{\le m}$, usando sólo esos mismos datos. Requerimos que la lista contenga el valor correcto si $q\in\mathcal Q$ y el procedimiento para. Se permite una lista vacía para datos imposibles.

Para cada entero $m_0$ suficientemente grande se admite un procedimiento distinto con cortes $m\ge m_0$ y el mismo A. La condición probabilística es que pare casi seguramente para la sucesión de órdenes independientes de un punto uniforme de Haar. No se controla su tiempo medio.

Entonces para cada K fijo los enteros cuyo primer borrado se produce en un módulo q con $q\le n\le Kq$ tienen densidad logarítmica cero.

## 2. Prueba

Fijar $m_0$ y detener el experimento como máximo en un corte L suficientemente grande para que la probabilidad de que no haya parado sea menor que $\delta>0$. Tratar los que no pararon como excepciones. Para un módulo $q\le X$ el suceso de órdenes exactos de q en todos los primos hasta X tiene medida $\gg1/(q H_X)$. Estos sucesos son disjuntos para q distintos. Para $X\ge L$ esto acota el peso armónico normalizado de los testigos excepcionales por $O_K(\delta)$. Podemos exigir asimismo que la parte de q en los primos hasta L divida
$$
                  M_L=\prod_{p\le L}p^{\lfloor\log_p Z\rfloor}
$$
para Z fijo suficientemente grande una vez elegido L. Por la misma comparación se pierde a lo sumo $O_K(L/Z)$, que hacemos menor que $\delta$. Usar $M_m$ con ese mismo Z en cada corte m. Omitir los $n\le KL$ con coste $o_X(1)$. En los restantes el módulo q supera L y el extremo n no está en $U_L$.

Para los datos $(m,b,a)$ de cada punto retenido, llamar $p_{m,b,a}$ a su peso total como en [información](informacion.md). El cálculo de (3) de esa nota da
$$
                p_{m,b,a}\ll_K v_{m,b} w_m(D_{m,b,a}),             \tag{1}
$$
con $v_{m,b}=b^{-1}\prod_{p\le m}(1-1/p)$ y $w_m$ la ley de órdenes de los restantes primos hasta X. Se usan sólo los d realmente observados para esos datos. La propiedad de parada implica que los sucesos de órdenes exactos que paran en m con parte baja b son disjuntos en el espacio común. Por tanto
$$
                      \sum_{m,b,a:p_{m,b,a}>0} v_{m,b}\le A.        \tag{2}
$$

Para el otro factor de Cauchy consideremos
$$
                 Z_m(y)=\mathbb E(1_{U\setminus U_{m_0}}
                                                   \mid y\bmod M_m).
$$
En cada punto retenido n con datos $m,b,a$ se cumple $w_m(D_{m,b,a})\le Z_m(n)$. En efecto la fibra de n está fuera de $U_{m_0}$ y las clases observadas para esos datos prescriben en ella sólo condiciones con primos mayores que m. Basta comprimirlas en esos primos, como en la demostración de (4) de información.

La esperanza uniforme de $\max_{m_0\le m\le L} Z_m$ es a lo sumo $2\sqrt{\tau_{m_0}}$. Para verlo, para cualquier $u>0$ separar por el primer m con $Z_m\ge u$. Cada parte es una unión de fibras módulo $M_m$, por lo que al sumarlas la masa de la unión es a lo sumo $\tau_{m_0}/u$. Usar $u=\sqrt{\tau_{m_0}}$ y tratar aparte la masa nula. La misma cota con $o_X(1)$ vale para la esperanza armónica sobre $n\le X$ por ser periódico de período fijo $M_L$. En particular, por (1),
$$
                 \sum_{m,b,a}\frac{p_{m,b,a}^2}{v_{m,b}}
                    \ll_K 2\sqrt{\tau_{m_0}}+o_X(1).
$$
Cauchy con (2) da para el límite superior del peso de todos los primeros borrados considerados una cota $O_K(\delta+\sqrt A\,\tau_{m_0}^{1/4})$. Primero se hace $\delta$ arbitrario, después $m_0$ tiende a infinito. La prueba sólo necesita que el coste de listas de (2) sea uniformemente acotado, aunque su tamaño máximo no lo sea.

## 3. Una aplicación sin restricción de memoria hacia atrás

Sea F creciente con $F(p)\ge p$. Para cada potencia $p^e$ que aparezca en q la prescripción módulo $p^e$ puede depender arbitrariamente de **todos** los factores de q hasta $F(p)$, con sus exponentes completos. Basta que coincidan las prescripciones si esas partes de dos módulos coinciden. Si hay tramos disjuntos $(u_j,F(u_j)]$ con $u_j\to\infty$ y
$$
                     \sum_j\frac{\log u_j}{\log F(u_j)}=\infty,     \tag{3}
$$
se obtiene la conclusión de §1. En efecto, en el primer tramo sin divisores primos de q, parar en $m=\lfloor F(u_j)\rfloor$. Desde b se conocen entonces todas las decisiones en sus factores porque no queda ningún primo de b por encima de $u_j$. Se puede escribir una sola clase. Si no hay continuación en la lista de módulos se escribe lista vacía. En la ley de los órdenes los sucesos de tramos vacíos son independientes y la probabilidad de cada uno es comparable al término de (3) por Mertens. El producto de las probabilidades de no parar tiende a cero, también empezando en cualquier cola de los tramos.

En particular se permite
$$
                          F(p)=p^{C\log\log p}
$$
para p grande y cualquier C positivo fijo. Tomar $u_j=\exp(\exp(3j\log j))$ para j grande. El incremento de $\log\log u_j$ al siguiente j supera $\log(C\log\log u_j)$, lo que da disjunción, y los sumandos de (3) son $1/(3Cj\log j)$. Modificar F en un prefijo para que sea creciente y domine al argumento no afecta a la conclusión.

El resultado es sobre primeros borrados de cociente acotado. No se ha demostrado aquí que las elecciones capaces de mirar hasta $F(p)$ den densidad logarítmica para todos los cocientes.

## 4. Tramos solapados con punto inicial marcado

Una condición suficiente más amplia, que no pierde un factor por disjunción de tramos, es
$$
            \sum_{p\ \mathrm{primo}}\frac{\log p}{p\log F(p)}
                                      =\infty .                     \tag{4}
$$
Para cada p probar en $m=\lfloor F(p)\rfloor$ si p divide al módulo y no aparece ningún otro primo en $(p,F(p)]$. Si es así podemos hacer la misma predicción. Los ensayos se ordenan por m, con cualquier desempate. Su probabilidad es comparable al sumando de (4). Para dos primos $p<r$, si $r\le F(p)$ los éxitos son incompatibles. En el caso restante los ensayos son independientes. Por tanto la varianza del número de éxitos en cualquier tramo finito no supera la media. En cada cola la probabilidad de no ver ninguno se anula por Chebyshev, como se necesitaba. Si (4) converge, casi seguramente sólo hay un número finito de éxitos para **este ensayo** por la primera desigualdad de Borel–Cantelli. No se deduce un fallo del enunciado de §1 para tales F.

Como ejemplo se llega a
$$
               F(p)=p^{C\log\log p\,\log\log\log p}
$$
para p grande, incluso añadiendo al exponente factores de los logaritmos iterados siguientes hasta cualquier orden fijo, todos a potencia uno. En efecto la suma de los recíprocos en $j\le\log\log p<j+1$ tiende a uno por Mertens, y queda la serie de Bertrand divergente.

## 5. Cortes elegidos después de mirar todas las clases

La versión (7) de [información](informacion.md) admite incluso un máximo sobre los cortes y los testigos sin hipótesis de parada. Con $m_0\le L\le Z$ considere $m_0\le m\le L$ y testigos $m<q\le n\le X$ con $n\equiv a_q\bmod q$ y $n\notin U_m$. Entonces
$$
     \frac1{H_X}\sum_{n\le X}\frac1n
        \max_{m,q}\kappa_m(q_{\le m},a_q\bmod q_{\le m})
       \le 2\sqrt{\tau_{m_0}}+
              O\left(\frac{1+L\log Z}{H_X}+\frac{H_XL}{Z}\right),    \tag{5}
$$
con máximo vacío cero. Para probarlo descartar los n que tengan **algún** testigo con potencia de un primo hasta L mayor que Z, pagando el último término por la suma armónica recíproca. Los restantes testigos tienen $q_{\le m}\mid M_m$. Toda la unión de múltiplos que entra en $\kappa_m$ da una cota inferior para $Z_m(n)$ por la misma compresión en la fibra, pues ésta evita $U_{m_0}$. Tomar el máximo y aplicar §2, con la transferencia armónica al período $M_L$, da (5). En particular no se paga el número de cortes y se admiten todos los cocientes. Esta cota no garantiza que en cada n se pueda encontrar un corte con $\kappa_m$ grande.

## 6. Mejora cuantitativa y anticipaciones mixtas

El límite superior en §2 se mejora a $O_K(\delta+\sqrt{A\tau_{m_0}})$. En efecto, en los n con máximo de $Z_m$ a lo sumo u, repetir (1) sólo con los testigos en esa zona. Para cada par que aún aparezca se tiene $w_m(D_{m,b,a})\le u$, por lo que el coste conjunto es $O_K(Au)$ mediante (2). El resto cuesta a lo sumo $\tau_{m_0}/u+o_X(1)$ por la separación según el primer cruce. Usar $u=\sqrt{\tau_{m_0}/A}$ o pasar al límite si la masa es nula. Es suficiente incluso un presupuesto dependiente del inicio con $A_{m_0}\tau_{m_0}\to0$. También se puede mejorar $2\sqrt{\tau_{m_0}}$ en (5) a $\tau_{m_0}(1+\log(1/\tau_{m_0}))$ por integración de la cola, interpretando cero por continuidad.

El ensayo de §4 permite combinar memorias distintas en una misma clase. Supongamos que la cifra módulo $p^e$ recibe todos los factores menores y hasta $F(p)$ como antes, y además puede consultar los siguientes h factores primos mayores que p en la lista creciente de q, con multiplicidades indicadas a través de sus exponentes. Para la información que proviene de esta segunda consulta se exige que, al fijar la primera parte, los posibles valores resultantes de la cifra en $p^e$ sean a lo sumo B. Aquí h y B son constantes. Al parar en un tramo vacío como en §4 sólo los últimos h primos distintos presentes pueden tener su segunda consulta incompleta. Así basta una lista de $B^h$ residuos en la predicción. Se mantiene el resultado sobre primeros borrados.
