# Reglas digitales y de fase usadas juntas

30 de diciembre de 2026. [Antecedentes](frontera.md). Refinamos [automáticos](automaticos.md) y [celdas](celdas.md). En ambas notas seguiré la misma convención para la lectura de palabras y e denotará el idempotente de rango mínimo.

**Resultado.** La conclusión uniforme de celdas §1 sigue siendo válida si además la regla booleana puede usar como predicados la aceptación de las cifras del entero por autómatas finitos. Se fija la base común $b≥2$ y se acotan el número de autómatas y sus tamaños. Los autómatas y todas las pruebas de fase pueden elegirse según N. Así, aunque las reglas utilicen información conjunta de ambos tipos, una selección de densidad positiva contiene una cantidad lineal de cuaternas disjuntas con razón extrema menor que $1+ε$.

## 1. Fases con pesos automáticos

En el esquema de subsucesiones de celdas §2, dentro de una clase s y para cualquier lenguaje regular fijo, las variables z se equidistribuyen también con el indicador de ese lenguaje en intervalos fijos de x. El sentido preciso es que, para toda caja de z, el número de puntos del lenguaje en el intervalo de x y en la caja es el volumen de la caja por el número del lenguaje en el intervalo, más $o(N)$. No se exige límite de la segunda cantidad normalizada.

Basta ver que si una fase polinómica P de grado j y término superior α admite una suma ponderada de módulo $≥ηN$ sobre un intervalo de $[1,N]$, con peso indicador automático fijo, entonces
$$
                    \|qα\|\ll N^{-j},\qquad 1≤q\ll1 .        \tag{1}
$$
Las constantes dependen sólo del autómata, la base, j y η. Se pueden incorporar al autómata tanto la clase s como cualquier otra condición regular fija. Por el criterio de Weyl esto da la afirmación, ya que el coeficiente superior de una frecuencia no constante en z queda fuera del caso (1) por la elección de la subsucesión. Para aplicar el criterio se puede tomar primero una subsucesión donde converge la masa total dividida por N, con el caso de masa nula inmediato.

Permitir ceros a la izquierda añadiendo un estado inicial. Tomar R fijo grande y una potencia $B=b^k\asymp_{η,R,b} N$ con $2Bb^R≤ηN/4$. Para cada $r=0,\ldots,R$ dividir el intervalo en tramos completos alineados de tamaño $Bb^r$, ignorando los dos fragmentos extremos. Separar cada tramo por los últimos r dígitos. Alguna lista de la forma $a_r+b^r u$, $0≤u<B$, con u ocupando exactamente los mismos k sitios intermedios en el tramo, da media ponderada de módulo $≥η/2$. El peso como función de u sólo depende del estado después del prefijo y del conjunto de estados que acepta el sufijo fijado. El número de estas posibilidades es acotado independientemente de R y N.

Tomar R tal que $m≥16/η^2$ de esas listas tengan el mismo peso. Multiplicar las exponenciales por constantes de módulo uno para alinear las medias. Por Cauchy la norma cuadrática al cuadrado de la suma de las m fases así corregidas, con probabilidad uniforme en u, es al menos $m^2η^2/4$. La diagonal cuesta m. Dos fases para r y t distintos tienen por tanto producto escalar de módulo al menos $η^2/8$. Aplicar la observación de Weyl de celdas §2 a la diferencia. Su término superior es $(b^{rj}−b^{tj})α$ con multiplicador no nulo y acotado, probando (1).

## 2. Longitud y prefijo en la construcción digital

Fijar un lenguaje regular y una palabra aceptada
$$
                      U E W_1 E E W_2 E V                         \tag{2}
$$
de longitud m como en automáticos §4, con U no vacía. Se puede escoger la cuaterna h de automáticos con razón extrema tan cercana a uno como se desee. Además, para **toda** longitud l grande congruente a m módulo $|E|$, se obtienen $\gg b^l$ enteros n con las cuatro salidas $h_i n$ aceptadas, de longitud exactamente l y con prefijo U.

He aquí el ajuste a automáticos §§2–4. Para cada h fijar el bloque de identidad simultánea de longitud q, tomándola múltiplo de $|E|$ mediante repetición. Registrar en $Γ_h$ también la longitud de los bloques módulo q, con ley aditiva en esa coordenada. Los sándwiches por el bloque neutro no cambian la longitud registrada, por lo que sigue siendo un grupo. Cada proyección sobre G sigue siendo sobreyectiva. Definir ahora $N_i$ exigiendo que los otros tres componentes sean neutros **y que la longitud sea cero módulo q**. Aunque q pueda variar, los cuatro $N_i$ siguen siendo subgrupos normales de un mismo grupo finito y se estabilizan tras pasar a una subsucesión. En el argumento de los cuatro bloques todos tienen la misma longitud, de modo que la relación de cocientes tiene longitud cero y la conclusión (3) de automáticos se mantiene con estos subgrupos.

