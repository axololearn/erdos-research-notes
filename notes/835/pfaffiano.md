# Un signo determinado por el orden para cada punto

29 de diciembre de 2026 UTC. [Frontera](frontera.md). Usamos las [orientaciones de dos clases](orientaciones.md) y los [emparejamientos del recubrimiento](recubrimiento.md). A diferencia del producto sobre puntos en aquel cálculo, aquí se fija un punto cualquiera y se multiplica sobre los pares de clases.

**Teorema.** Sea una partición del 835 en $p=k+1$ clases con $k\ge4$ par. Para cada punto i se tiene
$$
         \prod_{A<D}\operatorname{sgn}g_i^{AD}
                =(-1)^{[\,k-2\ \text{es potencia de dos}\,]}.       \tag{1}
$$
El signo no depende del orden de las clases ni del orden de las parejas complementarias en cada clase, pues cada clase ocurre k veces. Es también el producto de los signos de retorno de **todos los triángulos** de clases para ese i. Cada arista se usa $p-2$ veces y el signo no cambia al invertir un emparejamiento. En particular el número total de ciclos pares en esos retornos debe ser par para $k=16$ e impar para $k=18$. Esta condición por sí sola no excluye una partición.

## 1. Paridad de las inversiones locales

Escribir $m=2k-1$, $q=\binom{2k}k/(2p)$ y $K=q/m$. Usar el orden de puntos con i primero. Para tres puntos distintos a,b,c contar
$$
 F(a,b,c)=\#\{Z\subseteq V\setminus\{a,b,c\}: |Z|=k-1,\quad
                       \operatorname{col}(Z+a)>\operatorname{col}(Z+b)\}.
$$
Por [orientaciones §1](orientaciones.md), para cada par de colores distintos A,D se tiene $N_{ab,c}+N_{ba,c}=K$ y $N_{ab,c}-N_{ba,c}$ alterna en a,b,c. Por ello
$$
              F(a,b,c)+F(a,c,b)= F(a,b,c)+F(b,a,c)=M,
 \qquad M=\binom p2 K=\binom{2k-3}{k-1}.
$$
Este M es par, pues es la mitad de $\binom{2k-2}{k-1}$ y el número impar $k-1>1$ tiene al menos dos unos binarios. En particular F es simétrica módulo dos. También mantiene su paridad al reemplazar c por otro d. Entre las estrellas Z sin a,b, emparejar Z con su complemento en $V\setminus\{a,b\}$. En cada pareja los colores en a,b se invierten por complemento. El cambio de c a d altera la elección de representante para exactamente $\binom{2k-4}{k-2}$ parejas, un número par. Así F tiene la misma paridad f para **todas** las ternas.

En cada estrella Z de tamaño $k-1$ que evite i, la aplicación $j\mapsto\operatorname{col}(Z+j)$ para $j\notin Z$ es biyectiva. El producto de sus signos sobre Z es $(-1)^f$. En efecto, cada par $a<b$ distinto de i contribuye $F(a,b,i)$ inversiones y hay $\binom m2$ de tales pares, un número impar. Cada par $i<b$ contribuye M, pues el número de transiciones para cada elección de dos colores en orden dado es K al no excluir el tercer punto. Borrar de cada biyección la posición i y su imagen no altera el producto. La paridad que aporta este borrado es $q\binom p2=mM$, pues cada imagen se borra q veces.

## 2. Dos órdenes sobre las incidencias

Poner $W=V\setminus\{i\}$. Considerar las incidencias $(Z,j)$ con $Z\subset W$ de tamaño $k-1$ y $j\in W\setminus Z$. El emparejamiento
$$
           (Z,j)\longleftrightarrow (W\setminus(Z+j),j)
$$
orienta cada pareja desde el vértice de menor color al de mayor color, entendiendo por color de Z el de $Z+i$. El color del otro vértice es el de $Z+j$ por complemento. El signo de un emparejamiento orientado en una lista ordenada es el signo de la permutación que concatena las parejas en el sentido indicado. El orden de las parejas no importa. Si cada pareja apunta hacia adelante es menos uno elevado al número de cruces, pues las anidaciones aportan dos inversiones.

