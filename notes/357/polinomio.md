# Pocas marcas sobre una gráfica polinómica modular

30 de diciembre de 2026 UTC. [Pregunta y referencias](frontera.md). Si se quieren construir listas de densidad positiva en el 357 mediante gráficas modulares, hay una dificultad incluso sin imponer la condición de Sidon.

## 1. Resultado

Sean $X_0<\cdots<X_m$ enteros con incrementos enteros estrictamente crecientes
$$
               1\le a_i=X_i-X_{i-1}\le N .
$$
Fijar $d\ge2$ y constantes $C,c>0$. Sean B y M enteros al menos $cN$ y Q un polinomio de coeficientes enteros de grado a lo sumo d. Considerar las marcas que admiten una representación
$$
           X_i=Bk+y,\qquad k,y\in\mathbb Z,\quad |y|\le CN,
                   \qquad y\equiv Q(k)\pmod M.                         \tag{1}
$$
Se permiten todos los representantes en esa banda. El módulo no tiene que ser primo. B, M, los coeficientes y el desplazamiento inicial pueden cambiar con N.

**Teorema.** La cantidad de marcas así representables es
$$
       O_{c,C,d}\left(N^{1-\frac1{3(d^2+3)}}\,
                      (\log (2N))^{\frac2{3(d^2+3)}}\right).            \tag{2}
$$
En particular una unión de una cantidad fija de estas gráficas no sirve para una construcción de densidad positiva, aunque cada una represente sólo una subsecuencia y se permita intercalarlas como se quiera. Se puede aumentar la cantidad de gráficas hasta cualquier potencia estrictamente menor que $1/(3(d^2+3))$ y seguir obteniendo $o(N)$.

Para aplicar el resultado elegir una representación de cada marca admisible. Cada k participa $O_{c,C}(1)$ veces, porque el paso de los representantes es M. Retener una por k y luego la clase más poblada de k módulo un entero fijo mayor que $2C/c$. Así se mantiene una fracción fija y k crece estrictamente con $X_i$. Si hay menos de dos marcas retenidas es inmediato.

## 2. Bloques entre marcas retenidas

Escribir $i_s$ para los índices retenidos, $k_s$ para sus abscisas y $y_s$ para sus restos. Por cada bloque entre marcas sucesivas definir
$$
 t_s=i_{s+1}-i_s,\qquad h_s=k_{s+1}-k_s,\qquad
 g_s=\frac{X_{i_{s+1}}-X_{i_s}}{t_s}.
$$
Entonces $t_s,h_s\ge1$, $h_s\ll t_s$, pues $B h_s\le Nt_s+2CN$, y $\sum t_s\le N$ por la estricta monotonía de los incrementos. Las medias $g_s$ crecen al menos una unidad en cada paso, porque cada incremento del bloque siguiente supera a todos los del anterior. Están en $[1,N]$.

Fijar un entero $2\le H\le N$. Hay a lo sumo $N/H$ bloques con $t_s>H$. En los tramos restantes considerar ventanas de d bloques consecutivos. Dentro de cada ventana numerar localmente las marcas de 0 a d, y escribir
$$
 c_j=(-1)^{d-j}\!\!\!\prod_{\substack{0\le u<v\le d\\u,v\ne j}}\!\!(k_v-k_u),
 \quad V=\prod_{0\le u<v\le d}(k_v-k_u),\quad
 e=d(d-1)/2 .
$$
El determinante de Vandermonde da $\sum c_j k_j^l=0$ para $0\le l<d$, y V para $l=d$. Si $a$ es el coeficiente de grado d de Q, sea
$$
 b=\sum_{j=0}^d c_j i_j,\qquad
 R=\sum_{j=0}^d c_j X_{i_j}\equiv aV\pmod M.                          \tag{3}
$$
La congruencia usa $d\ge2$. Tanto los $c_j$ como V dependen sólo de la d-tupla de saltos h. Poniendo $u_l=\sum_{j>l}c_j$ se tiene
$$
 b=\sum_{l=0}^{d-1}u_l t_l,\qquad R=\sum_{l=0}^{d-1}u_l t_l g_l .
$$
Los coeficientes $u_l$ son $O(H^e)$, así que para una constante $K_0\ge1$ fija se tiene
$$
         \sum |u_l| t_l\le K_0 H^{e+1}=:A,\qquad |b|\le A,\quad |R|\le NA .
$$

## 3. Ventanas con determinante de índices no nulo

Si $b\ne0$, el extremo inicial de la ventana tiene que satisfacer
$$
             |g_0-R/b|\le \frac A{|b|}(g_{d-1}-g_0).                   \tag{4}
$$
Esto resulta al restar $bg_0$ de R. Para h, b y R fijos hay $O((A/|b|)\log(2N))$ ventanas. En efecto clasificar por $D\le g_{d-1}-g_0<2D$ con D potencia de dos. Todas las $g_0$ están a distancia menor que $2DA/|b|$ del mismo centro. Separando las ventanas por la posición inicial módulo d se tienen para cada clase intervalos de medias disjuntos de longitud al menos D. Hay a lo sumo $1+4A/|b|$ en cada clase y escala.

Hay $O(H^d)$ elecciones de h y dadas éstas $O(A)$ elecciones de R por (3), $M\ge cN$ y el límite de tamaño de R. Al sumar $1/|b|$ se pierde $O(\log(2H))$. Por tanto la cantidad total de ventanas con $b\ne0$ es
$$
            \ll H^d A^2\log^2(2N)\ll H^{d^2+2}\log^2(2N).              \tag{5}
