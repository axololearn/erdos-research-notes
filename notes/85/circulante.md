# El caso de una simetría cíclica en los pares no cubiertos

30 de diciembre de 2026 UTC. [Frontera](frontera.md). Sea G simple sin cuadrados, q-regular, $q\ge8$ potencia de dos, $n=q^2$. Sean A su matriz de adyacencia, B la de pares distintos sin vecino común y $L=(q-1)I-B=A^2-J$. Aquí sólo se exige simetría de B.

**Teorema.** Supongamos que en alguna numeración módulo n, B es circulante. Sea S el conjunto de desplazamientos de $B+I$, de tamaño q. Sea N el período mínimo de S, $r=n/N$, y T su reducción módulo N. Entre los desplazamientos $s\in T$ con $s+N/2\notin T$ poner h igual al máximo divisor de N común a todos ellos. Entonces
$$
                  h>1,\qquad
        \frac qh\le 4+(2-1/h)\sqrt{2q-2}\quad\text{si }r=1 .           \tag{1}
$$
Es decir, incluso retiradas todas las repeticiones de S, todos los desplazamientos impares vienen emparejados con sus antípodas. Además la partición módulo N es equitativa para A. Cuando q no es cuadrado perfecto, las clases de esa partición son conjuntos independientes en G.

## 1. Separación de las frecuencias

Se tiene $r\mid q$. El tamaño de T es $q/r$. Si $r=q$, B sería unión de cliques de tamaño q, caso ya excluido en [cortes §1](cortes.md). En otro caso T tiene tamaño par, es simétrico y contiene cero, de modo que incluye también la única involución $N/2$. Por minimalidad de N hay al menos un desplazamiento sin pareja en T. Tales desplazamientos no son ni múltiplos de $N/2$ ni congruentes con $\pm N/4$. Poner $M=N/h$, de modo que $M\ge8$.

Sobre la base de caracteres de $\mathbb Z/n$, $B+I$ es diagonal. Fuera de los caracteres que factorizan por $\mathbb Z/N$ el autovalor es cero, y en los de este último grupo con frecuencia k vale
$$
                         \lambda_k=r\sum_{s\in T}\zeta^{ks},
             \qquad \zeta=\exp(2\pi i/N).
$$
Afirmamos que los de k impar son no nulos, disjuntos de los de k par y, dentro de los impares, coinciden exactamente para $k'\equiv\pm k\bmod M$.

Para probarlo reducir $\lambda_k/r$ en la base de potencias de $\zeta$ con exponentes de cero a $N/2-1$. Es una base por ser N potencia de dos. Con k impar, cada desplazamiento sin pareja produce un coeficiente de valor absoluto uno y no hay más términos. Alguno de esos exponentes es múltiplo impar de h. Si k es par, las parejas dan coeficientes pares y los demás desplazamientos sólo aportan en múltiplos de $2h$.

Por tanto para k impar sólo importa el residuo salvo signo módulo M. Para ver que no hay más coincidencias, basta comparar k igual a uno con las demás por automorfismos del cuerpo ciclotómico de orden M. Si una unidad distinta de $\pm1$ fijara la suma, también la fijaría $1+M/2$. En efecto salvo signo se puede tomar la unidad congruente con uno módulo cuatro. Al elevar al cuadrado va aumentando en uno el exponente de dos en su diferencia respecto de uno, hasta alcanzar el residuo $1+M/2$. Pero ese residuo cambia el signo de los coeficientes de exponente impar en la base de potencias de $\zeta^h$, y alguno no es cero. Esto prueba la afirmación.

## 2. Recuperar una partición de A

Por $B+I=qI+J-A^2$, A conmuta con la proyección ortogonal sobre los caracteres de frecuencia impar en $\mathbb Z/N$ por ser suma de autoespacios completos. Dicha proyección es la toma de medias por clases módulo N seguida de la semidiferencia con la clase opuesta. Para x un vértice y b una clase módulo N, escribir $d(x,b)$ para el número de vecinos de x en b.

