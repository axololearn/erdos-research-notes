# Una misma frontera en dos factorizaciones de tamaños consecutivos módulo cuatro

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Usamos las definiciones de [Pasch](pasch.md). Se obtiene una obstrucción para todo orden, también cuando las secciones de ternas podrían ser proyectivas por su tamaño.

## 1. Enunciado

Sea $\mathcal A$ un $S(k-1,k,2k)$ con $k\ge6$. Es necesario que k sea par, pues las extensiones de cualquier conjunto de $k-2$ puntos forman un emparejamiento perfecto de los $k+2$ puntos restantes. Entre los $3\binom{2k}4$ ensayos $(X,\{i,j\})$ con X de cuatro puntos e i,j dos particiones suyas en parejas, la proporción con
$$
                   D(h_i-h_j)\ne0
$$
es al menos
$$
                         \frac{4(k-4)}{3k(k-2)} .                         \tag{1}
$$
Aquí $h_i$ indica que **las dos** parejas de i completan el mismo conjunto de $k-2$ puntos a sendos bloques. El operador D suma sobre las extensiones en un punto fuera de X. El resultado vale incluso reduciendo las funciones módulo cualquier entero mayor que uno. En $k=16$ es mejor la cota de Pasch que usa el máximo de 84 como dato externo. Aquí no se usa esa clasificación.

## 2. Emparejamientos que no conmutan

Sea N par, no múltiplo de ocho. En una factorización del completo en $N-1$ emparejamientos perfectos, ver cada factor como involución sin puntos fijos. Cualquier familia de factores que conmutan dos a dos genera un grupo de orden potencia de dos, pues se genera por involuciones que conmutan. Todas sus órbitas tienen tamaño potencia de dos. Alguna tiene tamaño a lo sumo cuatro pues ocho no divide a N. Las imágenes de un punto de esa órbita por los distintos factores son distintas entre sí y del punto original. Por tanto hay a lo sumo tres factores en la familia. Por Turán el número de parejas **ordenadas** de factores distintos F,G que no conmutan es al menos
$$
                  (N-1)(N-2)-2(N-1)^2/3=(N-1)(N-4)/3.                 \tag{2}
$$

Para cada una de esas parejas y cualquier involución J, al menos cuatro puntos x incumplen
$$
                             F(x)=J(G(x)).                               \tag{3}
$$
En efecto F y G no conmutan, así que alguna componente de su unión es un ciclo alternado de tamaño $2l$ con $l\ge3$. En esa componente $FG$ forma dos ciclos de tamaño l. Tras cambiar la variable a $y=G(x)$ se pide $FG(y)=J(y)$. En cada ciclo las coincidencias no pueden ser consecutivas porque J es involutiva. Hay en total al menos $2\lceil l/2\rceil\ge4$ fallos.

## 3. Los datos que se cuentan dos veces

Sea B un bloque, $a,b,c$ tres puntos distintos ordenados de B, $T=B\setminus\{a,b,c\}$ y x exterior a B. En el sistema de ternas derivado al fijar T tenemos el bloque abc. Denotar por y el tercer punto de cx y por z el de bx. Son exteriores a B y distintos entre sí y de x por unicidad. Decimos que hay fallo si ay no se completa con z.

El cuarteto $X=\{a,b,x,y\}$ da entonces $Dh_{ab|xy}(T)=1$ y $Dh_{ay|bx}(T)=0$. Y todo ensayo con testigo concreto T de frontera no nula da exactamente cuatro fallos de la forma descrita. En efecto, de las dos particiones una sola tiene éxito. Elegir cuál de sus dos parejas es ab y cuál de esos dos puntos es b. La partición fallida obliga a tomar el compañero de b como x y el de a como y. El punto c es la terminación común del éxito y queda fijado B. Los cuatro datos diferentes así producidos cuentan el mismo ensayo con T.

Escribir $W$ para el número de ensayos **con T incluido** de frontera no nula. Por lo anterior, $4W$ es el número de fallos. Poner $B_0=\binom{2k}k/(k+1)$, número de bloques, y tomar de [Pasch §3](pasch.md) la talla M de cada soporte. Cada ensayo tiene como mucho $2(k-2)M$ testigos T. Por tanto la proporción buscada es al menos $W/L$ donde
$$
 L=3\binom{2k}4\,2(k-2)M
    =2(k-2)\binom{2k}{k-2}\binom{(k+2)/2}2
    = B_0\, k^2(k-1)(k-2)/4.                                             \tag{4}
$$

## 4. Fijar el bloque

Si $8\nmid k$, fijar B y a. Para cada b en B distinto de a definir sobre los k puntos exteriores la involución $\sigma_{ab}$ por la condición
$$
            (B\setminus\{a,b\})\cup\{x,\sigma_{ab}(x)\}\in\mathcal A .
