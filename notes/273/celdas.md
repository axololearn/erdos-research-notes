# Reparto de costes entre sitios físicos

30 de diciembre de 2026 UTC. [Antecedentes y límites de la evidencia](frontera.md). En el [suplemento a la nota 18 de Pérez](https://github.com/sergiopereez/erdos-273/blob/ed6ea538330d6f13715472b260fc74db45e1bc7d/updates/2026-12-27/Note-18.pdf#page=3), una clase de los primos exteriores se asigna a un grupo de paridad y, si el módulo es múltiplo de tres, a una de tres regiones. Aquí se deduce de los mismos presupuestos una condición conjunta por **cada uno de los 144 sitios**. El paso de máximos a asignaciones es abstracto y no requiere cálculos externos.

## 1. De máximos a repartos

Sean dos cadenas de particiones de Y, y cajas con resoluciones s y pesos no negativos como en [escalera §§1–3](escalera.md). Definir $F_s=(W_s-h)_+$ y
$$
 B_{ij}=F_{ij}-F_{i-1,j}-F_{i,j-1}+F_{i-1,j-1}
$$
con ceros en los índices negativos. Se tiene $B\ge0$. Entonces existen números $b_{s,A}\ge0$, uno por tipo y caja posible A de ese tipo, cumpliendo simultáneamente
$$
              \sum_A b_{s,A}\le B_s,\qquad
              (N(y)-h)_+\le\sum_{s,A\ni y} b_{s,A}
              \quad(y\in Y).                                   \tag{1}
$$

Minimizar sobre el producto de los símplices de presupuesto la suma de cuadrados de las carencias positivas. Hay mínimo por compacidad. Llamar $c(y)$ a las sumas de b incidentes en y en el mínimo, y $\mu_y=((N(y)-h)_+-c(y))_+$. Para cualquier otro servicio $c'$ factible, la derivada unilateral hacia él es $-2\sum_y\mu_y(c'(y)-c(y))$, necesariamente no negativa. Así el servicio óptimo maximiza la masa con pesos $\mu$. Eligiendo en cada tipo una caja de masa máxima C se obtiene $\sum_y\mu_y c(y)=\sum_s B_s C(s)$. Por (3) de escalera con esa medida,
$$
  \sum_y\mu_y^2=\sum_y\mu_y((N(y)-h)_+-c(y))\le0,
$$
lo que demuestra (1). No se requiere que las masas que interesen después sean las mismas para todos los tipos.

## 2. Pruebas sobre los sitios

En el 273 fijar una cubierta finita y un módulo base $M=2^a3^b$. Sean Y los sitios de $\mathbb Z/M$ que sobreviven a las clases de módulo divisor de M. Todo módulo m restante tiene tipo $s=(i,j)$ dado por $g_s=\gcd(M,m)=2^i3^j$. Escribir $A_m$ para los sitios de Y congruentes al residuo de m módulo $g_s$. Para cada prueba ordenar primero las coordenadas 2 y 3, después las de 5,7,11 en cualquier orden y finalmente los primos mayores en orden creciente. Para $q\ge5$ elegir
$$
 0\le\delta_q\le1-1/q,\qquad \gamma_q=1/(1-\delta_q),\qquad
 h_q(x)=\gamma_q(x-\delta_q)_+ .
$$

Los umbrales de $q\ge13$ son comunes a todas las pruebas. Sea $q(m)$ el último primo de m en el orden. Definir $T_q=\prod_{p\text{ anterior a }q}p^{\nu_p}$ con rangos independientes de colas $\Pr(\nu_p\ge k)=\gamma_p p^{-k}$ para $k\ge1$, usando $\gamma_2=\gamma_3=1$. Definir
$$
 w_m=q^{-u}\mathbf1_{d/g_s\mid T_q}
 \quad(m=d q^u,\ q=q(m)\ge5,\ q\nmid d),\qquad
 N_q(y)=\sum_{m:q(m)=q} w_m\mathbf1_{y\in A_m}.
$$
Se necesita para todo sitio y prueba
$$
 1\le \sum_{m:q(m)\le3}\frac{g_s}{m}\mathbf1_{y\in A_m}
       +\sum_{q\ge5}\mathbb E h_q(N_q(y)).                       \tag{2}
$$

