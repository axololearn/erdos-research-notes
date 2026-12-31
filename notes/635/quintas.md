# Reemplazos en la misma progresión y quintas potencias

31 de diciembre UTC. [Antecedentes](frontera.md) y [franja](franja.md).

**Teorema.** En [franja (1)](franja.md) se puede reservar hasta $A\le N^{.19}$. En particular, para $t\ge2$ fijo y N suficientemente grande en función de t, un conjunto independiente de pares $x\in[N/4,N]$ tiene inyección en su vecindario impar si

* $w(x)\ge W=N^{1/2-\delta}$ para todo x,
* cada vez que $w(x)=p$ sea primo y $N-x<p$, se tenga $x/p\le N^{.19}$.

Las definiciones de $\delta,L,B,T,G$ son las de [raíz](raiz.md), y [dos](dos.md) define $P(v)=G(v)-c(v)$ en términos de los cargos que se dejan en v. Conservamos la elección de la mayor potencia mala d por base prima y el coste $u(d)$ por todos los niveles de esa base. Primero se construyen los cargos provisionales, después se rectifican ciertos cargos en potencias puras, y por último se usan las capacidades resultantes. No se modifica el conjunto de vecinos V al rectificar.

## 1. Cargos provisionales

Mantener la notación de franja §1 con el nuevo límite sobre A. Ahora el primo de una reserva es mayor que $N^{.809}$. Ampliar los $I_A$ en $5N^{.60}$ por lado, lo cual todavía los deja disjuntos pues $N/(A(2A+1))\ge N^{.62}/3$. Las distancias de esos intervalos a N son mayores que $N^{.808}$. Las pérdidas son las de franja, con $r=\ell^i\mid A-1$ y centro $Y=F r b$, F diádico y b impar. El nuevo umbral para dejar el cargo en Y es $F\le N^{.40}$, salvo una excepción para pérdidas dobles.

Con $F>N^{.40}$ se cumple $N^{.309}\le b$ y $br<N^{.60}$. Para b compuesto usar como antes el menor primo h de b y los reemplazos $Y\pm rh$ en la cuenta de r. Ahora
$$
             h\le N^{.30},\qquad rh\le N^{.395}.
$$
Así los reemplazos son distintos en cada progresión, están en rango, escapan a las reservas en el número requerido y no se usan como marca del mínimo. La regla de traslados por colisión sigue siendo la misma, con $D(v)\le h+1$ en el receptor. Un único v puede recibir cargos compuestos desde **un solo Y**, aun considerando todos los r. En efecto todas las fuentes tienen la misma potencia de dos divisora superior a $N^{.40}$ y distan de v a lo sumo $2N^{.395}$. Una misma fuente tiene un solo r y no puede trasladar dos cargos a v pues $2rh>2r$.

Para b primo usar ambos $Y\pm rb$ en la cuenta de b como en franja, con la misma precaución si b es malo. Los factores de $(F\pm1)rb$ son menores que el primo de cualquier reserva, pues $F\le N/W$. Por cada b puede recibirse en un mismo v **a lo sumo un cargo**. Dos fuentes distintas tendrían cocientes $Y/b$ separados más de $N^{.40}$ mientras que cada uno difiere de $v/b$ a lo sumo en $N^{.19}+1$. Los dos signos de una misma fuente no pueden coincidir con los dos pasos ordinarios de v. Se sigue teniendo $D(v)\le r+1$. Además
$$
    v=b(Fr\pm r\pm1),\quad b>r,\qquad
                    \gcd(v,r)=1.                                  \tag{2}
$$

