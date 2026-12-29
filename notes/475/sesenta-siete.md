# Caminos complementarios para el primo 67

29 de diciembre de 2026 UTC. Propuesta para el 475. [Antecedentes](frontera.md). Se usan el pegado de Lyons y las reducciones de [espejo §§1–3](espejo.md). No se depende del resultado para 59.

**Afirmación que se verifica.** Para todo $T\subseteq\mathbb F_{67}^*$ hay una ordenación con las sumas de todos sus prefijos de longitud positiva distintas dos a dos. La suma cero está permitida. La afirmación para primos arbitrarios sigue pendiente.

## 1. Alcance de la reducción

Por la reducción a suma cero basta tratar conjuntos de suma cero. El vacío es inmediato. Para todos los residuos no nulos se toman las potencias sucesivas de dos. Módulo 67 se tiene $2^{33}=66$, $2^{22}=37$ y $2^6=64$. Como $66=2\cdot3\cdot11$, el orden es 66. Las sumas son $2^j-1$ para $1\le j\le66$.

Aplicar [espejo §2](espejo.md) con $p=67$ y $q=33$. Tras multiplicación por un escalar, todo caso restante es $A\sqcup(-B)$ con $|A|,|B|\le32$, $\sum A=\sum B=1$, y $A,B\subseteq Q$ o bien $A\subseteq N$, $B\subseteq N\cup\{1\}$. Las letras Q y N denotan respectivamente los cuadrados no nulos y los no cuadrados. Se pueden escalar las ordenaciones de vuelta por el inverso del mismo escalar.

## 2. Dos listas de pruebas

El [verificador](../../experiments/475/doslistas.cpp) trata por separado los ambientes Q y $N\cup\{1\}$. Para cada uno genera doce conjuntos U, cada uno disjunto de su reflejado $1-U$ y que no contiene 0 ni 1. Escoge un elemento de cada par $\{i,68-i\}$ para $2\le i\le33$ y omite el punto fijo 34. Los bits guardados corresponden a los **opuestos** de los vértices, de modo que el opuesto u tiene por pareja $66-u$ para $1\le u\le65$. La prueba de disjunción se efectúa directamente sobre los bits.

La primera lista consta de los cinco primeros U. Para cada parte C de tamaño de 1 a 32 y suma uno se requiere al menos un camino comprobado en esta lista. Si se obtienen los cinco, C se puede combinar con cualquier otro conjunto de la misma familia que forme una pareja admisible, usando [espejo §3](espejo.md). No hace falta guardar C. Si sólo se obtienen entre uno y cuatro, se prueban los otros siete U, conservando C y los índices exitosos de ambas listas.

Esta regla incluye un control separado. Tras la enumeración, el programa comprueba que **ningún** conjunto conservado haya quedado sin éxito en la primera lista. Por tanto sólo hay que comprobar directamente las parejas admisibles entre los conjuntos conservados de patrones disjuntos. Para cada patrón u se enumeran todas las submáscaras positivas del complemento a doce bits. En el segundo ambiente se exige $1\notin A$ y en ambos se exige $A\cap(-B)=\varnothing$.

## 3. Cómo se comprueba

Se divide el ambiente en dos mitades ordenadas por residuo. Se enumeran todos los subconjuntos de cada mitad con contadores binarios y se clasifican por tamaño y suma módulo 67. Para un tamaño final k se recorren las tablas de índices $(s,u)$ y $(1-s,k-u)$ para todas las sumas s y tamaños $0\le u\le k$. En cada primera tabla se reparten las posiciones según su residuo módulo el número de hilos. Cada hilo se combina con la segunda tabla completa. Al acabar, para las parejas de patrones se consideran todos los pares ordenados de hilos, incluidos los dos iguales. Las líneas de progreso por k corresponden sólo al primer hilo.

La búsqueda elige los pasos desde el final de la lista. Al retirar el último paso t de un camino que acaba en g, la nueva suma $g-t$ debe estar disponible, de manera que se exige el bit de $t-g$. Las heurísticas y el presupuesto de búsqueda sólo intervienen en la obtención de testigos. Todo camino usado se verifica en sentido directo, exigiendo que los pasos consuman exactamente el conjunto inicial y que las sumas internas sean distintas y permitidas. La suma final se exige por separado. En las pruebas directas de los casos restantes se usa g cero y todas las sumas internas no nulas disponibles. Los enteros de las máscaras de residuos son sin signo de 128 bits. Los contadores binarios recorren como mucho 17 posiciones por mitad.

