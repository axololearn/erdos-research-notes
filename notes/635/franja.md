# Una franja intermedia para las reservas

31 de diciembre UTC. [Antecedentes](frontera.md), [potencias](potencias.md), [dos](dos.md) y [raíz](raiz.md).

**Proposición.** En el resultado de potencias se puede aumentar de $N^{.01}$ a $N^{.12}$ el límite de los coeficientes A de los terminales reservados $Ap$ con p primo. En particular en $[N/4,N]$ con parte impar al menos $W=N^{1/2-\delta}$ hay inyección por vecinos para todo conjunto independiente de pares en el que los terminales de parte impar prima tengan coeficiente diádico a lo sumo $N^{.12}$.

En detalle, con la notación de raíz, $V=\Gamma_N(S)\setminus Z$ y las reservas indicadas en R, mantenemos
$$
        (L+B)(|S|-|V|)\le H_1+.98 L                               \tag{1}
$$
con $H_1$ calculado en S como en potencias (1). Para el caso particular, pasar a R todos los terminales de parte impar prima. Se toma siempre N suficientemente grande para t fijo. Distinguir el punto y, su parte impar $w(y)$ y la potencia de dos $D(y)=y/w(y)$. Los exponentes decimales en esta nota son racionales exactos.

## 1. Pérdidas y separación

El primo de una reserva es $p>N/(A+1)>N^{.879}$. Como en [reservas §1](reservas.md), escribir
$$
                I_A=\left(\frac{A-1}{A+1}N,\frac{A-1}A N\right].
$$
Los intervalos ampliados en $3N^{.7}$ siguen disjuntos entre sí por la separación $N/(A(2A+1))$. Están en $[N/4,N]$ y a distancia de N mayor que $N^{.878}$. Toda marca inferior $x-w(x)$ en S escapa de Z pues $D(x)\le N/W<p$ y la prueba de [ampliar §1](ampliar.md) vale sin cambio.

Para un módulo r potencia de primo impar al menos t, las pérdidas al quitar Z de los pasos ordinarios corresponden a puntos $Y=F r b$ de S, F diádico, b impar, con
$$
              Y\pm r=(A-1)p,\qquad r\mid A-1.
$$
En efecto la otra posibilidad $r=p$ queda excluida por independencia y $p^2>N$. Por cada pérdida el peso a recuperar es $\log\ell$ para $r=\ell^i$. Sólo hay pérdidas con $r\le N^{.12}$, de modo que la marca inferior del mínimo en la progresión sirve de compensación si falta algún signo superior por truncamiento. Como antes, $\gcd(Y,A-1)=r$. Dos pérdidas desde el mismo Y han de tener el mismo A por la separación, por tanto el mismo r, y en tal caso $A-1=r$ y $3\mid b$.

Se mantiene el cargo directo en Y si $F\le N^{.36}$. Cuando $F>N^{.36}$ tenemos
$$
                   N^{.379}\le b,\qquad br<N^{.64}.
$$
Todos los pasos y traslados siguientes desde Y, por los que se cobran pérdidas, ocurren dentro del intervalo ampliado correspondiente. Como $br<N^{.64}$ los dos signos están en rango.

**Si b es compuesto**, tomar su menor factor primo h. Usar $Y\pm rh$ para reemplazar los pasos perdidos, pues $h\le N^{.32}$ y $rh\le N^{.38}<W$. Al menos un signo escapa a Z y ambos escapan si hay dos pérdidas, por el argumento de reservas §2. En la progresión de r son distintos incluso para centros diferentes porque los $Y/r$ son múltiplos de una misma potencia de dos superior a $N^{.36}$. No puede ser la marca inferior del mínimo por $rh<W$. Cada reemplazo libre produce un múltiplo nuevo en la cuenta de r. Si ya es un paso ordinario de r desde v, se pasa el coste a v, donde $D(v)\le h+1$ por $v=Y+r(\pm h\pm1)$.