**Excepción para los dos signos perdidos.** Entonces $A-1=r$ y $3\mid b$. Si $N^{.305}<F\le N^{.40}$, usar ambos $Y\pm3r$ en la progresión de r. Escapan a las reservas porque $Y/r\pm3$ son múltiplos de tres mayores que tres y los intervalos ampliados son disjuntos. Nunca son ordinarios de r desde otro punto, pues éste distaría $2r$ o $4r$ de Y, contra independencia. Están separados de los reemplazos en la misma progresión de r porque todas las fuentes de esos reemplazos tienen $F>N^{.305}$ y los cocientes se desplazan a lo sumo $N^{.30}$. Tampoco es necesario sacrificar la marca inferior del mínimo pues $3r<W$. Para $F>N^{.40}$ la regla para b compuesto ya da estos mismos dos reemplazos.

En toda progresión $r\le N^{.19}$, además de los signos ordinarios en rango y los reemplazos libres se puede usar la marca del mínimo si falta un signo por truncamiento. El recuento de los pares libres en las progresiones b es el de franja. Los módulos mayores que $N^{.19}$ con déficit siguen teniendo mínimo de parte impar igual al módulo, último múltiplo en S y saturación. Los módulos de excedente de [potencias §2](potencias.md) no se tocan.

## 2. Rectificación en el último múltiplo de parte impar pura

En esta sección el punto $y=E p^j$ es el último múltiplo de una potencia mala máxima $d=p^j$ de su base, $p$ primo, E diádico, $j\ge2$. Suponer que tiene algún cargo provisional y que
$$
          .10<\alpha=\frac{\log p}L\le .19,\qquad \theta=j\alpha .
$$
Por localización $\theta>.808$, luego $j\ge5$ y $E<N^{.192}$. Todo cargo en y tiene que ser directo o compuesto, del único módulo posible $r=p$, pues $p^2>N^{.19}$ y las bases b de traslados primos son mayores que p. Además $p\mid A-1$, con el mismo A en todos los cargos a y. No hay dos cargos directos, porque exigirían $3\mid p^{j-1}$.

Afirmamos que se puede desviar un cargo de y si $j=5$, o si $j\ge6$ y hay dos cargos. Para ello interesan las marcas $y\pm p^2$ en la progresión de p. Ambas están en rango, pues $N-y>N^{.808}$. No son reservas por $p^2>N^{.19}$ y el tamaño del primo reservado. No son la marca inferior del mínimo pues $p^2<W$. Las dos están todavía en el intervalo ampliado del mismo A, ya que el cargo hacía que y distase del intervalo original a lo sumo $3N^{.60}$.

**Compatibilidad con los reemplazos de §1 para $j\ge6$ y dos cargos.** Entonces uno es compuesto. Hay una fuente de reemplazo en la cuenta de p que llegó al ordinario $y\pm p$. Si cualquiera de los dos candidatos $y\pm p^2$ se hubiera usado como reemplazo en la misma progresión, tendría que proceder de esa misma fuente. En efecto, aun incluyendo el caso excepcional del §1, las fuentes divididas por p distan entre sí más de $N^{.305}$ y difieren de $y/p$ en a lo sumo $N^{.30}+p+1$. Pero una fuente con dos pérdidas tendría $h=3$ y no habría colisión con ordinarios por independencia. De la fuente con una sola pérdida se usó únicamente el reemplazo que llegó a un ordinario de y.

**Compatibilidad para $j=5$.** Aquí se puede excluir simultáneamente el cargo compuesto a y y el uso de cualquiera de los dos candidatos como reemplazo de §1. Cualquiera de esos hechos daría, con F y h de una fuente en la cuenta de p,
$$
      E p^4=F b + n,\qquad n=\pm h\pm s,\qquad s\in\{1,p\}.        \tag{3}
$$
La excepción $N^{.305}<F\le N^{.40}$ utiliza $h=3$ y nunca transfiere cargos. Para el uso de un candidato como reemplazo necesitaría $A-1=p$ y
$$
                      E p^4=F b\pm3\pm p .
$$
Ahora $E>N^{.05}/4$ y $E<N^{.192}<F$, mientras que la parte diádica de $p\pm3=A-1\pm3$ es a lo sumo cuatro. Es imposible.

