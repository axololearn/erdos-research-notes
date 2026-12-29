# Una cantidad cuadrática de exigencias incompatibles en los dos lados

29 de diciembre de 2026 UTC. Resultado parcial con [lectura adversarial](../review-195-13.md) para [Erdős 195](https://erdosproblemaday.com/problem/195). Extiende el [argumento de un solo prefijo](mixto.md) a un conjunto sin orden, con pérdidas y con huecos. El punto nuevo del descenso cuantitativo es reponer los índices perdidos mediante dos pares distintos de hojas hermanas. El argumento no prohíbe todos los órdenes futuros.

## Teorema

Sea S un conjunto finito de enteros. Un par $a<b$ en S se llama **expuesto** si
$$
       3a-2b < 2a-b < 0\le 2b-a < 3b-2a
$$
y estos cuatro enteros están fuera de S. En todos los casos a y b son los dos términos interiores de una progresión de seis términos. Sea T cualquier orden binario de los enteros que elige el primer hijo en cada clase módulo una potencia de dos. Los dos elementos de un par se comparan en el primer nodo donde se separan.

Poner $Q=512$. Sean t y K enteros positivos, $K\ge Q$. Para cada lado, usar índices $s\ge0$ con etiqueta $s$ en el no negativo y $-1-s$ en el negativo. Supongamos que en cada lado y **en cada clase de índices módulo Q** hay por lo menos $100t$ índices de S en $[0,K)$ y al menos $100t$ en $[4K,\infty)$. Entonces, para todo T,
$$
     \#\{(a,b):a<b,\ a,b\in S,\ (a,b)\text{ expuesto},\ a<_T b\}
                  \ \ge\ t^2.                                      \tag{1}
$$

En particular si $[-m,m-1]\cap\mathbb Z\subseteq S$ se obtiene (1) con $t=\lfloor m/(500Q)\rfloor$ cuando $t\ge1$, usando $K=100Qt$. Resulta una cota $\gg m^2$ **independiente del número, tamaño y orden de los demás elementos de S**.

## Evitar extremos y destinos excepcionales

Suponer que hay menos de $t^2$ pares en (1). Formar el grafo de esos pares y marcar los vértices de grado al menos t. El conjunto F de marcados tiene tamaño menor que $2t$ por la suma de grados. Trabajar con $S_0=S\setminus F$. En lo que sigue, los máximos y las semillas se toman en $S_0$, pero los pares expuestos se refieren siempre a S.

Fijada una etiqueta de $S_0$ y dejando variar la segunda, se excluyen menos de $9t$ opciones si se descartan

* los vecinos de la fija en el grafo anterior,
* aquellas opciones para las que cualquiera de los cuatro destinos de las dos etiquetas cae en F.

En efecto, cada destino es afín con pendiente no nula en la etiqueta variable y se pierden menos de $t+4(2t)$ elecciones. La estimación vale al usar coordenadas de cualquiera de los lados.

## Reflexión en un máximo

En un lado fijo, usar el orden inducido por T sobre las etiquetas no negativas si es ése el lado elegido, y por el inverso de T sobre las negativas en el otro caso. Transportarlo a los índices s y prolongar esa coordenada a todos los enteros. En esos índices el lado opuesto está en las posiciones $-1-u$, donde u es el índice del otro lado. Las preferencias para las etiquetas del otro lado se invierten.

En un nodo U, suponer que todos los índices del lado opuesto en $S_0$ son a lo sumo M, con $M\ge0$. En un nodo contenido en U tomar índices ocupados $x,y\ge0$ de $S_0$ en los hijos anterior y posterior, respectivamente, con
$$
                 y-2x>M+1,qquad 3y-2x\notin S_0                      \tag{2}
$$
donde el segundo requisito se entiende en los índices del lado elegido. Fijado y, salvo menos de $9t$ excepciones entre los x que satisfacen (2), el destino $2y-x$ está en $S_0$ en esos índices.

En efecto, las dos prolongaciones $2x-y,3x-2y$ son menores que $-1-M$, permanecen en U y faltan en $S_0$. Descartar las opciones excepcionales del apartado anterior. Si también faltase $2y-x$ en $S_0$, los cuatro destinos faltarían en S y el par sería expuesto. En el lado no negativo x es la etiqueta menor y precede a y en T. En el negativo la etiqueta de y es la menor y precede en T a la de x, por inversión de las preferencias. En ambos casos el par pertenece al grafo, imposible tras descartar los vecinos.

## Descenso sin agotar las semillas

Afirmamos que ningún nodo V dentro de U, dividido en 32 hojas a cinco niveles de profundidad, puede tener en **cada** hoja al menos $50t$ índices de $S_0$ del lado elegido en $[0,L]$ y algún índice de ese lado al menos $4L$, donde $L\ge\max(M,2)$. Si V corresponde a una clase módulo h, las hojas corresponden a clases módulo $32h$. En toda la prueba se conservan las coordenadas originales.

Numerar las hojas de 1 a 32 en el orden del lado. Escribir $Y_i$ para su máximo en $S_0$ del lado elegido. Para $i<j$,
$$
                              Y_i\ge2Y_j-L.                           \tag{3}
$$
En el nodo de separación tomar y máximo en todo el hijo posterior, de modo que $y\ge Y_j$. Si r es el residuo de la hoja i, hay al menos $50t$ semillas x de residuo $2y-r$ módulo $32h$, en el hijo anterior. Satisfacen (2) pues $y\ge4L$, $y-2x\ge2L>M+1$ y $3y-2x$ es mayor que y en su mismo hijo. La reflexión da al menos una imagen en la hoja i y prueba (3). En particular los máximos decrecen estrictamente.

Usar las tres parejas de hojas hermanas
$$
                       (17,18),\quad(21,22),\quad(23,24).
$$
Para r en la primera mitad de V, fijar una de esas parejas, de residuos b y $b+16h$ módulo $32h$. Tomar las mismas $50t$ semillas x en $2b-r$ módulo $32h$ para los dos máximos y de la pareja. El destino $3y-2x$ pertenece a las hojas 25 a 32 porque difiere de y en $2h$ módulo $4h$. Por (3) está más allá de sus máximos. Vale (2) para ambos máximos. Quedan al menos $32t$ de las semillas que dan las dos imágenes $2y-x$ en $S_0$. Para cada una de estas semillas, las dos imágenes se reparten entre los dos residuos sobre r módulo $64h$, porque los dos y difieren en $16h$ módulo $32h$.

No hay colisiones entre imágenes de semillas distintas. Para cada y la reflexión es inyectiva. Si $i<j$, los intervalos $[2Y_i-L,2Y_i]$ y $[2Y_j-L,2Y_j]$ están separados, ya que (3) da $2Y_i-L\ge4Y_j-3L>2Y_j$. Por tanto las parejas 21,22 y 23,24 aportan en conjunto al menos $64t$ semillas distintas en cada hoja nueva, todas a lo sumo $2J$ con $J=Y_{21}$. La pareja 17,18 proporciona un índice al menos $2Y_{18}-L$ en cada hoja nueva. Por (3),
$$
 Y_{18}\ge8J-7L,\qquad 2Y_{18}-L\ge16J-15L\ge8J .
$$
Se recupera la hipótesis para el hijo anterior de V, con parámetro $2J$ y el mismo M. Cada paso descarta al menos una etiqueta de $S_0$ y conserva al menos $50t$ semillas en cada hoja. La finitud prueba la afirmación.

## Localización y cierre

Volver al nivel módulo Q. Sea U cualquier nodo con al menos 128 hojas de ese nivel y M un límite superior para los índices del lado opuesto en $S_0$ en U. En su hijo posterior para el lado elegido no puede haber un índice de $S_0$ mayor que $M+4K$. Si lo hubiera, tomar y máximo allí. Para cada hoja r del hijo anterior hay al menos $98t$ semillas de $S_0$ menores que K en la clase $2y-r$ módulo Q. Por (2) se obtiene en r un índice mayor que $2M+7K$. Repetir en el hijo anterior usando su hijo posterior, todas cuyas hojas tienen ahora máximos mayores que $2M+7K$. Cada hoja del primer nieto de U recibe un índice mayor que $4M+13K$. En ese nieto hay un nodo V de exactamente 32 hojas de nivel Q. El descenso con $L=\max(M,K)$ da una contradicción.

Ordenar ahora las hojas de **etiquetas** módulo Q por T. Sean E las primeras 256 y B las últimas 256. Tomar $p_B$ máximo índice no negativo en B y $n_E$ máximo índice del lado negativo en E, siempre en $S_0$. Usando la localización en E y en su primer hijo para los no negativos, salvo en las primeras 64 hojas de E todos los índices no negativos de $S_0$ en E son a lo sumo $n_E+4K$. Aplicarla para los negativos en B y en su primer hijo en el orden inverso. Salvo en las últimas 64 hojas de B en T, todos los índices negativos de $S_0$ en B son a lo sumo $p_B+4K$.

Escoger $a=-1-n$ en E y $b=p$ en B, ambos en $S_0$, con $n,p\ge4K$. Fijar la etiqueta que realiza $\max(p_B,n_E)$, dejando la otra variable en su mitad. Se puede escoger la hoja de la variable para que $2b-a$ evite las primeras 64 hojas de E y $2a-b$ las últimas 64 de B. Los dos coeficientes en la variable son $-1$ y 2 en algún orden y se pierden a lo sumo $64+128<256$ residuos. En la hoja elegida hay al menos $98t$ opciones de índice al menos $4K$. Elegir una fuera de las menos de $9t$ excepciones respecto de la etiqueta fija.

Las cuatro prolongaciones, dos de cada signo, tienen índices
$$
 2p+n+1\text{ en E},\quad 3p+2n+2\text{ en B},\qquad
 2n+p+1\text{ en B},\quad 3n+2p+2\text{ en E}.
$$
Todos superan $\max(p_B,n_E)+4K$. Por los máximos y las dos cotas fuera de las hojas excepcionales ninguno está en $S_0$. Tampoco en F por elección de la variable. El par expuesto cumple $a<_T b$, contradiciendo que se descartaron los vecinos. Queda probado (1). ∎

## Interpretación para órdenes posteriores

La comparación que exige un par expuesto en el modelo de las dos colas es $b<_T a$, cualquiera que haya sido el orden de a y b en el prefijo. Si a fue primero, el par libre que debe invertirse está a la derecha. Si b fue primero, está a la izquierda, donde se invierte T. Por tanto, al agrupar los pares expuestos por su primer nodo de separación, la suma de las cantidades minoritarias de las dos exigencias en cada nodo es al menos $t^2$. Basta elegir en cada nodo la prioridad mayoritaria y aplicar (1).

En cualquier prolongación que coloque todos los enteros libres y evite las progresiones ordenadas de cuatro, para cada T hay al menos $t^2$ comparaciones reales entre etiquetas futuras del mismo lado en desacuerdo con T a la derecha o su inverso a la izquierda. Son comparaciones distintas. Dada la pareja ordenada de destinos c,d en el sentido de prolongación, se recuperan las dos etiquetas iniciales por $3c-2d,2c-d$. El signo decide la orientación de los destinos entre sus dos etiquetas. Esta distancia a los órdenes binarios no implica una contradicción para un orden arbitrario.


## Controles y antecedentes

El [control finito](../../experiments/195/mass.py) calcula por dos vías el mínimo sobre árboles para todos los subconjuntos de diez etiquetas y verifica la renovación de semillas con pérdidas simuladas. Se ejecuta con `python3 -E -s -B experiments/195/mass.py`. Los ensayos no sustituyen el descenso ni prueban las hipótesis en una enumeración concreta.

Véanse las restricciones de prioridad de [Ledesma Márquez](https://erdosproblemaday.com/submission/vgyc36), en particular las fronteras anunciadas para Switch y Ledge, y la [referencia archivada](https://doi.org/10.5281/zenodo.25447486). El enunciado aquí es cuantitativo y permite huecos y etiquetas de magnitud arbitraria. No afirmamos prioridad ni que las constantes de cobertura de la versión sin pérdidas mejoren las de otros modelos. El [catálogo](https://erdosproblemaday.com/problem/195) pide evitar o forzar progresiones en una enumeración sin imponer un árbol.
