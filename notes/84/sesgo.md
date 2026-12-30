# La comparación de dos codificaciones por pesos enteros

29 de diciembre de 2026 UTC. Versión cuantitativa para [dos](dos.md), con el corte de [Davis y Codex](https://itsdavis.com/solved-conjectures/results/botsford-cycle-spectra/two-hubs/). [Prueba en Lean](../../lean/Erdos/P84Bias.lean).

Sea I finito. Cada elemento i tiene dos codificaciones inyectivas, una con un dato en B y $8r$ parejas de bits, otra con un dato en C y $8r$ bits. Si en cualquier índice que tenga al menos una entrada uno el bit correspondiente de salida vale uno, entonces
$$
             5^r |I|\le4^r \bigl(|B|4^{8r}+|C|2^{8r}\bigr).
$$
No hay condición en los bits de salida para la entrada 00.

Para cada pareja de entrada usar el peso 9 si es 00 y 5 en otro caso. Multiplicar sobre los índices y llamar X al resultado. Para la salida usar pesos 3 y 5 para cero y uno, y llamar Y al producto. Por las inyecciones, $\sum X\le |B|24^{8r}$ y $\sum Y\le|C|8^{8r}$. Si a lo sumo $5r$ parejas tienen algún uno, se cumple $X\ge L=(5^5 9^3)^r$. Si hay más, al menos $5r$ salidas valen uno y se cumple $Y\ge H=(5^5 3^3)^r$. Así para cada i se tiene $LH\le XH+YL$. Se suma y se usa
$$
               5\cdot24^8\le4\cdot4^8\cdot5^5 9^3,\qquad
               5\cdot8^8\le4\cdot2^8\cdot5^5 3^3.
$$
Esas dos desigualdades bastan tras elevar a r. Ésta es la forma sin divisiones usada en el archivo.

En [dos](dos.md), sección 3.1, elegir una realización por registro tras fijar las posiciones escasas. Hay $k=\Omega(m)$ salidas con parejas de posiciones disjuntas de entrada. Retener $8\lfloor k/8\rfloor$ de ellas, pasar el resto de la descripción de entrada a B y los demás bits de salida a C. Los dos términos entre paréntesis son a lo sumo $2^{m+o(m)}$ cada uno. Esto da la contradicción. Para las traslaciones del apartado 5, cuando se usa una preimagen que admite varias posiciones, basta elegir de antemano una de ellas por cada sitio de P. En ese caso se paga en C el coste explícito allí indicado de los bits pares. El lema no exige que las descripciones que se pueden realizar llenen un cubo binario.
