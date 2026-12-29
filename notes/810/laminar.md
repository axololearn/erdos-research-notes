# Constante asintótica cuando las filas tienen dimensión VC uno

29 de diciembre de 2026 UTC. Resultado para la [versión propia bipartita del 810](fuentes.md). Una fila representa el conjunto de sus columnas presentes. Que la dimensión de Vapnik–Chervonenkis de esas filas sea a lo sumo uno significa exactamente que para cada par de columnas falta alguno de los cuatro patrones binarios en las filas. Se permiten filas y columnas repetidas en el soporte.

## Teorema

Sea $B_1(m,n,q)$ el máximo número de entradas presentes en m filas y n columnas con esa restricción, si se exige una coloración propia con a lo sumo q colores y en cada rectángulo lleno cuatro colores distintos. Definir
$$
     1<\tau<2,\quad \log\tau=1-\frac{2}{3\tau},\qquad
     C=\frac1{\tau}-\frac1{3\tau^2}.
$$
La raíz es única por crecimiento estricto de $\log t+2/(3t)$ en $[1,2]$ y los signos en los extremos. Los logaritmos son naturales. Entonces
$$
 \begin{aligned}
     B_1(m,n,q)&\le 2\sqrt{Cmnq}+5q,\\
     B_1(m,n,q)&=(2\sqrt C+o(1))\sqrt{mnq}
       \quad\text{si}\quad
       \min\{mn/q,mq/n,nq/m\}\longrightarrow\infty .
 \end{aligned}
$$
En particular, para $m=n=q$ el coeficiente de $n^{3/2}$ es $2\sqrt C=1.3117549\ldots$. No se supone que los colores se distribuyan regularmente.

## 1. Pasar a conjuntos anidados o disjuntos

El soporte de cada columna es un subconjunto de las m filas. En todo rectángulo completo, no importa su tamaño, las entradas tienen colores distintos. Lo exige la coloración propia para las que se tocan y un rectángulo de dos por dos para las demás. Su área es por tanto a lo sumo q.

Dos soportes que se cortan sin que uno contenga al otro han de cubrir entre ambos todas las filas, pues sólo les puede faltar el patrón 00. En consecuencia los soportes de tamaño a lo sumo $m/2$ son una familia laminar, es decir, dos cualesquiera son disjuntos o uno está contenido en el otro. Lo mismo ocurre con los complementos de los soportes mayores que $m/2$, aplicando el argumento después de intercambiar 0 y 1.

