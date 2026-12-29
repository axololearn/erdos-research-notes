# Revisión del corte de rango, las piezas y las capacidades

29 de diciembre de 2026 UTC. Revisión adversarial por IA de [rango-afin](644/rango-afin.md), versión $k\ge4r+40$, y del lema de [intercambios](644/paridad.md). Sin objeción invalidante. El argumento requiere la familia completa de soluciones de peso k.

## Cortes y representaciones

El lema de intercambios sobre $2d+1$ puntos admite puntos repetidos en la representación vectorial. En un emparejamiento de rango máximo, una diferencia de una dependencia puede suprimirse sin cambiar el espacio generado. El punto libre y los extremos de las parejas dependientes quedan así en una clase común. Si hubiera un extremo de otra pareja fuera de esa clase, intercambiarlo con uno de la dependencia añade el mismo vector nuevo a dos diferencias, y a la suma de la dependencia se añade ese vector una única vez. El espacio nuevo contendría por tanto al antiguo y aumentaría de dimensión. Esto verifica la base de diferencias y la posibilidad de ajustar todos los tamaños del intervalo, también si $d=0$.

La proyección al rango R de las diferencias en el corolario es posible extendiendo una base de su espacio. Tras elegir $w+R$ puntos que contienen una base aumentada proyectada, los $w$-subconjuntos dan los $2^R$ valores pues $w\ge R+1$. Cada valor debe ser la suma del vector fijado proyectado y de la suma de un j-subconjunto en esos mismos $w+R$ puntos. Los valores distintos requieren subconjuntos distintos, aunque una fila no esté unívocamente determinada. La cota numérica da $(11/4)(27\cdot5/4+1)=1529/16<96$, $96^5=8153726976<2^{33}$ y $R>k/4-10$. Para $j=0$ ni siquiera hace falta la estimación del binomial.

Con rango aumentado m toda relación tiene peso par. Fuera del soporte de tamaño a lo sumo m de un representante básico, las columnas restantes de longitud $L\ge2m+1$ tienen núcleo de dimensión al menos $L-m>L/2$. Si todos sus pesos fueran múltiplos de cuatro, la identidad del peso de la suma de dos relaciones daría ortogonalidad mutua también cuando ambas coinciden. Ello contradice la no degeneración de la forma estándar. En sentido inverso, en un soporte de tamaño al menos $m+3$ sobran tres grados de libertad, y la paridad de la mitad del peso de una relación es la de $\binom{\mathrm{peso}}2$. Sobre tres parámetros libres, el polinomio de grado dos suma cero porque todo monomio omite alguna variable. Como el origen aporta cero, no pueden aportar uno los otros siete vectores. La relación de peso múltiplo de cuatro se borra dentro del soporte. Ambos argumentos funcionan si S es cero y el representante de uno de los residuos es vacío.

## Espacio principal

La optimización sobre el complemento de D y $D'$ da $b\le3(r-d)$ aun si ese complemento ya perdió rango. Para cada $X\subset O$ da $|O\setminus X|\ge3(\mathrm{rk}(O)-\mathrm{rk}(X))$. Consulté la [fórmula de unión, teorema 16 y corolario 17 en la página 8](https://kostochk.web.illinois.edu/math583/matroids3.pdf#page=8). Ésta es exactamente la condición de tres bases disjuntas.

Si S no está en P, es alcanzable en V por existir alguna fila. El promedio de tamaños de soportes de los funcionales elegidos es a lo sumo $(|Y|+z)/2$. Los soportes son transversales pues la suma por fila es uno al proyectarla por el funcional. Resultan más de $r+1$ columnas en la clase de S. Un representante v fuera de D existe aunque todas esas columnas se hayan retirado al elegir O. El conjunto $O\cup\{v\}$ evita D, justo la condición que necesita la minimalidad de $D'$, y para D basta la minimalidad global. La cota $|Y|\le3r-d+6<t$ contradice la ausencia de filas en O. En la alternativa $S\in P$, la misma separación da $p\le d+1$, $p'\le d+3$ y deja $|O|\ge w+d+3$.

La maximización de I implica independencia de las imágenes de T en el cociente. Puesto que $h\le r-d<w$, T se completa a w puntos en $O\cup T$, y su fila interna no puede usar T. Esto da $h\le j$. Ambos tamaños auxiliares q y $q'$ están entre d y $|O|-d$, son pares y sus subconjuntos de suma cero en O no usan D. Al completarlos con T se puede retirar la fila contenida. Para $q'$ el resto tiene además el residuo $-k$ requerido, por lo que ambas aplicaciones de minimalidad en (2) son válidas.

## Capacidad y suma final

La multiplicidad de cero es entera porque $k+p$ es par y $k+p'$ es múltiplo de cuatro. Para su signo rehice los cuatro incrementos $2q+q'-3u$ y obtuve $(0,5,2,3)$ con u en residuos de 0 a 3. El margen de tres crece al menos hasta cinco precisamente en el único caso difícil. Su cota inferior de reserva sale de $4t-3k+4(j-h)-2p-p'\ge3+4(p'-3)-3p'=p'-9$. Para la etiqueta 4 basta $k>2p+2p'$. Sustituir las multiplicidades en las filas 1, 2 y 3 da $k+p,k+p,k+p'$ respectivamente. Cada índice con bit alto uno selecciona exactamente una etiqueta por clase, sumando k.

