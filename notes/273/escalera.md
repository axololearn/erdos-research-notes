# Máximos de cajas y dos cadenas de particiones

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). En [el problema del período](periodo.md), la información sobre qué residuos quedaron sin cubrir se puede incorporar como máximos reales en una retícula de divisores. La ordenación a rectángulos iniciales, por ejemplo en el [suplemento de Pérez a la nota 18](https://github.com/sergiopereez/erdos-273/blob/ed6ea538330d6f13715472b260fc74db45e1bc7d/updates/2026-12-27/Note-18.pdf#page=2), admite una mejora cuando sólo se tienen dos coordenadas especiales.

## 1. Lema de las anticadenas

Sea Y un conjunto finito, con masas no negativas, y dos cadenas de particiones X e Y' de índices $0\le i\le a$, $0\le j\le b$ que comienzan en la partición trivial. Una partición de índice mayor refina a las anteriores. Una caja de tipo $(i,j)$ es la intersección de una clase de $X_i$ y una de $Y'_j$. Sea $C(i,j)$ la masa máxima de una caja de ese tipo. Usar máximo cero para un espacio vacío. Escribir $s\vee t$ para el máximo coordenada a coordenada.

Dada una anticadena $s_1,\ldots,s_m$ ordenada por primera coordenada creciente y segunda decreciente, se tiene

$$
 \sum_{k=1}^m C(s_k)
 \le C(0,0)+\sum_{k=2}^m C(s_{k-1}\vee s_k).                   \tag{1}
$$

Más precisamente el lado izquierdo puede ser la suma de las masas de cajas $A_k$ arbitrarias de esos tipos, admitiendo también el vacío para cada tipo y el primer término de la derecha puede ser la masa de su unión. Aplicando esto a cajas de masa máxima se obtiene (1).

Prueba por inducción en m para esa forma precisa. Los casos $m=0,1$ son inmediatos. Separar las cajas $A_2,\ldots,A_m$ según la clase de X de resolución igual a la primera coordenada de $s_2$ en la que se encuentran. Cada caja vacía se puede asignar a cualquier clase si el espacio es no vacío. El caso sin puntos es trivial.

* Si sólo aparece una clase B, la intersección de $A_1$ con la unión posterior está en $A_1\cap B$, caja de tipo $s_1\vee s_2$ o vacío. Basta aplicar la inducción desde el segundo índice y agregar $A_1$.
* Si aparecen dos o más clases, aplicar la inducción en cada clase B por separado, restringiendo todo el espacio a B y tomando primero $A_1\cap B$, seguido de las cajas asignadas a B en orden. También sirven las clases sin cajas asignadas. La longitud de cada lista es menor que m. Las uniones de las listas son disjuntas entre sí. Para cada índice $k\ge2$ se paga una sola vez, con algún antecesor $h<k$, el máximo restringido de tipo $s_h\vee s_k$. Su primera coordenada es la de $s_k$ y la segunda es al menos la de $s_{k-1}$. Por refinamiento el coste es como mucho $C(s_{k-1}\vee s_k)$.

## 2. Diferencias con signo

Poner C igual a cero fuera de la retícula y escribir
$$
 D C(i,j)= C(i,j)-C(i+1,j)-C(i,j+1)+C(i+1,j+1).
$$
La suma de $DC$ sobre cualquier conjunto inferior es no negativa. En efecto, su complemento es una unión de cuadrantes superiores que parten de los índices mínimos $s_k$ del complemento. Listarlos como en (1). Al añadir el cuadrante de $s_k$ para $k\ge2$, la intersección con los anteriores es exactamente el cuadrante de $s_{k-1}\vee s_k$. Como el total sobre un cuadrante de origen s es $C(s)$, se concluye por (1). Por capas, cualquier función no negativa g decreciente en ambas coordenadas cumple
$$
                       \sum DC\cdot g\ \ge0.                   \tag{2}
$$

No se exige positividad celda a celda. Si a cierta resolución hay dos cajas disjuntas de masa dos, una con dos puntos que sólo se separan al refinar en X y otra con dos que sólo se separan al refinar en Y', se pueden tener los cuatro máximos $2,2,2,1$ y diferencia $-1$.

## 3. Exceso

Asignar pesos no negativos a una colección de cajas, permitiendo todo número de repeticiones. Escribir N para su suma puntual ponderada, $w_{ij}$ para el peso total de tipo $(i,j)$ y
$$
               W_{ij}=\sum_{u\le i,v\le j} w_{uv}.
$$
Para cualquier $h\ge0$ afirmamos
$$
                  \int_Y (N-h)_+\ \le\ \sum DC(i,j)(W_{ij}-h)_+. \tag{3}
$$

En efecto tomar $Z=\{N>h\}$ y llamar c a los máximos para la restricción a Z. La integral es a lo sumo
$$
 \sum c(i,j) w_{ij}-h c(0,0)=\sum Dc(i,j)(W_{ij}-h)
 \le \sum Dc(i,j)(W_{ij}-h)_+ .
$$
La igualdad es sumación por partes y la cota final usa (2) para c y $g=(h-W)_+$. Para pasar de c a C basta volver a sumar por partes. Si $F=(W-h)_+$, cada diferencia
$$
 F(i,j)-F(i-1,j)-F(i,j-1)+F(i-1,j-1)
$$
es no negativa, con ceros en índices negativos. En efecto W crece en ambas coordenadas y el incremento en i no decrece al aumentar j. Estas dos propiedades se mantienen al componer con una función creciente convexa. Como $c\le C$, queda demostrado (3).

En particular cualquier cota superior puntual de C es utilizable en (3). Los máximos de la forma obtenida alineando primero filas y luego columnas son cotas superiores, pues esa alineación acota la masa de cada caja individual por la del rectángulo inicial. Así (3) con los máximos reales nunca cobra más que esa alineación, y admite la comparación aunque los máximos de tipos distintos se alcancen en lugares incompatibles.

## 4. La base de período 144

Sea $V=2^a3^b$ con $a\ge4,b\ge2$. Podemos insertar todas las clases permitidas ausentes de módulo divisor de V. Sobre 144 intervienen exactamente los módulos
$$
                        4,6,12,16,18,36,72 .
$$
Dejan S sitios sin cubrir, con $S\ge49$ por la cota de unión. Sea $c_e$ la mayor cantidad de esos sitios en una clase módulo un divisor par e de 144. Usar la siguiente disyunción de cotas.

* Si $S\ge52$, conservar la cota inferior 52 y usar $c_e\le144/e$.
* Si $49\le S\le51$, conservar la cota 49 y usar la misma estimación salvo
$$
                          c_2\le28,\quad c_4\le27,\quad c_6\le16.       \tag{4}
$$

En el segundo caso el coste total en solapes, contando la multiplicidad menos uno en cada sitio cubierto, es a lo sumo dos. Entre las cinco primeras clases, toda intersección no vacía tiene al menos tres sitios salvo quizá la pareja $16,18$, de mcm 144. La clase de 4 y la de 6 tienen diferente paridad, que diremos par e impar tras trasladar. La de 16 debe ser par para evitar 6 y de residuo diferente al de 4. La de 18 debe ser impar para evitar 4 y no toca a 6. La de 12 es impar, pues de ser par tocaría a 4 o a 16.

Así, después de sólo las primeras cinco quedan 27 sitios pares y 28 impares. Cada clase impar módulo cuatro perdió doce sitios por la de seis. Cada clase par módulo seis perdió doce por la de cuatro. Entre las tres clases impares módulo seis, una fue cubierta y las otras dos perdieron por separado doce y ocho sitios, pues las clases de 12 y de 18 se cortan si están en la misma clase módulo seis. Esto prueba (4).

En V sea Y el levantamiento de esos S sitios. Las cadenas de las dos primeras secciones son las de residuos módulo $2^i$ y $3^j$. Una caja de tipo $(i,j)$ es una sola clase de módulo $d=2^i3^j$. Para d par y $e=\gcd(d,144)$ el máximo es
$$
                        C(i,j)=c_e\frac{V/144}{d/e}
$$
por el teorema chino de los restos. En efecto se selecciona una fracción $e/d$ de los levantamientos de cada sitio compatible. Usar las cotas anteriores da una tabla B que mayora C para todos esos d. Al descontar las clases restantes de módulos divisores de V basta restar B por cada módulo adicional admisible. Queda así un conjunto de supervivientes de tamaño al menos
$$
        S_0=(49\text{ o }52)(V/144)
                   -\sum_{d\mid V,\ d\nmid144,\ d+1\ \text{primo},\ d\ge4} B(i,j).
$$
En (3) podemos seguir usando B. La columna de d impar se omite en el cálculo de $DB(i,j)$ porque todas las clases proyectadas desde primos mayores que tres siguen teniendo módulo par y el sumando de (3) es cero en $i=0$.

## 5. Uso en el árbol y nueva cota

Para cada nueva potencia de primo $m=p^a$, $p\ge5$, aplicar [periodo §5](periodo.md) comenzando con el tamaño $S_0$ y la tabla de §4. En el cálculo de la suma de excesos sustituir las frecuencias de los dos primeros primos por $DB(i,j)$ y mantener las frecuencias ordinarias admitidas por la cota de hijos en los demás. Sólo se usa el resultado como cota de la suma de excesos.

La validez se ve aplicando en primer lugar el argumento de ordenación por prefijos de periodo §1 a las coordenadas de primos a partir de cinco, con cada sitio inicial fijo. Extendemos la cota a todos los sitios iniciales de Y, incluso los que ya no tienen descendientes. Para cada combinación fija de los rangos ordinarios quedan cajas con pesos en las dos primeras coordenadas. Se aplica (3) con la misma tabla B de §4 y después se suman los resultados. La comparación tiene lugar antes de introducir coeficientes con signo. La inducción de retención usa sólo que cada exceso así calculado sea una cota superior, por lo que sigue siendo válida.

Se utiliza [stairs.cpp](../../experiments/273/stairs.cpp) sobre la salida completa de [score.cpp](../../experiments/273/score.cpp), incluido el resumen con la cantidad de prefijos sin resolver. Para cada uno de ellos se vuelve a partir de la base de §4 verificando ambas alternativas, y se consideran asimismo extensiones por primos estrictamente mayores que los del prefijo. Si un prefijo no admite la base 144 o queda un factor de ampliación presupuestado superior a 100, el programa no certifica el resultado. El cálculo de cada cola multiplica el prefijo por todos los enteros hasta ese presupuesto que no tienen factores primos hasta el último del prefijo. Repetir una extensión no altera la validez.

El cálculo de retained ordena todos los costes en orden descendente. Para un corte en h, si A es la suma **con signo** de los coeficientes previos y T su suma ponderada por los costes, la cota de exceso es $T-hA$, con empates previos inocuos. Para $r=m-h$ se conserva la garantía positiva que maximiza $S'/(bm+10r)$ entre las ensayadas, donde $S'=rS+hA-T$ y b es un entero entre 1 y 25 elegido por el programa. Basta que una estrategia funcione para cada una de las dos alternativas al principio. No se descartan anticipadamente posiciones de la lista ordenada, a diferencia del caso con coeficientes todos positivos.

Para justificar los tamaños enteros, sea P el período antes de una ampliación de tamaño m y $Pm\le B_*=10^{16}$. Los coeficientes sobre d par divisor de P tienen valor absoluto a lo sumo $2P/d$, pues la suma de las cuatro cotas que definen la diferencia está acotada por el producto $P/d$ por $(1+1/2)(1+1/3)$. Las frecuencias posteriores se multiplican por factores no mayores que los tamaños divididos por las potencias correspondientes. En particular los coeficientes de 64 bits con signo bastan. La tabla de costes de la transformación sobre divisores no excede $mP$. Así, las sumas de coeficientes ponderadas por costes se acotan en valor absoluto por $2P(1+\log P)mP$, inferior a $10^{34}$. Para comparar se exige antes $0<S'\le mS\le B_*$ y después se multiplica por factores de hasta $35m$. Ambas operaciones son válidas en 128 bits con signo. Los índices se acotan como en periodo §4.

## 6. Reproducción

**Resultado.** El mínimo común múltiplo de los módulos de toda cobertura permitida es mayor que $10^{16}$. Los dos pasos se reproducen a partir de la raíz del proyecto. La primera orden de búsqueda tiene salida de estado uno porque delega casos en la segunda.

```sh
mkdir -p work/273
clang++ -std=c++17 -O3 experiments/273/score.cpp -o work/273/score
clang++ -std=c++17 -O3 experiments/273/stairs.cpp -o work/273/stairs
echo 10000000000000000 | work/273/score >work/273/score16 || test "$?" = 1
tail -1 work/273/score16
shasum -a 256 work/273/score16
work/273/stairs <work/273/score16
```

```text
10000000000000000 2569919 4048998 9035111297 780
8bcbaf2c328ad9a59d4d53345a5e166e7ede009b241e9a772fc94e468e5ad0f0  work/273/score16
10000000000000000 780 819 0
```

La última línea da el límite, los prefijos pendientes, los períodos comprobados en el segundo paso incluidas las extensiones, y las incidencias sin certificado. Con $10^{15}$ en la misma prueba se obtienen 50, 50 y cero respectivamente. Estos resultados consideran el mcm de los módulos. No prueban que uno deba superar el límite individualmente ni resuelven la existencia de cobertura.

## 7. Alcance de la comparación

La mejora frente a comprimir filas y luego columnas puede ser estricta. En dos coordenadas binarias con sólo los sitios $(0,0),(1,1)$ y masa uno en cada sitio, tomar una caja que fija la primera coordenada y otra que fija la segunda, ambas con peso uno. Para $h=1/2$ el máximo de la integral de exceso es $3/2$, alcanzado cuando ambas cajas contienen al mismo sitio. La tabla de máximos $(2,1,1,1)$ da exactamente $3/2$ en (3). La tabla de la figura comprimida, que es una fila o una columna de dos sitios, da 2 en ambos órdenes.

No se puede extender (3) a tres cadenas sustituyendo simplemente D por la tercera diferencia. Dar masa uno a cada uno de los sitios binarios $000,110,101$. Las tres cajas de peso uno son $x=1$, $y=0$ y $z=0$. En los tres sitios $N=2$, por lo que para $h=1$ el exceso es tres. Las capacidades reales son 3 a resolución nula, 2 al fijar una coordenada y 1 al fijar dos o tres. En el lado derecho sólo intervienen las resoluciones con dos o tres coordenadas fijadas. Las diferencias de las de dos son cero y la de tres es uno, dando un valor total de sólo dos. El ejemplo también impide extender directamente (2), ya que la diferencia de orden tres en el origen es $3-6+3-1=-1$. Se puede incluir en coordenadas de primos distintos usando sólo dos valores por coordenada.

[Formalización parcial](lean.md).

## 8. Una potencia adicional por cada cadena

Aunque el ejemplo anterior impide el paso directo, para $d\ge2$ cadenas se obtiene
$$
        \int_Y (N-h)_+^{d-1}\ \le\
             \sum (D_1\cdots D_d C)(s)\,(W_s-h)_+^{d-1}.          \tag{5}
$$
Aquí los índices s tienen d entradas, cada $D_i$ es la diferencia valor actual menos siguiente en la i-ésima entrada, C es la capacidad real máxima en cada tipo y $W_s$ suma los pesos de los tipos menores o iguales coordenada a coordenada. Sigue siendo lícito mayorar C punto a punto antes de tomar diferencias.

Probar simultáneamente la comparación y su validez al sustituir C por cualquier mayorante. Se puede suponer que el espacio no está vacío, pues para el vacío se puede usar un solo punto de masa cero. También se puede admitir cajas vacías etiquetadas con cualquier tipo. Para probar la desigualdad basta sustituirlas por cajas no vacías del mismo tipo, sin disminuir el lado izquierdo ni alterar el derecho. El caso de dos cadenas es (3). Para el paso de $d-1$ a d, ordenar las cajas por primera coordenada no decreciente. Fijar un mayorante B de C y añadir una caja A de tipo $(i,t)$ con peso que crece de cero a su valor final. En el lado izquierdo de (5) la derivada es
$$
                   (d-1)\int_A(N-h)_+^{d-2}.
$$
En A la primera restricción de cada caja ya puesta es automática o incompatible. Las restricciones restantes son las de las otras $d-1$ cadenas en el espacio A. Se conserva la caja actual, con el peso que lleve, y se pueden omitir las incompatibles.

Para igualar exactamente los pesos acumulados, ignorar la primera restricción de **todas** las cajas, incluidas las incompatibles, y en las restantes reemplazar las resoluciones u por $u\vee t$. Conservar las clases de las coordenadas de resolución al menos la pedida por t, restringidas a A. En las coordenadas de resolución menor usar todo A. Cuando alguna restricción restante sea vacía se admite una caja vacía del tipo señalado. Esto sólo puede aumentar la integral en la derivada.

Quedan en A cadenas de índices a partir de t cuya partición inicial es trivial. Para $u\ge t$ cada capacidad queda acotada por $B(i,u)$, pues se trabaja dentro de la primera clase de resolución i. El peso acumulado es exactamente $W_{i,u}$. Por inducción la derivada inicial es a lo sumo
$$
        (d-1)\sum_{u\ge t}(D_2\cdots D_d B)(i,u)
                                  (W_{i,u}-h)_+^{d-2}.
$$
Esta expresión coincide con la derivada del lado derecho de (5) con B. En efecto sólo varían los valores con primera resolución al menos i y demás resoluciones al menos t. Como los pesos ya introducidos no usan una primera resolución mayor que i, se suma telescópicamente en esa coordenada. Al integrar y añadir las cajas una tras otra se obtiene (5).