**Si b es primo**, hay sólo una pérdida. Usar simultáneamente $Y\pm rb$ en la progresión b como en ampliar §1. Ninguna es una reserva por el tamaño de b. Para b fijo son todas distintas porque los $Y/b=Fr$ son múltiplos de una misma potencia de dos mayor que $N^{.36}$ y se trasladan a lo sumo $N^{.12}$. Si no hay colisión con un paso ordinario de b, dos puntos adicionales pagan el único coste incluso tras descontar una unidad por un posible truncamiento. En efecto m pares libres dan al menos $2|S_b|+2m-1$ puntos si $m>0$, sin añadir el mínimo.

En caso de colisión con un ordinario desde v, pasar el cargo a v, con $D(v)\le r+1$. Si b es malo, es decir, $|V_b|<2|S_b|$, ambas marcas chocan con ordinarios de b. **Se escoge un v no divisible por $b^2$** en ese caso. Es posible porque, tras dividir por b, los dos receptores distan entre $2r-2$ y $2r+2<b$. La elección se hace por separado para cada par de marcas.

## 2. Los cargos simultáneos

Escribir $c(v)$ para la suma de los costes que quedan en v y $P(v)=G(v)-c(v)$ en la notación de dos. Todos los costes que llegan a v corresponden al mismo A, por los intervalos ampliados. Se cumplen las cotas siguientes.

* Entre los cargos directos y los procedentes del caso compuesto, hay como máximo dos por cada potencia de primo r que divide a $A-1$. Cada uno ocupa un signo ordinario de r desde v. Un mismo signo no puede producir ambos tipos de cargo porque los reemplazos escapan a Z. La suma es a lo sumo $2\log(A-1)$. Si v sólo tiene cargos de estos tipos, $D(v)\le N^{.36}$ y por tanto $G(v)\ge .28L-B-O_t(1)>.24L$.
* Los procedentes del caso primo usan a lo sumo dos bases b por cada v porque $b\mid v$ y $b>N^{.379}$, y a lo sumo dos cargos por base. La suma de **todos** los tipos es a lo sumo $6\log(A-1)\le.72L$. En este caso $D(v)\le N^{.12}+1$ y $G(v)\ge.76L-B-O_t(1)>.72L$.

Así $P(v)\ge0$. Fuera de los intervalos ampliados, $c(v)=0$. En particular $c(v)=0$ si $N-v\le N^{.87}$. En el otro extremo, si $N-v\ge N^{.995}$, un cargo requeriría $A\le N^{.01}$, por lo que $c(v)\le .06L$.

Para $r>N^{.12}$ siguen siendo malos sólo los módulos con último múltiplo en S, saturación por los pasos ordinarios y mínimo de parte impar r. En particular $r\ge W$ para cualquier malo. La cuenta de raíz §2 y dos (2) sigue válida con estos cambios. Los excedentes utilizados en potencias §2 proceden de módulos $p^i$ con $i\ge2$ en $[N^{.249},N^{.446}]$, de modo que no son los módulos r ni las bases primas b usados para reponer los pasos. Las marcas de medios y las auxiliares de raíz siguen escapando a Z por tamaño de sus factores. Lo mismo vale para los terminales cuadrados de potencias §6 y sus marcas inferiores.

## 3. Planteamiento para la segunda parte de la cuenta

Llamar disponibles a los puntos v de S tales que
$$
             N-v\le N^{.87}\qquad\text{o}\qquad N-v\ge N^{.995}.
$$
Todos ellos satisfacen $c(v)\le.08 L$. Fijamos los grupos de bases, las potencias malas máximas d y los dobles exactamente como en dos §§1 y 2. En vez de exigir que cualquier punto no doble con poca capacidad tenga parte diádica grande, se exigirá únicamente a los **disponibles**. Primero se examinan los grupos con algún doble disponible. Los que no lo tienen usarán sólo el último múltiplo y testigos expresamente controlados, sin cargo alguno a un doble no disponible.

