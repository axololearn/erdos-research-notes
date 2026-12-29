# Optimalidad en esperanza contando las posiciones enteras de los primos

29 de diciembre de 2026 UTC. Continuación de [unidades](unidades.md). Se conserva la función $B(x)$ de [árbol de dígitos](arbol-digitos.md). La cuestión es si al contar sólo los enteros efectivamente visitados por pasos primos se puede mejorar el criterio global de ocupación de residuos. Para la siguiente ley aleatoria no se puede mejorar ni el factor $\sqrt{\log n}$, aunque se permita seleccionar cualquier subfamilia fija de primos y cualquier módulo.

## Resultado

En cada nodo del árbol de unidades, incluido cada nodo interior, tomar una traslación y un coeficiente lineal uniformes independientes. Es decir, para cada $p^a\parallel Q$ y cada entrada $u=\sum_{i<a}p^i u_i$ en cifras de base p usar
$$
 f_p(u)=\sum_{i<a}p^i(u_i^2+L_{v_i}u_i+C_{v_i})\pmod {p^a},
 \qquad v_i=(u_0,\ldots,u_{i-1}).
$$
Las variables de primos distintos también son independientes. Tomar para $f(u)$ el representante entre cero y $Q-1$ por restos chinos. Esta ley añade coeficientes lineales en las ramas interiores a la de [unidades](unidades.md). Conserva exactamente sus probabilidades $e_a(p)$, por la misma recurrencia, ya que las ecuaciones en cifras sucesivas son mónicas cuadráticas con término independiente uniforme. Por ello conserva la cota inferior de aquella nota.

Para $n$ grande, sean $Q\le n/8$ un entero impar positivo, K un entero positivo y S **cualquier conjunto no vacío fijado de antemano** de primos en $[v,v+D)\subset(n/2,n+1]$, con $D\le n/(4K)$ y todos los primos a lo sumo n. Poner
$$
  \mathcal U=\bigcup_{q\in S}\{f(q)+tq:0\le t<K,\ t\in\mathbb Z\}.
$$
Hay una constante absoluta C tal que
$$
  \mathbb E|\mathcal U|<|S|
      \quad\Longrightarrow\quad
  K\le C\,2^{B(x)/2}/\sqrt{\log n}.                                      \tag{1}
$$
Así, maximizar K usando la esperanza de la **unión entera real** da el mismo orden que en unidades. La recíproca en orden se entiende existencialmente, tomando allí una banda con suficientes primos y el módulo construido allí. El resultado no controla realizaciones excepcionales del árbol ni una selección de S posterior a conocerlo. Tampoco afirma una cota superior para el problema 711.

Las capas de índices t son disjuntas porque $Q+KD<v$. Para $v$ entero los puntos indicados son exactamente los de las filas en la ventana de $Kv$ enteros desde cero. La disjunción, y no la integridad de v, es lo que se necesita en la prueba.

## 1. Primera criba de módulos por sus divisores