La unión de las clases b y $b+N/2$ forma un clique en B por la inclusión de cero y de $N/2$ en T. Así $d(x,b)+d(x,b+N/2)\le1$. La diferencia de los dos valores sólo depende de la clase de x por la conmutación, y su parte positiva recupera $d(x,b)$. Resulta una matriz simétrica D de orden N, de ceros y unos y sumas q, que da los grados entre clases. Por la relación de A con B,
$$
             D^2=qI+r(J-C),\qquad C_{xy}=[y-x\in T].                 \tag{2}
$$
Si q no es cuadrado, A tiene traza cero en el ortogonal a las constantes por clase, pues allí su cuadrado es $qI$ y la traza es racional. Así también D tiene traza cero y no hay aristas dentro de las clases.

## 3. Exclusión de h igual a uno

En este caso cada par de caracteres de frecuencia opuesta impar da un espacio de dimensión dos que D preserva. En la base de esos caracteres la matriz de la restricción es
$$
              \begin{pmatrix}a&b\\ \bar b&a\end{pmatrix}
$$
con a real por realidad y simetría de D. Su cuadrado es escalar por (2), luego $ab=0$. El patrón de anulación de las entradas es el mismo en todos los pares por conjugación de Galois, usando que D tiene entradas enteras.

Escribir $E(x,y)=D_{xy}-D_{x,y+N/2}$. Esta matriz es dos veces D seguida de proyección sobre las frecuencias impares. Por tanto E depende sólo de $x-y$, si se conservan las frecuencias individuales, o sólo de $x+y$, si se intercambian con sus opuestas. Al tomar la parte positiva, también D tiene esa misma forma.

Si $r=1$ entonces $D=A$. En el caso diferencia la simetría daría un grafo de Cayley de grupo abeliano, imposible porque a los q generadores se les exige unicidad de producto ordenado salvo el neutro. En el caso suma sólo se admiten sumas impares para evitar lazos, y todos los vértices de paridades distintas carecen de vecino común. Esto supera el grado $q-1$ de B.

Si $r>1$, por (2) todas las intersecciones de filas de D son pares, incluida cada fila consigo misma. Tanto en el caso suma como en el de diferencia esto dice que la autocorrelación cíclica del indicador binario de la primera fila se anula módulo dos. Para su polinomio $P(X)$ de grado menor que N se tiene
$$
                 P(X)P(X^{-1})=0\pmod{(X+1)^N}
                      \quad\text{sobre }\mathbb F_2
$$
porque $X^N-1=(X+1)^N$ en este cuerpo. El orden en uno no cambia por inversión. Por tanto $P$ es divisible por $(X+1)^{N/2}=1+X^{N/2}$. Esto exige que sus dos mitades sean iguales, imposible ya que hay q unos y ninguna posición ocupada tiene su opuesta ocupada.

## 4. Separación cuantitativa cuando no hay repeticiones

Suponer $r=1$. Basta tratar $M>8q$, pues $h\ge2$ ya da $4+(2-1/h)\sqrt{2q-2}>8$. Fijar una clase módulo h y numerar sus puntos por $x\in\mathbb Z/M$ mediante $x\mapsto i+hx$. En esas coordenadas la submatriz de E toma la forma
$$
                  a(x+y)+b(x-y)
$$
con funciones reales que cambian de signo al trasladar su argumento por $M/2$. En efecto en la expansión en caracteres de E sólo intervienen frecuencias impares k en la primera variable y en la segunda impares congruentes con $\pm k$ módulo M por §1 y la conmutación. Restringir a la clase fija convierte las frecuencias de cada sumando en iguales u opuestas en $\mathbb Z/M$. Basta tomar partes reales.

