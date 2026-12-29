# Revisión adversarial de órbitas de un emparejamiento

29 de diciembre de 2026 UTC. Revisé [órbitas](810/orbitas.md), incluyendo los dos resultados externos empleados en la demostración. No encontré fallo en la cota uniforme. No he comprobado la prioridad respecto del artículo al que se refiere el primer párrafo.

## Energía, fibras y grupos

El [teorema 5.4 de Tao, pp. 17–18](https://arxiv.org/pdf/math/0601431#page=17) se aplica a $A=P^{-1},B=P$. Su energía de productos es la indicada y para conteo las cardinalidades son iguales. La hipótesis de contradicción da $E(A,B)\ge\epsilon|P|^3$ y $|P|\ge\epsilon^{1/3}n$. La traslación a derecha que da para B se convierte en traslación a izquierda conjugando el grupo aproximado. Para cada fibra de $S^k$, si $ab=a'b'$ con $a,a'\in H$ y b, b' en esa fibra, la igualdad de proyecciones da $\pi(a)=\pi(a')$ por cancelación a derecha. Por la inyectividad en H queda $a=a'$ y luego $b=b'$. Así $C_k$ es uniforme. La consecuencia para un trozo de tamaño lineal en un traslado se verifica también directamente por Cauchy aplicado a sus diferencias, en un conjunto de tamaño $O(n)$ tras la posible conjugación.

En la construcción del subgrupo abeliano, $C_T(B)$ es normal por la normalidad de B, contiene B por conmutatividad y el cociente no trivial cortaría al centro de $T/B$. El grupo generado por B y un representante de ese corte es normal, pues cada conjugado del representante está en la misma clase módulo B. También es abeliano, lo que da la contradicción. Si todos los subgrupos abelianos tuvieran orden acotado, el número de primos distintos y cada orden de Sylow estarían acotados. Esto controla la elección de A para cualquier secuencia de órdenes crecientes.

## Productos del cubo y conmutación

El cociente de primeras coordenadas de dos bases de la misma clase izquierda $zA$ está en A. Cada proyección participa en a lo sumo $|V|$ parejas, porque fijada la primera base la proyección determina la segunda. La pérdida por el descarte de hasta $4^R$ proyecciones es lineal y el recuento inicial cuadrático para R fijo. Al anteponer g se exigen bases v y vg ambas válidas para la lista antigua, lo que da en efecto el cubo ordenado con proyecciones diferentes. Los productos sin base son diferencias de dos puntos de U y pertenecen a S. No hace falta que el producto del cociente de un par esté en U.

Para $i<j$ de la sublista homogénea se tiene $g_i^{-1}g_jg_i=g_j t$ con t a la derecha. Por tanto $g_i^{-1}c_\ell b_\ell^{-1} g_i=(c_\ell t)(b_\ell t)^{-1}=c_\ell b_\ell^{-1}$ si i es anterior a ambos. Esto basta para mover cada $w_\ell$ a la izquierda de todos los factores anteriores y para la conmutación mutua. No se supuso t central. Los productos modificados son distintos en proyección por el cubo original, incluso al dividir todos a derecha por el mismo producto. El vacío queda incluido. Los parámetros de Ramsey y el umbral de densidad al elegir R pueden depender de las constantes de fibras. Éstas se fijaron antes e independientemente de R.

## Las palabras y las cruzadas

El [teorema de Hales–Jewett de densidad](https://arxiv.org/abs/0910.3926) vale para el alfabeto de cuatro letras. La densidad es en palabras, no en el número de imágenes distintas. Para cada palabra la aplicación $z\mapsto s_\beta z h_\alpha$ es biyección de G, sin exigir conmutación entre s y h. Con $\beta$ fijo, $d_0^{-1}d=h_{\alpha^0}^{-1}h_\alpha$. Al multiplicar por $h_\alpha^{-1}h_{\alpha^0}$ queda la identidad, validando la fibra de $S^5$. La igualdad de los colores de las dos primeras palabras da
$x(e)=x(d)s_\alpha^{-1}s_{\alpha'}=x(d)s$ porque comparten la misma referencia. Los $h_i$ conmutan entre sí y los $s_i$ entre sí, lo que da correctamente las imágenes $d,dh,s^{-1}d,sdh$. Como h no es neutro, son distintos d y e. Los valores de las cruzadas son $x_d^{-1}x_e e=se$ y $x_e^{-1}x_d d=s^{-1}d$, en el orden requerido.

La construcción por traslación de colores cubre cada órbita de celdas exactamente una vez. La condición de diferencias distintas en el emparejamiento local sí es importante. Por ejemplo si D sólo contiene el neutro y se permitieran muchas celdas con la misma diferencia, la diagonal entera tendría energía cúbica en las coordenadas de la nota y satisfaría la exclusión de cruzadas.
