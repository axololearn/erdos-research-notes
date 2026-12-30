# Volver a llenar una celda sin imponer pendiente común

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Uso las configuraciones de 32 de [grupos](grupos.md) y la tabla de [Grenfell y colaboradores](https://hexagonmath.org/pdf/2612.08913#page=8). Los certificados SAT indicados aquí se verificaron por RUP fuera de Lean.

## 1. Enunciado y censo

En una base de 32, elegir B de m puntos tales que cada recta por dos **exteriores** (puntos de la base fuera de B) deje todo B en el mismo semiplano abierto. Se permite rehacer las coordenadas de todos los exteriores conservando sus signos de ternas. La celda a rellenar se especifica conservando los signos de las ternas con dos exteriores y un punto de B. No se exige nada acerca de los signos con dos o más puntos nuevos, aparte de posición general.

**Proposición finita.** Para cada ejemplo de la tabla y $2\le m\le11$ es imposible sustituir un B así por $m+1$ puntos en su celda sin producir un heptágono convexo. La celda admite m, por la propia configuración.

La tabla cuenta los B posibles antes del intento de sustitución. Las columnas omitidas entre dos y once tienen cero.

| Base | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| catorce |16|7|2|0|1|0|0|0|
| k6_n16 |17|8|2|0|0|0|0|0|
| k6_n17 |18|8|3|1|0|0|0|0|
| k6_n18 |14|6|3|0|0|0|0|0|
| k6_n19 |15|7|3|1|0|1|0|1|
| k6_n19_shrink_test |14|6|1|0|0|1|1|0|
| k6_n20 |15|5|4|1|0|0|0|0|
| Grenfell |2|0|0|0|0|0|0|0|

El otro ejemplo k6_n20_shrink_test se trata por equivalencia de signos de la base y de los perfiles locales elegidos, que determinan todos los signos de la expansión. [celdas-libres.py](../../experiments/107/celdas-libres.py) empieza en todas las parejas. Si la selección actual A tiene dos miembros separados por una pareja exterior ij, todo B admisible que la contenga debe añadir i o j. Bifurcar en esas opciones. Si ya cumple la condición, registrar A y probar todas las ampliaciones por un punto. Se memorizan los conjuntos visitados hasta el límite de tamaño. Por inducción en $|B\setminus A|$ no se pierde ningún B.

## 2. Orientaciones necesarias

Conservar los exteriores y un representante o de B. Sean P los puntos de esa lista, con o al final. En [clones.py](../../experiments/107/clones.py) la función formula considera $m+1$ nuevos puntos i, j, etcétera, numerados en orden alrededor del exterior 0 para que $[i,j,0]>0$ si $i<j$. Existe tal orden porque una recta por 0 y otro exterior deja todos los puntos nuevos en un semiplano. Para cada exterior k los signos de $[i,j,k]$ dan asimismo un orden sin ciclos de tres. Las variables sig usan la convención de literal positivo para orientación positiva y se invierten al permutar i y j. Las variables inside son las orientaciones internas antisimétricas.

Al fijar la recta ij se obtiene como en [grupos §1](grupos.md) una de las particiones de los exteriores desde o. Los signos de las ternas con dos exteriores y un punto nuevo son conocidos y coinciden con los que llevan o. La orientación positiva para parejas crecientes con el exterior 0 fija cuál de las dos partes va a la izquierda. No se pide ninguna igualdad entre las particiones elegidas para parejas nuevas distintas.

Para $m\ge5$ se agrega la relación de Grassmann–Plücker para cada pivote i, dos puntos nuevos a y b y dos exteriores 0,k. Los términos
$$
 [i,a,b][i,0,k],\quad -[i,a,0][i,b,k],\quad [i,a,k][i,b,0]
$$
suman cero y por tanto sus signos no son todos iguales. En este producto $[i,0,k]$ tiene signo conocido por o y los dos factores con punto exterior 0 y otros dos nuevos se conocen por nuestra numeración.

## 3. Cadenas prohibidas

Para cada selección convexa formada por o y un conjunto de exteriores S no vacío, anotar los dos extremos l y r del orden angular de S desde o. Pueden coincidir si sólo hay uno. Para cada par ordenado l,r se guarda un tamaño máximo $s=|S|$ alcanzado con esos extremos.

Considerar una sucesión F de $7-s$ puntos nuevos distintos. Está prohibida la conjunción de las condiciones

* l y r están estrictamente a la izquierda de cada arista consecutiva dirigida de F.
* Todas las ternas consecutivas de F tienen giro positivo.

En efecto, desde el primer extremo de una arista el ángulo de l a r sigue siendo menor que media vuelta y contiene a todos los de S, por los signos conocidos. Luego todos están a la izquierda. En particular los puntos de F están en orden positivo desde l. Enviar l al infinito vertical por cambio proyectivo que preserve los signos entre los puntos nuevos, tomando como línea al infinito una recta de l a otro exterior y eligiendo el signo del denominador positivo en la celda. La imagen de l se orienta hacia arriba y se conserva la orientación, eligiendo adecuadamente el eje horizontal. Los puntos de F tienen abscisas crecientes y giros consecutivos positivos, luego todas sus ternas son positivas. El mismo argumento de orden angular para cada exterior de S da el signo positivo para toda pareja de F seguida por ese exterior. Al reemplazar o por F en el orden cíclico de la selección convexa inicial, todas las ternas son positivas. Contradicción.

Cuando $m\le6$, o si $7-s<4$, se recorren las permutaciones F de la longitud requerida. Si l o r es 0 sólo es necesario recorrer las crecientes. Para los demás casos las variables end registran la existencia de una cadena con cierto número de aristas que termina en la arista indicada. Se inicia longitud uno al cumplir la condición de ambos extremos. De una cadena terminada en ai se exige la prolongación por ij si se cumplen la misma condición y el giro positivo aij. Si se llega a $6-s$ aristas se prohíbe el paso. No es necesario comprobar repeticiones en las aristas más antiguas, porque el orden visto desde l es estricto.

Para $m>6$ se usan también dos condiciones en el orden desde el exterior 0, que se convierte en orden de abscisas como antes. En cada cuaterna las orientaciones de las cuatro ternas en orden lexicográfico tienen a lo sumo un cambio, por comparación de pendientes. Además, en cada selección de siete puntos internos se prohíbe cada reparto de los cinco intermedios en una copa y un arco con los dos extremos comunes. Los giros consecutivos positivos en una y negativos en el otro darían ya siete en posición convexa.

## 4. Reproducción

Tras producir las coordenadas como en [grupos §4](grupos.md), utilizar las herramientas de [tres bloques §2](tres-bloques.md), con el directorio de ejecutables ajustado. El generador recibe directorio de salida, tamaño máximo, tamaño mínimo para la escritura y lista de bases.

```sh
D=work/107d
mkdir -p "$D/control"
python3 experiments/107/celdas-libres.py "$D/control" 11 2 "$D"/{catorce,k6_n16,k6_n17,k6_n18,k6_n19,k6_n19_shrink_test,k6_n20}.txt experiments/107/treinta-dos.txt >"$D/control.list"
set -o pipefail
while read -r x
do
  work/lean-4.37.0-darwin_aarch64/bin/cadical -q --lrat --no-binary "$x" "$x.lrat"
  work/107/filtra "$x" "$x.lrat" | work/107/rup "$x" /dev/stdin || break
done <"$D/control.list"
```

Verifiqué 180 vacíos de los tamaños hasta seis y cuatro de los mayores. Para estos últimos, en las dos filas de 19 y por tamaño creciente dentro de cada una, las cláusulas vacías fueron 272593, 715885, 297711 y 554972. Una corrida preliminar con menos condiciones dejó modelos de signos. La verificación final incluye la relación de tres puntos y las condiciones internas de §3 en los tamaños indicados.

## 5. Hasta la mitad de la base

La proposición se extiende a $2\le m\le16$. Al aumentar el límite de exploración a dieciséis sólo surge un grupo nuevo en las ocho filas juntas. En k6_n19 lo forman las doce posiciones con índices 0 a 3, 14 a 18 y 24 a 26, desde cero en el orden de emisión de [realiza.py](../../experiments/107/realiza.py). La regla de §3 ya se formuló sin limitar m a nueve. La nueva instancia tiene 71578 variables y 995514 cláusulas. CaDiCaL y la verificación RUP dan cláusula vacía 7092902.

El [índice de reproducción](reproduccion.md) recoge por separado los 184 certificados de §§1–4 y el de doce. Las coordenadas de las dos expansiones k6_n20 y k6_n20_shrink_test se cotejan en todas las ternas para utilizar la misma fila en la tabla.
