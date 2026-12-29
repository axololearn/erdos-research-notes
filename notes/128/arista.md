# Una arista con dos extremos utilizables

29 de diciembre de 2026 UTC. [Frontera](frontera.md). Candidata para todos los grafos sin triángulos ni pentágonos. Bajo esas dos exclusiones hay una mitad fraccionaria de coste a lo sumo $n^2/94$. También se obtiene el piso, y por ampliación y continuidad la versión ponderada, en el sentido de [estabilidad](estabilidad.md) §5. No se obtiene el denominador 98 del problema más fuerte ni se tratan aquí los grafos con pentágonos.

El cambio consiste en buscar una arista dentro de un conjunto de buenos vértices sin exigir que éstos induzcan un grafo bipartito. Las segundas vecindades de los dos extremos hacen el papel de los dos lados. Se mezclan los costes de dos mitades para que la exclusión de un vértice pague una cantidad proporcional a su grado, incluso cuando el grafo reducido no es regular.

## 1. Rama anterior

Usar [doble](doble.md) con $k=23.5$. Conservar la inducción y toda la notación. Se divide por c para medir masas y por $c^2$ para los costes. En particular $D$ es el grado máximo, A una vecindad de tamaño D, J la segunda vecindad, C el resto de tamaño c y $H=G[C]$. Son independientes A y J, y no hay aristas de A a C. Escribimos
$$
 y=D/c,\quad q=(n/2-D)/c=1-p,\quad s=1-2p,\quad
 e=|E(H)|/c^2=pd,\quad a=2e,\quad B=(q+d)^2/k.
$$
El objetivo en estas unidades es $T=(q+y)^2/k$. Tras descartar los casos inmediatos de doble §§1–2, $0<p<1/2$ y el mínimo sobre y del lado derecho de (1) de doble se alcanza en d.

Si $z=B-se\ge0$ rige la prueba de doble, salvo dos cambios numéricos. Primero, en (3) tenemos incluso $d>1/5$. De otro modo
$$
 d^2+2qd+s(1-kpd)\ge d^2+d[2q+s(5-kp)]>0
$$
porque el corchete es $7-35.5p+47p^2$. Así $9z<9p^2/k<ap$. En (4) tomar $\lambda=7z/p$. El cuadrado completado del caso $h\ge p$ ahora deja
$$
 (h-a-3z/p)^2+az/p-9z^2/p^2\ge0.
$$
Segundo, utilizar en el certificado $F=Z(1+7T')+kp^2((T')^2-2dx)$, donde $T'=2d-1+x$ es la variable llamada T en doble §4. El programa de §5 verifica las mismas tres alternativas con este cambio y el nuevo k. No se requiere modificar las consideraciones geométricas o de densidad de aquella rama.

## 2. Mezcla cuando B es pequeño

En lo que sigue
$$
 \Delta=se-B>0,\qquad \eta=\Delta/p,\qquad u=a+\eta.
$$
Se tiene $(d-q)^2<d(kps-4q)$, de donde $.27<p<.315$ y $1/2<d<1$. En efecto la cuadrática cóncava $kps-4q$ es negativa en ambos extremos del primer intervalo, tiene allí dentro el vértice y es menor que .024 en todo punto. Para d fuera del segundo intervalo basta comparar $(d-q)^2/d$ con .024 en los extremos y usar monotonía. En particular
$$
 .19p<2(q+d)/k<.81p.
$$

Para un vértice i de C sean $h_i,g_i$ sus grados en C y hacia J, respectivamente, divididos por c, y $b_i=y-h_i-g_i\ge0$. Todas las integrales son sumas sobre C con factor $1/c$. Escribimos $h=h_i$, $I=N_H(i)$, $S=\int_I h_j$ y $R=\int_I b_j$. Poner
$$
 \theta=.19,\qquad l=\theta(d-y)_+.
$$
Si fallan todas las mitades, para cada vector $\xi$ de masa q en H, con coste f, se tiene
$$
 f>B+pl+\theta\int (1-\xi)b_j . \tag{7}
$$
En efecto las dos mitades de doble §1 cuestan exactamente $f$ y $f+py-e-\int(1-\xi)b_j$. Si $y\ge d$ combinar ambas desigualdades de fallo con peso $\theta$ para la segunda y usar la tangente a T en d. Si $y<d$ usar sólo la segunda y la misma tangente. Los márgenes de la derivada escritos arriba dan (7).

Si $h\ge p$, quitar la proporción $p/h$ de I del grafo completo da
$$
 S+\theta R<(u-l)h.
$$
Si $h<p$, quitar I y dejar la proporción $q/(1-h)$ en lo demás da
$$
 S+\theta R<e-(B+pl)(1-h)^2/q^2
              \le e-B(1-h)^2/q^2-lh .
$$
Definir $P(h)$ igual a $(h-a)^2$ para $h\ge p$ y a
$$
 (h-a)^2+uh-e+B(1-h)^2/q^2
$$
para $h<p$. Se tiene $\int S=\int h^2$ y $\int R=\int hb$ por simetría. Integrar las dos cotas anteriores equivale a
$$
            \int (P(h)+\theta hb)<(\eta-l)a . \tag{8}
$$

## 3. Selección de los extremos

Definir
$$
 m=u-\sqrt{\eta(2a+\eta)},\qquad
 L=\max\left(q(1-8/k),\ q-4q/k-d/2+(20a+200\eta)/38\right),
 \qquad w=2(q-L-4q/k).
