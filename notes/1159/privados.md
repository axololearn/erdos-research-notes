# Los puntos privados y la alternativa de una cúbica completa

29 de diciembre de 2026 UTC. Complemento de [huecos](huecos.md), [secantes](secantes.md) y [cónicas](conicas.md) para [Erdős 1159](fuentes.md).

## Teorema

Sea p primo grande. En $\operatorname{PG}(2,p)$ sea S un conjunto de s puntos que encuentra todas las rectas en entre uno y cuatro puntos. Sean $\mathcal D$ sus t secantes de tamaño dos o tres y W el conjunto de puntos sin cubrir por ellas. Fijar $\epsilon>0$. Suponer
$$
                  W\cap S\ne\varnothing,
         \qquad   t\le (31/18-\epsilon)p.                              \tag{1}
$$
Entonces para p suficientemente grande según $\epsilon$ se cumplen las siguientes conclusiones.

1. Hay una cúbica plana absolutamente irreducible C definida sobre $\mathbb F_p$ que contiene W. Todos sus puntos lisos racionales pertenecen a S. Se tiene $|W|\ge 3(2p-2-t)-O(1)$.
2. Cada punto fuera de C está en alguna recta de $\mathcal D$ con al menos $2p-2-t$ puntos privados fuera de C. Un punto privado de una recta es un punto por el que no pasa ninguna otra recta de $\mathcal D$.
3. Hay al menos $5p/3-O(\sqrt p)$ rectas con esa cantidad de puntos privados fuera de C. Todas ellas son de dos puntos de S si $p\equiv2\pmod3$, de tres si $p\equiv1\pmod3$. Por tanto las del tipo opuesto son a lo sumo $(1/18-\epsilon)p+O(\sqrt p)$.

No se ha descartado la configuración. No se requiere que los puntos de S pertenezcan todos a la cúbica. De hecho, con (1) quedan $p+O(\sqrt p)$ puntos de S fuera de ella.

## 1. De una concentración a la inclusión de los puntos lisos

Como en [huecos](huecos.md), $W\subseteq S$ y el producto H de las t ecuaciones de rectas da una relación de evaluación sin coeficientes nulos en W en grado $d=2p-2-t$. Este grado supera $p/4$. Por el lema 2 de esa nota, en una curva de grado mínimo que contiene W cada componente geométricamente irreducible de grado a lleva al menos $ad-O(1)$ puntos de W exclusivos suyos. Los grados son acotados y cada componente está definida sobre el cuerpo base.

Se excluyen las rectas por el tope y las cónicas por [la cota de potencia](conicas.md). Los grados de cuatro en adelante exigirían más de $p+\Omega(p)$ puntos, imposibles por la cota de Aubry y Perret usada en huecos. Por tanto toda componente es una cúbica C. Para cada una, si w es la cantidad de puntos de W lisos de C, resulta
$$
                         w\ge 3d-O(1)\ge(5/6+3\epsilon)p-O(1).           \tag{2}
$$
Basta descontar un número acotado de singularidades, por ejemplo intersectando con una derivada parcial no nula de su ecuación.

