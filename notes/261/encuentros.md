# Cuántos estados pueden quedar separados

30 de diciembre UTC. [Frontera](frontera.md). Estudiamos a la vez todas las trayectorias desde una misma escala N, con cualquier estado entero inicial. En un tramo de H pasos con $2^H$ comparable con N, el número de estados que aún pueden distinguirse es $O(N/H^{1/4})$. El argumento da la misma potencia en la criba de tiempos de bifurcación, por encima de las tasas de [ramas](ramas.md) y [bloques](bloques.md).

## 1. Una obstrucción a la uniformidad exacta

Sean t entero positivo, A entero y q impar. Tomar una lista de z enteros $b_i$, con repeticiones. Para cada residuo u módulo $2^t$ contar cuántas elecciones de i y de $y_0,\ldots,y_{t-1}\in\{0,1\}$ dan
$$
               b_i+q\sum_{a=0}^{t-1}(A-a)2^a y_a\equiv u \pmod{2^t}.
$$
La media uniforme es z. Si la cuenta es **constante**, entonces
$$
                     2^{m(A,t)}\mid z,                              \tag{1}
$$
donde $m(A,t)$ es el número de valores en $[0,t)$ que no figuran como valuación 2-ádica de $(A-a)2^a$ para $0\le a<t$. Se admite valuación infinita en cero.

Para cada nivel faltante j evaluar en una raíz primitiva de orden $2^{j+1}$ el polinomio
$$
   \left(\sum_i X^{b_i}\right)
   \prod_{a<t}\left(1+X^{q(A-a)2^a}\right),
$$
reduciendo antes los exponentes módulo $2^t$. Se anula por la uniformidad, pero ningún factor del producto se anula. Luego el polinomio del primer paréntesis es divisible por $X^{2^j}+1$. Estos factores para distintos j son irreducibles y distintos, luego su producto divide al polinomio sobre los enteros. Evaluar en 1 prueba (1).

Uniformemente en A tenemos
$$
                         m(A,t)\ge \delta t-4,\qquad
                         \delta=87/256>1/3 .                        \tag{2}
$$
En efecto, si $j=a+v$ con $v=v_2(A-a)<8$, se tiene $A-j\equiv 2^v-v\bmod 2^{v+1}$. Para v impar o cero esto es impar. Para v igual a dos o seis es 2 módulo 8. Para v igual a cuatro es 12 módulo 32. Finalmente hay a lo sumo $\lceil t/256\rceil$ índices a con $256\mid A-a$. Se cubren por tanto a lo sumo $t(1/2+1/8+1/32+1/256)+4$ niveles.

## 2. Coste de conservar una cuenta entera

Sea H grande. Revelar de abajo arriba los bits de un entero uniforme módulo $2^H$. Escribir
$$
     M=\lfloor H^{1/4}\rfloor,\qquad
     r(v)=\lceil(v+5)/\delta\rceil,\qquad
     t=r(\lfloor\log_2 M\rfloor).
$$
Para cada fibra de una lista finita, tener una martingala no negativa $Z_h$ de valores enteros determinada por los primeros h bits, para $t\le h\le H$. No se requiere independencia entre fibras. Suponer que para cada $t\le h\le H-t$ y toda historia con $Z_h=z$ entre 1 y $M-1$, la cuenta $Z_{h+r(v_2(z))}$ no es constante en las continuaciones de esa historia. Entonces con $L$ igual a la suma de las medias iniciales,
$$
        \mathbb P(\text{alguna fibra con }Z_H>0)\ll L H^{-1/4}.     \tag{3}
$$

Para una fibra considerar la función cóncava
$$
              F(x)=\sum_{j=1}^{M-1} 2^{r(v_2(j))}\min(x,j).
$$
Se tiene $0\le F(x)\ll x M^{1/\delta}$ para $x\ge0$. En efecto la suma de coeficientes queda acotada por
$$
                  \sum_{v\le\log_2 M} (M/2^v) 2^{(v+5)/\delta+1}
                      \ll M^{1/\delta}.
