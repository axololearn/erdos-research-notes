# Máximo orden de una construcción por un único resto parabólico

31 diciembre UTC. [Frontera](retomar.md), [antecedente local](polinomio.md). El modelo de levantar un grafo parabólico a un intervalo, como en las construcciones de Sidon de Erdős y Turán, permite distintas elecciones de representante. Estudiamos el uso de una sola proyección para ordenar todas las marcas. Se permite cambiar de paso y omitir abscisas arbitrariamente. Aquí el módulo puede ser mucho menor que N.

**Resultado.** Fijar $C\ge2$. Sean P primo impar y $P/C\le B\le CP$ entero. Considerar enteros
$$
 X_i=B k_i+y_i,\qquad 0\le k_i<P,\qquad
 |y_i|\le CP,\qquad y_i\equiv a k_i^2+b k_i+c\pmod P
$$
para $0\le i\le m$, donde $P\nmid a$. Si los incrementos de X son enteros positivos estrictamente crecientes a lo sumo N, entonces
$$
                          m\ll_{C,\epsilon} N^{1/2+\epsilon}          \tag{1}
$$
para cada $\epsilon>0$. Los §§5–7 refuerzan (1) hasta $m\ll_C\sqrt N$. No se exige la unicidad de diferencias. El orden de potencia es óptimo, incluso con esa unicidad. Usar $X_i=2P i+i^2$ hasta $i\le\sqrt P$. Los huecos son crecientes y las diferencias recuperan primero el salto de índice por división por $2P$, luego la suma de índices.

