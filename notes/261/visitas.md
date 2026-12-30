# Un acoplamiento a partir de cualquier altura

30 de diciembre UTC. [Antecedentes](frontera.md). Usamos la transferencia y la estimación de distribución de [aisladas §§1–2](aisladas.md).

## 1. Enunciado

Tomar un objetivo x uniforme en (0,2). Recorrer una representación de x. En cada instante n se sigue el dígito forzado si sólo hay uno. Si se puede escoger, se permite una regla aleatoria que elige el dígito uno con probabilidad prefijada por n y la historia de **instantes de elección y dígitos escogidos en ellos**, sin depender del resto ni de los dígitos forzados. Vale por ejemplo la rama voraz. Denotar por $B_n$ el indicador de que hay elección al poner el dígito n.

**Proposición.** Hay un acoplamiento con variables independientes $Z_n$ de Bernoulli de parámetros $1/(n+1)$, para el que, uniformemente en la regla y para $K\ge2$,
$$
                 \mathbb E\sum_{n\ge K}|B_n-Z_n|
                         \ll \frac{\log K}{K}.                       \tag{1}
$$
En particular casi seguramente hay sólo un número finito de discrepancias. La ley de toda la sucesión desde K difiere de la ley producto en variación total a lo sumo en la cota de (1).

## 2. Densidades de los historiales

Sea $H_n$ la palabra de longitud n en el alfabeto formado por un comodín y los dos dígitos. En cada paso forzado se anota el comodín. En un paso con elección se anota el dígito elegido. Definir $F_n(y)$ como el vector de densidades conjuntas del resto $y\in(0,n+2)$ y de $H_n$, una coordenada por historia. Sea $p_n=\int F_n(y)\,dy$ el vector de probabilidades de las historias. Las densidades empiezan con $F_0=1/2$. En la norma de suma, $\|p_n\|=1$.

Para escribir el paso desde $n-1$ a n, llamar J a la inclusión que agrega un comodín a cada índice de historia. Para $b=0,1$, llamar $P_b$ a la aplicación que agrega b y multiplica cada coordenada por su probabilidad de elegir b al decidir. Son lineales positivas y para cada vector v
$$
         \|Jv\|=\|P_0v\|+\|P_1v\|=\|v\|.
$$
Con $u=y/2$, $v=(n+y)/2$, la fórmula es
$$
  2F_n(y) =
  \begin{cases}JF_{n-1}(u)&y<n\\P_0F_{n-1}(u)&y>n\end{cases}
  +
  \begin{cases}JF_{n-1}(v)&y>2\\P_1F_{n-1}(v)&y<2.\end{cases}           \tag{2}
$$
En efecto, las dos ramas proceden de u y de v, respectivamente. Cuando hay elección, el punto de partida cae en la ventana $(n/2,n/2+1)$ y se aplican las probabilidades prescritas. Cada cambio de variable tiene jacobiano 1/2. Como antes se omiten los enteros y las funciones son constantes en cada celda unitaria abierta.

Poner $M_n=\sup_y\|F_n(y)\|$ y $V_n$ igual a la suma de las normas de los saltos consecutivos. Se tiene
$$
               M_n\le M_{n-1},\qquad V_n\le V_{n-1}/2+2M_{n-1}.       \tag{3}
$$
Cada sumando de (2) se parte en el corte que separa elección y dígito obligatorio. En conjunto los trozos con J recorren los dos intervalos exteriores a la ventana, una vez cada uno. Los dos trozos restantes recorren la ventana dos veces pero los saltos bajo $P_0$ y $P_1$ suman la norma original. Cada corte, aun cuando cae en un salto y aun si los dos cortes de y coinciden, cuesta a lo sumo $2M_{n-1}$ antes de dividir por dos. Esto prueba (3) y da $V_n\le2$.

## 3. Uniformidad antes de una decisión

Tomar $d=\lceil2\log_2 n\rceil$, $m=n-d\ge n/2$ para n grande. Al retroceder d pasos con los dos dígitos equiprobables, sin ponderaciones, se obtiene $Y_m$ de [aisladas §2](aisladas.md). La discrepancia de sus semirrectas con la uniforme es $O(1/n)$. Al escribir la función vectorial como suma de un vector constante y sus saltos se obtiene
$$
         \left\|\mathbb E F_m(Y_m)-\frac{p_m}{m+2}\right\|
                          \ll V_m/n.                                  \tag{4}
$$
No aparece el número de coordenadas. Al restablecer las aplicaciones de (2) en cada camino inverso se usan contracciones positivas. Por ello
$$
       \|F_n(y)\|\le \mathbb E\|F_m(Y_m)\|=\|\mathbb E F_m(Y_m)\|.
$$
La última igualdad es por positividad. Así $M_n\ll1/n$ por (4), y de (3) iterada desde m resulta también $V_n\ll1/n$.

Para y central ($n/4\le y\le3n/4$), la probabilidad en el recorrido inverso de usar al menos una aplicación distinta de J es a lo sumo $24d/n$ por la cuenta de los extremos en [aisladas §2](aisladas.md). En cada recorrido afectado la diferencia al usar siempre J cuesta a lo sumo $2M_m$. Por (4),
$$
              \left\|F_n(y)-\frac{J^d p_m}{m+2}\right\|
                              \ll \frac{\log n}{n^2}.
