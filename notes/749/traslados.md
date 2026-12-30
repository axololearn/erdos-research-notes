# De un ahorro logarítmico en los coeficientes a cobertura inferior casi total

30 de diciembre de 2026 UTC. [Enunciado y fuentes](frontera.md). Todo el resultado es **condicional**. Damos un criterio suficiente para el 749 que permite que la masa de cuarto momento permanezca en frecuencias intermedias si está extendida. Cada escala aprovecha unas pocas traslaciones, que se deben compartir en bandas de escalas de longitud creciente. El punto es garantizar a la vez que la densidad funcione en **todas** las escalas y que el tope siga fijo al combinar bandas distantes.

## 1. Hipótesis

Sea $A\subset\mathbb N$ con multiplicidad ordenada de sumas $r_A\le g$ para un g fijo. Para cada $X=2^j$ grande escribir
$$
 B_X=A\cap[X/4,5X/4],\quad P=8X,\quad
 F_X(k)=\sum_{a\in B_X}e(ka/P),\quad e(t)=\exp(2\pi i t).
$$
Suponer que hay $0<\theta<1/10$, $0<\delta<1/2$, $\beta>0$, y constantes positivas c,C con las propiedades siguientes para todos los X diádicos grandes.

1. Cada intervalo de $H=\lceil X^{1-3\theta}\rceil$ enteros consecutivos contenido en $[X/4,5X/4]$ contiene entre $cH/\sqrt X$ y $CH/\sqrt X$ elementos de A. Por ejemplo esto se sigue de $A(x)=\lambda\sqrt x+O(x^{1/2-\rho})$ con $\lambda>0$ y $\rho>3\theta$.
2. En $A\cap[X,2X)$ hay a lo sumo $C\sqrt X$ parejas ordenadas de elementos a distancia a lo sumo $X^\delta$, incluida la diagonal.
3. Para $\|k/P\|\ge X^{-1+\theta/2}$ se cumple
$$
                     |F_X(k)|\le C\sqrt X/(\log X)^\beta .            \tag{1}
$$

**Teorema.** Bajo estas hipótesis, para todo $\epsilon>0$ existe $Y\subset\mathbb N$ con $\underline d(Y+Y)\ge1-\epsilon$ y $\sup_t r_Y(t)<\infty$.

La segunda condición se puede reemplazar por la siguiente. Para cada $\zeta>0$ se pueden retirar a lo sumo $\zeta\sqrt X$ elementos de cada bloque $[X,2X)$ de modo que todo intervalo de longitud $X^\delta$ contenga a lo sumo $D(\zeta)$ elementos restantes de ese bloque. En efecto, bajo la segunda condición basta retirar los elementos con más de $C/\zeta$ vecinos en el mismo bloque a distancia a lo sumo $X^\delta$.

## 2. Un mismo largo de traslación para muchas escalas

Sea W diádico grande. Para **todas** las escalas diádicas $W\le X\le W^{1+\theta}$ tomar
$$
                M=\lfloor W^{1-\theta}\rfloor.
$$
Uniformemente $M/H\to\infty$ y $M\le X^{1-\theta}$. En el grupo de P elementos sea $f=1_{B_X}*1_{B_X}$ contando pares sin normalizar. No hay vuelta modular en sus sumas. Para $u$ uniforme en $[0,M)$ entero, sean
$$
            f_u(t)=f(t-u),\quad m(t)=\mathbb E_u f_u(t),\quad h_u=f_u-m.
$$
Para $X\le t<2X$,
$$
                     m(t)\ge c_0>0                                      \tag{2}
$$
uniformemente. En efecto, para $\lvert a-t/2\rvert\le X/16$ hay $\gg\sqrt X$ opciones de $a\in B_X$ por 1. Para cada una, $[t-a-M+1,t-a]\subset[X/4,5X/4]$ para X grande y contiene $\gg M/\sqrt X$ opciones de segundo sumando, usando intervalos de H enteros. Cada pareja contribuye $1/M$ a la media.

Usamos el producto interior normalizado en el grupo. Con u y v independientes de esa ley, probaremos
$$
              \mathbb E_{u,v} |\langle h_u,h_v\rangle|^2
                         \ll (\log X)^{-2\beta}.                       \tag{3}
$$

## 3. La cota espectral

Los coeficientes normalizados de f tienen módulos $|F_X(k)|^2/P$. Escribir $w_k=|F_X(k)|^4/P^2$, de modo que $\sum w_k=\|f\|_2^2\le g^2$. En cualquier arco I de largo $1/M$ se tiene
$$
                   \sum_{k/P\in I}|F_X(k)|^2\ll P.                     \tag{4}
