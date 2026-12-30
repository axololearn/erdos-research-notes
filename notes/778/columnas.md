# La primera salida de una columna y la escala de las desviaciones

30 de diciembre de 2026 UTC, [juego de grados de Erdős 778 (iii)](frontera2.md). Se obtiene una condición de tiempo en el juego real. Bob puede decidir su respuesta con todo el historial, sin declarar ninguna pareja de aristas. La hipótesis que se ataca es que conteste en una misma columna. El límite de [emparejamientos fijos](estrellas.md) y la restricción de [órdenes de parejas](orden.md) tratan hipótesis diferentes.

## 1. Ataque en el tablero completo

Partir $K_{d+m}$ en d filas D y m columnas C. Suponer d par suficientemente grande. Llamar columna en c a las d aristas entre c y D. Hay una constante absoluta L tal que, si
$$
 m\ge\sqrt{d\ln d}+L\sqrt{d/\ln d}\,\ln\ln d,                          \tag{1}
$$
Alice puede conseguir una de estas dos conclusiones.

* En las primeras $dm/2$ rondas, Bob contesta alguna vez fuera de la columna en que Alice acaba de jugar.
* Alice gana estrictamente.

El orden de las columnas y una fila i pueden fijarse públicamente antes de empezar. Se juega una columna tras otra. Si Bob siempre responde en la misma columna, al final del corte se tiene igual número de aristas de cada color en cada columna y empieza Alice en el resto. Ella toma siempre i al empezar la columna. En las demás jugadas toma la fila disponible que menos veces haya obtenido en las columnas anteriores. La condición (1) viene de poder combinar un pequeño número de filas excepcionales con la [cota de discrepancia de grado](regulares.md), no de suponer que en el juego ordinario esa cota sea óptima.

Si sólo se impone a Bob que nunca haya mayoría roja en ninguna columna al final, el mismo ataque permite a Alice ganar o romper esa condición. En efecto, ante la primera salida, la columna en curso contiene r rojas y $r-1$ azules. Quedan $d-2r+1$ aristas en ella, juega Alice y le basta insistir para ganar mayoría.

## 2. Filas que reciben pocas rojas

Sean $t_a$ los recuentos rojos acumulados en las filas distintas de i y $t_{(r)}$ el r-ésimo menor, con multiplicidad. Se parte de cero. Para $2\le r\le d-1$ y $\lambda>0$ usar
$$
      U_r=\sum_{|S|=r}\exp\left(-\lambda\sum_{a\in S}t_a\right)
$$
sobre las $d-1$ filas. El peso incidente de una fila a es la suma sobre los S que la contienen. Estos pesos están ordenados de forma decreciente respecto de $t_a$, pues al comparar dos filas se cancelan los S que contienen a ambas y se emparejan los demás intercambiándolas.

El peso incidente total es $rU_r$. Bob toma primero una fila, a coste a lo sumo $U_r$, pues Alice tomó i. Alice abre cada pareja sucesiva de elecciones tomando el peso máximo libre con los valores al principio de la columna. Por tanto las nuevas filas rojas distintas de i recogen peso incidente al menos $(r-1)U_r/2$. Cada S recogido h veces aporta ahora un factor $e^{-\lambda h}$ y
$$
       1-e^{-\lambda h}\ge (h/r)(1-e^{-\lambda r}) \quad(0\le h\le r).
$$
Luego en cada paso $U_r$ se multiplica a lo sumo por $1-(1-e^{-\lambda r})(r-1)/(2r)$. El sumando de las r filas con menor recuento al final es al menos $e^{-\lambda r t_{(r)}}$. De $1-z\le e^{-z}$ y $1-e^{-z}\ge z-z^2/2$ para $z\ge0$ se deduce
$$
       t_{(r)}\ge \frac{r-1}{2r}(1-\lambda r/2)m-\frac{\ln d}{\lambda}.
$$

Con $k=\lceil\ln d\rceil$ y $\lambda=1/k^2$ basta usar simultáneamente $r=2$ y $r=k$. Bajo (1), para d suficientemente grande,
$$
      t_{(2)}\ge m/5,\qquad
      2t_{(k)}\ge (1-2/k)m-2k^2\ln d.                          \tag{2}
$$

## 3. Distribución de las respuestas interiores

