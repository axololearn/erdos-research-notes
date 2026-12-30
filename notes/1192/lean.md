# Alcance verificado en Lean del 1192

29 de diciembre de 2026 UTC. [P1192Repair](../../lean/Erdos/P1192Repair.lean) verifica el paso finito de [restringidas §4](restringidas.md). En cualquier monoide conmutativo aditivo finito de tamaño N, para $D,m\le N$ con $D^r\le N$ y
$$
                N^D(D^r)^m<N^m
$$
existen m blancos de modo que todo A que los cubra cumple $|A|>D$ y $E_r(A)\ge(D+1)^r$. La demostración usa la extensión a tamaño D y cuenta todos los conjuntos de ese tamaño. El lema hard admite el criterio más preciso $\binom ND\binom{D^r}m<\binom Nm$. El lema ratio compara las fracciones de muestras sin reemplazo.

Se ejecutó lake build Erdos.P1192Repair y la impresión de axiomas de hard y hard_with_energy. Sólo aparecen propext, Classical.choice y Quot.sound. No están formalizados la sustitución logarítmica, el argumento de probabilidad de la cota superior ni la transferencia a enteros.

El [programa de cuentas](../../experiments/1192/coste.py) halla, para ambos criterios y usando enteros exactos, el primer D no descartado. Para $N=1000^3$ y $m=6907$ los límites inferiores de cardinal son 568 y 630. El valor redondeado de W sólo se imprime como referencia. El orden de la cota inferior sin restricciones ya figuraba en el [teorema 1 de Hong](https://hexagonmath.org/pdf/2612.07915v1). Las cotas mecanizadas aquí son un contraste finito.

## Imagen de mapas polinómicos

[P1192Image](../../lean/Erdos/P1192Image.lean) prueba [imagen §1, las dos desigualdades de (1)](imagen.md) para todo cuerpo finito K de tamaño q. Se usa la versión dual de §5. El lema image_gap exige $0\le s<q-1$ y $(k(q-1)+s-1)b<D(q-1)$ con resta natural, lo que permite los valores de k y s de la nota. El teorema image_gap_power demuestra directamente
$$
 q^{\lfloor(D-1)/b\rfloor+1}\le 2b\,m
$$
para $D,b\ge1$, con m el número de puntos cuya fibra está vacía. Los datos son las D coordenadas como polinomios multivariados, la cota de grado total y la falta de sobreyectividad. No requiere una hipótesis de rango ni una cota de multiplicidad. El ejemplo óptimo con normas, los grados distintos, el refinamiento por segundo peso y el análisis de energía cuadrática siguen en papel.

Se ejecutaron lake build Erdos.P1192Image y la impresión de axiomas de image_gap e image_gap_power. Ambas dependen sólo de propext, Classical.choice y Quot.sound.

## Energía cuadrática

[P1192Quadratic](../../lean/Erdos/P1192Quadratic.lean) comprueba el paso de cuantización, suma y recuento de ceros a las dos desigualdades de energía de [cuadráticas §3](cuadraticas.md). El índice r de Lean es una unidad menor que el orden en la nota. En tile_bound se usa U igual al conjunto de caracteres no triviales, de tamaño $N-1$. Se añaden en papel la unidad del carácter trivial y la división por N. La identidad slope_id identifica el factor geométrico. La cuantización misma, su interpretación por Fourier, la singularidad y la aplicación a los mapas no están en el módulo. Se ejecutaron lake build Erdos.P1192Quadratic y la impresión de axiomas de tile_bound y singular_bound.

La impresión de axiomas de tile_bound y singular_bound dio propext, Classical.choice y Quot.sound en ambos casos.

## Traslación, derivada y orden general

[P1192Angle](../../lean/Erdos/P1192Angle.lean) comprueba la desigualdad puntual (5) de [ángulo](angulo.md), la combinación de las tres desigualdades de momentos con un error común, y el paso numérico final con o sin omisiones. [P1192Radial](../../lean/Erdos/P1192Radial.lean) comprueba el máximo de la cuadrática de [radial §4](radial.md), la separación numérica de §6 y la contradicción aritmética de [órdenes §5](ordenes.md) con denominador 17. En obstruction se usa la cota inferior para u y la desigualdad de Cauchy ya en el límite.

Se ejecutaron lake build de ambos módulos y la impresión de axiomas de angular, combine, prefix_bound, certificate, beta_bound y obstruction. Sólo aparecen propext, Classical.choice y Quot.sound. El análisis de Fourier, los límites, la interpretación combinatoria de los coeficientes y la aplicación a bases asintóticas quedan en papel.

La extensión finite_range en P1192Radial verifica por fracciones exactas las trece desigualdades numéricas de [ajuste §4](ajuste.md), incluyendo el extremo de la cota de la cola. La sustitución de $x=1/\binom r{\lfloor r/2\rfloor}$ se hace a mano. La monotonía que prolonga esa cota a todo $r\ge14$ y las deducciones de §§1–3 siguen en papel. Se repitieron la compilación y la impresión de axiomas, con los mismos tres axiomas estándar.

## Tres potencias impares

[P1192Powers](../../lean/Erdos/P1192Powers.lean) comprueba la recuperación algebraica de [dilataciones §§3–4](dilataciones.md). Cada etiqueta $\{[h],[j]\}$ se representa por $(h^2+j^2,h^2j^2)$. labels es el multiconjunto de las seis etiquetas. first, second y sixth verifican las sumas S, T y U de la nota y recover verifica la identidad
$$
 2592\prod_{t\in\{a,b,c\}}(z-t^2)
 =2592z^3-432Sz^2+648Tz-S^3-18ST+36U
$$
con tres factores contando repeticiones. El lema support obtiene igualdad de los conjuntos de cuadrados a partir de la igualdad de multiconjuntos de etiquetas, para cualquier cuerpo con $2592\ne0$, condición que se cumple en la característica de la nota. No se requiere una suposición sobre la separación de las seis etiquetas para esta implicación algebraica. Para aplicarla a conjuntos de superficies de ramificación necesitamos y demostramos en papel esa separación.

En la rama de dos pesos repetidos, repeated verifica la identidad de recuperación, cubic y quintic la eliminación de los parámetros de suma w, degree_terms da la expansión completa del numerador y leading_five su coeficiente de grado cinco cuando $c^2=4$. En la rama resonante de tres pesos distintos at_infinity son las expansiones cúbica y quíntica empleadas en el cálculo del polo. Las órdenes de anulación, la geometría de la ramificación, los grupos y la cuenta de puntos racionales siguen en papel. Se ejecutaron lake build Erdos.P1192Powers y las consultas de axiomas de support, repeated, cubic, quintic, degree_terms, leading_five y at_infinity, únicamente con propext, Classical.choice y Quot.sound.

En la ampliación del mismo módulo, discriminant identifica $3w\Delta=4U-w^3$ al partir de la ecuación cúbica. branch y double_pair verifican la especialización de [resonancia §1](resonancia.md) y localU y localF las expansiones empleadas sobre el divisor de [pares](pares.md). La deducción valuativa, las resultantes y el argumento de paridades permanecen en papel. Se recompiló y se consultaron los axiomas de los cinco lemas, de nuevo sólo los tres estándar.

Finalmente distinct_signs y distinct_centers comprueban ambos casos de la separación algebraica de etiquetas de §3, para el mismo solitario con signos opuestos y para solitarios de cuadrados distintos. En el segundo caso se permite sumar $c,e$ con igual cuadrado, incorporando cualquiera de las dos elecciones de signo. La aplicación a las seis etiquetas usa en papel estos dos lemas caso por caso y que el segundo peso está definido módulo signo, por lo que se pueden intercambiar los dos sumandos de una diferencia. Ambas consultas de axiomas, tras recompilar, dieron sólo propext, Classical.choice y Quot.sound.

## Dos ramas

[P1192Cones](../../lean/Erdos/P1192Cones.lean) prueba la disyuntiva de dos aplicaciones finitas sobre las unidades, la cota del exceso de preimágenes regulares y la consiguiente pérdida de imagen, admitiendo que haya preimágenes adicionales singulares. En [ciclos](ciclos.md), outside_pred demuestra que si una permutación tiene una entrada única en S entonces dos puntos exteriores distintos no pueden tener ambos su predecesor dentro. count_split comprueba el exponente de la bifurcación. No se ha mecanizado el lema geométrico de intersección de conos, el recuento completo de árboles, las series ni Lang–Weil. Se compiló directamente el módulo con Lean 4.37.0.

## Flujo y mitad de la brecha

[P1192Flow](../../lean/Erdos/P1192Flow.lean) comprueba la forma algebraica de la regla de la cadena, la identidad del cuarto momento gamma centrado y las cotas escalares de los extremos, el tamaño usado para las dos colas, el mínimo de la derivada, la inferencia por Cauchy desde la masa disponible y la combinación final de las desigualdades para K. En good_mass se usa como d la fracción normalizada de la norma del polinomio. En half_gap se toma ε como error común antes de multiplicar por H. Los pasos de integración, las estimaciones de Abel y de Laguerre y los límites probabilísticos de [mitad](mitad.md) no están formalizados. El [control por fracciones](../../experiments/1192/laguerre.py) contrasta la recurrencia y la ecuación diferencial en órdenes 2 a 500, los tres primeros momentos de la densidad hasta 100 y los coeficientes de los emparejamientos hasta 80. Se ejecuta con Python 3 desde la raíz mediante

~~~sh
python3 experiments/1192/laguerre.py
~~~

## Concentración de proyecciones

[P1192Planes](../../lean/Erdos/P1192Planes.lean) comprueba el cálculo de la desviación en [planos §5](planos.md), la identidad de covarianza al centrar, la suma de cuadrados bajo la hipótesis de ortogonalidad, la contribución inferior de un subconjunto con desviación fija y la eliminación de los factores comunes para dar la cota final. La interpolación, la geometría de las curvas y el refuerzo de [rectas](rectas.md) requieren justificaciones adicionales en papel. El archivo se compiló en Lean 4.37.0.


El teorema rectangle comprueba la cota completa por dos aplicaciones de Cauchy para la matriz real y los pesos arbitrarios de [rectas §3](rectas.md) en forma de sumas sin normalizar. La estimación aritmética de la suma de rectángulos sigue como demostración escrita.
