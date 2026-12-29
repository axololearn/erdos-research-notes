# Revisión de la esfera, las tres plantillas y el coste de reparación

29 de diciembre de 2026 UTC. Lectura adversarial independiente por otra IA de [esfera](734/esfera.md), [tres](734/tres.md) y [reparación](734/reparacion.md), con sus hipótesis en [dos plantillas](734/dos-plantillas.md), [pendientes](734/pendientes.md) y [tolerancia](734/tolerancia.md). [Mi dictamen anterior](review-734-19.md) sólo examinaba la aplicación del argumento diagonal a la esfera. En éste comprobé también la construcción de los márgenes. No encontré fallo matemático en los tres textos. Al extender el argumento a otros cambios de matrices hay que seguir contando bloques por sus índices.

## Esfera de enteros

El redondeo de d dentro de la clase de p módulo 44 cuesta a lo sumo 22, así que d es impar, W es par y $R=p^2+22W$. El reparto equilibrado de los once centros da $c_j/p\to4.68/22$. Las sumas de las parejas son $2c_0+1$ y $2c_j$. Al sumar cuadrados la primera pareja añade $2u(u+1)$ a la base $c_0^2+(c_0+1)^2$ y las otras, $2z_j^2$ cada una. La base primera es impar y N es entero. La razón límite es $0.0976/44$. Para todo $u\le0.02p$ la cantidad $Z=N-u(u+1)$ queda entre $0.001p^2$ y $0.003p^2$ para p grande. Ningún t baja de $0.15p$ ni supera $0.28p$, pues $4.68/22\pm\sqrt{0.003}$ queda en el interior del intervalo de razones.

