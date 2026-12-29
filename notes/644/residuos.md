# Recubrimientos en el extremo superior de Schönheim

Candidata para [Erdős 644](https://erdosproblemaday.com/problem/644). El [argumento de un residuo](planos.md) y [el refuerzo sugerido en su revisión](../review-644-planos.md) dieron lugar a la cuenta siguiente. No se necesita un plano proyectivo. Conviene comparar con [Covering pairs by q² + q + 1 sets](https://doi.org/10.1016/0097-3165(90)90034-T). No se afirma prioridad sobre la teoría de recubrimientos.

**Teorema.** Poner $b=q^2+q+1$, $r=q+1$ para enteros $q\ge2$, $u\ge1$ y $1\le s<q$. Si
$$q(q+1)+q(q-s)u>2s(s+1),\tag{1}$$
no se pueden cubrir todas las parejas de $n=bu+qs$ puntos con b bloques de tamaño $m=ru+s$. Equivale a que cualesquiera b filas de tamaño $q^2u+(q-1)s$ tienen transversal de dos puntos en ese suelo. La condición vale a la vez para todo s del rango si $u\ge q-2$, pues el caso más exigente es $s=q-1$ y la diferencia es $q(u-q+3)$. Para $s=1$ queda incluido $q=2$.

**Demostración.** Si hay una cobertura, cada punto pertenece al menos a r bloques porque $qm=n-u<n$. El total de incidencias es $bm=rn+s$. Por tanto al menos $W=n-s$ puntos tienen frecuencia exactamente r. Escoger **exactamente W** de ellos, aunque haya más. Sea $d_i$ la cantidad de elegidos en el bloque i. Poner $D=\sum_i d_i^2$. Por $m-s\le d_i\le m$,
$$D\le(2m-s)rW-bm(m-s).\tag{2}$$

Para dos elegidos x,y sea $z_{xy}$ la cantidad de bloques comunes, con diagonal permitida. Tenemos $1\le z_{xy}\le r$. Para cada x elegido se cumple
$$\sum_{y\text{ elegido}}(z_{xy}-1)\le rm-n=qu+s,$$
pues en todo el suelo la suma vale $rm-n$ y cada término es no negativo.

Para cualquier lista de números reales $0\le t_j\le q$ de suma T y cualquier entero v se tiene
$$\sum_j t_j^2\le q^2v+(T-qv)^2.$$
En la lista vacía basta $v(v+1)\ge0$. Para añadir t a una lista de suma L, si $L\ge qv$ se usa el caso previo con v y sobran $2(L-qv)t$. Si $L<qv$ se usa $v-1$ y sobran $2(L-qv)(t-q)$. En ambos casos la diferencia es no negativa. De aquí, para $T\le qu+s$,
$$\sum_j t_j^2\le sT+(q-s)qu.$$
Si $T\le qu$, basta la cota $qT$. En otro caso se usa $v=u$ y $(T-qu)^2\le s(T-qu)$.

Aplicar esto en cada fila a $t_y=z_{xy}-1$. Sumando y usando $\sum_{x,y}z_{xy}=D$,
$$\sum_{x,y}z_{xy}(z_{xy}-1)\le(s+1)(D-W^2)+(q-s)quW.\tag{3}$$
Para $i\ne j$ sea $p_{ij}$ la cantidad de elegidos comunes a los dos bloques. Al contar parejas **ordenadas** de índices distintos obtenemos $\sum p_{ij}=qrW$ y
$$\sum_{x,y}z_{xy}(z_{xy}-1)=\sum_{i\ne j}p_{ij}^2\ge(2u+1)qrW-bqru(u+1),\tag{4}$$
pues $(p-u)(p-u-1)\ge0$ para todo entero p. La cota inferior (4) menos la superior (3) con (2) es
$$s(q-1)\big(q(q+1)+q(q-s)u-2s(s+1)\big)>0.$$
Esto es imposible.

Para $s=q$ y si hay un plano proyectivo de orden q, se ve por qué no puede extenderse indiscriminadamente la exclusión. Tomar $u+1$ copias de cada punto, borrar una copia de cada punto de una recta y usar las b rectas como bloques. Las restantes rectas contienen exactamente m copias cada una y se puede completar la recta especial hasta m. Cada pareja está cubierta, incluso dos copias del mismo punto. El número de puntos es $b(u+1)-(q+1)=bu+q^2$.

**Alcance.** El resultado aporta $f(q^2u+(q-1)s,b)\ge (q+1)u+s+1$ tomando la familia completa, sin decidir la existencia del límite. En $q=2$ ofrece otra prueba del caso de siete. La vía de los segundos momentos no aporta la cota superior para familias arbitrarias.