Ordenar inicialmente las incidencias por Z lexicográfico y luego por j creciente. Calcular el signo de dos maneras.

**Por puntos.** Reordenar por j y luego por Z lexicográfico tiene paridad R, calculada en §3. Dentro de cada j el complemento invierte el orden, así que todas las parejas son anidadas. La primera estrella de cada pareja contiene el menor elemento de $W\setminus\{j\}$. Escribir a,b para los dos primeros puntos de W. Para $j\ne a$ el número total de inversiones de orientación es $(k-1)M$, sumando sobre esos j. En efecto, para cada par de colores $A>D$ se cuenta una vez cada bloque de A con i,a, puesto que el vecino de color D determina j. Hay $(k-1)K$ tales bloques por el diseño de parejas. Para $j=a$ se cuentan las estrellas que contienen b y tienen el orden contrario de colores, en número $M-F(i,a,b)$. El signo buscado es $(-1)^{R+f}$.

**Por colores.** Reordenar filas enteras no cuesta signo porque cada una tiene longitud par k. Tomar las filas por color A y dentro de cada clase por la etiqueta x de la pareja complementaria. Dentro de la fila pasar de j al color vecino D cuesta en total $(-1)^f$ por §1. Queda el orden $(A,x,D)$. Intercambiar x y D cuesta $p\binom q2\binom k2$ en el exponente. En el nuevo orden $(A,D,x)$, cada arista de colores une dos grupos de q incidencias mediante $g_i^{AD}$. Dentro de esa arista se cuentan $\binom q2$ cruces menos las inversiones del emparejamiento. Entre aristas de colores los cruces se multiplican por $q^2$. En la lista de los pares ordenados $(A,D)$ lexicográficos, al emparejar $(A,D)$ con $(D,A)$, cada terna de colores da dos cruces entre aristas incidentes y cada cuaterna uno entre aristas sin extremo común. Luego en total resulta
$$
  (-1)^{f + p\binom q2\binom k2+\binom p2\binom q2+
          q^2(2\binom p3+\binom p4)}
       \prod_{A<D}\operatorname{sgn}g_i^{AD}.
$$
Los dos términos con $\binom q2$ suman un múltiplo de $pk^2/2$, par. Igualando ambos cálculos,
$$
           \prod_{A<D}\operatorname{sgn}g_i^{AD}
                    =(-1)^{R+q\binom p4}.                      \tag{2}
$$
El producto $q\binom p4$ es impar exactamente para $k=4$. En efecto, q impar exige k potencia de dos por la valoración del binomial central. Para esas potencias la paridad de $\binom{k+1}4$ se lee en la cifra de valor cuatro de $k+1$.

## 3. La inversión entre filas y columnas

Escribir $r=k-1$ y $m=2r+1$. Numerar los puntos de W de 1 a m. Para cada par $l<j$ de columnas contar las parejas $Z<Y$ en orden lexicográfico con $j\notin Z$ y $l\notin Y$. Este es el aporte de ese par a R. Identificar ambas listas con la lista de los conjuntos de la columna l mediante el intercambio de l y j en la columna j. Si se comparasen las listas **ya identificadas**, habría $\binom{2M}2$ inversiones, un número par. Calculamos la diferencia con las comparaciones originales.

Sólo cambia una comparación si Z contenía l y el prefijo anterior a l era común. Fijar un prefijo de d elementos. Poner $n=m-l$, $t=r-d$, $C=\binom nt$ y $b=\binom{n-1}{t-1}$, entendiendo como cero los binomiales fuera del rango. En la lista identificada de la columna l hay C opciones para la cola U de Z y b contienen j. Si U contiene j, originalmente Z contenía l y precedía a **todas** las Y con ese prefijo. Por eso se pierden al identificar exactamente tantas comparaciones como el índice de U contado desde uno en la lista de las C colas. Al sumar en j sobre los n puntos de la cola, cada U se cobra t veces. Así, directamente,
$$
             R\equiv\sum_{l=1}^{m-1}\sum_{d=0}^{r}
                \binom{l-1}d\,t\binom{\binom{m-l}t+1}2
                                                       \pmod 2.   \tag{3}
