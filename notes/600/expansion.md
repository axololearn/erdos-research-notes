# Expansión obligatoria en un óptimo de ganancia pequeña

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 600](https://erdosproblemaday.com/problem/600). Sea $r\ge2$ fijo. Un grafo admisible para $F_r(n)$ tiene n vértices y entre uno y $t=r-1$ vecinos comunes, llamados testigos, en cada arista. El máximo de sus números de aristas es $F_r(n)$. Consideramos un grafo admisible G y escribimos
$$
          m=e(G),\quad d=2m/n,\quad p=d/n,\quad g=1+F_{r+1}(n)-m.
$$

**Proposición.** Para $d\to\infty$ y $g=o(d)$ existen constantes $c,\beta>0$ que dependen sólo de r, tales que para todo A con $1\le a=|A|\le n/2$ y para n suficientemente grande,
$$
 e_G(A,\overline A)\ \ge\
 \begin{cases}
    c a d & a\le\beta n\ \text{o}\ r=2,\\
    c p a d & \text{siempre}.
 \end{cases}                                                             \tag{1}
$$
En particular G es conexo, tiene diámetro $O_r(1+\log(1/p))$ y las raíces de su paseo aleatorio simple, excluida la raíz trivial 1, tienen módulo como máximo $1-c p$. Para $r=2$ el límite superior es $1-c$. Se puede disminuir c entre afirmaciones.

Así un fallo de cualquiera de estas condiciones de expansión, con las constantes de la prueba, fuerza ya una ganancia de orden al menos d pasando de $F_r$ a $F_{r+1}$ si G es óptimo. En tal óptimo $d=n^{1-o(1)}$ por la construcción de Behrend y Ruzsa–Szemerédi, y $p=o(1)$ por remoción de triángulos. El resultado no descarta óptimos con las propiedades de expansión indicadas.

## 1. Costes de aislar y sustituir una parte

Sean $\delta$ y $\Delta$ los grados mínimo y máximo. Por las [desigualdades de clonado](vecindades.md#qué-cuesta-suprimir-y-clonar),
$$
                 \Delta\le(3/2+o(1))d,\qquad
                 (1+t/2)\delta\ge\Delta-o(d).                             \tag{2}
$$
En efecto, borrar x pierde su grado y las $s(x)$ aristas de testigo único x. Luego clonar un vértice de grado máximo aporta al menos $\Delta-t-1$ salvo que x fuese ese vértice, caso trivial para la cota $\Delta\le d(x)+s(x)+g+t+1$. Basta usar $\sum_x s(x)\le m$ y $s(x)\le td(x)/2$.

Fijar el corte $A,B$ y poner $b=|B|=n-a$, $l=e_G(A,B)$. Borrar las l aristas del corte y las interiores que queden sin testigos da dos grafos H y K admisibles en A y B. En total se pierden a lo sumo $(1+2t)l$ aristas, pues cada triángulo destruido tocó el corte y cada arista borrada por falta de testigo ya no está en ningún triángulo. Escribir $k=e(K)$. Entonces
$$
       m-k\le e_G(A)+(1+2t)l\le a\Delta/2+(1+2t)l .                        \tag{3}
$$

Sustituir A por una segunda copia de a vértices distintos de K elegidos uniformemente. Unir todas las copias de extremos adyacentes. Como en [mínimos móviles](moviles.md#1-pérdida-para-dos-órdenes), cada arista de K da en esperanza al menos $1+2\theta$ aristas para $\theta=a/b$. Si una arista proyectada tiene ahora más de $t+1$ testigos, al menos dos de los testigos originales se duplicaron. La probabilidad es a lo sumo $\binom t2\theta^2$. Borrar las como máximo cuatro copias de cada arista en esa situación y, al acabar, las aristas sin testigo. Cada copia retirada en la primera fase estaba en a lo sumo $2t$ triángulos, luego el coste medio total no supera $C\theta^2 k$ con $C=4(1+4t)\binom t2$. Por consiguiente
$$
                 g+(1+2t)l\ge (2\theta-C\theta^2)k-a\Delta/2 .             \tag{4}
$$

Si $l\ge ad$ no hay nada que probar. En otro caso, para $a\le\beta n$ se tiene por (2) y (3) que $k\ge(1-O_r(\beta))nd/2$, y $\theta\le2\beta$. Así el lado derecho de (4) es al menos
$$
                    (1-O_r(\beta)-3/4-o(1))ad.
$$
Fijar $\beta>0$ suficientemente pequeño da la primera cota de (1) en este rango.

Cuando $r=2$ se tiene $C=0$. Para todo $a\le n/2$, al sumar grados sobre B resulta $2k\ge b\delta-(1+4t)l$ por las aristas internas de B borradas. Usar (4) con $\theta\le1$ y después (2) da
$$
   g+(2+6t)l\ge a(\delta-\Delta/2)\ge (1/6-o(1))ad .
$$
Esto completa el caso $r=2$.

## 2. Unir dos partes no isomorfas

Considerar $\beta n\le a\le n/2$ para r cualquiera. Basta tratar $l\le c_0 ad$ con $c_0$ suficientemente pequeño en función de r. Por (2), los grados medios de H y K son $\gg_r d$, pues cada parte pierde en la suma de sus grados a lo sumo $2(1+2t)l$. Todos los grados son $O_r(d)$. En H tomar un vértice con grado al menos la media. Su vecindad induce grado máximo t y contiene un independiente I de tamaño $\gg_r d$ por selección voraz.

En K hay $\gg_r b$ vértices de grado $\gg_r d$ por el grado medio y el máximo. Tomar tantos como se pueda sin exceder $|I|$ y asignarles distintos centros de I. Se han escogido $\gg_r d$ vértices de K porque $b\ge n/2\ge d/2$. La vecindad de cada escogido en K induce grados entre uno y t. Seleccionar en ella un emparejamiento inducido con $\gg_r d$ aristas. Basta ir escogiendo una arista y descartando todas las incidentes en sus extremos o sus vecinos, a lo sumo $2t(t+1)$ por paso. Una arista de K aparece en como máximo t emparejamientos, pues cada vértice escogido al que corresponde es un testigo suyo. Conservar una sola aparición de cada arista repetida deja emparejamientos inducidos disjuntos en aristas con $\gg_r d^2$ aristas en total.

Unir cada centro asignado a los extremos del emparejamiento correspondiente. Cada nueva arista tiene exactamente un testigo, el otro extremo de su pareja. Un triángulo con dos puntos de H requeriría dos centros adyacentes, y los demás usan la condición de emparejamiento inducido. Cada arista antigua adquiere a lo sumo un testigo por la eliminación de repeticiones. Esta modificación aporta $\gg_r d^2$ aristas sobre la unión disjunta de H y K, luego
$$
                    g+(1+2t)l\gg_r d^2\ge p a d .
$$
Esto prueba (1).

## 3. Diámetro

La conexidad se sigue de (1). Si una bola tiene a lo sumo $\beta n$ vértices, el radio siguiente la multiplica al menos por $1+cd/\Delta$, contando las aristas de salida. En radio uno ya hay al menos $\delta$ vértices. Por (2) basta por tanto un radio $R=O_r(1+\log(1/p))$ para que toda bola tenga más de $\beta n$ vértices. En un camino geodésico elegir vértices a distancia $2R+1$ sucesivamente. Sus bolas de radio R son disjuntas y hay menos de $1/\beta$ de ellas.

## 4. El hueco espectral

Escribir $w_x=d_G(x)/(nd)$, una probabilidad comparable a $1/n$ por (2), y
$$
        \mathcal E(f)=\frac1{nd}\sum_{xy\in E(G)}(f(x)-f(y))^2 .
$$
Cada arista se cuenta una vez. La raíz más negativa se controla separadamente. En cada triángulo la suma de los tres cuadrados $(f(x)+f(y))^2$ sobre sus lados domina la suma de los cuadrados de sus valores en los vértices, por expansión. Cada arista pertenece a lo sumo a t triángulos y cada x a por lo menos $d_G(x)/2$. Luego
$$
       \frac1{nd}\sum_{xy\in E(G)}(f(x)+f(y))^2
                      \ge\frac1{2t}\sum_x w_x f(x)^2 .
$$
El espectro del paseo es real por autoadjunción con respecto a w y esa forma corresponde a la identidad más el paseo. Sólo queda la cota por arriba.

Poner $h=p$ si $r>2$ y $h=1$ si $r=2$. Por (1) y (2), el número de aristas que salen de cualquier conjunto S de peso a lo sumo $1/2$, dividido por $nd$, es $\gg_r h\,w(S)$, aplicando (1) al lado de menor cardinalidad. Para $|S|\le\beta n$ el mismo cociente es $\gg_r w(S)$ aunque no se imponga el límite de peso.

Primero, si u es no negativa y tiene soporte de cardinalidad a lo sumo $\beta n$, entonces
$$
                          \sum_x w_x u(x)^2\ll_r\mathcal E(u).              \tag{5}
$$
En efecto, sumar la cota de salida de los conjuntos $\{u^2>s\}$ integrando para $s>0$. Se obtiene una cota inferior de orden $\sum w_xu(x)^2$ para la suma de $|u(x)^2-u(y)^2|$ sobre las aristas dividida por $nd$. Por Cauchy dicha suma normalizada no supera $(2\mathcal E(u)\sum w_xu(x)^2)^{1/2}$.

Sea f de media cero y segundo momento uno respecto de w. Restar una mediana y tomar la parte positiva o la parte negativa en valor absoluto, eligiendo la de mayor segundo momento. Se obtiene v no negativa con $w(v>0)\le1/2$, $\sum w_x v(x)^2\ge1/2$ y $\mathcal E(v)\le\mathcal E(f)$. Basta estudiar el caso $\mathcal E(f)$ menor que una constante suficientemente pequeña en función de r. Si $|\{v>1/4\}|\le\beta n$, aplicar (5) a $(v-1/4)_+$, cuyo segundo momento es al menos $1/4-1/16$, pues $v^2\le2(v-1/4)_+^2+1/8$. Ello daría contradicción. Así $|\{v>1/4\}|>\beta n$.

Dividir $[0,1/4]$ en más de $1/\beta$ intervalos iguales de longitud L, usando el menor entero estrictamente mayor que $1/\beta$. Alguno, de extremos $a_0,b_0$, tiene a lo sumo $\beta n$ valores de v en su interior. Poner
$$
       z=\min(L,(v-a_0)_+),\qquad u=\min(z,L-z).
$$
La función u tiene el soporte requerido por (5) y $\mathcal E(u)\le\mathcal E(f)$ por contracción. Así el conjunto $L/4\le z\le3L/4$ tiene peso $O_r(\mathcal E(f)/L^2)$. El corte $\{z>L/2\}$ tiene peso $\gg_r1$ por (2) y por la cuenta de valores mayores que $1/4$, y peso a lo sumo $1/2$ porque está en $\{v>0\}$. Cada arista del corte o toca el conjunto intermedio o exige un salto de tamaño al menos $L/2$ en v. Así el tamaño del corte dividido por $nd$ es $O_r(\mathcal E(f)/L^2)$ y a la vez $\gg_r h$. Con $L\gg_r1$ queda $\mathcal E(f)\gg_r h$. Por el cociente de Rayleigh se obtiene el hueco anunciado, de orden al menos h sin elevar al cuadrado la pérdida de la segunda línea de (1).
