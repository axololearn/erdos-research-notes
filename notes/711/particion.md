# Partir los vértices permite encadenar saltos enteros arbitrarios

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 711](fuentes.md). [Revisión adversarial de IA](../review-711-21.md) sin objeción invalidante. Sin revisión humana ni formalización. Se extiende la [cuenta de caminos de saltos primos](saltos.md) a coeficientes enteros arbitrarios y recorridos de cualquier longitud fija, con una pérdida subpolinómica. La [cuenta de vecinos comunes](vecinos.md) da una versión más explícita para longitud dos.

## Resultado

Sean P,Q conjuntos de primos de $(n/2,n]$, $N=|P|+|Q|$, $1\le L<n/4$ y $z\ne0$ entero. Contar las soluciones de
$$
        tp-uq=z,\qquad p\in P,\ q\in Q,\ p\ne q,\qquad
        1\le |t|,|u|\le L,\qquad t,u\in\mathbb Z .
$$
**Teorema.** Para todo entero fijo $d\ge1$ el número de soluciones es a lo sumo
$$
              N^{1+1/d}\left(1+L^{2d-1}/n\right)^{1/d} n^{o(1)}.       \tag{1}
$$
El error es uniforme en P,Q,L,z. En particular se aplica a todos los encuentros entre dos posiciones fijas x,y con $y-x=z$ y pasos distintos de una familia de progresiones de longitud L e inicios libres, usando los pasos que pasan por x e y respectivamente. El resultado controla una pareja de posiciones y no prueba el enunciado general de Erdős.

## Grafo y coeficientes

Si hay soluciones, $|z|\le 2nL$. Fijar los signos de t,u y su máximo común divisor g, divisor de z. Hay $n^{o(1)}$ posibilidades en total, por la cota del número de divisores. Incorporar los signos a los primos, y dividir los coeficientes y z por g. Podemos estudiar una clase con ecuación
$$
              t p-u q=Z,\quad t,u\in[1,L]\cap\mathbb Z,\quad
              \gcd(t,u)=1,\quad Z\ne0,
$$
donde p,q llevan signo y $|p|\ne|q|$. Sobre los dos lados disjuntos formar el grafo de soluciones. Una pareja de vértices admite una sola solución por el tamaño de los coeficientes frente a los primos. En un vértice p cada valor de la etiqueta local t se usa a lo sumo una vez. En efecto el entero no nulo $t p-Z=u q$ determina $|q|$ como su único factor primo mayor que $n/2$, y luego q,u. Lo mismo vale en el otro lado. Escribir E para el número de aristas de la clase y suponer $E>0$.

Fijar $0<\varepsilon<1/10$. Podemos suponer $E>N n^{7\varepsilon}$, pues d es fijo y al final se hará $\varepsilon$ arbitrariamente pequeño. Las constantes y umbrales siguientes pueden depender de $\varepsilon,d$.

## Separar divisores frecuentes

Permitir varias copias de un mismo vértice, repartiendo entre ellas sus aristas sin duplicarlas. Asociar a cada copia v dos enteros positivos $a_v,b_v$ inicialmente iguales a uno. Para una arista recorrida de v a w, escribir sus etiquetas originales de salida y llegada como
$$
                 t=a_v b_w T,\qquad u=b_v a_w U.                        \tag{2}
$$
T,U son las etiquetas residuales de esa arista en esta orientación. En sentido contrario se permutan. La ecuación por arista es $tp_v-up_w=\sigma Z$ con $\sigma=1$ si v está en el primer lado y $-1$ en caso contrario, siendo $p_v,p_w$ los primos con signo de los vértices. Siempre se mantiene la integralidad en (2).

Mientras en alguna copia v de grado positivo exista un entero $h\ge n^\varepsilon$ que divida T en una fracción $f\ge n^{-\varepsilon^2}$ de sus aristas salientes, partir v en dos copias según esa divisibilidad. En la parte donde divide T multiplicar $a_v$ por h, dividiendo T por h. La otra parte no cambia. Si la misma situación ocurre con U se procede multiplicando $b_v$ por h y dividiendo U por h. Las copias vacías se omiten. Al copiar un vértice se conservan los factores que ya tenía. Cada operación disminuye el producto de las etiquetas residuales de al menos una arista y nunca lo aumenta en las demás, así que el proceso termina.

