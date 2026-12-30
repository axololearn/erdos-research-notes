# Cuándo un máximo global se reduce a una plantilla finita

29 de diciembre de 2026 UTC. Usamos [inserción](insercion.md) §§1–2 y la teoría estándar de grafones como en [frontera](frontera.md). Toda integral sin dominio indicado es con medida uniforme sobre el intervalo unidad o un producto de copias suyas.

## 1. Selección y enunciado

Maximizar sobre los grafones sin triángulos W, en este orden lexicográfico,

1. el coste mínimo de corte $B=\min_f Q_f$,
2. el segundo momento $D=\int d(x)^2 dx$ del grado $d(x)=\int W(x,y)dy$,
3. la probabilidad $L$ de que dos puntos independientes tengan filas iguales casi en todas partes.

Los dos primeros criterios son continuos para la distancia de corte, el segundo por ser una densidad de árbol. Los máximos existen por compacidad. Todo máximo tras el segundo criterio es binario, porque pasar al indicador del soporte positivo no crea triángulos y, si hay aumento sobre un conjunto de medida positiva, mejora estrictamente D sin reducir B.

El tercer criterio alcanza un máximo dentro del compacto anterior. En efecto, ante una sucesión convergente en distancia de corte, tras alinear por cambios de variable, la convergencia a un límite binario es también en $L^1$. Se ve integrando la diferencia sobre las zonas del límite cero y uno, aproximando sus indicadores por sumas de rectángulos. Así la función de dos puntos que mide la distancia $L^1$ de las filas converge en $L^1$ sobre el cuadrado. La medida de su nivel cero es semicontinua superiormente, por ejemplo aproximando $1_{t=0}$ desde arriba por $(1-jt)_+$ para distancias no negativas y $j\to\infty$. Esto prueba además la invariancia requerida para límites binarios a distancia de corte cero.

Escribir $Wf(x)=\int W(x,y)f(y)dy$. Sean óptimas todas las funciones $-1\le f\le1$ que dan $Q_f=\tfrac14\iint W(x,y)(1+f(x)f(y))=B$, identificadas casi en todas partes. **Hipótesis de margen.** Para alguna $\eta>0$ se tiene
$$
                    |Wf(x)|\ge\eta\quad\text{casi en todo x}           \tag{1}
$$
para cada f óptima, incluidas las fraccionarias.

**Teorema.** El W seleccionado bajo (1) es una ampliación completa de una plantilla finita. Con m el número de óptimos salvo signo global, el número n de clases distintas cumple
$$
 n(4B+\eta)\le m,\qquad
 m\le 2^h,\qquad h=\left\lceil\frac{2}{\eta^2}\log\frac2\eta\right\rceil .    \tag{2}
$$
Si $B>1/25$, necesariamente $m\ge7$. El teorema no demuestra (1). Cuando no se cumple, hay óptimos fraccionarios o binarios con regiones de margen arbitrariamente pequeño y medida positiva.

## 2. Aislamiento y cuenta

Por la condición de optimalidad de [inserción §2](insercion.md), $fWf=-|Wf|$ casi en todas partes para cada óptimo. Así (1) fuerza que sea de signos. Para cualquier g en la bola unidad y $u=\|g-f\|_1$,
$$
             Q_g-Q_f\ge\eta u/2-u^2/4.                              \tag{3}
$$
El término de primer orden integra $(g-f)Wf/2$ y el núcleo cuadrático está acotado por uno. En particular dos óptimos distintos están separados por al menos $2\eta$ en $L^1$, o sea por desacuerdo de medida al menos $\eta$. En un óptimo f la distancia $\|g-f\|_1=1-\int gf$ es continua para la topología débil estrella en la bola. La compacidad del conjunto de óptimos da por tanto finitud.

Tomar h muestras uniformes independientes $y_j$. A partir de las h etiquetas $f(y_j)$, predecir f en x por el signo opuesto al de $\sum_j W(x,y_j)f(y_j)$ con una regla fija en empate. Por Hoeffding para variables entre −1 y 1 y por (1), el error esperado en medida es a lo sumo $e^{-h\eta^2/2}$. Para que la fracción de óptimos mal predichos sea a lo sumo la mitad, usamos la separación reforzada siguiente.

Sean f y g óptimos distintos, U su conjunto de desacuerdo, de medida s. En U se tiene $|W(f-g)|=|Wf|+|Wg|\ge 2\eta$ por los signos. Luego $\int_U W(x,y)dy\ge\eta$ casi en todo x de U. Integrar y aplicar Mantel ponderado dentro de U da $s\eta\le s^2/2$, es decir $s\ge2\eta$. La versión de grafones se obtiene también por muestreo. Por Markov, la probabilidad de un error de medida al menos $\eta$ es a lo sumo $1/2$ para cada óptimo. Por tanto para alguna muestra al menos la mitad de los $2m$ signos óptimos tienen error menor que $\eta$. Sus etiquetas en la muestra son distintas por desigualdad triangular. Esto da la segunda cota de (2).

## 3. Las perturbaciones permitidas

