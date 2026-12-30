# Los pasos de una corona no pueden conservar mucha energía aditiva

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md) y [progresiones de cuatro posiciones](pell.md). El primer argumento es una consecuencia del resultado externo sobre valores cuadrados de polinomios descrito abajo. El segundo, para una clase de parametrizaciones, es independiente de él.

## 1. Un límite absoluto para las progresiones

Sea $u\in\mathbb R$, y fijemos un intervalo de longitud menor que $1/4$. Tomemos cualquier conjunto B de sumas de índices $m+n$ de parejas de enteros positivos con
$$
              T_u(m,n)=(m+u)^2+(n+u)^2
$$
en el intervalo. Hay una constante absoluta L tal que B no contiene progresión aritmética no constante de longitud L.

Se usa como entrada la versión **para polinomios sobre los racionales**, grado dos, de *SquareValuesBound* de Alpöge, Anonymous y Claude, en [la ficha de verificaciones de Andrew Sutherland, registro SquareValues](https://math.mit.edu/~drew/alpoge-anon-claude/further/). La ficha del 16 de diciembre de 2026 la identifica como consecuencia adicional extraída de la fuente formal, bajo el nombre original isSquare_of_squareValues. No la incluimos entre las declaraciones compiladas por nosotros. Dice en el caso requerido que si un polinomio racional de grado a lo sumo dos toma valores cuadrados racionales en los primeros L enteros desde cero, es un cuadrado en $\mathbb Q[X]$. La versión de Büchi restringida a segunda diferencia dos no basta para aplicar esto.

Si hubiera una progresión $m_i+n_i=a+qi$, $0\le i<L$, $q\ne0$, poner $d_i=m_i-n_i$. Entonces
$$
                  d_i^2+(a+qi+2u)^2=2T_u(m_i,n_i).
$$
La segunda diferencia del miembro derecho tiene módulo menor que uno y la del izquierdo es entera. Se anula. Así $d_i^2$ es el valor en i de un mismo polinomio cuadrático racional de coeficiente principal $-q^2$, imposible para un cuadrado. Sólo hace falta escoger una pareja por posición.

## 2. Dispersión de las posiciones

Para intervalos de cualquier longitud fija W, con $b=|B|$ grande, hay una constante absoluta $c>0$ tal que
$$
 E(B)=\#\{x+y=z+t:x,y,z,t\in B\}
        \ll_W b^3\exp(-(\log\log b)^c).                            \tag{1}
$$
Tomamos las cuaternas ordenadas. En particular el cociente $|B+B|/b$ tiende a infinito con b, por Cauchy. Este resultado se aplica a las sumas de índices de las representaciones de un único entero por cualquier sucesión cuadrática con perturbación acotada. Completando cuadrados se obtiene un intervalo de longitud acotada. Las parejas con suma de índices fija son $O_W(1)$ por la fórmula de §1 aplicada a la diferencia de índices.

Primero trabajar en la longitud de §1. Escribir $E(B)=b^3/K$. Si $K\ge\sqrt b$ basta. En otro caso usar [Reiher y Schoen, teorema 1.2](https://arxiv.org/pdf/2308.10245#page=2), con parámetro de pérdida $1/4$, para obtener $A\subseteq B$ con
$$
   a=|A|\gg b/\sqrt K,\qquad |A-A|\le C K^4 a.
$$
La desigualdad de Plünnecke y Ruzsa da $|2A-2A|\le (CK^4)^4 a$. Aquí $2A=A+A$. Recordamos la prueba. Sea X una parte no vacía de A que minimiza $L'=|X-A|/|X|$. Para cualquier conjunto finito C' se cumple
$$
               |X+C'-A|\le L' |X+C'|.
$$
En efecto al incorporar cada nueva trasladada de X, si Y es la parte de X ya cubierta en esa trasladada por las anteriores, se añaden a lo sumo $|X-A|-|Y-A|\le L'(|X|-|Y|)$ puntos tras sumar $-A$. Tomando $C'=-A$ queda $|X-2A|\le (L')^2|X|$. Finalmente $|2A-2A||X|\le |X-2A|^2$ por fijar una representación de cada diferencia $v-w$ y enviar $(v-w,x)$ a $(x-v,x-w)$.

Tomar $N=10|2A-2A|$. Como en el [lema de modelo de Ruzsa, Green §5.3](https://people.maths.ox.ac.uk/greenbj/papers/additive-combinatorics.pdf#page=43), podemos llevar una parte de A de talla $\ge a/2$ a $[0,N)$ conservando hacia atrás las progresiones. En efecto existe un real $\theta$ con $\|\theta d\|>2/N$ para cada d no nulo de $2A-2A$, por longitud de la unión de excepciones. Usar $x\mapsto\lfloor N\{\theta x\}\rfloor$, incluso sobre todo A. Una igualdad de dos sumas en la imagen implica $\|\theta(x+y-z-t)\|<2/N$, luego la igualdad en A. Esto implica también inyectividad añadiendo un mismo sumando. Las igualdades de parejas consecutivas con dos veces el punto medio dan la preimagen de cada progresión.

Por [Leng, Sah y Sawhney, teorema 1.1](https://www.mit.edu/~asah/papers/2402.17995.pdf#page=1) para longitud fija $\max(5,L)$,
$$
             K^{-16}\ll a/N\ll\exp(-(\log\log N)^{c_0}).
$$
Como $N\ge a\gg b^{3/4}$ esto da (1) con un exponente c menor.

En la longitud general basta dividir el intervalo en $O_W(1)$ partes cortas y asignar cada suma de índices a una de ellas. Las energías de las clases de tamaño inferior a $\sqrt b$ cuestan individualmente $O(b^{3/2})$, y en las restantes se puede disminuir c otra vez. Para pasar de las energías de las clases a la total se usa la desigualdad triangular para $E^{1/4}$, que para un conjunto es la norma en $L^4$ del círculo de la suma de sus caracteres por ortogonalidad.

## 3. El límite de las alturas lineales

En [Pell §1](pell.md) la forma cuadrática no degenerada $C=x^2-17y^2$ determina $8Q^2$. El siguiente argumento del coordinador explica por qué no se puede ganar una quinta posición con la misma estructura.

Suponer que se buscan puntos de coordenadas $(S+b_i Q,D_i)$ con $b_i$ reales distintos y $D_i$ formas lineales homogéneas fijas en x,y. La igualdad de radios para dos posiciones fija $QS$ como forma cuadrática y por tanto obliga a
$$
                       D_i^2=A+b_i B-b_i^2 C/8
$$
con formas cuadráticas fijas A y B. Si las igualdades se dan en infinitas direcciones $[x:y]$ son identidades por homogeneidad. La matriz simétrica de cada forma a la derecha tiene determinante cero porque la izquierda es un cuadrado. Pero el determinante es un polinomio en $b_i$ de grado cuatro con término principal no nulo por no degeneración de C. Hay a lo sumo cuatro posiciones. El razonamiento no requiere que estén en progresión aritmética.
