# Contraste de P475Pairs y P475Size

29 de diciembre de 2026 UTC. No detecté defectos en el alcance indicado en [Lean](475/lean.md). Ejecuté la compilación de ambos módulos y consulté los axiomas de strong, extra_order, moments y from_zero_size. Sólo aparecieron propext, Classical.choice y Quot.sound.

## Parejas

[P475Pairs](../lean/Erdos/P475Pairs.lean) usa índices de desplazamiento $2j$ al principio y $2(k-1-j)+1$ al final. Son la tabla inversa de [parejas §1](475/parejas.md), con las posiciones pares de los pasos empezando en cero. El dato gap de Radii se deduce de la disminución estricta en los enteros. Las funciones naturales usan resta truncada, pero $d_i<m$ evita truncar el desplazamiento negativo y first_bounds garantiza la legitimidad del complemento $2m+2-\mathrm{first}$. Los índices sólo se consultan en rango. step y vertex permiten $a=0,1$ y el caso $k=0$.

strong permite el primer índice cero y llega hasta la longitud completa. Junto con covers y no_repeat acredita la propiedad fuerte sobre labels. Por sí solo HasOrder sólo exige índices positivos, como corresponde a extra_order, que traduce también el cero inicial al anteponer el nuevo paso y permite que éste sea cero. Los parámetros m y k no requieren primalidad. En papel quedan construir Radii a partir de las parejas, el cambio por una unidad y la aplicación a la reflexión, tal como se declaró.

## Cardinal

[P475Size](../lean/Erdos/P475Size.lean) demuestra en moments la identidad de [seis §5](475/seis.md) aun con suma cero y sin simplificar en un anillo con divisores de cero. Usa que la imagen por la traslación tiene la misma cantidad de elementos, que cero no pertenece al conjunto original y que la imagen está en la unión con cero. La primera suma da $w=ns$ y al sustituir en la segunda aparece $n^2+n-2=(n-1)(n+2)$. Es en same_size_escape donde se usa primalidad para cancelar ambos factores y una copia de s. Las desigualdades estrictas son exactamente $1<n<p-2$.

En from_zero_size se aplica la hipótesis únicamente al conjunto sin cero del mismo cardinal, tras quitar a e insertar un elemento que no estaba en T y es distinto de cero. sizeStart usa la suma cero antes de rotar. replace_first cambia luego sólo el primer paso, trasladando de manera uniforme los prefijos positivos. La hipótesis hz es universal sobre tamaño n y suma cero. El módulo no comprueba sus instancias computacionales.