Si $D_v$ es el grado de la copia v, la cantidad
$$
              \sum_v \sqrt{D_v}\,(a_v b_v)^{-\varepsilon}
$$
no aumenta. En efecto la razón entre la nueva contribución y la vieja es
$$
   \sqrt{1-f}+\sqrt f\,h^{-\varepsilon}
         \le 1-f/2+\sqrt f\,n^{-\varepsilon^2}\le1
$$
para n grande, por la cota inferior de f. Al principio la suma es a lo sumo $\sqrt{2NE}$ por Cauchy. Como $a_v,b_v\le L$ por (2), al terminar
$$
                         \sum_v\sqrt{D_v}\le n^{2\varepsilon}\sqrt{2NE}.
$$
En lo que sigue $D_v$ denota ese grado final antes de las supresiones.

## Recuperar el otro extremo de una arista

Eliminar las copias de grado menor que $D=(E/N)n^{-6\varepsilon}$. Se eliminan a lo sumo $\sqrt D\sum_v\sqrt{D_v}\le\sqrt{2} E n^{-\varepsilon}$ aristas. Quedan a lo sumo $2E/D=2Nn^{6\varepsilon}$ copias.

Para una arista de v a w con etiquetas residuales T,U, si
$$
                           b_w\le b_v U,                               \tag{3}
$$
entonces v y las dos etiquetas residuales determinan w. En efecto,
$$
                 a_v T p_v b_w\equiv\sigma Z\pmod{b_v U}
$$
determina $b_w$ en el intervalo de 1 a $b_v U$. La inversión es válida porque $a_v T$ divide t, $b_v U$ divide u, las etiquetas originales son coprimas y $|p_v|>L$. Si el módulo es uno el intervalo consta de un solo entero. Una vez conocido $b_w$ se tiene t y por tanto la arista original, que quedó asignada a una sola pareja de copias.

Si (3) falla, cargar la arista en w. En w hay a lo sumo una arista así. En efecto, para todas las aristas entrantes se tiene
$$
                 a_w p_w(b_v U)\equiv-\sigma Z\pmod{b_w},
$$
con signo común porque w está en un lado fijo. El factor $a_w p_w$ es coprimo con $b_w$ por (2) y la coprimalidad de t,u. Hay a lo sumo un valor posible de $b_v U$ entre 1 y $b_w-1$, y ese valor fija la etiqueta local $a_w b_v U$ en w, por lo que fija la arista. Quitar las aristas que fallan en cualquier sentido cuesta por tanto a lo sumo $2N n^{6\varepsilon}=o(E)$.

Por último, ir retirando toda copia que conserve menos de $D_v/4$ aristas. Esta parte cuesta a lo sumo $\sum_v D_v/4=E/2$ aristas, incluso si unas retiradas obligan a otras. Queda un subgrafo no vacío. Cada copia que queda tiene al menos $D_v/4\ge D/4$ aristas y se puede aplicar (3) en los dos sentidos.

## Recorridos con cancelación controlada

Desde un comienzo fijo se construyen recorridos de d aristas. Al dar el paso j exigir
$$
 \gcd\left(T_j,\prod_{i<j}U_i\right)<n^\varepsilon,\qquad
 \gcd\left(U_j,\prod_{i<j}T_i\right)<n^\varepsilon .
$$
Los productos vacíos son uno. Cada producto anterior tiene a lo sumo $n^{o(1)}$ divisores porque su tamaño es a lo sumo $n^d$. Para cada divisor $h\ge n^\varepsilon$ se perdieron como posibles elecciones menos de $n^{-\varepsilon^2}D_v$ por cada una de las dos condiciones en la copia actual v, por el criterio de terminación de la partición. Luego hay al menos $D_v/8$ elecciones válidas. Resultan al menos $(D/8)^d$ recorridos. Como $\gcd(T_j,U_j)=1$, al finalizar
$$
             \gcd\left(\prod_j T_j,\prod_j U_j\right)\le n^{2d\varepsilon}.
                                                                         \tag{4}