$$
En efecto, elegir como centro un $k_0/P$ a distancia a lo sumo $1/M$ de todos los puntos de I que se cuentan, y $J=\lfloor M/8\rfloor$. Para esos k la suma $\sum_{s<J} e((k-k_0)s/P)$ tiene módulo $\gg J$ por la parte real. Multiplicar por su módulo al cuadrado, extender la suma a todos los k y aplicar ortogonalidad. La suma ponderada es a lo sumo
$$
 PJ\,\#\{a,b\in B_X:|a-b|<J\}
       \ll PJ\,\sqrt X\,J/\sqrt X .
$$
Para la última desigualdad se usó la cota superior de 1, ya que $J\gg H$ para X grande, completando los intervalos finales hasta H dentro de la ventana. La congruencia de diferencias dada por ortogonalidad es una igualdad por $P=8X$. Esto prueba (4).

En las frecuencias bajas $\|k/P\|<X^{-1+\theta/2}$ el paso de f a $h_u$ multiplica cada coeficiente por un factor de módulo $O(M X^{-1+\theta/2})=O(X^{-\theta/2})$ uniformemente en u. Su contribución al producto interior es $O_g(X^{-\theta})$.

En las restantes frecuencias, denotadas por E, (1) y (4) dan
$$
         \sup_I\sum_{k\in E,\ k/P\in I} w_k\ll (\log X)^{-2\beta}.
$$
Antes de centrar, la contribución a $\langle f_u,f_v\rangle$ de E es, salvo conjugación, $V(u,v)=\sum_{k\in E}w_k e((u-v)k/P)$. Por serie geométrica
$$
 \mathbb E|V|^2\le
   \sum_{k,l\in E} w_k w_l
      \min\!\left(1,\frac1{4M^2\|(k-l)/P\|^2}\right)
       \ll_g(\log X)^{-2\beta}
$$
con valor uno del mínimo en la diagonal. Para cada k se particiona en arcos de largo $1/M$ a cada lado y se suma la cota de masa con pesos $O((1+j)^{-2})$. El centrado aplica a V la resta de la media en cada variable por separado, dos proyecciones ortogonales contractivas en $L^2(u,v)$. Sumando la cota de frecuencias bajas resulta (3).

## 4. Elegir pocas traslaciones

Fijar $0<\alpha<1$. Tomar K muestras independientes $u_1,\ldots,u_K$ con la ley anterior. Queremos cubrir salvo a lo sumo $\alpha X$ elementos de $[X,2X)$ mediante las sumas $B_X+B_X+u_i$. Si un entero no se cubre, en él el valor absoluto del promedio de los $h_{u_i}$ es al menos $c_0$. Basta por tanto
$$
 \left\|K^{-1}\sum_i h_{u_i}\right\|_2^2\le\alpha c_0^2/8 .
$$
Al expandir, la diagonal es a lo sumo $g^2/K$ porque $0\le f_u,m\le g$. Elegir K fijo suficientemente grande para que esa cantidad sea a lo sumo $\alpha c_0^2/16$. Si todos los productos interiores fuera de la diagonal tienen módulo a lo sumo $\alpha c_0^2/16$, se consigue lo deseado. Por (3) y la unión de los pares, la probabilidad de fallo para X es $O_\alpha((\log X)^{-2\beta})$.

Tomar ahora R grupos independientes de K muestras, con $2\beta R>1$. Que todos fallen en la misma escala tiene probabilidad $O_{\alpha,R}((\log X)^{-2\beta R})$. Hay $O(\log W)$ escalas en la banda. Así para cada W suficientemente grande existe un mismo conjunto $U_W\subset[0,M)$ de a lo sumo $K R+1$ traslaciones, incluyendo también cero, que satisface
$$
 |[X,2X)\setminus(B_X+B_X+U_W)|\le\alpha X
               \qquad(W\le X\le W^{1+\theta},\ X\text{ diádico}).       \tag{5}
$$
Todos los intervalos que se cuentan aquí son de enteros. Usar grupos diferentes según X es lícito porque se incorpora su unión entera.

## 5. Pegar las bandas

Para $\zeta>0$ fijo retirar los elementos descritos al final de §1 en cada bloque diádico y llamar $A'$ al conjunto restante. Retirar también los bloques iniciales donde no hay garantías. En $B_X$ se retiran $O(\zeta\sqrt X)$ elementos para X grande, de modo que en (5) se pierden a lo sumo $O((K R+1)\zeta X)$ sumas, contando los dos órdenes. Fijar $\zeta$ suficientemente pequeño para que la pérdida adicional no exceda $\alpha X$.

