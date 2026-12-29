# Bob impide una clique roja de cuatro en el tablero de nueve vértices

29 de diciembre de 2026 UTC. Resultado finito de IA con certificado informático. No revisado por humanos ni formalizado en un asistente de pruebas.

**Antecedente.** [Juan Camilo Osorio Oviedo](https://erdosproblemaday.com/submission/2guyhh) ya probó el caso de nueve vértices e impidió la clique roja de cuatro. Conservamos esta comprobación independiente sin atribuirle prioridad.

## Conclusión para el 778 (i)

En $K_9$, jugando Alice primero y luego ambos una arista por turno, Bob tiene una estrategia que impide todo $K_4$ rojo hasta el final. Más abajo se especifica el certificado y se justifica su comprobador. De ello se deduce una victoria de Bob en la parte (i). En efecto, Bob acaba con 18 aristas, de modo que tiene un vértice de grado azul al menos cuatro. Si no hubiera triángulo azul, cuatro de sus vecinos azules formarían un $K_4$ rojo. Por tanto Bob consigue una clique de al menos tres y Alice ninguna de más de tres.

La [proposición 9 de Cambie y Provoost](https://arxiv.org/pdf/2505.03497) llega por cálculo hasta ocho en (i). La [actualización del tablero del 26 de diciembre](https://erdosproblemaday.com/problem/778) menciona también ocho para (i). El cálculo previo allí citado para nueve vértices es de la parte (ii), en la que Bob toma dos aristas por turno. No se ha comprobado la prioridad del resultado en la literatura sobre el juego auxiliar Maker–Breaker. No se resuelve la conjetura para todos los órdenes.

## Cómo comprobarlo

En el directorio [experiments/778](../../experiments/778/) están el [certificado de 43 833 excepciones](../../experiments/778/certificate9.txt) y el [comprobador C++17](../../experiments/778/check9.cpp). No requieren bibliotecas externas. Ejecutar allí

    clang++ -std=c++17 -O3 check9.cpp -o check9.local
    ./check9.local certificate9.txt

Debe obtenerse

    OK K9. Llamadas 107262873, cortes 84673500, repetidas 163124, forzadas 1099827, decisiones 15019335, excepciones 43833 de 43833.

El archivo de excepciones ocupa 969 834 bytes. Su SHA-256 es `8d17b53281937fd8bdbc6e015b5f609b7d11d51cc619a8838cc1dfb4418b1f6a`. Al sustituirlo por un archivo vacío, el comprobador rechazó la estrategia en la posición con máscaras `a8c186433 112c49a4c` por amenaza.

## Justificación de las hojas por potencial

Sea abierto un conjunto de cuatro vértices si ninguna de sus seis aristas es azul. Para cada abierto con k aristas todavía libres usar peso $w=2^{6-k}$. Su suma total es V y la carga de una arista libre es la suma de los pesos de los abiertos que la necesitan. Si Alice la toma, V aumenta en su carga, y si la toma Bob, V disminuye en su carga. Formar un $K_4$ rojo implica $V\ge64$.

En turno de Bob basta $V<64$ por el potencial de Erdős y Selfridge. Bob toma una arista de carga máxima L. Todas las demás cargas sólo pueden disminuir. La respuesta de Alice suma a lo sumo L y por tanto el potencial seguirá por debajo de 64. Esta regla se reitera hasta agotar las aristas. Si la partida queda sin abiertos se puede completar arbitrariamente.

Así, en turno de Alice basta $V+L<64$. En turno de Bob también basta $V-L<32$ aunque V sea grande, ya que después de su movimiento cualquier respuesta roja como mucho duplica la suma.

## Tablero, recursión y estrategia

Los vértices están numerados de 0 a 8. La arista con extremos $i>j$ lleva el índice $i(i-1)/2+j$ entre 0 y 35. Cada línea del certificado indica las máscaras roja y azul en hexadecimal, seguidas del índice decimal de una respuesta azul. La recursión empieza después de que Alice haya tomado la arista 01. Esto cubre cualquier primera jugada por una permutación de los vértices. Se considera el turno de Alice si los conteos de aristas coinciden, y de Bob en el otro caso.

En cada visita con a lo sumo 14 aristas coloreadas se permite una nueva permutación de los vértices. La función `order` los ordena de mayor a menor por grado rojo, grado azul, suma de $16d_R+d_B$ sobre los vecinos rojos, suma de la misma expresión sobre los vecinos azules y al final por índice ascendente. Esto sólo facilita reutilizar estados. La elección es una biyección, y se puede deshacer al comunicar el movimiento de Bob. El comprobador conserva posiciones ya expandidas mediante las dos máscaras exactas, sin identificaciones por resumen de longitud menor. Al crecer estrictamente el número de aristas coloreadas en cada descendiente no hay ciclos ni se usa un resultado en curso.

Se enumeran los $\binom94=126$ conjuntos de cuatro vértices. Cada visita rechaza un $K_4$ rojo. Si algún abierto necesita una sola arista, se rechaza en turno de Alice, y en turno de Bob se rechaza si hay dos aristas distintas de ese tipo. Tras los cortes de potencial, si Bob tiene una única respuesta obligada así, la utiliza. De otra forma toma la arista libre que maximiza la suma de los **cuadrados** de los pesos de los abiertos que la necesitan, desempatando por índice menor. En las posiciones del certificado usa la excepción indicada en vez de esa regla. Los cuadrados sólo son una regla para ahorrar espacio en el certificado. No se usan en la justificación del potencial. El comprobador exige que cada respuesta sea legal y que se hayan usado todas las claves del archivo al verificarlo.

En turno de Alice se prueban todas las aristas libres que pertenecen a algún abierto. Tomar una arista ajena a todos los abiertos equivale a pasar en el juego sobre las aristas relevantes, pues los abiertos sólo pueden desaparecer. Para justificar la omisión, ante un pase se simula que Alice tomó una arista relevante libre cualquiera y Bob adopta la defensa de esa rama. Las aristas rojas relevantes reales quedan incluidas en las simuladas. Si Alice toma después una arista ya roja en la simulación, se le da en la simulación otra libre relevante. Las respuestas azules simuladas siguen siendo legales. Si ya no queda ningún abierto simulado, el juego real está a salvo y se completa arbitrariamente. Esta simulación puede fijar de antemano como universo todas las aristas que quedaban en algún abierto al momento del paso, pues las exteriores nunca pueden importar. Por inducción sobre el número de aristas libres, cada posición aceptada garantiza la defensa de Bob.

## Regeneración opcional

El [buscador](../../experiments/778/maker.cpp) usa otra representación para ordenar los vértices, prioriza amenazas y memoriza posiciones mediante una tabla con comprobación de ambas máscaras. No es necesario confiar en él. Para repetir la búsqueda y descartar sus excepciones de ramas inalcanzables se puede ejecutar en el mismo directorio

    clang++ -std=c++17 -O3 maker.cpp -o solver.local
    ./solver.local 9 400000000 raw.local
    ./check9.local raw.local regenerated.local
    cmp regenerated.local certificate9.txt

El buscador registró 102 763 436 llamadas, 891 500 aciertos en su tabla y 74 205 líneas sin depurar. El comprobador encontró 58 721 claves distintas, de las que usó 43 833. Se repitió la prueba con el certificado depurado como única entrada. En una versión preliminar del buscador una amenaza doble con dos máscaras iguales podía contarse de más en favor de Alice. Se corrigió distinguiendo máscaras residuales iguales, se reinicializó la caché entre modalidades y se hizo determinista el desempate de permutaciones antes de regenerar el certificado. El verificador final no usa ese atajo de amenazas dobles.
