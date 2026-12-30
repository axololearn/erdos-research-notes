# Aproximación del máximo sin triángulos con un error de orden menor que la raíz

30 de diciembre de 2026 UTC. Para los [antecedentes](frontera-sdp.md) y el [contraste adicional](fuentes-tasa.md) importa distinguir entre muestreo uniforme de un grafo arbitrario y aproximación de un extremo desde un solo grafón. Sea F(n) el máximo sobre los grafos simples sin triángulos de n vértices del número mínimo de aristas que hay que quitar para hacerlos bipartitos y sea $B=\sup_n F(n)/n^2$.

**Teorema.** Para todos los órdenes, incluidos los no múltiplos de cinco, se tiene
$$
                 F(n)=Bn^2-o(n^{3/2}).                              \tag{1}
$$
No se supone alcanzado B en una plantilla finita. Si el 23 tiene respuesta afirmativa, el pentágono equilibrado da ya una aproximación mejor. Aquí se prueba (1) sin saber si $B=1/25$. Un fallo hipotético tampoco permitiría que la brecha se mantuviera en un múltiplo positivo de $n^{3/2}$ a lo largo de una sucesión.

Se usan los hechos de grafones de [inserción §2](insercion.md). Hay un grafón binario W sin triángulos de coste mínimo B sobre el intervalo unidad. Además $d_W(x)\ge4B\ge4/25$ casi en todas partes. En efecto, las cargas óptimas son a lo sumo $d_W/2$ y la primera variación da carga media $2B$. También se ve directamente retirando un conjunto S, cortando el resto con coste a lo sumo $B(1-|S|)^2$ y usando signo fraccionario cero en S, permitido por [inserción §2](insercion.md). Así $B(2|S|-|S|^2)\le\tfrac12\int_S d_W$, suficiente por poder tomar subconjuntos arbitrariamente pequeños.

## 1. Por qué interesa una capa independiente

Se admiten durante la prueba espacios mixtos con parte continua y átomos, de masa total a lo sumo uno. El coste es la integral sobre aristas sin cortar dividida entre dos, contando pares ordenados. Para una parte independiente I y un signo medible f en su complemento de medida $\nu$, la contribución mínima de I es
$$
       \int_I H_f(X(x))\,dx,\qquad
 H_f(X)=\frac{\langle X,1\rangle-|\langle X,f\rangle|}{2},
 \qquad X(x)=W(x,\cdot)\big|_{I^c} \in L^2(\nu).
$$
El producto escalar usa $\nu$. Basta tomar el signo opuesto al campo en cada fila, con convención fija en empates. La optimización es exacta también si I se sustituye por átomos independientes. Al pasar de una versión de I a otra con el mismo complemento, la pérdida de coste mínimo está acotada por el supremo en f de la diferencia de esas contribuciones, antigua menos nueva. No se necesita que los ínfimos sobre el complemento se alcancen.

## 2. Una estimación uniforme de signos aleatorios

Trabajamos en un espacio de Hilbert real. Sean $X_i,Y_i$, $1\le i\le m$, vectores de norma a lo sumo uno. Poner $b_i=\|X_i-Y_i\|$. Sea P una proyección ortogonal de rango a lo sumo R y escoger $0<\tau\le1$. Para signos independientes uniformes $\epsilon_i$ vale
$$
\begin{split}
 &\mathbb E\sup_{\|f\|\le1}
 \sum_i\epsilon_i\big(|\langle X_i,f\rangle|-|\langle Y_i,f\rangle|\big)\\
 &\qquad\le\sqrt6\left(2\tau\sqrt m+
      \sqrt{\sum_i\|(1-P)X_i\|^2}
       +\sqrt{\sum_i\|(1-P)Y_i\|^2}
       +\sqrt{2\log(2M)\sum_i b_i^2}\right),                 \tag{2}\\
 &\hspace{20mm} M\le(1+2/\tau)^R .
\end{split}
$$

Se detalla el paso de contracción para no exigir regularidad de las filas. Si unos números $h_i(f)$ y vectores finitos $v_i(f)$ satisfacen
$$
 |h_i(f)-h_i(g)|\le\sqrt2\|v_i(f)-v_i(g)\|_2 ,
$$
se puede reemplazar sucesivamente cada $\epsilon_i h_i(f)$ en la esperanza del supremo por $\sqrt6\langle\sigma_i,v_i(f)\rangle$, con todos los signos de los vectores $\sigma_i$ independientes. En efecto, fijado el resto $L(f)$, dos veces la esperanza del supremo antiguo es
$$
 \sup_{f,g}\{L(f)+L(g)+h_i(f)-h_i(g)\}.
