# Masa de un bloqueador sobre conjuntos de cargas uniformes por dirección

29 de diciembre de 2026 UTC. Estimación para [Erdős 1159](fuentes.md) por doble recuento en cualquier plano. Se aplica a todas las traslaciones de subespacios aditivos cuando hay un spread. También se trata un caso frontera de [cambios de direcciones](cambios.md).

## 1. Recuento sin coordenadas

En cualquier plano proyectivo de orden q elegir la recta del infinito. Sea S un bloqueador con tope C y sea T su parte afín. Llamar J al conjunto de direcciones cuyo punto al infinito pertenece a S y poner $t=|J|\le C$. Una dirección es una clase de q rectas afines paralelas.

Sea W cualquier conjunto no vacío de w puntos afines tal que para cada dirección U las rectas de esa dirección que tocan W tienen todas la misma carga $d_U$ de W. Los valores pueden variar de una dirección a otra. Entonces
$$
               |T\setminus W|\ge q-\frac wq-
                      \sum_{U\in J}\left(d_U-\frac wq\right).          \tag{1}
$$

En efecto, desde un punto de W se ve $\sum_U d_U=q+w$, pues ese punto se cuenta $q+1$ veces y los demás una. Desde cualquier punto P exterior a W, la suma de $d_U$ sobre las direcciones en que la recta por P toca W es w por el mismo recuento. Por tanto sobre las direcciones en que esa recta no toca W la suma es exactamente q.

Si $U\notin J$ las $q-w/d_U$ rectas de U que no tocan W deben recibir cada una al menos un punto de $T\setminus W$. Cobrando peso $d_U$ por punto en ellas se obtiene
$$
      q|T\setminus W|\ \ge\ \sum_{U\notin J}(qd_U-w)
             =q^2-w-\sum_{U\in J}(qd_U-w),
$$
que prueba (1).

## 2. Subespacios aproximados

Si $m=|T\cap W|>0$, cada $U\in J$ da $m\le(C-1)w/d_U$ contando sólo rectas que tocan W. Por tanto, escribiendo $h=|T|-q$,
$$
             m\le h+(1-t)w/q+t(C-1)w/m.                              \tag{2}
$$
En concreto, para $C<q+1$ hay una dirección fuera de J y $h\ge0$. Como $t\ge1$, la desigualdad da $m\le h+\sqrt{t(C-1)w}$, también válida para $m=0$. Si $w=q$ y $m\ge\gamma q$ con $\gamma>0$, se obtiene directamente
$$
                       |T|\ge q+m-C(C-1)/\gamma .
$$
Para $W\subset T$ de tamaño q, (1) da
$$
                       |T|\ge 2q-1-t(C-2).                            \tag{3}
$$

En un plano dado por un spread sobre $\mathbf F_p$, las traslaciones de **todos** los subespacios aditivos W satisfacen la condición del §1, sea cual sea su dimensión. Esto se debe a que las intersecciones no vacías en dirección U son traslaciones de la intersección de los dos subespacios subyacentes. En particular un bloqueador de tope fijo y tamaño $(1+\delta)q$ no puede tener más de $\delta q+O(\sqrt q)$ puntos en ningún subespacio afín aditivo de tamaño q. No hay que suponer que todos los bloqueadores se concentren en tales subespacios.

## 3. El borde de media unidad en característica dos

En un plano de traslación dado por spread, suponer ahora $q=2^n\ge16$, $C\le\sqrt q$ y que T contiene una traslación de un subespacio aditivo de tamaño q. Entonces
$$
                               |T|>3q/2.                              \tag{4}
$$
Por traslación tomar ese subespacio W por el origen. Si $|T|<3q/2$, toda dirección con $d_U=|U\cap W|>1$ tiene que pertenecer a J pues deja al menos $q/2$ paralelas vacías en W. Pero $q-1=\sum_U(d_U-1)\le C(C-2)$ sería imposible. Queda el caso de igualdad, con $E=T\setminus W$ de tamaño $q/2$.

Las direcciones fuera de J sólo admiten $d_U=1$ o 2. Si $d_U=2$ entonces las $q/2$ rectas que no tocan W deben recibir exactamente un punto de E cada una. Por tanto $E\cap(W+U)=\varnothing$. Escribir A para estas direcciones de carga dos fuera de J. Para las de J, $d_U$ es potencia de dos y $d_U\le C-1$.

Si $n=2a$, resulta $d_U\le2^{a-1}$ en J. La cota (1) da
$$
                |E|\ge q-1-t(2^{a-1}-1)>q/2,
$$
contradicción. Si $n=2a+1$, poner $D=2^a=\sqrt{q/2}$. En J se tiene $d_U\le D$, luego
$$
       |A|=q-1-\sum_{U\in J}(d_U-1)
            \ge q-1-\sqrt q(D-1)>q/4 .
$$

Para cada $U\in A$, $W+U$ es un hiperplano y determina un funcional binario no nulo sobre $V/W$, donde V es el espacio afín original considerado como espacio vectorial. Estos funcionales son distintos, pues un hiperplano no puede contener dos direcciones del spread que se suman a todo V. Valen uno en todos los puntos de E. Si E se proyectara a dos vectores distintos en $V/W$, serían no nulos y linealmente independientes, y sólo $q/4$ funcionales podrían valer uno en ambos. En consecuencia $E\subset P+W$ para un solo P exterior.

En una dirección $U\in J$ con $P\in W+U$, las $q/d_U$ rectas por los puntos de $P+W$ ya tienen $d_U$ puntos de W cada una. Reciben además en promedio $d_U/2$ puntos de E y cada una tiene su punto al infinito elegido. Se sigue que $1+3d_U/2\le C\le\sqrt2 D$, imposible para $d_U=D$. Por tanto en esas direcciones $d_U\le D/2$.

Finalmente, todo funcional binario no nulo sobre V que anula W se anula en una única dirección U del spread. Para ver la existencia, cualquier hiperplano contiene exactamente una dirección. Si contiene l, contar los vectores no nulos da
$$
               q^2/2-1=l(q-1)+(q+1-l)(q/2-1),
$$
de donde $l=1$. Los que anulan $W+U$ son $d_U$ funcionales incluido el cero por la fórmula de dimensiones. Entre ellos también anulan a P todos si $P\in W+U$, y la mitad si no. En el primer caso hay a lo sumo $D/2-1$ no nulos en J por el párrafo anterior, en el segundo a lo sumo $D/2-1$ por $d_U\le D$. Fuera de J no hay ninguno no nulo que anule P, por la propiedad de A o por $d_U=1$. Sumando resultaría
$$
                      q/2-1\le t(D/2-1)<q/2-1,
$$
imposible. Se ha probado (4).

En [cambios, (1)](cambios.md) se puede por tanto usar $\max(1,b)$ en vez de $\max(2,b)$, para q al menos 16. Sólo queda por examinar $b\le1$ y $|T|-q=q/2$ en característica dos, pues para q impar la desigualdad estricta supuesta en su prueba ya da $|T|-q<q/2$. Se extrae el mismo subespacio ordinario de q puntos, ahora una recta por determinar como máximo una dirección, y se aplica (4).
