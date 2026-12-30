# Dos intercambios contra una misma omisión

30 diciembre 2026 UTC. [Antecedentes](frontera.md). Usaremos como resultados previos las comparaciones, la selección conjunta y el lema de compleción de Juan Camilo Osorio Oviedo, en [su manuscrito del 28 de diciembre](https://github.com/osvo/erdos-616-adaptive-exclusions/blob/790892853f6f9a91509de9512ac6f86b430af9a3/improve616.tex), en adelante O. En O se prueba $16001t<3200r$. Presentamos una modificación para obtener
$$
                       15001t<3000r.                                \tag{1}
$$
Se aplica a cualquier familia r-uniforme en las hipótesis locales del 616 y de transversal mayor que el entero positivo t. Se precisa la misma convención $r\ge3$ de los resultados citados. Es una mejora parcial dependiente del manuscrito, sin formalización de los lemas externos.

Los cambios principales se apoyan en dos usos distintos del coste. En la prueba por diagonales una comparación usa un blanco original sin pagar el coste de completarlo. Al final se tantean dos intercambios simultáneamente para pagar una sola unión exterior, aprovechando el coste que corresponde al otro sentido del test. Se usa también la media condicionada de la pérdida de la tercera arista.

## 1. Qué importamos

En contradicción con (1), O en su reducción inicial da una familia finita, y
$$
  m=t+s,\quad r+2=5t+z,\quad z=3s+\Delta,\quad
  u=s+\Delta,\quad s\ge1,\quad\Delta\ge0,\quad t\ge3000u.
$$
En efecto la reducción a $3m+2t\le r+2$ usa sólo $r\le(11t+1)/2$. Así $u\le r-5t$ da la última desigualdad. Todos los decimales de esta nota son racionales exactos.

Resumimos los resultados de O que se usan, con su notación. Una unidad tiene t puntos y + denota unión disjunta. Hay unidades X,Y,Z con $K=X+Y+Z$, dentro de la unión U de la terna inicial, y blancos
$$
             S_1=X+Y,\quad S_2=X+Z,\quad S_3=Y+Z .
$$
Cada blanco tiene un soporte de O, una intersección $R_i^*$ de dos aristas, recortada a $R_i$ de tamaño a lo sumo $2t$. Sea $j_i=|S_i\setminus R_i|$ y $a_i=2t-|R_i|$. El coste de ese soporte es a lo sumo $j_i+10\Delta$. Todo blanco de coste c corta cualquier arista en al menos $t-c-\Delta$ puntos, y en los tres iniciales se tiene la cota más precisa $t-j_i-\Delta$ por (hit) de O. Dos blancos de costes c y c' se cortan en al menos $t-c-c'-2s-3\Delta$ por Comparison of targets.

Con
$$
     C_i=j_i+4a_i+30\Delta+8s,\qquad
     C_1+C_2+C_3\le226\Delta+188s,                              \tag{2}
$$
cada partición ordenada $S_i=P+Q$ en unidades tiene una unidad L exterior a $S_i$ que da dos blancos $P+L,Q+L$ de coste a lo sumo $C_i$. Si $P\subseteq R_i$, hay una arista H que evita P, contiene L y cumple $|S_i\cap H|\ge t-j_i-\Delta$. Usamos Completing a split by adaptive exclusions de O, con la partición en el orden que se necesita para H.

El cambio de escala afecta a unas cotas intermedias. En las listas de O con $0\le x\le2\Delta$, la longitud es $\ge(t-3u)/(s+x)\ge1498$, y $(3t+3u)/(t-3u)<3.02$. En la terna inicial $x\le\Delta/2$ da longitud $\ge2997$. El factor de paso a distintas es al menos $.9996$ y la retención al menos $.9979$, en lugar de $.998$. El presupuesto (2) sigue por
$$
  90+\frac{59.06+4\cdot19.02/.9996}{.9979}<226,\qquad
  24+\frac{66.32+4\cdot24.12/.9996}{.9979}<188 .
$$
En la compleción se tiene $7\cdot226/1498<1.96$ y en los dos usos del argumento de seis testigos vale $6(t+1)-75\Delta>r$. Los controles de la lista del tercer blanco los detallamos abajo.

## 2. Pruebas entre movimientos

Ordenar $C_1\le C_2\le C_3$ y poner $h=\lfloor t/2\rfloor$, $e=2s+3\Delta$ y
$$
  \rho=C_1+C_2+e,\qquad \sigma=C_1+C_3+e.
$$
Por (2), $C_1\le76\Delta+63s$, $\rho\le154\Delta+128s$ y $\rho+\sigma\le308\Delta+255s$. Un movimiento de dirección uno se indexa por $I\subseteq X,J\subseteq Y$ del mismo tamaño hasta h. Divide $S_1$ en $I+(Y\setminus J)$ y $(X\setminus I)+J$, en este orden. Su unidad exterior $L_Z(I,J)$ tiene defecto $D_Z=Z\setminus L_Z$ y exterior $G_Z=L_Z\setminus Z$, ambos de tamaño $d_Z$.

Para la dirección dos usar $I'\subseteq X,N\subseteq Z$ y análogamente las letras $L_Y,D_Y,G_Y,d_Y$. Si $I\subseteq I'$, se tiene
$$
 |J\cap D_Y|-|N\cap D_Z|+d_Z-|G_Z\cap G_Y|\le\rho .             \tag{3}
$$
Es el test anidado de O, probando $(X\setminus I)+J+L_Z$ contra $I'+(Z\setminus N)+L_Y$. Con igualdad de los índices I también vale el reverso, por lo que $|G_Z\triangle G_Y|\le2\rho$. Todo esto sirve entre una y tres a coste $\sigma$. Comparando con blancos iniciales resulta $d_Z,d_Y\le |I|+\rho$ para índices iguales. Más precisamente,
$$
             d_Y\le |I'|+\rho',\qquad
             \rho'=C_2+j_1+10\Delta+e\le\rho-20\Delta-8s .       \tag{4}
$$
Basta comparar $I'+(Z\setminus N)+L_Y$ con $X+Y$ usando su coste original.

Recordamos la consecuencia (two) de O. Para dos J del mismo tamaño b, a I fijo, de intersección v, sean sus defectos $D_1,D_2$ de tamaños $d_1,d_2$. Entonces para cualquier N de tamaño b
$$
      |N\cap D_1|+|N\cap D_2|\le\min(d_1,d_2)+v+2\rho.         \tag{5}
$$
Se obtiene sumando las inversas de (3), descontando al menos $(d_Y-d_j)_+$ por cada término exterior. Al tomar v cero y maximizar sobre N se obtiene que todo defecto en direcciones uno y dos tiene tamaño $\le2\rho$ o $\ge b-2\rho$.

## 3. Abaratar la diagonal

Repetimos el argumento de los cuatro defectos de O con
$$
                    k=2\rho+\rho'+1.
$$
Si un defecto para $b=h$ en dirección uno excede $2\rho$, todos allí miden al menos $h-2\rho$. En efecto, cambiar J a I fijo modifica el tamaño a lo sumo $4\rho$ comparando con un movimiento de dirección dos. Cambiar I a J fijo cuesta a lo sumo $4\sigma$ vía dirección tres. La dicotomía no se puede cruzar por $h>4\rho+4\sigma$.

Tomar dos conjuntos $I_1,I_2$ de talla h e intersección k y dos conjuntos $J_1,J_2$ de talla h disjuntos. Hay cuatro defectos $D_Z(I_i,J_j)$ de tamaños entre $h-2\rho$ y $h+\rho$. Dos en la misma fila o columna, de tamaños d y d', se cortan en a lo sumo
$$
           (d+d')/2+v+2c-h
$$
con $(v,c)=(0,\rho)$ en la fila y $(k,\sigma)$ en la columna. En efecto maximizar la izquierda de (5). Una unión menor que h o una intersección mayor que h son imposibles por $h>k+2\sigma+2\rho$. Resta el máximo igual a h más la talla de la intersección.

Una pareja diagonal se corta en menos de k puntos. De lo contrario tomar N de talla k allí y usar el movimiento de dirección dos con $I'=I_1\cap I_2,N$. Por (3) con los papeles intercambiados, cada $J_j$ debe tomar al menos $k-\rho$ puntos de $D_Y$. Su tamaño es a lo sumo $k+\rho'<2(k-\rho)$ por (4).

Por suma de tamaños menos suma de intersecciones, la unión de los cuatro defectos en Z mide al menos
$$
       4h-4\rho-4\sigma-4k+2>t.
$$
En efecto $4h\ge2t-2$ y por ordenación $\rho\le(2/3)\sum C_i+e$, $\rho+\sigma\le(4/3)\sum C_i+2e$. Por tanto
$$
 12\rho+4\sigma+4\rho'
 \le (40/3)\sum C_i+20e-80\Delta-32s
 \le (8980/3)\Delta+(7544/3)s<3000u-4.
$$
Esto contradice $|Z|=t$. Al tamaño h, la dirección uno sólo tiene defectos de talla a lo sumo $2\rho$. La segunda alcanza a lo sumo $4\rho$ comparando con la primera y por dicotomía a lo sumo $2\rho$. Para cualquier tamaño menor se extiende I a talla h y se minimiza $|N\cap D_Z|$ en (3) con $|N|=h$. Sale $\min(d_Z,t-h)\le3\rho$, luego $d_Z\le3\rho$. Lo mismo para la segunda dirección. La dicotomía da en ambas
$$
               d\le2\rho\quad\text{si}\quad 5\rho<b\le h .        \tag{6}
$$

## 4. Compartir N

En adelante $b=\lfloor t/3\rfloor\ge1000u>5\rho$. Tomar $W\subseteq X\cap R_1\cap R_2$ de tamaño b, posible al perder a lo sumo $j_1+j_2$ puntos. Tomar dos b-partes $J_1,J_2$ de Y cuya intersección sea exactamente $Y\setminus R_1$. Las escribimos a I fijo igual a W, como en (5). Por (6) existe una b-parte N de Z que contiene
$$
                   (Z\setminus R_2)\cup D_1\cup D_2,
$$
pues $j_2+4\rho\le842u$. Escribir G para el exterior de la dirección dos con W,N, de talla x. Por (3) al revés, para el exterior $G_j$ que corresponde a $J_j$,
$$
             |G_j\cup G|=d_j+x-|G_j\cap G|\le\rho+|J_j\cap D_Y|.
$$
En la suma sobre ambos índices J se gastan a lo sumo $x+j_1$ puntos de defecto. Por tanto **se puede elegir** $J=J_j$ con
$$
           d_Z+d_Y-|G_Z\cap G_Y|\le 2\rho+j_1/2 .              \tag{7}
$$
Este paso reemplaza la cota $3\rho$ de O. Las dos primeras partes $W+(Y\setminus J)$ y $W+(Z\setminus N)$ de las particiones están en sus soportes recortados, por lo que las aristas $H_1,H_2$ del §1 existen. Evitan dichas partes y tienen respectivamente al menos $2t-j_1-\Delta-d_Z$ y $2t-j_2-\Delta-d_Y$ puntos de K.

## 5. La tercera arista

Poner $v=|(D\cap H_1\cap H_2)\setminus K|$ y $w_0=|D\cap H_1\cap H_2\cap X|$ para la arista D aún por elegir. Podemos lograr simultáneamente
$$
             |S_3\setminus D|\le120u,\qquad v+w_0<b-5\rho .      \tag{8}
$$
Tomar D de la lista inicial del tercer blanco en O. Su pérdida media es a lo sumo $28.03\Delta+33.16s$ por (round), y $|D\cap U|\le2t+u$ por (areas). Retener sólo las que cumplen la primera cota de (8). Su fracción es mayor que $.723$ y, condicionalmente, la media de puntos en $U\setminus S_3$ es a lo sumo $u+(28.03\Delta+33.16s)/.723<40\Delta+47s$.

Por (moment) de O, con la nueva probabilidad de repetición, la suma de los cuadrados de las probabilidades fuera de U se acota por
$$
             1.5\Delta+3.02(s+\Delta/2)/.723\le3.59\Delta+4.18s.
$$

Aquí la cota para miembros distintos es $\Delta+x_3$ con $x_3\le\Delta/2$. Además $|H_1\setminus U|\le3t+400u$ por §4 y (2). Por Cauchy el valor medio de $v+w_0$ más $5\rho+1$ es entonces a lo sumo
$$
 40\Delta+47s+\sqrt{(3.59\Delta+4.18s)(3t+400u)}+5\rho+1<t/3.
$$
En $t=3000u$ la raíz no supera $185\Delta+200s$ por cuadrados, y los cocientes de estas cotas por t no crecen al aumentarlo. Esto prueba (8).

## 6. Cierre

Repetimos el final de O. La intersección de las tres aristas dentro de K queda en $J+N+B$, donde $B=D\cap H_1\cap H_2\cap X$ es disjunto de W. Elegir F evitando $J+N+B$, las v coincidencias triples exteriores y $b-v-w_0$ puntos de W. Se gastan $3b\le t$ puntos. La intersección cuádruple queda vacía.

En X e Y las tallas de F en orden creciente $x\le y$ satisfacen $y\le t-b+v$. Así $l=\min(h,t-y)>5\rho$. En el bloque de talla x intercambiar l puntos cubriendo el máximo de aciertos posibles con l ausentes del bloque de talla y. El blanco completado en dirección uno que retira esos l puntos del primero corta F en a lo sumo $(x-l)_++|F\cap Z|+2\rho$ por (6), y en al menos $t-C_1-\Delta$ por §1. Si $x\le l$, usar además $x+y\ge t-j_1-\Delta$. Si $x>l$, entonces $l=t-y$ pues de otro modo $x\le y\le t-h-1\le h=l$. En ambos casos
$$
                    |F\cap K|\ge2t-C_1-j_1-2\Delta-2\rho.
$$

En $K\setminus W$ se cuentan las dos cotas completas del §4, al menos $2t-120u+w_0$ en D y la cota de F menos $v+w_0$. Se descuentan $3t-b$ por la unión. Fuera de K hay un exceso de al menos $|G_Z\cap G_Y|+v$, contando primero la pareja de respuestas y luego D.

Al comparar con $5t+z$ y usar (7) obtenemos
$$
      b\le4\rho+j_1/2+(j_1+j_2)+(C_1+j_1)+120u+4\Delta+z .
$$
Aquí $j_1\le46\Delta+55s$ y
$$
      (j_1+j_2)+(C_1+j_1)
         \le2(C_1+C_2)-3(30\Delta+8s)
         \le212\Delta+227s
$$
por (2). Queda $b\le976\Delta+890s<1000u$, contradicción. Esto prueba (1) con las dependencias señaladas.

## 7. Efecto en el problema

La función T(r) de [frontera](frontera.md) queda acotada por $\lceil 3000r/15001\rceil$ para $r\ge3$. De otro modo se podría tomar ese techo como t en (1), contradicción. En particular con $r=5t+k$ y $t\ge3000k$, $k$ entero positivo, se obtiene $T(r)\le t$. Las dos cotas superiores se calculan redondeando hacia arriba.

| r | construcción | O | (1) |
| ---: | ---: | ---: | ---: |
| 30002 | 5626 | 6001 | 6000 |
| 60004 | 11251 | 12001 | 12000 |
| 1000000 | 187501 | 199988 | 199987 |

Queda una separación lineal frente a la construcción. Las [verificaciones en Lean](lean.md) cubren sólo seis pasos de la aritmética de esta nota. Se realizaron lecturas independientes de [la primera parte del antecedente y el cambio de escala](../review-616-constantes.md), [las comparaciones y la diagonal](../review-616-diagonal.md) y [la omisión simultánea y las cuatro aristas](../review-616-omision.md).