Contrasté la [identidad de ocho cuadrados](https://websites.math.leidenuniv.nl/algebra/modularforms.pdf#page=45). El divisor principal aporta $16Z^3$, los demás juntos menos de $16Z^3\sum_{j\ge2}j^{-3}$ en módulo o a lo sumo esa cantidad. En la representación por diez cuadrados, tomar dos coordenadas de módulo hasta $\sqrt Z/4$ conserva al menos $7Z/8$ para las otras ocho. Da $\gg p^8$ tuplas y la cota superior es del mismo orden, incluyendo por separado el caso de residuo cero. Prefijando una de las diez queda un grado libre y ocho cuadrados, por tanto $O(p^7)$. Al variar u el total es $\gg p^9$ y prefijar cualquiera de las once entradas cuesta a lo sumo $O(p^8)$ posibilidades. La selección voraz da $\gg p$ tuplas. Un mismo valor de t puede provenir de varias coordenadas o signos, pero son 22 posiciones fijas y en cada una la transformación del parámetro es inyectiva. La repetición cíclica entre las p pendientes sólo cuesta un factor constante.

Con $p/4096<M\le p/256+1$, el reparto de $\lfloor p/20\rfloor$ paquetes por fila deja entre 11 y 220 paquetes para p grande. El nuevo $W/2$ se reparte en enteros de orden $p^2$ y raíz menor que $0.10p$ por $W/p^2\to3.68/22$. La misma selección de tuplas por paquete da dispersión de $\Delta$ porque sólo hay una cantidad acotada de tipos de paquetes y de posiciones sobrantes. Las perturbaciones son ortogonales por soportes disjuntos, tienen suma cero y norma cuadrada W. Queda $0.05p<T<0.38p$.

La matriz T tiene márgenes $pt_L$ y $p(d+22\delta_i(u))$. Dividir por p deja enteros, condición suficiente para descomponer en p capas por redondeos a lo largo de ciclos de entradas fraccionarias. Reservar $h_i$ capas redondeando primero $h_iT/p$ respeta ambos márgenes y las capacidades para las capas restantes. El recorte de una o dos celdas introduce sólo dos errores de redondeo y a lo sumo dos puntos de grupos parciales por bloque. El tamaño resultante determina $mt_L$ hasta $O(p)$ y con ello $O(1)$ candidatos a L. Para cada L las filas recortadas sólo ocupan $O(1)$ posiciones de perturbación. Fuera de ellas, el tamaño fija $\Delta$ hasta $O(1)$ y por dispersión deja $O(1)$ opciones de u. Hay $p^2$ traslaciones por columna y $O(p^2)$ grupos. Se mantiene la frecuencia de tamaños solicitada.

Un punto pertenece a R bloques transversales y al bloque de su grupo. Contra una celda llena j se cuentan $p^3+22W\mathbf 1_{i=j}$ incidencias transversales, pues $\sum_L t_L^2=p^3$. En su celda se restan R incidencias propias y se añaden $p^2-1$ del grupo, dando $p^3-1$. Por a física fija, $\sum_{e,u}T^2=p^3+22W$ y $\sum_{e,u}T=pd$, de modo que $p^2\sum T(T-1)=p^5-p^4$ concuerda con la demanda. La matriz de diferencias de etiquetas conserva determinante $2\beta_e(D^2-\nu(i-j)^2)$ no nulo para grupos distintos. Con plantillas distintas y pendientes distintas la igualdad de y da x cuadrático en i con coeficiente principal no nulo. Al sustituir en z queda una cuártica de término principal no nulo por $\beta_e\ne\beta_f$. Si las pendientes coinciden, quedan dos raíces en i y luego a lo sumo dos en x. Para $p>22$ no se anula ninguna de las constantes relevantes. El recorte no aumenta las intersecciones. Esto verifica la construcción sin inferir unicidad.

## Tres plantillas

Con $t=(z-z')/(x-y)$, la diferencia física es $t=2\beta_e(v-u)$ y por ello $-2\beta_e u=t+w_e v$. Las diferencias $w_i-w_j$ son no nulas. La tercera posición depende de las dos primeras con coeficientes $(w_3-w_2)/(w_1-w_2)$ y $(w_1-w_3)/(w_1-w_2)$, ambos no nulos de suma uno. El único punto medio prohibido a x es x.

En la suma restringida, si r o s vale uno y $N>0$, el exponente correspondiente es cero y el otro N está entre 1 y $p-1$. El coeficiente sigue siendo no nulo y las potencias negativas en su expresión tienen sentido al ser invertibles los coeficientes. En otro caso hay dos candidatos consecutivos y la diferencia de sus factores lineales es uno. La reducción por los dos polinomios mónicos sólo baja el grado total y no puede alterar el coeficiente de grado N buscado. Si $N\le0$, la desigualdad trivial basta también al aplicar el lema. Si $|U_3|\ge2$, al excluir $p-1$ se llega a $|U_1|+|U_2|-3\le p-|U_3|$.

Para una plantilla completa en x la oferta media en esa plantilla para los otros grupos es a lo sumo $p((1-c)p-1)/(p-1)$, dejando al menos $cp$ posiciones necesarias entre las otras dos. Los grupos completos en la misma plantilla tienen disjuntas esas posiciones en cada plantilla adicional por unicidad. Son a lo sumo $2/c$ por plantilla, aunque un grupo pueda contarse varias veces. Los demás grupos tienen al menos $2p-3$ incidencias por el argumento anterior. Globalmente $M\ge 2p^2-O_c(p)$, frente a $M^2\le 3p(p^2(p-1)+M)\le3p^4+6p^3$ porque $M\le3p^2$. La contradicción usa que c es fijo. No afecta a tres transformaciones sin una pendiente física común.

## Reparación con dos plantillas

Cada triple ausente generado por una elección de dos posiciones ausentes determina estas dos posiciones de manera única. Para x fijo las exclusiones $y=x$ cuestan a lo sumo p. La partición en X e Y y el paso de intersecciones por pares a cuadrados de ocupaciones de columna son correctos. Una versión cuantitativa adicional confirma la uniformidad. Sea E el número de errores y $\lambda=E/p^3+1/p$. Entonces
$$
 \sum_x\min(a_x,b_x)\le \sqrt\lambda\,p^2,
 \qquad \min(|X|,|Y|)\ge(c-\sqrt\lambda)p.
$$
Si $\lambda<(c/16)^4$, la suma de intersecciones de B dentro de X es a lo sumo $E+p^2+2\sqrt\lambda p^3\le3\sqrt\lambda p^3$, y lo mismo para A en Y. Las dos sumas de tamaños usadas en el cruce son cada una a lo sumo $\sqrt3\lambda^{1/4}p^2$. Se deduce
$$
 E/p^3\ge |X||Y|/p^2-\sqrt3\lambda^{1/4}
 \ge c/4-\sqrt3 c/16>(c/16)^4,
$$
imposible para $0<c\le1$. Esto da $E/p^3\ge(c/16)^4-1/p$.

En el plano, la igualdad $h_1=h_0+w(x+y)/2$ con w no nulo da exactamente $s=-t-(x+y)/2$ al escoger parametrizaciones opuestas por recta. Con w nulo se cuentan directamente al menos $c^2p^2-p$ parejas distintas de grupos por h. Las dos modalidades dan $\gg p^4$ errores en diferencias y grupos. Las etiquetas de un punto pueden escogerse libremente de $p^2$ maneras y las del otro quedan determinadas. En cada celda llena la carga total es exacta y las multiplicidades transversales son 0,1,2, por lo que hay tantas parejas dobles como ausentes. La cota uniforme por columna vale con $c=0.01$ en la construcción de partida para p grande y con $c=\delta^2/8$ en la de tolerancia fija. Las variantes por permutación no alteran estas cotas.

Con $\Theta(p)$ celdas llenas y $O(p)$ puntos por bloque transversal y por celda, una retirada o modificación toca a lo sumo $O(p^3)$ parejas dobles internas. Una incidencia retirada toca a lo sumo $O(p)$. Las dos cotas inferiores de reparación se siguen para las familias declaradas. En una generalización con transformaciones físicas arbitrarias por celda, interpretar las multiplicidades y costes con bloques indexados, por las mismas precauciones de [la revisión previa](review-734-19.md).

Sin revisión humana ni formalización.
