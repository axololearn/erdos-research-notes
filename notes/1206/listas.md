# Una lista de filtros para cada distancia entre escalas

30 de diciembre de 2026. [Antecedentes](frontera.md).

**Candidato.** Se puede elegir un solo conjunto A de enteros cuyos cubos formen una sucesión de Sidon y tal que para todo x grande
$$
               |A\cap[x,2x)|\ge x^{8/9}(\log x)^{-1/3-o(1)}.      \tag{1}
$$
A continuación se da la selección preliminar. El cierre por hipergrafos se detalla en [la aplicación](aplicacion.md).

## 1. Capas y objetivo

Usar las capas
$$
       X_j=2^{j/2},\qquad I_j=[X_j,1.01X_j)\cap\mathbb N .
$$
Cada intervalo de duplicación grande contiene una capa. En cualquier colisión $a^3+d^3=b^3+c^3$, $a<b<c<d$, con las cuatro raíces en estas capas, los índices son $i\le k\le j=j$, pues $d/c<2^{1/3}$. Si $k=j$ necesariamente $i=j$ por $a^3\ge(2-1.01^3)X_j^3$.

Se construirán subconjuntos de las capas para todos los índices suficientemente grandes y números $0<q_j\le1$, $1/q_j\le\exp(O(\log j(\log\log j)^5))$, con las propiedades siguientes. En ellas $h=j-k$, $X=X_j$, $Y=X_k$ y $L=\log J$ para el diádico $J\le j<2J$.

1. En cada capa quedan $\ge q_j X_j j^{-o(1)}$ elementos, incluso si se había fijado de antemano una mitad arbitraria de cada capa y sólo se trabaja dentro de ella.
2. En las colisiones entre supervivientes con $0\le h\le .01j$ vale
$$
              k-i\le h/10.                                        \tag{2}
$$
3. Si $0\le h\le L^2$, se tiene $i=k$ y el número para cada k,j es
$$
       \le q_k^2 q_j^2 Y^{4/3}\,j^{2+o(1)} .                      \tag{3}
$$
Los errores de exponente son uniformes. Además se podrá exigir $k-i\le .00005j$ siempre que $a\ge X^{.2}$.

## 2. Máscaras

Para cada J suficientemente grande escribir
$$
 M=\lceil L^{2000}\rceil,\quad c_*=(\log L)^{1/4},\quad
 t=\lceil c_*\sqrt M\rceil,\quad p=t/M,\quad \rho=e^{-7c_*^2},\qquad
 P=K=\lceil(\log L)^2\rceil.
$$
En cada capa superior j la etiqueta es una pareja formada por su residuo módulo P y un entero entre 1 y K que se podrá elegir al final. Las familias de etiquetas se consideran distintas para J distintos.

Para cada potencia de dos $L^{20}\le r\le .02J$, dividir los enteros $[r,2r)$ en bandas consecutivas de ancho $w=\lfloor r/100\rfloor$ salvo quizá la última. Análogamente dividir $[J,2J)$ en grupos de ancho w. Usar cada pareja de grupo G y banda H. Sus índices inferiores son los $k=j-h$ para $j\in G,h\in H$. Poner
$$
        s=\min G-\max H-w,\qquad
        A_s=2^{-3s/2}.
$$
Para cada índice inferior se cumple $r/200\le k-s\le .03r$. Para cada j del grupo, $r\le j-s\le 2.1r$ y $s\ge .95j$.

Para cada pareja G,H y cada etiqueta tomar, independientemente de las otras máscaras, una variable $\alpha$ uniforme en $[A_s,2A_s]$ y un conjunto S de t casillas uniformes de $\mathbb Z/M$, independiente de $\alpha$, con el condicionamiento de §3. La prueba C en los índices superiores de G con esa etiqueta exige
$$
                     v(n):=\lfloor M\{\alpha n^3\}\rfloor\in S .
$$
La prueba B en los índices inferiores, para **todas** las etiquetas, exige
$$
              v(n)+e\notin S-S \qquad (-3\le e\le 3).
$$
Si $h\ge 2L^{20}$ y $h\le .01j$, hay una banda H que lo contiene. Si $i<s-\log_2 M-10$, entonces $\alpha a^3<1/M$, y las pruebas C de c,d implican que b falla la correspondiente B pues $b^3=d^3-c^3+a^3$. Luego $k-i\le .03r+\log_2 M+10\le h/10$.

