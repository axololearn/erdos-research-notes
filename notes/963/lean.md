# Alcance formal del 963

30 de diciembre. [P963](../../lean/Erdos/P963.lean) comprobado con lake build Erdos.P963. Axiomas impresos en big, small y threshold, sólo propext, Classical.choice y Quot.sound. En [siete §3](siete.md) big suma los dos presupuestos si ambas partes tienen ocho o más, y small deduce las cotas catorce, quince y cinco en el caso restante. threshold da el paso de los límites 32 y 31 a la cota estricta n menor que 128. Siguen fuera de Lean la orientación y separación por cifras, las entradas afines, el teorema de He, los censos por secciones de conos y su aplicación a la extracción.

Para [diámetro §3](diametro.md), [P963Charges](../../lean/Erdos/P963Charges.lean) demuestra total, la suma de las cargas por columnas, y radius, la incompatibilidad si $H\le4v$. Debit recibe la desigualdad por columna con el exceso multiplicado por uno y los otros cargos por v. Las funciones h, b y r son respectivamente los números de huecos y fallos por columna, y la suma de excesos en ella. Las entradas de Kraft y los tres presupuestos tras aplicar la tabla siguen en papel, igual que las relaciones ternarias y la recurrencia por paridad. lake build Erdos.P963Charges y consultas de axiomas, sólo propext, Classical.choice y Quot.sound.

En [bosque §§1–2](bosque.md), [P963Forest](../../lean/Erdos/P963Forest.lean) verifica combine, suma de filas por diferencia de coeficientes, y reserve, que obtiene una representación con coeficientes de aristas ternarios y al menos un extremo habilitado por cada arista usada. La matriz ordenada a tiene ceros en las entradas que no son aristas orientadas. independent prueba la anulación de los coeficientes de fila a partir de sus ecuaciones y diámetros tras separar coordenadas en el grafo completo, para pesos positivos arbitrarios. charge es el cálculo modular de §2 y fixed el argumento del signo por el salto desde el máximo, para los valores enteros tras quitar denominadores. Siguen en papel la construcción de parámetros, la deducción de estas entradas, los intercambios, el rango del grafo de colores y los refinamientos de §§5–6. lake build Erdos.P963Forest y consulta de las cinco declaraciones, sólo propext, Classical.choice y Quot.sound.

En [única §2](unica.md), [P963Guard](../../lean/Erdos/P963Guard.lean) trata las coordenadas ya enteras. kernel y center controlan las tres a según la banda de las seis primeras filas. cycle usa la extensión periódica de los z e impone anulación con período impar cuando la banda es ternaria. vanish controla entonces cada u. Para el centro, bit controla cada z a partir de la no negatividad del siguiente (obtenida por las filas 2 usando un a nulo), other cada u y budget usa la última fila para que la suma de las z y u no exceda de uno cuando todas las a son cero. Las consultas tras lake build Erdos.P963Guard sólo dan propext, Classical.choice y Quot.sound. Siguen en papel el paso a coordenadas enteras, la aplicación matricial, las filas para la suma tres y los pasos posteriores.

En [dos §6](dos.md) se verificó [P963Phase](../../lean/Erdos/P963Phase.lean). parity da la separación entera al cruzar dos aproximaciones de paridades distintas en el denominador e impares en ambos numeradores. pair usa la separación ya pasada a reales y las cotas de cada aproximación para deducir el coste de la pareja. total agrega los costes en una familia finita arbitraria ante el presupuesto común. $C=2^{d-h}$ y $u,z$ son las dos escalas sucesivas de error. Siguen en papel la identificación de los parámetros, el conteo de parejas disponibles y los argumentos de las dos coordenadas y de caracteres. Se compiló con lake build Erdos.P963Phase y se comprobaron las tres declaraciones con #print axioms, únicamente propext, Classical.choice y Quot.sound.

## Escalones

31 de diciembre UTC. [P963Step](../../lean/Erdos/P963Step.lean) acompaña [escalones](escalones.md). tangent y shifted demuestran la mayoración puntual en enteros con denominadores despejados, incluyendo el caso de argumento negativo. position y envelope son las implicaciones algebraicas en (3) y §5 para $N=2^d$, P y R como cardinales, y S como suma descontada sobre los pivotes completos. La hipótesis budget recoge la desigualdad de Kraft ya ponderada y el descuento a los restantes. No se incluyen el árbol, la elección de posiciones, la integración ni la comprobación racional final. Se ejecutaron lake build Erdos.P963Step y la comprobación de axiomas, sólo propext, Classical.choice y Quot.sound.

## La contradicción de los perfiles de 65

31 de diciembre UTC. Para [ocho §7](ocho.md), [P963Profile](../../lean/Erdos/P963Profile.lean) prueba `Erdos.P963Profile.inconsistent`. Dada cualquier valoración de las variables por proposiciones, de las cláusulas seleccionadas se deduce False. Hay 1869 cláusulas iniciales y 512 deducciones contando el último paso. Cada campo de Constraints se localiza por su bloque e índice de cláusula en el archivo DIMACS, empezando en uno. Una cláusula se expresa por la imposibilidad de que todos sus literales sean falsos. Por ejemplo para $x_i\vee\neg x_j$ se usa $(\neg x_i)\to x_j\to\mathrm{False}$. Cada paso introduce los sucesivos hechos por contradicción o negación y aplica una cláusula ya demostrada para concluir.

El [traductor](../../experiments/963/leanproof.py) usa [la traza](../../experiments/963/bloqueos.lrat) únicamente para generar términos. Se vuelve a generar desde la raíz con

~~~sh
D=$(mktemp -d)
python3 experiments/963/bloqueos.py > "$D/formula.cnf"
python3 experiments/963/leanproof.py "$D/formula.cnf" experiments/963/bloqueos.lrat > "$D/profile.lean"
cmp "$D/profile.lean" lean/Erdos/P963Profile.lean
cd lean
lake build Erdos.P963Profile
~~~

Lean prueba la incompatibilidad de la lista explícita y no ejecuta un programa de decisión externo. La correspondencia de los índices con el fichero, la reducción desde los conjuntos de números, las tablas y la suficiencia de las restricciones son comprobaciones separadas. El resultado matemático completo de ocho aún requiere la prueba escrita y los otros cálculos.
