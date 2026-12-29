# Localizar las incompatibilidades mediante traslaciones de paso impar

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 195](https://erdosproblemaday.com/problem/195). Usamos los [pares expuestos y las reflexiones con pérdidas](masa.md). Para un conjunto finito S sea $R=\max_{v\in S}(1+|v|)$. La profundidad de una pareja distinta a,b es $1+\nu_2(b-a)$, el número de bits necesarios para distinguirla. Todos los logaritmos de esta nota son en base dos.

## Enunciado

Sea $Q=2^{14}$. Suponer que en cada lado y cada clase de índices módulo Q hay al menos $100t$ miembros de S menores que K y al menos $100t$ de índice $\ge4K$, en las coordenadas no negativas de cada lado, con $t\ge1$, $K\ge Q$ enteros. Para todo árbol T y todo entero $d\ge14$ tal que
$$
                      \log R < \frac{2^{d-12}}{d},                   \tag{1}
$$
hay al menos $t^2$ pares expuestos $a<b$ con $a<_T b$ **de profundidad a lo sumo d**. Esto permite localizar los pares a profundidad $\log\log R+\log\log\log R+O(1)$ para R grande. La condición de tamaño y cobertura se obtiene, por ejemplo, de $[-m,m-1]\subset S$ tomando $K=100Qt$ y $t=\lfloor m/(500Q)\rfloor\ge1$.

Suponer lo contrario. Hacer el descarte y la reflexión de [masa](masa.md) usando en el grafo solamente parejas de profundidad a lo sumo d. Permanecen todos sus argumentos siempre que los dos índices de la reflexión se separen en esos primeros d niveles. Denotar por $S_0$ el conjunto tras el descarte. En los pasos siguientes medimos cada índice en las coordenadas originales de su lado.

## El paso de anchura N a anchura variable

Fijar $N=2^n$ con $n\ge10$. En un nodo V de módulo $h=2^j$, con $j+n\le d$, suponer que cada una de sus N hojas módulo $Nh$ tiene al menos $50t$ semillas de $S_0$ del lado elegido de índice en $[0,L]$ y un índice al menos $4L$. Los índices del lado opuesto en V están acotados por M, con $L\ge\max(2,M)$ y $M\ge0$.

Enumerar las hojas en el orden de ese lado. Sus máximos cumplen $Y_i-L\ge2(Y_{i+1}-L)$ por (3) de [masa](masa.md), que sólo usa la separación de las hojas sucesivas. En particular $R\ge Y_1>2^{N-1}$. Afirmamos que, en el hijo anterior de V, se reproduce la hipótesis con cualquiera de las anchuras
$$
                    N'=2^{s-2}N,\qquad 2\le s\le n-6.             \tag{2}
$$
Se mantiene M. Para el paso que construye las nuevas semillas sólo se usan comparaciones dentro de la profundidad ya disponible.

En las hojas $N/2+1,\ldots,3N/4$, reservar como máximo final Z el de la primera hoja. Partir el intervalo en grupos de ocho hojas consecutivas y, salvo en el primero, usar las posiciones primera y cuarta de cada grupo. Procesar los grupos de derecha a izquierda, dentro de cada grupo primero la cuarta hoja y después la primera. Los dos máximos en el orden de uso se llaman z,w. Su diferencia es un múltiplo impar de $Nh/4$ porque son dos hojas de un mismo cuarteto en mitades distintas. Entre dos máximos sucesivos de la lista, incluyendo Z al final, hay al menos tres saltos. Por consiguiente si el anterior era y y el actual es u, entonces
$$
                        u\ge 8y-7L\ge 6y .
$$

Una reflexión en cualquiera de estos máximos u toma un índice x del hijo anterior y produce $2u-x$. Siempre que se haya seguido el orden indicado, aun saltando operaciones, $0\le x\le L$ si no se ha hecho ninguna todavía y $0\le x\le 2y$ si y fue el último máximo usado. Luego $u-2x>M+1$ en ambos casos. El destino $3u-2x$ es mayor que u y está en el último cuarto de las hojas de V. Falta en $S_0$ por el orden de los máximos. Así la reflexión funciona con menos de $9t$ pérdidas entre los x, por la nota anterior. Las operaciones permanecen en el hijo anterior al completarse cada reflexión.

Dos reflexiones de un grupo componen la traslación
$$
                       x\longmapsto x+2(w-z).
$$
El incremento es un múltiplo impar de $Nh/2$. Se pierden menos de $18t$ de los x de partida en el grupo, por inyectividad. La imagen está por encima de todos los índices anteriores, ya que $2w-2z$ supera $2z$.

### Reservar suficientes representantes

Fijar $k=2^s$ y $P=2s$. Se necesitan $2P+k-1$ grupos. Hay $N/32-1$ disponibles, suficientes pues $s\le n-6$, $n\ge10$ y $4(n-6)\le 2^{n-6}$. En el extremo $n=10$ y $s=4$ se usan exactamente los 31 grupos disponibles. Usar primero $2P$ grupos por parejas. La composición de las traslaciones de dos grupos conserva el residuo módulo Nh. Conservar los índices de partida y los trasladados. Si había al menos u en cada hoja del hijo anterior, quedan por lo menos $2u-36t$ en la misma hoja, todos por debajo del doble del último máximo utilizado. Tras P parejas hay al menos
$$
                        36t+14t\,2^P=36t+14k^2t
$$
en cada hoja. Aquí se usó $u\ge50t$ al comienzo.

### Recubrir todos los residuos nuevos

En los $k-1$ grupos reservados al final se puede usar cualquier subconjunto de las traslaciones en su orden. Al dividir los incrementos por $Nh/2$ se obtienen $k-1$ números impares. Las sumas de subconjuntos cubren $\mathbb Z/k\mathbb Z$. En efecto, añadir un impar c cambia un conjunto no vacío D de sumas por $D\cup(D+c)$, de tamaño estrictamente mayor salvo que D ya sea el grupo, porque c lo genera.

Fijar una de las clases del hijo anterior módulo $Nh/2$ y una de sus prolongaciones módulo $kNh/2$. Elegir una sola hoja de partida de esa clase módulo Nh. Dividir sus semillas entre las $k/2$ clases módulo $kNh/2$ que prolongan esa hoja. Existe una que contiene al menos $(72/k+28k)t$ semillas. Fijar dicha clase de origen y sólo ahora escoger un subconjunto de traslaciones que llegue a la prolongación deseada. En efecto, la diferencia del destino y del origen dividida por $Nh/2$ es una clase bien definida módulo k. A lo largo de este recorrido se pierden a lo sumo $18(k-1)t$ índices, por lo que quedan al menos
$$
                     (72/k+10k+18)t>50t
$$
en el destino, ya que $k\ge4$. El mismo argumento vale por separado para cada prolongación. No se exige que las semillas de partida sean disjuntas entre recorridos. Todas las imágenes pertenecen a $S_0$ y están por debajo de $L'=2y_*$ donde $y_*$ es el último máximo antes de Z, incluso cuando se omitieron grupos.

Las hojas nuevas en el hijo anterior son las clases módulo $kNh/2=N'(2h)$. La reflexión final en Z las permuta por $r\mapsto 2Z-r$ y da en cada una un índice al menos $2Z-L'\ge4L'$, puesto que $Z\ge6y_*$. Hay más de $50t$ opciones de centro bajo por hoja y menos de $9t$ pérdidas. Se ha probado (2).

## Profundidad disponible

Comenzar con $n=10$ y $j=4$. Es posible llegar a $n+j=d$ con $j\le 10+\log d$. En cada paso aumentar j en uno y tomar el mayor $n'\le d-j-1$ permitido por $n\le n'\le2n-8$, donde j se refiere al valor anterior. Salvo en el último paso, $n-8$ se duplica partiendo de 2. Por ello el proceso termina tras a lo sumo $1+\lceil\log d\rceil$ pasos, incluido el ajuste final. En el nodo alcanzado $N=2^{d-j}\ge 2^{d-10}/d$. Por los máximos sucesivos $\log R>N-1\ge N/2$, contradiciendo (1). No puede existir el nodo inicial descrito.

## Regreso al conjunto de etiquetas

Con este impedimento, el apartado de localización y cierre de [masa](masa.md) se aplica con Q en lugar de 512. En un nodo U con al menos $Q/4=4096$ hojas módulo Q, dos reflexiones en máximos sucesivos producirían un nieto con todas sus hojas de máximo mayor que $4M+13K$ y al menos $98t$ semillas por hoja. Ese nieto contiene un nodo con 1024 hojas y módulo 16, prohibido por lo anterior. Se concluye la misma cota $M+4K$ para el hijo posterior de U. Aplicarla en cada mitad y en el primer hijo de cada mitad para el lado correspondiente. Las zonas excepcionales tienen $Q/8$ hojas por lado. En la pareja entre signos se pierden a lo sumo $3Q/8$ de $Q/2$ residuos y menos de $9t$ de las al menos $98t$ etiquetas disponibles en el residuo elegido. La contradicción final es una pareja de profundidad uno. Esto prueba el teorema. ∎

La [revisión de este paso](../review-195-14.md) detectó la necesidad de fijar la clase de partida en el módulo ampliado. Se incorporó la primera corrección propuesta. En [los dos hijos](dos-hijos.md) se obtiene un límite más preciso a partir del mismo paso.