$$

## 4. Los tramos sobre una gráfica de índices

Retirar los bloques con $t_s>H$ y todos los que participan en alguna de las ventanas de (5). El número de retirados y el número de tramos maximales de los restantes son ambos
$$
                 O(N/H+H^{d^2+2}\log^2(2N)+1)=:O(J).
$$
En cada tramo de al menos d bloques los índices $i_s$ de sus extremos son valores de un mismo polinomio F en $k_s$ de grado menor que d. En efecto (3) con $b=0$ da tal interpolación en cada ventana por las abscisas distintas, y ventanas vecinas comparten d puntos. Los tramos más cortos aportan $O(J)$ bloques en total.

Fijar un entero $1\le K\le H$. Los bloques con $t_s>K$ son en total a lo sumo $N/K$. Sólo contamos en adelante los de $t_s\le K$, llamados cortos.

* Si F no es afín, cada pareja de enteros positivos $(h,t)$ aparece en a lo sumo $d-2$ bloques del tramo, al contar las raíces de $F(x+h)-F(x)=t$. Por tanto hay $O(K^2)$ cortos por tramo, pues $h\ll t$.
* Si F es afín, $h_s/t_s=\lambda$ es constante en todo el tramo. Para cualquier subtramo consecutivo
$$
            \left|\sum_s t_s(g_s-B\lambda)\right|\le 2CN                \tag{6}
$$
por telescopaje de los $y_s$. Separar en dos por el signo de $g_s-B\lambda$. Con cualquier $D>0$, los bloques que satisfacen $t_s|g_s-B\lambda|>D$ son a lo sumo $4CN/D$ por tramo. Esta cuenta usa (6) en las dos partes enteras antes de descartar los bloques largos.
* Para los otros bloques cortos afines, por cada h y t fijos, $|g_s-Bh/t|\le D/t$. Por separación de las medias en **toda** la lista, esto da a lo sumo $1+2D/t$ bloques a través de todos los tramos. Al sumar $t\le K$ y $h\ll t$ resulta $O(K^2+KD)$.

El número de marcas retenidas es, por tanto,
$$
             \ll N/K+J(K^2+N/D)+K^2+KD .
$$
Tomar $H=\lfloor(N/\log^2(2N))^{1/(d^2+3)}\rfloor$, $K=\lfloor H^{1/3}\rfloor$ y $D=N/H^{2/3}$. Para N grande $J\ll N/H$ y se obtiene (2). Los N pequeños se absorben en la constante.

El argumento no fuerza que las marcas de un conjunto de Sidon tengan una representación de este tipo. En particular no cubre una unión con demasiadas gráficas ni una con módulos muy inferiores a N.

## 5. Mejora mediante otro Vandermonde

La revisión independiente sugirió una segunda interpolación. Se obtiene la cota más fuerte
$$
                 O_{c,C,d}\left(N^{1-1/(2(d^2+3))}
                       (\log(2N))^{1+1/(d^2+3)}\right).               \tag{7}
$$
Para $d=2$ se puede sustituir el 1 del exponente logarítmico por $1/2$. Volvemos al corte de la sección 4, justo antes de fijar K.

En una gráfica no afín de grado $k\ge2$, separamos los puntos por los intervalos de monotonía de F. Hay $O_d(1)$ partes por tramo. En cada parte de al menos dos puntos, sean $X'$ la distancia entre las abscisas extremas e Y la diferencia de índices. Así $1\le X'\ll Y\le N$. Entre los extremos reales F tiene oscilación Y. Interpolando F en $k+1$ abscisas equiespaciadas, su coeficiente principal $\alpha$ satisface $|\alpha|\ll_d Y/(X')^k$.

Poner $n=\lceil\log(2N)\rceil$, $l=k(n+1)$. Dados l puntos de esta parte en un intervalo horizontal de longitud D, evaluamos en ellos los monomios
$x^i F(x)^j$ con $0\le i<k$ y $0\le j\le n$, por orden de grado. La matriz tiene entradas enteras. Su determinante es el de Vandermonde por $\alpha^{kn(n+1)/2}$, porque los grados recorren exactamente $0,\dots,l-1$. Por tanto
$$
1\le D^{l(l-1)/2}|\alpha|^{kn(n+1)/2},
\qquad D\ge |\alpha|^{-n/(k(n+1)-1)}\gg_d X'/Y^{1/k}.
$$
En el último paso usamos que $n/(k(n+1)-1)$ dista de $1/k$ en $O_d(1/\log(2N))$ y $(X')^k/Y$ está entre $1/N$ y una constante por $N^k$. Agrupando de l en l, cada parte cuesta $O_d(\sqrt Y\log(2N))$ puntos. La suma de Y no supera N, por lo que la contribución de todos los tramos no afines es $O(\sqrt{NJ}\log(2N))$ por Cauchy. Para $d=2$ estos tramos no existen.

En los tramos afines, dos bloques distintos de longitud t tienen medias separadas por lo menos en t, incluso entre tramos distintos. En efecto las posiciones de los incrementos correspondientes distan por lo menos t y los incrementos son enteros estrictamente crecientes. Para h y t fijos, en la parte cercana de la sección 4 se cuentan así a lo sumo $1+2D/t^2$ bloques. Sumando para $t\le H$, $h\ll t$, la contribución de los tramos afines es
$$
            \ll JN/D+H^2+D\log(2H).
$$
Con $D=\sqrt{JN/\log(2H)}$ y el mismo H de la sección 4 obtenemos (7) sumando los $O(J)$ bloques retirados.