$$
Es el emparejamiento de extensiones del núcleo que queda al quitar a,b tras eliminar la pareja ab. Al variar b, los factores son disjuntos porque dos candidatos con la misma pareja exterior y distinto b compartirían $k-1$ puntos. Por tanto dan una factorización.

Usar $F=\sigma_{ac}$, $G=\sigma_{ab}$, $J=\sigma_{bc}$. En §3, $y=G(x)$ y $z=F(x)$, de modo que el éxito es exactamente (3). Por (2) y (3) al variar b,c,x hay al menos $4(k-1)(k-4)/3$ fallos por cada B y a. Se obtiene $W\ge B_0 k(k-1)(k-4)/3$. Al dividir por (4) resulta (1).

## 5. Fijar la sección

Si $8\mid k$, fijar T y añadir un símbolo 0 a los $k+3$ puntos del sistema derivado. Para cada punto b del sistema formar la involución $L_b$ que empareja 0 con b y cada otro x con el tercer punto de bx. Estas $k+3$ involuciones dan una factorización por unicidad. Ahora $N=k+4$ no es múltiplo de ocho.

Para b,c distintos sea a su tercer punto. Usar $F=L_b$, $G=L_c$, $J=L_a$. En los cuatro puntos $0,a,b,c$ se cumple siempre (3) por las definiciones. Los fallos son por tanto sobre x exterior a $B=T\cup\{a,b,c\}$ y se cuentan exactamente como en §3. Así $W\ge\binom{2k}{k-3}(k+3)k/3$. Dividiendo por (4) se obtiene $4/(3(k+2))$, que supera (1) porque $(k-4)(k+2)<k(k-2)$.

Uno de los dos argumentos siempre se aplica. En particular, si todos los sistemas derivados de ternas fueran proyectivos, en notación de §5 las tres involuciones serían las traslaciones por tres vectores de suma nula y no habría fallos. Eso queda excluido para $k\ge6$ incluso si $k+4$ es potencia de dos. No se ha excluido la existencia de sistemas con fallos, ni se usa que coexistan varios colores.

## 6. Ampliaciones

**Cuando k es dos módulo cuatro**, se puede sustituir (1) por $4/k$. En efecto, no hay dos factores que conmuten en §4, pues alguna órbita tendría a lo sumo dos puntos. En (2) se puede contar directamente $(k-1)(k-2)$ parejas ordenadas. El resto del cálculo es idéntico.

**Derivados proyectivos en sistemas no centrales.** Sea $\mathcal A$ un sistema de Steiner $S(t-1,t,v)$ con $t\ge5$ y $v-t\ge4$. Considerar la familia de los conjuntos T de $t-3$ puntos cuyo sistema derivado de ternas es proyectivo sobre el cuerpo de dos elementos. Esta familia no contiene una *daisy*, es decir, un conjunto L de $t-5$ puntos y cuatro puntos adicionales R tales que los seis conjuntos $L\cup W$ para $W\subset R$ de tamaño dos estén en la familia.

Supongamos que sí. Sea $B=L\cup R\cup\{a\}$ el bloque que completa $L\cup R$. Para cada b en R, el mismo argumento de §4 define una involución $\sigma_{ab}$ sobre los $m=v-t$ puntos exteriores a B, sin puntos fijos y sin aristas comunes entre las cuatro involuciones. Ya no es necesaria una factorización completa. Para b y c distintos de R usar el derivado por $T=B\setminus\{a,b,c\}$. Es proyectivo por hipótesis y abc es una de sus ternas. Sus puntos se identifican con los vectores no nulos de un espacio sobre $\mathbb F_2$, con ternas de suma cero. Por tanto $m+4$ es potencia de dos y el exterior de B consiste en los vectores situados fuera del subespacio generado por a,b,c. Allí $\sigma_{ab}$ y $\sigma_{ac}$ son las traslaciones por c y b respectivamente. Conmutan. Las identificaciones en espacios vectoriales no necesitan ser las mismas para distintas parejas de R. La conclusión es que las cuatro involuciones conmutan dos a dos, imposible por §2, pues $m+4\ge8$ es potencia de dos y $m$ no es múltiplo de ocho.

En particular, para cada L el grafo de pares W con derivado proyectivo no contiene $K_4$. Por Turán y promedio sobre L, la proporción de secciones proyectivas satisface
$$
  \frac{\#\{T:\text{derivado proyectivo}\}}{\binom v{t-3}}
       \le \frac{\lfloor(m+5)^2/3\rfloor}{\binom{m+5}{2}}.
$$
Cada T se cuenta el mismo número $\binom{t-3}2$ de veces. Esto no da una proporción que tienda a cero. En particular impide una segunda extensión en la que **todas** las secciones de ternas sean proyectivas, independientemente del valor de v en el rango indicado. No excluye la existencia de una extensión con una sola sección proyectiva especificada.