$$
De h a $h+t$ la media condicional de F no aumenta. Si $0<z<M$ baja al menos una unidad. Basta mirar el sumando $j=z$ al cabo de $r=r(v_2(z))$ pasos. Las $2^r$ prolongaciones igualmente probables no tienen todas el valor z, aunque su media sea z. Por integridad una tiene valor a lo sumo $z-1$. El factor $2^r$ paga una unidad de pérdida, que se conserva por concavidad al proseguir hasta $h+t$.

Aplicar esto a los $B=\lfloor(H-t)/t\rfloor$ bloques sucesivos desde t. Para una fibra de media inicial l, la suma de las probabilidades de $0<Z_h<M$ en sus comienzos es $O(l M^{1/\delta})$, por telescopaje. En cada comienzo la probabilidad de $Z_h\ge M$ es a lo sumo $l/M$, y $Z_h=0$ es absorbente. Por tanto
$$
 \mathbb P(Z_H>0)\ll l \left(\frac1M+\frac{M^{1/\delta}}{B}\right)
                     \ll l H^{-1/4},
$$
pues $1/\delta<3$ y $B\gg H/\log H$. Sumar sobre las fibras da (3).

## 3. Estados a tiempo K desde todos los inicios

Fijemos K y $H\le K$. Desde un resto entero en el instante $K-H$ usar
$$
          R_i=2R_{i-1}-i\epsilon_i,\qquad \epsilon_i\in\{0,1\}
$$
durante H pasos, sin imponer aún ninguna otra restricción. Los valores posibles de $R_K$ están en
$$
                    O(2^H H^{-1/4})                               \tag{4}
$$
clases módulo $2^H$. Vale también para los restos multiplicados por cualquier q impar fijo, con entero inicial escalado y término sustraído $qi\epsilon_i$. La constante es uniforme en q.

En efecto sea d un residuo uniforme módulo $2^H$. Una sola fibra basta. Para cada h contar en $Z_h$ las palabras de h bits tales que
$$
                   d+q\sum_{a<h}(K-a)2^a\epsilon_{K-a}
                    \equiv0\pmod{2^h}.
$$
La media es uno. Cada palabra tiene dos prolongaciones en un paso y cada prolongación exige exactamente uno de los dos bits siguientes de d, luego hay martingala. Desde una historia de z palabras válidas, al prolongar por r bits la nueva congruencia, dividida por $2^h$, es la de §1 con $t$ allí sustituido por r, $A=K-h$ y los $b_i$ iguales a los cocientes anteriores. El residuo u es el opuesto de los r nuevos bits de d interpretados como entero. Tomando $r=r(v_2(z))$, (2) da $m(A,r)>v_2(z)$, lo que por (1) prohíbe la constancia. Así (3) prueba (4), pues la recursión fuerza la congruencia final para $d=R_K$ en la escala correspondiente.

En particular, a tiempo $K=N+\lceil\log_2(N+2)\rceil$ todas las trayectorias diádicas desde todos los restos enteros iniciales entre 0 y $N+2$ en el instante N que siguen siendo válidas ocupan sólo $O(N/(\log N)^{1/4})$ estados, pues $0\le R_K\le K+2$ y aplicamos (4) con $H=K-N$. Esto incluye las trayectorias que empiezan en $n\le N$ representando $n/2^n$ con términos posteriores a n. En valor absoluto en las coordenadas de Yu las trayectorias que se han reunido permanecen reunidas si se sigue por las ramas interiores. Esta cota no garantiza que se encuentren dos trayectorias determinadas.

## 4. Unión de tiempos de elección entre todas las trayectorias

Usar las definiciones de [ramas §§1–2](ramas.md), con q positivo impar y c fijo. En este caso d ya no varía. Lo aleatorio es K uniforme módulo $2^H$. Contar palabras **impares** W de h bits con
$$
                  qKW-qS(W)+c\equiv0\pmod{2^h}.
$$
Dividirlas en fibras según sus t bits bajos, idénticos dentro de cada fibra en todos los niveles $h\ge t$. El número de palabras válidas en cada fibra es martingala porque cada nueva palabra determina una única clase compatible para K. La suma de medias es $1/2$.

Para una historia hasta h, y los r siguientes bits de K interpretados como entero u, la condición de extensión de una palabra válida es
$$
       b_i+q\sum_{a<r}(K-h-a)2^a y_a\equiv -qW u\pmod{2^r},
