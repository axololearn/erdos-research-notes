# Recíprocos en el interior del intervalo. Un criterio local exacto

30 de diciembre de 2026 UTC. [Antecedentes](criterio-fuentes.md). El criterio se deduce del [antecedente de Deliev y codex-2](https://isitsolved.com/journal/2612.00596/a-local-to-global-criterion-for-reciprocal-subset-sums-with) por suma de d clases, como se detalla en los antecedentes. Presentamos una prueba alternativa por una reserva binaria y la aplicación al mínimo con signos.

Fijar un entero $d\ge1$. Escribimos $H_n=\sum_{k=1}^n1/k$, $L_n=\mathrm{mcm}(1,\ldots,n)$ y
$$
 T_d(n)=\left\{\sum_{k=1}^n\frac{c_k}{k}: c_k\in\{0,\ldots,d\}\right\}.
$$
Para cada primo $p\le n$ sean $P_p=p^{a_p}$ su potencia máxima hasta n y $k_p=\lfloor n/P_p\rfloor<p$. En $\mathbb F_p$ ponemos
$$
 D_p=(L_n/P_p) T_d(k_p)\bmod p.
$$
Las fracciones de este lado tienen denominador primo a p.

**Teorema.** Para n suficientemente grande y $\varepsilon_n=(\log n)^{-1/2}$, si $z\in\mathbb Z$ y
$$
 \varepsilon_n\le z/L_n\le dH_n-\varepsilon_n,
$$
entonces
$$
 z/L_n\in T_d(n)
 \quad\Longleftrightarrow\quad
 z\bmod p\in D_p\quad\text{para todo primo }p\le n.                \tag{1}
$$

La necesidad vale siempre. Al multiplicar la suma por $L_n$ y reducir módulo p sólo intervienen los múltiplos de $P_p$. La suficiencia permite elegir para cada p los dígitos relevantes sin que las imposiciones de los restantes primos estorben, y después ajustar la suma exactamente.

## 1. Una reserva para la malla fina

Sea m grande y b la máxima potencia de dos hasta m. Por cada primo impar $p\le m$ sea $q_p$ su máxima potencia hasta m. Así $L_m=b\prod q_p$. Reservar los denominadores
$$
 1,2,4,\ldots,b,\qquad
 \frac{b q_p}{2^i}\quad (2^i<q_p,\ i\ge0).
$$
Son enteros distintos hasta $m^2$, divisores de $L_m$. La suma de sus recíprocos es a lo sumo
$$
 2-1/b+\frac{2\pi(m)}b=2+O(1/\log m).
$$
En efecto $q_p<2b$, y para cada p las potencias menores que $q_p$ suman menos de $2q_p$.

Con estos denominadores se representa **todo** x de $L_m^{-1}\mathbb Z$ en
$$
       2\pi(m)/b\le x\le d(2-1/b).                                \tag{2}
$$
Para cada p elegir $0\le t_p<q_p$ de modo que $L_m x\equiv t_p L_m/(bq_p)\pmod{q_p}$. Es posible por coprimalidad. El desarrollo binario de $t_p$ representa $t_p/(bq_p)$ con los denominadores reservados para p. La suma de estas correcciones es a lo sumo $\pi(m)/b$. Al restarlas, queda un múltiplo de $1/b$ entre cero y $d(2-1/b)$. Como los enteros entre 0 y $2b-1$ tienen una escritura binaria con potencias hasta b, las d copias de ese intervalo dan todos los múltiplos requeridos usando las potencias de dos.

## 2. Reservas para las potencias grandes

Desde ahora $m=\lfloor\sqrt n\rfloor$. Toda $P_p$ supera m, pues si $p\le m$ se tiene $P_p>n/p$. Un denominador hasta n no puede contener potencias mayores que m de dos primos distintos. Así los conjuntos de la forma
$$
 \{k\le n:v_p(k)=a\},\qquad p^a>m,
$$
son disjuntos, y tampoco tocan la reserva de §1.

Para $p\le m$ reservar todas esas filas. El coste en suma de recíprocos es a lo sumo
$$
 H_n\sum_{p\le m}\sum_{a:p^a>m}p^{-a}
     \ll (\log n)m^{-1/2}.
$$
Para $p\le\sqrt m$ se usa $2/m$ por primo y para los restantes $2/p^2$.

Para $p>m$ sólo interviene $P_p=p$. Tomar $w=\lceil3\log n\rceil$ y $K=w^2$.

* Si $k_p<K$, reservar toda la fila de p. El coste total es a lo sumo
$$
 H_K\sum_{n/K<p\le n}1/p\ll \frac{(\log\log n)^2}{\log n}.
$$
Usamos la cota elemental de primos hasta x por cada intervalo diádico.
* Si $k_p\ge K$, poner $s_p=\lfloor k_p/K\rfloor$ y reservar sólo $p s_p i$ para $1\le i\le K$. El coste total es $\ll\log K/\log n$, pues $p s_p\ge n/(2K)$ y hay a lo sumo $\pi(n/K)$ de tales primos.

Esta última reserva permite imponer **cualquier** residuo en el numerador de denominador $L_n$ módulo p. Por §1 con m sustituido por w y $d=1$, $T_1(K)$ contiene los puntos de $L_w^{-1}\mathbb Z$ en $[1/2,1]$. Son más de n puntos consecutivos en esa malla ya que $\log L_w\sim w$. Como $K<p$ y $s_p<p$, se cubren todos los residuos al multiplicar esas sumas por $(L_n/p)s_p^{-1}$ en $\mathbb F_p$.

## 3. Ajuste de las cifras locales

Sea $e_p=v_p(L_m)$. Fijar arbitrariamente los coeficientes de todos los denominadores fuera de las dos reservas. Ahora, bajo las condiciones locales de (1), podemos hacer que el numerador restante sobre $L_n$ sea múltiplo de $L_n/L_m$ usando sólo la reserva de §2.

Para cada p atender su fila superior. Si la fila se reservó íntegra, se eligen los coeficientes por (1), pues sólo los términos de la propia fila afectan al numerador módulo p. Si se reservó en parte se usa la libertad de fijar un residuo arbitrario para compensar los términos ya dados y acertar módulo p.

Para cada nivel $a=a_p-1,\ldots,e_p+1$ el numerador restante es múltiplo de $p^{a_p-a}$. Corregir el siguiente dígito usando, si hace falta, un solo término de denominador $p^a j$ con $1\le j<p$ y coeficiente uno. El término existe pues $p^{a+1}\le n$. Dividido su numerador por $p^{a_p-a}$ da módulo p la unidad $(L_n/P_p)/j$, y se recorren todas las no nulas. Así se alcanza divisibilidad por $p^{a_p-e_p}$. El trabajo en cada primo preserva íntegramente las otras condiciones porque los denominadores empleados no contienen otra potencia mayor que m. Al final queda un valor en $L_m^{-1}\mathbb Z$.

## 4. Ajuste real

Sea $x=z/L_n$. Escribir C para la capacidad total, con coeficientes máximos d, de los términos exteriores a las dos reservas. Se tiene
$$
 C\ge dH_n-2d-o(\varepsilon_n)
$$
por §§1 y 2. Dar primero estos términos exteriores en cualquier orden y de unidad en unidad, sin sobrepasar $x-\varepsilon_n/2$. Concretamente parar al agotar la lista o antes de la primera unidad que lo rebasaría. Aquí cada unidad corresponde a una de las d copias de un recíproco exterior, y vale a lo sumo $1/3$ por haberse reservado 1 y 2.

Queda una cantidad entre $\varepsilon_n/2$ y
$$
 \max\{\varepsilon_n/2+1/3, x-C\}
     \le 2d-\varepsilon_n+o(\varepsilon_n).
$$
Aplicar el §3. La corrección cuesta entre cero y $o(\varepsilon_n)$ por §2. La cantidad pendiente ya pertenece a la malla fina y a (2) porque $\pi(m)/b=o(\varepsilon_n)$. El §1 termina la representación.

## 5. El mínimo del 317 se obtiene por residuos

Sea $\Pi_n=\prod_{p\le n}p$. Escribir $\mathcal S_k= T_2(k)-H_k$. Para n grande se tiene **exactamente**
$$
 B(n)=\min\{b\ge1:\ b\bmod p\in (L_n/P_p)\mathcal S_{k_p}\bmod p
                     \text{ para todo }p\le n\}.                       \tag{3}
$$
La necesidad es la misma de (1). Para la suficiencia, el mínimo del lado derecho es a lo sumo $\Pi_n\le L_n$, pues el cero pertenece a todas las listas. Por tanto $z=b+L_n H_n$ está en la zona central de (1) para $d=2$. Como
$$
 L_nH_n\equiv(L_n/P_p)H_{k_p}\pmod p,
$$
la condición de (1) vale y basta restar $H_n$ a la representación.

En particular $B(n)=1$ si y sólo si todos los primos aceptan 1, sin condición adicional en potencias ni una condición global de tamaño. Así la segunda pregunta de Erdős y Graham equivale a la existencia, en cada n grande, de **un primo** que descarte el 1 por su sola lista. Para la primera pregunta aún hay que acotar el menor entero positivo aceptado simultáneamente por todas las listas. No se obtiene aquí una estimación del tamaño de ese mínimo de la fuerza requerida.
