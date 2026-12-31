# Una trayectoria de divisores con muerte en las posiciones ordinarias

31 diciembre UTC. [Definiciones y fuentes](frontera.md). Podemos realizar el parámetro $s=1/G$ de [Jordan](jordan.md) mediante un proceso de saltos crecientes en divisibilidad. Todos los cálculos se hacen para T entero finito y n arbitrario. Ninguna posición excepcional se usa para construir el proceso.

## 1. Reloj del divisor

En el espacio de enteros $1\le d\le T$ iniciar en uno. Desde d saltar a $d b$ con tasa
$$
               \Lambda(b)/b,\quad 2\le b\le T/d,
$$
donde $\Lambda(p^j)=\log p$ para potencias de primo de exponente positivo y vale cero fuera de ellas. La espera es exponencial con parámetro total
$$
      H(T/d)=\sum_{b\le T/d}\Lambda(b)/b=\log(T/d)+O(1).
$$
Se usa aquí la estimación elemental de Mertens y convergencia de la contribución de potencias superiores. Si H es cero se queda fijo. En cualquier otro caso se escoge un salto proporcional a su tasa independientemente de la espera. Escribir $D_s$ para el divisor en tiempo s. Para todo d, todo $s\ge0$, con C absoluto,
$$
 e^{-Cs}m_s(d)\le\Pr(D_s=d)\le e^{Cs}m_s(d),
 \qquad m_s(d)=T^{-s}J_s(d)/d .                           \tag{1}
$$
Así se aproxima la ley de Jordan con error relativo uniforme aún en divisores con masa diminuta. La aproximación se refiere a la medida en d antes de ponderar por la fluctuación en el número de múltiplos.

En efecto $J'_s(d)=J_s(d)\log d+\sum_{b\mid d}\Lambda(b)J_s(d/b)$ por la fórmula de Euler, telescopando las potencias. Vale también en cero por continuidad, con $J_0$ concentrado en uno. Por tanto
$$
 m'_s(d)=-\log(T/d)m_s(d)+
              \sum_{2\le b\mid d}\frac{\Lambda(b)}b m_s(d/b).
$$
La ecuación de las probabilidades de $D_s$ reemplaza el coeficiente $\log(T/d)$ por $H(T/d)$. Basta comparar con $e^{\pm Cs}m_s$ tomando $C\ge\sup_{y\ge1}|H(y)-\log y|$. La comparación es por inducción ascendente en d e integración de la ecuación escalar con el factor integrante $e^{sH(T/d)}$.

## 2. Pérdida exacta

Sea A cualquier conjunto de posiciones i con $X_i=s_T(n+i)<T$. Las etiquetas ordinarias pueden escogerse parcialmente, incluso distinguiendo apariciones de la misma etiqueta. Poner
$$
  a(d)=\frac dT\#\{i\in A:d\mid X_i\},\quad
  b(d)=\frac dT\sum_{\substack{i\in A\\d\mid X_i}}\log(T/X_i).
$$
Entonces $0\le a(d)\le2$, $b(d)\ge0$. Con $\mathcal L$ el generador de la cadena anterior se tiene exactamente
$$
       \mathcal L a(d)=
        (\log(T/d)-H(T/d))a(d)-b(d).                        \tag{2}
$$
Usamos las divisiones de la etiqueta para evitar la singularidad del borde d=T primo.

En efecto, al sumar sobre los saltos cada posición de $a(d)$ aporta en el término entrante $(d/T)\sum_{k\mid X_i/d}\Lambda(k)=(d/T)\log(X_i/d)$. Al restar la salida se obtiene (2). Por otra parte
$$
       \sum_{d\le T}m_s(d)a(d)=\frac1T\sum_{i\in A}e^{-s g_i},
        \quad g_i=\log(T/X_i).                              \tag{3}
$$
Así la medida de posiciones con esa marca decrece a la tasa de su brecha, con la ley m exacta. Para la trayectoria de §1 la desviación respecto del decaimiento se limita por el primer término de (2).

## 3. Variación total de los pronósticos a lo largo de escalas

Para cualquier lista de tiempos $0\le s_0<\cdots<s_K\le1$,
$$
       \sum_{j<K}\mathbb E |a(D_{s_{j+1}})-a(D_{s_j})|^2
                      \ll 1 .                               \tag{4}
$$
Incluso si A está dividido en m clases y se usa el vector de todas sus densidades, se tiene
$$
       \sum_{j<K}\mathbb E\Big(\sum_{h=1}^m
               |a_h(D_{s_{j+1}})-a_h(D_{s_j})|\Big)^2
                      \ll 1+\log m .                         \tag{5}
$$
En este enunciado se entiende $m\ge1$. Las constantes son absolutas y no hay condición sobre el tamaño de las brechas ni sobre el éxito de la conjetura.

