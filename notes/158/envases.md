# Una muestra corta impide añadir cualquier bloque de Sidon denso

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). En [sondeo](sondeo.md) la parte añadida debía estar incluida en una plantilla de baja energía de una lista corta fijada de antemano. Aquí se permite **cualquier** conjunto de Sidon, aunque se elija íntegro después de ver la muestra.

## 1. Enunciado

Fijar $\delta>0$. Existen $C_0,\eta>0$ tales que si
$$
            C_0 N^{3/8}\log N\le n\le N^{2/5},
$$
con probabilidad $1-o(1)$ una muestra de $3n$ enteros uniformes independientes de $[1,N]$ tiene la siguiente propiedad. Después de eliminar a lo sumo $\eta n$ posiciones, para cualquier conjunto de Sidon de al menos $\delta\sqrt N$ puntos y diámetro a lo sumo N, alguna suma mixta de la muestra restante y el conjunto tiene al menos tres representaciones con las dos entradas en su papel respectivo. Si son disjuntos no se pueden reunir manteniendo el tope dos del 158.

Para $n=o(N^{2/5})$ se puede limpiar la muestra misma hasta el tope dos con sólo $o(n)$ borrados, manteniendo la propiedad, por [sondeo §6](sondeo.md). Por ejemplo, eligiendo $n=\lfloor N^{.39}\rfloor$ se obtienen conjuntos de tamaño $(3-o(1))n$ que admiten a lo sumo $o(\sqrt N)$ nuevos elementos que formen un conjunto de Sidon en un intervalo de longitud N. Para esta última conclusión se diagonaliza lentamente en $\delta\downarrow0$, exigiendo en cada tramo que los borrados se mantengan por debajo de $\eta n$.

## 2. Lema de recubrimiento con pérdida

Para cada $\beta>0$ fijo existe una familia de $\exp(O_\beta(N^{3/8}\log N))$ subconjuntos X de $[0,N]\cap\mathbb Z$, con $E(X)=O_\beta(N)$, tal que para cualquier Sidon S en ese intervalo alguno de los X cumple
$$
                     |S\setminus X|\le\beta\sqrt N.                \tag{1}
$$
Pondremos siempre $t=|X|$, $E=E(X)=\sum_hD_X(h)^2=\sum_s r_X(s)^2$ en un nodo, con $D_X(h)=|X\cap(X-h)|$ y pares ordenados en $r_X$. Por Cauchy $t^4\le (2N+1)E$.

Partir de todo el intervalo y detenerse en cuanto $E\le L N$, con L constante grande según $\beta$. Antes de detenerse
$$
       t^2/E\le\sqrt{3N/E}\le\sqrt{3/L}.
$$
Hay al menos $E/16$ cuaternas no ordenadas de cuatro puntos distintos con igualdad de sumas. En efecto, las igualdades con una pareja repetida hasta el orden o con sumandos iguales cuestan a lo sumo $4t^2$ en la energía. Cada cuaterna restante cuesta ocho, porque en orden creciente sólo sirven los dos extremos contra los dos intermedios.

## 3. Parejas de alta multiplicidad

Escribir
$$
 u=N^{1/3}+t^{7/4} E^{-1/2},\qquad M=E u/t^2.
$$
Sean $T_+$ las sumas s con $r_X(s)>M$, y $T_-$ las diferencias h, de cualquier signo, con $D_X(h)>M$. Cada conjunto tiene tamaño a lo sumo $E/M^2\le\sqrt t$.

Llamar pesada a una pareja distinta $x,y\in X$ si $x+y\in T_+$ o $x-y\in T_-$. Si al menos $E/32$ cuaternas contienen una pareja pesada, suprimir de X todos los puntos con al menos $E/(1000t^2)$ vecinos en parejas pesadas. Queda un único hijo, en el que sobreviven a lo sumo $E/100$ de esas cuaternas, pues cada pareja fija admite a lo sumo $3t$ compleciones. La energía disminuye por un factor absoluto.

