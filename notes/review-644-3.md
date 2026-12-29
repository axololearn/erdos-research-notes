# Revisión del número de bloques libre y del redondeo por semienteros

29 de diciembre de 2026 UTC. Lectura adversarial independiente por IA de [dimension.md](644/dimension.md) y del redondeo de [cuatro.md](644/cuatro.md). No encontré una objeción invalidante. Al final incluyo una cota más pequeña para el término que depende del tamaño mínimo de bloque. Sin dictamen humano ni formalización.

## Redondeo

Multiplicar (2) por N deja un sistema de techos enteros y coeficientes cero o uno. En un vector que no admite otro aumento unitario, cada fila de valor inferior a N tiene que pertenecer a una recta tensa. Si hay tres rectas tensas por una fila j, el total es $6N-2Z_j\ge4N$. Tres no concurrentes cubren seis filas, con multiplicidad a lo sumo dos, luego dan al menos $3N$. Si una cuarta recta tensa pasa por la séptima fila, sus tres intersecciones con las anteriores están entre los dos puntos restantes de esa cuarta recta, forzando concurrencia triple. Por tanto sin esa concurrencia la séptima fila habría de valer N. Con dos rectas tensas la masa de su unión es al menos $3N$ y las dos filas de fuera valen N. Con una o ninguna el total tampoco puede quedar por debajo de $4N$.

Para el vector aumentado de suma $4N$, las masas $W_x$ son no negativas y suman N. La suma para cada fila j vale $[4Z_j+2(4N-Z_j)]/2-4N=Z_j$. Los índices con masa semientera no entera son exactamente un complemento de recta cuando el vector binario de paridades es no nulo. Las cuatro subidas y bajadas en total añaden un punto, pues se hacen tres arriba y una abajo. En toda fila aparecen dos o cuatro de esos índices. Como sólo se baja uno, ninguna cobertura decrece. El recorte elimina ocurrencias y por ello no crea una pareja de puntos que cubra todas las filas. Esta parte permite efectivamente $N=n-1$, incluso para $n=2$. Los valores de $Np$ en las fórmulas son enteros o semienteros, de donde el precio $1+\lceil Np\rceil$ que incluye la reserva de una plaza es a lo sumo $Np+3/2$. El techo gratuito con reserva conserva una prohibición en la versión general.

## Ausencia de límite al número de bloques

En la versión con $n\ge10$ y $h\le4n/5$ se tiene $h\le N=n-1$ y $H_0=h/N\le8/9$. Un techo gratuito ya vale sin reservar plaza. La reconstrucción puede usar los n puntos aunque la elección inicial se normalice con N. Al elegir el perfil repetido se compra sólo si $d>2z$. Si $d\le2z$ y alguna compra final es positiva, entonces $a+d/2>2z$, en particular $a+d>2z$. El número de bloques de compra en las últimas cuatro filas conjuntamente se acota por $2k\cdot9/[2(b_0-1)]$. La compra del perfil repetido se puede acotar antes de conocerlo mediante la misma desigualdad sólo para d.

El suplemento por la parte positiva es a lo sumo $4/8$ por bloque con alguna compra entre las cuatro filas. Si no hay ninguna compra el precio medio vale cero y no necesita suplemento. Tras equilibrar los precios principales se incurre en un coste global m y queda margen de $3/2$ por bloque con compra en cada elección individual. El coste es por separado para cada fila. No se suman las distintas transversales de prohibiciones. Estas operaciones permiten d tantas veces como indique el número de bloques y también un perfil distinto en cada fila final. El punto indispensable es que la familia sea completa para reconstruir todos los perfiles elegidos. Con $P_7$ para subfamilias de a lo sumo siete miembros se pueden repetir filas. La cantidad $18k/(b_0-1)$ está correctamente justificada.

## Mejora opcional de la constante