Una capa j tiene $O(L)$ pruebas C por elección de etiqueta. Como inferior tiene $O(LPK)$ pruebas B, pues la alcanzan sólo $O(1)$ diádicos, $O(1)$ bandas por potencia y $O(1)$ grupos por banda. Sean $q_j^C,q_j^B$ los productos respectivos de p y de $\rho$, cada prueba con los parámetros de su propio diádico. Tomar $q_j=q_j^Cq_j^B$, que cumple la cota inferior anunciada.

## 3. Ley de B

Antes de condicionar, para m fijo y v distintos cuyas $7m$ traslaciones indicadas en B son distintas hasta signo y ninguna se anula al duplicar, la probabilidad conjunta es
$$
                \rho^m(1+O_m(M^{-1/3})).                       \tag{4}
$$
En efecto, S debe ser independiente en el grafo simple regular de diferencias prohibidas, de grado $d=14m$. Tras i extracciones sin reemplazo sin conflicto hay a lo sumo di lugares prohibidos. La pérdida respecto de di se acota por el total de vecinos comunes sobre pares elegidos, cuya esperanza **sin condicionar** es $O_m(i^2/M)$ por doble conteo. Para la probabilidad de éxito hasta i se sigue
$$
       P_{i+1}=(1-di/(M-i))P_i+O_m(i^2/M^2).
$$
El error aditivo acumulado es $O_m(t^3/M^2)$ y el producto vale $\exp(-dt(t-1)/(2M)+O_m(t^3/M^2))$. Esto da (4) pues $c_*$ y $\rho^{-1}$ son $M^{o(1)}$.

En particular la proporción de casillas que pasarían B tiene media $\rho(1+O(M^{-1/3}))$ y varianza $O(\rho^2 M^{-1/3})$, aplicando (4) para uno y dos lugares y admitiendo $O(M)$ pares excepcionales. Condicionar cada S a que la proporción sea al menos $\rho(1-M^{-1/16})$. Por Chebyshev el coste es probabilidad $O(M^{-1/5})$ descartada. Así la cota superior en (4) subsiste con error relativo $O_m(M^{-1/5})$. Para exigir en C la inclusión de u casillas distintas basta la cota superior $p^u(1+O(M^{-1/5}))$, por muestreo sin reemplazo.

## 4. Población

Para una capa l alcanzada por una de estas máscaras y un subconjunto fijo de tamaño $N\ge X_l\exp(-L^3)$, salvo con probabilidad $\le\exp(-L^{10})$ en $\alpha$, la proporción que cae en cada casilla difiere de $1/M$ en $\le M^{-3}$. En efecto para cada frecuencia entera no nula la media cuadrática de la suma exponencial normalizada es
$$
        \ll N^{-1}+(\log X_l)/(N A_s X_l^2),
$$
por integración y la separación de los cubos de la capa. Aquí $A_sX_l^3\ge2^{.007 L^{20}}$. Usar Chebyshev con umbral $M^{-4}$ para frecuencias hasta $M^5$, unión y Erdős–Turán.

Aplicar esto secuencialmente en cada capa a las pruebas B, condicionando por las anteriores de esa capa. Los factores de retención son al menos $\rho(1-2M^{-1/16})$ y su producto al menos $(1-o(1))q_l^B$, por lo que N se mantiene en rango. La probabilidad de fallo es sumable sobre las capas. La misma conclusión vale para las C de una etiqueta fija con factor total $\ge(1-o(1))q_l^C$, dada la población tras B. De hecho todas las B de un intervalo de $O(L^3)$ capas son independientes de todas las C de éste, por la separación de superiores e inferiores de cada máscara. Las estimaciones valen partiendo de cualquier cuarto fijo de cada capa, permitiendo así podas previas deterministas.

## 5. Descarte de relaciones adicionales dentro de una capa

Poner
$$
             D=\lceil L^{3/2}\rceil,\qquad T=2^{-D}.
$$
En cada capa, **después** de las elecciones de etiquetas, se puede retener una proporción $j^{-o(1)}$ de cualquier conjunto dado de raíces de forma que, si $a,b,c,d$ pertenecen a lo retenido y satisfacen la colisión en esa misma capa, entonces se cumple una de las dos condiciones siguientes.