Los d con último múltiplo de la forma $Ap$ para p primo y A diádico tienen $d=p$. Se cubre su coste en ese punto y con el correspondiente sumando de $H_1$, porque $c(Ap)=0$. En efecto cada cargo exige un divisor impar mayor que uno y a lo sumo $N^{.64}$, y si $c(Ap)>0$ por localización se necesitaría $p>N^{.878}$. Se reservan esos grupos desde el principio, manteniendo su presencia al definir los dobles. El punto $Ap$ no es doble.

## 4. Dobles disponibles

Repetir el reparto de dos §2 contando sólo los dobles disponibles, y también sólo los no dobles disponibles para complementar un pago con $.12L$. En cada doble disponible se tiene $P(v)\ge .91L$ y por tanto son los mismos umbrales. Como de costumbre se puede omitir el coste de las bases ya cubiertas. El único caso pendiente es el de un mismo doble disponible y con dos primos rígidos p y q, donde para cada primo éste es su único doble disponible y ningún no doble disponible suyo permite el pago de $.12L$.

En esta situación $N-y<N^{.62}$. Para verlo, tomar el último múltiplo x de p. Si no es y es un punto disponible por $p\le N/W$, no doble por unicidad. Su parte impar está por debajo de $N^{.61}$ por rigidez y excede a p por el §3. El argumento de dos (4) en x produce un punto $x'=x-w(x)\pm p$ de parte diádica a lo sumo $w(x)/p+1$. Está disponible por cercanía a N y su parte impar supera $N^{.61}$, luego por rigidez ha de ser y. Esto da la localización indicada.

Escribir $y=Apq$ como en dos §3 y $A=Dc$ con D diádico y c impar. Para los vecinos inferiores obtenidos con los pasos $pq$ y $cpq$ se siguen teniendo factores menores que el primo de una reserva. Los testigos $v=y-pq\pm p$ o $y-cpq\pm p$ forzados por saturación están todos a distancia al menos $N^{.995}$ de N, pues $pq\ge W^2$ y $p\le N/W$. Toda aplicación en ellos de dos (4) para obtener otro punto aún menor conserva esa disponibilidad. Son por tanto de la forma $Fp$ con F diádico, y lo mismo para q. Se mantienen así dos (5), la conclusión $A=2$ o $4$ y las cuentas de holgura y coste de dos §§5 y 6, habiendo demostrado ya la localización (6) que se necesita allí.

## 5. Grupos sin doble disponible, parte impar superior al módulo

Escribir el último múltiplo de d como $y=Abd$ con A diádico y $b>1$ impar, b ajeno a la notación de §1. Sigue existiendo el segundo testigo $Y=y-bd\pm d$ de raíz §5. Si ambos están disponibles se aplica aquella cuenta sin cambio. Si alguno está en la franja intermedia entonces $w(y)>N^{.87}/3$, porque $N-y<d$ y $N-Y<w(y)+2d$.

Si $d\le N^{.73}$, basta y solo. Es disponible, $c(y)=0$ y $G(y)\ge.74L-B-O_t(1)>\log d$. Si $d>N^{.73}$, sus múltiplos no son dobles y se pueden emplear las capacidades de ambos testigos. Para acotar el efecto de los cargos usamos las observaciones siguientes, escribiendo $\theta=\log d/L$.