Escribir $M=|S|$. Para q y $q'$ distintos, fijado t, la probabilidad de igualdad módulo Q en la capa es
$$
                    \frac{\gcd(q-q',Q)}Q .                              \tag{2}
$$
En cada potencia $p^a$ las primeras $h=\min(a,\nu_p(q-q'))$ cifras coinciden. Si $h<a$, la diferencia en la cifra siguiente impone una condición lineal de coeficiente invertible sobre $L_{v_h}$. A partir de ahí los prefijos son distintos y las traslaciones independientes imponen una probabilidad adicional $1/p$ por cifra. Los acarreos previos ya están fijados. Multiplicar entre primos da (2).

La coincidencia entera exige además $|q-q'|<Q/t$ para $t\ge1$. Por la identidad $m=\sum_{d\mid m}\varphi(d)$, la suma de las probabilidades para un q fijo y los demás pasos es a lo sumo
$$
       \frac2Q\sum_{d\mid Q}\varphi(d)\frac Q{td}
                    \le 2\tau(Q)/t.
$$
Aquí $\tau$ cuenta divisores. Hasta ahora basta que los pasos sean enteros distintos. Por Cauchy aplicado a las multiplicidades en cada capa, incluyendo la diagonal y promediando, su tamaño esperado es al menos $M/(1+2\tau(Q)/t)$. En detalle, la suma de cuadrados tiene esperanza a lo sumo $M(1+2\tau(Q)/t)$ y la suma de las multiplicidades vale M. Para $K\ge4$, al sumar sólo $\lceil K/2\rceil\le t<K$ se obtiene
$$
       \mathbb E|\mathcal U|\gg M K^2/(K+\tau(Q)).
$$
Por tanto la premisa de (1) fuerza $K\ll1+\sqrt{\tau(Q)}$. Queda probado (1) si $\tau(Q)\le 2^{B(x)}/\log n$.

## 2. Estructura de los módulos restantes

Recordar $x\sim\log n$, $r\sim x/\log x$, $B(x)=r+o(r)$. Suponer en adelante $\tau(Q)>2^{B(x)}/\log n$, luego $\log_2 \tau(Q)\ge r-o(r)$. Demostraremos que hay $(1+o(1))r$ primos $p>x^{0.7}$ con $p\parallel Q$ y que $\log_2\tau(Q)\le r+o(r)$.

Los primos $p\le x^{0.7}$ aportan a $\log_2\tau(Q)$ a lo sumo $O(x^{0.7}\log\log n)=o(r)$, incluso acotando cada exponente por $\log_2 n$. Para los demás, asignar a cada copia el precio $\log p/\log x$, con suma de precios a lo sumo $\log n/\log x=r+o(r)$. Las primeras copias tienen beneficio uno. El total de los excedentes positivos sobre el precio de las primeras copias es a lo sumo
$$
         \sum_{3\le p\le x}\left(1-\frac{\log p}{\log x}\right)
              = r-\frac{\log(p_1\cdots p_r)}{\log x}=o(r),
$$
por la definición de r y el teorema de los números primos. Cada copia posterior tiene beneficio a lo sumo $\log_2(3/2)<0.7$ y por tanto deja un déficit absoluto positivo. Se siguen las dos afirmaciones, ya que puede haber sólo $o(r)$ copias posteriores de esos primos.

Por la sección 1, bajo la premisa de (1), podemos pues suponer
$$
                 4\le K\le 2^{0.6r}.                                   \tag{3}
$$
En particular $K=n^{o(1)}$. El tamaño de Q es al menos $n^{0.7-o(1)}$, por los primos que aparecen una sola vez.

## 3. Dos hojas en un mismo conjunto de soluciones

Fijar $1\le t<K$ y un entero y. Sea F el conjunto aleatorio de entradas invertibles módulo Q que dan $f(u)+tu\equiv y\bmod Q$. Como en unidades,
$$
     \Pr(F\ne\varnothing)=\delta_*(Q)=\prod_{p^a\parallel Q} e_a(p).
$$
Condicionar en adelante a $F\ne\varnothing$. Elegir dos hojas U y V de F independientes uniformes **dado F**, con reposición. La ley conjunta de sus componentes es producto entre los primos porque F es el producto de los conjuntos de soluciones locales y se ha condicionado exactamente a que todos sean no vacíos.

U es uniforme en las $\varphi(Q)$ unidades. En efecto, en cada prefijo compatible, cada posible cifra siguiente acierta con probabilidad $1/p$ y dos distintas aciertan juntas con probabilidad $1/p^2$. No pueden acertar tres. Por tanto el conjunto de hijos admitidos es invariante bajo cualquier permutación de las cifras disponibles, con la cifra cero omitida sólo en la raíz. Condicionados los hijos y los acarreos, el mismo argumento se itera independientemente en sus ramas con leyes que no dependen de esos acarreos. Esta simetría es transitiva sobre las hojas admisibles y se mantiene al condicionar en no vaciedad.

Para cada $p>x^{0.7}$ con $p\parallel Q$, dado U, la componente $V_p$ se obtiene del siguiente modo. Con probabilidad $a_p$ se copia $U_p$ y en otro caso se toma una unidad uniforme módulo p. En efecto, por la simetría entre las $p-1$ unidades la probabilidad de coincidencia $c_p$ es independiente de $U_p$ y todas las demás salidas tienen igual probabilidad. El conjunto local de soluciones, condicionado a no vacío, tiene dos elementos con probabilidad
$$
          \frac{\binom{p-1}2/p^2}{e_1(p)}=\frac{p-2}{p+2}.
$$
Luego $c_p=1-(p-2)/(2(p+2))$ y $a_p=(c_p-1/(p-1))/(1-1/(p-1))=1/2+O(1/p)$, entre cero y uno para p grande. Las decisiones de copia son independientes entre primos.

Revelar, dado U, esas decisiones y todas las componentes de V de las demás potencias primas. Sea R el divisor de Q que incluye esas demás potencias y los primos con decisión de copia. Se ha fijado V en una clase invertible módulo R y queda uniforme en las unidades módulo $Q/R$. El evento
$$
                             Q/R<n^{1/100}
$$
tiene probabilidad a lo sumo $2^{-0.8r}$ para n grande, uniformemente en U. En efecto exige menos de $0.02r$ decisiones de muestreo uniforme entre $m=(1+o(1))r$ primos, pues cada uno cuesta más de $0.7\log x$ en el logaritmo. Cada patrón tiene probabilidad a lo sumo $2^{-m+o(r)}$. Hay a lo sumo $2^{0.16r}$ patrones para n grande por $\binom mi\le(\mathrm e m/i)^i$ y suma hasta $0.02r$.

## 4. Estimación elemental para primos en una progresión

Sea I un intervalo de longitud $Q/t$. Para $Q/R\ge n^{1/100}$ y una clase invertible módulo R, el número de primos de $(n/2,n]$ que pertenecen a I y a la clase es
$$
                   O\!\left(\frac Q{t\varphi(R)\log n}\right).           \tag{4}
$$
Incluimos la criba para precisar la uniformidad en R. Sea $N=Q/(tR)\ge n^{1/200}$ para n grande por (3), $z=N^{1/10}$ y $\mathcal D$ el conjunto de enteros libres de cuadrados hasta z coprimos con R. Para coeficientes reales $\lambda_d$ con $\lambda_1=1$, cada primo buscado aporta uno a la suma de
$(\sum_{d\in\mathcal D,\ d\mid m}\lambda_d)^2$
sobre los enteros m en el intervalo y la clase, ya que el primo supera z. Por restos chinos esta suma es
$$
 N\sum_{d,e\in\mathcal D}\frac{\lambda_d\lambda_e}{[d,e]}
                   +O\!\left((\sum_d|\lambda_d|)^2\right)
  =N\sum_{h\in\mathcal D}\varphi(h)
       \left(\sum_{h\mid d}\lambda_d/d\right)^2+O\!\left((\sum_d|\lambda_d|)^2\right).
$$
En esta fórmula $[d,e]$ denota el mínimo común múltiplo. Poner $G=\sum_{h\in\mathcal D}1/\varphi(h)$ e imponer $\sum_{h\mid d}\lambda_d/d=\mu(h)/(\varphi(h)G)$, con $\mu$ la función de Möbius. Invirtiendo,
$$
       \lambda_d=\frac dG\sum_{\substack{h\in\mathcal D\\ d\mid h}}
                           \frac{\mu(h/d)\mu(h)}{\varphi(h)} .
$$
Así $\lambda_1=1$, $|\lambda_d|\le d$ y la cota es $N/G+O(z^4)$. Al agrupar por el producto de primos distintos se obtiene
$$
      G\ge \sum_{\substack{a\le z\\(a,R)=1}}\frac1a
                 \ge \frac{\varphi(R)}R\sum_{a\le z}\frac1a.
$$
La primera desigualdad suma la serie de todos los enteros con un producto de primos distintos fijo. La segunda separa los factores primos que dividen R y suma sus series geométricas completas. Como $\log z\gg\log n$ y $z^4\ll N/\log n$, esto prueba (4).

## 5. Del segundo momento a posiciones enteras

Poner
$$
 S_y=\{q\in S:0\le y-tq<Q\},\qquad
 A_y=\{q\bmod Q:q\in S_y\}.
$$
En $S_y$ todos los pasos son invertibles y distintos módulo Q, pues se encuentran en un intervalo semiabierto de longitud $Q/t\le Q$. En particular $|A_y|=|S_y|$. Dado U y las revelaciones de la sección 3 con $Q/R\ge n^{1/100}$, por (4)
$$
 \Pr(V\in A_y\mid U,\ \text{revelaciones})
       \ll\frac{Q}{t\varphi(R)\varphi(Q/R)\log n}
        =\frac{Q}{t\varphi(Q)\log n}.
$$
Aquí R y $Q/R$ son coprimos. Al retirar las revelaciones se mantiene la cota, pues la contribución $2^{-0.8r}$ es menor que $1/(K\log n)$ por (3).

Aún bajo la ley condicionada a F no vacío, poner $Z=|F\cap A_y|/|F|$. Por uniformidad y por las dos elecciones independientes dado F,
$$
     \mathbb E Z=\frac{|S_y|}{\varphi(Q)},\qquad
     \mathbb E Z^2=\Pr(U,V\in A_y)
                  \ll \mathbb E Z\ \frac Q{t\varphi(Q)\log n}.
$$
Cauchy da $\Pr(Z>0)\gg |S_y|\,t\log n/Q$, también trivial si $S_y$ es vacío. Deshacer el condicionamiento multiplica por $\delta_*(Q)$. La intersección con $A_y$ equivale exactamente a que la capa contenga el entero y, pues $y-tq$ ya está en el intervalo del representante. Como $\sum_y|S_y|=MQ$, el tamaño esperado de la capa es al menos una constante por $\delta_*(Q)Mt\log n$. Al sumar de uno a $K-1$ resulta
$$
             \mathbb E|\mathcal U|\gg \delta_*(Q) M K^2\log n .
$$
La cota $\delta_*(Q)\gg2^{-B(x)}$ de [unidades, (3)](unidades.md) prueba (1).

La primalidad se necesitó para saber que todos los pasos eran unidades y para contar la segunda hoja en (4). Si se sustituye la familia por enteros distintos invertibles sin ninguna condición de criba, en (4) se puede contar directamente $O(Q/(tR))$ y se pierde el ahorro logarítmico. La prueba permanece válida sin exigir primalidad si se imponen directamente la invertibilidad y la cota uniforme (4) en la familia.

## 6. Pasos coprimos dos a dos

El mismo resultado (1) vale para **cualesquiera enteros coprimos dos a dos** en la banda, con la misma ley definida sobre todas las entradas, incluidas las no invertibles. Para $K\le(\log n)^2$ la conclusión es inmediata. En otro caso la disjunción de las capas no vacías y la premisa de (1) dan $M>K>(\log n)^2$. La sección 1, que sólo usa pasos distintos, sigue valiendo para todo S. Por tanto sólo queda por tratar la situación de las secciones 2 y 3. Eliminar entonces de S cada paso que tenga un factor primo común con Q. Por coprimalidad dos a dos se pierden a lo sumo $\omega(Q)\le\log_2 n$ pasos. La familia restante contiene al menos $M/2$ elementos.

En (4), para contar pasos de la familia restante en lugar de primos, excluir provisionalmente los que tengan un factor primo hasta z. Se excluyen a lo sumo z, de nuevo por coprimalidad dos a dos. Los demás aportan uno al cuadrado usado en la criba y el coste de reponer los excluidos se absorbe en $O(z^4)$. La sección 5 da por ello una cota inferior para el tamaño esperado de la unión de toda S de al menos una constante por $\delta_*(Q)(M/2) K^2\log n$. Esto demuestra (1). No se necesita que la subfamilia invertible sola viole el criterio de Hall.

## Control finito de las dos leyes

[El programa](../../experiments/711/unidades.py) verifica la fórmula de transición en una cifra para los primos impares hasta 19 y la cota racional (2) de unidades hasta el nivel once para esos primos. En dos cifras, sin lineales interiores y omitiendo la rama cero, recorre los 81 árboles de p igual a tres y los 15625 de p igual a cinco. Para cada t e y las ocupaciones son respectivamente $32/81$ y $6150/15625$. Con lineales interiores y p igual a tres se obtienen $288/729$ aciertos por cada pareja de pendiente y salida. En este último caso se comprueban también la uniformidad de la hoja elegida y la fórmula (2) de colisiones por enumeración. Este control es finito y no sustituye la criba asintótica.

    python3 -I -B experiments/711/unidades.py
