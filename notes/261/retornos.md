# Un retorno casi mínimo obliga a esperar

30 de diciembre UTC. [Comparación](frontera.md). Usar logaritmos en base dos en esta nota. Sea $x=p/(q2^v)$, q impar positivo, y considerar una rama de representación por los términos $j2^{-j}$. Llamamos visita a un índice donde se puede elegir el dígito. Dadas tres visitas $K<U<V$ con $K\ge v$, escribir
$$
                       d=U-K,\qquad d'=V-U,\qquad L=\log U .
$$
Se permiten otras visitas intercaladas.

**Proposición.** Para todo q y todo entero $m\ge1$ fijo existe una constante $C=C(q,m)$ de modo que para U grande
$$
   d\le(1+1/m)L-\log L-C
      \quad\Longrightarrow\quad
   d'\ge(m+1)L-m\log L-C .                                      \tag{1}
$$
Así, si en una sucesión de triples de visitas a denominador impar fijo se tiene $d=(1+o(1))L$, entonces $d'/L\to\infty$. Ni los numeradores ni las trayectorias tienen que ser iguales en la sucesión.

El argumento parte de la ecuación de transición de [Yu, apéndice A](https://zenodo.org/records/25107538/files/main.pdf) y del salto de bloque de [Yu, cota superlineal](https://zenodo.org/records/24701458/files/ext_erdosproblems_261_ii_sc_ext2.pdf). El último trabajo resuelve la espera para otro final tras el bloque de Borwein y Loring, con una cota más fuerte en ese caso. En general la fase puede moverse por racionales interiores en cada salto y hay que distinguir las dos expansiones en los saltos diádicos.

## 1. La escala del segundo índice

Si (1) falla para toda elección de C tomamos una sucesión de contraejemplos con $C\to\infty$, $U\to\infty$. En toda la demostración los símbolos de orden se refieren a esta sucesión y pueden depender de q y m. Usar el resto
$$
               R_j=2^j\left(x-\sum_{i\le j}i\epsilon_i2^{-i}\right)
                          \in[0,j+2].
$$
Los $qR_j$ son enteros para $j\ge v$. Para escribir la transición hasta U complementar todos los dígitos si hace falta para usar el uno en K, de modo que $qR_K=c$ sea entero en $[1,2q]$. Cero queda excluido por la visita posterior. Usar el uno en U, incluso cambiando allí de rama si hace falta, y llamar b al valor resultante de $qR_U$ entre cero y $2q$. La palabra binaria desde $K+1$ hasta U es un entero impar Y, leído con el último dígito como bit bajo. Definir
$$
 S(Y)=\sum_{a=0}^{d-1}a2^a\epsilon_{U-a},\quad
 A=qY,\quad D=qS(Y)-b,\quad B=2^d.
$$
La identidad del resto da
$$
             AU=cB+D,\qquad -2A\le D\le dA.                       \tag{2}
$$
En particular $d\ge L-O_q(1)$ y $A\asymp_q B/U$ pues $d\le2L$.
Con $H=Ad$ las dos violaciones simultáneas dan
$$
       H^m=o(U),\qquad 2^{\max(0,d'-md)}H^m=o(U).                \tag{3}
$$
En efecto $H\ll_q 2^{d-L}L$ y en la primera estimación se gana $2^{-mC}$, en la segunda para $d'>md$ se gana $2^{-C}$. En particular $A H^m=o(B)$.

Volver ahora a la rama que realmente llega a V. Complementarla si es preciso para tener
$$
                     1/q\le R_U\le2.
$$
Ni b ni c se recalculan, pues (2) ya es una igualdad numérica para U.

## 2. El momento de una palabra próxima a una fase racional

Para una palabra $W=\sum_{j=1}^d w_j2^{d-j}$ usar
$$
        M_d(W)=\sum_{j=1}^d j w_j2^{d-j}.
$$
Sea $\alpha$ un elemento de una lista fija finita de racionales en $[0,1]$. Sea $G=W-B\alpha$ con $|G|=o(B)$. Elegir la expansión binaria de $\alpha$ por el lado de W. Para un diádico usar la terminante si $G\ge0$ y la que acaba en unos si $G<0$. Para uno sólo ocurre la segunda posibilidad. Sea
$$
          F=\sum_{j\ge1} j a_j2^{-j}
$$
para esa expansión $\alpha=\sum a_j2^{-j}$. Hay sólo un número finito de posibles F y son racionales por periodicidad final. Se tiene para algún $0\le l\le d$
$$
             M_d(W)-BF=lG+O(|G|+1).                              \tag{4}
$$
En efecto, elegir la menor r con $2^r>Q(|G|+1)$ para Q una cota de los denominadores. Entonces $r\le d$ y W, completada con ceros, tiene los mismos $l=d-r$ primeros dígitos que la expansión elegida. Si la fase no es borde de esa malla, está a distancia al menos $1/(Q2^l)$ de cualquier borde. Si lo es, se eligió el lado correcto. Restar l de los pesos j del momento cuesta exactamente lG en la diferencia y el resto se acota por $2^{r+1}$ usando los sufijos.

## 3. Saltos completos

Sea $h_i=A R_{U+id}$. Cada $h_i$ es entero por ser A múltiplo de q. Un salto por una palabra W de d bits cumple
$$
 h_{i+1}=B(h_i-cW)-(D+iH)W-A M_d(W),\qquad
 0\le h_{i+1}\le cB+D+(i+1)H+2A.                                \tag{5}
$$
La cota superior es $cB+O_m(H)$ para $i<m$.

**Primer salto.** Como $0<h_0\le2A$, en (5) con $i=0$ se tiene $W=O(A)$ por $D\ge-2A$ y $M_d\ge0$. Además $M_d(W)\ge(d-\log W)W$ si W es positivo. Por (3), $A^2d=o(B)$, luego $d-\log W$ tiende a infinito. Resulta
$$
          h_1=B(h_0-cW)+E_1,\qquad
          -O(AH)\le E_1\le0,
$$
con desigualdad estricta a derecha si $W>0$. Así $h_0-cW$ es entero en $[1,c]$ pues cero exigiría $W>0$ y entonces $h_1<0$. Sólo hay una W posible. Escribir $\alpha_1=(h_0-cW)/c\in[1/c,1]$. De esta forma $h_1=cB\alpha_1+E_1$ con una lista fija finita de posibles fases.

**Inducción.** Después de i saltos, para $1\le i\le m$, obtenemos unicidad de todas las palabras usadas y
$$
     h_i=cB\alpha_i+E_i,\qquad
     0\le\alpha_i\le1,\qquad |E_i|\ll A H^i=o(B),                 \tag{6}
$$
con $\alpha_i$ en una lista fija finita de racionales. Para $i\ge2$ se obtiene además $|E_i|\gg H^i$. Los signos de $E_i$ alternan desde $E_2>0$.

Sea $1\le i<m$ y tomar cualquier siguiente palabra admisible W. Escribir $G=W-B\alpha_i$. Al dividir (5) por B,
$$
     cG=E_i-(D+iH)W/B-A M_d(W)/B-h_{i+1}/B.                       \tag{7}
$$
Por $0\le W/B<1$ y $0\le M_d(W)/B\le2$ se tiene $|G|\ll AH^i=o(B)$. Si $i=1$, entonces $W/B=\alpha_1+o(1)\ge1/c-o(1)$, $D+H\ge H-2A$, $E_1\le0$. Por tanto $G<0$ y $|G|\gg H$. Para $i\ge2$, el término $E_i$ de magnitud $\gg H^i$ domina el resto de tamaño $O(H)$. En ambos casos $|G|\gg H^i$ y el signo es el mismo para todas las W admisibles.

Usar (4) para $\alpha_i$. El valor F también es el mismo para todas estas W por la elección de lado. Ahora definir
$$
 c\alpha_{i+1}= h_i-cW-(D+iH)\alpha_i-AF,\qquad
 E_{i+1}=-(D+iH)G-A(M_d(W)-BF).
$$
Entonces $h_{i+1}=cB\alpha_{i+1}+E_{i+1}$ y por (4)
$$
             E_{i+1}=-(D+iH+Al)G+O(A(|G|+1)).
$$
El coeficiente $D+iH+Al$ está entre $H-2A$ y $(i+2)H$. Luego $|E_{i+1}|\asymp H|G|$, con las dos cotas de (6) y el signo opuesto al de G. En particular $H=o(|E_{i+1}|)$ y $E_{i+1}=o(B)$.

La nueva fase tiene denominador acotado independientemente de U, por su fórmula y las listas finitas anteriores. Por (5) pertenece a $[0,1]$ para U grande. Si $E_{i+1}>0$ queda excluida la fase uno por el margen $O(H)$ en (5), y si $E_{i+1}<0$ queda excluida la fase cero. Cambiar W cambia la fase en un entero no nulo, ya que F es común. Sólo es admisible una W y se completa la inducción.

## 4. Último tramo

La unicidad hasta $U+md$ excluye toda visita en ese tramo porque una visita permitiría completar al menos dos palabras distintas. Queda $t=d'-md>0$, con $t=O_m(L)$ por la violación de (1). Para cualquier palabra admisible W de t dígitos desde el último salto se tiene
$$
      A R_V=cB(2^t\alpha_m-W)+
              2^tE_m-(D+mH)W-A M_t(W).
$$
La suma de los tres últimos términos es $O(2^tAH^m)=o(B)$ por (3). El resto escalado está entre cero y $cB+O_m(H)$. De nuevo la fase $2^t\alpha_m-W$ tiene denominador acotado, así que pertenece a $[0,1]$.

Para $m\ge2$ el término $2^tE_m$ domina los otros dos de tamaño $O_m(2^t H)$ y supera también el margen $O_m(H)$ en valor absoluto. Como antes queda descartado el mismo extremo para toda W. Para $m=1$, $E_1\le0$ y la fase cero exigiría $W=2^t\alpha_1>0$, lo que haría estrictamente negativo el resto porque $D+H>0$. En todos los casos sólo es posible una W, incompatible con la visita en V. Queda demostrada (1).

## 5. Límites

La constante en (1) no se mantiene uniforme al crecer m. Si las separaciones son proporcionales a la escala de visita, la hipótesis no tiene por qué darse nunca. El resultado impide un tipo de construcción de reencuentros por traslaciones de bloques casi mínimos y no implica finitud de las visitas ni produce una expansión racional de multiplicidad continua.

## 6. Una cantidad creciente de saltos

Con la notación de arriba, suponer $d=(1+o(1))L$, siempre a q fijo. Definamos $\log^*L$ como el número de logaritmos sucesivos en base dos necesarios para bajar hasta uno o menos. Se tiene
$$
 d'\ \ge\ (1-o(1))L\min\left\{\log^*L,\,
                               \frac{L}{d-L+2\log L}\right\}.        \tag{8}
$$
Si c es potencia de dos, en particular **en toda trayectoria diádica**, se puede quitar la primera restricción:
$$
                  d'\ \ge\ (1-o(1))\frac{L^2}{d-L+2\log L}.          \tag{9}
$$
En este último caso absorber c en B y sustituir el tamaño d del salto por $d+\log c$, un cambio acotado. En lo que sigue d en las fórmulas de los saltos designa el tamaño tras ese cambio, pero el enunciado conserva el d original. En (2) la nueva c vale uno, $D$ sigue entre $-2A$ y $dA$ y $A\asymp_q 2^{d-L}$. No se modifica el punto de arranque en U ni el resto inicial. En ambos casos $A=2^{o(L)}$.

### 6.1. Control de las fases

En el caso general poner $Q_1=100q$, $Q_{i+1}=2^{5Q_i}$. Si la fase $\alpha_i$ tiene denominador a lo sumo $Q_i$, cada expansión usada es periódica tras a lo sumo $Q_i$ dígitos con periodo de longitud a lo sumo $Q_i$, por la división binaria o directamente en los diádicos. La suma F tiene denominador a lo sumo $2^{3Q_i}$, por sumar la serie geométrica y su primer momento. La fórmula de $\alpha_{i+1}$ limita entonces su denominador por $2q Q_i2^{3Q_i}\le Q_{i+1}$. Si $c=1$, las fases son cero o uno por inducción ya que F vale cero o dos para los extremos considerados en (4). En este caso tomar $Q_i=1$ para todo i.

Para un entero $m=m(U)\ge1$ suponer
$$
        m\le d,\qquad Q_m\le d^{1/4},\qquad
                  (1000mH)^m\le U/d^2.                           \tag{10}
$$
Afirmamos que los m saltos completos de §3 siguen dando unicidad. No se necesita el tramo parcial de §4. En el primer salto las cotas allí probadas son uniformes porque $H=2^{o(L)}$ y $c\le 2q$. En concreto $W\le4A$ y $|E_1|\le 8AH$, $\alpha_1\ge 1/c$.

### 6.2. Inducción uniforme

Para abreviar poner $P_i=A(1000mH)^i$. En (6) usar $|E_i|\le P_i$ y, para $i\ge2$, $|E_i|\ge(H/C_q)^i$ con $C_q=1000q^2$. Se tiene
$$
         P_i\le AU/d^2=O_q(B/d^2)
$$
por (2) y (10). En (7) se usa $0\le M_d/B\le 2$ y $h_{i+1}/B\le c+1$ para U grande, pues $mH=2^{o(L)}$. Queda
$$
       |cG-E_i|\le (i+1)H+2A+c+1,\qquad |G|\le2P_i .
$$
Para $i=1$, $W/B\ge 1/(2c)$ por esta última cota y resulta $G\le-H/(4c^2)$, pues $D+H\ge H/2$ y $E_1\le0$. Para $2\le i<m$ el primer lado permite $|G|\ge |E_i|/(2c)$ con el mismo signo que $E_i$. En efecto $(i+1)H/(H/C_q)^i=o(1)$ uniformemente, como se ve por el cociente de términos sucesivos desde dos.

Aplicar (4) con error a lo sumo $4Q_i(|G|+1)$ por la elección de r allí. Es válida porque $Q_i(|G|+1)<B$ para U grande. El error tras multiplicar por A es $o(H|G|)$ uniformemente pues $Q_i/d\le d^{-3/4}$. Por ello
$$
          H |G|/2\le |E_{i+1}|\le (i+3)H|G|
$$
con signo opuesto al de G. Se siguen las cotas de inducción, pues en el paso inicial $H^2/(8c^2)\ge(H/C_q)^2$ y en los demás el crecimiento es por un factor al menos $H/(4c)$. Los extremos incompatibles por signo siguen excluidos porque $(i+2)H+2A=o((H/C_q)^{i+1})$ uniformemente para $i\ge1$. Las fases fuera de $[0,1]$ están separadas por al menos $1/Q_m$, mayor que la perturbación $O_q(d^{-2})$. El argumento de unicidad se mantiene. Esto prueba $d'>md$ bajo (10).

### 6.3. Elegir m

Tomar la parte entera de
$$
              \frac{L-2\log d}{\log(1000dH)}
$$
y en el caso general reducirla si es necesario al máximo i con $Q_i\le d^{1/4}$. El valor anterior a la posible reducción tiende a infinito, es menor que d y es equivalente a $L/(d-L+2\log L)$, pues $\log A=d-L+O_q(1)$ y $d\sim L$. Se satisface (10).

La segunda restricción permite al menos $\log^*L-O_q(1)$ saltos. En efecto, para $T_0=1$, $T_{j+1}=2^{T_j}$, elegir b con $5Q_1+3\le T_b$. Por inducción $5Q_i+3\le T_{b+i-1}$, pues $5\cdot 2^u+3\le 2^{u+3}$ para $u\ge0$. Y $T_{\log^*L-2}<\log L\le d^{1/4}$ finalmente. Esto prueba (8) y (9).

## 7. Otras soluciones tras cualquier solución casi mínima

Sea $t_n=n2^{-n}$. Considerar una sucesión de n que tiende a infinito, con una solución finita
$$
               t_n=\sum_{j\in S}t_j,\quad n<\min S,\quad
               U=\max S,\quad d=U-n=(1+o(1))\log n.
$$
Entonces para n grande es la única solución que acaba en U o antes, y todas las demás soluciones se obtienen sustituyendo $t_U$ por una suma finita de términos posteriores. Toda sustitución así obtenida con último término V satisface, escribiendo $L=\log U$,
$$
                  V-U\ge (1-o(1))\frac{L^2}{d-L+2\log L}.
$$
No se exige que la cantidad de términos omitidos entre n y U sea acotada. Por comparación con la suma de la cola se necesita siempre $d\ge\log(U+2)-1$.

La visita en K igual a n es la alternativa de tomar directamente el término inicial frente a seguir por el cero. Se tiene $v\le n$ y, tras complementar como en §1, $c=2$. El paso U también es una visita, pues en una solución finita se puede omitir el término final y dejar un resto U que admite alguna continuación infinita. Estos son los únicos instantes de elección entre n y U en esa rama. Si hubiera uno intermedio J, después de cada visita el resto o su complemento no supera dos. Hasta h pasos después esa coordenada no supera $2^{h+1}$. Para decidir el dígito a distancia h se necesita, antes de hacerlo, que ambas coordenadas sean al menos la mitad del nuevo índice. Por tanto cada salto entre visitas requiere al menos $\log n-1$ posiciones. Los dos saltos hasta J y desde allí hasta U no caben.

En consecuencia otra solución propia está obligada a coincidir hasta $U-1$, pues los dígitos iniciales hasta n son cero para toda solución propia cuando $n\ge3$. Para diferir debe omitir U, y su continuación es por tanto una solución propia en U. Recíprocamente toda tal sustitución sirve. En esta nueva rama se sigue teniendo la visita en U, y el índice final V es una visita por la misma razón de antes. Se aplica (9) a $n,U,V$. La posibilidad $K=v$ está incluida porque la integridad de $qR_j$ se usa sólo desde el propio K, después de decidir ese dígito.
