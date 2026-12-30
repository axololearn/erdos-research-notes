# Cuándo se puede exigir un orden favorable en cada pareja de aristas

29 de diciembre de 2026 UTC. Candidata de IA para [Erdős 778(iii)](frontera2.md), sin revisión humana ni formalización. Se usa el juego auxiliar de [ofertas](ofertas.md) sólo para contrastar un tipo de certificado en el juego alterno.

## 1. La restricción

En el juego ordinario sobre $K_n$ se alternan aristas rojas y azules, empezando por roja. Poner $x_i=d_R(i)-d_B(i)$ en cada prefijo y $F(x)=\max_i x_i+\min_i x_i$. Una victoria de Alice equivale a $F>0$ al final. Escribir $s_n=\sqrt{n\ln n}$.

Tras un prefijo arbitrario, fijar el color del siguiente turno según la alternancia y agrupar los turnos restantes en bloques de dos, con un posible turno suelto al final. Considerar una familia de continuaciones parciales delimitadas por bloques completos, incluyendo la continuación vacía, con las dos condiciones siguientes.

1. En cada continuación de la familia con dos o más aristas libres, para **toda pareja no ordenada** de aristas libres hay un orden que, al jugarlas como bloque con los colores correspondientes, deja otra continuación de la familia.
2. En cada continuación de la familia con cero o una arista libre, el resultado final, incluyendo el turno suelto si hace falta, satisface $F\le0$.

Esto es una propiedad del árbol de posibilidades, con memoria del historial si se desea. La familia entera puede depender del prefijo. Un ejemplo sería el subnivel de un potencial que no aumenta en alguno de los dos órdenes de cada pareja y certifica el resultado final. Los coeficientes y la regla de actualización podrían recalcularse según se desarrolle la partida, siempre que se mantengan las dos propiedades.

Si toca a Bob al comenzar el bloque, un caso particular es una demostración que asigna precios reales $p(e)$ a todas las aristas libres en cada historial admitido. Supone que para **cualesquiera** e y f distintas se conserva la condición tras azul e y roja f siempre que $p(e)\ge p(f)$. Bastaría incluso una desigualdad
$$
 \Phi(\text{azul }e,\text{ roja }f)-\Phi(\text{antes})\le p(f)-p(e)
$$
para todo par ordenado, con la condición final en el subnivel inicial. En este ejemplo Bob sí puede jugar primero una arista de precio máximo. La condición 1 por sí sola no garantiza que exista una única arista que sirva contra todas las respuestas.

**Teorema.** Hay una estrategia inicial de Alice que, para n suficientemente grande y cualquiera que sea el juego de Bob, impide que exista tal familia tras **cada** uno de los prefijos de a lo sumo
$$
                          10^{-7} n s_n
$$
aristas, incluso el prefijo vacío. En particular tampoco existe el certificado por precios de ese tipo si la posición en que Bob quiere empezarlo se elige en función del historial dentro del plazo.

La restricción es esencial. No se excluye una prueba que sólo compruebe la continuación para una arista azul especialmente elegida frente a todas las respuestas rojas. Tampoco se afirma que una oferta en el juego auxiliar sea una jugada legal de Alice en el juego original.

## 2. La fase alterna

Alice puede garantizar durante todos esos prefijos
$$
                             \min_i x_i\ge -s_n/20.             \tag{1}
$$
Promover un vértice de modo permanente tan pronto como se hayan coloreado $r=\lfloor10^{-4}n\rfloor$ aristas incidentes, de cualquier color. En todos los instantes el número de promovidos es a lo sumo
$$
                      K=2\cdot10^{-7} n s_n/r\le0.003s_n
$$
para n grande. Un vértice se clasifica según su estado **antes** de la arista en cuestión.

Alice toma cualquier arista roja inicial. Tras una azul con exactamente un extremo promovido i, juega una roja con extremo i si es posible. Si no lo es, o si la azul tenía dos promovidos, toma una roja arbitraria. Una vez promovido, cada vértice puede así perder a lo sumo $K+1$ adicionales frente a su saldo al promoverse. En efecto, hay a lo sumo K incidencias azules con otro ya promovido. Las demás azules que lo tocan se compensan inmediatamente, con a lo sumo una excepción por encontrarnos justo antes de la respuesta o haberse agotado sus aristas.

