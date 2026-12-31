# Quitar las reservas sin perder la expansión

31 de diciembre UTC. [Problema 635 y antecedentes](frontera.md). Extendemos el [argumento del mínimo](minimo.md) a una familia con un número arbitrario de últimos múltiplos señalados. Las reservas de primos grandes y sus intervalos aparecen en [López Sanz, interior](https://github.com/llopez-s/erdos-635-odd-neighborhoods/blob/930e1c5a66bd05f5890500f58fb80bdd2bece1bb/interior.tex). Aquí se permiten intersecciones con esas reservas. La elección de otro paso y de la progresión donde se cuenta depende de la factorización del cociente.

**Proposición.** Sea $t\ge2$ fijo, $T=\operatorname{mcm}(1,\ldots,t-1)$, $P=\sqrt N$. Para N suficientemente grande en función de t sea $S\cup R$ un conjunto independiente de pares en $[1,N]$, con las definiciones de [mínimo](minimo.md). Descomponer $Y=Fw$ en parte diádica F y parte impar w.

* En S exigir $w\ge TP$ y todas las potencias de primo impar que dividen a w a lo sumo P.
* En R exigir $y=Ap$ con A potencia de dos a lo sumo $N^{1/50}$, p primo impar y $N-y<p$.

Entonces $S\cup R$ se puede inyectar por aristas en su vecindario impar. El exponente no pretende ser óptimo.

## 1. Pérdidas al quitar las reservas

Para cada y de R reservar su vecino $z=(A-1)p$ en el conjunto B. Se tiene $p>N/(A+1)>N^{0.97}$ y
$$
         \frac{A-1}{A+1}N<z\le\frac{A-1}{A}N .
$$
Los intervalos de A y $2A$ están separados por $N/(A(2A+1))$, de modo que las reservas son distintas. Si ampliamos cada intervalo por $3N^{0.7}$ en ambas direcciones, los intervalos ampliados siguen disjuntos y contenidos en $[N/4,N]$.

Poner $V=\Gamma_N(S)\setminus B$. Para cada potencia de primo impar $d=\ell^i\ge t$ que divide algún elemento de S (así $d\le P$), contar los múltiplos de d en V. Antes de quitar B, los pasos ordinarios $Y\pm d$ en rango desde $Y\in S_d$ son distintos y falta a lo sumo un signo. En ese caso añadir $x-w(x)$ para el mínimo $x\in S_d$, inferior a todos los ordinarios pues $w(x)\ge P>d$. En efecto si $d=P$ el último múltiplo sería $N=d^2$ impar y no puede faltar un signo superior de un par.

Esta marca inferior nunca pertenece a B. En efecto $x-w(x)=(D(x)-1)w(x)$, con $D(x)\le P<p$ y $p\nmid w(x)$. Partimos de $2|S_d|$ vecinos y toda pérdida al quitar B proviene de un paso ordinario.

Por cada pérdida cargar a Y el peso $\log\ell$. Como $Y\pm d=(A-1)p$ y $d\le P<p$ se tiene
$$
           d\mid A-1,\qquad \gcd(Y,A-1)=d .
$$
En efecto $(A-1)/d$ es coprimo con $Y/d$. En el mismo Y todas las pérdidas tienen el mismo A y el mismo d, a lo sumo una por signo, con peso por signo a lo sumo $(\log N)/50$. Si se pierden ambos signos, $A-1\mid2d$ y por imparidad $A-1=d$. Entonces $Y/d-1$ y $Y/d+1$ son primos grandes, de modo que $3\mid Y/d$.

## 2. Reponer los pasos de los puntos de gran parte diádica

Considerar los Y con alguna pérdida y $F>N^{2/5}$. Se tiene $Y\ge N/4$, $w<N^{3/5}$ y $w=db$ con $b\ge P/d\ge N^{0.48}$. Los desplazamientos siguientes quedan en $[1,N]$ dentro del mismo intervalo ampliado, pues desde la reserva original se recorre menos de $2N^{0.7}$. Produciremos por cada pérdida un múltiplo adicional en V o un cargo de igual peso en un punto de parte diádica a lo sumo $N^{2/5}$.

**Caso b compuesto.** Sea h el menor primo de b. Usar $Y\pm hd$, todavía múltiplos de d, con $hd\le N^{0.32}$. Al menos uno de estos dos nuevos vecinos escapa de B. En caso contrario $(A-1)/d$ divide a $2h$, y por tanto a h. Como $h\mid Y/d$, la coprimalidad obliga a $A-1=d$. En ese caso $Y/d\pm h$ son múltiplos de h mayores que h, por lo que tampoco podrían ser primos. Si faltan dos signos ordinarios ya sabemos que $A-1=d$ y los dos nuevos vecinos escapan por esta misma razón. Usar tantos signos distintos como pérdidas.

En la cuenta de d ninguno de los nuevos vecinos puede ser la marca del mínimo, ya que $hd<P\le w(x)$. Si ya fue contado por un paso ordinario desde un punto $Y'$ de S, entonces
$$
                  0<|Y'-Y|\le (h+1)d<N^{2/5}.
$$
Así $D(Y')\le |Y'-Y|$ porque ambos factores diádicos son potencias de dos y $D(Y)>N^{2/5}$. Trasladar el cargo a $Y'$. Si no, contar un múltiplo adicional de d. Los candidatos son distintos en la cuenta de d, pues dos Y distintos con $F>N^{2/5}$ están separados más que $2N^{0.32}$.

**Caso b primo.** Aquí sólo cabe una pérdida, pues dos obligarían a $3\mid b$. Usar el vecino $Y+w=(F+1)db$ en la cuenta de la potencia prima b, admisible pues $t\le b\le P$. No puede ser reserva, ya que el primo b tendría que dividir a $A-1$ o igualar a p. Tampoco es la marca del mínimo en la cuenta de b, pues está por encima de Y. Si está ya contado por un paso ordinario desde $Y'\in S_b$ se tiene
$$
                    Y'=Y+(d\pm1)b .
$$
Como b es impar y $1<d\le N^{1/50}$, resulta $D(Y')\le d+1<N^{2/5}$, y se traslada el cargo a $Y'$. En otro caso añadir un múltiplo de b, de peso $\log b\ge\log\ell$. Los candidatos en la cuenta de un mismo b son distintos. Dividiendo entre b, dos centros diferentes $Y/b=Fd$ están separados por más de $N^{2/5}$ y se han movido a lo sumo $N^{1/50}$. Esta cuenta nunca es una de las usadas para el caso compuesto pues $b>N^{1/50}$.

## 3. Presupuesto de los puntos restantes

Un punto $Y'$ que tenga algún cargo, inicial o trasladado, tiene $Y'\ge N/4$ y está en un único intervalo ampliado. Hay a lo sumo dos cargos iniciales. En el caso compuesto los movimientos que acaban allí provienen del mismo Y por la separación usada arriba ($2(h+1)d<N^{2/5}$), y hay a lo sumo dos. En el caso primo cada b divide a $Y'$, por lo que hay a lo sumo dos valores de b ($b\ge N^{0.48}$). Por cada b hay a lo sumo dos cargos, correspondientes a los dos pasos ordinarios desde $Y'$, pues los candidatos eran distintos. En total los cargos que deben pagarse en $Y'$ cuestan a lo sumo $8(\log N)/50$. Para $D(Y')\le N^{2/5}$ se tiene
$$
      2\log\frac{w(Y')}{TP}\ \ge\ \frac{\log N}5-2\log(4T)
                \ \ge\ \frac{8\log N}{50}.
$$

En detalle, sumar $\log\ell$ por múltiplo de cada $d=\ell^i$ en V. Cada vecino aporta a lo sumo $\log N$. El recuento inicial antes de las pérdidas da al menos $2\sum_{Y\in S}\log(w(Y)/T)$, como en [mínimo §2](minimo.md). Los múltiplos adicionales compensan los cargos correspondientes, y los cargos restantes cuestan a lo sumo $\sum_{Y\in S}2\log(w(Y)/(TP))$, con cada sumando no negativo. Por tanto $|V|\ge |S|$. Lo mismo vale para todo subconjunto de S con las mismas reservas. Por Hall basta unir ese emparejamiento con las aristas reservadas para R.

El argumento aún requiere la separación de las bandas ampliadas y las hipótesis de S. En particular no muestra que una obstrucción mínima esté confinada a un conjunto finito en función de t.