Las piezas mínimas en el cociente tienen a lo sumo $M=r-d+1$ puntos, incluso si son lazos unitarios. El balance de cada par de etiquetas mantiene diferencia a lo sumo M. El reparto auxiliar sigue siendo válido para capacidades no enteras. Si el primer fallo mide $x\le M/2$, la carga previa es estrictamente mayor que $6M-6x$. Si $x>M/2$, cinco piezas anteriores sumarían con la fallida más de $3M$. Puesto que cuatro etiquetas tienen capacidad al menos M, debe haber una pieza en cada una, sin más piezas ni etiquetas ocupadas. Las otras dos capacidades son entonces menores que x. Las opuestas superan $2M-x$, así que sus cargas superan $2M-2x$. Sumando B y la fallida resulta más de $4M-x\ge3M$, contradicción.

Tras el reparto, las plazas libres en A y C son al menos $k/4-p'/4-M$, en B al menos $k/4+p'/4-M$. De $p'\le d+3$ resulta $2\ell\le d$. Los gastos por etiqueta en A y C son a lo sumo $\lceil d/2\rceil+\lceil(d-2\ell)/2\rceil\le d+1-\ell$, y en B a lo sumo $2\lceil d/2\rceil+\ell\le d+1+\ell$. En Z se usan exactamente $\ell$ por etiqueta. La longitud para ampliar las tres bases está disponible pues $j\ge p'-3$ y $p\le d+1$ dan $|O|\ge7k/4-3r+2d-4$. Las etiquetas 2, 1 y 7 dan tres formas lineales independientes. Al modificar cada pareja se añade el tensor de su forma y su diferencia de columnas, sin modificar tamaños ni las etiquetas fijadas en piezas. El error inicial es lineal pues los objetivos son cero en el plano del bit alto cero y S fuera, y las sumas de cada etiqueta exterior pertenecen a P. Finalmente C es visible en 1 y 2 y A en 3, como requieren los borrados. Repeticiones entre las siete filas no salvan la hipótesis, pues el número de miembros de la familia es mayor que t por transversalidad.

## Márgenes adicionales

Recomprobé las desigualdades de tamaños y capacidades como restricciones enteras lineales con divisiones euclidianas y restos en Z3. No se necesita la herramienta para la siguiente reducción. Con $k\ge4r+24$ ya se tiene $n\ge7r+42$, $t\ge3r+18$, de modo que todas las comparaciones de rango anteriores conservan holgura. Se tiene $k/4-M\ge d+5$, suficiente incluso para $d+1-\ell\le d+5-p'/4$. Todo lo demás se mantiene. Al tomar $R=\lfloor(k-24)/4\rfloor+1>k/4-6$ el corolario con $1/27$ vale por la misma prueba para $k\ge1080$.

Se puede reemplazar $1/27$ por $1/26$ para $k\ge12600$ con el corte mejorado o $k\ge21000$ con el original. Con $y=2/65$ y $j\le k/26$, usar
$$
 \binom{w+R}{j}\le (1+y)^{67k/52} y^{-2k/52}
  <2^{k(1/4-1/2100)}.
$$
La segunda desigualdad equivale a $67^{67\cdot2100}<2^{2\cdot2100+52\cdot524}65^{65\cdot2100}$, verificada también con enteros exactos. Esto contradice $2^R\le\binom{w+R}j$. Ninguna de estas observaciones cubre subfamilias arbitrarias.

## Apéndice sobre la revisión de constantes a $4r+13$

Releí la versión actualizada que toma $k\ge4r+13$ y $n\le(7/4+1/26)k$ para el corolario sin restricción adicional sobre $k\ge1$. No encontré fallo. Las estimaciones de la sección anterior eran suficientes y quedan superadas por este ajuste.

* Si hay una violación del corolario, $0\le j\le k/26-3/4$ obliga a $k\ge20$. Entonces $R=\lfloor(k-13)/4\rfloor+1$ es positivo y $R>k/4-13/4$. La entropía a tamaño real $N=67k/52$ crece con N. Su tangente en $k/26$ tiene pendiente $\log_2(65/2)>5$. La pérdida sobre la tangente al trasladarse a j es por ello al menos $15/4$. La cota estricta $f(k/26)<k/4$ equivale a $67^{67}<2^{15}65^{65}$, comprobada con enteros. Esto contradice la exigencia $2^R\le\binom{w+R}j$. El caso $j=0$ sigue siendo directo.
* Para $\ell=\max(0,\lceil(p'-9)/4\rceil)$ la multiplicidad entera de cero alcanza $\ell$ y la de 4 también. Se tiene $4\ell\le p'$ y $2\ell\le d$ por $p'\le d+3$, incluyendo $d=0$. Los pares adicionales $(1,3),(6,7),(2,5)$ tienen las diferencias binarias $2,1,7$ y usan una sola vez cada una de las seis etiquetas de A, B y C. Así tras distribuir las mitades inferiores el gasto por etiqueta es exactamente $d-\ell$ en A y C y $d+\ell$ en B. Basta $k/4-M\ge d+9/4$, válido para el nuevo corte. Las demás reservas sobreviven al ajuste.
* Ejecuté el [control independiente](../experiments/644/affine_bounds.py) desde la raíz mediante Python 3 con el paquete z3-solver disponible.

      python3 -B experiments/644/affine_bounds.py

  El verificador exige factibilidad de las hipótesis de cada grupo y busca un contraejemplo por negación de cada desigualdad, sin límite superior en los parámetros. Se obtuvieron 7 pruebas de corte de rango, 1 y 2 de piezas, 9 de separación, 7 de reservas, 18 de multiplicidades y 20 de capacidades, junto con ambas comparaciones enteras de entropía. No formaliza la reducción a estas hipótesis ni el argumento de matroides.
