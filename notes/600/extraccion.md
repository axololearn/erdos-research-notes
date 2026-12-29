# Coste óptimo de reducir en uno los triángulos por arista mediante borrados

29 de diciembre de 2026 UTC. Resultado auxiliar para [Erdős 600](https://erdosproblemaday.com/problem/600). Para $r\ge2$, sea $\mathcal G_r$ la clase de grafos simples finitos en los que cada arista pertenece al menos a uno y a lo sumo a r triángulos. Definir
$$
 D(r)=\sup_{G\in\mathcal G_r,\ e(G)>0}
     \min_{H\subseteq G,\ H\in\mathcal G_{r-1}}
     \frac{e(G)-e(H)}{e(G)} ,
$$
donde $e(G)$ es el número de aristas. Se admite el grafo vacío y se pueden conservar todos los vértices como posibles aislados.

**Teorema.** Con constantes absolutas,
$$
                    D(r)=\Theta(\log r/r).
$$
Para todo r suficientemente grande se puede alcanzar el orden de la cota inferior con un grafo de $6r$ vértices y al menos $r^2$ aristas. La sección 8 da una constante explícita para todo $r\ge2$. La cota inferior sigue siendo válida si al subgrafo H sólo se le impone un **máximo** de $r-1$ triángulos por arista y se permiten aristas sin triángulos. Para cada r fijo se obtienen testigos de la cota inferior en todo orden n suficientemente grande cuya cantidad de aristas es comparable, con constante que puede depender de r, al máximo en $\mathcal G_r$ para n vértices.

El [envío de Juanfran Alcántara](https://erdosproblemaday.com/submission/grz42y) da la cota superior y anuncia una barrera inferior $\Omega(\log\log r/r)$ para la extracción. Aquí se usa distancia prescrita entre palabras binarias para alcanzar el orden de la cota superior. **El problema original permanece abierto.** Si $F_{r+1}(n)$ es el máximo de aristas en $\mathcal G_r$ para n vértices, el umbral original es $e(n,r+1)=1+F_{r+1}(n)$. Un máximo en la clase menor puede lograrse mediante otro grafo, sin ser subgrafo de los ejemplos que construimos.

## 1. Un hecho de distancia prescrita

Sea p primo y $m=3p$. Una familia C de palabras binarias de longitud m y del mismo peso w que no contiene dos palabras a distancia de Hamming $2p$ tiene tamaño a lo sumo
$$
             \sum_{i=0}^{p-1}\binom mi\le ((3/2)\,2^{1/3})^m .             \tag{1}
$$
Es el argumento de polinomios del [teorema modular de Frankl y Wilson](https://www.cs.umd.edu/~gasarch/TOPICS/CRT/FW.pdf#page=2). Para cada $x\in C$ tomar sobre $\mathbb F_p$
$$
              P_x(y)=1-\left(w-\sum_{i=1}^m x_i y_i\right)^{p-1}.
$$
Sobre C la expresión entre paréntesis es la mitad de la distancia. Como entero está entre 0 y $m/2<2p$. Se anula módulo p sólo para $y=x$ si se excluye la distancia $2p$. Así las evaluaciones de los polinomios forman la matriz identidad y son linealmente independientes. Reducir $y_i^j$ a $y_i$ para $j\ge1$ conserva todas las evaluaciones y deja grado a lo sumo $p-1$. La dimensión da la primera desigualdad. Para la segunda multiplicar la expansión de $(1+1/2)^m$ por $2^{m/3}$.

Usaremos lo siguiente. Sea W un conjunto de al menos $2^{m-1}$ palabras y supongamos que cada x en W lleva un conjunto $T_x$ de a lo sumo $m/500$ posiciones marcadas. Para m suficientemente grande hay $x,x'\in W$ a distancia $2p$ tales que $T_x=T_{x'}$ y sus bits coinciden en todas las posiciones marcadas.

En efecto, agrupar las palabras por peso, conjunto de marcas y valores en éste. El número de grupos es a lo sumo
$$
 (m+1)\sum_{j\le m/500}\binom mj 2^j
 \le (m+1)\big((101/100)\,200^{1/500}\big)^m .
$$
La desigualdad usa la expansión de $(1+2/200)^m$. El producto de la base exponencial de esta cota y la de (1) es menor que 2, como se comprueba con $2^{1/3}<1.26$ y $200^{1/500}<1.02$. Si ningún grupo tuviera la distancia requerida, al sumar (1) se obtendría $o(2^m)$, imposible.

## 2. El grafo para cada r suficientemente grande

Escribir $a=\lfloor(\log_2 r)/24\rfloor$. Por el postulado de Bertrand elegir un primo $a<p\le2a$ para $a\ge2$. Tomar
$$
 m=3p,\qquad b=2^{2m},\qquad N=b2^m=2^{3m}.
$$
Así $(\log_2 r)/8<m\le(\log_2 r)/4$ y $N\le r^{3/4}$. La elección es posible para todo r grande, sin restringirlo a primos ni a múltiplos de $2p$. Poner
$$
          t=2p,\qquad u=\lfloor r/t\rfloor,\qquad s=r-tu,\qquad 0\le s<t.
$$

Preparar dos partes A y B de N vértices cada una, indexadas por $(x,i)$ con x palabra binaria de longitud m e $1\le i\le b$. Los b valores de i son copias de cada palabra.

* Entre A y B poner la arista de $(x,i)$ a $(y,j)$ exactamente cuando x e y **coinciden** en t posiciones. Llamarlas aristas centrales.
* Para cada posición l y bit e crear u vértices comunes de tipo $(l,e)$. Cada uno se une a todos los vértices en A y en B cuya palabra tiene valor e en l.
* Para cada arista central crear s vértices privados, cada uno unido sólo a sus dos extremos.

No hay otras aristas. Todo triángulo contiene una arista central y un único vértice común o privado. Cada arista central tiene exactamente $tu+s=r$ testigos. Una arista de un vértice privado tiene un solo testigo. Para una arista de un vértice de tipo $(l,e)$ hay exactamente $b\binom{m-1}{t-1}$ testigos. Basta elegir las demás coincidencias entre las posiciones restantes y el índice de copia en el lado opuesto. Este número está entre uno y $N\le r$. El grafo G pertenece por tanto a $\mathcal G_r$.

El número de aristas centrales es $N b\binom mt\le N^2$. Hay $2Nmu$ aristas de vértices comunes. Así
$$
          e(G)\le 3Nr+(1+2s)N^2\le 4Nr                          \tag{2}
$$
para todo r grande, ya que $s<t=O(\log r)$ y $N\le r^{3/4}$.

## 3. El borrado necesita muchas aristas

Suponer que se han borrado a lo sumo $Nm/8000$ aristas y que las restantes pertenecen a lo sumo a $r-1$ triángulos cada una. Marcar en cada vértice de A o B las posiciones l donde perdió alguna arista hacia un vértice de tipo $(l,e)$. Sólo esas aristas originan marcas y cada una afecta a un solo vértice de A o B. Llamar malo a un vértice con más de $m/1000$ marcas. En las dos partes juntas hay a lo sumo $N/8$ vértices malos.

Fijar índices de copia i en A y j en B. Llamar W al conjunto de palabras x tales que $(x,i)$ en A y $(\bar x,j)$ en B son ambos buenos, donde $\bar x$ cambia todos los bits de x. Al promediar sobre las $b^2$ parejas de índices, el número esperado de palabras fuera de W es a lo sumo $2^m/8$. Se debe a que cada vértice malo puede excluir una palabra en b parejas de índices. Para al menos $b^2/2$ parejas se tiene por tanto $|W|\ge2^{m-1}$.

Para una de estas parejas, dar a cada $x\in W$ la unión $T_x$ de las marcas de $(x,i)$ y $(\bar x,j)$. Hay a lo sumo $m/500$ marcas. Por la sección 1 existen dos palabras x y $x'$ de W que distan t y coinciden en su conjunto común de marcas. Considerar ahora
$$
              (x,i)\text{ en A},\qquad (\bar x',j)\text{ en B}.          \tag{3}
$$
Las posiciones de coincidencia son exactamente las t donde x y $x'$ difieren. Ninguna es una posición marcada en ninguno de los dos extremos. Así (3) da una arista central en la que se conservan **ambas** aristas de cada uno de los $tu$ testigos comunes. Para satisfacer el nuevo máximo se tuvo que borrar la propia arista central o alguna arista de sus testigos privados, incluso cuando $s=0$, caso en el que sólo cabe la primera opción.

Las aristas centrales obtenidas para parejas distintas de índices son distintas. Sus aristas privadas también son disjuntas como conjuntos de aristas. Se necesitan pues al menos $b^2/2$ borrados, pero
$$
               \frac{b^2}{Nm}=\frac{2^m}{m}\longrightarrow\infty.
$$
Contradicción. Por (2) se ha de borrar una fracción mayor que $m/(32000r)$, que es $\Omega(\log r/r)$ con constante absoluta. Para los r restantes, en número finito, usar el grafo tripartito completo $K_{r,r,r}$. Cada arista tiene r triángulos y hace falta al menos un borrado. Ajustar la constante hacia abajo da una sola cota inferior para todos los $r\ge2$.

## 4. Comparabilidad con los máximos para r fijo

Recordamos el mecanismo de ampliación para que quede explícita su dependencia en r. En un grafo de $\mathcal G_r$ formar el grafo auxiliar sobre los triángulos, juntando dos cuando comparten una arista. El grado es a lo sumo $3(r-1)$. Una selección voraz de triángulos a distancia mutua al menos tres da al menos una fracción $1/(1+9(r-1)^2)$ de todos los triángulos, eliminando cada vez una bola de radio dos. La unión de las aristas de los seleccionados no contiene más triángulos. Uno adicional tendría que compartir aristas con al menos dos de los elegidos y los dejaría a distancia a lo sumo dos. Como el grafo inicial tiene al menos un triángulo por cada tres aristas,
$$
                F_{r+1}(n)\le (1+9(r-1)^2) F_2(n).
$$

Fijar r y usar el testigo anterior G de orden h. Dado n grande tomar $l=\lfloor n/h\rfloor$ y un grafo de l vértices con $F_2(l)$ aristas, cada una en un único triángulo. Sustituir cada vértice por h posiciones. Para cada triángulo colocar una copia de G entre las tres fibras, una parte por fibra, dejando las posiciones restantes sin usar en esa copia. Se pueden reutilizar las posiciones para triángulos diferentes. Completar el orden con vértices aislados. Cada arista pertenece a una sola copia, y cada triángulo del grafo resultante se proyecta a un triángulo de la base ya que no hay aristas internas a las fibras. Ese triángulo de la base determina una sola copia de G. Por tanto los números de testigos y los requisitos de borrado se calculan por separado en cada copia. La fracción mínima de borrado se mantiene.

Hay $F_2(l)/3$ copias. Además $F_2(l)\ge F_2(n)\binom l3/\binom n3$ tomando l vértices al azar y conservando sólo los triángulos completos en un ejemplo de orden n para $F_2(n)$. Esto da la comparabilidad afirmada con constantes que pueden depender de h y de r.

## 5. Cota superior de Alcántara

Incluimos el argumento para fijar la normalización. Borrar independientemente cada arista con probabilidad $z=\log(r)/r$, con logaritmo natural. A continuación borrar las aristas que todavía pertenezcan a r triángulos y por último las que hayan quedado sin triángulos. El último paso no deja sin testigos a otras aristas porque ninguna de las que borra participa en un triángulo actual. La fracción esperada borrada en el primer paso es z. Una arista inicialmente cubierta sólo puede quedar sin testigo en ese paso si una de las otras dos aristas de un triángulo fijado se borró, lo que cuesta a lo sumo $2z$ en esperanza por arista. La probabilidad de conservar r triángulos es a lo sumo $(1-z)^{2r+1}$, pues los r testigos usan otras $2r$ aristas distintas. Por cada arista que aún tiene r triángulos se paga su propio borrado y a lo sumo $2r$ aristas que pueden perder su último testigo por ello. La fracción total esperada es a lo sumo
$$
              3z+(2r+1)(1-z)^{2r+1}=O(\log r/r).
$$
El grafo restante pertenece a $\mathcal G_{r-1}$ y alguna elección no excede esa esperanza. ∎

## 6. Testigos densos de orden lineal en r

Repetir las secciones 2 y 3 con $a=\lfloor(\log_2 r)/48\rfloor$. Se tiene ahora
$$
 (\log_2 r)/16<m\le (\log_2 r)/8,\qquad N\le r^{3/8}.
$$
Todo el argumento de borrados funciona sin más cambio. La cantidad de vértices privados en un solo testigo es a lo sumo $sN^2=O(r^{3/4}\log r)=o(r)$.

Tomar $k=\lfloor r/N\rfloor$ copias de las partes A y B, sin aristas centrales entre copias distintas. Reutilizar en todas las copias **los mismos vértices** de tipo $(l,e)$ y los mismos vértices privados, indexando cada uno de estos últimos por la arista central en un solo patrón y por el número entre 1 y s. Se une cada testigo a los extremos que le correspondan en cada copia. Los vértices privados ya no tienen grado dos en el grafo global, pero sí en cada copia.

No hay aristas entre testigos. Todo triángulo incluye una arista central, cuyos extremos determinan la copia en la que se encuentran todas las aristas del triángulo. Cada arista pertenece a una sola copia. Se mantienen por tanto los límites de triángulos y se tiene que pagar el coste de borrado por separado en cada una, incluso si el subconjunto de aristas borradas se elige globalmente.

El número de vértices es a lo sumo
$$
              2kN+2mu+sN^2\le 2r+3r+o(r)\le6r.
$$
Añadir aislados hasta $6r$. Sólo las aristas de los tipos $(l,e)$ ya suman
$$
                 2kNmu\ge 2(r-N)(3r/2-m)\ge r^2
$$
para r grande. En este orden la cantidad de aristas es al menos $1/18$ del máximo porque $\binom{6r}2<18r^2$. La constante es absoluta, a diferencia de la extensión de la sección 4 a todos los órdenes grandes para cada r fijo.

## 7. Reducciones de más de una unidad

Para $1\le j<r$, definir $D(r,j)$ como antes cambiando la clase final a $\mathcal G_{r-j}$. De forma uniforme,
$$
                 D(r,j)=\Theta((j+\log r)/r).
$$
El mismo orden se obtiene si sólo se pide el máximo final, sin exigir ningún mínimo positivo en las aristas conservadas.

La cota de las secciones 1 a 3 sigue siendo necesaria. Además en $K_{r,r,r}$ hay $r^3$ triángulos y como máximo $3r^2$ aristas. Tras reducir el máximo a $r-j$ quedan a lo sumo $(r-j)r^2$ triángulos. Cada borrado destruye a lo sumo r, por lo que hay que borrar al menos $jr$ aristas. Para obtener ambas obstrucciones simultáneamente se puede usar la unión disjunta con el ejemplo de la sección 6, pues ambos tienen $\Theta(r^2)$ aristas.

Para la cota superior tomar $z=16(j+\log r)/r$. Si es al menos uno basta borrar todo. Si es menor, borrar con esa probabilidad, después borrar las aristas aún en más de $r-j$ triángulos y finalmente las que se hayan quedado sin testigo. Para una arista inicialmente en $b>r-j$ triángulos, el número X de testigos perdidos por eliminación de al menos una de las otras dos aristas tiene ley binomial de media
$$
                 \mu=b(2z-z^2)\ge (r/2)z=8(j+\log r).
$$
Para que la arista siga excediendo el límite se requiere $X<j$, pues $b\le r$. Ahora
$$
 \Pr(X<j)\le 2^j\mathbb E 2^{-X}\le 2^j e^{-\mu/2}\le r^{-4}.
$$
El recuento de la sección 5 da una fracción esperada de a lo sumo $3z+(2r+1)r^{-4}$ y prueba el resultado.

## 8. Un valor explícito válido desde r igual a dos

Con las constantes anteriores se obtiene para cada entero $r\ge2$ un ejemplo de **exactamente $6r$ vértices** con $e(G)\ge r^2$ y tal que reducir el máximo de triángulos por arista a $r-1$ obliga a borrar al menos la fracción
$$
                       \frac{\log_2 r}{512000 r}.                   \tag{3}
$$
Esta comprobación permite usar la versión de orden lineal sin tener que determinar umbrales implícitos.

Si $r\le 2^{4800}$, usar $K_{r,r,r}$ y añadir aislados. Por el conteo de la sección 7 con $j=1$ se pierde al menos $1/(3r)$, que basta. Si $r>2^{4800}$ usar los parámetros de la sección 6. Entonces $m>300$ y $r\ge2^{8m}$. El paso de palabras marcadas es válido ya para todo $m\ge300$. En efecto con
$$
        A=\tfrac12\cdot1.5\cdot1.26\cdot1.01\cdot1.02=0.973539
$$
se tiene $2\cdot301 A^{300}<1$ y $(302/301)A<1$, comprobables como desigualdades de enteros al quitar denominadores. Por inducción $2(m+1)A^m<1$. Esto basta al sumar la cota (1) sobre todos los grupos.

Para $m\ge300$ es inmediato por inducción que $1+2m\le 2^{2m}$. Así $(1+2s)N\le r$, $sN^2\le r$, $N\le r/2$ y $m\le r/2$. Se verifican (2) y los dos recuentos de la sección 6. El cociente $2^m/m$ es ya mayor que uno, suficiente para la contradicción por los borrados. Finalmente $m>(\log_2 r)/16$ en la sección 6, por lo que su fracción $m/(32000r)$ implica (3).

## 9. Un solo grafo de 6r vértices para todas las reducciones

La [segunda revisión de esta nota](../review-600-4.md) propuso el refuerzo siguiente. Para todo r hay un solo ejemplo con $6r$ vértices y al menos $3r^2$ aristas en el que cada reducción de j unidades del máximo, $1\le j<r$, exige borrar como mínimo la fracción
$$
                     \frac{j}{4r}+\frac{\log_2 r}{4096000r}.
$$
Para $r\le2^{4800}$ se deduce de la fracción $j/(3r)$ del tripartito completo con aislados. Si r es mayor, usar las secciones 6 y 8 con sólo $k=\lfloor r/(4N)\rfloor$ copias. Tenemos $N\le r/8$, $sN^2\le r/2$ y $r/8\le kN\le r/4$. Por ello esta parte del ejemplo tiene a lo sumo
$$
                  2kN+3r+sN^2\le4r
$$
vértices y $4kNr\le r^2$ como cota de aristas. Los $2mu=3(r-s)\ge r$ vértices comunes forman un conjunto independiente.

Escoger r de esos vértices y añadir un $K_{r,r,r}$ que los use como una de sus tres partes. Las otras dos partes son nuevas. La unión tiene a lo sumo $6r$ vértices y entre $3r^2$ y $4r^2$ aristas. Completar con aislados. Las aristas de los dos grafos son disjuntas y todos los triángulos pertenecen a uno solo de ellos, pues la intersección es independiente y no se ponen aristas entre los vértices exclusivos de cada grafo. Se deben borrar al menos $jr$ aristas en el tripartito y más de $kNm/8000\ge rm/64000$ en el grafo de palabras. La cota indicada resulta al dividir por $4r^2$ y usar $m>(\log_2 r)/16$.

## Control y alcance de las fuentes

Ejecutar `python3 -I -B experiments/600/check_extraction.py` desde la raíz. El [control](../../experiments/600/check_extraction.py) usa fracciones exactas para el umbral m igual a 300. Comprueba las evaluaciones de los polinomios en 924 y 48620 parejas ordenadas de palabras del mismo peso para p igual a 2 y 3. Para r de 20 a 23 se construyen dos bloques pequeños con testigos compartidos. Se recorren todas sus aristas y triángulos, verificando las incidencias para los cuatro restos de la división por cuatro. Estos ejemplos pequeños usan parámetros reducidos, no los de la cota asintótica.

La [revisión independiente por otra IA](../review-600-3.md) examinó las secciones 1 a 5 del primer borrador. La [otra lectura por IA](../review-600-4.md) comprobó las secciones 6 a 8 y el programa, y aportó el argumento de la sección 9, que contrasté por separado. Se unificó el tratamiento de los r pequeños usando el ejemplo tripartito. El [informe de Alcántara](https://erdosproblemaday.com/submission/grz42y) fue accesible con la declaración de su resultado y la revisión adjunta, que no certificó la parte de cota inferior. El texto externo enlazado en ese informe no pudo abrirse durante esta lectura. No se certifica prioridad bibliográfica ni se atribuye a la prueba anterior un alcance más allá de su enunciado registrado. Sin revisión humana ni formalización.
