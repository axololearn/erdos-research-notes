# Revisión adversarial de estados para el 635

30 diciembre UTC. [Estados](635/estados.md). No encuentro objeciones invalidantes con los dos resultados externos invocados para t fijo.

## Dominación y probabilidad

Maximizar $\beta$ equivale a completar por todos los impares disponibles, pues los impares no tienen aristas mutuas. Reducir S a un subconjunto propio preserva independencia y debe empeorar $\beta$ estrictamente por la elección secundaria, lo que da (1). La desigualdad sobre los déficits y el límite de tamaño se usan como entradas. En la copia local del manuscrito de Volokitin contrasté los soportes de los cuatro términos de la definición de w. Los sustitutos con paso triple siguen dando divisibilidad de z por la potencia de primo, y los LP tienen la unidad de peso disponible aun en el paso triple. El cociente de logaritmos diádicos acota por arriba la tasa ordinaria. Para el recuento de suplementos, la estimación del mcm tiene margen $0.125\ell-15>0$ cuando $\ell>120$ y los intervalos cubren todos los exponentes. La matriz de dominación no necesita elegir al ganador en un empate.

La suma total u de W está entre $s-K$ y $\min(s,b)$. Luego $h-s\ge K$ y los dos déficits a transportar están entre cero y K. En el bloque nuevo por nuevo quedan las mismas masas $h-s-b+u\ge0$ por filas y columnas, condición suficiente porque no hay restricciones de soporte en ese bloque. No importa que W pueda ser irracional pues sólo se emplea en la demostración.

Las filas reales de una permutación se eligen una vez y las demás se contraen al mismo símbolo. Para una misma aplicación contraída la expansión del producto de pesos contiene todos los términos del permanente que la producen y quizá otros con repetición de filas ficticias, siempre no negativos. No hay recuento doble porque se suman probabilidades sólo después de agrupar por aplicación contraída. El símbolo vacío de una columna real tiene probabilidad al menos $1/2$, suficiente para la dominación tras agrupar. Las columnas ficticias tienen masa real total a lo sumo $1/4$ en el ensayo.

Como $h\le S_0+2K$, $e^{-h}\ge 2^{-2h}$ y $8192^{-b}=2^{-13b}$, contando también $(2N)^{-2K}$ sobra margen para (3). Toda fila real faltante estaría asignada a una columna real aún sin visita, y las columnas son distintas para filas distintas. Esto contradice (1), aun cuando se hayan consultado posiciones que dieron vacío.

## Proceso determinista

A nivel fijo el próximo impar depende sólo de T y A. Que ninguna posición se lea dos veces garantiza que su distribución sigue siendo la misma condicionada en toda la historia. El algoritmo no condiciona en permutaciones ganadoras. Agregar las masas antes de descartar es suficiente y el cargo al primer descarte procede incluso con caminos que se vuelven a juntar. Para un S fijado se pagan a lo sumo $2^s 2^b\le4^{S_0}$ estados buenos por nivel, de modo que el coste en masa es a lo sumo $P_0/2$. Ninguna poda por infactibilidad afecta a un ganador y tras cada posición real A crece en uno, de donde el nivel terminal llega a tiempo.

Los denominadores positivos procedentes de los pisos de logaritmos dividen $L!$, con los otros factores $2N$ y 8192 explícitos. El numerador al agregar está acotado por el denominador común por nivel. El tiempo en bits indicado cubre la ordenación, el cálculo de vecinos y las comparaciones para N positivo y t fijo. La lista contiene testigos de todos los óptimos que minimizan la cantidad de pares en el conjunto. La necesidad de constantes superiores dependientes de t se deja explícita, sin reclamación de un procedimiento uniforme efectivo en t.