En efecto trabajar en un período común múltiplo de M condicionado al sitio y. Dejar uniformes las dos coordenadas adicionales en 2 y 3, de ahí el primer coste. En cada nueva coordenada, sobre cada prefijo, dar a la unión de lo alcanzado en esa etapa masa $h_q(\alpha)$ si su proporción uniforme es $\alpha$, repartida uniformemente dentro y fuera, con la propia ley uniforme en los extremos. Las masas puntuales son a lo sumo $\gamma_q$ veces las uniformes. La fracción alcanzada está acotada por la suma de los pesos $q^{-u}$ de las clases compatibles con el prefijo.

Eliminar las coordenadas anteriores en orden inverso, fijando los rangos ya reemplazados. En cada prefijo la suma de los k mayores valores de $h_q$ de esa suma ponderada es máxima cuando las congruencias se alinean en cero, por el argumento de [período §1](periodo.md). Esto vale también para un último átomo fraccionario por interpolación lineal. Concentrando la masa bajo la cota puntual en esos mayores valores, una condición de exponente $l\ge1$ queda satisfecha con probabilidad $\gamma_p/p^l$. En las dos coordenadas de base sólo intervienen exponentes por encima de $a,b$, que son justamente los de $d/g_s$. El resultado es (2) por la cota de unión. Las probabilidades construidas pueden depender de y y de la prueba.

## 3. Presupuestos altos compartidos

Para $q\ge13$ usar la distribución de referencia con $\gamma_p=1$ en $p=5,7,11$. Agrupar los rangos según $\eta=(\mathbf1_{\nu_p>0})_{p=5,7,11}$. La razón de las probabilidades de una prueba y de referencia en cada grupo es
$$
 R_\eta=\prod_{p=5,7,11}
 \begin{cases}
 \gamma_p&\eta_p=1,\\
 (p-\gamma_p)/(p-1)&\eta_p=0 .
 \end{cases}
$$
Escribir $W_{q,s}$ para la suma de $w_m$ de los m de etapa q y tipo $\le s$, incluyendo los que tienen $A_m$ vacío. Poner
$$
 H_{s,\eta}=\sum_{q\ge13}\mathbb E_{\rm ref}\mathbf1_\eta\, h_q(W_{q,s}),
$$
donde $\mathbf1_\eta$ selecciona el grupo. Puede ampliarse la colección de m para calcular cotas superiores de H.

Existen $x_{s,r,\eta}\ge0$ para $r\bmod g_s$ simultáneamente tales que
$$
 \sum_{u\le s,r\bmod g_u} x_{u,r,\eta}\le H_{s,\eta},\qquad
 \sum_{q\ge13}\mathbb E h_q(N_q(y))\le
    \sum_{s,\eta} R_\eta x_{s,y\bmod g_s,\eta}.                 \tag{3}
$$
Aplicar (1) para cada q y cada elección de rangos, con umbral $\delta_q$, a las clases físicas de los m multiplicando luego por $\gamma_q$. Los tipos de un solo divisor identifican cajas de la intersección de dos cadenas, los rangos sólo cambian pesos. Tomar esperanza de referencia en el grupo indicado y sumar en q. Las diferencias dobles de (1) telescopan en el primer miembro de (3), y en el segundo se cambia de ley por $R_\eta$. Basta truncar cada rango al mayor exponente requerido o uno si éste es menor, con lo cual todo es finito. Así, en (2) se puede reemplazar la contribución alta por el lado derecho de (3) con **las mismas variables para todas las pruebas**.

Para $M=144$ sea $\pi_s=\Pr(\min(\nu_2,4)=i,\min(\nu_3,2)=j)$ con rangos geométricos desde cero. En la hipótesis (4) del suplemento de Pérez, la suma de activaciones sin asignación condicionada a ese par de rangos truncados coincide en ley con $W_{q,s}$ para el mismo conjunto de módulos. Si $i<4$ el factor en dos debe dividir $2^i$ y entonces queda satisfecho. Si $i=4$, el exceso del rango sobre cuatro vuelve a tener la ley geométrica inicial. Lo mismo en tres. Por tanto, **condicionado a la hipótesis externa (4)** con sus umbrales, se puede usar
$$
     \pi_s \sum_{u\le s,r} x_{u,r,\eta}\le K_{s,\eta}+e_{s,\eta},
     \qquad e\ge0,\quad\sum e\le\epsilon .
$$
Sólo se necesitan los tipos con $i\ge1$ por paridad. No se está verificando la tabla ni la cota de la cola infinita.