* $b-a\le 10 T X_j$.
* Para todo par de enteros $(u,v)\ne(0,0)$ con $|u|,|v|\le 2M$ se tiene
$$
      |u(b^3-a^3)+v(c^3-a^3)|>T^2 X_j^3.                       \tag{5}
$$

Usar la construcción clásica de Behrend. Tomar $t=\lfloor\sqrt D\rfloor$, $B=\lfloor 2^{D/t}\rfloor$, $Q=B^t$, de modo que $1/(2T)\le Q\le1/T$ finalmente. Usar vectores de t dígitos en base B, cada uno entre cero y $\lfloor B/(100M)\rfloor$. Conservar una esfera de norma euclídea al cuadrado común que reúna la mayor cantidad de vectores, perdiendo un factor a lo sumo $1+tB^2$. Con los enteros z de esos vectores formar la unión U de arcos centrados en $z/Q$ y radio $1/(100 M Q)$. Su medida es al menos
$$
        \exp(-O(t\log M+\log B+\log t))=j^{-o(1)} .
$$
Exigir $n^3/(10X_j^3)+\beta\bmod1\in U$, eligiendo por promedio una traslación β que conserve esa proporción del conjunto dado.

Si falla (5), al multiplicar por Q se obtiene
$$
                u(z_b-z_a)+v(z_c-z_a)\equiv 0\pmod Q
$$
porque el error total es a lo sumo $QT^2/10+8/100<1$. No hay acarreo en los dígitos de la combinación, de modo que cada dígito satisface la relación entera. Así dos de los tres vectores coinciden, pues una recta corta una esfera en a lo sumo dos puntos. Si coinciden $z_b,z_c$ esto da sólo cercanía de b y c. Usamos entonces también la identidad
$$
                  z_d-z_c=z_b-z_a
$$
dígito a dígito por el mismo redondeo. Si $z_b=z_c$ se tiene por tanto $2z_b=z_a+z_d$ y los tres vectores coinciden. En todos los casos resulta $z_a=z_b$ o $z_a=z_c$. La fracción de cubo antes de la traslación ocupa un intervalo de longitud menor que $1/2$, por lo que la cercanía en el círculo da $b-a\le10 T X_j$ sin vuelta. Queda probado el descarte.

## 6. Coste de las colisiones próximas bajo B

Considerar únicamente $h\le L^2$, $i=k$, posibilidad que quedará asegurada en §9. Por [corto](corto.md) con $U=1$ y tope $1.01Y$ sobre b, el número por k,j antes de toda prueba es
$$
                     \le E_0=C Y^{4/3}j^2 .
$$
Como poda previa por cada par k,j retirar los vértices de sus capas l que intervienen en más de $j^5 E_0/X_l$ de esas aristas. Se retiran $\ll X_l/j^5$ vértices por par y sólo $O(l^2)$ pares afectan a l. El coste es despreciable.

Prescindir en el conteo aleatorio de las colisiones con $b-a\le 10 T Y$, usando $T=2^{-\lceil L^{3/2}\rceil}$ del **índice superior**. Aun sin filtros su número es $O(E_0 T^{2/3})$ por corto, absorbible en (3) dado el tamaño de $q_l$. Cuando $k=j$, contar sólo las que satisfacen (5) desde ahora, pues por §5 las demás no contribuirán en la selección final. Así en todas las aristas contadas la diferencia entre dos cubos distintos es al menos
$$
                      \Delta=X^3\,2^{-L^4}.
$$
Para dos capas usar $d^3-c^3=b^3-a^3$, $Y\ge X2^{-L^2/2}$ y el hueco entre capas. Para una sola, usar (5) y la misma identidad.

Para el número Z de aristas así restringidas que pasan todas las B pertinentes, para cada entero fijo m positivo se tiene
$$
           \mathbb E Z^m\le (1+o(1))\big(E_0 (q_k^B q_j^B)^2\big)^m .
$$
En efecto las m-tuplas ordenadas en que entre dos aristas hay cubos a distancia menor que $\Delta$ cuestan a lo sumo
$$
 O_m\left(E_0^{m-1}\sum_{l\in\{j,k\}}(1+\Delta/X_l^2)\,j^5 E_0/X_l\right)
       \ll_m E_0^m\,2^{-L^4+O(L^2)}.
