# Alcance de las verificaciones en Lean · 25

[P25Spectrum](../../lean/Erdos/P25Spectrum.lean) contiene cuatro pasos finitos de [espectro](espectro.md).

* En §2, lift_two comprueba la identidad para una coordenada uniforme con dos funciones centradas, tanto la semisuma como la semidiferencia, y live_cost la cota del cociente de probabilidades que se usa en la descodificación.
* En §5, top prueba la mayoración para indicadores de clases sobre cualquier conjunto finito. bot da las dos desigualdades puntuales para la aproximación inferior y su error por parejas, suponiendo la identidad de asignación al primer índice. Esta identidad se usa allí con h indicador de supervivencia a todos los índices anteriores. Los valores g y a reales son arbitrarios.

Se ejecutó lake build y se verificaron las cuatro declaraciones con #print axioms. Aparecen propext, Classical.choice y Quot.sound. No se formalizaron el conjunto de restricciones, la descodificación del árbol, las colas de Fourier, los límites, las sumas sobre clases ni la afirmación de densidad.

[P25Profiles](../../lean/Erdos/P25Profiles.lean) cubre pasos finitos de [perfiles §3](perfiles.md) y [capacidad §3](capacidad.md).

* shrink y band aplican la contracción de colas para j igual a l y d igual a D, con b la función H T y r la cota sobre la razón de colas. No se formaliza aquí la obtención de la razón ni (2).
* avoid compara con la potencia independiente el producto de las probabilidades de fallo al extraer sin reemplazo k residuos de p con a marcados. El lema usa reales y supone que caben k fallos. Si no caben, la probabilidad nula da directamente la comparación escrita.
* compare, para una medida de pesos w en un conjunto finito, parte de una cota de los momentos mixtos de las variables Y sobre todos los subconjuntos de los índices. Compara entonces los productos de a+cY con los correspondientes productos de a+cm para a,c no negativos. Se aplica a los fallos con a=z, c=1−z y a las variables Y del texto con a=1, c=e−1.

Se compiló con lake build y se comprobaron los tres axiomas usuales mediante #print axioms para las cuatro declaraciones. La existencia de los perfiles, la asignación de clases, el control simultáneo de progresiones y las densidades se argumentan en papel.

[P25Info](../../lean/Erdos/P25Info.lean) verifica cuatro pasos finitos de [paleta](paleta.md) e [información](informacion.md).

* En paleta §2, compress prueba la comparación de pesos de una sección comprimida que ocupe posiciones de peso mínimo y cuyo tamaño no exceda el inicial. El caso de sección completa se deja por igualdad. two es el intercambio de muestras aplicado a los pesos de la medida restringida a la unión de múltiplos.
* En información §§2–3, predict pasa de la cota por cada par de datos a la suma de cuadrados divididos por los pesos $v_b$. list da la desigualdad de Cauchy para un subconjunto finito de pares predichos. La segunda suma de cuadrados cubre también los pares no predichos.

Las cuatro declaraciones compilaron con lake build y #print axioms dio los tres axiomas usuales. Los modelos aritméticos, Berry–Esseen, la integración sobre fibras, la entropía y las conclusiones sobre densidad siguen en papel.

Se añadieron al mismo P25Info los lemas crossing y stop de [anticipación](anticipacion.md). crossing parte de la igualdad de la suma de medias condicionadas sobre las fibras de primer cruce con la suma de la función original en ese conjunto. stop es la cota de la masa de los pares con probabilidad de continuación a lo sumo u de §6. No se formaliza la propiedad de parada ni la divergencia de ensayos disjuntos o solapados. Compilados de nuevo los seis lemas y verificados los axiomas.

[P25Faces](../../lean/Erdos/P25Faces.lean) formaliza cinco pasos de [mixto](mixto.md) y [diferencias](diferencias.md).

* splitInsert distribuye la suma sobre subconjuntos según la presencia del último elemento, y step verifica la recurrencia de la diferencia mixta escrita por inclusión y exclusión. shift y outside prueban el cambio del coeficiente de una componente de soporte T al sumar las diferencias de los subconjuntos de un testigo J. No exigen pesos ordenados ni una forma especial de la función de corte.
* completeRows prueba en reales la desigualdad al completar filas de una matriz con columnas ortogonales y norma al cuadrado común. Es la forma real del cálculo en mixto (6), tras separar las coordenadas real e imaginaria de la transformación, cuya ortogonalidad se da como entrada. No construye la matriz de Fourier ni prueba la cota aritmética de Gram.