Las columnas mayores que $m/2$ aportan a lo sumo $5q$ entradas, por la mejora de la [lectura independiente](../review-810-45.md#ajuste-del-término-aditivo). En efecto los complementos maximales distintos son disjuntos y de tamaño menor que $m/2$. Iniciar un grupo por maximal y fusionar dos mientras su unión tenga tamaño a lo sumo $m/2$. Quedan a lo sumo tres grupos, pues cualesquiera cuatro formarían dos pares, cada uno de masa mayor que la mitad. Asignar cada columna grande a un grupo que contenga un maximal que cubra su complemento. Si la unión del grupo tiene tamaño am entonces todas las columnas asignadas comparten al menos $(1-a)m$ filas. Aportan a lo sumo $q/(1-a)\le q(1+2a)$ entradas, pues $a\le1/2$. La suma de las a es a lo sumo uno. Esto incluye el caso de complementos vacíos.

En una familia laminar la condición de área basta para colorear. Hacer un bosque con un nodo v por soporte no vacío distinto, de tamaño $s_v$, con multiplicidad $w_v$ de columnas. El padre es el menor soporte estrictamente mayor que contiene al nodo, si lo hay. Escribir $K_v$ para la suma de multiplicidades desde la raíz hasta v, inclusive. Basta
$$
                              s_v K_v\le q.                            \tag{1}
$$
En efecto, colorear desde las raíces hacia las hojas. Sobre las $s_v$ filas ya hay $s_v(K_v-w_v)$ entradas de colores distintos en las columnas de los antepasados. Poner colores distintos de todos éstos y entre sí en las $s_v w_v$ entradas nuevas. Dos columnas con soportes no comparables no se cortan. Por ello no hay conflictos adicionales. La necesidad de (1) se deduce del rectángulo correspondiente. Una familia laminar siempre cumple la condición VC exigida.

## 2. Una desigualdad para el bosque

Para todo número real $\lambda>0$ se tiene
$$
                  \sum_v w_v(s_v-\lambda)\le Cqm/\lambda .             \tag{2}
$$
Al buscar una cota superior se pueden quitar las columnas de tamaño menor que $\lambda$. Reorganizando la suma en el bosque restante se obtiene
$$
 \sum_v K_v\left(s_v-\lambda-\sum_{u\text{ hijo de }v}(s_u-\lambda)\right).
$$
Cada coeficiente de $K_v$ es no negativo, pues los hijos son disjuntos y una hoja tiene tamaño al menos $\lambda$. Sustituir $K_v$ por $q/s_v$. Dividiendo por q y poniendo $t_v=s_v/\lambda$ queda una suma de contribuciones
$$
             1-1/t_v-\sum_{u\text{ hijo de }v}(t_u-1)/t_v.             \tag{3}
$$
La suma de (3) sobre todo subárbol de raíz de tamaño normalizado t es a lo sumo
$$
       f(t)=
       \begin{cases}
          \log t,&1\le t\le\tau,\\
          Ct-1/(3t),&t\ge\tau .
       \end{cases}
$$
Las dos expresiones tienen el mismo valor y derivada en $\tau$. Para $t\ge1$ se tiene $f(t)\le Ct-1/(3t)$ y $f'(t)\ge1/t$. Ambas afirmaciones se siguen de que $1/t-1/(3t^2)$ decrece para $t\ge1$ y vale C en $\tau$.

Proceder por inducción. En una hoja $1-1/t\le\log t\le f(t)$. Con un solo hijo de tamaño normalizado u se necesita $f(t)-f(u)\ge(t-u)/t$, lo que se sigue de la derivada. Con $k\ge2$ hijos de tamaños normalizados $u_i$ escribir $s=\sum u_i$. Se tiene $k\le s\le t$, en particular $t>\tau$. Tras aplicar la inducción y $\sum 1/u_i\ge k^2/s$, el coste es a lo sumo
$$
             1+(k-1)/t+(C-1/t)s-k^2/(3s).
$$
Crece con s, pues la derivada es al menos $C-1/t+k^2/(3t^2)\ge C-3/(4k^2)>0$. Poner $s=t$ y usar $k-1-k^2/3\le-1/3$ para concluir. Sumando en las raíces se prueba (2), ya que los soportes de las raíces son disjuntos y $f(t)\le Ct$.

El número de entradas de la familia laminar está así acotado por $n\lambda+Cqm/\lambda$. Tomar $\lambda=\sqrt{Cqm/n}$ y añadir las columnas grandes del primer apartado da la cota superior.

## 3. Construcción

Tomar la misma $\lambda$ en el régimen asintótico del teorema. Entonces $\lambda$, $q/\lambda$ y $m/\lambda$ tienden a infinito. Poner $L=\lceil\lambda\rceil$, $S=\lfloor\tau\lambda\rfloor$. Escoger $b=2^k$ tendiendo a infinito tan lentamente que $b=o(\min(m/\lambda,q/\lambda))$. Repartir tantas filas como se pueda en bloques disjuntos de tamaño bS y omitir las sobrantes. Dividir cada bloque en dos mitades iguales y repetir hasta tener b conjuntos de tamaño S. Desde cada uno continuar en una cadena, retirando una fila cada vez hasta tamaño L. Usar todos esos nodos, incluidas las raíces.

Hacer $K_v=\lfloor q/s_v\rfloor$, de forma que $w_v$ sea la diferencia entre este entero y el correspondiente al padre, o el mismo entero en una raíz. Se admiten multiplicidades cero. Por (1) se puede colorear. Llamar B al número total de nodos de tamaño S. Se tiene $BS=(1+o(1))m$.

Para contar las columnas sumar los $K_v$ de las hojas y restar los $K_v$ de los nodos con dos hijos. Los nodos de un solo hijo no contribuyen a esta cuenta. El resultado es
$$
     B\frac qL-\sum_{j=1}^k\frac{B}{2^j}\frac q{2^j S}+O(B)
       =(C+o(1))\frac{mq}{\lambda^2}=(1+o(1))n .
$$
Para las entradas, sumar $K_v(s_v-\sum_{u\text{ hijo}}s_u)$. Sólo las cadenas aportan, cada una con una contribución de $L\lfloor q/L\rfloor$ en la hoja y de $\lfloor q/s\rfloor$ en cada tamaño restante hasta S. El total es
$$
     Bq\left(1+\sum_{s=L+1}^S\frac1s\right)+O(BS)
      =(1+\log\tau+o(1))\frac{mq}{\tau\lambda}
      =(2\sqrt C+o(1))\sqrt{mnq}.
$$
Se ha usado $1+\log\tau=2C\tau$. Si sobran columnas se quitan las de menor tamaño, perdiendo a lo sumo una fracción $o(1)$ de las entradas. Si faltan se añaden columnas vacías. La familia sigue siendo laminar. Esto concluye la cota inferior.

## 4. Comprobaciones finitas

El [verificador](../../experiments/810/laminar.py) reconstruye bloques, colores y paletas en órdenes pequeños y compara el recuento directo con las fórmulas por nodos. Incluye un cálculo por multiplicidades para órdenes mayores. Desde la raíz ejecutar

~~~sh
python3 -B experiments/810/laminar.py
~~~

Las aproximaciones decimales no se usan en las desigualdades.