Para probarlo, por (2) cada $Z_{j,h}=e^{-Cs_j}a_h(D_{s_j})$ es supermartingala no negativa, con $\sum_h Z_{j,h}\le2$. Se ve derivando la esperanza desde cualquier estado inicial a tiempo fijo. Para $v,w\ge0$ con suma de coordenadas a lo sumo dos y $F(v)=\sum_h(v_h+1/m)\log(v_h+1/m)$ se tiene
$$
 F(w)-F(v)\ge\langle\nabla F(v),w-v\rangle+
                    \|w-v\|_1^2/6.
$$
En cada punto del segmento la forma segunda domina el cuadrado de la norma uno dividido por tres, por Cauchy. Tomar $v=Z_j$, $w=Z_{j+1}$ y sumar esperanzas. La variación entre extremos de F está acotada por $O(1+\log m)$. La suma de los términos lineales es como mínimo
$$
       -(1+\log3)\sum_h\mathbb E(Z_{0,h}-Z_{K,h})\ge-2(1+\log3),
$$
pues las derivadas parciales son a lo sumo $1+\log3$ y el incremento condicional es no positivo. Se obtiene (5) para Z. Restituir los factores $e^{Cs_j}$ cuesta una constante por la suma acotada de sus incrementos positivos.

También se puede medir la variación en todos los saltos, sin elegir tiempos. Por (4) sobre mallas diádicas de $[0,1]$ y Fatou,
$$
 \int_0^1\sum_{d\le T}m_s(d)
   \sum_{2\le k\le T/d}\frac{\Lambda(k)}k
              |a(dk)-a(d)|^2\,ds\ll1.                       \tag{6}
$$

Para cada T las trayectorias tienen un número finito de saltos, con tiempos distintos casi seguramente. La esperanza de la suma sobre saltos es la integral con la ley de $D_s$ y las tasas, por la definición de las esperas exponenciales. Aplicar (1). En particular para $s$ escogido con medida $ds/s$ normalizada en $[a,b]\subset(0,1]$ y $b/a\to\infty$, el coste medio de (6) con tasas multiplicadas por s tiende a cero.

## 4. Las posiciones de cada etiqueta en el proceso inverso

El fenómeno anterior admite una formulación sin alterar la posición escogida por el salto, en vez de remuestrearla en cada progresión. Tomar un único I uniforme en las T posiciones. Si $X_I\ge T$ declarar muerte desde el inicio. En otro caso escribir $x=X_I$ y fijar un tiempo de muerte exponencial con parámetro $g_I$, independiente de lo siguiente.

Comenzando en $d=1$, para cada primo p con $v_p(x/d)=l$ hay l relojes de tasa $\log p$ para aumentar el exponente actual en cada una de las cantidades $1,\ldots,l$. Los relojes son independientes y se reinician al cambiar el estado. Entonces, para toda trayectoria viva del divisor hasta s, condicionalmente a **todo el pasado observado de dicho divisor**, la posición I es uniforme en las posiciones ordinarias con $d\mid X_i$. La masa viva del estado d es precisamente $m_s(d)a(d)$, aquí con A todas las ordinarias.

En efecto la tasa de salida incluyendo muerte es
$$
                      g_I+\log(x/d)=\log(T/d)
$$
independientemente de la posición compatible. Al observar saltos y tiempos, la densidad del camino es producto de los factores exponenciales de espera y los $\log p$ de los saltos. Es la misma para todas las posiciones ordinarias compatibles, y la compatibilidad se comprueba sólo en el último divisor por divisibilidad. Para la masa, fijada I y antes del reloj de muerte, la probabilidad de d divisor de x es $J_s(d)/x^s$. Su ecuación de entrada usa $\Lambda(k)$ y la de salida $\log(x/d)$, verificadas por derivación como en §1. Multiplicar por $e^{-sg_I}$ y promediar prueba la identidad.

En particular, **una vez observado d y mientras se sigue vivo**, el siguiente paso al divisor $dk$ tiene tasa
$$
           \frac{\Lambda(k)}k\,\frac{a(dk)}{a(d)}             \tag{7}
$$
y la muerte tiene tasa $b(d)/a(d)$. Sólo hay tasa positiva hacia d con preimágenes. En términos de frecuencias, las filas con una misma etiqueta x pesan en proporción a su multiplicidad, sin sustituirla por la longitud de ninguna progresión. En un salto de (7), no se pierde ninguna repetición de la etiqueta elegida.

## 5. Error al predecir el próximo salto

Aplicando (6) se controla la distancia entre (7) y las tasas de §1, incluso añadiendo el coste de la muerte. Para $s\in[l,h]\subset(0,1]$ con $h/l\to\infty$, escoger s con la ley $ds/(s\log(h/l))$. Observar la trayectoria de §4 hasta s. Si ha muerto, contar coste cero. Si vive en d, cobrar
$$
 s\frac{b(d)}{a(d)}
       +s\sum_{2\le k\le T/d}
             \frac{\Lambda(k)}k\left|\frac{a(dk)}{a(d)}-1\right|.