$$
Por otro lado $\|p_n-J^d p_m\|$ es a lo sumo dos veces la probabilidad de alguna elección desde $m+1$ hasta n, que no supera $\sum_{i=m}^{n-1} M_i$ por la longitud uno de las ventanas. Al cambiar también el denominador llegamos a
$$
               \left\|F_n(y)-\frac{p_n}{n+2}\right\|
                              \ll \frac{\log n}{n^2}.                   \tag{5}
$$

## 4. Acoplamiento

Sea $b_n(h)$ la probabilidad de $B_n=1$ condicionada a $H_{n-1}=h$, elegida arbitrariamente para historias de probabilidad nula. La ventana en el momento de decidir n es central a escala $n-1$ para n grande. Al integrar (5) sobre ella,
$$
        \mathbb E\left|b_n(H_{n-1})-\frac{1}{n+1}\right|
                           \ll \frac{\log n}{n^2}.                    \tag{6}
$$
En efecto el lado izquierdo es la norma de la diferencia entre el vector de probabilidades conjuntas de h y elección y el vector $p_{n-1}/(n+1)$.

Se puede generar el proceso de historiales por uniformes independientes $U_n$ en (0,1) para decidir si $U_n\le b_n(H_{n-1})$ y monedas frescas para la elección del dígito en dicho caso. La probabilidad de cada transición y por tanto la ley completa de los historiales es la misma. Acoplar $Z_n={\bf1}_{U_n\le1/(n+1)}$. Cada discrepancia tiene probabilidad igual al lado izquierdo de (6), porque $U_n$ es independiente de la historia anterior. Sumando resulta (1).

## 5. Algunas consecuencias

En un número fijo de intervalos disjuntos $(aK,bK]$, con $0<a<b$ fijos, los números de elecciones convergen conjuntamente a Poisson independientes de medias $\log(b/a)$. Basta sustituirlos por los de las variables independientes, para las que los logaritmos de las funciones generadoras son
$$
                \sum_{aK<n\le bK}\log(1+(z-1)/(n+1))
                             \longrightarrow (z-1)\log(b/a)
$$
para $0\le z\le1$. En toda la trayectoria hasta N el número de elecciones dividido por $\log N$ tiende casi seguramente a uno, y centrado por $\log N$ y dividido por $\sqrt{\log N}$ tiende en ley a una normal estándar. Para las variables independientes se tiene media y varianza $\log N+O(1)$. Para la primera afirmación aplicar Chebyshev y Borel–Cantelli en $N=\lfloor e^{j^2}\rfloor$ e interpolar por monotonía. Para la segunda basta la condición de Lindeberg por estar acotados los sumandos. Las discrepancias casi seguramente finitas no afectan a estos límites.

En particular, con elecciones por moneda justa, para casi todo x y casi toda rama según esas monedas, el peso condicional dado x de su cilindro de longitud N es $N^{-\log 2+o(1)}$, pues se divide entre dos exactamente en cada elección. Esto no exige que la afirmación valga para todas las ramas del mismo x, ni implica un resultado casi seguro sobre los racionales.

## 6. Dos leyes distintas sobre palabras infinitas

Comparar la ley P de §1 con la ley Q de lanzar una moneda justa e independiente para **cada** dígito, y sólo después formar la suma x. Son mutuamente singulares, cualquiera que sea la regla de §1. Este enunciado atañe a las leyes sobre palabras, no implica singularidad de sus imágenes en el eje real.

En efecto, el número de elecciones hasta N dividido por el logaritmo natural de N tiende casi seguramente a uno bajo P, pero a dos bajo Q. Para ver lo segundo, si el dígito n es uno conservar la cola posterior y si es cero complementarla. Bajo Q los bits resultantes $c_j$ son independientes y justos. Poner $u=\sum_{j\ge1} c_j2^{-j}$ y $v=\sum_{j\ge1}jc_j2^{-j}$. Hay elección exactamente cuando $nu+v\le2$, por las dos ventanas de (2), con extremos permitidos. Si $u\le 2/n$, los primeros $r_n=\lfloor\log_2 n\rfloor-2$ bits son nulos para n grande. Así $v\le (r_n+2)2^{-r_n}\ll (\log n)/n$. Por uniformidad de u la condición difiere de $u\le2/n$ con probabilidad sumable, al igual que al truncar u a los primeros $\lceil3\log_2 n\rceil$ bits. Basta contar estos últimos sucesos truncados, que aún exigen $r_n$ ceros.

Dos sucesos truncados en $n<m$ son independientes si $m>n+\lceil3\log_2 n\rceil$. Si $m<n+r_n$ son incompatibles, pues el dígito m y su sucesor coinciden bajo la primera exigencia y difieren bajo la segunda. En el resto de parejas dependientes, las $r_n$ y $r_m$ exigencias de dígitos contrarios al inicial cuestan conjuntamente $2^{-r_n-r_m}=O(n^{-2})$, incluso si m es el último dígito fijado por el primer tramo. La suma de las cotas de estos términos es finita. La varianza del recuento es pues $O(\log N)$ y la media $2\ln N+O(1)$. Basta Chebyshev y Borel–Cantelli en $N=\lfloor e^{k^2}\rfloor$ y monotonía para concluir.
