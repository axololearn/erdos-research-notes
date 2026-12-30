# Pendientes independientes sobre las bases de Gwon

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Resultado finito de la segunda vuelta del 107. La fórmula para pegar perfiles de bloques ordenados es de [Davis y OpenAI Codex](https://itsdavis.com/solved-conjectures/results/erdos-szekeres-ordered-cluster-profiles/). La aplico a cocientes concretos con muchos puntos interiores y pendientes elegidas de manera independiente. La verificación computacional es externa a Lean.

**Resultado.** En cada uno de los siete ejemplos de [Gwon](https://doi.org/10.5281/zenodo.25493842) de tamaños 16 a 20, y en la base de [tres esquinas y catorce interiores](triangulo.md) de 17 puntos, el máximo tamaño de una sustitución ordenada sin siete en posición convexa es **32**. Aquí el cociente sólo se fija por su tipo de orden orientado. Para los ejemplos de Gwon de 21 a 26 ya hay heptágonos entre los propios representantes.

## 1. Qué sustituciones se admiten

Todas las configuraciones están en posición general. Cada punto i de la base es sustituido por un bloque no vacío, ordenado internamente por una proyección lineal inyectiva, que puede depender de i. Se imponen dos condiciones.

* El signo de una terna de tres bloques distintos es el del cociente.
* En cada bloque i, para cada otro bloque j, el signo de dos puntos de i en su orden interno seguidos de un punto de j es constante, sin dependencia de los tres puntos elegidos.

No se requiere una proyección global con bloques consecutivos. Para un bloque i de dos o más puntos, los demás bloques se reparten según ese segundo signo en izquierda y derecha. En una realización por grupos aplanados son los lados de la recta de la pendiente local.

**Enumeración de los lados.** Fijar como representante de i el primer punto del bloque. Desde él la dirección al segundo divide los demás representantes. Girarla hasta el primer encuentro con una recta que vaya a alguno de ellos, j. La partición, salvo inversión completa, queda dada por los signos de $[i,j,k]$ para $k\ne i,j$ y la elección del lado de j. El primer encuentro es único por posición general. De este modo basta recorrer las $2(n-1)$ elecciones de j y lado. La inversión de todos los signos se absorbe invirtiendo el orden interno y permutando los dos pesos que siguen.

## 2. Capacidad de un polígono

En un bloque con más de un punto, sean u y v las longitudes en vértices de la mayor copa y el mayor arco, respectivamente, en su orden. Las ternas de una copa ordenada tienen signo positivo y las de un arco negativo. Si no hay heptágono, $2\le u,v\le6$. El lema clásico de copas y arcos de Erdős y Szekeres da la cota local
$$
               |B_i|\le {u+v-2\choose u-1}.
$$

Para cada selección convexa S de al menos dos representantes se inicia el coste en $|S|$. En un bloque no unitario i de S se suma $u-1$ si todos los demás de S están a su izquierda, $v-1$ si todos están a su derecha y cero en otro caso. Es necesario que el coste final sea a lo sumo seis.

En efecto, en el primer caso se puede usar la copa en su orden, en el segundo el arco en orden inverso. Cuando no se expande un bloque se usa su representante. Seguir el orden cíclico positivo de S, arbitrario si son dos. Todas las ternas en el orden resultante tienen signo positivo. Para dos puntos de un bloque y uno exterior se rota la terna para que comience en el par del bloque, en el orden elegido. Para tres bloques distintos y para una sola cadena se tiene el signo por hipótesis y por construcción, respectivamente. Por tanto los puntos elegidos están en posición convexa.

## 3. La prueba de que no caben 33

[grupos.py](../../experiments/107/grupos.py) lee sólo los JSON del archivo de Gwon y las bases locales. La rutina polygons enumera las selecciones convexas por índices crecientes. Cada cuaterna de producto negativo entre sus cuatro signos impide la inserción del cuarto índice si ya se han elegido los otros tres. Toda selección no convexa contiene una cuaterna no convexa, por el teorema de Carathéodory. Las selecciones se guardan en posiciones de enteros usados como máscaras.

Para i y una partición, la intersección de la máscara de incidencias de i con el complemento de las incidencias de todos los índices del lado opuesto da las selecciones que permiten expandir i en ese lado. En full[k] están las selecciones de tamaño al menos $6-k$. La primera intersección no vacía con full[k] limita el peso de ese lado a $k+1$. Si no hay ninguna se deja la cota seis. Así se recorren todas las opciones no excluidas individualmente, equipadas con la cota binomial de masa. La máscara d de costes, a partir de uno, consta de las selecciones donde la opción añade al menos d.

[grupos-sat.py](../../experiments/107/grupos-sat.py) asigna una variable a cada opción. La ausencia de opciones activas en un bloque permite dejar un único punto. Para cada S, i y d la disyunción de opciones que añaden al menos d fuerza una variable positiva de coste, reutilizada cuando coincide la lista. En forbid se prohíben todas las elecciones de costes por bloque que suman $7-|S|$, incluyendo ceros. Si se excede esa suma se puede bajar alguna aportación hasta la igualdad. No hacen falta cláusulas de coste cuando $|S|=6$ porque las opciones individuales ya están filtradas.

Se exige que la ganancia sobre los n puntos alcance $33-n$. La variable demand(i,d) pide al menos d de los primeros i bloques. Para $0\le k<d$ hasta la ganancia máxima del último bloque se exige demand(i−1,d−k) o una opción de ese bloque con masa al menos $k+2$. Se niegan las demandas positivas para i cero. Estas cláusulas son necesarias tomando como verdaderas todas las demandas satisfechas por las ganancias efectivas. No hace falta imponer que se active una única opción por bloque para la refutación.

La tabla da variables, cláusulas y número de la cláusula vacía en las trazas verificadas. Para los dos ejemplos de 20 coinciden las dos fórmulas byte por byte.

| Base | Variables | Cláusulas | Vacía |
|---|---:|---:|---:|
| k6_n16 |3357|82437|416175|
| k6_n17 |3479|97918|326565|
| k6_n18 |3346|87281|210407|
| k6_n19 |3189|87780|129160|
| k6_n19_shrink_test |3025|71853|120681|
| k6_n20 y k6_n20_shrink_test |2599|57701|71024|
| catorce |1823|33366|82074|

Usar el compilador y los dos lectores del [procedimiento de tres bloques §2](tres-bloques.md). Desde la raíz y con el ZIP en work/gwon.zip, para cada nombre q de la tabla

```sh
D=work/107d
mkdir -p "$D"
q=k6_n16
python3 experiments/107/grupos-sat.py work/gwon.zip "$q" 33 >"$D/$q.cnf"
work/lean-4.37.0-darwin_aarch64/bin/cadical -q -t 40 --lrat --no-binary "$D/$q.cnf" "$D/$q.lrat"
work/107/filtra "$D/$q.cnf" "$D/$q.lrat" | work/107/rup "$D/$q.cnf" /dev/stdin
```

## 4. Los testigos reales de 32

Repetí la búsqueda con objetivo 32. Para cada bloque los perfiles hallados tienen $\min(u,v)=2$, de modo que basta una parábola local con $\max(u,v)$ puntos. [Pendientes](../../experiments/107/pendientes.txt) guarda los índices desde cero de i, j, el indicador de j a la izquierda y los dos pesos. Los índices omitidos se dejan unitarios. [realiza.py](../../experiments/107/realiza.py) gira la dirección $(x,y)=P_j-P_i$ a $(Mx+ey,My-ex)$, donde e vale uno al incluir j y menos uno en otro caso. Añade en la dirección perpendicular la curvatura local de signo positivo para copa, negativo para arco. Se usa un factor positivo común creciente para separar los centros y se verifican con enteros todos los signos requeridos.

```sh
python3 experiments/107/realiza.py work/gwon.zip work/107d
```

El programa escribe ocho archivos de coordenadas y comprueba las selecciones convexas de cada uno. Todos dan 32 puntos y ningún heptágono. En el orden de la tabla los números de hexágonos son 16034, 18422, 13075, 25592, 12065, 16839 en ambos ejemplos de 20, y 19963. No se afirma que sean mínimos. Las cotas superiores de §3 se refieren sólo a las sustituciones definidas en §1.
