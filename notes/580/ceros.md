# El emparejamiento de los vértices sin carga

29 de diciembre de 2026. Complemento de [irregular](irregular.md), [antecedentes](frontera.md). En la franja próxima a los grados k/2, podemos abandonar la conexión del conjunto elegido en [injerto](injerto.md), siempre que no se pidan demasiados lugares en cada lista.

Sean H y O no vacíos y disjuntos. Cada punto de H tiene grado total al menos k. T es un árbol de k vértices, con $k\ge3$. Usamos la terminología de Liu. De las $I=k-\ell$ no hojas, se llaman ceros las que no tienen ningún vecino hoja. Denotamos su conjunto por Z, el tamaño de un máximo emparejamiento en $T[Z]$ por $\mu$, y por X la suma de excesos por encima de una hoja por padre, en todo T. Escribimos $U=|Z|-2\mu$. Siempre
\[
              |Z|=k-2\ell+X,\qquad 0\le U\le |Z|.
\]

## 1. Tres grados arbitrarios

Supóngase grado interior de H al menos h, grado de H hacia O al menos g y grado de O hacia H al menos r. Poner $R=\min(h+1,r)$. Si
\[
             I\le R+g,\qquad X+U\ge k-2R,                         \tag{1}
\]
cabe T. Se supone $r\ge1$.

Por el teorema de Kőnig en el bosque de ceros, su mayor conjunto independiente tiene tamaño $|Z|-\mu=(k-2\ell+X+U)/2$. Por (1) se pueden escoger $j=\max(0,I-R)$ ceros mutuamente no adyacentes. Se tiene $j\le g$. Al crecer el árbol de las no hojas se mandan exactamente los j elegidos a O y todos los demás a H. Los envíos a O cuentan con padre en H y grado hacia O suficiente. Los envíos a H con padre en O cuentan con grado al menos $R\ge I-j$. Con padre en H basta $I-j-1$ por no haber lazo en la posición del padre. Toda hoja original tiene padre en H. Esto prueba la inclusión, sin pedir que las estrellas centradas en los elegidos se solapen.

## 2. Obstrucción necesaria en la franja central

Para las cuotas (1) de [irregular](irregular.md), incluso con número ilimitado de excepciones de pérdida hasta q, tomar $g=r=d-q$, $h=k-d-q$, con $d>q$ y $h\ge0$. Si $d\le(k+1)/2$ basta
\[
                 \ell\ge k-2d+2q,\qquad X+U\ge k-2d+2q.
\]
Si $d\ge(k+1)/2$ basta
\[
                 \ell\ge 2q-1,\qquad X+U\ge 2d-k+2q-2.
\]
En particular en la franja entre $k/2-64q$ y $k/2+q$ un árbol ausente o tiene menos de $130q$ hojas, o tiene $X+U<130q$. La segunda posibilidad puede ocurrir para árboles arbitrariamente grandes y de muchas hojas.

Para verlo, tomar un camino de $4m$ vértices y añadir una hoja en cada posición de los primeros y los últimos m vértices, con $m\ge2$. Las $2m$ no hojas centrales forman un camino par en Z, sin exceso y con emparejamiento perfecto. Aquí $k=6m$, $\ell=2m$, $a=b=3m$ y $X=U=0$. Para $d=3m$ y pérdida $q=1$ falla la segunda condición de (1) por dos unidades. Esta familia ilustra el límite del criterio, sin ser contraejemplo al problema 580.
