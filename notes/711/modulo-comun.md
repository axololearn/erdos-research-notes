# El desfase permite reducir el módulo compartido por el paso y la posición

29 de diciembre de 2026 UTC. [Revisión independiente de IA](../review-711-36.md) sin objeción invalidante. Resultado parcial para [Erdős 711](fuentes.md), mediante [desfase](desfase.md) y [energía mixta](mixta.md).

## Enunciado

Sean $n=L^{v+o(1)}$, $M=L^{m+o(1)}$ con $3\le m<33/10$ y $v\ge m$ fijos. Tomar M primos distintos en $(n/2,n]$, cada uno con una progresión de longitud L e inicio entero arbitrario, en una ventana común de diámetro a lo sumo $nL$. Suponer que la unión U tiene a lo sumo M puntos. Elegir un primo R uniforme entre $n/L^\beta$ y $2n/L^\beta$, con $\beta>0$ fijo. Poner
$$
 w=m-v+2\beta,\qquad c=1-1/\alpha_0=0.4030317\ldots
$$
con $\alpha_0$ como en [desfase](desfase.md#1-tablas-de-pendientes-distintas).

**Teorema.** Si para cierto $\rho>0$ fijo se cumple
$$
      m<\tfrac{33}{10}(1-\rho),\qquad
      m+2w<4(1-\rho),\qquad
      (3+c)m+5w<(12+c)(1-\rho),                                      \tag{1}
$$
con probabilidad $1-o(1)$ hay menos de $M L^{1-\rho}$ incidencias $(p,x)$ que compartan la pareja de residuos $(p\bmod R,x\bmod R)$ con alguna otra incidencia distinta. Se admite como segunda incidencia cualquiera de las ML originales.

Para $m=3$ y $v=3+\eta$, $\eta\ge0$ fijo, sirve algún $\rho>0$ para todo
$$
                0<\beta<\eta/2+(3-2c)/10
                         =\eta/2+0.21939365\ldots .                 \tag{2}
$$
En efecto a $\rho=0$ el tercer requisito de (1) da $w<(3-2c)/5<1/2$, suficiente también para el segundo. En particular si $n=L^{3+o(1)}$, entonces $m=3$ por el [lema de Chen y Korsky](fuentes.md#antecedentes-utilizados) y $M\le n$. Esto extiende el intervalo $0<\beta<0.19393\ldots$ de [energía mixta](mixta.md#2-recuperación-de-la-incidencia) en ese caso. No se compara la tasa de error en la parte común de los intervalos.

## 1. Momentos de la tabla de diferencias

Se tiene $w<1/2$ y por tanto $v-\beta=(v+m-w)/2> 11/4$. En particular $2L<R<n/2$ para L grande. Sean
$$
 D=L^{1-\rho}/(\log L)^3,\qquad
 A=\{x\in U:\deg(x)\ge D\},\qquad
 W=\{(x,b):x\in A,\ b\in\mathbb Z\setminus\{0\},\ x+Rb\in U\}.
$$
Escribir $V_b$ para las cantidades de casillas por segunda coordenada. Como en [la cuenta de energía mixta](mixta.md#un-conjunto-de-parejas-de-posiciones), con probabilidad $1-o(1)$ se tienen a la vez
$$
              \sum_b V_b\le L^{2m-v+\beta+o(1)},\qquad
              \sum_b V_b^2\le L^{3m-1+\rho-v+\beta+o(1)} .              \tag{3}
$$
Para comprobar los exponentes, cada diferencia no nula tiene un número acotado de divisores primos de la banda por el diámetro y su probabilidad de ser divisible por R es a lo sumo $L^{-v+\beta+o(1)}$ por el teorema de los números primos. Antes de exigir divisibilidad, los dos momentos de las multiplicidades de diferencias son a lo sumo $M^2$ y $2M^3/D$ por [mixta, §1](mixta.md#1-una-posición-de-grado-alto-y-las-demás-libres). Aplicar Markov con factor $\log L$. Trabajar en el evento de (3).

## 2. Tramos largos

Escribir $a_p$ para el inicio de la fila p. Dos incidencias distintas con los mismos residuos vienen de filas distintas $p,q=p+Rh$, con $0<|h|\le L^\beta$. Para p y q dados sus índices $i,j$ en $[0,L)$ satisfacen $(i-j)p\equiv a_q-a_p\bmod R$, de modo que sólo es posible un desfase $i-j$ por el tamaño de R y la primalidad de p. Sus coincidencias son por tanto un único tramo simultáneo que en la primera fila es inicial o final.

Supongamos que al menos $M L^{1-\rho}$ primeras incidencias tienen alguna coincidencia. Para cada p afectado elegir sólo un q con tramo de longitud máxima. Si esa longitud es l, a lo sumo $2l$ posiciones de p tienen una coincidencia, pues todas se hallan en las primeras o las últimas l posiciones. Por división en intervalos $K\le l<2K$ con K potencia de dos, en alguna clase hay al menos
$$
                        \gg M L^{1-\rho}/(K\log L)
$$
filas elegidas. En particular $K\gg L^{1-\rho}/\log L$. Eliminar aquellas filas p que tengan al menos $K/4$ posiciones fuera de A. Se pierden a lo sumo $4MD/K$ filas, despreciables por la elección de D. Conservar una cantidad de filas de orden $M L^{1-\rho}/(K\log L)$ en esa clase. Los K primeros lugares del tramo proporcionan una progresión de vector $(p,h)$ en las coordenadas $(x,b)=(x,(y-x)/R)$, donde y es la posición de q. Al menos la mitad de los K lugares pertenece a W, pues $b=0$ ocurre a lo sumo una vez y hay menos de $K/4$ posiciones de p fuera de A.

Pasar a una subsucesión con $K=L^{k+o(1)}$. El total de filas conservadas es $L^{j+o(1)}$ con
$$
                   1-\rho\le k\le1,\qquad j=m+1-\rho-k\le m .
$$

## 3. Clases y bloques de tiempo

Para cada h empleado y cada residuo r módulo $|h|$, convertir la segunda coordenada de las casillas correspondientes de W en un tiempo entero $(b-r)/h$. Dividir el eje de esos tiempos en bloques consecutivos disjuntos de longitud K. Cada fila seleccionada toca a lo sumo dos bloques porque sus tiempos aumentan de uno en uno, incluso si h es negativo. Asignarla al bloque con más marcas en W, donde conserva al menos $K/4$ marcas. Para cada grupo g determinado por h, r y el bloque, escribir $J_g$ para la cantidad de filas asignadas y $V_g$ para el número de casillas de W en esa clase y bloque, sin exigir que sean usadas. Tomar sólo grupos no vacíos.

Tras trasladar el bloque a $[1,K]$, cada primera coordenada es una función afín del tiempo de pendiente p. Estas pendientes son distintas y la ventana de ordenadas es de diámetro polinómico en K. Por tanto se pueden usar las tablas de [desfase](desfase.md). Por cada h fijo los grupos usan secciones disjuntas y cada grupo tiene a lo sumo K secciones. Por (3) y Cauchy,
$$
 \begin{aligned}
              \sum_g V_g &\le 2L^\beta \sum_b V_b
                            \le L^{m+w+o(1)},\\
              \sum_g V_g^2 &\le 2 L^\beta K\sum_b V_b^2
                            \le L^{2m+w-1+\rho+k+o(1)} .             \tag{4}
 \end{aligned}
$$
Usar ambas cuentas evita suponer uniformidad en las clases o en los multiplicadores h.

## 4. Comparación de exponentes

Dividir los grupos por intervalos diádicos de $J_g$. Un intervalo conserva $L^{j+o(1)}$ filas. Pasar a una subsucesión con $J_g=L^{a+o(1)}$ uniformemente allí, donde $0\le a\le j$. El número de grupos del intervalo es $L^{j-a+o(1)}$. Tomar uno con $V_g$ mínimo. Las dos desigualdades de (4), dividiendo por el número de grupos y tomando raíz en la segunda, dan
$$
          V_g\le L^{\min\{a+k-1+\rho+w,\ (m+w-2+2\rho+2k+a)/2\}+o(1)} .
$$
Extraer una subsucesión con $V_g=L^{a+k-d+o(1)}$. Se obtiene
$$
                d\ge \max\{1-\rho-w,\ (2-m-w-2\rho+a)/2\}>0 .       \tag{5}
$$
Puesto que $a/k\le m/(1-\rho)<33/10$, la [segunda línea de (1) de desfase](desfase.md#1-tablas-de-pendientes-distintas) en la escala K, con exponentes $a/k,d/k$, exige
$$
                d\le\max\{(a-k)/3,\ ((3+c)a-4k)/(8+c)\}.             \tag{6}
$$
Si $a/k\le1$ ya hay contradicción por la positividad de d. En (6) sustituir k por $1-\rho$ sólo agranda la cota. Las dos rectas de (5) se encuentran en $a=m-w$ y valen allí $1-\rho-w$. Las dos rectas de (6), con la sustitución indicada, tienen pendientes positivas menores que $1/2$. Por tanto basta comparar en $a=m-w$ incluso si ese valor está fuera del intervalo de a. Que ambas rectas sean estrictamente menores que $1-\rho-w$ equivale precisamente a las dos últimas desigualdades de (1). Se tiene una contradicción en todos los casos, lo cual demuestra el teorema.

Aun en (2), hay más de $ML$ parejas de residuos disponibles a escala de exponentes. La recuperación no basta para excluir por sí misma la familia inicial de progresiones.