$$
Fijar las otras aristas y usar la poda previa en las raíces cercanas de la restante. Es despreciable incluso sin pruebas.

En las demás tuplas, en cada prueba B las casillas de las raíces afectadas cumplen la hipótesis de (4) salvo probabilidad $O_m(1/M)$ en $\alpha$. De fallar, una diferencia o suma de dos cubos, incluidos los dobles, multiplicada por $\alpha$ estaría a distancia $O(1/M)$ de un entero. Tales frecuencias tienen módulo al menos $\Delta$ y $A_s\Delta\gg1$ en cualquiera de las máscaras usadas. Por tanto la prueba con u raíces cuesta $\le\rho^u(1+O_m(M^{-1/5}))$. Multiplicando da lo afirmado.

Para todo $\eta>0$ fijo, por Markov con $m>5/\eta$, salvo sucesos de probabilidad sumable sobre k,j resulta
$$
                      Z\le j^\eta E_0(q_k^B q_j^B)^2.               \tag{6}
$$

## 7. Coste tras C

Para k,j como antes, condicionar únicamente por las pruebas B de un intervalo local de $O(L^3)$ capas que contenga ambas. Fijar las opciones de etiquetas de k,j, idénticas si $k=j$. Para una de las Z aristas de (6), la probabilidad de que sus raíces pasen las pruebas C es
$$
                       \le (q_k^C q_j^C)^2 j^{o(1)} .                \tag{7}
$$
Cada máscara concreta se usa para dos o cuatro raíces. La probabilidad de que se identifiquen dos de las casillas es $O(1/M)$ por el argumento de §6. Para dos raíces el coste de la prueba es a lo sumo
$p^2(1+O(M^{-1/5}))+O(p/M)$.

En las de cuatro raíces la probabilidad de que **todas** caigan en una casilla es $O(M^{-2})$. En ese caso
$$
       \|\alpha(b^3-a^3)\|,\ \|\alpha(c^3-a^3)\|\le1/M.
$$
Para $k=j$ tenemos (5). Si $k<j$ y hay una prueba compartida, ambas capas tienen el mismo J y $j-k\ge P$. Por tanto $(c^3-a^3)/(b^3-a^3)>4M$ finalmente, pues $P/\log M\to\infty$. En ambos casos toda combinación entera no trivial de estas dos frecuencias con coeficientes de módulo $\le 2M$ tiene módulo $\ge\Delta$. Mayorar ambos indicadores por múltiplos absolutos de
$$
 \left|N^{-1}\sum_{0\le l<N}e^{2\pi i l x}\right|^2,\qquad N=\lfloor M/4\rfloor .
$$
El producto tiene coeficientes positivos de suma uno. Su término constante es $1/N^2$ y la integral normalizada de los demás cuesta $O(1/(A_s\Delta))=o(M^{-2})$.

Así para cuatro raíces la probabilidad de pasar es a lo sumo
$$
   (1+O(M^{-1/5}))p^4+O(p^2/M+p/M^2)=p^4(1+o(1)),
$$
porque $p\sqrt M\ge c_*\to\infty$. El producto sobre $O(L)$ pruebas independientes da (7).

## 8. Elección coherente

En cada diádico J dividir las capas en tramos consecutivos de longitudes entre $\lceil L^3\rceil$ y $2\lceil L^3\rceil$ fusionando el último resto. En un tramo se elegirá un único entero $\ell\in[1,K]$ para la segunda coordenada de las etiquetas de todas sus capas. Cada par de §6 es interno a un tramo o cruza a uno adyacente, incluso en las fronteras diádicas. Para cada tramo, o pareja de tramos adyacentes, condicionar por sus datos B solamente.

Fijar $\eta>0$. Suponer que localmente se cumplen las cotas de población para B de §4 y las de (6) que afectan a los pares que se examinan. Una elección concreta en un tramo es mala si falla la población tras C de §4 en alguna de sus capas, o en algún par interno el total de aristas de §6 que tras B pasan también C excede
$$
                       j^{3\eta} E_0 (q_j q_k)^2.
$$
Para una pareja de tramos declarar mala una combinación si excede ese límite en algún par que cruza. En ambos casos la probabilidad condicional de fallo es $\le J^{-\eta}$ finalmente, por (6),(7), Markov y unión sobre $O(L^6)$ pares o capas, tomando J del primer tramo.