Para las demás fuentes $F>N^{.40}$. Escribir $m=(A-1)/p$, $a=(\log A)/L$. De (3) se sigue que $n=E u$ para un entero no nulo u, ya que $E\mid F$ y $F>E$. Como $h\le N^{(.60-\alpha)/2}$ y $E\ge N^{1-5\alpha}/4$,
$$
             |u|m^4\le 8N^{-.70+.5\alpha+4a}< A-1
$$
para N suficientemente grande. La última desigualdad usa $.5\alpha+3a\le .665$. Además $F/E>N^{.208}>A$. Multiplicando la congruencia $p^4\equiv u\bmod(F/E)$ por $m^4$ y reduciendo módulo A se obtiene $u m^4\equiv1\bmod A$. Luego $u=m=1$. Pero $p=A-1$ y la parte diádica de $p^4-1$ es $4A$, menor que $F/E$ para N grande. Esto excluye (3).

**El desvío.** Si una de las marcas $y\pm p^2$ está libre de ordinarios de p se utiliza como nuevo punto en esa cuenta y se retira un cargo de y. Si las dos son ordinarias, se tienen receptores
$$
             v_\pm=y\pm p^2+\tau_\pm p,\qquad \tau_\pm\in\{-1,1\}.
$$
Alguno satisface $D(v_\pm)\le2E$, pues $v_++v_-=2y+(\tau_++\tau_-)p$ tiene parte diádica dos o $2E$. Trasladar a éste un cargo desde y. Tal receptor tiene exponente de p exactamente uno y por tanto no puede ser uno de los puntos que estamos rectificando. Hay a lo sumo un y relevante por cada p, y cada nueva colisión en la cuenta de p ocupa un signo que no cargaba nada. En efecto las marcas utilizadas son distintas de las reservas y de los reemplazos examinados en §1. El módulo p es menor que cualquier base b de los traslados primos.

Al terminar, para un último múltiplo de la forma indicada, con $.10<\alpha\le.19$, el cargo restante es cero si $j=5$ y a lo sumo $\log p$ si $j\ge6$.

## 3. Presupuesto en cada receptor

Todos los cargos finales en v corresponden a un solo A. Para $g=\gcd(v,A-1)$ los que usan progresiones de módulos $r\mid A-1$, incluidos los desvíos del §2, cuestan a lo sumo $2\log g$, pues se usa a lo sumo una vez cada signo ordinario de cada módulo. Llamaremos de tipo b exclusivamente a los trasladados por b primo de §1, que usan la progresión de b.

* Si hay cargos de tipo b, hay a lo sumo tres, todos de bases distintas. Escribir $r_*$ para el mayor de sus módulos originales. Por (2) $g\le(A-1)/r_*$. Así
$$
         c(v)\le 2\log(A-1)+\log r_*\le.57L.
$$
Con a lo sumo dos de tipo b basta $2\log(A-1)$. Como $D(v)\le r_*+1$, en cualquier caso $G(v)\ge .62L-B-O_t(1)$.
* Sin cargos de tipo b pero con un desvío o traslado compuesto, $D(v)\le 2N^{.192}+N^{.30}+1$, de modo que $G(v)\ge.40L-B-O_t(1)>.38L\ge c(v)$.
* Si sólo hay cargos directos, para uno $G(v)\ge.20L-B-O_t(1)>.19L$ y para dos $G(v)\ge.39L-B-O_t(1)>.38L$ por la excepción del §1.

En particular $P(v)\ge0$. Obsérvese que el cargo se ha trasladado o eliminado al obtener un múltiplo libre. Nunca se ha sumado de nuevo por el hecho de usar un signo ordinario ya contado en V.

Declarar ahora disponibles los v con
$$
             N-v\le N^{.80}\quad\text{o}\quad N-v\ge N^{.995}.