Bajo las mismas hipótesis de [dimension.md](644/dimension.md) propongo
$$
            \tau(H)\le\frac34 k+m+\frac{45k}{4(4b_0+5)} .                 \tag{A}
$$
La única modificación consiste en equilibrar los costes enteros ya redondeados de las cuatro filas, en vez de equilibrar primero y añadir después los redondeos. Cada coste está en $[0,n]$, con las mismas permutaciones disponibles. Por tanto se conserva la desviación m.

Por bloque usar $D=Nd$, $A=Na$, $Z=Nz=N-h$, $S=D+A$. Aquí $Z\ge n/5-1\ge1$. Escribir $e$ para el exceso del coste entero medio de las cuatro filas sobre $3S/8$. Si se compra algo en el bloque, las cuatro posibilidades de la nota dan
$$
\begin{array}{c|l}
\text{caso}&8e\\ \hline
D\le2Z                                  &4+A-D+2(D\bmod2)-4Z\\
D>2Z,\ 2A\ge D                           &6+A-D-2Z\\
D>2Z,\ 2A<D,\ v=z                        &4+D-3A-4Z\\
D>2Z,\ 2A<D,\ v>z                        &6+D-3A-2Z .
\end{array}
$$
En la primera fila se pagan dos veces $1+A+\lceil D/2\rceil-Z$. En las demás las entradas compradas son enteras antes del suplemento de uno por compra.

Todas las filas satisfacen $8e\le\min(9,S+4-4Z)$. Para el límite 9 usar $\max(A,D)-4Z\le h-4Z=5h-4n+4\le4$. En la primera fila $-D+2(D\bmod2)\le1$, en la segunda $D\ge2Z+1$ y en la cuarta $A\ge2Z+1$. Para el otro límite restar S y usar esas mismas desigualdades junto a $D\bmod2\le D$. Cuando no hay compra basta observar $e\le0$. Si $S\ge4n/5+1$, el límite 9 da $8e\le45S/(4n+5)$. Si $0<S\le4n/5+1$, se obtiene
$$
          \frac{8e}{S}\le1+\frac{8-4n/5}{S}
                        \le\frac{9}{4n/5+1},
$$
pues $n\ge10$. El resultado para $S=0$ es inmediato. Sumando con $\sum S\le2k$ queda la parte de coste medio de (A).

Para el perfil repetido el precio entero es cero si $D\le2Z$, y en otro caso
$$
        1+\lceil D/2\rceil
        \ \le\ \left(\frac34+\frac{45}{4(4n+5)}\right)D.
$$
Para $D\ge6$ basta $D/2+3/2\le3D/4$. Si $D=3$ o 4, $D>2Z$ exige $Z=1$ y $n=10$, donde el coeficiente del lado derecho es uno. Para $D=5$, $Z\le2$ implica $n\le15$, suficiente para que el lado derecho supere 4. Los valores inferiores a tres no producen compra. Después de sumar y equilibrar las cuatro filas queda probado (A) mediante la misma contradicción de la nota. Esta mejora es una propuesta del revisor, sin otra lectura.

## Contrastes finitos

Enumeré los 157966 vectores enteros que cumplen (2) escaladas por $1\le N\le5$. Para suma inferior a $4N$ probé todos los incrementos unitarios hasta encontrar uno admisible. En las listas de suma exacta probé cada índice posible de redondeo inferior o el caso integral, 4151 comprobaciones de cobertura y capacidad. Por separado enumeré las 17073101 cuádruplas $(n,h,D,A)$ con $10\le n\le140$, $0\le h\le\lfloor4n/5\rfloor$, $0\le D,A\le h$ y $D+2A\le2(n-1)$. Usé precios duplicados y la regla de coste cero para techos gratuitos. Comprobé las tres restricciones de (3), el coste del perfil repetido y $(4n+5)8e\le45S$. Hubo 12356534 casos sin compras finales y 2724977, 1090401, 901109, 80 casos, respectivamente, en las cuatro filas de la tabla con compra. No falló ningún control.
