# Recorrido exacto por tramos, con una separación central todavía libre

29 de diciembre de 2026 UTC. Experimento de [Erdős 864](https://erdosproblemaday.com/problem/864). Presentamos la condición aritmética para signos libres y un algoritmo más rápido para la parte simétrica. El cálculo de mínimos se refiere exclusivamente a esta última. No conjetura un límite a partir de los tamaños pequeños.

## Reducción para todas las familias

Centrar un conjunto en la mitad de la suma excepcional. Los valores están en enteros o en semienteros de una sola retícula. Si no queda ninguna magnitud no nula sólo cabe el conjunto vacío o el singleton central, ambos admisibles. En adelante, salvo el posible cero, escribir las magnitudes distintas en orden creciente
$$
 b_i=d/2+p_i,\qquad 0=p_1<\cdots<p_k=L,\quad d\in\mathbf Z_{>0}.
$$
Se asocia a cada una un conjunto no vacío de signos $E_i\subseteq\{-1,1\}$. Si hay cero se exige d par. Los prefijos $p_i$ son enteros, las sumas de los primeros $i-1$ huecos sucesivos entre magnitudes. Las diferencias $p_j-p_i$ con $i<j$ son las sumas de los tramos contiguos no vacíos.

Para cada signo s formar tres listas, contando las posiciones incluso si coinciden sus valores.

* $D_s$ contiene $p_j-p_i$ para $i<j$ con $s\in E_j$, $-s\in E_i$.
* $S_s$ contiene $p_i+p_j$ para $i\le j$ con $s\in E_i\cap E_j$.
* $M_s$ está vacía si no hay punto central. Si lo hay, contiene cada $p_j$ con $s\in E_j$.

Entonces todas las sumas no nulas son únicas si y sólo si, para cada s, las listas $D_s,S_s$ carecen de repeticiones internas y
$$
 d\notin (D_s-S_s)\ \cup\ 2\cdot(D_s-M_s)\ \cup\ 2\cdot(M_s-S_s).      \tag{1}
$$
Aquí el punto indica multiplicar cada elemento por dos. En efecto, las magnitudes de sumas de signo s se dividen exactamente en $D_s$, $d+S_s$ y $d/2+M_s$. Las tres condiciones impiden las coincidencias entre listas de ese signo. Las parejas de magnitudes iguales y signo opuesto sólo dan el cero. Si ambos signos aparecen en el conjunto, su diámetro es $d+\max_{+1\in E_i}p_i+\max_{-1\in E_i}p_i$.

Cada nueva prohibición positiva sobre d en (1) se detecta al incorporar el mayor prefijo que interviene. Éste aparece en el término positivo y no puede repetirse en los negativos porque los demás prefijos no son negativos. La condición es entera y no exige que las longitudes sigan separadas al reducir módulo un periodo.

## Caso simétrico y actualización

Con ambos signos para todas las magnitudes poner $P=\{p_i\}$, $D$ sus diferencias positivas y $m=1$ si hay punto central, $m=0$ en otro caso. Se necesita que P sea de Sidon, y además
$$
 d\notin P-(P+P+P),\qquad
 d/2\notin P-(P+P) \quad\text{si }m=1.                         \tag{2}
$$
El diámetro es $2L+d$. Al añadir $x>\max P$, las únicas prohibiciones nuevas en (2) vienen de $x-(P+P+P)$ y, si $m=1$, de $x-(P+P)$. Los conjuntos del lado derecho usan la P anterior.

Para mantener Sidon, además de actualizar las diferencias, se puede actualizar un solo conjunto de candidatos prohibidos. Para cada prefijo de la lista, llamar $B_P$ al conjunto de valores futuros y que ya producirían una diferencia duplicada al añadirlos. Es decir, por encima del último elemento de P,
$$
 B_P=P+D.
$$
Al añadir x admisible y formar $D'=D\cup(x-P)$ se tiene, para $y>x$,
$$
 y\in B_{P\cup\{x\}}\quad\Longleftrightarrow\quad
 y\in B_P\ \text{o}\ y\in x+D'.                               \tag{3}
$$
La única posibilidad por comprobar es que $y=p+(x-p')$ con $p,p'\in P$. Pero $y>x$ exige $p>p'$ y por ello $y\in x+D$. Esto justifica bloquear de una vez posiciones futuras sin recorrer las parejas de prefijos.

## Búsqueda finita

[Programa C++17](../../experiments/864/tramos.cpp) para Clang o GCC con enteros sin signo de 128 bits. Contiene tres modalidades, con tipos 0 y 1 para d par e impar sin centro y tipo 2 para d par con centro.

* Se codifican $P,P+P,P+P+P$ por el bit $126-t$ para un valor t entre 0 y 126. Los valores mayores no se necesitan en (2). Las diferencias, las posiciones futuras bloqueadas y las separaciones d aún posibles usan el bit t. Desplazar a la derecha la representación de $P+P+P$ en $126-x$ produce exactamente las prohibiciones positivas de (2) y el posible cero, que de todos modos nunca se elige. Para la condición central sólo interesan los 64 bits inferiores de la diferencia contra $P+P$ pues el valor se multiplica por dos. El producto x consigo mismo se admite en las actualizaciones de los sumandos.
* El tope de diámetro es el menor entre el pedido y $126+k(k-1)$. El último número asegura que basta $d\le126$ ya que $L\ge\binom{k}{2}$. El tope solicitado debe ser menor que 251, luego $x\le124$ en toda extensión. Truncar las posiciones futuras por desbordamiento de un desplazamiento a la izquierda de un entero sin signo no altera bits más bajos. Los desplazamientos a la derecha en 128 o más posiciones se implementan mediante una condición que devuelve cero.
* Si faltan r marcas de P, desde el último prefijo actual z hasta el final deben caber $\binom{r+1}2$ diferencias distintas ajenas a D. También deben caber, sumados, r huecos consecutivos distintos ajenos a D. Se usa el máximo entre el elemento número $\binom{r+1}2$ de los enteros positivos libres y la suma de los r menores de ellos. Ésta es una cota inferior de la longitud restante. Sólo se examinan los bits hasta 125 porque ninguna longitud mayor cabe. Si no hay suficientes, se descarta el nodo.
* El menor d disponible sólo puede aumentar. Se prohíben las posiciones de (3) y se recorren las demás en orden creciente mientras queden suficientes para terminar y el diámetro pueda mejorar el mejor ya visto. Si éste se reduce en mitad de un recorrido, la lista antigua es una sobreestimación de las posiciones posibles. Los filtros de longitud y separación antes de descender siguen siendo válidos. En una hoja basta el menor d restante.

Para reproducir desde la raíz, sin escribir archivos en el proyecto,

~~~sh
c++ -std=c++17 -O3 experiments/864/tramos.cpp -o /tmp/tramos864
/tmp/tramos864 12 250
python3 -I -B experiments/864/check_tramos.py
~~~

El segundo comando realiza una búsqueda exhaustiva. Para limitarla a un solo k y una sola modalidad t se usa la forma «tramos864 k 250 k t t». Las columnas del [registro](../../experiments/864/tramos.txt) son k, modalidad, nodos visitados, mejoras estrictas, diámetro, d y lista de prefijos P. Si no hubo solución hasta el tope se imprime una cota inferior en lugar del diámetro y el testigo. El [contraste en Python](../../experiments/864/check_tramos.py) verifica cada testigo de ese registro por sumas directas y repite la exclusión de diámetros menores por una búsqueda distinta hasta seis parejas. También comprueba (1) para todos los soportes de prefijos en $[0,5]$ que contienen cero, todas las elecciones de signos y todas las separaciones de 1 a 12 compatibles con la presencia o ausencia del centro.

## Testigos, alcance y antecedentes

Un resultado con prefijos P produce en $[0,2L+d]$ los puntos $L-p,L+d+p$ para $p\in P$ y además $L+d/2$ en la modalidad 2. El intervalo de enteros $[1,N]$ se obtiene sumando uno a todos y usando $N=2L+d+1$. Al escoger el mejor diámetro registrado entre las paridades posibles se obtuvo esta última parte de la tabla.

| Marcas | Diámetro simétrico | N del testigo |
|---:|---:|---:|
| 16 | 85 | 86 |
| 17 | 106 | 107 |
| 18 | 116 | 117 |
| 19 | 134 | 135 |
| 20 | 152 | 153 |
| 21 | 168 | 169 |
| 22 | 191 | 192 |
| 23 | 216 | 217 |
| 24 | 231 | 232 |
| 25 | mayor que 250 | sin testigo en el recorrido |

En particular, para 24 marcas un testigo en $[0,231]$ es
$$
 \{0,2,6,25,26,34,41,70,83,88,100,110,121,131,143,148,161,190,197,205,206,225,229,231\}.
$$
Sus 300 pares no ordenados incluidas las diagonales dan 289 sumas, con doce apariciones de 231 y una de cada otro valor presente. Esto demuestra $M(232)\ge24$ para el problema **general**. La búsqueda de mínimos cubre sólo conjuntos simétricos y la fila de 25 no excluye un ejemplo asimétrico. No se afirma prioridad ni que estos valores sean récords.

La [revisión independiente de otra IA](../review-864-22.md) no detectó un fallo en la deducción ni en las podas. Consta allí además una segunda búsqueda de exclusiones para k de 7 a 10, aparte de las comprobaciones hasta k igual a 6 del verificador. En los casos mayores, validar los testigos no reproduce la exclusión global de diámetros menores. No hay certificación formal ni revisión humana.

El [informe de Erdős Problem a Day](https://www.erdosproblemaday.com/report/864) ya estudia los tamaños 16 a 18 con un recorrido que contempla también posiciones sin pareja. El testigo de 16 de nuestro registro coincide con el publicado allí. [OEIS A389182](https://oeis.org/A389182) recoge el máximo sin hipótesis de simetría en función de N. El [archivo bibliográfico](https://erdosproblems.ai/wiki/problems/additive_bases/E0864) remite para la construcción de los tercios a [Erdős y Freud, 1991, pp. 203–204](https://doi.org/10.1016/0022-314X(91)90083-N) y para la conjetura a [Erdős, 1992, §2](https://doi.org/10.46298/hrj.1992.125). La [reformulación simétrica de Plasma](https://erdosproblems.ai/wiki/research/erdos_864/symmetric_reformulations) trata la condición de Sidon y ausencia de sumas triples entre las magnitudes.

## Prueba de control en la familia de los tercios

Para cualquier Sidon P como el de (2), tomar $d=L+1$ asegura la primera condición de (2) y da diámetro $3L+1$ sin centro. Esto recupera la construcción de los tercios en el primer entero que impide toda colisión por tamaño. Cada mejora para ese mismo P exige un hueco **interior** en $P-(P+P+P)$. Puede ocurrir en los ejemplos pequeños de la tabla. No se ha demostrado que falten tales huecos para todas las familias grandes.

Una formulación precisa de la parte simétrica es que, para cada $\varepsilon>0$ y todo k suficientemente grande, todo Sidon entero $P\subseteq[0,L]$ de k elementos con extremos 0,L debe satisfacer
$$
 [1,(3-\varepsilon)k^2-2L]\cap\mathbf Z
      \ \subseteq\ P-(P+P+P).                                 \tag{4}
$$
En efecto, una omisión d allí daría por (2) un conjunto de $2k$ marcas en diámetro a lo sumo $(3-\varepsilon)k^2$. A la inversa un exceso fijo del coeficiente simétrico, retirando el posible punto central, daría una omisión así para algún $\varepsilon$ fijo. El problema asimétrico adicional es controlar qué prohibiciones de (1) se pierden al conservar sólo un signo en parte de las posiciones.