$$
En el primer caso $c(v)=0$, y en el segundo $c(v)\le .08L$ pues sólo es posible $A\le N^{.01}$ cuando hay algún cargo. Los §§3 y 4 de franja se aplican con esta nueva convención. En efecto todo cargo requiere un divisor impar entre tres y $N^{.60}$ y ocurre a distancia mayor que $N^{.808}$ de N. Las dos zonas usadas para la rigidez, a distancia menor que $N^{.62}$ o mayor que $N^{.995}$, permanecen disponibles. Por ello se conserva el pago de los grupos de último múltiplo con parte impar prima, y de todos los grupos con algún doble disponible. También se conservan las cuentas de marcas de medios y de holgura, cuyos factores siguen siendo menores que todo primo de reserva.

## 4. Último múltiplo con parte impar mayor que el módulo

Para un grupo sin doble disponible con $d=p^j$, escribir $\theta=\log d/L$ y $y=A_0 b_0d$ para su último múltiplo con $b_0>1$ impar y $A_0$ diádico. Siguen existiendo el segundo testigo $Y=y-b_0d\pm d$ y la prueba ordinaria cuando ambos están disponibles. Si alguno no lo está tenemos $w(y)>N^{.80}/3$ como en franja §5. En particular $G(y)>.59L$. Si $\theta\le.59$ basta y por sí solo, con $c(y)=0$. Por encima de ese umbral no hay dobles en todo el grupo.

**Primero, d primo.** Para cualquier múltiplo v de d sin cargos de tipo b, el §3 da $c(v)\le 2\log(w(v)/d)$, pues $d>A-1$. Resulta
$$
                         P(v)\ge(2\theta-1)L-B-2\log T.            \tag{4}
$$
Si $\theta>.70$ es imposible un cargo de tipo b, puesto que una base b entre $N^{.309}$ y $N^{.60}$ no puede ni igualar a d ni dividir a v junto con d. En ese rango basta sumar (4) en ambos testigos.

Para $.59<\theta\le .70$, se tiene $P(y)=G(y)>.59L$. Si Y satisface (4), el total basta. Si hay un cargo de tipo b en Y, $P(Y)>.04L$ por §3, suficiente para $\theta\le .60$. Para $\theta>.60$, las bases b son distintas de d, así que en Y cabe a lo sumo una de ellas. Entonces $c(Y)\le.38L$ y $P(Y)>.23L$, suficiente.

**Ahora $j\ge2$.** Si $\theta\le .72$, y está libre de cargos y basta
$$
                 u(d)/L\le\theta/j+\theta-.5+\delta<.59 .
$$
Suponer $\theta>.72$. Sólo puede haber un cargo de tipo b en un múltiplo de d si $p=b$, porque $.72+.309>1$.

Si $p>N^{.19}$, la cota (4) vale con una deducción adicional de $.19L$ si hay cargo de tipo b. En efecto todos los módulos del §3 que dividen a $A-1$ son coprimos con d, y sólo puede cobrarse una vez la base b. Si ningún testigo tiene cargo de tipo b, basta sumar (4). Si alguno lo tiene entonces $p\ge N^{.309}$, así que $j=2$ o $3$.

* Para $j=2$ dicho cargo en un múltiplo de $p^2$ exige que p no sea malo por la elección del receptor, y $u(d)=\log p\le L/2$. Si $c(y)=0$ basta y. En caso contrario $\theta>.808$ y sumando en los dos testigos se obtiene más de $(4\theta-2-.38-.01)L>L/2$.
* Para $j=3$ entonces $\theta\ge.927$ y la misma suma supera $\theta L$.

Si $p\le N^{.19}$ no hay cargos de tipo b y $u(d)/L\le\theta-.31+\delta$. Con $c(y)=0$ basta y por $2\theta-1>\theta-.31+.01$. En otro caso $\theta>.808$. Para $p\le N^{.10}$ tenemos $u(d)/L\le\theta-.40+\delta$ y el pago de ambos testigos es al menos
$$
                    (4\theta-2-.76)L-2B-4\log T>u(d).