$$

## 4. Evaluación binaria de R

Sea $r=2h+1$, $h=k/2-1\ge1$. Los cálculos siguientes son de paridades. Escribir
$$
  L(u)=\binom{u+1}2\bmod2,\qquad
  B_a(x)=\sum_s L\left(\binom as\right)x^s\in\mathbb F_2[x].
$$
Se tiene $L(u+2v)=L(u)+v$ módulo dos. En (3) sólo cuentan los $t=2s+1$. Para $n=m-l$ usar
$$
 \begin{aligned}
 \binom{2a}{2s+1}&\equiv 2a\binom{a-1}s\pmod4,\\
 \binom{2a+1}{2s+1}&\equiv \binom as+2a\binom{a-1}s\pmod4 .
 \end{aligned}
$$
Se obtienen expandiendo $(1+x)^{2a}=(1+x^2+2x)^a$. Para $a=0$ se omite el término con factor a. El peso $\binom{l-1}{r-t}$ se reduce respectivamente a $\binom{r-a}{h-s}$ y $\binom{r-a-1}{h-s}$ por la expansión en característica dos.

El término $a\binom{a-1}s$ dentro del cálculo de L aporta, para n par, $\sum_{a=1}^r a\binom{2h}h=0$ módulo dos. Para n impar aporta $\sum_{a=1}^{2h}a\binom{2h-1}h=h\binom{2h-1}h$ módulo dos, impar exactamente si $h=1$, ya que $\binom{2h-1}h$ es la mitad del binomial central. Queda
$$
 R\equiv [h=1]+[x^h]\sum_{a=0}^{2h}(1+x)^{2h-a}B_a(x)\pmod2.
$$
Poner $J_a(x)=\sum_s\binom as\binom{a}{s-1}x^s$ en característica dos. La regla $L(u+v)=L(u)+L(v)+uv$ y Pascal dan
$$
                  B_{a+1}=(1+x)B_a+J_a,\qquad B_0=1.
$$
Al iterar en la suma anterior, el término inicial aporta $\binom{2h}h$ módulo dos, nulo. Cada $J_a$ queda con multiplicidad $2h-a$, así que sólo quedan índices impares. Por Pascal módulo dos
$$
                  J_{2b+1}(x)=x(1+x^2)^b+J_b(x^2).
$$
Luego el coeficiente pendiente es
$$
 [x^h]\sum_{b=0}^{h-1}(1+x^2)^{h-1-b}\big(x(1+x^2)^b+J_b(x^2)\big).
$$
Si h es impar esto da $h\binom{h-1}{(h-1)/2}$, nulo salvo para $h=1$, donde cancela el primer término de R. Si h es par, la parte con $J_b$ es $B_h(x^2)+(1+x^2)^h$ por la misma recurrencia. El coeficiente es entonces $L(\binom h{h/2})$, impar si y sólo si h es potencia de dos. En suma R es impar exactamente si $h\ge2$ es potencia de dos. El exponente extra de (2) recupera $h=1$. Como $2h=k-2$, se obtiene (1).

## Comprobaciones

El [programa](../../experiments/835/pfaffian.py) compara el recuento directo de las inversiones de filas y columnas con (3) hasta k igual a doce, y el signo de la lista anidada con el orden inicial hasta ocho. Evaluó también la fórmula del exponente para cada k par entre cuatro y 256, y el cálculo de la lista por colores en 627 recubrimientos simulados de grafos completos. Son emparejamientos aleatorios entre fibras del mismo tamaño. No se supone que los grafos simulados provengan de diseños.

La [lectura independiente](../review-835-pfaffiano.md) comprobó los cuatro apartados. La [verificación en Lean](lean.md) se limita al cálculo de la paridad en 16 y 18 a partir de los dos exponentes de las listas.
