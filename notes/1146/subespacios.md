# Cuántas escalas pueden concentrar muchos triángulos

30 de diciembre UTC. En las [definiciones de cajas](cajas.md) llamemos excepcional para K a $b=2^j$, j entero no negativo, si en alguna colección una caja (1) contiene más de $10^5 K^{3/2}$ puntos. El tope H y el impar a pueden variar.

**Proposición.** Para cada entero $K\ge2$ el número de b excepcionales es a lo sumo
$$
                       \exp(O(K^3\log(2K))).                         \tag{1}
$$
Se acota la cantidad, no el mayor valor. Seguimos la discretización de [Javi Lopez, lema 3](https://github.com/Javilop/erdos-1146-digit-changes/tree/838096717f84f80472f8470f37ebc675e400031f). Aquí no cabe eliminar de inmediato los subespacios mediante separación vertical. Los tratamos en orden creciente de sus ejemplos hasta obtener matrices de altura controlada. La entrada externa cuantitativa es [Evertse y Ferretti, teorema 3.1](https://arxiv.org/pdf/1008.2340#page=13), en adelante EF.

## 1. Representantes por escala

Basta tratar una lista finita arbitraria de b distintos. Extraer exactamente $n=\lfloor 10^5 K^{3/2}\rfloor+1$ puntos de un testigo por b. Fijar cualquier numeración. Sea Z el vector entero primitivo proporcional a $w=(\xi_i-\xi_1)_{2\le i\le n}$. Para hacerlo entero se multiplica por $2^{-\min x_i-\min y_i}$ por las valoraciones de dos y el denominador común $2^{-\min y_i}$. Dividir por el máximo común divisor. Con h el máximo absoluto de las entradas se tiene
$$
                         2^{b/4}\le 2h,\qquad h\le 2^{(2K+2)b}.     \tag{2}
$$
La segunda cota usa cajas §1. Para la primera elegir tres puntos con $y_i<y_j<y_l$ separados al menos $b/4$. De otro modo dos tiras horizontales de altura abierta $b/2$ cubrirían todo, imposible por la separación y n. En $(\xi_j-\xi_l)/(\xi_i-\xi_l)$ la valoración de tres multiplicada por $\log_2 3$ es $y_j-y_i\ge b/4$. El cociente es razón de dos diferencias no nulas de entradas de Z adjuntando cero, de donde la cota.

## 2. Un paso dentro de un espacio fijo

Supongamos que V es generado por d vectores Z independientes de escalas a lo sumo $b_0\ge1$. Considerar los testigos posteriores con $Z\in V$ y
$$
                            b>C n^C b_0,                           \tag{3}
$$
para C absoluta suficientemente grande. Tomar d coordenadas independientes para V como en cajas §3 y llamar u a las coordenadas de Z. La altura en bits de un sistema de coeficientes será el máximo logaritmo binario de los módulos de numeradores y denominadores reducidos no nulos. Las formas $L_i$ tienen altura en bits $O(n(K+1)b_0+n\log n)$ por Cramer y (2). Toda dependencia minimal entre $(1,L_i)$ admite coeficientes enteros de altura en bits polinómica en n por $b_0$, por menores tras limpiar denominadores. Todos los grados de polinomios son absolutos. En cada reducción se reconstruyen los datos desde los vectores originales, sin componer matrices heredadas.

Por (3) se aplica cajas §3. Sean $M_v$ las tres matrices no singulares de filas $L_i-L_j$ elegidas allí. Hay $\exp(O(n\log n))$ elecciones ordenadas por V. Para cada elección,
$$
                 \prod_{v=\infty,2,3}\prod_{i=1}^d
                       |(M_v u)_i|_v\le 2^{-Kb}.                   \tag{4}
$$
Al pasar de w a Z, el producto de las normas del multiplicador en los tres lugares es a lo sumo uno por el factor en §1. Si $d=1$ no hay tales testigos, pues una recta racional tiene un único generador entero primitivo salvo signo y (2) y (3) son incompatibles con un representante de escala a lo sumo $b_0$.

## 3. Normalización en tres lugares

Sea $d\ge2$. Fijados V, las matrices y un índice j donde $|(M_\infty u)_j|=\|M_\infty u\|_\infty$, tomar una matriz racional invertible T tal que

* $T M_v^{-1}\in\mathrm{GL}_d(\mathbb Z_v)$ en 2 y 3,
* $T M_\infty^{-1}$ difiera de la diagonal con un dos en j y unos en el resto por a lo sumo $1/(100d^2)$ en cada entrada real.

Usar la misma T para todos los testigos de esta elección. Sea D denominador común de los tres objetivos $M_2,M_3,\operatorname{diag}(1,\ldots,2,\ldots,1)M_\infty$, con el dos en j. Para un entero N coprimo con seis imponer sobre cada entrada de $DN T$ la congruencia con $DN M_v$ módulo $v^m$, $v=2,3$. Escoger m mayor que las valoraciones de D más el máximo de los logaritmos en la base correspondiente de las normas de las entradas no nulas de las inversas, y mayor que cero. Así $T M_v^{-1}$ coincide con la identidad módulo v. Elegir N para que la malla $6^m/(DN)$ permita aproximar el objetivo real incluso tras multiplicar por $M_\infty^{-1}$. Basta hacerla menor que $1/(100d^3(1+\max |(M_\infty^{-1})_{ij}|))$. Por Cramer y el teorema chino del resto, m y $\log N$ se pueden tomar de tamaño $\operatorname{poly}(n)b_0$, como también $\log D$ y las alturas en bits de T y su inversa.

Poner $A_v=M_v T^{-1}$ y $\Delta_v=|\det A_v|_v^{1/d}$. Para $y=T u$ en los lugares finitos tenemos $\Delta_v=1$ y $\|A_v y\|_v=\|y\|_v$. En el real,
$$
 \|y\|_\infty\ge1.99\|M_\infty u\|_\infty,\qquad
 |\det(T M_\infty^{-1})|\le2.1.
$$
La segunda cota se obtiene multiplicando las sumas de los módulos por fila, a lo sumo $(2+1/(100d))(1+1/(100d))^{d-1}$. Así $\|A_\infty y\|_\infty\le\Delta_\infty\|y\|_\infty$, pues $d\ge2$.

Sustituir y por el representante entero primitivo Y de su dirección. La altura proyectiva $h'=\|Y\|_\infty$ satisface
$$
                   2^{b/8}\le h'\le 2^{(2K+3)b}.                  \tag{5}
$$
En efecto, aplicar una matriz racional de altura en bits $\operatorname{poly}(n)b_0$ a un vector entero y tomar el representante primitivo aumenta el logaritmo binario de la altura a lo sumo en $\operatorname{poly}(n)b_0$. Basta limpiar los denominadores de la matriz. Usar esto para T y la selección de coordenadas, y en sentido inverso para $T^{-1}$ y la reconstrucción por las $L_i$. Aplicar (2) y (3).

Todos los números
$$
             t_{iv}=\frac{|(A_vY)_i|_v}{\Delta_v\|Y\|_v}
$$
son positivos y a lo sumo uno. El producto de los $3d$ números es a lo sumo
$$
               (h')^{-d}\,2^{-Kb+\operatorname{poly}(n)b_0}
                     \le (h')^{-d-1/8}.                           \tag{6}
$$
En efecto, $\|Y\|_2=\|Y\|_3=1$ y las normas de los determinantes inversos cuestan a lo sumo $2^{\operatorname{poly}(n)b_0}$. Al hacer primitivo $T u$, limpiar un denominador común de T cuesta a lo sumo otro factor de ese tamaño incluso elevado a d, y dividir por el máximo común divisor sólo puede reducir el producto en (4). Usar (5), con $K/(2K+3)>1/8$ y (3). Ninguna forma se anula al evaluar porque los racionales son distintos.

## 4. Descenso y recuento

Para $\rho=1/16$, redondear $\log_{h'} t_{iv}$ hacia arriba a múltiplos de $\rho/(3d)$ e incrementar si hace falta en el mismo retículo hasta hacer la suma $-d-\rho$, sin pasar de cero en ninguna coordenada. Esto es posible por (6) y da $\exp(O(d\log(2d)))$ patrones. Aplicar EF con campo racional, lugares $\infty,2,3$, parámetro $\rho$, grado uno y a lo sumo $3d$ formas racionales. La altura inhomogénea de cada forma es a lo sumo $2^{\operatorname{poly}(n)b_0}$ por denominadores comunes. La hipótesis (3.9) de EF se cumple por (3) y (5), incluso exigiendo que $h'$ supere esa altura y $d^{d/\rho}$. Sus desigualdades (3.7) son las de arriba con exponentes redondeados. Por (3.10), tomando las preimágenes por T, todos los Z de §2 quedan en a lo sumo $\exp(O(n\log n))$ subespacios racionales propios de V. Se incluyeron las elecciones de raíces, filas e índice real. No se requiere una cota para las alturas de estos subespacios.

Comenzar con la lista entera en $\mathbb Q^{n-1}$. En cualquier lista confinada a un espacio de dimensión m, recorrer las escalas de menor a mayor y separar rachas según el rango del espacio generado por los Z vistos desde el inicio de **esa lista**. Hay a lo sumo m rachas. Al empezar una racha, sean $b_0$ su primera escala y V el espacio generado hasta ahí. Fijar sus generadores y mantenerlos durante la racha. Las escalas que no satisfacen (3) son $O(\log(2n))$ por ser diádicas. Los restantes vectores de esa racha están en V y se reparten en las listas de dimensión menor dadas arriba, asignando cada uno una sola vez. La profundidad es menor que n y la ramificación es $\exp(O(n\log n))$. El número de escalas es a lo sumo $\exp(O(n^2\log(2n)))$, que es (1). Esto vale para toda lista finita, con las mismas constantes.