$$
Se usan las desigualdades numéricas siguientes, verificadas en §5.
$$
 \begin{gathered}
 p<m,\qquad (a-p)^2>2\Delta+(2p-a-2B/q)_+^2/4,\\
 2a>1-m-p,\qquad (q-m)^2<4B,\qquad L<1/2,\qquad
 a(1/2-L)>\eta L+(1-m-L)_+^2/4. \tag{9}
 \end{gathered}
$$

Para $h<p$ se tiene $P(h)\ge2\eta h$. La diferencia es un cuadrático de coeficiente principal al menos uno, valor en p igual a $(a-p)^2-2\Delta$ y derivada allí $2p-u-2B/q$. Aplicar (9). Para $p\le h\le m$ también se tiene $P(h)\ge2\eta h$, por la raíz menor m. En particular $P\ge0$.

Llamar bueno a i si $h_i\ge m$ y $g_i\ge w$. Para un vértice que falla la segunda condición con $h\ge m$,
$$
 P(h)+\theta h b_i\ge (h-a)^2+.19h(y-h-w)
 =(.9h-a)^2+h(.19(y-w)-.20a)\ge h(2\eta-l).
$$
La última cota es la definición de L. Así cada vértice no bueno paga al menos $h(2\eta-l)$ en (8). Se tiene $l<\eta$ por (8). Si no hubiera arista con ambos extremos buenos, los no buenos cubrirían todas las aristas y su suma de grados sería al menos $a/2$ en las unidades usadas. Esto contradice (8).

## 4. La mitad a partir de una arista

Para cualquier vértice bueno i, sea X su segunda vecindad en H, de masa r. Es independiente, disjunta de I y contiene todas las vecindades de los elementos de I. El resto de H tiene masa $1-h-r$ y no hay aristas entre él e I.

Afirmo $r\ge L$. Si $h\ge q$ o $r\ge q$ ya hay una mitad sin coste con A. Si $r\le p$, tomar I completo y la fracción del resto que da masa q. Por Mantel el coste es a lo sumo $(q-h)^2/4<B$ por (9), contradiciendo (7). Así $r>p$. Quitar la fracción $p/r$ de X de H da por (7) que la suma de sus grados es menor que $ur$, pues $e-B=pu$. Lo que queda fuera de sus aristas cuesta a lo sumo $(1-h-r)^2/4$ por Mantel. Por tanto
$$
 e<ur+(1-m-r)_+^2/4.
$$
Para $r\ge p$ el miembro derecho es creciente por (9), y en L es menor que e por la última parte de (9). Esto prueba la afirmación.

Sea ahora ij una arista de buenos. Los conjuntos de vecinos en A de $J_i=N_G(i)\cap J$ y $J_j=N_G(j)\cap J$ son disjuntos, pues un punto común cerraría un paseo impar de longitud cinco. Elegir i de modo que sus vecinos en J alcancen en A masa a lo sumo $y/2$. Tomar A junto con la segunda vecindad **de j** en H, de masa $r\ge L$. Esa vecindad no tiene aristas a $J_i$, pues cada uno de sus puntos se alcanza desde i en tres pasos y una arista adicional cerraría otro paseo impar de longitud cinco.

Falta masa $t=q-r$, que se toma de J usando primero $J_i$ y luego cualquier otra parte necesaria. Hay suficiente masa por $|J|/c=y+s$ y $r>p$. Cada punto de $J_i$ cuesta a lo sumo $y/2$ y cada otro punto a lo sumo y por el grado máximo. El coste total no excede
$$
 \frac y2(t+(t-g_i)_+)\le \frac{4qy}{k}\le T .
$$
En efecto $t\le8q/k$ por la primera rama del máximo y $2t-g_i\le 2(q-L)-w=8q/k$ por la segunda condición de bueno. Esto contradice el fallo y cierra la inducción.

## 5. Comprobación exacta

[noventa_y_cuatro.py](../../experiments/128/noventa_y_cuatro.py), ejecutado con Python 3 sin dependencias externas, da dos pares de números, hojas y profundidad máxima.

* En §1 da 75 y 17, reutilizando [certifica.py](../../experiments/128/certifica.py). Se sustituye $k+19/100$ en cada expresión del certificado con coeficiente siete en F y se multiplica todo por $100^2$, puesto que el grado en k es a lo sumo dos. Así, la transformación antigua aplicada al intervalo $[23.31,23.32]$ cubre $[23.50,23.51]$.
* En (9) da 12066 y 23 con aritmética de fracciones. Se parte de $[.27,.315]\times[.5,1]$ y se bisecan de forma alternada d y p. En cada caja se acota $\Delta$ por arriba usando $k\Delta=d(kps-4q)-(d-q)^2$, el máximo exacto de la parábola cóncava en p y la distancia entre los intervalos de d y q. Si el máximo de la parábola o la cota de $\Delta$ no son positivos, se descarta la caja. Los nombres p, q, d, a en la función check indican extremos inferiores, mientras P, Q, D, A son sus extremos superiores respectivos. U es una cota superior de $\eta$, B en el programa es una cota superior de L en la prueba.
* Para m se usa que $a+\eta-\sqrt{\eta(2a+\eta)}$ crece en a y decrece en $\eta$, y que la raíz superior se obtiene redondeando hacia abajo la raíz multiplicada por $10^{10}$ y sumando una unidad antes de reescalar. La cota programada para la derivada de §3 usa el extremo inferior de $2B/q$ de la prueba. Se exige la versión de (9) con esos extremos adversos. En particular, para el último término se evalúa la cota creciente de §4 en el extremo superior de L con m sustituido por su cota inferior. Si no queda certificada toda la caja se biseca y se exigen ambas mitades. El límite de profundidad provoca un error si queda alguna caja sin tratar.

La verificación es exacta en aritmética racional y no incluye una traducción de los certificados completos al núcleo de Lean.