Tomar un entero inicial grande $m_1$, definir $m_{i+1}=\lfloor(1+\theta)m_i\rfloor$ y $W_i=2^{m_i}$. Elegir (5) para cada $W_i$ y poner
$$
           Y=\bigcup_{i\ge1}
       \left( (A'\cap[W_i/4,\,2W_{i+1}])+U_{W_i}\right).
$$
Toda escala diádica X grande está entre $W_i$ y $W_{i+1}$ para algún i. Se incluyó el desplazamiento cero, así que (5) con el descuento garantiza cobertura salvo $2\alpha X$ enteros de $[X,2X)$. Sumar bloques diádicos completos, incluyendo el último aunque sea parcial, da densidad inferior al menos $1-4\alpha$.

Para verificar el tope de sumas tomar t grande y considerar primero $y+z=t$ con $y\ge z$. Si $y$ procede de i entonces $W_i/4\le y\le 3W_{i+1}$ y $y\ge t/2$. Análogamente si $z\ge t^{\delta/2}$, su índice también cumple
$$
       W_i\le 4t,\qquad 3W_{i+1}\ge t^{\delta/2}.
$$
Sólo $O_{\theta,\delta}(1)$ índices cumplen ambas condiciones, pues los $m_i$ crecen con razón al menos $1+\theta/2$ y aquí yacen entre dos múltiplos positivos fijos de $\log t$. Por cada par de índices y de traslaciones hay a lo sumo g representaciones, aplicando la hipótesis a la suma de dos elementos de A con el total de ambas traslaciones restado.

Si $z<t^{\delta/2}$, fijar sólo el índice y la traslación u de y. El origen $y-u$ pertenece a $[t-u-t^{\delta/2},t-u]$. Se tiene $u\le W_i^{1-\theta}\le(4t)^{1-\theta}=o(t)$, así que este intervalo queda en $[t/2,t]$ y corta un número acotado de bloques diádicos comparables con t. Por la elección de $A'$ admite $O(D(\zeta))$ orígenes. Cada uno fija y y por tanto z como **valor**, aunque z proviniera de varias bandas. Esto acota uniformemente las sumas. Duplicar por el orden y absorber los t iniciales da un tope fijo. Escoger $4\alpha\le\epsilon$ concluye la prueba.

## 6. Alcance del criterio

La [condición Tide](https://github.com/AbrahamCete/erdos-749-lean/blob/8ad2d86b326912eac1c285a03500aa89319acfb0/Erdos749/TideCrest.lean) de Ledesma Márquez usa uniformidad en intervalos macroscópicos y controla el cuarto momento en una banda por medio de Tight o de Diffuse. Aquí se pide información adicional en intervalos menores y una cota de parejas próximas. La cota espectral (1) se usa solamente para limitar la masa en **cada arco** de longitud $1/M$. La prueba admite sustituir (1) por esa cota de masa directamente. No se demostró que todas las hipótesis se puedan satisfacer a la vez. Ya la existencia de un conjunto con multiplicidad fija y crecimiento de raíz uniforme está pendiente.

## 7. Verificaciones

[Programa finito](../../experiments/749/traslados.py) · [Salida](../../experiments/749/traslados.txt). Para las cinco escalas diádicas de 128 a 2048, sobre elementos de la forma $\lfloor j^2/4\rfloor$ en las ventanas, se prueban todos los multiconjuntos de hasta cuatro traslaciones elegidas entre 0 y 16. Se comprueban el centrado por filas y columnas, la contracción del segundo momento de la matriz de Gram, la cota de lugares ausentes y la selección de un mismo grupo de traslaciones para las cinco escalas. El mejor grupo de cuatro por peor fracción omitida es $(13,14,15,16)$ con razón máxima $151/2048$. No se deduce que estas ventanas den una sucesión infinita de multiplicidad acotada.

En [P749Shift](../../lean/Erdos/P749Shift.lean) se verifican seis pasos finitos. En missing se toma como S el conjunto de índices de las K muestras, con repeticiones permitidas entre sus valores, T el grupo, U los objetivos omitidos y $h(i,x)=h_{u_i}(x)$. Se trabaja sin normalización con $B=P g^2$, $E=P\alpha c_0^2/16$ y $c=c_0$. Los dos lemas anteriores expanden y acotan el cuadrado de la suma. En unbias se comprueba una contracción por centrado, aplicable por separado a las partes real e imaginaria. En kernel se verifica el paso de una cota por arco ya sumada en una fila a la suma doble. En simultaneous se extrae una elección buena para todas las escalas cuando la suma de las cardinalidades de fallo no llega al espacio muestral. El argumento de Fourier, las entradas probabilísticas, los límites, la poda y el pegado infinito quedan en el texto. [Primera lectura](../review-749-ventanas.md) y [segunda lectura](../review-749-traslados.md).