$$
La esperanza es $O(1/\sqrt{\log(h/l)})$. En efecto el primer coste medio antes de dividir por $\log(h/l)$ es a lo sumo uno por integración de la densidad de muerte. En el segundo, el denominador $a(d)$ se cancela por la ley del estado vivo. Tras Cauchy y (6) queda por acotar
$$
              \int_l^h \sum_d m_s(d) H(T/d)\, ds.
$$
Es $O(\log(h/l))$, ya que $\sum_d m_s(d)\log(T/d)\le2/s$ por integración de la cota $\sum_{d\le Te^{-v}}m_s(d)\le2e^{-sv}$, deducida del conteo de §1 de [densos](densos.md). El término constante también es admisible. Se pueden prescribir los mismos factores de tasa s al restringir a una banda de primos.

## 6. Entropía efectiva y elección del tiempo

En (5) se puede reemplazar $1+\log m$ por $1+H(U)$, con U la clase de la posición uniforme inicial y un valor suplementario para las posiciones fuera de A. Incluso se pueden usar tiempos de parada ordenados, acotados por uno, en el proceso de §1.

En efecto, usar ya $F(v)=\sum_h v_h\log v_h$, extendiendo por continuidad en cero. Una coordenada nula en un estado no se recupera en ningún descendiente, por divisibilidad. Se puede restringir la derivación de la desigualdad de convexidad a las coordenadas positivas al principio del paso y pasar al límite al final del segmento. Las derivadas al principio siguen acotadas superiormente por $1+\log 2$. Para los tiempos aleatorios, la supermartingala se conserva por parada opcional acotada o tomando primero tiempos redondeados hacia arriba en mallas diádicas y usando continuidad por la derecha. Añadir tiempo cero a la lista. La diferencia final menos inicial de F es a lo sumo $2\log2+H(U)$, pues la suma inicial de $-v_h\log v_h$ sólo omite el valor suplementario. Restituir los factores de tiempo cuesta una constante camino por camino. Esto prueba el refuerzo.

Por ejemplo la marca puede ser la pareja formada por el intervalo diádico de la brecha positiva y el intervalo diádico del cociente entre T y el diámetro más uno de las apariciones de su misma etiqueta, reservando una sola categoría para todas las brechas menores que uno. Tiene entropía $O(1+\log\log(2T))$ y puede tener mucha menos si se concentra en pocos intervalos. La desigualdad descarta grandes variaciones sucesivas de un pronóstico de baja entropía, pero no descarta una variación grande aislada.

## 7. El diámetro como marca de baja entropía

Denotar por $B_i$ el diámetro de las posiciones de la etiqueta $x=X_i$, más x, y usar como marca $U_i$ el entero $\lfloor\log_2(2T/B_i)\rfloor$ si $g_i\ge1$, y cero en otro caso. Se tiene
$$
 \mathbb E 2^{U_I/2}\ll 1+\log\log(3T),\qquad
 H(U)\ll 1+\log(1+\log\log\log(20T)).                         \tag{8}
$$
Así la marca de intervalo del diámetro tiene coste mucho menor que el estimado sólo por cardinalidad. Aquí se usa el diámetro más x para no pagar demasiado por las etiquetas sin repetición.

Para demostrarlo tomar $g=\log(T/x)\ge1$ y escribir $B_i=xD$. Las apariciones corresponden a enteros v en un intervalo de D posiciones, con $v=(n+i)/x$ sin factores primos menores que T. Su número es $\ll D/\log(2D)$ por criba superior. Brevemente, si forman un conjunto de talla m positiva, usar su transformada normalizada F. Para cada d libre de cuadrados hasta $\sqrt D$, la suma de $F(a/d)$ sobre los residuos primitivos vale $\mu(d)$ por inclusión y exclusión, pues cada v es coprimo con d. Por Cauchy la suma de cuadrados sobre esos residuos es al menos $1/\varphi(d)$. La suma sobre d es $\gg\log(2D)$ por comparación con la serie armónica agrupando los enteros por su radical. Por la criba grande como en [repetir §3](repetir.md) es $O(D/m)$, como se quería.

La etiqueta aporta a la primera media de (8) a lo sumo
$$
      \frac{C}{x}\frac{\sqrt{D e^{-g}}}{\log(2D)}
                     \ll \frac1{xg},
$$
distinguiendo $D\ge e^{g/2}$ y $D<e^{g/2}$. Sumar en x por bandas unitarias en g. La segunda cota resulta por Jensen para la media de U y la cota de entropía por la de una geométrica de igual media, que no supera $1+\log(1+\mathbb E U)$.

Hay una consecuencia alternativa. Si en una sucesión de fallos el diámetro dividido por T tiende a cero en probabilidad, necesariamente
$$
              \sup_{G\ge1}\Pr(G\le g_I\le 2G)\to0.
$$
En efecto la suma anterior restringida a esa banda es $O(1)$ y la variable $2^{U_I/2}$ tiende a infinito en probabilidad. De existir una banda con masa separada de cero, se tendrían muchas etiquetas vistas desde una posición uniforme con dos apariciones a distancia comparable a T. No se ha excluido que la distribución de la brecha se disperse entre muchas bandas.