Las elecciones internas para distintos $\ell$ dependen de datos C disjuntos. Por tanto la probabilidad de más de $K/8$ malas es $\le 2^K J^{-\eta K/8}$. En una pareja con K y K' opciones, si más de $KK'/8$ combinaciones son malas hay al menos $\lfloor\min(K,K')/32\rfloor$ combinaciones malas cuyos conjuntos de enteros usados son mutuamente disjuntos. En efecto escoger una descarta a lo sumo $2(K+K')$ combinaciones. Entre las escogidas hay independencia de los datos C, incluso para tramos en el mismo diádico. La cota por unión sobre a lo sumo $2^{KK'}$ posibilidades sigue siendo sumable sobre los tramos. Esto acota la probabilidad de fallo simultáneo con B localmente buena, sin condicionar por las B de otros tramos.

Por Borel–Cantelli, casi seguramente para todo $\eta=1/m$, m entero positivo, finalmente las dos fracciones malas son a lo sumo $1/8$. Se puede elegir en cada tramo un umbral de exponente que tienda a cero, usando la misma sucesión en los enlaces salientes y retrasando cada descenso hasta que estén garantizadas ambas cotas en la cola. Excluir las opciones malas internas y también las que tienen más de la mitad de continuaciones malas. Eso excluye a lo sumo $1/8+1/4$ de las opciones. Elegir hacia delante a partir de un primer tramo suficientemente alto, siempre entre las continuaciones buenas que no estén excluidas. Así queda garantizada (3) para las aristas contadas, con el sumando de §6 para las muy cortas. Ya se habían aplicado todas las pruebas B, cualquiera que fuese la elección. El paso determinista desde las cotas de fracciones malas a la función de elección infinita está [comprobado en Lean](lean.md).

## 9. Índices cortos

Una vez fijas todas las pruebas anteriores, añadir las siguientes. Para cada J dividir sus índices en grupos G consecutivos de ancho $W=\lceil L^{21}\rceil$, salvo quizá el último. Por cada G, para todas las capas de índices entre $\min G-3W$ y $\max G$ exigir
$$
                   \|\alpha n^3-1/2\|<1/12 ,
$$
con una sola $\alpha$ uniforme en $[A_s,2A_s]$, $s=\min G-4W$, independiente por grupo. Cada capa tiene $O(1)$ pruebas, aun contando diádicos vecinos. En cada paso se conserva al menos un décimo de cualquier subconjunto fijo de tamaño en el rango de §4, salvo probabilidad sumable por el mismo argumento (ahora $A_s X_l^3\ge2^{1.5W}$). Aplicar secuencialmente por capa como en §4. Si $h<2L^{20}$, usando el grupo de j pasan las tres raíces b,c,d, luego $\|\alpha a^3\|\ge1/4$ y $i\ge s-4$. En particular $k-i\le 6W$.

Añadir en cada índice l las pruebas
$$
 \|\alpha_1 n^3+\beta_1-f(l)\|<(\log l)^{-25},
 \qquad
 \|\alpha_2 n^3+\beta_2-(\log l)/8\|<10^{-7},
 \qquad
 f(x)=\int_3^x(\log u)^{-23}\,du .
$$
Los cuatro parámetros son comunes, uniformes independientes en el círculo. Por independencia dos a dos entre raíces distintas (mapa lineal sobreyectivo de toros), Chebyshev y suma de probabilidades, se conserva simultáneamente en toda la cola al menos la mitad de la proporción esperada. En una colisión con $h<2L^{20}$, al restar las fases de la primera prueba, $|f(k)-f(i)|\le 5L^{-25}$ pues esta diferencia es $O(L^{-2})$ y no hay vuelta. Un solo paso es mayor, por lo que $i=k$. En cualquier colisión con $a\ge X^{.2}$ se tiene $i\ge j/6$, así que por la segunda prueba, sin vuelta, $\log(k/i)\le 32\cdot10^{-7}$. Esto implica la última afirmación de §1.

Finalmente aplicar §5 a la población retenida. Todas las colisiones que quedan fueron incluidas en la cuenta de §§6–8 o en las muy cortas de §6 cuando $h\le L^2$. Las pruebas extra sólo han costado $j^{-o(1)}$ en población. Quedan demostradas las propiedades de §1.