Considerar aparte la subsucesión de azules sin extremos promovidos. Por cada una, la roja siguiente de Alice se elige entre las aristas todavía libres sin extremos promovidos, ahora actualizando las promociones. Si no hay ninguna, ya no habrá otra azul en la subsucesión y se puede jugar arbitrariamente. Durante el plazo del teorema siempre sobran tales aristas porque se han tocado $o(n^2)$ aristas y promovido $o(n)$ vértices.

En esta subsucesión y sus respuestas mantener por vértice un saldo y de azul menos rojo y un número c de incidencias, ambos inicialmente cero. Las demás aristas no entran en estas variables. Usar el peso
$$
            w_i=\exp(\lambda y_i-c_i\ln\cosh\lambda),\qquad
                   \lambda=\sqrt{2\ln n/r}.
$$
Alice elige para cada respuesta de la subsucesión una arista de suma máxima de pesos. Agrupar entonces esa respuesta con la **siguiente** azul de la subsucesión. Toda azul así posterior estaba disponible en la elección roja, pues el conjunto de aristas elegibles sólo decrece. Los extremos comunes ven su peso disminuir o quedar igual. En los restantes extremos los dos factores $e^{\lambda}/\cosh\lambda$ y $e^{-\lambda}/\cosh\lambda$ suman dos, y la roja tenía suma de pesos al menos la azul una vez quitados los comunes. Así en cada bloque rojo-azul no aumenta la suma. Entre ambos turnos internos, la roja sólo disminuye pesos. La primera azul de la subsucesión eleva la suma inicial n a lo sumo a $n+2$.

Se sigue que en todo el plazo, como $c_i\le r$,
$$
 y_i\le\lambda^{-1}(\ln(n+2)+r\lambda^2/2)
               \le (1+o(1))\sqrt{2r\ln n}.
$$
Antes de la promoción y hasta incluir la arista que la causa, las azules que tocan a i no incluidas en y tienen un extremo ya promovido distinto de i. Son a lo sumo K, por simplicidad. Ignorar las rojas adicionales sólo empeora la estimación. Sumando los dos tramos, el saldo nunca cae por debajo de $-(1+o(1))\sqrt{2r\ln n}-2K-1$, lo que prueba (1).