$$
Para cualquier vector v, $Z=\langle\sigma_i,v\rangle$ satisface $\mathbb E Z^2=\|v\|^2$ y $\mathbb E Z^4\le3\|v\|^4$. Hölder da $\mathbb E|Z|\ge\|v\|/\sqrt3$. Sustituir así la diferencia por la esperanza de $\sqrt6|\langle\sigma_i,v_i(f)-v_i(g)\rangle|$. Pasar la esperanza fuera del supremo como cota superior. La posibilidad de intercambiar f y g elimina el valor absoluto y la simetría de $\sigma_i$ da el nuevo doble de la esperanza.

Tomar una red de radio $\tau$ de la bola unidad de la imagen de P con M centros c en esa bola. La cota de M se obtiene por volumen de bolas disjuntas de radio $\tau/2$ en una red maximal separada. Denotar por $c(f)$ un centro a distancia a lo sumo $\tau$ de Pf. Para la diferencia de módulos de (2) usar
$$
 v_i(f)=\big(\langle X_i,f-c(f)\rangle,
             \langle Y_i,f-c(f)\rangle, b_i e_{c(f)}\big)
$$
con $e_c$ los vectores coordenados de dimensión M. Si dos centros coinciden, las primeras dos entradas dan la cota de diferencias por Cauchy. Si son distintos, basta la última parte, porque el módulo de cada $h_i$ es a lo sumo $b_i$.

Tras la contracción, la primera entrada cuesta en esperanza a lo sumo $\tau\sqrt m+\sqrt{\sum_i\|(1-P)X_i\|^2}$ antes del factor $\sqrt6$. En efecto se toma la norma de la suma con signos proyectada a cada parte, usando $\|Pf-c(f)\|\le\tau$ y $\|(1-P)f\|\le1$. Igual para la segunda. Para las M sumas con coeficientes $b_i$, la esperanza de su máximo absoluto es a lo sumo $\sqrt{2\log(2M)\sum_i b_i^2}$ por la cota exponencial $\cosh u\le e^{u^2/2}$. Esto prueba (2).

## 3. Dos aproximaciones a escalas distintas

Partir el intervalo, salvo nulos, en capas independientes $I_j$ de masas $a_j\le(21/25)^{j-1}$. En cada paso queda un resto S y en media una vecindad contiene al menos $(4/25)|S|$ de S, por Fubini. Casi todas las vecindades son independientes por ausencia de triángulos. Elegir una que alcance al menos esa media y retirar de S su intersección. Si se termina, completar con capas vacías. En particular $C=\sum_j\sqrt{a_j}<\infty$.

Usar dos funciones $U,V$ de valores entre cero y uno constantes en los rectángulos de sendas particiones finitas del intervalo. No se pide que sean grafones sin triángulos. Sólo aproximan las filas de W. Denotar por R y L los respectivos números de clases y poner
$$
 e_j(Z)=\int_{I_j}\int_{[0,1]}|W(x,y)-Z(x,y)|^2\,dy\,dx,
 \qquad E(Z)=\sum_j\sqrt{e_j(Z)}.
$$
Es posible hacer $E(Z)$ arbitrariamente pequeño con una partición finita. Fijar primero una cola de $\sum\sqrt{a_j}$ de suma pequeña y aproximar en $L^2$ para controlar el número finito de primeros términos por Cauchy. Una partición común para ambas variables basta, por la densidad de las combinaciones finitas de indicadores de rectángulos. Tomar versiones medibles fijas, simétricas para W y de diagonal nula para W.

El orden de elección es importante. Primero U controla la cola ortogonal en (2). Con R fijo se elige $\tau$ y se acota $\log(2M)\le K:=\log 2+R\log(1+2/\tau)$. Sólo después se elige V para hacer $\sqrt K E(V)$ pequeño. Las filas de V definen los estratos de muestreo, mientras que la proyección de (2) se obtiene de U.

## 4. Una muestra de n posiciones

Retener sólo las J capas de masa al menos $1/n$. Basta aquí que $\sum_j\sqrt{a_j}<\infty$, de modo que el razonamiento sirve también sin la cota geométrica. Se tiene
$$
 \frac{J}{\sqrt n}+\sqrt n\sum_{j:a_j<1/n}a_j
     =\sum_j\min\{n^{-1/2},\sqrt n\,a_j\}\longrightarrow0