Sea v acotada de integral cero, ortogonal a todas las cargas $a_f=(d+fWf)/2$ para los óptimos. Exigir además $v(x)v(y)\ge0$ en casi todo par con $W(x,y)>0$. Cambiar la medida a densidad $1+tv$ con $|t|$ pequeño. Conserva la masa uno, es equivalente a la original y da un grafón sin triángulos tras identificación del espacio con el intervalo.

Los antiguos óptimos tienen coste al menos B en ambas direcciones, por la ortogonalidad para el término lineal y por los signos para el cuadrático. Para comprobarlo también en todos los demás cortes, notar que la nueva función de campo $W((1+tv)f)$ difiere uniformemente de $Wf$ a lo sumo en $|t|\|v\|_1$. Con t pequeño conserva el signo y margen al menos $\eta/2$. Por (3) aplicado en la nueva medida, los cortes en la bola original $\|g-f\|_1<\eta/2$ tampoco bajan de B, pues la nueva distancia es menor que $\eta$ si $|t|\|v\|_\infty<1$. Fuera de la unión de esas bolas queda un compacto para la topología débil estrella sin óptimos. El funcional original tiene brecha positiva allí si el compacto no es vacío. Los costes perturbados convergen uniformemente a los originales. Se conserva pues el primer máximo para ambos signos.

El grado nuevo es $d+tWv$. En el segundo criterio se tiene la identidad
$$
 \frac{D(t)+D(-t)}2-D(0)=t^2\left(\int(Wv)^2+2\int v d Wv\right).
$$
Los dos sumandos son no negativos, el segundo por la restricción de signos. Por maximalidad se anulan y $Wv=0$ casi en todas partes. Además ambos sentidos conservan D.

## 4. Por qué sólo quedan finitas filas

Sea I cualquier independiente medible. En $L^2(I)$ tomar E generado por la constante y los m campos $a_f$ restringidos a I. Si v es acotada y ortogonal a E, al extenderla por cero satisface §3. En consecuencia, para casi todo y la sección $W(\cdot,y)|_I$ pertenece a E. En detalle, basta imponer la anulación frente a un conjunto denso numerable de elementos acotados de $E^\perp$, que existe por separabilidad y proyección ortogonal de funciones acotadas, ya que E tiene base acotada.

Un espacio de dimensión r de funciones tiene a lo sumo $2^r$ elementos binarios distintos salvo conjuntos nulos. En efecto tomar una base de la envolvente de los elementos binarios formada por tales elementos. Sus valores conjuntos forman a lo sumo $2^r$ patrones y determinan una partición finita módulo conjuntos nulos. De las celdas de medida positiva elegir tantas como elementos de esa base, con vectores de valores que sean linealmente independientes. Existen por la independencia funcional. Los valores en ellas determinan el elemento. De aquí que las secciones anteriores sólo tengan finitos tipos. Partiendo I por los valores de todos esos tipos, Fubini muestra que hay sólo finitas filas distintas de W en I, salvo un conjunto nulo. En particular casi todo x de I pertenece a una clase de gemelos de medida positiva.

Por [inserción §2](insercion.md) hay una ley de óptimos tal que $\mathbb E a_f(x)=2B$ casi en todas partes. Así $d(x)\ge4B+\eta$ por (1). Aplicar lo anterior a casi toda vecindad I, que es independiente. El conjunto de puntos de clase de gemelos de medida cero tiene intersección nula con casi toda vecindad. Es medible porque la medida de la clase es la integral del indicador de distancia cero de filas. Integrar de nuevo usando $d\ge4B+\eta$ muestra que este conjunto es nulo. Quedan a lo sumo numerables clases de masa positiva.

## 5. El tercer criterio

W es constante casi en todas partes en cada producto de dos clases, por simetría y Fubini. El valor en cada cuadrado propio es cero por ausencia de triángulos. Cada óptimo es constante por clase por (1) y la regla de signos. Para una familia finita de clases escribir la columna de sus m cargas. La media con la ley anterior es constante $2B>0$ pues el pentágono equilibrado da $B\ge1/25$.

Una relación no trivial como (1) de [siete](siete.md), en clases disjuntas sin aristas entre los dos lados de la relación, da un v de §3. Basta dividir el coeficiente firmado en cada clase por su masa y extender por cero. La forma lineal constante obliga a que la integral se anule. Los dos primeros criterios se conservan. Las clases de gemelos no cambian al variar equivalentemente la medida, y L es la suma de los cuadrados de las masas de las clases. El promedio de sus valores para t y −t aumenta estrictamente, contradicción.

Así cualquier familia independiente finita tiene tamaño a lo sumo m. En particular cada fila de la plantilla tiene a lo sumo m clases vecinas. Integrando la cantidad de vecinos en cualquier subconjunto finito de n clases se obtiene $n(4B+\eta)\le m$. No puede haber infinitas clases. Por último, [siete §§1–5](siete.md) sólo exige la exclusión de relaciones que acabamos de probar y la pérdida mayor que $1/25$. Si se da esta última, resulta $m\ge7$.