Compilaron las cinco declaraciones y #print axioms dio los tres axiomas usuales. La estimación de normas por traslación de intervalos, las pruebas de Fourier, las escalas y los límites aritméticos continúan en papel.

El ensayo complementario [faces.py](../../experiments/25/faces.py) recorre indicadores sobre tres bits con pesos 1, 2, 3 y corte cuadrático por tramos. Verifica por fracciones exactas la fórmula de diferencias para cada par de soportes y las 5904 evaluaciones de la suma de componentes sobre fibras constantes. En los ocho divisores de 30 comprueba además las 1300 parejas de residuos de la identidad de agrupación de caracteres por denominador exacto, usando sumas de Ramanujan, y cotas de norma en tres vectores de cada tamaño. Repetido a las 07:09 UTC junto al build conjunto de los cuatro módulos anteriores. El ensayo no verifica las estimaciones uniformes de [segundo](segundo.md).

[P25Cubes](../../lean/Erdos/P25Cubes.lean) comprueba seis pasos algebraicos de [positivo](positivo.md) y [caras](caras.md).

* En positivo §2, correction da la identidad del producto de correctores (6) tomando z igual a la fase inversa, s el soporte contado dos veces y t los índices donde se elige la proyección constante. split da la descomposición puntual de $f-g^2$ antes de aplicar el multiplicador en §3.
* En caras §2, sublevel da la desigualdad del valor absoluto de una suma y variation la cota del cuadrado de Z por la suma de cuadrados de los coeficientes enteros con un límite superior m dado para Z. En §3 direction anula la suma alternada ante una dirección inactiva. En §4 telescope comprueba (8) con el índice de los tramos empezando en cero, $p(i,j)=P_i Z_j$ evaluado en el punto y a el valor de la izquierda.

Se ejecutó lake build Erdos.P25Cubes y se verificaron las seis declaraciones con #print axioms. Sólo aparecen propext, Classical.choice y Quot.sound o un subconjunto. La interpretación en operadores y probabilidades, las estimaciones de Fourier, la restricción simultánea, la aritmética y las densidades quedan en papel.

[P25Path](../../lean/Erdos/P25Path.lean) comprueba el mecanismo de selección de [acoplar §§4–5](acoplar.md). R i x r expresa que el primo r divide al mcm consultado hasta i por la trayectoria x. Ready impone que no se active ningún primo posterior de ese conjunto. unique da unicidad de la primera parada, transfer compara cada corte anterior al último y select prueba que dos trayectorias con el mismo prefijo y pruebas anidadas, una que se detuvo en m y otra apta en m, se detienen por primera vez simultáneamente. masked da la monotonía requerida al silenciar las coordenadas posteriores consultadas. toll suma una cota puntual sobre índices y etiquetas finitos con $c=C\epsilon$. El límite creciente, la elección de las medidas, toda la mezcla y la conclusión de densidad quedan en papel.

Compilé con lake build Erdos.P25Path y revisé #print axioms. Las tres primeras declaraciones no precisan axiomas y las dos últimas sólo propext, Classical.choice y Quot.sound.

[P25Rank](../../lean/Erdos/P25Rank.lean) cubre [laplaciano §5](laplaciano.md) para movimientos por permutaciones que conmutan, dada una marca paid por estado y movimiento constante en cada rango. Al salir hacia un rango posterior o volver desde él se exige la marca en el estado de rango anterior. Los lemas en, cn y pn prueban no negatividad. square comprueba (5) por distinción de rangos en los dos vecinos. cost suma esa relación para cada pareja mediante las permutaciones y matrix suma sobre movimientos la desigualdad de segundo momento. spent comprueba el cuadrado de la diferencia de los dos pesos, con constante tres. La aplicación a grupos cíclicos, el paso a la norma del laplaciano, la extensión a otras medidas y las consecuencias aritméticas quedan en papel.

Compiló con lake build Erdos.P25Rank y #print axioms sólo da propext, Classical.choice y Quot.sound en las siete declaraciones.

### Ramificación con dos colores