$$
por convergencia dominada, pues cada sumando está acotado por $\sqrt{a_j}$. Borrar las capas descartadas reduce el coste mínimo a lo sumo en la masa descartada, por extensión arbitraria del corte. En cada intersección S de una de las J capas retenidas con una clase de V, tomar $\lfloor n|S|\rfloor$ puntos independientes con distribución uniforme en S, de masa $1/n$ cada uno. Todas las muestras de todos los estratos son independientes. No se extraen puntos de partes nulas.

Sustituir cada capa por su muestra en orden de j creciente, manteniendo las aristas de W en todas las versiones. Casi seguramente las capas siguen siendo independientes y no hay triángulos entre los puntos muestreados, por continuidad absoluta de las leyes de cada par o terna distinta respecto de la medida producto original. Fijar las capas anteriores y usar para la capa actual el complemento de medida $\nu$ de §1. Sobre las coordenadas originales se tiene la dominación
$$
                  \mathbb E\nu\le dy,                               \tag{3}
$$
en el sentido de medidas. En cada estrato anterior la densidad esperada es $\lfloor n|S|\rfloor/(n|S|)\le1$, y las capas posteriores conservan su medida original.

En la capa j hay $m\le n a_j$ muestras. El error de redondeo de las masas de sus estratos cuesta a lo sumo $L/n$ pues $0\le H_f\le1$. Para el resto, emparejar cada muestra con otra independiente del mismo estrato. Sea $Y_i$ la fila de la muestra que se conserva y $X_i$ la de su pareja, restringidas al complemento actual. Por §1, tras condicionar en el complemento, la pérdida esperada en esa sustitución, aparte del redondeo, es a lo sumo
$$
       \frac1n\mathbb E\sup_f\sum_i
          \epsilon_i\big(H_f(X_i)-H_f(Y_i)\big).                   \tag{4}
$$
En efecto la contribución original con masas de estratos redondeadas es la esperanza sobre la segunda muestra para cada f. Pasar ésta fuera del supremo y permutar independientemente los miembros de cada pareja da (4). La medida del complemento es la misma en ambos términos. Se pueden tomar supremos medibles usando densidad numerable de los signos simples en la parte continua de cada complemento y todas las asignaciones en los átomos. Los costes son continuos en $L^1$ en las funciones de signo.

En (4) el término lineal de H tiene esperanza cero. Para los módulos ampliar f a la bola unidad de $L^2(\nu)$ y aplicar (2) con P la proyección sobre las funciones constantes por clases de U restringidas al complemento. Basta tomar una base ortonormal de los indicadores de las clases de U de medida positiva en ese complemento. La dimensión no supera R. No hace falta elegir la red mediblemente en el complemento, pues la cota final usa sólo las normas residuales y K.

Para cada X se acota la distancia a ese espacio por la distancia a la fila de U correspondiente a su punto original. Usando la independencia de la capa actual respecto al complemento aleatorio y (3),
$$
 \mathbb E\sum_i\|(1-P)X_i\|^2\le n e_j(U).
$$
Igual para Y. Por su parte, $X_i,Y_i$ tienen la misma fila aproximante en V al venir del mismo estrato. La misma integración con V da $\mathbb E\sum_i b_i^2\le4n e_j(V)$. Por Cauchy en las esperanzas de raíces, la pérdida total esperada de las sustituciones, con el redondeo, es a lo sumo
$$
             \frac{JL}n + \frac{\sqrt6}{\sqrt n}
             \left(\tau C+ E(U)+\sqrt{2K} E(V)\right).
$$
La parte entre paréntesis puede hacerse arbitrariamente pequeña antes de elegir n, en el orden del §3. Para cada elección fija $JL/n=o(n^{-1/2})$. Al final se añaden aislados hasta tener n puntos, todos de masa $1/n$. La pérdida en media, incluyendo la cola, da la misma cota para $B-F(n)/n^2$, ya que ninguna muestra válida puede superar el máximo F(n) normalizado. Esto prueba (1).

El argumento también da una aproximación de orden pequeño para el coste de cualquier grafón binario sin triángulos con una partición en independientes de masas de raíces sumables, aunque no sea un máximo. En esa formulación controla por abajo el coste esperado de la muestra. Para el otro sentido basta restringir un corte prefijado de coste próximo al mínimo a la muestra. Entre distintas capas el coste esperado no es mayor por independencia y redondeo hacia abajo, y dentro de una capa no hay contribución.