Sólo interesan x e y de la misma paridad. Para todos los pares de argumentos pares s,t se puede dar $s=x+y,t=x-y$. Así $a(s)+b(t)$ y $a(s)-b(t)$ pertenecen a $\{-1,0,1\}$. Si alguna función toma valor semientero no entero en un argumento par, ambas toman únicamente valores $\pm1/2$ en los pares. En ese caso la media por fila de unos de A hacia la misma paridad en esta clase es $M/8$. En efecto los pares $(s,t)$ son uniformes e independientes entre los argumentos pares al variar $(x,y)$ de igual paridad, pues cada par $(s,t)$ tiene dos preimágenes. Cada función toma cada signo la mitad de las veces por su antiperiodicidad. La parte positiva es por tanto uno un cuarto de las veces. Esto contradice el grado q.

Luego ambos valores son siempre enteros y al menos una de las dos funciones es idénticamente nula sobre los pares. Si sólo queda la suma, no hay aristas a la misma paridad por ausencia de lazos. Si sólo queda la diferencia, sobre cada paridad hay un grafo de Cayley cíclico sin cuadrados, con grado a lo sumo dos por conmutación. Así la media interna de vecinos de la misma paridad es a lo sumo dos.

Sea u el indicador de la clase normalizado a longitud uno y v el mismo vector multiplicado por $(-1)^x$ dentro de ella. Entonces
$$
             u^tAu+v^tAv\le4 .
$$
En el ortogonal a las constantes A tiene norma a lo sumo $d=\sqrt{2q-2}$, por la expresión de su cuadrado como laplaciana de grado $q-1$ en ese espacio. Como la proyección de u a las constantes tiene norma al cuadrado $1/h$ y v tiene suma cero, queda
$$
               q/h-d(1-1/h)-d\le4
$$
como se pretendía. Esto no descarta un circulante con h grande ni permite inferir que B tenga una simetría cíclica en general.

## 5. El valor en el carácter de orden dos

El número o de desplazamientos impares de S debe ser de la forma $8a^2$ con a entero no negativo. Por tanto si B es conexo se tiene $8\le o\le q-2$, lo que descarta ya $q=8$ con esa simetría y conectividad.

En efecto las parejas de opuestos impares de T van también por parejas antipodales según (1), sin que coincidan ambas parejas porque $N\ge8$ es potencia de dos. Luego $4\mid o$. El valor de L sobre el vector de signos alternos es $2o$. Si o es positivo este valor tiene multiplicidad impar, pues los demás caracteres no constantes se emparejan con sus conjugados. El autoespacio está definido sobre los racionales. En él A tiene cuadrado $2o$ veces la identidad. Por la dimensión impar, la traza es un múltiplo entero no nulo de $\sqrt{2o}$, que por tanto es racional y entero. La divisibilidad por cuatro de o hace que esa raíz sea múltiplo de cuatro. Si todos los desplazamientos son pares, B no conecta las dos paridades.

## 6. Mejora de la constante

En el caso $r=1$ la revisión de grafos propone usar Cauchy simultáneamente en los dos vectores de §4. Con $u_0$ la parte de u ortogonal a las constantes se tiene
$$
 \|Au_0\|^2+\|Av\|^2=u^tLu+v^tLv
                  =2q-2|T\cap 2h\mathbb Z|\le2q-4.
$$
En efecto los signos de v duplican los desplazamientos pares dentro de la clase y cancelan los impares. El conjunto incluye al menos cero y $N/2$. Como $\|u_0\|^2+\|v\|^2=2-1/h$, para $M>8q$ sale
$$
                    q/h\le4+\sqrt{(2-1/h)(2q-4)}.
$$
Esto también vale para $M\le8q$ pues entonces $q/h\le8$ y $h\ge2$.

## Control finito

Para $q=8$ el [programa de filtros](../../experiments/85/ciclos.py) parte de todas las $\binom{31}3=4495$ opciones de desplazamientos. Con Python 3 y la opción -O se excluyen 3928 por el primer filtro y 112 por el de signos, además de la posibilidad en cliques ya excluida por el tamaño mínimo de las componentes. Quedan 454 opciones, todas desconectadas, sin afirmar que las admita ningún grafo G. Los detalles del control constan en la [segunda lectura](../review-85-frecuencias.md).