Tomar un punto liso racional P de C que no esté en S. De los w puntos anteriores, cada uno R da una recta PR cuyo tercer punto de intersección con C es racional contando multiplicidades, pues al restringir la ecuación cúbica ya hay dos raíces distintas en el cuerpo. Las excepciones en que el tercer punto coincide con P o con R son $O(1)$. En el primer caso se usa la tangente en P. En el segundo, si G es la ecuación de C, R anula también la polar $\sum_i P_i\partial_i G$, de grado dos. La polar no es idénticamente nula, pues en coordenadas con P como primer punto coordenado eso haría a G independiente de la primera variable al ser $p>3$, y una forma binaria es reducible sobre la clausura en grado tres. El [lema 1 de huecos](huecos.md#separación-de-conjuntos-finitos-en-el-plano) limita el número de esos R a seis.

Si el tercer punto es distinto y no está entre los w elegidos, lo podemos cargar a un punto racional de C fuera de la lista. Un mismo tercer punto no puede recibir dos cargos porque fija la recta por P y, por tanto, el otro punto R. Así, al menos
$$
                 w-\tfrac12 |C(\mathbb F_p)|-O(1)
$$
rectas por P contienen dos de los w puntos. Cada una contiene exactamente cuatro puntos de S, por la definición de W. Como $P\notin S$, al contar el exceso sobre uno en todas las rectas de su haz se deduce
$$
       w-\tfrac12 |C(\mathbb F_p)|-O(1)\le (s-p-1)/3.
$$
Pero $|C(\mathbb F_p)|=p+O(\sqrt p)$ y $s=2p+O(\sqrt p)$. Esto contradice (2).

Si hubiese dos componentes, ambas estarían en S salvo las posibles singularidades. Comparten a lo sumo nueve puntos. Quedarían por tanto sólo $O(\sqrt p)$ puntos de S fuera de su unión. Usamos la [ecuación (3.1) de Asgarli, Ghioca y Yip a partir del teorema de Entin](https://arxiv.org/pdf/2510.15332#page=7). Para dos cúbicas distintas absolutamente irreducibles definidas sobre el cuerpo base y $p>3$, hay $(1/9+O(p^{-1/2}))p^2$ rectas transversas cuya permutación de Frobenius en cada componente es un ciclo de tres. Son reflexivas por ser el grado menor que la característica, como se recuerda antes del teorema 3.1 de esa fuente. Esas rectas no encuentran puntos racionales de la unión y los restantes puntos de S sólo pueden cubrir $O(p^{3/2})$ de ellas. Es imposible. Hay pues una sola componente.

## 2. Un principio para una cubierta por rectas

Sea $\mathcal D$ cualquier familia de t rectas racionales distintas de $\operatorname{PG}(2,p)$ que cubra el complemento racional de una curva C de grado a. Suponer $d=2p-2-t\ge a$. En todo el argumento, para cualquier subfamilia, su producto H sobrevive exactamente en los puntos no cubiertos y da la [relación de evaluación](huecos.md#aplicación-al-producto-de-rectas) en el grado $2p-2-\deg H$.

**Afirmación.** Las rectas de $\mathcal D$ con al menos $d+3-a$ puntos privados fuera de C ya cubren el complemento de C.

Primero, si L tiene u puntos privados fuera de C con $u\ge1$, quitar sólo L. El producto nuevo tiene una relación de evaluación en grado $d+1$. Su soporte fuera de C son exactamente esos u puntos. Para separar uno de ellos en el soporte total, basta multiplicar la ecuación de C por $u-1$ rectas que anulen los otros sin anular el elegido. Es imposible $a+u-1\le d+1$, pues se podría subir al grado de la relación. Luego $u\ge d+3-a$.

Ahora, si un punto P fuera de C no pertenece a ninguna recta con puntos privados fuera de C, quitar todas las rectas de $\mathcal D$ por P. El único punto sin cubrir fuera de C es ahora P. En efecto, cualquier otro punto pierde a lo sumo una recta y, si perdiera su última, era un punto privado de esa recta. La ecuación de C separa P en el nuevo soporte, lo que contradice de nuevo la relación de evaluación. Esto prueba la afirmación.

## 3. Tipo de las rectas necesarias

Aplicar el principio con $a=3$ a la cúbica de la primera parte. Queda una subfamilia de $t'$ rectas, todas con al menos d puntos privados fuera de C, que cubre el complemento de C. El nuevo conjunto de puntos sin cubrir contiene W y está en C. Su curva de grado mínimo es la misma cúbica, pues una forma de grado menor no podría anularse en los más de seis puntos de W por el lema 1 de huecos. El lema 2 da entonces
$$
              3(2p-2-t')-O(1)\le |C(\mathbb F_p)|=p+O(\sqrt p).
$$
De aquí sale la cota de $t'$.

Finalmente, cada una de estas rectas tiene algún punto privado exterior a S pues $d>4$. Según [la congruencia de haces](secantes.md#prueba), su signo es el residuo de $s-p-1$ módulo tres. En un punto de W ese residuo sumado a p da cero, luego el signo es el de $-p$ módulo tres. El signo positivo corresponde a las rectas de dos puntos y el negativo a las de tres. Esto concluye el teorema. $\square$