La elección de pesos emplea la misma identidad de discrepancia que en [Alon, Krivelevich, Spencer y Szabó, segunda prueba del teorema 1](https://www.math.tau.ac.il/~krivelev/discrep.pdf#page=5). Aquí se aplica a un subgrafo que pierde vértices por promoción y se usa una sola dirección de la discrepancia.

## 3. Ofertas en cualquier resto denso

El siguiente hecho no presupone el juego de la sección 2. En un grafo sobre n vértices que carezca de $o(n^2)$ de las aristas de $K_n$, el oferente puede presentar parejas de aristas libres para que, al elegir el rival en cada pareja cuál es roja y cuál azul, los saldos **de estas aristas** satisfagan
$$
                  \max_i x_i\ge (1-o(1))s_n,\qquad
                  \min_i x_i\ge -O(\sqrt n).                  \tag{2}
$$
Si queda una suelta sirve cualquiera de sus dos colores. Los errores son uniformes si el número de ausencias tiene una cota uniforme $o(n^2)$.

Sean m las ausencias, $b=\lfloor n/\ln n\rfloor$ y $M=\lceil\sqrt{m+1}\rceil$. A lo sumo $2m/M=o(n)$ vértices tienen más de M ausencias, así que elegir b candidatos con a lo sumo M cada uno. Usar los demás como posibles centros. Dejar $D=\lceil\sqrt{Mn}\rceil$ centros sin usar y recorrer
$$
                     r=n-b-D=(1-o(1))n
$$
centros distintos, escogidos en el curso del juego. Al comienzo de cada etapa, un centro uniforme entre los todavía no usados tiene probabilidad de a lo sumo $\delta=M/D=o(1)$ de carecer de la arista hacia cualquier candidato dado. Una arista a un centro no usado, si pertenece al grafo, está libre porque sólo se han hecho ofertas entre candidatos y centros ya elegidos.

Poner $\rho=1-\delta$ y
$$
 H=\left\lceil(1-(\ln n)^{-1/4})\sqrt{\rho r\ln n}\right\rceil,
 \qquad L=\left\lceil6\sqrt{n}\right\rceil .
$$
Para el paseo con probabilidad $\rho/2$ de cada uno de los incrementos uno y menos uno, y probabilidad $\delta$ de cero, definir $p_t(x)$ como la probabilidad de llegar a H antes que a $-L$ y en a lo sumo t pasos desde x. Ya en la frontera respectiva se toma uno o cero. La función es no decreciente en t. Los candidatos se paran al alcanzar alguna barrera y el saldo de fase empieza en cero.

Con t etapas pendientes y para cada posible siguiente centro, agrupar a los candidatos activos que tienen arista hacia él según su saldo. Ofrecer por parejas sus aristas a ese centro, dejando a lo sumo un candidato por nivel sin usar, además de los que carecían de arista. Cada pareja cambia los dos saldos iguales en uno mayor y uno menor y el centro recibe cero. Comparando con dejar quietos a todos y sólo reducir el tiempo a $t-1$, el aporte adicional **por candidato utilizado**, calculado como promedio de su pareja, es
$$
 G_t(x)=\tfrac12(p_{t-1}(x+1)+p_{t-1}(x-1))-p_{t-1}(x)
       =\frac{p_t(x)-p_{t-1}(x)}{\rho}\ge0 .
$$
Si se promedia sobre el centro elegido, cada candidato activo tiene arista con probabilidad al menos $\rho$. Descontando un resto de a lo sumo uno por nivel, el aporte extra esperado es al menos
$$
    \sum_{\text{activos }i}\rho G_t(x_i)
                      -\sum_{-L<x<H}G_t(x).
$$
El primer término paga exactamente la reducción del tiempo. Elegir un centro que alcance al menos esa media, sin necesitar predicción alguna de los colores. Sumando en t la pérdida es a lo sumo $(H+L-1)/\rho$ por telescopado. Al final se han alcanzado al menos
$$
                      b p_r(0)-(H+L-1)/\rho                   \tag{3}
$$
éxitos en la barrera superior.

Para comprobar la positividad usar la misma inclinación que en [ofertas, §3](ofertas.md#3-positividad-de-2). La función logarítmica generadora es ahora $\psi(\lambda)=\ln(1-\rho+\rho\cosh\lambda)=\rho\lambda^2/2+O(\lambda^4)$, con errores uniformes para $\rho\in[1/2,1]$. Elegir media inclinada $\mu=(H+10\sqrt n)/r$ y parámetro $\lambda=\mu/\rho+O(\mu^3)$. La varianza inclinada es a lo sumo dos. La suma centrada permanece en módulo por debajo de $5\sqrt n$ durante todo el paseo con probabilidad al menos $1-2/25$ por la desigualdad maximal. En ese caso la trayectoria llega arriba sin alcanzar abajo y termina a lo sumo en $H+15\sqrt n$. Volver a la ley original da
$$
 \ln p_r(0)\ge -H^2/(2\rho r)-O(\sqrt{\ln n})
            \ge -\tfrac12\ln n+(\ln n)^{3/4}-O(\sqrt{\ln n}).
$$
Por tanto (3) es positiva para n grande. Los centros no cambiaron de saldo. Acabar con el [lema de equilibrio en grafos arbitrarios](ofertas.md#4-finalización-simultánea-de-todos-los-grados) para $q=1$, que permite cualquier color en el resto de una arista. Las modificaciones finales son $O(\sqrt n)$ en módulo y se obtiene (2).

## 4. Contradicción y alcance

Tras cualquier prefijo considerado en el teorema hay $o(n^2)$ ausencias en el grafo de aristas pendientes. Si existiese la familia de la sección 1, ejecutar el proceso de ofertas de la sección 3. Para cada oferta, escoger como reparto de colores el que corresponde a un orden permitido por la familia y continuar desde ese historial. Toda jugada del bloque respeta entonces la alternancia. El proceso admite ambos colores para una posible arista suelta. Por (1) y (2) la terminación real cumple
$$
                     F\ge(9/10-o(1))s_n>0 ,
$$
en contradicción con la condición 2.

La prueba de la sección 3 obliga además, en ausencia de prefijo, a un margen de grado de al menos $(1/2-o(1))s_n$ en el juego de ofertas. El límite de [constante](constante.md) confirma la escala en ese juego auxiliar. Una defensa ganadora de Bob en el juego alterno puede requerir elegir una arista entre todas las disponibles antes de ver la respuesta roja, sin satisfacer la comparación para las demás parejas. No hay aquí veredicto sobre esa defensa general.
