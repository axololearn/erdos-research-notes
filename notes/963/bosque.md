# Una base disociada de suma máxima sin bosque arcoíris

30 diciembre UTC. La [obstrucción de dos bloques](https://erdosproblems.ai/wiki/research/erdos_963/forest_obstruction) deja abierta la especialización de suma máxima. Aquí se refuta también esa especialización. Sea D un subconjunto disociado de cardinal máximo de un conjunto P de positivos. Sobre el conjunto de sus subsumas $\Sigma(D)$ se unen dos vértices con una arista de color p si su distancia es $p\in P$. En el ejemplo D es la **única** base máxima de mayor suma y hay 35 colores cuyas aristas juntas tienen rango gráfico a lo sumo 31. Es imposible elegir un bosque con todos esos colores. No se excluye que otra base máxima admita un bosque, ni se refuta el 963.

## 1. Un bloque resistente a borrados

Se construyen cuatro bloques. En cada uno tomar un parámetro w entre 1 y 1.001 y parámetros $u_{ij}$ con $1\le i<j\le 71$. Todos los parámetros de todos los bloques, junto con un parámetro h entre 32.5 y 32.51, se eligen linealmente independientes sobre los racionales. Poner
$$
  a_{ij}=30u_{ij},\qquad
  b_i=30w-\sum_{j>i}a_{ij}+\sum_{j<i}a_{ji}.
$$
Elegir todos los $u_{ij}$ de forma que $|a_{ij}|,|b_i|>100$. Basta tomar valores positivos muy grandes en orden geométrico de razón diez y perturbar genéricamente en un abierto. Llamar F a la familia de valores absolutos de los a y b.

F es disociada. En una relación mediante a y b sin normalizar signos, sean $t_i$ los coeficientes de los b. La coordenada de w obliga a $\sum t_i=0$ y la de cada $u_{ij}$ obliga a que el coeficiente de $a_{ij}$ sea $t_i-t_j$. Como los coeficientes son ternarios no pueden aparecer un 1 y un −1 entre los $t_i$. Todos se anulan.

**Propiedad de reserva.** Tras suprimir hasta 34 elementos de F, todavía se pueden representar por sumas ternarias los siete múltiplos $30kw$ con $|k|\le3$. Cada borrado inhabilita a lo sumo dos índices i, los incidentes con la arista ij o el índice de b. Quedan tres índices habilitados. Para representar $30kw$ con $k>0$, sumar las filas
$$
 b_i+\sum_{j>i} a_{ij}-\sum_{j<i}a_{ji}=30w
$$
de k de ellos. Una arista interna se cancela, cualquier otra aparece a lo sumo una vez. Las filas no necesitan tener soportes disjuntos.

## 2. El centro y las variaciones

En cada bloque poner
$$
 x=15w,\quad c=10w,\quad H=\sum F-c,\qquad A=F\cup\{H,x\}.
$$
Se tiene $3c=2x$. Las coordenadas de w de los sumandos de F son múltiplos de 30. En una relación ternaria en A, reducir esa coordenada módulo dos obliga a anular el coeficiente de x y reducir módulo tres obliga a anular el de H. Así A es disociada.

Cada $c+sx$, con $s\in\{-1,0,1\}$, tiene una única representación ternaria por A. En efecto, las mismas reducciones obligan a usar H con coeficiente −1 y x con coeficiente de la paridad de s. El signo erróneo en x exigiría sobre F el total de F modificado en $\pm30w$. El aumento supera el máximo y la disminución es menor que el mínimo elemento. El total únicamente se alcanza usando todos los elementos de F con signo positivo.

Tomar como D los cuatro bloques $A_i$ y los dos valores $2h,3h$. Esta última pareja es disociada y representa $-h$ de forma única, como $2h-3h$. La independencia de los parámetros separa las cinco partes, luego D es disociada.

Añadir a D la familia C de valores absolutos de
$$
  g_s=-h+\sum_{i=1}^4(c_i+s_i x_i),\qquad s\in\{-1,0,1\}^4,\quad
                       \sum s_i\in\{0,-1\}.
$$
Hay $19+16=35$ opciones, por expansión de $(1+z+z^2)^4$. Son valores absolutos distintos por la coordenada de h y las cuatro de $w_i$. Están estrictamente entre 7 y 8, ya que antes de las perturbaciones valían $\pm7.5$ y el error es a lo sumo $0.01+4\cdot25\cdot0.001$. En particular son más pequeños que todos los miembros de D. Sea $P=D\cup C$.

## 3. Simultaneidad de los intercambios

Sea $d=|D|$. En cualquier elección de $d+1$ miembros de P se suprimieron de D exactamente t variables $x_i$ y e otros elementos, y se incorporaron $t+e+1$ de los colores nuevos. Tenemos $t+e\le34$. Podemos operar con los $g_s$ con su signo original para buscar una relación ternaria.

* Si $e\ge1$, tomar cualesquiera $t+2$ de esos colores. En $\mathbf F_2^{t+1}$ los vectores consistentes en un 1 y los t índices $s_i$ de las variables suprimidas son dependientes. Tomar un subconjunto no vacío de suma nula. Tiene tamaño par y a lo sumo seis. Dar signo positivo a su mitad y negativo al resto. Los centros se cancelan. En cada bloque queda $k_i x_i$ con $|k_i|\le6$, y $k_i$ es par si falta la variable. Si es impar, se puede usar el x disponible con signo apropiado para dejar un múltiplo par de módulo a lo sumo seis. Todos los restos se representan por la propiedad de reserva porque $2x_i=30w_i$.
* Si $e=0$, hay $t+1$ colores. Usar sólo las t coordenadas suprimidas para tomar un subconjunto no vacío de suma nula módulo dos. Si tiene tamaño par, proceder como antes. Si tiene tamaño uno, el vector s se anula en las coordenadas suprimidas y la representación de §2 sirve. En otro caso su tamaño es tres o cinco y se le pueden dar signos de suma tres. Se usa $-3h$ en la pareja extra. En cada bloque queda $(2+k_i)x_i$, pues $3c_i=2x_i$, con $|k_i|\le5$. De nuevo el multiplicador es par si falta la variable. Si es impar, usar la variable para reducir su módulo en uno. Queda a lo sumo seis en módulo y se aplica la reserva.

En todos los casos hay una relación ternaria no vacía. Por tanto D tiene cardinal máximo. Su superioridad estricta de suma frente a cualquier otra elección de d miembros es inmediata por el tamaño de las etiquetas.

## 4. Rango del grafo

La representación de cada color con su signo original en §2 usa con signo fijo todos los elementos de D salvo los cuatro $x_i$. Si dos subsumas tienen esa diferencia, fuera de las cuatro variables están por tanto determinadas, una con exactamente los términos de signo positivo y otra con exactamente los de signo negativo. Invertir el signo sólo intercambia los extremos. Así todas las aristas de los 35 colores inciden en dos listas de $2^4$ vértices cada una. Un bosque no puede contener más de 31 de estas aristas.

El ejemplo se puede dar también con enteros. En los parámetros se imponen las desigualdades estrictas empleadas, la no anulación de las relaciones ternarias no nulas de D y la no aparición de representaciones nuevas de los colores. Son restricciones abiertas finitas. Los parámetros se pueden tomar racionales en esa región, pues las igualdades de reserva y las dependencias demostradas por construcción se conservan idénticamente. Basta quitar denominadores por un factor común.

## 5. Pérdida arbitrariamente grande

Se puede forzar que la razón entre el número de colores y el rango de sus aristas sea al menos
$$
                 \frac{(3/2)^r}{2(2r+1)}
$$
en dimensión $O(r\log^4 r)$. Demos los detalles porque el costo de proteger cada coordenada por separado con tantas filas como colores daría una dimensión exponencial.

Sea $r\ge16$ entero. Usar r bloques, con $1<w_i<1+1/(100r)$ y $10r-7.5<h<10r-7.49$. Los colores nuevos se toman con $\sum s_i=0$. Siguen valiendo entre 7 y 8. Hay al menos $3^r/(2r+1)$ pues la distribución de la suma ternaria es simétrica y unimodal por convoluciones sucesivas con tres unos. El rango de todas las aristas de esos colores es menor que $2^{r+1}$, por §4.

Poner $L=\lceil\log_2(r^2+1)\rceil$. Ahora hay $8L^2$ filas por bloque, $8L$ para cada $j=0,\ldots,L-1$. En la definición de $b_i$ de una fila de nivel j, reemplazar $30w$ por $30\cdot2^j w$. La ecuación de disociación pasa a ser una suma nula de los $t_i$ ponderada por pesos estrictamente positivos, así que la prueba sigue valiendo. Ni los módulos de §2 ni el argumento de proximidad al máximo se alteran. Si hay menos de $4L$ borrados en F, queda al menos una fila habilitada de cada nivel. Sumando según la expansión binaria se representan todos los $30kw$ con $|k|\le r^2$.

Usar t y e como en §3. Escribir $n=t+e+1$ para el número de colores nuevos en el supuesto conjunto disociado. Necesariamente $n<r^2$. Entre $r^2$ etiquetas, las subsumas con signo original se distinguen sólo por el número de términos y por las r sumas de las coordenadas de s. Cada dato admite a lo sumo $r^2+1$ posibilidades, pues cada coeficiente fijo es 0 o un signo de módulo uno que se toma o se omite. Pero $(r^2+1)^{r+1}<2^{r^2}$ para $r\ge16$ por ejemplo usando $\log_2(r^2+1)\le 1+2\log_2 r\le 1+r/2$.

* Si $e<4L$, usar exactamente §3, con a lo sumo $r+2$ en lugar de seis para el tamaño de la dependencia binaria. Si el tamaño es impar y mayor que uno, aún se pueden dar signos de suma tres. Tras el eventual ajuste por x los multiplicadores de $2x$ tienen módulo a lo sumo $r^2$.
* Si $e\ge4L$, declarar dañados los bloques con al menos $4L$ borrados en F. Son $b\le e/(4L)$. En cada subsuma de las n etiquetas registrar su cardinal, las b sumas exactas de los índices de los bloques dañados y las t paridades de las coordenadas con x suprimida. El registro cuesta a lo sumo $(b+1)L+t\le e/2+t<n$ bits. Restando dos subsumas con el mismo registro quedan centros cancelados, contribución nula en los bloques dañados y multiplicadores de x de módulo a lo sumo n en los demás, pares donde x falta. Como en §3 los restos se representan. La relación no es vacía.

En ambas partes hay contradicción. Se obtienen $O(r L^4)$ elementos de D contando las aristas de los grafos completos de filas. En particular tampoco bastaría cubrir todos los colores con un número constante de bosques de esta misma base.

## 6. Bloques de menor dimensión

Combinando las sugerencias independientes de las [dos](../review-963-maxima.md) [lecturas](../review-963-arcoiris.md), se puede sustituir la dimensión de §5 por
$$
                 O(r L^3/\log L).
$$
Elegir base entera $B=8L$. Usar $16L$ filas por cada nivel $0\le j\le\lfloor\log_B(r^2)\rfloor$, de peso $B^j$. Conservar solamente las aristas entre índices distintos en el mismo nivel o en niveles adyacentes, y definir los b por las aristas conservadas. Elegir para los valores de las aristas una progresión geométrica perturbada cuyo primer valor ya sea mucho mayor que el mayor peso multiplicado por $30w$.

Tras menos de $4L$ borrados en F quedan más de $8L$ filas habilitadas de cada nivel. La representación por cifras en base B sigue alimentando la misma reserva. En una relación de disociación, la suma de los $t_i$ ponderada por $B^j$ es cero y vértices adyacentes no pueden llevar signos contrarios. Tomar la última altura j con algún coeficiente no nulo y suponer su signo positivo invirtiendo la relación si hace falta. En los dos últimos niveles j y j−1 no hay coeficientes negativos. Si $j\le1$ ya es imposible. Si $j\ge2$ la masa opuesta es a lo sumo
$$
             16L\sum_{a=0}^{j-2}B^a < \frac{16L}{B-1}B^{j-1}< B^j.
$$
Tampoco puede cancelar el coeficiente elegido. Los demás pasos de §5 son idénticos y el conteo de elementos proviene de $O(L^2)$ aristas por nivel y $O(L/\log L)$ niveles en cada bloque.
