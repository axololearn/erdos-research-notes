# Cuando una misma partición sirve a distintas escalas

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Se usan la [comparación por masa](colas.md) con un solo color y la consecuencia de [Davis para repartos equilibrados](https://itsdavis.com/solved-conjectures/results/erdos-467-two-prime-covers/balanced-partitions/). El límite obtenido por Davis se aplica aquí sin pedir densidades de antemano, a cambio de no cambiar los colores entre tamaños.

## 1. Resultado

Fijar una partición de los primos en R y B. Suponer que para cada entero X suficientemente grande, las clases pueden elegirse de modo que todo el intervalo de longitud X sea cubierto por ambos colores hasta X. Las clases de los primos pueden cambiar libremente al cambiar X.

Entonces ambas condiciones siguientes se cumplen.

* Existen constantes absolutas $c,C>0$ tales que para cualquier color D y $Y\ge Z$ suficientemente grandes según la partición,
$$
    \sum_{\substack{Z<p\le Y\\p\in D}}\frac1p\ge
           c\log\frac{\log Y}{\log Z}-C.                              \tag{1}
$$
* En una sucesión $X\to\infty$ se da equilibrio de la masa recíproca en **todas** las franjas de exponentes fijos positivos. En particular para el diámetro admisible se requiere $K\ge4/\pi$, con la notación de [tercio §1](tercio.md).

## 2. Una cantidad que controla la cola

Escribir $x(t)=\exp(\exp t)$ para $t\ge0$ y $X=\lfloor x(t)\rfloor$. Para cada color D y su opuesto $\bar D$ definir
$$
 a_D(t)=\sum_{\substack{p\le x(t)\\p\in D}}\frac1p,\qquad
 H_D(t)=\int_0^t\exp(a_{\bar D}(s)-a_{\bar D}(t))\,ds .
$$
Por Mertens, $a_R(t)+a_B(t)=t+O(1)$ e incluso el error tiende a una constante. Para $s\le t$, escribir $\Delta_D(s,t)=a_D(t)-a_D(s)$. Con $V_D(z)=\prod_{p\le z, p\in D}(1-1/p)$, $T=\log X$ y $h>0$ fijo grande, se cumple para t suficientemente grande
$$
    \sum_{\substack{X^{1-e^{-h}}<p\le X\\p\in D}}
       \frac{V_D(X/p)}{p V_D(X)}
       \ll (1+H_D(t-h))e^{-\Delta_{\bar D}(t-h,t)}                    \tag{2}
$$
con constante absoluta.

En efecto agrupar por $j\le\log(X/p)<j+1$. En cada grupo la suma de recíprocos cuesta $O(1/T)$ por el teorema de los primos. Para $j\ge1$ el cociente de productos es a lo sumo una constante por
$$
             \frac Tj\exp(-\Delta_{\bar D}(\log j,t)).
$$

Esto sigue de Mertens aplicándolo al conjunto completo y quitando el color opuesto. El grupo cero cuesta $O(\exp(-\Delta_{\bar D}(0,t)))$ después de incluir el cociente. Para sumar los restantes, usar $1/j\ll\log(j+1)-\log j$ y monotonía en s de $\exp(-\Delta_{\bar D}(s,t))$. Los intervalos $[\log j,\log(j+1)]$ llegan a lo sumo hasta $t-h+1$. El último tramo de longitud a lo sumo uno y el grupo cero se absorben en el uno de (2), y la integral hasta $t-h$ da el otro sumando.

## 3. Los tramos de muy poca masa

En lo siguiente no usamos aún que los colores sean los mismos para todos los X. Hay una constante absoluta $K_0\ge1$ tal que para $s\le t$ con $\Delta_D(s,t)\le1$,
$$
 H_D(t)\le K_0(1+e^{-(t-s)}H_D(s)),                               \tag{3}
$$
pues en todo intervalo final contenido en $[s,t]$ el color opuesto tiene masa al menos la longitud menos $O(1)$.

Para cualquier constante fija $M>0$ existen $L_0$ y $\epsilon>0$ tales que, si el color D cubre al final de un tramo $[s,t]$, $t-s\ge L_0$ y $H_D(s)\le M$, entonces
$$
                      \Delta_D(s,t)\ge\epsilon.                      \tag{4}
$$
De lo contrario habría una sucesión con $t-s\to\infty$, $\Delta_D(s,t)\to0$ y esas demás condiciones.

Entonces para cada $0<u<1$ fijo la masa de D en $X^u<p\le X$ tiende a cero, y en (2) tenemos para h fijo $H_D(t-h)\le K_0(1+M)$ por (3), mientras que $\Delta_{\bar D}(t-h,t)\ge h-O(1)$. Así se cumplen (1) y (2) de [colas](colas.md) y la primera es siempre estricta. Esto impide la cobertura, contradicción.

Tomar $M\ge 8K_0+4$, fijar $\epsilon\le1$ como en (4) y elegir $L\ge L_0$ tan grande que $K_0 e^{-L}\le1/8$. Para t al final de un tramo de longitud L con cobertura, si $\Delta_D(t-L,t)<\epsilon$, entonces $H_D(t-L)>M$ y
$$
          1+H_D(t)\le(1+H_D(t-L))/2.
$$
En todo caso $H_D(t)\le H_D(t-L)+L$. Por consiguiente hay constantes absolutas $\xi\in(0,1)$ y $\rho>0$ tales que en cada tramo de longitud L con cobertura
$$
 \Delta_D(t-L,t)-\xi\log\frac{1+H_D(t)}{1+H_D(t-L)}\ \ge\ \rho .
                                                                    \tag{5}
$$
En efecto tomar $\xi\log(1+L)\le\epsilon/2$ y $\rho=\min(\epsilon/2,\xi\log2)$.

## 4. Propagación entre escalas

Supongamos ahora la cobertura a todos los tamaños a partir de $x(s_0)$ con los mismos colores. Para $s_0\le s\le t$ sumar (5) en $\lfloor(t-s)/L\rfloor$ tramos completos desde s, dejando el resto sin contar. Con $c=\rho/L$ resulta
$$
 \Delta_D(s,t)\ge c(t-s)-\rho-\xi\log(1+H_D(s)).                    \tag{6}
$$
Aplicar (6) al color opuesto en la definición de $H_D$. Se obtiene
$$
 H_D(t)\le e^\rho\left[
   e^{-c(t-s_0)}(1+H_{\bar D}(s_0))^\xi H_D(s_0)
   +\int_{s_0}^t e^{-c(t-s)}(1+H_{\bar D}(s))^\xi\,ds
                            \right].                               \tag{7}
$$
En cualquier tramo finito desde $s_0$ el supremo M de ambas funciones H es finito porque $H_D(t)\le t$. Entonces $M\le C(s_0)+(e^\rho/c)(1+M)^\xi$ por (7). Como $\xi<1$, hay una cota independiente de la longitud. Para obtener una cota final absoluta, tomar $M_*$ el mayor de ambos límites superiores, ya finito. La contribución de cualquier tramo inicial a (7) tiende a cero. Por ello $M_*\le(e^\rho/c)(1+M_*)^\xi$. Se deduce una cota absoluta y (6) prueba (1). De paso (2) y (1) dan la condición de colas de la nota anterior para los dos colores.

## 5. Elegir los tamaños

Considerar $d(t)=a_R(t)-a_B(t)$. Tras intercambiar los colores si hace falta, $\limsup_{t\to\infty} d(t)>-\infty$. Si este límite superior es finito, tomar una sucesión $t_j\to\infty$ que lo realice. Si es infinito, tomar una sucesión de máximos históricos crecientes. En ambos casos para cada $h>0$ fijo
$$
       \liminf_j (d(t_j)-d(t_j-h))\ge0 .
$$
Así para $X=\lfloor x(t_j)\rfloor$ y cada $u=e^{-h}$ se tiene
$$
 \limsup_j\sum_{X^u<p\le X,\ p\in B}1/p\le h/2 .
$$
Usamos que por Mertens la suma de ambas masas converge a h y que sustituir $x(t_j-h)$ por $X^u$ sólo altera la masa en $o(1)$. Por (1) ya tenemos las colas requeridas en [colas](colas.md). La cobertura exige entonces igualdad en el límite. Restando valores de u y usando Mertens se obtiene el equilibrio anunciado para los dos colores. La [consecuencia para las tuplas admisibles](tercio.md) se sigue a lo largo de esta sucesión.

La conclusión sobre K es una necesidad y no se prueba aquí su negación. Tampoco se deduce de la cobertura a un solo tamaño la propiedad de (6) para todos los tamaños intermedios.

## 6. Pendientes arbitrariamente próximas al equilibrio

Se puede tomar en (1) cualquier $c<1/2$ positivo, con C dependiente de c. En particular **toda** partición fija que sirva para todos los tamaños grandes tiene densidad logarítmica relativa $1/2$ en cada color, y el equilibrio de las masas recíprocas en el sentido de cocientes es uniforme cuando $\log\log Y-\log\log Z\to\infty$. Esto no afirma el equilibrio aditivo en cada franja fija de la escala de potencias, que en §5 se obtuvo para una sucesión.

Daremos una estimación útil incluso en tramos finitos donde los mismos colores sirven para todos los tamaños intermedios. Para $0<c<1/2$, si el color D cubre en cada tamaño $X=\lfloor x(v)\rfloor$ con $s\le v\le t$, se tiene
$$
       \Delta_D(s,t)\ge c(t-s)-c\log(1+H_D(s))-O_c(1).              \tag{8}
$$
Para la aplicación a una partición fija, tomar s grande según la partición para acotar H por la conclusión de §4.

Para probar (8), suponer una sucesión con
$$
      c(t-s)-\Delta_D(s,t)-c\log(1+H_D(s))\to\infty.
$$
Elegir $r\in[s,t]$ donde $c(v-s)-\Delta_D(s,v)$ se acerque al supremo a distancia $o(1)$. Sea $B=c(r-s)-\Delta_D(s,r)$. Entonces
$$
 B-c\log(1+H_D(s))\to\infty,\qquad r-s\ge B/c\to\infty,
 \qquad \Delta_D(v,r)\le c(r-v)+o(1)\quad(s\le v\le r).
$$

Por tanto en el extremo r se cumple (1) de [colas](colas.md) con desigualdad estricta para cualquier exponente fijo. Para usar (2) de este fichero a la altura r, la parte de la integral que procede de antes de s aporta
$$
 H_D(s)e^{-\Delta_{\bar D}(s,r)}
 \ll H_D(s)e^{-(1-c)(r-s)-B}\le H_D(s)e^{-B/c}\to0 .
$$
Desde s hasta $r-h$ se usa $\Delta_{\bar D}(v,r)\ge(1-c)(r-v)-O(1)$. El lado derecho de (2) a la altura r queda en $O_c(e^{-(1-c)h})+o(1)$ para h fijo. Así se tiene la condición de colas y el teorema de aquella nota contradice la cobertura en r.

## 7. Basta conservar la partición en una ventana finita

Sea $\eta>0$ fijo y $s_0\to\infty$. Supongamos que para cada uno de esos valores de $s_0$ hay un reparto que sirve para todos los tamaños enteros entre
$$
 \lfloor x(s_0)\rfloor \quad\text{y}\quad
 \lfloor x(s_0+(2+\eta)\log s_0)\rfloor ,
$$
inclusive. Los colores pueden cambiar de una ventana a otra y las clases dentro de cada ventana. También bajo esta hipótesis se sigue que $K\ge4/\pi$ y que en alguna sucesión de tamaños hay equilibrio simultáneo en cada franja de exponentes fijos.

Primero observar que
$$
             H_R(s_0)H_B(s_0)\ll 1+s_0 .
$$
En efecto en la integral doble sobre $[0,s_0]^2$, si el mayor de los dos tiempos es w, el integrando es a lo sumo $O(\exp(w-s_0))$ por Mertens y monotonía, y lo que queda es integrar $2w$ por esa cota.

Tomar $1/(2+\eta/2)<c<1/2$. Afirmamos que a lo largo de la ventana
$$
              H_D(s_0+u)\ll_c 1+s_0 e^{-cu}.                        \tag{9}
$$
En efecto por (8) se obtiene (7) con $\xi=c$ y una constante implícita en lugar de $e^\rho$. El primer sumando cuesta $O_c(s_0 e^{-cu})$ por el producto anterior y $H_D(s_0)\le s_0$. Para el segundo, llamar M al supremo en ambos colores del cociente de $1+H_D(s_0+u)$ por $1+s_0e^{-cu}$. Cuesta a lo sumo una constante por
$$
 M^c\int_0^u e^{-c(u-v)}(1+s_0 e^{-cv})^c\,dv
     \ll_c M^c(1+s_0^c e^{-c^2u})
     \ll M^c(1+s_0 e^{-cu}).
$$
Luego $M\ll_c1+M^c$ y queda acotado uniformemente.

Así en el subintervalo final $u\ge(2+\eta/2)\log s_0$ ambos H quedan acotados. En cualquier sucesión de puntos de esta parte cuya distancia a su extremo izquierdo tiende a infinito se tiene la condición de colas por (2), (8) y (9), pues para cada h fijo el punto h unidades antes también está en esa parte.

Sea $t_*$ el punto medio de este intervalo final, de longitud creciente. Por extracción diagonal sobre los racionales y Mertens, las funciones $v\mapsto d(t_*+v)-d(t_*)$ convergen en una subsucesión, uniformemente en cada compacto de $\mathbb R$, a una función 1-Lipschitz D. En efecto las oscilaciones entre dos tiempos se acotan por su distancia más $o(1)$ uniforme en el compacto. Cambiar los nombres de los colores si hace falta de modo que el límite superior de D en $+\infty$ sea mayor que $-\infty$. Como en §5 tomar $v_j\to\infty$ con
$\liminf_j (D(v_j)-D(v_j-h))\ge0$ para cada $h>0$ fijo.

Finalmente para cada j tomar una ventana de la subsucesión, cada vez más tardía, con $[-j,v_j+j]$ contenido después del traslado en el subintervalo final y con aproximación uniforme de error menor que $1/j$ allí. La elección $t_j=t_*+v_j$ en esa ventana satisface las condiciones de §5. Esto termina la prueba.