Fijar h suficientemente avanzada. Para cada uno de los finitos residuos posibles de l módulo q elegir las longitudes de los bloques superior e inferior de §4 de automáticos de modo que sumen l módulo q. Es posible porque ambas se incrementan libremente por múltiplos de $|E|$ más allá de un umbral y sus longitudes iniciales suman m. El producto de las correcciones pedidas pertenece al subgrupo de longitud cero. En la parte libre escoger también longitud múltiplo de q. Todo corrector necesario puede realizarse con longitud múltiplo de q y se pueden igualar todas esas longitudes a una sola, concatenando copias del bloque neutro. Hay así un coste fijo múltiplo de q en el bloque central aparte de la parte libre, cuyos dos extremos reciben el bloque neutro. Dada l grande en el residuo indicado, se obtiene la longitud libre por sustracción. El conteo de §4 de automáticos da $\gg b^l$ elecciones, como se afirmó.

## 3. La misma caja sobre los cuatro productos

Proceder por contradicción sobre una sucesión de N como en celdas. Se pueden fijar todos los autómatas y escoger un vector de sus respuestas y un residuo s módulo M de celdas que retengan una cantidad lineal de puntos seleccionados. Sea C el lenguaje regular que impone esas respuestas y ese residuo. Extraer una subsucesión donde
$$
 \mu_N=N^{-1}\sum_{n\in C,\ n\le N}\delta_{n/N}\ \longrightarrow\ \mu
$$
débilmente, con μ dominada por Lebesgue. Por §1 la medida conjunta de x y z tiende a μ por la medida de Haar de las variables z. Las pruebas tras la sustitución exacta y normalización de celdas §3 tienen límites localmente constantes fuera de un cerrado de medida nula para este producto. Así hay una caja abierta $I\times U_z$ de masa positiva, con cierre interior a la región de aceptación, en la que para todo N bastante grande cada punto de C con esas coordenadas queda seleccionado.

Tomar $m_N=\lfloor\log_b N\rfloor$, $N/b^{m_N}\to\kappa\in[1,b]$ sobre otra subsucesión. Elegir x en I en el soporte de μ tal que $\kappa x$ no sea racional de denominador potencia de b. Elegir t entero con $\kappa x/b^t\in(1/b,1)$. Una palabra inicial fija define un intervalo en base b que contiene en su interior este último número. Hacerla suficientemente larga para que el cierre esté en $(1/b,1)$ y su imagen por $b^t/\kappa$ esté en I. Para N grande, los números de longitud $l_N=m_N+t$ con ese prefijo quedan en NI y abarcan un entorno fijo de x en la escala n/N. Hay $\gg N$ elementos de C entre ellos. Fijar el residuo de $l_N$ módulo $|E|$ por extracción. Como los que omiten EEEE tras el prefijo son $o(N)$, se puede conservar un modelo (2) de C en este residuo ampliando el prefijo hasta U si hace falta.

Aplicar §2 a este modelo. La condición de que todos los productos por los $h_i$ fijos pertenezcan a C y empiecen con U es regular en n. Se multiplica desde las unidades con acarreo acotado, leyendo al revés y emitiendo las cifras finales del acarreo antes de decidir la aceptación, y se invierte el lenguaje. Imponer que todos tengan longitud $l_N$ sólo restringe n al intervalo
$$
          [b^{l_N-1}/h_1,\ b^{l_N}/H),\qquad H=h_4,
$$
cuyos extremos divididos por N convergen. Basta restringir además a $n\le N$, automático en las soluciones del §2 por el prefijo. Se mantienen $\gg N$ soluciones. Se aplica §1 al nuevo lenguaje, con error adicional $o(N)$ por redondear los extremos a sus límites normalizados. En este paso el lenguaje ya impone los residuos correctos a los productos y no se requiere un residuo de n.

Como en celdas §4 se escoge h con las razones suficientemente próximas a uno para que una caja de z alrededor de $(z_j^*/H^j)_j$, con $z^*$ interior a $U_z$, lleve los cuatro productos al interior de $U_z$ sin vueltas al multiplicar por $h_i^j$. El §1 deja una cantidad lineal de soluciones en esa caja, también cuando z es vacío. Cada una aporta los cuatro puntos buscados. El mismo borrado codicioso de celdas da una cantidad lineal de copias disjuntas. La extracción de subsucesiones prueba la uniformidad anunciada.
