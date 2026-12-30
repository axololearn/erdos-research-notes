# Control de las exenciones con prioridades

30 de diciembre UTC. [Prioridad](719/prioridad.md) §§1,2,4. Sin objeción.

La maximalidad obliga a que cada fila exterior comparta alguna base y compartir dos de un mismo propietario la identificaría con él. Una fila de M conserva al menos dos bases sin eximir porque k supera dos. Para una fila con dos bases únicas y ninguna protegida la arista en Q fuerza el pago de al menos una de ellas. Si dos vecinos de f insertaran un mismo punto, la unión de cualquiera con f sería la misma k-fila con tres bases, incompatible con la definición de esa arista. Por tanto, dados los códigos de f, las decisiones de los vecinos son independientes. Sí se necesita condicionar en la prioridad de f en la integral, que es justamente lo que hace el factor $1-pu$.

En el sistema de seis, las parejas con el símbolo especial usan las dos consecutivas que lo involucran, las adyacentes una de cada tipo, y las no adyacentes dos del segundo tipo. El complemento de dos símbolos deja $10-5-5+2=2$ ternas. Las multiplicidades $2,1,1$ permiten como mucho dos marcas y las $3,1$ una, incluso si surge esta última a una profundidad arbitraria. Para $2,2$ no hay marca. La probabilidad de empate total de tres símbolos en cada columna es $6/216$, y la de decidir afirmativamente $60/216$. La coincidencia inicial en un vecino exige un símbolo fijado en cada uno de los j pasos, no elegir una letra común nueva. De ahí la base seis del coste condicional de conflictos.

La suma geométrica de los interceptos es $2/7$ y de las pendientes $-2/43$. En k igual a cinco se obtiene $1/4,-1/32$ a partir de la probabilidad condicional declarada. Duplicar cada coste por arista y aplicar el redondeo hacia arriba da las dos condiciones. Comprar bases sólo elimina restricciones y ordenar por bloques fijos antes de revelar las marcas da la expresión de §4.

Refuerzo opcional de la forma lineal. Como la segunda diferencia discreta de $g(d,p)$ es $\int_0^1(pu)^2(1-pu)^d\,du\ge0$, se pueden sumar a los dos minorantes de §4 respectivamente $(8/777)(d-1)_+$ y $(1/192)(d-1)_+$. Son las segundas diferencias de $W_k$ en cero y el primer coste ya es exacto para $d=0,1$.
