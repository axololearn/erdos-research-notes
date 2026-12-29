# La cota 77/100 para la propiedad (8,2)

**Teorema.** Si $H$ es una familia de conjuntos de tamaño $k\ge1$ tal que cualesquiera ocho miembros distintos admiten una transversal de a lo sumo dos puntos, entonces

$$
\tau(H)\le \lfloor 77k/100\rfloor+7.
$$

En particular $\limsup_{k\to\infty}f(k,8)/k\le 77/100$. Es un resultado parcial sobre los parámetros del [problema 644](https://erdosproblemaday.com/problem/644). Quedan abiertas en esta nota tanto la existencia del límite como la pregunta para siete. La diferencia de coeficientes respecto de $7/9$ es $7/900$.

## Contexto y materiales

Se parte de la estrategia de eliminar intervalos de intersección de [Xiang](https://aixiv.online/pdf/2612.03865v1), de las [selecciones de grado acotado](https://erdosproblems.ai/wiki/research/erdos_644/degree_bounded_selections) y del trabajo de [López Sanz](https://erdosproblemaday.com/submission/sbvvhc), que da $7/9$ para ocho. Aquí se combina un catálogo de particiones fraccionarias con una cuarta fila elegida antes de decidir las particiones finales. Se usa el espectro ya restringido también en esa cuarta fila. La comparación se refiere a las cotas de esas fuentes, sin pretensión de prioridad absoluta.

La prueba incluye una verificación finita por aritmética lineal racional. Se necesitan [el programa](../../experiments/644/band77.py) y [los datos](../../experiments/644/band77_masks.json) en el mismo directorio. Ejecutar desde la raíz del proyecto con Python 3.10 o posterior y el paquete `z3-solver` instalado.

```sh
python3 experiments/644/band77.py
```

No se usa tolerancia numérica. La prueba confía en operaciones enteras de Python y en las respuestas del decisor de aritmética lineal real sin cuantificadores de Z3. Se detiene ante una respuesta indeterminada. No es una formalización asistida por un núcleo de pruebas.

## 1. Elecciones

Poner $T=77/100$ y suponer $\tau(H)>Tk+7$. Si hubiera menos de ocho miembros bastaría con un punto de cada uno. En adelante toda lista de a lo sumo ocho miembros, incluso con repeticiones, admite una transversal de dos puntos por ampliación. Cualquier conjunto de a lo sumo $Tk+7$ puntos es evitado por algún miembro. Sólo se usa esta propiedad de elección, válida también en familias infinitas. Llamaremos filas a los miembros y mediremos tamaños en unidades de $k$, salvo indicación en contrario.

Sea $d=|A\cap B|/k$ un valor que trataremos de excluir. Siempre será $d<T$. Salvo en el segundo paso de la tabla de la sección 4, elegir una tercera fila $C$ que evite $A\cap B$ y además $\lceil (T-d)k/2\rceil$ puntos de cada una de las dos diferencias. Cabe en ambas y se evitan a lo sumo $Tk+2$ puntos. Las otras dos intersecciones tienen medidas $u\ge v$ con $2u\le 2-T-d$. 

**Elección asimétrica para el segundo paso.** Cuando $0.39\le d\le0.45$, pedir en este paso que $C$ evite la intersección y, en las respectivas diferencias, medidas $1-d-0.39$ y $T+0.39-1=0.16$, redondeando ambas cantidades de puntos hacia arriba. Son no negativas y caben en las diferencias. El coste total sigue siendo a lo sumo $Tk+2$. Las nuevas intersecciones tienen cotas respectivas $0.39$ y $2-T-d-0.39$, con la segunda al menos igual que la primera. En este paso se imponen $v\le0.39$, $u\le 2-T-d-0.39$ en lugar de la cota simétrica.

En los dos métodos la intersección triple es vacía. Reordenar las filas como $A_1,A_2,A_3$ de manera que las medidas de las clases

$$
P_i=A_j\cap A_\ell,\qquad Q_i=A_i\setminus(A_j\cup A_\ell),
\qquad \{i,j,\ell\}=\{1,2,3\}
$$

sean, en el orden $P_1,P_2,P_3,Q_1,Q_2,Q_3$,

$$
s=(x,y,z,1-y-z,1-x-z,1-x-y),\qquad x\ge y\ge z\ge0,\quad x+y\le1.
$$

Así $(x,y,z)$ es la ordenación de $(d,u,v)$. Las seis clases son disjuntas. Una pareja corta las tres filas exactamente cuando tiene un punto en cada una de dos clases $P$ distintas, o un punto en $P_i$ y el otro en $Q_i$. En efecto, al menos un punto debe estar en dos de las tres filas y ninguno puede estar en tres.

## 2. Destruir todas las parejas

Una máscara es un subconjunto no vacío de las posiciones $0,1,2,3,4$ para las cinco filas adicionales. Su entero es la suma de los $2^j$ correspondientes. Para cada $P_i$ se da una lista no vacía de máscaras. Dos máscaras de listas $P$ de índices distintos deben intersectarse. Para $Q_i$ se usan todas las máscaras minimales que intersectan cada máscara de $P_i$. Se pueden descartar superconjuntos en cualquier lista.

Asignar a cada punto de la unión una de sus máscaras y en cada posición elegir una fila que evite todos los puntos asignados a ella. Si se logra, cualquier pareja candidata es evitada en alguna posición. Esto contradice la propiedad de ocho filas. Admitiremos dos métodos.

* **Fijo.** Se reparten fraccionariamente las seis masas entre las máscaras de sus listas, con carga total a lo sumo $T$ en cada posición.
* **Adaptativo.** Se elige primero la fila $D$ de posición cero. Sea $r$ el vector de las medidas que ocupa en las seis clases. Para las subclases exteriores de medidas $s-r$ se permiten todas las máscaras. En las interiores de medidas $r$ sólo se permiten las que omiten la posición cero. La carga se controla únicamente en las cuatro posiciones restantes. Una máscara que contiene cero sólo exige en esa posición la ausencia que ya consta.

**Redondeo.** En cualquiera de los dos casos, una solución fraccionaria factible da las filas necesarias. Suprimir las subclases de masa cero. Si quedan $a$ subclases y $b$ posiciones aún libres, tomar un vértice del politopo acotado de repartos. A lo sumo $a+b$ variables son positivas por las $a$ igualdades de masa y las $b$ restricciones de carga. En efecto, más columnas en el soporte admitirían una perturbación no nula en ambos sentidos que preservaría esas $a+b$ cantidades. Multiplicar por $k$ y redondear hacia abajo. En una subclase con $h$ variables positivas sobran a lo sumo $h-1$ puntos, pues el total es entero. Reasignarlos a una máscara utilizada de esa subclase. Sobran en total a lo sumo $b\le5$ puntos, de modo que cada fila puede elegirse evitando a lo sumo $Tk+5$ puntos. Los puntos de las subclases son indistinguibles para las exigencias pendientes.

## 3. Estrategias para la cuarta fila

Suponer que ninguna medida de intersección pertenece al intervalo abierto $(L,U)$, que puede ser vacío. Se tiene

$$
0\le r_i\le s_i,\quad \sum_{i=1}^6 r_i\le1,\qquad
r_{i+3}+\sum_{1\le j\le3,\ j\ne i} r_j\notin(L,U)\quad (i=1,2,3).
$$

La última cantidad es la medida de $D\cap A_i$. Si $D=A_i$, vale uno, también permitido.

**Prioridades.** Recorrer, en el orden indicado, las clases de una de las listas siguientes. Los números de la izquierda son identificadores del archivo de datos.

| Id | Orden |
|---|---|
| 0 | $P_2,P_3,P_1,Q_1$ |
| 1 | $P_1,P_3,P_2,Q_2$ |
| 2 | $P_1,P_2,P_3,Q_3$ |

En los tres casos se alcanza al menos masa uno, pues la lista contiene una fila completa. Pedir que $D$ evite los primeros $\lceil Tk\rceil$ puntos. Si $S$ es la masa acumulada hasta una clase inclusive, la medida de $D$ en ella es a lo sumo $\max(0,S-T)$. En el certificado se recoge como $r_i=0$ o $r_i\le S-T$. Las listas pueden dar filas distintas. Si ninguna contradicción es posible, cada lista utilizada tendrá su propia respuesta válida y deberán fracasar todas las particiones ensayadas **para la misma respuesta de esa lista**.

**Tope, identificador 3.** Sólo se usa al final, con $0.54\le d\le0.595$ y $(L,U)=(0.15,0.54)$. Por $u\le(2-T-d)/2\le0.345$ resulta $x=d$, $y,z\le0.15$. Poner $c=0.245$. Pedir que $D$ evite $P_2,P_3$ enteras y medidas $x-c$ de $P_1$ y $T-x+c-y-z$ de $Q_1$, redondeando ambos números de puntos hacia arriba. La última medida es no negativa porque $T-0.595+c-0.30>0$ y no excede $1-y-z$ porque $T-x+c\le1$. El coste es a lo sumo $Tk+2$. Se obtiene

$$
r_2=r_3=0,\quad r_1\le c,\quad r_4\le 1+x-c-T.
$$

## 4. Verificación finita de las exclusiones

Cada fila de la tabla excluye un intervalo **cerrado**, usando exclusivamente la ausencia previa del intervalo abierto indicado. Los extremos de esta tabla están en milésimas. Los pasos tercero y cuarto que parten del mismo intervalo pueden ejecutarse en cualquier orden.

| Excluir | Usar | Tests adaptativos |
|---|---|---|
| $[250,390]$ | vacío | 5 |
| $[390,450]$ | $(250,390)$ | 0 |
| $[190,250]$ | $(250,450)$ | 6 |
| $[450,540]$ | $(250,450)$ | 7 |
| $[150,190]$ | $(190,540)$ | 4 |
| $[540,595]$ | $(150,540)$ | 2 |

La clave `static` contiene 26 pares de listas y regiones propuestas. Una región está definida por el dominio ordenado de la sección 1 y por las desigualdades $ax+by+cz+e\le0$ especificadas por cuádruplas. El programa enumera todos los vértices resolviendo ternas de planos independientes por menores y descartando los puntos que incumplen alguna restricción. En todo vértice de un politopo acotado de tres coordenadas las normales activas generan el espacio, incluso si el politopo tiene dimensión menor que tres. Para esos 291 vértices contados con multiplicidad se comprueba directamente la factibilidad de las particiones fijas por programación lineal. El reparto se interpola por convexidad, pues las seis masas dependen afínmente de las coordenadas. Por tanto un posible contraejemplo debe estar fuera de todas estas regiones.

La clave `adaptive` da, para cada paso, pares de identificador de respuesta y listas $P$. Para un vector de masas $a=(s-r,r)$, sean $M_i$ las listas admisibles según la sección 2, proyectadas en las cuatro posiciones pendientes. Si alguna lista vacía se necesita en masa positiva, el test fracasa. Eliminando esas listas cuando su masa es cero, la condición de reparto factible es exactamente

$$
\sum_i a_i\min_{m\in M_i}\sum_{j\in m}w_j
\ \le\ T\sum_{j=1}^4 w_j\qquad (w\in\mathbb R_{\ge0}^4).
$$

En efecto, los vectores de carga posibles forman la suma de los convexos de las máscaras indicadoras escalados por $a_i$. Si el vector constante $T$ no pertenece a esa suma más el ortante no negativo, la separación estricta de un punto de un convexo cerrado produce un precio con mínimo superior al coste del vector constante. El precio ha de ser no negativo por el ortante añadido. Recíprocamente, tal desigualdad estricta impide el reparto.

Basta probar 101 rayos. Las comparaciones de sumas de subconjuntos son lineales y sus paredes tienen normales en $\{-1,0,1\}^4$. Incluir todas las normales no nulas salvo signo, también las coordenadas. En cada cono del arreglo la expresión es lineal. Se puede cortar el ortante por $\sum w_j=1$ y examinar los vértices de cada celda. Cada vértice debe anular tres normales linealmente independientes, pues de otro modo hay un movimiento en ambos sentidos en ese corte. El programa genera por menores todos esos rayos, conserva los no negativos y los reduce por el máximo común divisor. Los costes mínimos en ellos son enteros conocidos. Cada fracaso se expresa entonces por una disyunción de desigualdades estrictas lineales.

Para cada paso se postulan simultáneamente las condiciones del triple, la ausencia de intersecciones en el intervalo previamente excluido, la no pertenencia a todas las regiones fijas y una respuesta por identificador con todos sus tests fallidos. Z3 da `unsat` en los seis pasos. Por las secciones 1 a 3 esto prueba que ninguna medida pertenece a $[0.15,0.595]$.

## 5. De la brecha a una transversal

Llamar pequeña a una intersección de medida $<0.15$ y grande a una de medida $>0.595$. No puede haber tres filas sin intersección común con todas sus intersecciones pequeñas. En tal caso $P=P_1\cup P_2\cup P_3$ tiene medida $<0.45$. Elegir $D$ evitando $P$, dividir $D$ en cuatro partes lo más iguales posible y para cada parte elegir una fila evitando su unión con $P$. Cada petición cuesta menos de $(0.45+1/4)k+1<Tk+7$. Una pareja que corte las tres primeras filas necesita un punto en $P$. Para cortar $D$ el otro ha de estar en $D$, y la fila asociada a su parte evita a ambos.

En consecuencia toda intersección pequeña tiene medida $<0.04$. En caso contrario la elección de la sección 1 daría $u,v\le(2-T-0.04)/2=0.595$ y un triple prohibido. Por otra parte, la relación de intersección grande es de equivalencia. Dos intersecciones grandes con la misma fila fuerzan en ella una intersección de medida mayor que $2(0.595)-1=0.19$, que por la brecha ha de ser grande.

Si hay una sola clase, cualesquiera $\lfloor0.405k\rfloor+1$ puntos de una fila son una transversal. Si hay al menos dos, elegir representantes $A,B$ de dos clases diferentes. Toda fila exterior a ambas corta $I=A\cap B$, por la imposibilidad de un triple pequeño sin intersección común. Ampliar $I$ en $B$ hasta $\lfloor0.405k\rfloor+1$ puntos. Así se corta también toda la clase de $B$. Por subaditividad, la clase de $A$ tiene transversal mínima de tamaño mayor que $0.365k+6$, y por simetría también la de $B$.

Tomar una fila de la clase de $A$ y otras tres de ella que eviten respectivamente los tres tercios redondeados de la primera. Es posible porque $\lceil k/3\rceil<0.365k+6$. Las cuatro carecen de punto común. Toda pareja que las corta está enteramente en su unión $V$. Cada fila de la clase de $B$ tiene en $V$ una traza de tamaño menor que $4(0.04)k$. Escoger sucesivamente tres de esa clase con trazas disjuntas, evitando las anteriores, que en conjunto cuestan a lo sumo $0.32k$. Dos puntos en $V$ no cortan las tres trazas. Estas siete filas dan la contradicción final. $\square$

