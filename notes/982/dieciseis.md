# Once distancias en un 22-gono con dieciséis vértices concíclicos

29 de diciembre de 2026 UTC. [Enunciado y antecedentes](frontera.md). Se trabaja con distancias euclidianas positivas. Para un conjunto S denotamos por $d_S(p)$ el número de longitudes distintas de p a $S\setminus\{p\}$.

**Teorema con cálculo finito.** Si un polígono estrictamente convexo de 22 vértices tiene al menos dieciséis en una misma circunferencia, entonces desde algún vértice se ven al menos once distancias distintas. Lo mismo vale con 23 vértices, pues podemos borrar uno sin tocar los dieciséis.

[Ecam70](https://github.com/Ecam70/erdos-982-notes/blob/main/pinned22.tex) trata diecisiete, incluidos casos no regulares. Usaremos su cuenta de coincidencias y su observación sobre las pérdidas al componer dos reflexiones. Para dieciséis, la cota de seis en esa composición ya no permite intersectar dos conjuntos de más de la mitad del círculo discreto. Clasificamos todos los patrones compatibles con las repeticiones internas por cortes lineales de un cono de huecos angulares. La segunda parte tiene en cuenta las cuerdas efectivamente disponibles, la posición angular y un disco interior. Los cálculos que siguen también abarcan diecisiete en adelante sin presuponer la exactitud de la enumeración previa.

## 1. Normalización de los huecos

Supóngase que todos los vértices ven a lo sumo diez distancias. Elegir dieciséis de la circunferencia y llamarlos S. Sus argumentos en orden circular determinan dieciséis huecos positivos cuya suma es una vuelta. Desde cada $p\in S$, una distancia a S puede aparecer a lo sumo dos veces. Las parejas de igual distancia son intercambiadas por la reflexión respecto del diámetro por p. Entre quince blancos hay por tanto al menos cinco parejas, necesariamente disjuntas.

Cada una de las dieciséis reflexiones lleva al menos once puntos de S a S, contando su centro de reflexión angular p. La composición de dos lleva al menos seis puntos de S a S. Tomar las dos reflexiones correspondientes a los extremos de un hueco mínimo u, en el orden que da rotación positiva de $2u$. Por lo anterior hay seis comienzos distintos de arcos de longitud $2u$ entre puntos de S. Cada uno consiste en un hueco de tamaño $2u$ o dos consecutivos de tamaño u.

En [gaps.cpp](../../experiments/982/gaps.cpp) se recorren subconjuntos de seis comienzos entre los dieciséis índices, conservando un representante por rotación de sus máscaras. Se ensayan ambas formas por comienzo. Se rechazan las prescripciones contradictorias y si sólo se eligieron huecos dobles se intenta fijar cada posible hueco mínimo en las restantes posiciones. No es preciso prohibir otras apariciones de $2u$. Así se obtienen 22 390 entradas, con solapamientos permitidos. En cada entrada se rota el origen para facilitar la búsqueda.

## 2. Cortes del cono

Cada vector de huecos de una entrada pertenece al cono generado por un vector inicial, de coordenadas dos en los dobles y uno en las demás posiciones, y los vectores unitarios de las posiciones sin prescripción. El coeficiente del inicial es u y ha de ser estrictamente positivo. Esto garantiza positividad de todos los huecos. El resto de coeficientes son holguras no negativas. Todavía no se fija la suma de los huecos porque todas las comparaciones son homogéneas.

En cada centro i se recorren desde ambos extremos los quince blancos restantes en orden circular, sin repetir el centro. Sean $a\le b$ los índices extremos restantes, desde 1 hasta 15, y $g$ el vector de huecos. Se compara con cero el funcional lineal
$$
 T(g)=\sum_{j=0}^{a-1}g_{i+j}-\sum_{j=b}^{15}g_{i+j}
$$
con índices de g módulo dieciséis. Dos blancos se emparejan si y sólo si sus distancias angulares en esos dos sentidos son iguales. Si $T<0$, el primer blanco carece de pareja en la lista y se retira. Si $T>0$ se retira el último. Si $T=0$ se emparejan los dos y se retiran. Estas son las comparaciones de dos listas monótonas. Basta alcanzar cinco parejas para pasar al siguiente centro. Se descarta una rama si quedan menos blancos que el doble de las parejas aún necesarias. Al haber quince blancos, por centro se pueden perder a lo sumo cinco sin emparejar.

Se mantienen rayos extremos del cono cerrado y marcas que indican las desigualdades que deben ser estrictas. Las formas no negativas que lo definen dentro de su subespacio son las coordenadas iniciales (u y las holguras libres) y las desigualdades añadidas en las comparaciones. En cada rayo se guardan las que son positivas en él. Una combinación con ambos coeficientes positivos lleva por tanto la unión de los dos conjuntos de marcas.

* Si T tiene ambos signos en los rayos, se corta por $T=0$ y se forman ambos lados cerrados. La cara de igualdad conserva los rayos con valor cero. A ellos se añaden, para cada pareja de rayos adyacentes con $T(x)>0>T(y)$, los rayos
$$
                        T(x)y-T(y)x.
$$
  Se dividen las coordenadas por su máximo común divisor. Cada lado cerrado utiliza los rayos de la cara y los viejos del signo elegido. En este último caso se marca como estricta la desigualdad de signo y se anota su positividad sólo en los viejos del signo elegido.
* Si T tiene un solo signo además de posibles ceros, se visita también la cara de ceros. Se permite el cono original para el signo existente, relajando esa desigualdad. Esta rama puede incluir casos extra. Todo punto auténtico sigue el camino de sus comparaciones reales. Si T es idénticamente cero sólo se visita el emparejamiento.
* Una cara mantiene las condiciones estrictas exactamente cuando, para cada una, algún rayo que la genera tiene la marca. En efecto, la suma de los rayos cumple todas simultáneamente. Los dos lados de un corte con ambos signos también conservan las condiciones previas por convexidad, mezclando un punto que las cumple con un rayo del signo deseado.

Para justificar la regla de los rayos, la cara mínima de un punto se obtiene anulando las desigualdades que allí se anulan. En ese subespacio las demás siguen siendo estrictas en un entorno relativo del punto. La cara mínima que contiene dos rayos se obtiene así en su suma. Tiene dimensión dos si y sólo si no hay un tercer rayo extremo cuya lista de marcas positivas esté contenida en la unión de las dos listas, pues el cono es apuntado y una cara de dimensión dos tiene exactamente dos rayos extremos. Éste es el test de adyacencia de scan. Si el corte crea un rayo nuevo, en el interior relativo de su cara mínima original la dimensión disminuyó en uno al imponer la igualdad, así que esa cara era de dimensión dos. Recíprocamente cada cara de dimensión dos atravesada entre ambos rayos produce el rayo indicado. Esto prueba la enumeración por inducción.

Cada entrada tiene dimensión a lo sumo once. El código emplea diecisiete marcas para u y las posibles holguras y reserva cinco más por centro. El contador de blancos ya descartados sin emparejar elige una marca nueva cuando hay bifurcación estricta. Antes de una de esas bifurcaciones el contador es a lo sumo cuatro. Las ramas que vuelven a una llamada previa restauran la máscara anterior.

## 3. Fin de la enumeración

En cuanto sólo queda un rayo, se prueba el patrón directamente en los dieciséis centros. El ensayo usa las dos listas ordenadas sin relajar signos. Se guarda una sola copia hasta giro y reflexión. Si se agotan los dieciséis centros sin reducirse a una sola dirección el programa falla mediante una aserción, en vez de descartar ese caso. Nunca ocurrió. Independientemente, la composición de reflexiones da una explicación de la rigidez. Normalicemos la vuelta a uno. El conjunto finito $D=\{2(x-y):x,y\in S\}$ en $\mathbb R/\mathbb Z$ verifica $D\subseteq S-S$ porque seis es positivo. Luego $2D\subseteq D$. La sucesión de dobles de cualquier diferencia se repite y ésta es racional. Un cono de dimensión mayor que uno que pasase las cinco igualdades por centro y las condiciones estrictas contendría, al normalizarlo, argumentos irracionales.

Todos los enteros de los rayos normalizados se comprueban menores que $10^7$. Los funcionales tienen módulo a lo sumo $16\cdot10^7$ y cada coordenada antes de normalizar queda por debajo de $32\cdot10^{14}$, dentro del entero con signo de 64 bits. En la fase de comparación del patrón la vuelta es menor que $16\cdot10^7$. Las marcas caben en 128 bits. La ejecución produjo 228 975 111 pruebas de direcciones con 9 301 patrones finales.

## 4. Puntos sobre la circunferencia y fuera de ella

Se usa [chords.py](../../experiments/982/chords.py). Sea A el conjunto de todos los vértices en la circunferencia, de radio uno y centro O, con $a=|A|\ge16$. Cada patrón inicial tiene hueco máximo menor que media vuelta, lo que se comprueba en el programa. Por tanto O es interior al polígono formado por A. En particular O no es un vértice, y no hay dos vértices en una misma semirrecta que parte de O.

Sea B un conjunto del círculo ya reconstruido a partir de S. Si sus argumentos son enteros módulo g en pasos de $1/g$ de vuelta, todo otro vértice X debe tener dirección $j/(2g)$ desde O. En efecto, al ver al menos dieciséis blancos con diez longitudes debe ver una pareja a igual distancia, y la mediatriz de esa pareja es un diámetro de la circunferencia. Basta duplicar la malla y probar las direcciones sin ocupar. Para una dirección j el número de distancias a B es exactamente el número de separaciones angulares no orientadas distintas respecto de j, por el coseno y por ser el radio de X positivo. Se admiten a lo sumo diez.

Para añadir otro punto circular se verifica además en cada vértice de B que la nueva cuerda no aumente el número de longitudes por encima de diez. Se normalizan los nuevos huecos por su máximo común divisor, giro y reflexión. Esto permite construir todas las ampliaciones circulares una a una. Con veintidós puntos sobre el círculo la cota de once es inmediata.

Para cada posible A se tratan conjuntamente los $s=22-a$ puntos de fuera de la circunferencia, incluidos los interiores al disco. Poner
$$
 J=\sum_{p\in A}(10-d_A(p)).
$$
En una fila desde p clasificar las distancias a los s puntos según aparezcan o no en las cuerdas desde p a A. H cuenta incidencias $(p,X)$ del primer tipo, una por punto X aunque haya dos cuerdas testigo. Entre las longitudes nuevas contar grupos de blancos del mismo valor, N grupos en total. Un grupo de tamaño t aporta $t-1$ a R y $\binom t2$ a B'. Cada par de blancos tiene a lo sumo dos centros en A equidistantes, por su mediatriz. Sumando las desigualdades $t-1\le\binom t2$ y $2(t-1)\le1+\binom t2$ obtenemos, como en el §2 de Ecam70,
$$
 N\le J,\qquad B'\le s(s-1),\qquad
 H=as-N-R\ \ge\ as-J-\min\{s(s-1),\lfloor(s(s-1)+J)/2\rfloor\}.             \tag{1}
$$

En la malla duplicada de M posiciones consideremos un centro circular p, una dirección j y la separación angular discreta h de ambos. Si una cuerda de p de paso k se repite al mirar al punto X de esa dirección y radio $\rho\ne1$, se tiene
$$
 \rho^2-2\rho\cos(2\pi h/M)+2\cos(2\pi k/M)-1=0.                          \tag{2}
$$
Sólo se usan pasos k presentes en la fila de p. Además $\rho\ge\cos(\pi u_{\max})$, donde $u_{\max}$ es el hueco máximo de A en vueltas. El disco de ese radio está contenido en el polígono circular, por la distancia de O a cada lado. X no puede ser interior a ese polígono.

Para cada j se encierran las raíces de (2) en intervalos cerrados con extremos enteros tras escalar por $10^{14}$. Si $h=k$ se retira exactamente la raíz uno y queda $2\cos(2\pi h/M)-1$. Se desechan los intervalos cuyo extremo superior es menor que la cota inferior certificada para el radio. Se agrupan los demás por componentes conexas de su unión. Para cada componente se cuentan los centros p distintos que contribuyen. El máximo es cota superior para las incidencias de un solo punto X en esa dirección porque su radio real ha de pertenecer simultáneamente a los intervalos de todas sus incidencias. Sumando los s mayores máximos direccionales se acota H por arriba, al ser distintas las direcciones de los s puntos. Si faltan direcciones no hay configuración.

Para certificar los intervalos se encierra $\pi$ entre $3.141592653589793238$ y ese valor más $10^{-18}$ por la identidad de Machin y series alternadas. Para el coseno se evalúa el polinomio de Taylor de grado 40 en el argumento aproximado. La derivada tiene módulo a lo sumo uno y el resto es a lo sumo $4^{41}/41!$. El error total, escalado, es menor que uno. Se redondean los intervalos hacia afuera. En las raíces cuadradas se usa la raíz entera por defecto y una unidad adicional para la cota superior. Un discriminante de signo indeterminado se conserva con extremo inferior nulo.

## 5. Resultado y reproducción

La última columna es el mínimo de la cota inferior (1) menos la superior calculada, entre todos los patrones de la fila.

| a | Patrones | Máxima suma de huecos primitivos | Mínimo |
|---:|---:|---:|---:|
| 16 | 9301 | 44 | 6 |
| 17 | 1733 | 38 | 18 |
| 18 | 248 | 38 | 18 |
| 19 | 31 | 38 | 26 |
| 20 | 3 | 38 | 31 |
| 21 | 1 | 21 | 21 |

Todos los mínimos son positivos. Esto contradice (1) y termina la prueba bajo la hipótesis de conciclicidad. Desde la raíz del proyecto ejecutar sin desactivar las aserciones, con un compilador que acepte enteros de 128 bits.

```sh
mkdir -p work/982
clang++ -O3 -std=c++20 experiments/982/gaps.cpp -o work/982/gaps
work/982/gaps > work/982/gaps.txt
python3 experiments/982/chords.py work/982/gaps.txt
```

La huella SHA-256 de la tabla de dieciséis en el orden de salida fue `4729113e6a47e97a5c8b93c3ef74f4fe6da23f6ea352bf60a04b3cde46ef89ee`. La búsqueda en C++ y el cálculo de intervalos de Python quedan fuera de Lean.