~~~sh
mkdir -p work/475
c++ -std=c++17 -O3 -pthread -Wall -Wextra experiments/475/doslistas.cpp -o work/475/doslistas
work/475/doslistas 0 3
work/475/doslistas 1 4
~~~

Los dos argumentos seleccionan la familia y un número de hilos entre uno y cuatro. El código exige las aserciones activadas.

## 4. Resultado de la ejecución

En el primer comando de ejecución se obtuvo `direct 16 OK` y en el segundo `direct 25930 OK`, el 29 de diciembre de 2026. Los tiempos fueron 91 y 213 segundos con los números de hilos indicados.

| Familia | Enumerados | Cinco caminos en la primera lista | Conservados | Parejas admisibles directas |
|---|---:|---:|---:|---:|
| Q | 128 207 979 | 128 090 744 | 117 235 | 16 |
| $N\cup\{1\}$ | 256 415 956 | 255 962 968 | 452 988 | 25 930 |

No hubo fallos de cobertura en las cinco primeras opciones ni parejas pendientes. Para contrastar el censo se puede ejecutar «python3 experiments/475/comprobar-doslistas.py». Este [control independiente](../../experiments/475/comprobar-doslistas.py) usa el criterio de Euler para formar las familias, cuenta subconjuntos mediante recurrencia por tamaño y suma, y comprueba las rotaciones de bits. No reejecuta los caminos. Véase el [dictamen](../review-475-sesenta-siete.md).

Las comprobaciones dan todos los conjuntos de suma cero y el §1 permite volver a todos los subconjuntos. El caso del primo 67 queda demostrado con la dependencia explícita del cómputo en C++. La [parte en Lean](lean.md) verifica las operaciones sobre listas, la reducción a suma cero y la normalización en dos familias. No incluye los censos.

## 5. Segunda implementación

Se repitió el cómputo con [directo67](../../experiments/475/directo67.cpp). Parte del criterio de Euler para formar los dos ambientes. En cada uno separa los 17 menores residuos y tabula sus subconjuntos por suma módulo 67. Recorre los subconjuntos de la otra parte por orden de máscara y reparte **sus** índices módulo el número de hilos. Cada subconjunto se combina con todas las entradas de suma complementaria a uno. Se descarta el resultado si excede 32 elementos. Para una máscara M, la regla $t\gets(t-M)\mathbin{\&}M$ con enteros sin signo enumera todas las submáscaras de cero a M. En efecto, para t distinto de M, al restar M de t, los bits de M ausentes de t forman el valor positivo $M-t$. El complemento a dos de ese valor tiene unos en los bits de M presentes en t por encima de su menor ausencia, un uno en esa ausencia y ceros por debajo. Es el incremento binario en los sitios de M.

Se usan cinco U iniciales y ocho adicionales. Se construyen los caminos desde cero, guardando los vértices sin negar. Desde la posición g se busca entre los pasos t restantes con $g+t$ disponible, y se elimina esa posición al aceptar t. La rotación de bits en 128 posiciones puede descartar bits altos fuera del rango de los residuos. Para $0\le t<67$ consulta exactamente el bit de $(g+t)\bmod 67$. Cada camino se lee de nuevo desde cero y se comprueba contra los pasos originales con un registro de sumas ya usadas. Se exige éxito en las cinco primeras opciones o bien que al menos una de esas cinco conste en el patrón que se conserva. Si inicialmente no se halla camino en ninguna, se repite la búsqueda con más intentos y se aborta si este control falla. Se recorren todos los pares ordenados de patrones registrados para detectar disjunción con el AND binario. Se aplican las mismas pruebas de admisibilidad del §2 y se verifican directamente los casos restantes.

~~~sh
c++ -O3 -std=c++17 -Wall -Wextra -pthread experiments/475/directo67.cpp -o work/475/directo67
work/475/directo67 4
~~~

La ejecución del 29 de diciembre de 2026 tardó 302 segundos y terminó con éxito en ambas familias.

| Familia | Enumerados | Conservados | Parejas admisibles directas |
|---|---:|---:|---:|
| Q | 128 207 979 | 13 182 082 | 90 |
| $N\cup\{1\}$ | 256 415 956 | 15 265 292 | 42 328 |

Los tamaños de familia coinciden con los del §4 y el recuento por programación dinámica. Los otros dos recuentos dependen de las opciones de U y de los testigos encontrados. Esta segunda prueba comparte con la primera las reducciones matemáticas de §§1–2.