* Un cargo del caso primo de §1 a un múltiplo v de d requiere que $d=p^2$ y la base que lo traslada sea p, con p no malo. En efecto la base $b_0$ de aquel caso es prima entre $N^{.379}$ y $N^{.64}$, así que $d b_0>N$ y $b_0<d$. No puede darse $b_0^3\mid d$, y si $b_0$ es malo se eligió un receptor no divisible por $b_0^2$. En este caso $u(d)=\log p\le L/2$, y $c(v)\le .48L$ por haber a lo sumo dos transferencias de la base p y a lo sumo $.24L$ de los demás tipos.
* Si $y$ tiene un cargo entonces $\theta>.878$ por localización. En tal caso ambos testigos tienen $G\ge .756L-B-2\log T$. Si en ninguno hay cargo del caso primo, las dos capacidades suman más que L al restar a lo sumo $.24L$ a cada una. Si lo hay, suman más de $L/2$ al restar a lo sumo $.48L$ a cada una. Basta en ambos casos.
* Si $c(y)=0$ basta y para $u(d)\le .73L$. Para $u(d)>.73L$ no hay cargos del caso primo en Y. Si d es compuesto, $u(d)\le L/2$ salvo que haya dos o más niveles malos de esa base. Para $d=p^j$, $j\ge2$, la cota $u(d)\le\log p+\log(d/W)$ implica que $u(d)>.73L$ exige $\theta>.81$ porque $\log p\le(\log d)/2$. Entonces $G(y)+G(Y)-.24L\ge(4\theta-2-.24)L-2B-4\log T>\theta L$. Si d es primo, todos los cargos directos y del caso compuesto en Y tienen módulo coprimo con d, por lo que su suma está acotada por $2\log(w(Y)/d)$ por el recuento de signos del §2. Resulta $P(Y)\ge (2\theta-1)L-B-2\log T$. La misma cota vale para $P(y)$ y $4\theta-2>\theta+.18$.

Así los pagos que requirieron a Y en este apartado nunca usan capacidades de dobles no disponibles.

## 6. Potencias puras

Quedan grupos sin doble disponible, $d=p^j$ con $j\ge2$ y último múltiplo $y=A d$ de parte impar d. Si $c(y)>0$, de nuevo $\theta>.878$. Un cargo directo o del caso compuesto exige $p\le N^{.12}$ y excluye los cargos del caso primo porque no hay otra base en y. Se tiene
$$
    P(y)\ge (2\theta-1-.24)L-B-2\log T,\qquad
    u(d)\le(\theta-.5+\delta+.12)L .
$$
Basta, pues $\theta>.878$. Si sólo hay cargos del caso primo, $j=2$ y p no es malo por §5. Cuestan a lo sumo $.24L$ y sobra igualmente capacidad para $\log p\le L/2$.

Si $c(y)=0$, la cuenta de potencias (2) no varía. En potencias §2 todos los receptores están dentro de $2N^{.668}$ de N. En potencias §3 buscar el receptor de capacidad al menos $.1L$ **sólo entre los disponibles**. Si no existe, las cotas sobre $x\ne y$ de aquella sección se aplican a los disponibles. Son suficientes por los motivos siguientes.

1. Al usar saturación en $y-p^j$ para $r=p^{j-1}$ malo, el punto $x=y-p^j\pm r$ es disponible. Para el cubo, (2) de potencias da $\theta<.751$, y por tanto está cerca del borde. Para el cuadrado $p\ge W$ implica $p^2\ge N^{1-2\delta}$, así que está en la zona lejana. Si su parte impar fuese mayor que r, el punto $x'=x-w(x)\pm r$ de parte diádica pequeña seguiría en la misma zona, porque $w(x)\le N^{.60}$. Tendría que ser y, imposible por ser $x'<x<y$.
2. El último múltiplo de r está a distancia menor que $N^{.51}$ de N y es disponible. Si supera a y y se usa la saturación en su marca inferior, el nuevo punto también es disponible por el mismo control del paso. De nuevo la prueba de potencias §3 se aplica a este último múltiplo. No hace falta tratar todos los x entre y y el extremo.

El resto de las asignaciones en potencias §4 se mantiene porque todos los receptores usados son disponibles y se han respetado los grupos originales al contar la divisibilidad. Los §§5 y 6 de potencias no exigen otros receptores. Esto completa (1), con el mismo paso final por Hall.

El rango intermedio de coeficientes de terminales primos por encima de $N^{.12}$ sigue sin cubrirse. También permanecen las restricciones sobre la altura y la parte impar mínima.