Si S es de Sidon, la pérdida de $S\cap X$ en este paso es a lo sumo $4000t^3/E$. Para verlo, contar por separado las dos clases de incidencias. Para el signo más poner $v_y=|S\cap X\cap(T_+-y)|$. Cada par ordenado de valores distintos del conjunto $T_+$ procede de una misma y a lo sumo una vez, porque su diferencia no nula determina los dos elementos de S y cualquiera de ellos determina y. Luego
$$
     \sum_{y\in X} v_y\le t+\sum_{y\in X}v_y(v_y-1)\le t+|T_+|^2\le2t.
$$
Para diferencias sustituir $T_+-y$ por $y+T_-$ con el mismo argumento. Dividir el total por el umbral de vecinos da la pérdida indicada. Es válido incluso si S ya perdió puntos en un paso previo.

## 4. Las otras cuaternas

Si no se hizo la supresión, el hipergrafo G de cuatro elementos sobre X cuyas aristas son las cuaternas sin parejas pesadas tiene al menos $E/32$ aristas. Sus grados máximos sobre grupos de dos, tres y cuatro vértices distintos satisfacen
$$
          \Delta_2\le3M,\qquad \Delta_3\le3,\qquad \Delta_4\le1.
$$
En efecto una pareja de la arista o bien fija la suma contraria o bien fija una diferencia, y tres puntos fijan el cuarto una vez elegida la partición de los índices.

Aplicar [Saxton y Thomason, corolario 3.6](https://arxiv.org/pdf/1204.6595#page=14), con $\epsilon=1/4$ y $\tau=A u/t$ para una constante absoluta A bastante grande. Escribir $d_G=4 e(G)/t$. Las definiciones de los codegrados dan para este grado de uniformidad
$$
 \delta(G,\tau)\ll\frac{\Delta_2}{d_G\tau}
          +\frac{\Delta_3}{d_G\tau^2}
          +\frac{1}{d_G\tau^3}
      \ll \frac1A+\frac{t^4}{A^3 E u^3}\ll\frac1A
$$
si $0<\tau<1/2$, pues $u^3\ge N$. El intervalo de $\tau$ se consigue al elegir L suficientemente grande después de A, por $E\le t^3$ y
$$
       u/t\le L^{-1/3}+(3N)^{3/16} E^{-5/16}.
$$
Se obtienen $\exp(O(u\log N))$ hijos de X que cubren todos los independientes y en cada uno sobrevive a lo sumo un cuarto de las aristas. En particular algún hijo retiene íntegro $S\cap X$. De nuevo la energía decrece por un factor absoluto. No se requiere que los grados de los vértices de G sean comparables.

## 5. Coste del árbol

A lo largo de cualquier rama, los pasos previos a la parada son $O(\log N)$ y las energías disminuyen geométricamente. Las pérdidas de puntos se suman como
$$
       \ll\sum t^3/E\ll N^{3/4}\sum E^{-1/4}\ll L^{-1/4}\sqrt N.
$$
Así se garantiza (1) eligiendo L grande. También
$$
      \sum u\ll N^{1/3}\log N+N^{7/16}\sum E^{-1/16}\ll N^{3/8}.
$$
Con ello la suma a lo largo de cada rama de los logaritmos de los números de hijos es $O(N^{3/8}\log N)$. Esta cota controla el logaritmo del número de hojas aunque las ramificaciones varíen, pues al repartir la unidad por igual entre hijos en cada paso toda hoja recibe al menos la exponencial del negativo de la cota. Las hojas dan la familia prometida.

## 6. Aplicación

Con $\beta=\delta/2$, normalizar la traslación de cada posible S al intervalo de §2. Alguna plantilla final retiene al menos $\delta\sqrt N/2$ elementos. Por la cota de energía final y Cauchy el cardinal de cada plantilla es $O_\delta(\sqrt N)$. Cortar cada una en dos intervalos de diámetro $\le N/2$. Basta aplicar [sondeo §7](sondeo.md) con umbral $\delta/4$ y una constante K según $\delta$. Elegir $C_0$ suficientemente grande para que la lista completa de plantillas tras los cortes tenga cardinal a lo sumo $\exp(c_0 n)$ en aquella notación. La ecuación de coincidencia entre las sumas mixtas se preserva al deshacer las traslaciones. Esto prueba §1.

Las pérdidas de §3 se basan en la unicidad de diferencias. No obtenemos con ellas la misma conclusión para bloques arbitrarios que ya tengan dos representaciones por suma, ni impedimos elegir la parte antigua de forma deliberada.
