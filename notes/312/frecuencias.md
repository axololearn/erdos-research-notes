# Contar por escala en el tamiz de curvas

30 de diciembre de 2026 UTC. [Antecedentes y fuentes](frontera.md). Se usa expresamente el argumento de [Cinna Davis para el tamiz de curvas](https://itsdavis.com/solved-conjectures/results/erdos-312-unit-fractions/curve-sieve/) y su numeración. No se pretende sustituir por una demostración autónoma los pasos de geometría de sus §§2–4. Lo que cambia es el parámetro de conteo, el uso de una proyección distinta en cada grupo, las cotas de grados para cortar y el recuento real.

## 1. Lema

Sean $x\ge L>0$, $D=x/L\to\infty$, $u=\log D$, con
$$
                     L\ge C\sqrt D\,u
$$
para una constante absoluta suficientemente grande. Fijemos $k=\lceil\sqrt D\rceil$. Dados T primos distintos $p\ge e^L$, con
$$
                C_0 D^{3/2}u^5\le T\le D^2,                       \tag{1}
$$
$C_0$ absoluto suficientemente grande, hay a lo sumo $\exp(O(ku))$ enteros $0\le h\le e^{3x}$ cuyos residuos centrados satisfacen $|r_p(h)|\le D^3$ para al menos $(1-1/(4k))T$ de los primos. El subconjunto puede depender de h.

La selección de columnas de Davis §1 se aplica sin cambios esenciales. Se agregan h como columnas manteniendo rango afín pleno de las filas de residuos y quedándose con los primos que pasan todas las pruebas elegidas. En j dimensiones una ecuación entera de un hiperplano que contenga una subfamilia propia de rango afín menor que j puede elegirse de altura $\exp(O(ku))$ por menores. Su evaluación sobre el vector de enteros elegidos tiene valor absoluto $\le e^{4x}$ y sobre cada fila es menor en valor absoluto que $e^L$, aumentando C. Por tanto, si se mantiene el rango, todo hiperplano contiene como máximo $5D$ filas contadas con etiquetas primas. En efecto, más etiquetas forzarían primero la anulación exacta en los enteros y luego en cada fila por divisibilidad.

Si se detiene antes de k, cada candidato es función afín de las columnas elegidas sobre sus filas comunes. Estas conservan el rango anterior por la cota para hiperplanos y la pérdida acumulada de a lo sumo $T/4$. Se especifica la función mediante $j+1$ índices y los nuevos valores allí. Dos candidatos con la misma función son congruentes en al menos $T/2$ primos, luego coinciden por (1). Esto da la cota pedida. Supongamos pues que se llega a k, con al menos $3T/4$ filas.

## 2. Cambiar la dimensión según la multiplicidad

Agrupar vectores distintos de residuos por la multiplicidad en $[w,2w)$ con w potencia de dos. Se tiene $w\le5D$. Poner $E=D/w$. Para una familia V de puntos denotar por $h_V(t)$ el rango de evaluar polinomios de grado total a lo sumo t. Sobre cada grupo se tiene
$$
                     h_V(t)\le16 Et,\quad 1\le t\le C_1\sqrt D.     \tag{2}
$$
Aquí $C_1$ se fija antes de C y puede ser cualquier constante. En efecto el producto de las etiquetas de una fila divide la diferencia entre cada monomio evaluado en los enteros y en la fila. En un menor de tamaño $b=\lceil10Et\rceil$ de la matriz entera de los cocientes, el valor absoluto está acotado como en Davis §2 por
$$
                (1+b e^{3xt})(\sqrt b D^{3t} e^{-wL})^b<1.
$$
Basta $3tu+\tfrac12\log b\le L/3$ y $bwL\ge10xt$. La matriz de monomios sólo recupera a lo sumo una unidad de rango.

Para $16E<k$ el grupo completo está en un hiperplano por (2), lo que cuesta $5D$ etiquetas. En los demás grupos usar la dimensión $a=\lceil\sqrt E\rceil\le k$. Proyectar linealmente sobre a coordenadas, conservando las primeras $a-1$ y tomando una combinación entera de las k para la última. Puede tomarse con coeficientes entre cero y $2T^2+2$ de manera que no se identifiquen dos puntos del grupo y que tenga rango a. Basta evitar un hiperplano por pareja y el hiperplano donde se anula el último coeficiente. Cada uno ocupa a lo sumo una fracción $1/(2T^2+3)$ de la caja de elecciones. Los puntos resultantes están en la caja $[-D^9,D^9]^a$ para D grande. El rango en (2) no crece y todo hiperplano en la proyección sigue costando a lo sumo $5D$ etiquetas. Se mantiene la notación V para la proyección.

## 3. Grado total de los cortes

Poner $d=\lceil C_1\sqrt E\rceil$, tomando si hace falta $2C_1$ como constante en (2). Aquí $E\ge k/16\to\infty$. Sea $Z_j$ el lugar base de los polinomios de grado $\le j$ que se anulan sobre V, y $Z=Z_d$.

Davis §§2–3 da $h_Z(6d)\ll Ed$ y que las componentes de dimensión al menos dos de Z se contienen en un solo hiperplano P. Para lo primero $16Ed<\binom{d+3}{3}$ si $C_1$ es grande. Para lo segundo, de no caber en P, la cota de Davis (4) y la suma sobre componentes que aumentan el espacio afín generado darían $h_Z(d)\gg a d^2$, imposible ya con $C_1$ absoluto grande pues $a d/E\ge C_1$.

Para aplicar la interpolación se requiere una intersección de $a-1$ ecuaciones de grado total $O(d)$ de dimensión a lo sumo uno fuera de P. Se consigue incluso con este d. En efecto,
$$
 \dim Z_8\le j=\lceil C_2 E^{1/8}\rceil,\qquad
 \dim Z_b\le3,\qquad b=\lceil C_2 E^{1/3}\rceil .
$$
Si hay m coordenadas algebraicamente independientes, sus monomios aportan al menos $\binom{t+m}m$ al rango en grado t. Aplicar con t igual a 8 y b, usando (2), basta con $C_2$ absoluto grande. Tomar sucesivamente $a-j$ ecuaciones de grado a lo sumo ocho, $j-3$ de grado a lo sumo b y dos de grado a lo sumo d. Todas se anulan en V, evitando cada vez las componentes actuales no contenidas en el lugar base correspondiente, como en Davis §3. El coste inicial $8a+jb$ es $O(\sqrt E)$ porque $1/8+1/3<1/2$. La suma de grados es $\le 3d$ con $C_1$ suficientemente grande.

Por Davis §4, los puntos aislados de Z fuera de P son $O(Ed)$, el grado m de la unión reducida de curvas fuera de P es $O(E)$ y la suma de sus géneros y la cantidad de puntos singulares de la unión son $O(Ed)$. Añadiendo una última ecuación de grado d que corte las componentes no contenidas en Z, los puntos aislados relevantes admiten interpolación en grado $4d$. Para el grado de las curvas se añade en cambio un hiperplano general y sus m puntos admiten la misma interpolación. Entre los grados $4d$ y $6d$ la función de Hilbert de la unión de curvas crece por tanto a razón de al menos m por paso. Esto basta para el argumento de normalización de Davis (5)–(6), con $4d$ en lugar de $3d$.

## 4. Coste real y suma

Las componentes de dimensión afín generada menor que $a/2$ se agrupan en $O(1+m/a)$ familias contenidas cada una en un hiperplano, como en Davis §5. Para una componente real restante de grado $m_i$ y género $g_i$ contar sus puntos enteros lisos en la caja por el mismo método, con $r=\lceil100u\rceil$ funciones entre uno y las coordenadas, independientes pues $a\gg D^{1/4}$. Hay dos economías.

1. Al cortar en los polos, ceros de la diferencial del parámetro, de las derivadas no nulas hasta orden r, de los wronskianos iniciales y en las fronteras de la caja de las r funciones, bastan $O(r^3(m_i+g_i))$ cortes. Como en Davis, para todos los derivados de orden l el mismo divisor polar mayorante tiene grado $O((l+1)(m_i+g_i))$. Se toma el divisor inicial en el infinito, añadiendo en cada paso el divisor reducido del infinito y los ceros de la diferencial, y además el divisor de ceros de la diferencial con multiplicidades. En el determinante se paga este divisor sólo una vez por fila, pues cada producto usa un elemento de cada orden. El coste de un wronskiano es así $O(r^2(m_i+g_i))$.
2. En cada arco liso, usar los $O(u)$ intervalos diádicos a distancia entre y y $2y$ del extremo más próximo, dejando aparte las zonas de distancia menor que uno que cuestan cuatro puntos. Cada derivada de orden j, $1\le j<r$, vale en módulo a lo sumo $D^9(4j/y)^j$ por las diferencias de paso $y/(2j)$ y la monotonía. Pero las **diferencias divididas** de ese orden pagan además $1/j!$, por lo que cuestan $\le D^9(4e/y)^j$. Por tanto basta subdividir cada intervalo en un número absoluto de subintervalos de longitud $\le y/100$. Si hubiera r puntos enteros distintos en uno, el determinante de evaluación sería entero no nulo por los wronskianos iniciales (Davis §5), mientras que por Newton tendría módulo
$$
                 \le r!\,D^{9r}(4e/100)^{r(r-1)/2}<1.
$$

Así hay $O((m_i+g_i)u^5)$ puntos. Las componentes no reales sólo contribuyen en intersecciones singulares. Sumando los cargos por grupo incluyendo P, los puntos aislados, los singulares y el factor de multiplicidad inferior a $2w$, se pagan
$$
          O(D(1+E/a)+wEd\,u^5)=O(D\sqrt E\,u^5)
$$
etiquetas en cada grupo grande en E. En los grupos con $16E<k$ se pagaban $5D$ por grupo. La serie de $w^{-1/2}$ converge en las potencias de dos, de modo que en total resultan $O(D^{3/2}u^5)$ etiquetas, contradiciendo $3T/4$ para $C_0$ grande. Queda probado el lema.

## 5. Variante de la revisión con una potencia menos

Según [la revisión de esta nota](../review-312-tamiz.md) basta
$$
                   C_0 D^{3/2}u^4\le T\le D^2.                     \tag{3}
$$
Todos los argumentos excepto el coste real de §4 son los mismos. En la curva normalizada real cortar primero en los ceros y polos del diferencial del parámetro, los puntos del infinito, las fronteras de la caja en las r coordenadas elegidas y los ceros de derivadas no idénticamente nulas de **los dos órdenes** $r-1,r$ exclusivamente. Esto cuesta $O(r^2(m_i+g_i))$ y en cada arco se tiene signo y monotonía de la derivada de orden $l=r-1$.

Para un punto del tramo de distancia entre y y $2y$ al extremo más próximo, la derivada de orden l dividida por su factorial tiene módulo $\le D^9(8e/y)^l$ incluso en el intervalo de radio $y/2$ alrededor del punto, por el argumento de diferencias de §4. El polinomio de Taylor de grado $l-1$ en el punto, sobre ese intervalo, tiene entonces norma uniforme $\le D^9(1+(4e)^l)$ por el resto de Taylor. Al reescalar a $[-1,1]$ todos los coeficientes cuestan a lo sumo $D^9 C_3^r$ para cierta constante absoluta. Basta expandir en polinomios de Chebyshev, cuyos coeficientes de la expansión se acotan por dos veces la norma uniforme por ortogonalidad trigonométrica y cuyos coeficientes monomiales tienen norma de suma a lo sumo $3^j$ para grado j por recurrencia.

Así, para los órdenes $0\le j\le r-1$ se acotan las derivadas divididas por $D^9 C_4^r y^{-j}$ con $C_4$ absoluto. Partir los intervalos diádicos en un número absoluto de partes de longitud $\le y/C_5$ tal que
$$
                r! D^{9r} C_4^{r^2} C_5^{-r(r-1)/2}<1.
$$
Como $r\ge100\log D$, basta $C_5$ absoluto grande. Hasta aquí el coste es $O(r^3(m_i+g_i))$ intervalos incluyendo la división diádica. Sólo **ahora** añadir los cortes de los wronskianos iniciales, otros $O(r^3(m_i+g_i))$ en total. Las cotas de derivadas en los intervalos anteriores se conservan en los nuevos. El mismo determinante contradice la presencia de r puntos enteros en cualquiera de ellos. Sumando los costes, incluyendo los cortes aparte, el resultado real es $O((m_i+g_i)u^4)$, lo que da (3).