Este límite es más pequeño que la [cota inferior de Davis](https://itsdavis.com/solved-conjectures/results/erdos-357-distinct-consecutive-sums/) para el problema general. Su construcción usa dos estructuras y no queda dentro de este resultado. Tampoco se deduce (1) para sublistas de una lista más larga si los incrementos al pasar a la sublista dejan de crecer.

## 1. Cambios de paso

Escribir $g_i=X_{i+1}-X_i$, $h_i=k_{i+1}-k_i$. Tenemos
$$
   |g_i-B h_i|\le 2CP,\qquad
   g_i\equiv (B+b+2ak_i)h_i+a h_i^2\pmod P .
$$
Los h negativos son acotados en módulo y las bajadas en h o los cambios entre g en un intervalo de longitud $O(P)$ sólo recorren un número acotado de unidades, con constantes según C.

En cualquier intervalo de valores de g de longitud $O(P)$ sólo hay $O(1)$ pasos posibles. Sea H uno más que el máximo de sus módulos. Hay $O(H\log(2P))$ cambios de paso dentro del intervalo. En efecto para un cambio $h=h_i$ a $h'=h_{i+1}$ vale
$$
       h(g_{i+1}-g_i)+(h-h')g_i\equiv a hh'(h+h')\pmod P .          \tag{2}
$$
El lado izquierdo, al descontar $(h-h')$ veces el inicio del intervalo, tiene magnitud $O(HP)$, lo que por sí solo no basta. Los saltos en g de tamaño al menos $P/H$ consumen en total $O(H)$ casos por monotonía. Para los restantes,
$$
           |g_i-z|\le H(g_{i+1}-g_i)
$$
con z una de $O(1)$ soluciones reales en el intervalo ampliado por P de $(h-h')z\equiv a hh'(h+h')\pmod P$. Aquí la congruencia real significa diferencia en $P\mathbb Z$. En cada anillo diádico de distancias $[D,2D)$ a z, con $D\ge1$, hay $O(H)$ casos por separación de sus inicios en cada uno de los dos intervalos. Más cerca hay a lo sumo tres por integridad de g. Esto prueba la cuenta.

## 2. Longitud de las rachas

Basta considerar P grande. Los pasos cero dan $O(1)$ casos pues $g_i$ es un múltiplo positivo de P acotado por $2CP$. Para cada h no nulo denotar por $d_h$ el representante de $2ah^2$ entre 1 y $P-1$ y poner $L_h=\sqrt{P/d_h}$. Dentro de una racha de g de paso h, los aumentos entre incrementos son al menos $d_h$. Además
$$
  \sum_{i\in I}(g_i-Bh)=y_{\max I+1}-y_{\min I}=O(P)
$$
para cualquier subintervalo I de la racha. La racha tiene pues longitud $O(L_h)$, aplicando la identidad por separado a los dos lados de $Bh$ y sumando la progresión aritmética mínima. En una franja unilateral de distancias $[D,2D)$ a $Bh$ su longitud es además $O(P/D)$.

Para cada uno de los $O(1)$ pasos pequeños, en particular si $|h|\le 10(C^2+1)$, basta cortar en los cambios de §1 sobre el intervalo $Bh+[-2CP,2CP]$. Su contribución es $O(\sqrt P\log(2P))$. Para h mayor los pasos son positivos en todo el intervalo. Fuera de $|g-Bh|\le B/4$ las rachas de h tienen longitud acotada en cada lado, dando $O(h\log(2P))$ casos. Dentro de ese intervalo central todos los pasos **distintos** de h tienen análogamente rachas de longitud acotada, por su distancia de al menos $3B/4$ a sus propios centros. Por §1 el número total de esos pasos es $O(h\log(2P))$.

## 3. Comparar dos rachas sucesivas del mismo paso

Fijar h grande como en §2, un lado del intervalo central y una franja de distancias $[D,2D)$ a $Bh$ con D potencia de dos, $D\ge1$. El propio centro cuesta a lo sumo un índice. En esta franja sea M el número de incrementos de paso h. Hay una cota inmediata
$$
                       M\ll D/d_h+h\log(2P),                      \tag{3}
$$
sumando la separación dentro de rachas y el número de cortes. Para otra cota, asignar cada racha excepto la última al intervalo desde su último índice i hasta el primer índice j de la siguiente racha de paso h, siempre en la franja. Los pasos intermedios no son h y por el apartado anterior la suma de $j-i$ es $O(h\log(2P))$.

* Si $g_j-g_i\ge P/h$ hay $O(Dh/P)$ tales casos. Cada racha cuesta $O(P/D)$.
* Si $j-i>K$ para cierto parámetro $K\ge1$ hay $O(h\log(2P)/K)$ casos. Se puede usar de nuevo $O(P/D)$.
* En los casos restantes,
$$
    h(g_j-g_i)\equiv d_h(k_j-k_i)\pmod P,\qquad 0<h(g_j-g_i)<P.
$$
Como $0<k_j-k_i\ll hK$, el lado izquierdo no supera el derecho sin reducir módulo P, y $g_j-g_i\ll Kd_h$. Si $Kd_h\ge P/(C_1 h)$ para cierta constante grande $C_1$ según C, (3) ya da $M\ll hK+h\log(2P)$. Si no, $g_{i+1}-g_i<P/h$ por elección de $C_1$. La comparación (2) muestra entonces que $g_i$ dista $O(h K d_h)$ de uno de los $O(1)$ centros z. Para cada intervalo alrededor de z, todas las rachas con fin allí salvo a lo sumo la primera están contenidas en él, por monotonía. La suma de sus longitudes es $O(h K+h\log(2P)+L_h)$ por la separación dentro de cada racha y el coste de la primera. Esto se conserva al sumar sobre los centros.

Contar la última racha por $O(L_h)$ y tomar $K=\max(1,\sqrt{P/D})$. Con ello
$$
        M\ll (h\sqrt{P/D}+h+L_h)\log(2P).
$$
Tomar el mínimo con (3) e interpolar con potencias $1/3$ y $2/3$ en los términos que contienen D. Sumando las franjas, el total de apariciones de h es
$$
       \ll (h+L_h+h^{2/3}L_h^{2/3})\log^2(2P).                    \tag{4}
$$

## 4. Suma sobre pasos

Si $N<P$, en §1 los pasos son acotados y basta considerar el intervalo $[1,N]$. Los anillos de distancia al centro z mayores que N aportan juntos $O(1)$ índices por el tamaño de los saltos. Los demás cuestan $O(\log(2N))$ cambios como allí. Si $P\le 2C N$, basta la estimación de §2. Si $P>2C N$ los incrementos son menores que $B/2$, y la longitud de una racha no nula es $O(1)$ por la identidad con y y la distancia de cada incremento a $Bh$. Esto da (1) en todo el primer caso.

Para $N\ge P$ tomar
$$
                      T=\min(P^{1/3},\, (1+2C)C N/P).
$$
Todos los h mayores que T, de existir, son mayores que $P^{1/3}$ y cada incremento correspondiente es $\gg P^{4/3}$ para P grande. Como $X_m-X_0\ll P^2$, cuestan $O(P^{2/3})=O(\sqrt N)$ en ese caso.

Para $1\le h\le T$ y $1\le U\le\sqrt P$ se tiene
$$
      \#\{h:L_h\ge U\}\ll_\epsilon P^\epsilon\sqrt P/U .
$$
En efecto si hay al menos dos tales h considerar las parejas $h>h'$ de ellos. Los enteros positivos $h^2-(h')^2$ son menores que P y tras multiplicar por $2a$ tienen residuos en $[-P/U^2,P/U^2]$. Hay $O(P/U^2)$ opciones para el entero y cada uno se factoriza en $(h-h')(h+h')$ de $O_\epsilon(P^{2\epsilon})$ maneras por la cota elemental de divisores. Extraer raíz cuadrada prueba la afirmación.

En particular $\sum_{h\le T}L_h\ll_\epsilon P^{1/2+\epsilon}$ por suma diádica y reajuste de $\epsilon$. Hölder da
$$
       \sum_{h\le T} h^{2/3}L_h^{2/3}
       \le \left(\sum_{h\le T}h^2\right)^{1/3}
            \left(\sum_{h\le T}L_h\right)^{2/3}
       \ll_\epsilon T P^{1/3+\epsilon}.
$$
Ahora $T^2\le T P^{1/3}$ y
$$
        T P^{1/3}\ll\min(P^{2/3},N/P^{2/3})\le\sqrt N .
$$
Se concluye (1) por (4) y §2, absorbiendo logaritmos en las potencias arbitrariamente pequeñas.

## 5. Quitar el logaritmo al contar cambios

Damos un refuerzo de (1) a $O_C(\sqrt N)$, sin factor de potencia ni logarítmico. En este apartado y §6 se mejora (4) a
$$
         \#\{i:h_i=h\}\ll h+L_h+h^{2/3}L_h^{2/3}                   \tag{5}
$$
para h grande de §2.

Primero se mejora $O(h\log(2P))$ a $O(h)$ en la cuenta de cambios dentro de $Bh+[-2CP,2CP]$. Sólo hay un número acotado de tipos de paso en este intervalo y todos son positivos. Fijar una constante entera J que sólo dependa de C. Hay $O_J(h)$ índices i para los que el paso f en i vuelve a aparecer en j con $2\le j-i\le J$, habiendo algún cambio entre i y j. En efecto para cada palabra de pasos posible la distancia $q=k_j-k_i$ está fijada, y
$$
                   g_j-g_i\equiv 2afq\pmod P .
$$
Hay $O(1)$ valores de esa diferencia positiva porque los g se hallan en un intervalo de longitud $O(P)$. Fijar su valor G. Si $G\ge P/h$, la suma de avances cuesta $O_J(P)$ por solapamiento a lo sumo J, lo que da la cuenta. Si es menor, por (2) el inicio de un cambio intermedio está a distancia $O(hG)$ de uno de $O(1)$ centros z. Se usa aquí que el paso en ese cambio está acotado por un múltiplo de h, de modo que basta ampliar el intervalo por un múltiplo fijo de P al elegir los centros. También $g_i$ cae en estos entornos y los intervalos $[g_i,g_j)$ de longitud G se solapan a lo sumo J veces. Resultan $O_J(h)$ inicios en total.

Para ver que estos regresos cortos bastan, partir el intervalo de g en $O_C(1)$ franjas de longitud a lo sumo $B/4$. En cada franja puede haber a lo sumo un tipo principal, cuyo centro está a distancia menor que $B/4$ de la franja. Todos los demás tienen rachas de longitud acotada por una constante $C_2$ por §2. Si no hay tipo principal, o en cualquier tramo que no lo contenga, cada subtramo de $J_0$ posiciones contiene dos rachas distintas del mismo tipo, tomando $J_0$ mayor que $C_2$ por el número de tipos. Así, dividiendo cada tramo maximal sin el tipo principal en piezas de $J_0$, la suma de longitudes de los tramos de longitud al menos $J_0$ es $O(h)$, por los regresos anteriores. Cada tramo más corto entre dos rachas de tipo principal produce un regreso del tipo principal a distancia a lo sumo $J_0+1$. Los dos posibles tramos cortos de los extremos cuestan $O(1)$. Esto prueba la mejora, usando $J=J_0+1$. En particular en el intervalo central de §2 el número de índices de pasos distintos de h baja a $O(h)$ también.

## 6. Un único corte para las rachas

Tomar
$$
              D_0=\max\{\sqrt{P d_h},(h^2 P d_h^2)^{1/3}\}.
$$
En el intervalo $|g-Bh|\le D_0$, recortado al intervalo central, (3) sin logaritmo da coste $O(h+L_h+h^{2/3}L_h^{2/3})$. Para cada lado exterior todavía en el central, partir las distancias mayores que $D_0$ en franjas $(D,2D]$ desde $D=D_0$ duplicando. En la demostración de §3, toda aparición de $L_h$ como coste de una racha separada puede sustituirse por $O(P/D)$. El número de avances de longitud mayor que K se acota ahora por $O(h/K)$. Por tanto el coste de una franja es
$$
             O(h\sqrt{P/D}+P/D),
$$
absorbiendo $O(h)$ pues $D\ll P$. La suma es geométrica y queda en el coste del intervalo inicial, ya que $P/D_0\le L_h$ y $h\sqrt{P/D_0}\le h^{2/3}L_h^{2/3}$. Incluyendo los casos fuera del intervalo central se obtiene (5).

## 7. El promedio sin la pérdida del divisor

Supongamos $N\ge P$ y usar el mismo T. Probaremos
$$
          \sum_{1\le h\le T}(L_h+h^{2/3}L_h^{2/3})\ll\sqrt{PT}.     \tag{6}
$$
Esto basta por §4, (5) y $T^2\le\sqrt{PT}$. Para los pasos pequeños el coste $O(\sqrt P\log(2P))$ del §2 se mejora a $O(\sqrt P)$ si $N\ge P$ o $P\le2CN$ por el argumento siguiente. Se puede tomar una sola franja de tamaño $O(P)$ con $O(1)$ pasos pequeños y cortarla como en §5. Los pasos de valor cero dan $O(1)$ índices y se pueden retirar cortando. Para los restantes no hace falta positividad de los pasos en §5, pues allí basta que G sea positivo. En particular los cambios son $O(1)$ y la afirmación se sigue de la cota de la racha. Cuando $P>2CN$ basta el argumento del §4 con su coste logarítmico en N.

Si en un conjunto de h se tiene $d_h=(b/q)h^2$ con $b/q$ racional positivo reducido, todos los h son múltiplos del menor entero positivo l tal que $q\mid l^2$, y $l\ge\sqrt q$. En ese conjunto
$$
 \sum L_h\ll\sqrt P\log(2T),\qquad
 \sum h^{2/3}L_h^{2/3}\le (T/l)(Pq/b)^{1/3}\le TP^{1/3}.
$$
Ambas cotas sirven para (6). Si $T\le P^{1/5}$, tal relación se cumple en el conjunto $d_h<P/T^2$ porque $h^2d_{h'}$ y $(h')^2d_h$ son congruentes y menores que P. El resto tiene $L_h\le T$, con coste $O(T^2+T^{7/3})$ admisible.

Resta $P^{1/5}<T\le P^{1/3}$. La suma de $L_h$ ya satisface (6) por §4. Los $d_h>T^2$ aportan al segundo sumando a lo sumo $TP^{1/3}$. Para $E=\{1\le h\le T:d_h\le T^2\}$ con $|E|<T^{.999}$ usar Hölder como antes, pero con $\sum_{h\in E} h^2\le T^{2.999}$. Se obtiene $O_\epsilon(T^{1-1/3000}P^{1/3+\epsilon})$, suficiente con $\epsilon=1/30000$.

Si $|E|\ge T^{.999}$ probamos la relación racional exacta sobre E. Escribir $\alpha=2a/P,\ \delta=T^2/P\le1/T$. Tomamos T suficientemente grande. Por los huecos consecutivos de E, al menos la mitad salvo una unidad son a lo sumo $3T^{.001}$. Hay algún $j\le T^{.002}$ positivo para el que $h,h+j\in E$ en al menos $T^{.996}$ posiciones h. Dos de estas posiciones difieren en algún entero $l\le T^{.005}$. Como
$$
                    \|\alpha(2jh+j^2)\|\le\delta
$$
para todas esas posiciones, resulta para $r=2jl\le T^{.008}$ que $r\alpha$ es un entero más $\eta$, con $|\eta|\le2\delta$. No se anula $\eta$ por primalidad y $r<P$.

En cada posición se cumple $\|\eta(2jh+j^2)\|\le r\delta$. Se recorren a lo sumo $O(1+|\eta|jT)\ll T^{.002}$ enteros próximos y en cada uno caben $O(1+r\delta/(j|\eta|))$ posiciones. Por tanto $|\eta|\ll T^{-.986}\delta$. Ahora para todo $h\in E$ vale $\|\eta h^2\|\le r\delta$. Hay al menos $T^{.998}$ tales h con $h\ge T^{.99}$. Los enteros próximos son $O(1+|\eta|T^2)\ll T^{.014}$ y en cada uno hay $O(1+r\delta/(|\eta|T^{.99}))$ posiciones. Se sigue $|\eta|\ll T^{-1.966}\delta$.

En consecuencia $r d_h$ y $P\eta h^2$ son congruentes módulo P, y son ambos de módulo $o(P)$, pues $r\delta=o(1)$ y $|\eta|T^2=o(1)$. Así $d_h=(P\eta/r)h^2$ en todo E, con coeficiente racional positivo. Esto acaba (6) y demuestra
$$
                             m\ll_C\sqrt N .
$$

## 8. Alcance de la comprobación formal

[Erdos.P357Return](../../lean/Erdos/P357Return.lean) trabaja sobre enteros. `step_of_marks` deriva la congruencia para el incremento, absorbiendo B en el coeficiente lineal. `change` y `revisit` eliminan la coordenada inicial en un cambio de paso o comparan dos incrementos del mismo paso. `unwrapped` pasa a una desigualdad desde una congruencia con un lado menor que P y otro no negativo. `bridge` lo aplica para acotar $h(f-g)$ por $d(l-k)$ entre pasos iguales. `proportional` deduce $rd=zh^2$ si la diferencia está estrictamente entre $-P$ y P y se conocen los residuos de d y z. Compilación y seis consultas de axiomas dan sólo los tres axiomas habituales. Los recuentos de regresos, los rangos, las estimaciones de densidad y la conclusión asintótica permanecen en papel.

[Lectura](../review-357-retorno.md) y [segunda comprobación](../review-357-diagonales.md).
