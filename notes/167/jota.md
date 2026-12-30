# Cubrir redes de la excepción de orden catorce

29 de diciembre de 2026. Problema 167. [Antecedentes](frontera.md). En [dual §3](dual.md) apareció el bloque $J=\overline{C_7}\vee K_1$, cuyas catorce caras no admitían el redondeo por tres octavos ni siquiera permitiendo triángulos adicionales. Aquí se trata la desigualdad de Tuza directamente para uniones de copias. La prueba es independiente del teorema subcúbico y del cálculo de las excepciones.

## 1. Enunciado

Sean q copias de J disjuntas por aristas en un grafo simple G. Sea R el grafo de las r aristas restantes. No se requiere que las copias sean inducidas ni se restringen los triángulos que usan más de un bloque. Se tiene
\[
             12(\tau(G)-2\nu(G))\le 7r-24\nu(R)-q.                \tag{1}
\]
Por ejemplo, si las aristas se dividen en q copias de J y t triángulos, entonces $12(\tau-2\nu)\le -q-3t$. En particular, con sólo copias de J se gana al menos $q/12$ sobre la cota buscada. Un corte aleatorio daría por sí solo $10.5q$ frente al presupuesto $10q$ inicial de los cinco triángulos por copia.

## 2. Certificado de un bloque

En un bloque B una petición P es una arista suya o una pareja de sus aristas incidentes que no se complete a triángulo dentro de B. Son todas las intersecciones no vacías posibles de un triángulo no interno con las aristas del bloque. Hay una familia de estados S, subconjuntos de aristas incluyendo el vacío entre los estados, con estas propiedades.

1. Se pueden empacar cinco triángulos internos que eviten S.
2. Existe una cubierta interna C de tamaño a lo sumo $7+4|S|$ que contiene S. Para toda petición P, o bien $C\cap P\ne\varnothing$ o bien $S\cup P$ es también un estado.

La familia no necesita ser cerrada por subconjuntos. La condición 2 permite que una petición de dos aristas se acepte simultáneamente, aunque no se pudieran procesar una por una.

[Comprobador independiente de los óptimos globales](../../experiments/167/jota.py). Ejecutar con las aserciones activas,

~~~sh
python3 experiments/167/jota.py
~~~

Se usan siete índices módulo siete y un ápice, con diferencias entre índices iguales a $\pm1,\pm2$. Las parejas ausentes son de diferencia $\pm3$, un ciclo de siete. De las 21 ternas completas se eligen cinco y se comprueba que dejen exactamente seis aristas sin usar. Son 98 conjuntos diferentes de aristas libres. Entre sus subconjuntos de tamaño k, de cuatro a cero, se busca una cubierta que incluya S y corte tanto los triángulos internos como cada petición disjunta de S que no conduzca a un estado ya aceptado. Se ramifica por una arista de la primera restricción pendiente. Al final se comprueban directamente las propiedades de todas las cubiertas conservadas y la presencia del vacío. Sólo se necesita la parte positiva de la búsqueda.

| k | candidatos | estados admitidos |
|---:|---:|---:|
| 4 | 1190 | 1190 |
| 3 | 889 | 889 |
| 2 | 210 | 189 |
| 1 | 21 | 21 |
| 0 | 1 | 1 |

## 3. Usar el mismo conjunto de peticiones al cubrir y al empacar

Comenzar con una lista vacía de triángulos y todos los estados vacíos. En cada paso se elige una cubierta certificada en cada bloque para su estado actual. Se compran además todas las aristas de R. Si queda algún triángulo sin cubrir, añadirlo a la lista y añadir su petición al estado de cada bloque tocado. Se trata de un triángulo contenido en la unión de aristas de los bloques y no interno. Todas las transiciones son válidas por la propiedad 2. El triángulo nuevo es disjunto por aristas de los anteriores, pues sus aristas estaban fuera de las cubiertas actuales, que incluyen los estados acumulados. Las cubiertas se pueden cambiar por completo para el paso siguiente.

El proceso termina por finitud. Si se añadieron x triángulos, la suma de los tamaños de los estados finales es $3x$. Por la propiedad 1 se suman cinco triángulos por bloque y todos los de un empaquetamiento máximo de R. La cubierta final y la de un corte aleatorio dan
\[
  \nu(G)\ge5q+x+\nu(R),\qquad
  \tau(G)\le7q+12x+r,\qquad
  2\tau(G)\le21q+r.
\]
Sumar dos veces la primera cota de cubierta y cinco veces la segunda produce $12\tau(G)\le119q+24x+7r$, como se necesitaba.

El certificado sirve más generalmente para bloques $B_i$ de $m_i$ aristas con $n_i$ triángulos empacables en el complemento de cada estado y cubiertas de tamaño $a_i+4|S|$ con la propiedad 2. Su contribución al lado derecho de (1) es $2a_i+5m_i-24n_i$. El argumento no exige que todos los bloques sean isomorfos.