$$
Para $p>N^{.10}$ sólo uno de los dos testigos puede tener un cargo en un módulo divisible por p. En efecto, sólo hay un posible A con $p\mid A-1$, pues dos exponentes diádicos distintos de tales A distarían al menos $\log_2(p+1)$ y el menor sería al menos eso mismo. El intervalo ampliado correspondiente tiene longitud a lo sumo $N/A+10N^{.60}$. Si toca a y se tiene $N/A<d+5N^{.60}$. Los testigos distan $(b_0\pm1)d\ge2d$, de modo que ese intervalo no puede tocar a ambos. En uno de ellos vale por tanto (4) sin deducción, y en el otro basta quitar $.38L$. La suma es mayor que $\theta L$.

## 5. Último múltiplo con parte impar igual al módulo

Mantener $j\ge2$ y escribir $y=E p^j$. Cuando $c(y)=0$ se emplea la prueba de franja §6. En ella los únicos puntos necesarios para las transferencias y sus pruebas auxiliares están a distancia menor que $N^{.76}$ o mayor que $N^{.995}$ de N, todavía dentro de las dos zonas disponibles, escogiendo sólo receptores disponibles en potencias §3. Los módulos cuyas holguras se utilizan en potencias §2 no se usan para los desvíos del §2 de esta nota, y los factores en las marcas de cuadrados de potencias §6 siguen por debajo del tamaño del primo reservado.

Cuando $c(y)>0$ tenemos $\theta>.808$. Poner $\alpha=\theta/j$.

* Para $\alpha>.19$ sólo son posibles los cargos de tipo b, luego $p=b$, $c(y)\le.19L$, y $j=2$ o $3$. Para $j=2$ se sabe que p no es malo y $2\theta-1-.19>\theta/2+.01$. Para $j=3$, $\theta\ge.927$ y $u(d)\le 2\log p$, pues $p<W$. En ambos casos basta $P(y)$.
* Para $.10<\alpha\le.19$, el §2 reduce el cargo a cero si $j=5$. Para $j\ge6$ queda a lo sumo $\alpha L$ y $u(d)/L\le \alpha+\theta-.5+\delta$. Como $\theta-2\alpha\ge 2\theta/3>.53$ resulta $P(y)\ge u(d)$.
* Para $\alpha\le.10$ se tiene $c(y)\le 2\log p$. En efecto, no recibe cargos de tipo b ni desvíos del §2. Puede recibir un solo cargo compuesto además de uno directo. Dos cargos directos exigirían $3\mid p^{j-1}$ y $A-1=3^i$, lo que obliga a $A=4$ por reducción módulo ocho. En ese caso sólo hay un módulo y los dos signos ya están ocupados. Así $P(y)\ge u(d)$ porque $\theta-3\alpha>.508$.

Se conservan todas las asignaciones de potencias §4 para el caso sin cargo y los pagos anticipados asociados a ellas. Esto demuestra franja (1) con el nuevo exponente. Las dos hipótesis del teorema que no se refieren a la independencia siguen restringiendo el alcance del resultado.

## Verificación del alcance

En [P635Band](../../lean/Erdos/P635Band.lean) se verifican ocho enunciados aritméticos. Entre ellos están la elección de un receptor no divisible por el cuadrado, las restricciones por congruencia en (3), la contradicción con la valoración de la cuarta potencia y varias comparaciones de presupuestos. No se ha formalizado todo el argumento ni el enunciado asintótico. [El ensayo](../../experiments/635/band.py), reproducible con `python3 experiments/635/band.py` desde la raíz, prueba condiciones locales de las pérdidas y los residuos bajo divisores de potencias de dos menos uno. [Salida](../../experiments/635/band.txt). Las muestras no sustituyen a la demostración.