$$
Esto se sigue primo a primo al añadir cada pareja de factores, pues si un primo entra por un lado no entra por el otro en el mismo paso.

## Reconstrucción por los extremos

Fijar además la copia terminal. Las etiquetas originales de cada recorrido satisfacen
$$
          p_0 A-p_d B=Z C,\quad
 A=\prod_j t_j,\quad B=\prod_j u_j,\quad
 C=\sum_{j=1}^d\sigma_j\prod_{i<j}u_i\prod_{i>j}t_i .
$$
Por tanto $A,B\le L^d$ y $|C|\le dL^{d-1}$. Hay a lo sumo $1+8d L^{2d-1}/n$ valores de la razón $A/B$, aunque los productos originales tengan factores comunes. Para verlo, elegir una pareja $(B,C)$ por cada razón. No hay dos parejas proporcionales porque $C/B$ determina $A/B$. Todas satisfacen $p_d B+Z C\equiv0\pmod{|p_0|}$, con $|p_0|\nmid Z$ por la primera arista. Como en [la prueba por área](saltos.md#número-de-recorridos-con-los-mismos-extremos), añadir el origen y triangular la envolvente usando todos los puntos, incluidos los de borde e interiores, da, si hay m razones distintas, al menos $m-1$ triángulos de área al menos $|p_0|/2$. Todos están en una caja de área $2dL^{2d-1}$. Si $m\le1$ la cota es inmediata.

Por (2), una razón $A/B$ fija la razón residual, pues
$$
          \frac{A}{B}=\frac{a_{v_0} b_{v_d}}{b_{v_0} a_{v_d}}
                          \frac{\prod_j T_j}{\prod_j U_j} .
$$
En (4) hay a lo sumo $n^{2d\varepsilon}$ posibilidades para el divisor común, luego quedan fijados ambos productos residuales salvo esa cantidad de opciones. Cada producto se descompone en d factores positivos ordenados de a lo sumo $n^{o(1)}$ maneras por la cota del número de divisores. Las etiquetas residuales ordenadas y la copia inicial recuperan entonces todo el recorrido por (3).

Al sumar sobre las copias terminales se concluye
$$
     (D/8)^d\le 2N n^{6\varepsilon}(1+8dL^{2d-1}/n)n^{2d\varepsilon+o(1)}.
$$
Usando $D=(E/N)n^{-6\varepsilon}$ resulta (1) con pérdida adicional a lo sumo $n^{14\varepsilon+o(1)}$, también en el caso inicial de E pequeño. Como $\varepsilon$ es arbitrariamente pequeño y hubo sólo $n^{o(1)}$ clases de signos y máximo común divisor, queda probado (1). ∎

## Límite de la deducción

El control de un encuentro aislado es fuerte cuando los primos son grandes respecto de los saltos. La familia del problema de Erdős podría repartir sus encuentros entre muchas parejas de posiciones. No se ha demostrado aquí que deban concentrarse en una de ellas.

## Control finito posterior a la revisión

El [ensayo](../../experiments/711/particion.py) comprueba los cambios de orientación, la congruencia que recupera una arista, el límite de una carga por copia y las identidades de los productos en recorridos de hasta tres aristas. Para provocar divisiones en grafos pequeños se usan el divisor mínimo cuatro y la fracción mínima un medio. El ensayo no verifica los umbrales asintóticos ni ejecuta la poda por grados. Con saltos positivos y máximo común divisor uno se obtuvieron las siguientes cantidades.

| n | L | z | Aristas | Operaciones de partición | Cargas | Recorridos de tres aristas |
|---|---|---|---|---|---|---|
| 151 | 35 | 13 | 60 | 72 | 31 | 214 |
| 401 | 99 | 17 | 329 | 80 | 30 | 17688 |
| 1009 | 240 | 97 | 1524 | 24 | 9 | 452599 |

    python3 -B experiments/711/particion.py