Sea j una fila de recuento mínimo. Alice toma la arista ij. Quedan tres regiones independientes de jugadas en D y las aristas dentro de C. Se trabaja con puntuación roja menos azul.

1. En las aristas desde i o j a las otras $d-2$ filas responde en esa región, con preferencia por una arista desde i. Se consigue al menos la mitad de las $2(d-2)$ aristas y al menos la mitad de las $d-2$ desde i. Para la segunda afirmación, en cada apertura de Bob desde i seguida por otra disponible de i la respuesta es desde i. Si Bob toma la última de i sin réplica dentro de la fila, el número par de aristas de esa fila impide que tenga más de la mitad. Así la contribución total a i en D es al menos uno y a la suma i,j al menos dos, incluyendo ij.
2. Entre las filas distintas de i,j señalar las $k-2$ siguientes de menor recuento como excepcionales. Para cada excepcional, emparejar de dos en dos arbitrariamente sus aristas a las filas ordinarias de D, dejando como máximo una sin pareja. Son conjuntos disjuntos de aristas. Mantener al menos una roja en cada pareja. Las aristas entre excepcionales no requieren garantía.
3. En el completo de filas ordinarias aplicar como segundo jugador [regulares §1, juego alterno](regulares.md) para impedir que el exceso azul en cualquier fila supere
$$
                     B_d=\sqrt{d\ln d}+O(\sqrt{d/\ln d}\,\ln\ln d).
$$
Las demás aristas, entre ellas todas las internas de C, son libres de restricciones.

Cuando Bob toma una arista se le responde en su región si es necesario y posible. Si una jugada roja no tiene respuesta que atender, se puede adelantar una roja en cualquier región. En una pareja es suficiente con tomar una de las dos. En la primera región si se adelanta una roja se mantiene la prioridad de i. En el completo ordinario se simula el papel de segundo jugador, copiando las azules y, si la respuesta simulada ya es roja, tomando otra libre. Si termina el tablero real antes que el simulado se completa la simulación con posiciones ya rojas reales, así que contar las rojas simuladas sólo da una cota inferior. Las extras no perjudican los objetivos.

## 4. Comparación terminal

La fila i alcanza por lo menos $m+1$. Las dos filas i,j reciben del corte en conjunto $2t_j\ge0$ y su contribución interior conjunta es al menos dos. Para cualquier otra fila a se ha obtenido del corte $2t_a-m$.

* En una excepcional el coste interno en puntuación azul menos roja es a lo sumo $2+(k-3)+1=k$ por los enlaces con i,j, los demás excepcionales y la posible arista sin pareja. Basta el primer límite de (2).
* En una ordinaria el coste a lo sumo es $B_d+k$. El segundo límite de (2) supera esta cantidad si L es suficientemente grande. Para comprobar la uniformidad en m se evalúa $(1-2/k)m$ en el extremo inferior de (1), usando $k^2\ln d=o(\sqrt{d/\ln d})$.
* En una columna el corte ha quedado empatado y el coste interno es como máximo $m-1$.

En todos los casos la suma de la puntuación con la de i es estrictamente positiva. Así la suma de la máxima y la mínima es positiva y Alice gana. No se concluye que Bob esté obligado a seguir las columnas. El coste $dm$ en aristas es de orden $n^{3/2}\sqrt{\ln n}$ si $n=d+m$ y m se redondea en el umbral.

## 5. Después de un prefijo equilibrado, un emparejamiento es necesario

Admitir cualquier prefijo legal en las aristas internas de D que deje puntuación cero en **cada** fila. Es el turno de Alice. Considerar el grafo H de las aristas ya tomadas, de ambos colores. Si H no tiene emparejamiento perfecto, sigue valiendo §1 con una constante absoluta L, sin fijar de antemano la fila i. Más aún, para cada partición en rojas A y azules B que Bob deje al terminar la primera columna siguiendo la restricción, el subgrafo de H entre A y B necesita un emparejamiento perfecto. De lo contrario Alice impone la disyunción de §1.

Fijar una primera columna y jugarla entera en cualquier orden. Suponer que no se ha obtenido la salida de columna y que falla el emparejamiento mencionado. Por Hall hay $P\subseteq A$ y $Q=N_H(P)\cap B$ con $p=|P|>q=|Q|$. Todas las filas de P han sido rojas en todas las columnas jugadas. La invariante para Q es que contiene a todos los vecinos en H de P que nunca han sido rojos.

