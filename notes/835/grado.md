# Un nivel de pruebas alternadas de rango completo con puntos prescritos

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). No se necesita simetría de la partición bajo permutaciones. El módulo se puede elegir libremente.

## 1. Enunciado

Sean $A_1,\ldots,A_m$ sistemas $S(k-1,k,2k)$ disjuntos dos a dos, con $1\le m\le p=k+1$. No se requiere que completen una partición. Sea q cualquier primo. Para $0\le s<k$ poner
$$
             \lambda_s=\frac{\binom{2k-s}{k}}{p}.
$$
Son los números de bloques por sistema que contienen cualquier s-conjunto prefijado, por las cuentas de diseño. Tomar
$$
 t=\min\{s:\ q\nmid\lambda_s\},\qquad
 d=q^{\lfloor\log_q(t+1)\rfloor}-1,\qquad r=k-d.
$$
Existe t porque $\lambda_{k-1}=1$.

Fijar **cualquier** conjunto U de d puntos. Para cada emparejamiento M de r parejas disjuntas en el exterior de U, ordenar los dos extremos de cada pareja y formar el vector
$$
 Z_U(M)_c=\sum_{T\text{ transversal de }M}
                 (-1)^{\#\text{segundos elegidos}} [U\cup T\in A_c],
$$
donde T toma exactamente un punto de cada pareja y ninguno más. Estos vectores tienen rango al menos $m-1$ sobre $\mathbb F_q$. De hecho, toda relación lineal entre columnas debe tener todos los coeficientes iguales. Si $q\nmid (p-m)$ el rango es **m**. En una partición completa es exactamente $p-1$, pues la suma de las entradas es cero.

## 2. Dos propiedades de las diferencias

En los r-conjuntos de los $n=2k-d\ge 2r$ puntos de fuera, escribir $\Delta_L f$ para la diferencia definida por un emparejamiento de l parejas. Es una función sobre los conjuntos Y de $r-l$ puntos que evitan los extremos. Su valor es la suma con signos de $f(Y\cup T)$ sobre los transversales T de L. Formar diferencias sobre más parejas disjuntas equivale a ampliar L.

**Ortogonalidad.** Si todas las diferencias de r parejas de f son cero módulo q, y g es una función **entera** sobre los r-conjuntos cuyas sumas sobre todas las extensiones de cada $(r-1)$-conjunto son cero como enteros, entonces $\sum f g=0\bmod q$. Es la generación entera por transversales. Incluimos la justificación.

En un orden fijo de los n puntos tomar todos los $B=\{b_1<\cdots<b_r\}$ con $b_i\ge 2i$ para cada i, numerando desde 1. Se pueden escoger compañeros distintos fuera de B menores que cada $b_i$ por turno. El vector de signos del emparejamiento, prolongado por cero fuera de los transversales, tiene suma cero sobre las extensiones de cualquier $(r-1)$-conjunto. Tiene última entrada no nula en B para el orden lexicográfico y ésta es una unidad. Hay $\binom nr-\binom n{r-1}$ de esos B por reflexión de caminos en la primera vez que hay más elegidos que omitidos. Este es exactamente el rango del núcleo racional. En efecto si D suma sobre extensiones y E es el operador transpuesto entre capas consecutivas, en la capa $r-1$ vale $DE-ED=(n-2r+2)I$ al contar las sustituciones de un punto. Por norma cuadrática E es inyectiva allí y D tiene rango completo. Por tanto los vectores triangulares son base racional del núcleo. Al despejar de mayor a menor los pivotes, toda combinación que da un vector entero tiene coeficientes enteros. Esto prueba la ortogonalidad, sin inferir que el núcleo en característica q tenga el mismo rango.

**Marcadores.** Si la diferencia no nula de mayor orden de f es de l parejas, al imponer un marcador $[S\subseteq B]$ de tamaño j con $l+j<r$, el producto $f(B)[S\subseteq B]$ tiene todas las diferencias de r parejas nulas. En efecto, si el marcador es posible en un transversal fija j decisiones de parejas distintas, dejando una diferencia de $r-j>l$ parejas.

## 3. El nivel de mayor orden

Escribir $a_c(B)=[U\cup B\in A_c]$ y $f=\sum_c h_c a_c$ para una relación buscada, con $h_c\in\mathbb F_q$. Si hay dos coeficientes distintos, tomar $g=a_c-a_b$ para una pareja con $h_c\ne h_b$. Es un vector entero de sumas nulas como en §2 por el diseño. Para cualquier conjunto S de $t-d$ puntos fuera de U,
$$
               \sum_{B\supseteq S} f(B)g(B)=\lambda_t(h_c-h_b)\ne0
                       \quad\text{en }\mathbb F_q,                   \tag{1}
$$
por disjunción. Si todos los coeficientes son iguales y no nulos y $q\nmid(p-m)$, tomar $g=p\,a_c-1$, también de sumas nulas, y la derecha pasa a ser $\lambda_t h_c(p-m)\ne0$. En ambos casos f es no nula. Tomar el mayor l para el cual alguna diferencia de l parejas de f no se anula. Por §2 y (1),
$$
                   l\ge r-(t-d)=k-t.
$$

Supongamos $l<r$ y sea $h=r-l$, luego $1\le h\le t-d$. Una diferencia no nula de l parejas es constante en los h-conjuntos de los $2h+d$ puntos restantes. De lo contrario habría dos conjuntos que difieren en un punto con valores distintos, por conexión, y agregar esa pareja a la diferencia daría una de mayor orden. Además la diferencia tiene suma cero sobre las extensiones de cada conjunto de $h-i$ puntos para $1\le i\le h$. En efecto, fijar ese conjunto y el transversal parcial de l puntos. La suma de cada $a_c$ sobre todos los B que los contienen es constante antes de excluir los demás extremos por el diseño. Al sumar con signos se cancela. Los B que contienen ambas puntas de alguna pareja tampoco contribuyen, por cancelación en esa pareja. Se usa que $l\ge k-t\ge1$.

Por tanto $q\mid\binom{h+d+i}{i}$ para todo $1\le i\le h$. En particular para $i=q^j\le h$ esto exige que la cifra j de $h+d$ en base q sea $q-1$, leyendo el coeficiente por Lucas o expandiendo $(1+z)^{h+d+q^j}$ en el cuerpo. Si $Q$ es la menor potencia de q estrictamente mayor que h, se obtiene $Q\mid h+d+1$. Es imposible. Si $h<d+1$, entonces Q divide $d+1$ pero no h. Si $h\ge d+1$ entonces $Q\ge q(d+1)>t+1\ge h+d+1$. Esto obliga a $l=r$, contradicción con la relación postulada. Queda probado el rango.

## 4. Qué cambia en el orden 16

Para $k=16$, $q=3$, los números $\lambda_s$ para $s=0,\ldots,6$ son
$$
        35357670,\ 17678835,\ 8554275,\ 3991995,\ 1789515,\ 766935,\ 312455.
$$
Se obtiene $t=6,d=2,r=14$. Por tanto para **cada pareja U** se requieren dieciséis direcciones independientes en los vectores de las pruebas de catorce parejas para una partición. En un sistema aislado queda al menos una dirección, ya que $3\nmid16$. Por el contrario en los emparejamientos completos de dieciséis parejas todas las pruebas de un solo sistema son nulas módulo tres por [Bernabeu Navarrete](https://erdosproblemaday.com/submission/8n2wrv), al ser múltiplo de tres el número de bloques. La prueba actual no presupone ese teorema.

En módulo dos, $t=d=1$ y el rango de una partición vuelve a ser dieciséis para **cualquier punto** prescrito y quince parejas. En las dieciséis parejas sin punto prescrito, el complemento cancela módulo dos. El resultado es una condición necesaria sobre los colores y no decide la existencia.

## 5. Otros valores de d

La [revisión](../review-835-grado.md) observó que se admite todo $d\le t$ tal que, para $a=v_q(d+1)$,
$$
         q^{a+1}\left(1+\left\lfloor(d+1)/q^{a+1}\right\rfloor\right)>t+1.
$$
En §3 si $h<q^a$ se tiene $Q\mid d+1$ y $Q\nmid h$. Si $h\ge q^a$, el número $d+1+h\le t+1$ tendría que ser un múltiplo de $q^{a+1}$ estrictamente mayor que $d+1$. El criterio también da $d=5,6$ cuando $k=16,q=3$.

## 6. Ternario con cuatro puntos libres

Suponer $3\mid\lambda_0$ y $t\le7$ para $q=3$, con $k\ge6$. Entonces $t\ge2$ porque $\lambda_1=\lambda_0/2$ y $d=2$. En particular sirve $k=16$. Sea f una combinación sobre $\mathbb F_3$ de los indicadores de los sistemas en los k-conjuntos originales, con coeficientes que no sean todos iguales, o cualquier múltiplo no nulo de un único sistema. Por [Bernabeu Navarrete](https://erdosproblemaday.com/submission/8n2wrv) su diferencia de k parejas siempre es cero. En $k-1$ parejas la diferencia vale lo mismo en los dos posibles puntos finales, pues su diferencia es la prueba completa. También son opuestos por complemento, luego ambos son cero. Por tanto cada diferencia de $k-2$ parejas es constante en las seis parejas de puntos que pueden añadirse entre los cuatro libres. Denotar por Z su valor. Algún Z es no nulo por §1 si los coeficientes no son todos iguales y por §7 para un sistema aislado.

Escribiendo $r=k-2$, resulta
$$
            \#\{M:\ |M|=r,\ Z(M)\ne0\}
                          \ \ge\ \frac{(r+2)!^2}{4\,r!}.              \tag{2}
$$
Se cuentan emparejamientos sin ordenar ni orientar sus aristas.

### Seis etiquetas al final

Fijar $r-1$ parejas. Sobre los seis puntos restantes, la diferencia g ya tomada se evalúa en ternas. Para dos de esos puntos i,j el valor $Z_{ij}$ al terminar con $(i,j)$ es $g(P+i)-g(P+j)$ independiente de la pareja P ajena a i,j. Por tanto $Z_{ij}=a_i-a_j$ para ciertos $a_i$, pues en cada terna de índices podemos usar un mismo P y las diferencias se suman. Se sigue por conexión que $g(J)=b+\sum_{i\in J}a_i$ sobre las ternas. Sus sumas sobre las extensiones de cada pareja son cero, por la cancelación de §3. Hay cuatro extensiones de cada pareja y la suma se reduce a $b+\sum_i a_i$ en característica tres. Además $g(J^c)=-g(J)$ por complemento y paridad de $k-3$, así que $2b+\sum_i a_i=0$. De aquí
$$
                 \sum_i a_i=0,\qquad \sum_{j\ne i} Z_{ij}=0.         \tag{3}
$$
Si los $a_i$ no son todos iguales, las tres multiplicidades son congruentes entre sí módulo tres por la primera igualdad y la talla seis. Por tanto, salvo orden, las multiplicidades son $(3,3,0),(4,1,1)$ o $(2,2,2)$. En cada caso hay al menos nueve parejas activas, esto es, con Z no nulo.

### Cualquier número de etiquetas restantes

Fijar un prefijo de parejas que admita alguna terminación con Z no nulo, y sea m el número de parejas que faltan sobre $2m+4$ puntos. Llamar activa a cada arista que aparezca en alguna terminación no nula. Las aristas no activas, añadiendo la igualdad, definen una relación de equivalencia. En efecto, transponer los extremos de una arista no activa conserva todos los valores orientados. Si sólo uno aparece en la terminación, se usa la suma de diferencias por un tercer punto como arriba. Si aparecen en parejas distintas, se usa
$$
          \Delta_{ia}\Delta_{jb}-\Delta_{ja}\Delta_{ib}
                                      =\Delta_{ij}\Delta_{ab}.
$$
En ambos casos se pueden usar los mismos dos puntos libres de evaluación y el término con ij se anula. Si ninguno aparece o forman ellos mismos pareja la invariancia es inmediata. La transitividad resulta por conjugación, pues toda permutación que conserva los valores conserva la condición de arista no activa.

Sea $m\ge2$. Ninguna clase H tiene más de $m+2$ puntos. Si los tuviese, habría a lo sumo $m+1$ puntos exteriores a H. Cada pareja en una terminación no nula consume al menos un punto exterior. Podemos lograr una terminación no nula en la que cada pareja cruce H. En efecto, por cada pareja exterior usar un punto libre de H y descomponer su diferencia en la suma de dos diferencias cruzadas, una de las cuales ha de conservar la no anulación. Orientar las parejas desde H hacia fuera. Para un conjunto Y de m puntos exteriores, el resultado $c(Y)$ depende sólo de Y, pues H se puede permutar arbitrariamente. Para cualquier $Y_0$ de $m-1$ exteriores resulta
$$
                    \sum_{y\notin H\cup Y_0} c(Y_0+y)=0
$$
por (3) usando un origen libre en H para la última pareja. Si hay m exteriores, queda un único término. Si hay $m+1$, los valores clasificados por el exterior omitido son opuestos dos a dos, imposibles salvo que sean cero porque hay al menos tres y la característica es impar. Esto contradice la elección.

Por tanto el grafo de las aristas activas, completo entre clases, tiene al menos $(m+2)^2$ aristas, por sumar grados. Cada terminación se cuenta m veces al elegir su primera arista. Desde el mínimo nueve en $m=1$ se obtiene por inducción
$$
            9\prod_{j=2}^m (j+2)^2/j=(m+2)!^2/(4m!),
$$
lo que demuestra (2). El recuento usa las cuatro etiquetas libres y la ecuación adicional (3). No se aplica a una función arbitraria de emparejamientos parciales.

## 7. Para un sistema aislado toda arista es activa

Con las hipótesis de §6 considerar un solo sistema, de indicador f. Para cualesquiera x,y distintos en el universo original, poner $g=\Delta_{xy} f$ en los conjuntos de $k-1$ puntos de fuera de x,y. Tiene sumas nulas como entero sobre las extensiones de cualquier conjunto de tamaño menor que $k-1$. Además para cualquier S de tamaño $t-2$ exterior al par,
$$
                 \sum_{B\supseteq S} g(B)^2
                    =2(\lambda_{t-1}-\lambda_t)\ne0 \pmod3 .
$$
En efecto los dos posibles bloques $B+x,B+y$ son incompatibles, y se cuentan los que contienen S y exactamente uno de los dos puntos. Por §2 con el marcador S y usando g también como vector entero de sumas nulas, el mayor orden no nulo l de una diferencia de g es al menos $k-1-(t-2)$. Como las diferencias de k y $k-1$ parejas de f se anulan, se tiene
$$
                        2\le k-1-l\le t-2\le5 .
$$
Por el criterio de cifras de §3 aplicado ahora con d cero y h igual a $k-1-l$ se requiere que $h+1$ sea potencia de tres, así que $h=2$. Por tanto hay una prueba no nula de $k-2$ parejas de f usando la arista xy.

En (2) se puede pues sustituir el último factor $(r+2)^2/r$ por $\binom{2k}2/r$. Con $k=16$ todos los contrastes no constantes de una partición tienen al menos $1\,255\,367\,393\,280\,000$ emparejamientos no nulos y para cada color individual hay al menos $2\,432\,274\,324\,480\,000$. Se trata de cotas para soportes, no de exigencias de disjunción entre ellos.

## 8. Control pequeño

[Comprobador](../../experiments/835/level.py). En un sistema de Witt de doce puntos generado por cubrimiento exacto, de los 51 975 emparejamientos de cuatro parejas se activan 29 700. En cada uno, las seis elecciones de pareja entre los cuatro libres dan el mismo residuo módulo tres. Cada una de las 66 aristas interviene en alguna prueba activa como arista del emparejamiento y aparece 2 700 veces como pareja prescrita en pruebas activas. Las cotas generales del soporte en este caso son 5 400 y 9 900 respectivamente. El control no presupone un segundo sistema disjunto.