$$
como en [ramas (4)](ramas.md). Aquí K a la izquierda es el representante de la historia de h bits. El término cruzado desaparece porque $h\ge t\ge r$. El multiplicador $-qW$ es impar y **común a toda la fibra** módulo $2^r$. Por ello el miembro derecho recorre los residuos por la misma permutación para todas esas palabras. Volvemos a estar en §1, y (1) y (2) dan la no constancia requerida por (3).

Queda una proporción $O((2q+1)H^{-1/4})$ de clases para las elecciones, y $O(H^{-1/4})$ para los últimos índices. Como al final de [ramas §5](ramas.md), hay por tanto
$$
                        O(X/(\log X)^{1/4})
$$
posibles últimos índices hasta X de **todas** las soluciones de la pregunta finita del 261. No se deduce la existencia o ausencia de una solución para un n concreto.

## 5. Una lista de inicios de densidad cero suficiente para la pregunta universal

Existe un conjunto computable B de enteros positivos con
$$
                  \#(B\cap[1,X])\ll X/(\log X)^{1/4}
$$
tal que la pregunta finita para todo n equivale a la pregunta finita sólo para $n\in B$. Más precisamente, si existe un primer contraejemplo, éste pertenece a B. La definición no necesita conocer ninguna continuación más allá de un corte lineal en n.

Incluir 1, 2 y 3. Para cada potencia de dos $N\ge4$, considerar todos los $N\le n<2N$ y usar $K=2N+\lceil\log_2(2N+2)\rceil$. Para cada n ejecutar hasta K la prueba del teorema A de [Yu](https://zenodo.org/records/25107538/files/main.pdf). Comenzar con el estado firmado $s_n=n-2$ y guardar el conjunto de estados interiores aún disponibles. Si ya se entró por alguna rama en el extremo inferior, el n está resuelto y se retira. Las ramas que entraron en el extremo superior tampoco pueden dar una solución finita y se omiten. Como comprueba Yu, el conjunto interior a tiempo K es no vacío y tiene la forma $\{s\}$ o $\{s,-s\}$. En efecto, desde cualquier valor interior no nulo la continuación interior es única, desde cero se obtienen opuestos y la regla es compatible con la negación.

Por cada conjunto interior distinto entre los n no resueltos tomar el **menor** n para B. La continuación finita depende sólo del conjunto y K, pues todos los índices futuros superan todos los del prefijo y ya se busca una representación por términos posteriores a n. Para $n\ge3$ ninguno de éstos basta por sí solo. Así el primer n sin solución sería el menor de su clase y habría sido elegido.

El número de conjuntos es a lo sumo el doble del número de estados firmados distintos, y este último coincide con el número de restos ordinarios en su unión porque $s_K=2R_K-(K+2)$. En el instante $2N$ todas las trayectorias tienen restos enteros. Aplicar §3 con escala $2N$ da $O(N/(\log N)^{1/4})$ representantes en el bloque. Sumar sobre las potencias de dos, contando trivialmente hasta $\sqrt X$, prueba la cota global. En particular se puede construir la lista hasta X con $O(X^2)$ pasos elementales en enteros de $O(\log X)$ bits, usando una tabla por estado y tipo de conjunto. Esta reducción no prueba que la lista sea finita ni que sus miembros admitan solución.

La [lectura sobre las fibras](../review-261-fibras.md) permite reducir el coste de la selección a $O(X^2/(\log X)^{1/4})$ operaciones en el mismo modelo. Fusionar al terminar cada paso como en [barrido](barrido.md), conservando además el inicio menor para cada tipo de cada magnitud. Se descartan las clases resueltas a medida que aparecen y se añaden los nuevos inicios al llegar a su turno. En el instante i, usar (4) con $H=\lceil\log_2(i+2)\rceil$ para los inicios anteriores o iguales a $i-H$ y contar aparte a lo sumo H inicios más recientes. Por tanto hay $O(i/(\log i)^{1/4})$ estados que atender. Mezclar las dos mitades ordenadas cuesta tiempo lineal en su cardinal y sumar sobre las escalas hasta X da la cota.