Mientras Q no sea vacío, tomar en la columna siguiente las posiciones de Q antes de las de P y éstas antes del resto. Actualizar P conservando sólo sus rojas de esa columna y Q sólo sus azules. Alice consigue en $P\cup Q$ al menos $\lceil(p+q)/2\rceil$ posiciones, pues abre y las prefiere hasta que se agotan. Por ello
$$
                       p'-q'\ge\lceil(p-q)/2\rceil>0,\qquad
                       q'\le\lfloor q/2\rfloor.
$$
La invariante se conserva, y tras $O(\ln d)$ columnas queda $Q=\varnothing$. Elegir en el P final una fila i. A partir de ahí usar §2 en las columnas restantes, inicializando los recuentos auxiliares en cero sin tener en cuenta las columnas anteriores. La pérdida de $O(\ln d)$ en m en (2) se absorbe en L. Toda fila a distinta de i que sea vecina de i en H ya ha sido roja al menos una vez. La fila i ha sido siempre roja.

Sea j la de menor recuento auxiliar de §2. Escribir $t_a^*$ para la cantidad total de rojas obtenidas en una fila a en todas las m columnas. Si ij está libre, la parte inicial de §3 sigue funcionando. Los grados libres de i y j dentro de D son impares, pues el grado en H es par por la igualdad de las incidencias rojas y azules. Tras tomar ij queda un número par de aristas en cada uno de los dos lados. Basta lo mismo para las demás cuentas, ya que la cota unilateral de [regulares](regulares.md) vale para todo grafo de grado máximo a lo sumo d, también con la pequeña variación del número de vértices. Para la segunda región se emparejan sólo aristas libres.

Si ij ya se jugó, se tiene $t_j^*\ge1$. Abrir la primera región en una arista libre desde i, que existe por la paridad impar, y atender la región dando prioridad a i. Por ser par el número restante de aristas desde i, la puntuación interior de i sube al menos uno. Por ser par el número inicial total de aristas de la región, la suma de i y j no baja. El corte da a su suma $2t_j^*\ge2$, suficiente. Así §4 se mantiene. El número total de aristas iniciales en H es par porque hay igualdad global de ambos colores.

En particular la exigencia del emparejamiento se aplica aunque Bob hubiera podido cambiar de pareja en cada columna y no hubiera necesitado anunciar elección alguna. No se afirma que el emparejamiento por sí solo baste para el resto interior.

## 6. Reproducción finita

El [programa de columnas](../../experiments/778/columnas.py) conserva la lista ordenada de recuentos, sin el pivote. Bob toma cualquier valor de la lista restante, Alice un mínimo y se repite hasta agotarla, reordenando al cambiar de columna. Cambiar entre filas de igual recuento no modifica el conjunto de sucesores. Para cada paso y cada r se comprueba la contracción de §2 por fracciones exactas con $\lambda=\ln 2$.

~~~sh
python3 -I -B experiments/778/columnas.py
~~~

La [salida](../../experiments/778/columnas.txt) da d, m, número de estados y los mínimos para cada índice desde el segundo. En (d,m) igual a (4,5), (6,9) y (8,12), la segunda menor cuenta ya alcanza $d/2$. Desde el tablero vacío no hace falta en estos tres casos ni el argumento de las excepcionales ni el de discrepancia. Basta el primer punto de §3, pues incluso si a una de las demás filas le tocara todo azul en D, su suma con i sería al menos $1+2t_a-(d-1)\ge2$. Esta comprobación es adicional, sin uso en la cota asintótica.

[P778Columns](../../lean/Erdos/P778Columns.lean) verifica en Lean la aritmética de la salida, el paso del peso incidente a la contracción sumada, la caída en la selección de Hall y las comparaciones finales desde sus desigualdades de entrada. No se han formalizado los juegos, la interpretación de los pesos como suma sobre subconjuntos, la aplicación de Hall, las estimaciones asintóticas ni el código finito. Véanse las revisiones internas con IA de [§§2–4](../review-778-columnas.md) y de [§5](../review-778-hall.md).