## 4. Simultaneidad en todos los cortes

En (1) se puede exigir más. Sea $N_{\le t}$ la suma puntual de las cajas de tipos $\le t$. Se pueden escoger las mismas b de modo que
$$
  (N_{\le t}(y)-h)_+\le\sum_{s\le t,\ A\ni y} b_{s,A}
                 \qquad\text{para todo }y,t.                     \tag{4}
$$
En particular vale la segunda comparación de (3) restringiendo ambas partes a $s\le t$ para cualquier t, sin perder la simultaneidad.

Para probarlo, repetir cada punto una vez por cada par t posible y etiquetar las copias por dicho par. En la primera cadena, a nivel i cada clase U se convierte en el conjunto de $(y,t)$ con $y\in U$ y $t_1\ge i$, omitiendo conjuntos vacíos. Los puntos restantes constituyen **cada uno una clase unitaria**. A niveles siguientes siguen siendo unitarios, así que son particiones anidadas. La segunda cadena se modifica del mismo modo con j y $t_2$. Levantar cada caja de tipo s a los puntos de ella con $t\ge s$. Se mantiene el tipo, ya que estas cajas son intersecciones de dos clases levantadas. El peso en $(y,t)$ es precisamente $N_{\le t}(y)$.

Hay una salvedad. La salida de (1) puede querer gastar en una clase unitaria ya excluida por el corte. Para evitarlo, repetir toda la construcción con L copias indistinguibles de cada $(y,t)$ antes de formar las particiones. Sólo las clases unitarias excluidas distinguen las copias, y se hacen unitarias para cada una de ellas. Las cajas de salida con algún factor excluido tienen a lo sumo un punto. Descartarlas y promediar sobre las L copias deja un error a lo sumo $\sum_s B_s/L$ en cada punto.
Para las demás se conservan exactamente cajas originales con el filtro $s\le t$ y los presupuestos por tipo. Una subsucesión convergente en el producto fijo de símplices da (4).

Se admiten incluso cortes que dependan del punto y del tipo de etiqueta que se quiera estudiar, con tal de que cada etiqueta asigne a cada y un par de profundidades máximas. Esto sólo repite o elimina filas de (4). El caso que usa el rango en dos de un lado de la comparación y el de tres del otro debe respetar el corte rectangular en cada fila.

## 5. Presupuestos sobre escaleras completas

Para todo conjunto inferior D de tipos sea $t_1,\ldots,t_k$ su lista de máximos, en orden de primera coordenada creciente. Además de (3) se puede imponer, con las mismas variables,
$$
 \sum_{s\in D,r}x_{s,r,\eta}\le
    \sum_{i=1}^k H_{t_i,\eta}
        -\sum_{i=1}^{k-1} H_{t_i\wedge t_{i+1},\eta}.              \tag{5}
$$
Aquí la esquina común es el mínimo coordenada a coordenada. Para los m realmente presentes se obtiene sumando (1) y telescopando por uniones de rectángulos. En esta fórmula se puede usar **cualquier familia mayor de módulos** a derecha, conservando las mismas leyes y los mismos umbrales.

En efecto, comprobar la monotonía del lado derecho para cada q y valores de los rangos. Al incrementar un peso de tipo s, los índices i de los máximos afectados forman un intervalo entero, acaso vacío. Se incrementan exactamente las esquinas comunes entre máximos consecutivos del intervalo. Cada incremento de coste en una de esas esquinas lo absorbe el incremento en el máximo izquierdo, pues ambos pesos acumulados reciben el mismo incremento y $h_q$ es convexa. Queda además el del último máximo, no negativo. Se puede pasar a familias infinitas por límite si cada H converge. Se concluye tomando esperanza.

En particular, para $M=144$ se puede usar (4) de Pérez en los máximos, descontando en las esquinas comunes cotas **inferiores** obtenidas de cualquier subfamilia explícita de las admitidas en la tabla superior. Esto sólo exige que las dos comparaciones se refieran a una familia común de módulos, nunca que cada coste de máximo esté calculado con error de ambos signos.

Para ver que (5) da en general más que comparar cada rectángulo, tomar dos índices binarios con $H_{ij}=1$ en los tres primeros y $H_{11}=2$. Se consigue con pesos unitarios en $(0,0),(1,1)$ y umbral cero. Consumir una unidad en cada uno de $(0,1),(1,0)$ pasa los cuatro presupuestos rectangulares, mientras el presupuesto de la unión de esos dos rectángulos es uno.

