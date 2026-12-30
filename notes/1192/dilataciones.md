# Tres sumandos impares con dilataciones y marcos arbitrarios

29 de diciembre de 2026 UTC. Tercer cambio. Se amplía [mixtas](mixtas.md) al caso de escalas repetidas o distintas en el orden tres. La combinación de acciones con soportes compartidos sigue la estrategia de [Hong, teorema 6.4](https://hexagonmath.org/pdf/2612.07885v1#page=20) para la cúbica alabeada. Cambian los grados, los contactos y los grupos de permutaciones. Ver [frontera](frontera.md).

## 1. Enunciado y agrupación

Sea $X(t)=(t,t^3,t^5)$, $C=X(\mathbb F_q)$, con $q$ potencia de un primo $p>324$. Para cada una de M listas elegir un desplazamiento v y tres aplicaciones lineales invertibles $L_1,L_2,L_3$, todos definidos sobre $\mathbb F_q$, permitiendo toda clase de repeticiones. La lista cubre
$$
                         v+L_1 C+L_2 C+L_3 C.
$$
El número de blancos comunes omitidos es al menos
$$
                       3^{-62 M} q^3 - O(B^M q^{5/2})                 \tag{1}
$$
para una constante absoluta B. La §6 mejora el término principal a $3^{-M}q^3$. En particular una unión de s copias afines de C que forme una base de orden tres requiere $s\gg(\log q)^{1/3}$. Este orden se alcanza usando sólo traslaciones por la cota superior de [Hong, §13.4](https://hexagonmath.org/pdf/2612.07885v1#page=51). Queda abierta la construcción de una base general.

Las curvas geométricas, sin los desplazamientos, se agrupan por homotecia sobre $k=\overline{\mathbb F}_q$. En cada grupo tomar un marco representante Y. Escribir las curvas de ese grupo como $aY$ con $a\in k^*$. La parametrización puede cambiar por un automorfismo de la recta que fija cero, luego por un cambio de escala del parámetro. Los únicos escalares que preservan Y son $\pm1$, por las dos primeras potencias, así que se guardan los pesos módulo signo, $[a]=\{a,-a\}$. Las escalas no tienen por qué pertenecer al cuerpo de base. Toda curva de entrada está definida sobre ese cuerpo y dos curvas iguales geométricamente tienen los mismos puntos racionales. Se descartan listas repetidas por v y multiconjunto de curvas geométricas.

Usar las acciones de [mixtas](mixtas.md), sobre raíces para tres curvas iguales y sobre descomposiciones módulo permutación de curvas iguales en los demás casos. Estas acciones se definen sobre el cuerpo de base usando una parametrización racional común para las curvas iguales. Para calcular el grupo geométrico se puede cambiar la parametrización sobre k.

## 2. Listas entre grupos y listas de un solo grupo

Si intervienen al menos dos grupos de homotecia en una lista, se mantiene una transposición exclusiva como en [mixtas §§2–4](mixtas.md). Se eligen tres posiciones con índices de contacto distintos dentro de cada grupo, usando los marcos representantes. Cada grupo aparece a lo sumo dos veces, así que hay espacio. Las columnas de la diferencial se multiplican por los pesos no nulos. En la verificación de la segunda derivada los factores siguen siendo constantes no nulas y, en el caso recíproco, $\alpha$ se modifica por una constante no nula. Por tanto se conserva el pliegue.

Al comparar ese valor crítico con otro, la separación por caracteres y polos da la suma con signo de los pesos en cada índice de cada grupo como elemento de k. En el valor elegido hay tres índices de grupo y contacto con coeficiente no nulo. Para igualarlo hacen falta al menos tres posiciones, necesariamente una en cada índice y con el mismo peso módulo signo. Ello determina la lista y el punto del cociente. Los argumentos del infinito y separabilidad siguen siendo los mismos. Así la transposición actúa trivialmente incluso en todas las listas de un solo grupo.

Quedan las listas con las tres curvas de un grupo fijo. Cambiando marco y restando el desplazamiento, considerar
$$
   aX(x)+bX(y)+cX(z)=(s,u,v_5).
$$
Vamos a calcular las acciones cuando los tres pesos no son todos iguales módulo signo. Para estos cálculos fijar s y u algebraicamente independientes y trabajar sobre la clausura de $k(s,u)$, con $v_5$ aún variable. El grupo de permutaciones obtenido por este cambio de base es un subgrupo del grupo geométrico sobre los tres blancos.

## 3. Ramas de colisión y recuperación de pesos

El jacobiano ordenado es, salvo una constante no nula, el producto de las diferencias de los cuadrados de los parámetros. Al colisionar, por ejemplo, $y=\pm z$ con $b\pm c\ne0$, se obtiene una superficie etiquetada por
$$
                        \{[a],[b\pm c]\}.                          \tag{2}
$$
En general asociar a una etiqueta $\{[h],[j]\}$ la clausura de la imagen de $hX(t)+jX(w)$, transformada por el marco y el desplazamiento de la lista. La superficie es irreducible y tiene normales densas, pues en $t^2\ne w^2$ los dos vectores tangentes son independientes y el polinomio de la normal tiene raíces $t^2,w^2$. Para un punto general, fijando su normal se recuperan sin ambigüedad los dos coeficientes con signo sobre los dos contactos elegidos como referencia. Esto usa [mixtas §2](mixtas.md), ahora con pesos constantes en k. En particular las superficies coinciden sólo con el mismo grupo, desplazamiento y etiqueta. Si $[h]\ne[j]$ hay una sola asignación de los contactos a los pesos para cada valor crítico genérico. Si son iguales hay dos asignaciones. Ambas parametrizaciones son dominantes sobre $(s,u)$ por el jacobiano de las primeras dos coordenadas.

Las fusiones de peso nulo dan sólo una curva. En las demás, el núcleo en las dos posiciones que se fusionan es generado por $(c,-b)$ en el ejemplo de (2), y es transversal a $y=\pm z$ porque $b\pm c\ne0$. El determinante tiene un cero simple, por lo que hay ramificación simple en cada asignación. También al fijar s y u genéricos se conserva esa ramificación sobre la recta de $v_5$, pues la proyección de la superficie a esas dos coordenadas es genéricamente étale. Las etiquetas diferentes no se encuentran al fijar s y u genéricos. La frontera al infinito no aporta otras superficies con normales densas por [mixtas §4](mixtas.md).

### Tres pesos distintos módulo signo

Se obtienen seis etiquetas, las dos de (2) y sus permutaciones cíclicas. Son todas distintas. Las dos con el mismo peso solitario difieren porque $bc\ne0$. Una igualdad entre dos con pesos solitarios a y b requeriría $[b\pm c]=[b]$ y $[a\pm c]=[a]$, que forzaría simultáneamente $[c]=[2b]=[2a]$. Por tanto la igualdad de los dos miembros de una etiqueta ocurre exactamente cuando hay una relación $\pm a\pm b\pm c=0$, en cuyo caso hay tres etiquetas de miembros iguales y tres de miembros distintos. En cada superficie la inercia es una transposición si los miembros difieren, y dos transposiciones disjuntas si coinciden.

El conjunto de seis etiquetas recupera los tres pesos módulo signo. Poner $p_j=a^{2j}+b^{2j}+c^{2j}$. Sumando sobre las etiquetas $\{[h],[j]\}$, con ambos miembros incluso cuando coincidan, se obtiene
$$
 \sum(h^2+j^2)=6p_1,\qquad \sum h^2j^2=4(a^2b^2+a^2c^2+b^2c^2),
 \qquad \sum(h^6+j^6)=30p_1p_2-24p_3.
$$
El desarrollo de $(b+c)^6+(b-c)^6$ aporta $2(b^6+c^6)+30(b^4c^2+b^2c^4)$. Se recuperan $p_1,p_2,p_3$ y por Newton los tres cuadrados.

### Dos pesos repetidos módulo signo

Escribir $(a,a,c)$ con $[a]\ne[c]$. Pasar al cociente por intercambio de las primeras dos posiciones. Su jacobiano se obtiene dividiendo el jacobiano ordenado por $x-y$, de modo que la diagonal $x=y$ genérica ya no ramifica. La antidiagonal da sólo una curva. Las únicas etiquetas de ramificación con normales densas son
$$
                         \{[a],[a+c]\},\qquad \{[a],[a-c]\}.
$$
Son distintas y tienen exactamente un miembro común, $[a]$. Se recupera $c^2$ por $(a+c)^2+(a-c)^2-2a^2=2c^2$. Cada asignación es única en el cociente salvo el intercambio entre miembros iguales de una etiqueta como antes. En al menos una de las dos superficies aparece una transposición.

## 4. Grados y grupos geométricos

### Tres pesos distintos

Al fijar s y u la fuente compactificada es la cúbica plana
$$
 ax+by+cz=sT,\qquad ax^3+by^3+cz^3=uT^3
$$
en el espacio proyectivo con coordenadas $x,y,z,T$. Es lisa. En la parte afín una singularidad exigiría $x^2=y^2=z^2$, incompatible con s y u genéricos. En el infinito la derivada respecto de T en la ecuación lineal es $-s$ y en la cúbica es cero, mientras las otras tres derivadas de la cúbica no se anulan simultáneamente. Por tanto la curva es geométricamente irreducible.

La función $v_5=(ax^5+by^5+cz^5)/T^5$ tiene sus polos en el infinito. Si no hay relación firmada cero entre los pesos, los tres puntos del infinito son simples por la misma prueba de rango ahora en la recta $T=0$. En ellos no se anula el numerador de $v_5$. En efecto, la anulación simultánea de las potencias primera, tercera y quinta obliga, por Vandermonde tras agrupar cuadrados iguales, a que cada grupo no nulo de parámetros iguales módulo signo tenga suma firmada de pesos nula. Esto es imposible para un grupo de dos y por hipótesis también para uno de tres. Así el grado es 15. Por §3 en cada valor crítico finito hay una sola transposición. La monodromía geométrica transitiva está generada por esas transposiciones y sus conjugadas. En efecto el cociente por el subgrupo normal que generan daría una cubierta conexa de la recta proyectiva ramificada a lo sumo en el infinito, tame por $p>15$, necesariamente trivial por Riemann–Hurwitz. Un grupo transitivo generado por transposiciones es el grupo simétrico completo.

Si hay una relación, cambiar signos para que $a+b+c=0$. El único punto de contacto múltiple con el infinito es $(1,1,1,0)$, pues la elección de signos que da suma cero es única salvo inversión total. Tomar $x=1,y=1+\tau,z=1+\sigma$. Las ecuaciones dan
$$
 b\tau+c\sigma=sT,\qquad
 3sT+3Q+b\tau^3+c\sigma^3=uT^3,\quad Q=b\tau^2+c\sigma^2 .
$$
Se tiene parámetro local $\tau$, con $\sigma=-(b/c)\tau+O(\tau^2)$ y $sT=-Q+O(\tau^3)$. El coeficiente cuadrático de Q es $b(b+c)/c\ne0$. Así T tiene orden dos y el numerador de $v_5$ es $5sT+10Q+O(\tau^3)=5Q+O(\tau^3)$, de orden dos. El polo tiene orden ocho. El otro punto del infinito aporta cinco por Vandermonde, de modo que el grado es 13. Es primo y la acción transitiva contiene una transposición por §3. Es por ello el simétrico completo, pues las componentes del grafo de transposiciones conjugadas tienen tamaño común mayor que uno y divisor de 13.

### Dos pesos repetidos

Normalizar los pesos como $(1,1,c)$, dividiendo también los blancos por a y renombrando c. Escribir $w=s-cz$, $U=u-cz^3$. Se tiene
$$
 x+y=w,\qquad xy=(w^3-U)/(3w),\qquad
 v_5=\frac{9wc z^5-w^6+5w^3U+5U^2}{9w}.
$$
La variable z parametriza el cociente. En $w=0$ hay un polo simple por genericidad de u. Los coeficientes de $z^6,z^5$ en el numerador son respectivamente
$$
           -c^2(c^2-1)(c^2-4),\qquad 3sc(2c^2-3)(c^2-1).
$$
Si $c^2=4$ se obtiene grado cinco, primo. En otro caso el grado es seis y hay un polo de orden cinco en el infinito. La inercia allí da un ciclo de cinco puntos con uno fijo. Una partición invariante en bloques propios no triviales tendría tamaño de bloque y número de bloques menores que cinco, imposible al aplicar ese ciclo primero a los bloques y luego dentro de cada uno. Así la acción es primitiva en ambos casos y contiene una transposición por §3. El mismo argumento del grafo da el simétrico completo.

En resumen, las acciones con al menos dos pesos distintos en un grupo tienen grupo geométrico $S_D$ con $D\in\{5,6,13,15\}$. Las tres curvas iguales dan $S_3$ sobre raíces por [impares §2](impares.md).

## 5. Omisión conjunta

Sea $G_0$ el grupo geométrico conjunto y sea J su imagen en las listas de un solo grupo de homotecia. Su segunda derivada $J''$ se proyecta trivialmente en las acciones sobre tres raíces y sobreyectivamente en $A_D$ para todas las acciones con $D\ge5$. Se tiene
$$
                    J''=\prod_{D\ge5} A_D
$$
con un factor por cada lista de esos grados. En efecto, un subgrupo subdirecto de un producto de grupos simples no abelianos es producto de diagonales por clases de factores isomorfos. Se ve por inducción al añadir el último factor. El núcleo de la proyección a los anteriores da todo ese factor o es trivial por simplicidad. En el segundo caso el nuevo factor es imagen de un producto de simples y sólo un factor puede sobreyectar, porque las imágenes son normales y conmutan.

Una diagonal entre dos factores requeriría el mismo grado D y, por normalidad de $J''$ en J, que todo elemento de J trivial en uno centralizara el alternante en el otro. El centralizador de $A_D$ en $S_D$ es trivial, por ejemplo mirando los soportes de los 3-ciclos. Pero dos listas distintas del mismo grado tienen diferentes conjuntos de superficies de ramificación con normales densas por §3. En una superficie que las distingue la inercia es no trivial en una, trivial en la otra. Esto excluye la diagonal incluso en grado seis.

La imagen de J en las listas de tres curvas iguales es el producto completo de los $S_3$ por [impares §4](impares.md). En la clase aritmética de Frobenius módulo $G_0$ se puede por tanto pedir ausencia de puntos fijos en esas acciones a coste de un factor $1/3$ por lista. Después promediar por $J''$ en las demás listas de un solo grupo. En cada $S_D$ queda fijada la paridad pero se permite una permutación uniforme de esa paridad, independientemente por factor. La probabilidad de no fijar ningún punto es al menos $1/3$ en ambas paridades. Por inclusión-exclusión, la fracción ordinaria es $\sum_{j=0}^D(-1)^j/j!$ y el desequilibrio entre números de permutaciones sin fijos de las dos paridades es $(-1)^{D-1}(D-1)$, al sumar signos y observar que sólo contribuyen los términos que dejan a lo sumo una letra libre. Para $D\ge5$ la fracción ordinaria es al menos $44/120$ y la corrección en valor absoluto a lo sumo $4/120$.

Para las listas entre grupos distintos volver a §2. Las transposiciones exclusivas y sus conjugadas generan el producto de simétricos de los bloques de [mixtas §5](mixtas.md), sin actuar en ninguna lista de un solo grupo. Para cada lista hay a lo sumo 62 bloques porque cada uno tiene al menos dos elementos y el grado no supera $5^3=125$. Independientemente de la permutación ya elegida y de los bloques que fije, promediar por ese producto cuesta a lo sumo un factor $3^{62}$ por lista para conseguir la ausencia simultánea de puntos fijos. Todos estos promedios se hacen dentro de la misma clase aritmética. Esto da probabilidad al menos $3^{-62 M}$. Aplicando [mixtas §6](mixtas.md), con los cocientes y acciones de §1, resulta (1). La constante del exponente es deliberadamente tosca. No se afirma la base 3 por lista para las listas entre varios grupos.

## 6. Refinamiento del exponente

Se puede sustituir $3^{-62M}$ por $3^{-M}$ en (1). Para ello las dos etapas de §5 se realizan en orden inverso.

En una superficie de colisión con normales densas de una lista de un solo grupo, las dos posiciones de contacto de ese grupo llevan coeficientes no nulos. Esto incluye las listas puras, con coeficientes 2 y 1 por la escala común. Ninguna acción entre varios grupos tiene ramificación allí. En efecto la separación de §2 y [mixtas §4](mixtas.md) exigiría una tupla crítica que aportase al menos dos posiciones en el grupo indicado y ninguna contribución neta de los otros grupos. Pero si aparece otro grupo hace falta una posición más y no puede anularse por sí sola. La reciprocidad de parámetros no cambia esto, por la separación de polos en [mixtas §2](mixtas.md). La posibilidad de ramas en el infinito está excluida sobre esas superficies.

Tomar ahora como J la imagen, en las listas de un solo grupo, del núcleo geométrico de todas las acciones entre varios grupos. Este J sigue proyectándose al simétrico completo en cada lista de un solo grupo. En efecto para cada lista hay una superficie de colisión con normales densas que da una transposición por §§3–4 o por el caso puro. La inercia está en el núcleo y la proyección del núcleo es normal en el simétrico. Las inercias de las superficies que distinguen dos listas de igual grado siguen también en este núcleo. Por tanto el argumento de §5 para $J''$ se aplica sin cambios. La proyección en las listas puras vuelve a ser producto completo porque sus inercias distinguen todas las listas puras entre sí.

Primero promediar las acciones entre grupos por [mixtas §5](mixtas.md), con la media de bloques fijos igual a uno por acción y Jensen. Así se gana al menos $1/3$ por lista. Condicionando después en el elemento de esas acciones, aún se puede promediar por el nuevo J en las demás, con coste a lo sumo tres por lista. Esto da el refinamiento.
