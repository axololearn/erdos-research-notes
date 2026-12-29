# La eficiencia es estrictamente sublineal en z si cada arista requiere testigo

29 de diciembre de 2026 UTC. Complemento de [eficiencia](eficiencia.md) para [Erdős 600](https://erdosproblemaday.com/problem/600). Se mantienen los grafos G, su base H y los bloques sobre tres fibras de $A=12z^3$ posiciones. Las modificaciones conservan la proyección a H y se exige que cada arista final tenga **uno o dos testigos**. Escribir
$$
     \xi=\frac{F_3(3A)}{A^2}+\frac1z,\qquad \delta=\xi^{1/5}.
$$
Para z grande, con B borrados de aristas originales se pueden insertar a lo sumo
$$
                         O( B z\delta )=o(Bz)                             \tag{1}
$$
aristas nuevas, uniformemente en el presupuesto. En efecto $F_3(m)=o(m^2)$ por el [lema de remoción de triángulos](vecindades.md#enunciado). La cota inferior $Bz^{1-o(1)}$ de la nota anterior es compatible con (1). No se obtiene una pérdida de potencia fija.

## Las incidencias de cada bloque

Cada bloque anterior a la modificación es tripartito. Entre dos fibras está la relación de adyacencia de la [plantilla regular](regular.md#1-la-plantilla), con sendas permutaciones de las posiciones. Sus conexiones son un número absoluto de relaciones bipartitas entre partes de $z^3$ posiciones. Cada relación es una de las tres parejas posibles entre puntos, planos y centros de [una incidencia](plantilla.md#una-incidencia), con las biyecciones particulares de las partes. No se necesita compatibilidad entre distintas relaciones. En cada una el grado es $z^2$ y dos posiciones distintas del mismo lado tienen a lo sumo z vecinos comunes **dentro de esa relación**.

Para comprobar la última propiedad basta ver que, tras biyecciones en los dos lados, la ecuación es la de punto y plano $y=a(u)+b$. Para punto y centro se resta la forma cuadrática $Q(u)$ de la altura. Para plano y centro se usa $b=r-Q(B^{-1}(a-p))$, donde $B^{-1}$ designa la inversa de $v\mapsto B(v,\cdot)$ en la notación de la incidencia. Al desarrollar la forma cuadrática en $a-p$, sus términos puros se absorben en las dos alturas y queda una forma bilineal no degenerada. En la ecuación punto y plano dos puntos de igual coordenada u y alturas distintas no tienen plano común, y para u distintas queda una ecuación lineal no trivial en los dos coeficientes, con z soluciones. Lo mismo vale para dos planos.

Para un conjunto S de un lado, sea $d_S(w)$ el número de vecinos de w en S. Por el recuento de parejas y la regularidad,
$$
 \sum_w d_S(w)^2\le z^2|S|+z|S|^2,\qquad
 \sum_w(d_S(w)-|S|/z)^2\le z^2|S|.                                      \tag{2}
$$
En particular para conjuntos S,T de los lados, el número de aristas antiguas de la relación cumple
$$
                  e(S,T)\ge |S||T|/z-z\sqrt{|S||T|}.                    \tag{3}
$$

## Recuento dentro de un bloque

Fijar un bloque con b borrados. Toda arista final de este bloque tiene uno o dos testigos en él por proyección. Si $b\ge\delta^4 z^5$, el total de aristas finales del bloque está acotado por
$$
                F_3(3A)\le \delta^5 A^2=O(\delta z b).
$$
En lo sucesivo $b<\delta^4 z^5$. Para una posición x escribir $b_x$ para el número de borrados incidentes en este bloque, y llamar X al conjunto de posiciones con $b_x\ge\delta z^2$. Así $|X|\le2b/(\delta z^2)$.

Cada arista nueva xu pierde al menos $z/8-2$ testigos antiguos. En uno de sus extremos, digamos x, se han borrado conexiones a al menos $z/20$ de ellos para z grande. Sean S los vecinos antiguos eliminados en x. La cantidad de u que tienen primitivamente al menos $z/20$ contactos con S es
$$
                         O(b_x+b_x^2/z).
$$
En efecto, en una de las relaciones de la primera sección debe haber al menos una fracción constante de esos contactos y se aplica la primera cota de (2) con la parte correspondiente de S. Hay sólo un número absoluto de relaciones. Las aristas nuevas con ambos extremos fuera de X suman así
$$
         O\left(\sum_{x\notin X}(b_x+b_x^2/z)\right)
                   = O(\delta z b),
$$
porque $1/z\le\delta^5$ y $\sum_x b_x=2b$. Las aristas con ambos extremos en X son a lo sumo $|X|^2=O(b\delta^2 z)$ por la cota sobre b.

Considerar ahora una arista nueva entre X y su exterior. Exigir un testigo es esencial en este paso. Todo triángulo que la contiene y tiene dos puntos de X usa una arista interna de X. Los triángulos con un solo punto de X y arista exterior nueva se cobran a las nuevas exteriores ya contadas. Cada arista recibe a lo sumo dos triángulos y por triángulo se cubren a lo sumo tres aristas. Ambos cargos cuestan $O(\delta z b)$.

Quedan los triángulos con punto $x\in X$ y una arista antigua conservada entre sus dos vecinos exteriores. Para x fijo, en cada una de las relaciones bipartitas entre las otras dos fibras, sean S,T sus conjuntos de vecinos finales exteriores en las partes respectivas. Toda arista antigua entre S,T se borró o forma triángulo con x. Por ello $e(S,T)\le b+2\min(|S|,|T|)$ en esa relación. Si $w=\sqrt{|S||T|}$, por (3)
$$
              w^2\le zb+(z^2+2z)w,\qquad
              w=O(\sqrt{zb}+z^2)=O(\delta^2 z^3).
$$
La última cota usa $b<\delta^4z^5$ y $1/z\le\delta^5$. De cada relación resultan a lo sumo $2\min(|S|,|T|)\le2w$ triángulos. Hay un número absoluto de relaciones. Sumando sobre X se obtienen $O(|X|\delta^2z^3)=O(\delta z b)$ triángulos, que cubren todas las aristas pendientes.

Esto prueba la cota por bloque. Los conjuntos de aristas de los bloques son disjuntos y el total de sus borrados es B. Al sumar se obtiene (1). Si se permitieran cero testigos, el argumento de los triángulos de cruce no se aplicaría y seguiría disponible la cota $O(Bz)$ de la nota anterior.

## Mejora del exponente por varianza

La revisión independiente propuso el siguiente ajuste que permite sustituir $\delta$ en (1) por $\delta'=\xi^{1/3}$. Fijar una cota absoluta J sobre la cantidad de relaciones en un bloque y $a=1/(20J)$. Tomar $X=\{x:b_x\ge az^2/2\}$. Fuera de X la media $|S|/z$ de cada relación del recuento anterior es menor que $az/2$. Si una arista nueva se cobra a ese extremo por perder al menos $z/20$ testigos, alguna relación da $d_S(u)\ge az$. Así la segunda desigualdad de (2) limita el número de u en esa relación por $4|S|/a^2=O(b_x)$. Las aristas nuevas con ambos extremos exteriores son $O(b)$.

Usar el umbral $b\ge(\delta')^2 z^5$ para los bloques grandes. En ellos $F_3(3A)\le(\delta')^3 A^2=O(\delta' z b)$. En los pequeños $|X|=O(b/z^2)$, por lo que $|X|^2=O(b(\delta')^2 z)$. Al contar los triángulos restantes, $w=O(\sqrt{zb}+z^2)=O(\delta' z^3)$ y $|X|w=O(\delta' z b)$. Esto prueba la mejora.