Hay una interpretación exacta. Si $B_s^*$ son las diferencias dobles de H desde abajo, (5) para cargas no negativas $x_s=\sum_r x_{s,r,\eta}$ equivale a poder pagarlas con recursos de tamaños $B_s^*$, pudiendo aplicar el recurso v al gasto s sólo si $v\le s$. En efecto cualquier conjunto de gastos A dispone precisamente de los recursos en su clausura inferior D. El coste de A es a lo sumo el de D y se aplica el teorema de flujo máximo y corte mínimo en la red bipartita. A la inversa los gastos de D deben salir de D. En la versión física cada recurso trasladado a un tipo más grueso se aplica a la caja que contiene la dada, lo que conserva la dominación en (4). Así este criterio permite expresar los presupuestos exactos o combinar cotas parciales sin imponer positividad a diferencias de datos con redondeos desconocidos.

## 6. Diferencia de precios en un objetivo de Pérez

Fijar $M=144$ y los residuos
$$
 \begin{array}{c|rrrrrrr}
 m&4&6&12&16&18&36&72\\\hline
 a_m&0&1&3&2&5&11&17
 \end{array}
$$
como en el quinto renglón de [los 176 objetivos](https://github.com/sergiopereez/erdos-273/blob/ed6ea538330d6f13715472b260fc74db45e1bc7d/updates/2026-12-27/profiles/targets176.txt), caso 427 con paridad de 10 par. Queda en la región impar de resto dos módulo tres el conjunto
$$
 U=\{29,35,53,65,71,101,107,125,137,143\}.
$$
Las dos filas no vacías módulo nueve tienen longitudes seis y cuatro. Una clase módulo cuatro puede abarcar como mucho seis puntos de U, mientras que al comprimir ambas filas por la izquierda se cobran ocho, pues cada fila comprimida admite cuatro puntos en el rectángulo inicial. Considérese la etapa $q=37$ y como único módulo de esa etapa $148$, admisible por primalidad de 149. Con umbral cero el precio total en U de esa etapa es a lo sumo $6/37$ por (3), alcanzado eligiendo resto uno módulo cuatro. Al comprimir las filas como en la fórmula (2) de Pérez sería $8/37$ en las mismas unidades, contando un punto por sitio. Es una comparación local de los métodos sin usar una cota global exterior. No excluye al objetivo 427.

El [programa de comparación](../../experiments/273/sites.py) hace esta prueba en los 176 objetivos de Pérez para cada una de las seis regiones $U\subseteq Y$ y cada $d\mid144$ par. El precio comprimido en unidades de sitios se obtiene sumando, para las $9/\gcd(9,d)$ filas de mayor longitud, la menor de la longitud y $16/\gcd(16,d)$. El precio físico es el máximo de las ocupaciones módulo d en U. Las regiones se pueden recorrer en cualquier orden. Los cinco primeros residuos se trasladan para que la clase de módulo seis sea uno, como en [el programa de entrada](https://github.com/sergiopereez/erdos-273/blob/ed6ea538330d6f13715472b260fc74db45e1bc7d/updates/2026-12-27/profiles/check.py). Usar los [casos](https://github.com/sergiopereez/erdos-273/blob/ed6ea538330d6f13715472b260fc74db45e1bc7d/quick/cases.csv) y los objetivos enlazados, guardados en esas dos rutas relativas. Las huellas de entrada se controlan dentro del programa.

```sh
python3 experiments/273/sites.py work/perez273-quick-cases.csv work/perez273-profiles-targets176.txt
```

```text
68 3 [(4, 44), (8, 33), (12, 44), (24, 33), (36, 2)]
```


En 68 objetivos hay al menos un precio estrictamente menor, con diferencia máxima de tres sitios. Se listan también por d las cantidades de parejas de objetivo y región que mejoran. Para esos cinco d en orden se pueden usar los primos $q=13,17,13,13,17$ respectivamente, ya que los $dq+1$ son $53,137,157,313,613$. Por tanto los 68 ejemplos corresponden a posibles etapas con una sola clase. Estas diferencias no representan 68 exclusiones ni cuantifican lo que se gana al juntar todas las clases, pues el umbral y el conjunto de etapas activas intervienen en (3).

La deducción de (1) se comprueba en parte en [Lean](lean.md).