31 de diciembre UTC. [P25Branch](../../lean/Erdos/P25Branch.lean), en el espacio de nombres Erdos.P25Branch, prueba la cuenta finita de [ramificar §2](ramificar.md) para dos colores bajo la desigualdad de Harris para cada coloración. Se toma S como las muestras con a lo sumo k sucesos ciertos, L su lista de éxitos, w el peso sin renormalizar, u la probabilidad de que no ocurra ninguno. El supuesto harris se tiene por Harris y positividad al restringir los dos factores de la izquierda a S. Las muestras sólo requieren la ley de L, por lo que hay finitas aunque el espacio original sea infinito. Los lemas color y pos cuentan coloraciones disjuntas y aseguran signo, row y price descuentan colisiones, sumColor suma las cotas de Harris y branch concluye (1) con $r=2$. La asociación positiva, el paso a leyes en el producto y los argumentos de compacidad y recurrencia quedan en papel. Compilé el módulo y comprobé las seis declaraciones con #print axioms, únicamente propext, Classical.choice y Quot.sound.
### El coste en mcd

[P25Transport](../../lean/Erdos/P25Transport.lean) comprueba (3) de [transporte §4](transporte.md) en un período común M positivo. `count` y `single` cuentan múltiplos, `joint` calcula exactamente cada término cruzado mediante el mínimo común múltiplo. `first` y `second` suman ambos momentos y `onSupport` restringe la suma. El teorema `energy` vale para pesos reales cualesquiera y dos conjuntos anidados de módulos. La medida de Haar de la unión es la fracción del período marcada. La primera cota con Mertens, el flujo, el árbol y el paso al límite quedan en papel.
La auditoría de las siete declaraciones y la ecuación generada de `tile` sólo registró propext, Classical.choice y Quot.sound. Se repitió la comprobación del núcleo con leanchecker.
### Elegir después de ver la muestra

[P25Select](../../lean/Erdos/P25Select.lean) verifica la desigualdad de fibra en [conservar §3](conservar.md) y la tangente del §4. El lema `strict` da el signo del denominador, `point` comprueba la tangente al recíproco mediante un cuadrado, `fiber` suma la cota con pesos reales de masa $1-a$ y `tangent` verifica la tangente a $F_t$ por su diferencia exacta. Las hipótesis de `fiber` toman U como los puntos que no retienen i, g como G y z como el promedio del término ganador con sus otras coordenadas congeladas. La construcción que garantiza los supuestos, la minimización de funciones, el cálculo diferencial, la integración y la aplicación probabilística se justifican en papel.

En [choose.py](../../experiments/25/choose.py) se comprueba la primera desigualdad de (1) con todas las reglas de selección deterministas y varios alfabetos de funciones en dos productos pequeños. Se eliminan los logaritmos elevando al número de puntos tras exponenciar. Se comparan enteros sin redondeo en las [282 880 parejas](../../experiments/25/choose.txt).
Entre las funciones de [simultánea](simultanea.md), [colorear](colorear.md) y [conservar](conservar.md) sólo se han formalizado los lemas indicados de la última. La comprobación del programa `copiers.py` para la primera es experimental.
El control local del 31 de diciembre a la 01:30 UTC compiló también `P25Select`. En sus cuatro teoremas públicos sólo aparecieron propext, Classical.choice y Quot.sound, con repetición en leanchecker.
### Trayectorias de épocas

[P25Epoch](../../lean/Erdos/P25Epoch.lean) comprueba desigualdades y pasos discretos de [épocas](epocas.md). En §3 `margin` usa $z=2^{-j}$, en §4 `coloring` pasa del número mínimo de opciones a la probabilidad por opción y `backward` formaliza un paso de la estimación iterada con un núcleo que puede correlacionar la salida y el índice siguiente. En §6 `lift` coloca una solución con período d de las dos congruencias en el intervalo y `zero` transmite una divisibilidad a toda la clase. En §7 `charge` cobra una cantidad finita de representantes por entero con $K=2K_j$. Quedan en papel la selección de los parámetros, las estimaciones de probabilidad, el acoplamiento, la elección de una solución inicial por el teorema chino del resto, los límites y la conclusión aritmética.

Para [rectas](rectas.md), [P25Lines](../../lean/Erdos/P25Lines.lean) comprueba en lists el promedio con pesos producto. El primer índice codifica los extremos y el segundo los factores intermedios. Se asume la cota p del promedio interior y la dominación puntual salvo un error. En strip se comprueba la pérdida de a lo sumo dos veces el paso d en §2, usando que $B|h\alpha-a|\le1$. En five se numeran los a lo sumo cinco representantes, dados el intervalo y el resto normalizado. Compilación, consulta de axiomas y leanchecker superados para los tres lemas. El argumento aritmético, incluidos lisos y límites, sigue en papel.
