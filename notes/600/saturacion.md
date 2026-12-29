# Grafos casi cuadráticos que no admiten ninguna arista nueva

29 de diciembre de 2026 UTC. Obstrucción a un método para [Erdős 600](https://erdosproblemaday.com/problem/600). Todos los grafos son simples. Denotar por $c(x,y)$ el número de vecinos comunes de x e y. En una arista es su número de triángulos.

## Enunciado y límite de la conclusión

Hay una sucesión de grafos G de órdenes n crecientes y con al menos $n^2\exp(-O(\sqrt{\log n}))$ aristas tales que, para vértices distintos,
$$
 c(x,y)=1\quad\text{si }xy\in E(G),\qquad
 c(x,y)\ge5\quad\text{si }xy\notin E(G).                         \tag{1}
$$
En particular tienen diámetro dos.

Para cada entero fijo $r\ge2$ se obtienen grafos del mismo orden de densidad en los que cada arista pertenece a $r-1$ triángulos y cada pareja no adyacente tiene al menos $5(r-1)>r$ vecinos comunes. Basta sustituir cada vértice por $r-1$ copias independientes y cada arista por todas las aristas entre las copias correspondientes. Se multiplican por $r-1$ los números de vecinos comunes de vértices de distinto origen. Las copias del mismo vértice tienen como vecinos comunes a todos sus vecinos, al menos $5(r-1)$ por el grado mínimo de la construcción.

Así no se puede añadir ni una arista, incluso añadiendo muchas a la vez, y satisfacer la cota de r triángulos por arista. Cada arista añadida necesitaría perder en el proceso por lo menos $5(r-1)-r$ de los vecinos comunes iniciales, lo que obliga a eliminar al menos esa cantidad de aristas originales. No afirmamos que estos grafos sean extremales. La conclusión no compara directamente los dos máximos de Erdős.

La construcción tiene tres pasos. Primero se da un grafo de alta densidad en el que casi todos los tipos de parejas no adyacentes tienen ya un vecino común. Los tipos pendientes admiten un recubrimiento económico por conjuntos independientes. Luego se completan todos los testigos de distancia dos sin crear un segundo triángulo en ninguna arista. Finalmente se amplía el número de vecinos comunes de las parejas no adyacentes.

## Un grafo auxiliar en 27 vértices

Usaremos el complemento del grafo de Schläfli, descrito aquí para comprobar sólo las propiedades necesarias. Hay vértices $A_i,B_i$ para $1\le i\le6$ y $C_e$ para las 15 parejas e de índices. Unir $A_i$ con $B_j$ si $i\ne j$, unir $A_i,B_i$ con $C_e$ si $i\in e$, y unir $C_e,C_f$ si e y f son disjuntas. No hay más aristas.

Todos los grados son diez. Las aristas de tipo AB tienen como único testigo $C_{\{i,j\}}$, las de tipo AC o BC tienen el del otro tipo A o B en el segundo índice de la pareja, y dos parejas disjuntas tienen como único testigo la pareja complementaria. Entre dos A distintos hay cuatro B comunes y un C, y análogamente entre dos B. Para $A_i,B_i$ hay cinco C comunes. Para $A_i,C_e$ con $i\notin e$ hay dos B y tres C, y lo mismo intercambiando A y B. Para dos parejas de índices que se cortan hay un A, un B y tres C.

Para $s\ge1$ sea $D_s$ el grafo sobre las $27^s$ palabras de longitud s donde dos palabras son adyacentes si en **cada** coordenada hay una arista del grafo anterior. Su grado es $10^s$. Los números de vecinos comunes se multiplican por coordenadas, incluyendo el factor diez para dos letras iguales. Por tanto $D_s$ cumple (1).

## Paso 1. Un núcleo denso y testigos para sus parejas entre partes

Partir de un grafo tripartito H con m vértices por parte, en el que cada arista está en un solo triángulo y cada dos partes tienen al menos $m^2\exp(-O(\sqrt{\log m}))$ aristas. Recordamos la construcción clásica de [Ruzsa y Szemerédi](https://www.its.caltech.edu/~dconlon/RemSurvey.pdf#page=1) para tener explícitos los parámetros que usaremos.

Para un entero l creciente tomar $b=2^l$, $m=4(2b)^l+1$ y los enteros con l cifras de base $2b$ entre cero y $b-1$ cada una. La mayor clase de igual suma de cuadrados de las cifras tiene tamaño al menos $b^l/(lb^2+1)$. Su conjunto de enteros S no tiene progresiones no constantes de tres términos módulo m. No hay vuelta modular ni acarreos en la ecuación entre la suma de dos y el doble del tercero, y el punto medio de dos vectores distintos de la misma esfera no está en ella. En tres copias de $\mathbb Z/m\mathbb Z$ usar las aristas de los triángulos
$$
                   x,\quad x+u,\quad x+2u,\qquad u\in S.
$$
Cada arista determina x y u, pues m es impar. Cualquier triángulo exige dos diferencias de S de suma igual al doble de una tercera, por lo que es uno de los indicados. En cada pareja de partes hay $m|S|$ aristas, con $|S|\ge m\exp(-O(\sqrt{\log m}))$.

El núcleo tiene tres partes de tamaño $m^2$, cada una de las cuales es el cuadrado cartesiano de una parte de H. Dos vértices en partes distintas son adyacentes si las dos parejas de coordenadas correspondientes son aristas de H. Cada arista sigue teniendo un solo testigo, en la tercera parte. Hay $3(m|S|)^2$ aristas.

Haremos seis ampliaciones, una por cada elección de dos partes distintas del núcleo, sin orden, y de una de las dos coordenadas. Cada ampliación usa vértices nuevos propios. Escribir las partes elegidas como $X=(a,b)$ e $Y=(c,d)$, poniendo primero la coordenada elegida en cada caso. Las cuatro letras recorren conjuntos de tamaño m. Para cada pareja $a,c$ crear dos posiciones $Z_X(a,c)$ y $Z_Y(a,c)$, que reciben **el mismo vértice** si a y c no son adyacentes en H, y dos vértices distintos en otro caso. Crear también las partes nuevas $P=(b,c)$ y $Q=(a,d)$. Añadir las aristas de los triángulos
$$
 X(a,b),\quad Z_X(a,c),\quad P(b,c)
$$
para todos los a,b,c, y
$$
 Y(c,d),\quad Z_Y(a,c),\quad Q(a,d)
$$
para todos los a,c,d.

Cada arista nueva en una de estas dos listas tiene un solo testigo en esa lista porque igualar la coordenada compartida entre dos posiciones fija las tres letras en conjunto. No hay aristas entre vértices nuevos de ampliaciones diferentes. Dentro de la misma ampliación la única posibilidad de triángulo adicional es $X,Y,Z$ con Z compartido. Esto exigiría que a,c fueran simultáneamente adyacentes y no adyacentes en H. Tampoco se añade ninguna arista entre vértices del núcleo. Así se conserva la unicidad.

Denotar por F el grafo obtenido y por $N=|V(F)|=\Theta(m^2)$ su orden. Cada pareja no adyacente del núcleo en partes distintas ya tiene un testigo común, porque alguna coordenada falla y da una posición Z compartida. Además F tiene las dos propiedades siguientes.

* Los vértices se dividen en un número absoluto de partes independientes. Basta separar en cada ampliación los tres tipos de Z, compartidos, exclusivos de X y exclusivos de Y, además de sus partes P y Q.
* Hay una lista de $O(\log N)$ conjuntos independientes en F tal que toda pareja de vértices distintos sin vecino común **que no sea arista** pertenece a uno de ellos. En efecto, incluir cada parte y las uniones de partes sin aristas entre ellas. Entre las otras partes, salvo la pareja de partes del núcleo ya tratada, las aristas están dadas exactamente por igualdad de una coordenada, aun si se restringió la lista de vértices de Z. Codificar los m valores de esa coordenada por $\lceil\log_2 m\rceil$ bits. Para cada bit y cada una de las dos orientaciones, tomar los vértices con ese bit cero en una parte y uno en la otra. Su unión es independiente y alguna elección cubre cada desigualdad de coordenadas.

## Paso 2. Completar el diámetro

Escoger $q=27^s$ entre $100\log N$ y $2700\log N$, aumentando la constante si fuera necesario. Trabajar en el cuerpo de q elementos y tomar
$$
 Q(u)=u_1^2-\nu u_2^2
$$
con $\nu$ no cuadrado. Se reutiliza la letra Q para esta forma sólo en este paso. Es anisótropa, es decir, sólo toma el valor cero en cero. Representa todo t del cuerpo porque los dos conjuntos de valores de $u_1^2$ y $t+\nu u_2^2$ tienen ambos tamaño $(q+1)/2$. Cada valor tiene a lo sumo $2q$ preimágenes. Poner $B(u,v)=Q(u+v)-Q(u)-Q(v)$, forma bilineal no degenerada.

### Incidencias en una copia

Para cada vértice x de F preparar una copia del siguiente grafo bipartito. A un lado hay puntos $(u,y)$ con $u\in\mathbb F_q^2$, $y\in\mathbb F_q$. Al otro hay planos $(a,b)$ con a una forma lineal sobre $\mathbb F_q^2$ y b escalar. Se unen por incidencia, $y=a(u)+b$. El punto $o=(0,0)$ representa x. Entre copias conservar sólo las aristas de F entre los puntos o correspondientes.

Hay $q^3$ colores $(p,r)$, con p una forma lineal y r escalar. A cada color le corresponden los puntos de
$$
 f(u)=Q(u)+p(u)+r
$$
y los planos tangentes en v, de coeficientes
$$
              a=B(v,\cdot)+p,\qquad b=r-Q(v).
$$
El punto de parámetro u está en el plano de parámetro v exactamente cuando $Q(u-v)=0$, o sea $u=v$. Por tanto el color da un emparejamiento inducido. Cada arista de incidencia pertenece a uno solo de estos emparejamientos, pues u y a determinan p y luego b determina r.

Añadir $q^3$ vértices comunes a todas las copias, llamados centros, sin aristas entre ellos. En cada copia elegir una biyección entre centros y colores, que podrá variar de copia en copia. Cada centro se une a los dos extremos de todas las aristas de su color en esa copia. Dentro de cada copia, toda arista de incidencia tiene ahora un triángulo, y cada arista de un centro tiene exactamente el testigo de su emparejamiento. Exigiremos que para $xy\in E(F)$ los puntos originales de x e y tengan conjuntos disjuntos de centros vecinos. Así no aparecen nuevos triángulos con aristas entre copias.

A cada punto o plano le corresponden $q^2$ colores incidentes. Para los puntos se elige p y se despeja r, y para los planos se elige v y se despejan p y r. Los colores incidentes en o son $P_0=\{(p,0)\}$. Para cualquier otro vértice de la copia, a lo sumo $2q$ de sus colores están en $P_0$. Para un punto distinto es la ecuación $p(u)=y-Q(u)$, con a lo sumo q soluciones cuando $u\ne0$ y ninguna si $u=0,y\ne0$. Para un plano es $Q(v)=-b$.

### Las parejas internas y las parejas con centros

En cada clase de puntos con u fijo unir sus q elementos según $D_s$. Hacer lo mismo en cada clase de planos con a fijo. Antes de estas uniones dos puntos de una clase no tenían vecinos comunes. No hay plano que contenga a ambos ni color que tome dos valores de altura para el mismo u. Tampoco dos planos de la misma clase compartían punto o color, porque p y a fijan v. En cada clase hay a lo sumo un vértice con aristas a otras copias. Por tanto las nuevas aristas no crean triángulos con antiguas. Dos aristas nuevas en un triángulo obligan a los tres vértices a pertenecer a la misma clase. La propiedad de un solo triángulo por arista se conserva y en estas clases queda cubierto el diámetro por $D_s$.

Dos puntos con parámetros u distintos tienen algún plano común. Dos planos con a distintas tienen algún punto común. Un punto $(u,y)$ y un plano $(a,b)$ siempre tienen un color común, pues basta resolver
$$
                     Q(u-v)=y-a(u)-b
$$
y tomar el color del plano tangente en v con esos coeficientes. Para cada centro y cada punto hay un plano vecino de ambos. En efecto, con el color fijado por el centro, la condición de incidencia del punto con un plano tangente en v es $Q(u-v)=f(u)-y$. Para cada centro y cada plano hay un punto vecino de ambos, por la misma ecuación cuadrática tras completar el cuadrado en $Q(u)+(p-a)(u)+r-b=0$.

### Elección de las biyecciones

Para cada x se elige primero el conjunto $W_x$ de $q^2$ centros que corresponderán a $P_0$ en su copia. Dar un centro distinto a cada conjunto independiente de la lista del primer paso y ponerlo en todos los $W_x$ de sus miembros. Estos centros prescritos son $O(\log N)$, menos de $q^2/8$ para N grande. Repartir los demás centros en depósitos disjuntos de tamaños tan iguales como sea posible, uno por parte independiente de F. Completar cada $W_x$ con una muestra uniforme sin reposición de su depósito, independiente de las otras muestras. Así $W_x\cap W_y$ es vacío en cada arista de F, y no vacío en las parejas de F sin vecino común que se debían cubrir.

Podemos exigir además
$$
                |W_x\cap W_y|\le q^2/2\qquad(x\ne y).
$$
Para dos vértices en la misma parte, tras fijar la primera muestra, la probabilidad de que la segunda contenga al menos $\lceil q^2/3\rceil$ elementos de la primera es a lo sumo $2^{q^2}(C/q)^{\lceil q^2/3\rceil}$ para una constante C, por unión sobre subconjuntos y porque el depósito tiene tamaño $\gg q^3$. Esta cota sumada sobre $N^2$ parejas tiende a cero. Para partes distintas sólo coinciden centros de la lista prescrita.

Fijar tales W. En cada copia asignar los centros de $W_x$ uniformemente a $P_0$ y los restantes a los demás colores, de manera independiente entre copias y entre las dos asignaciones. Verificamos las parejas pendientes.

* Para dos copias distintas, sus dos puntos o están cubiertos por la lista, por los testigos de F o por su propia adyacencia. En cualquier otra pareja, al menos uno de los dos vértices es distinto de o, digamos el de la copia y. Considerar primero la asignación en x. De los $q^2$ centros vecinos del primer vértice, al menos $q^2/2$ quedan fuera de $W_y$ si ese vértice es o. Si no lo es, se necesita también controlar el azar en la primera copia. Para este segundo caso considerar los centros fuera de $W_x\cup W_y$ vecinos del primer vértice. Sus vecinos fuera de $W_x$ forman una muestra uniforme de tamaño $l\ge q^2-2q$. La probabilidad de que al menos $\lceil q^2/3\rceil$ de esos centros estén en $W_y$ es a lo sumo $2^{q^2}(2/q)^{\lceil q^2/3\rceil}$, por la misma cota de subconjuntos. Salvo esa excepción quedan al menos $q^2/2$ centros vecinos fuera de $W_y$. Una vez fijada la primera asignación, el segundo vértice recibe fuera de $W_y$ al menos $q^2-2q$ centros uniformes. La probabilidad de no tocar esos $q^2/2$ es a lo sumo
$$
          \left(1-\frac{q^2/2}{q^3-q^2}\right)^{q^2-2q}
          \le e^{-q/3}.
$$
La suma de los errores sobre $O(N^2q^6)$ parejas tiende a cero.
* Para dos centros distintos, en una copia sus colores tienen partes lineales distintas salvo con probabilidad a lo sumo $1/q^2$. Si ambos están en $W_x$ las partes lineales son siempre distintas. Si uno está dentro y el otro fuera la probabilidad de igualdad es $1/q^2$, y si ambos están fuera es $(q-2)/(q^3-q^2-1)\le1/q^2$. Dos funciones de partes lineales distintas coinciden en algún u y dan un punto vecino común. Por independencia entre copias la probabilidad de fallo para alguna pareja de centros es a lo sumo $q^6 q^{-2N}$.

Las dos estimaciones dan una elección simultánea. El grafo J obtenido tiene un solo triángulo por arista, diámetro dos y grado mínimo al menos cinco para N grande. Tiene $n_0=(2N+1)q^3$ vértices y conserva todas las aristas del núcleo, así que tiene al menos $n_0^2\exp(-O(\sqrt{\log n_0}))$ aristas.

## Paso 3. Aumentar los vecinos comunes de las parejas no adyacentes

Tomar
$$
 l=\left\lceil 2\log\log n_0/\log(100/27)\right\rceil,\qquad
 h=27^l,\qquad D=10^l .
$$
Sustituir cada vértice de J por una fibra independiente de h vértices. Para cada triángulo de J identificar sus tres fibras con el conjunto de vértices de $D_l$, por biyecciones uniformes independientes por incidencia de triángulo y vértice. Entre cada dos de las tres fibras poner las parejas adyacentes según $D_l$. No hay conflicto al definir las aristas porque cada arista de J está en un solo triángulo. No hay aristas entre fibras de vértices no adyacentes de J.

Si los orígenes de una pareja son adyacentes en J, todos los vecinos comunes están en la fibra del único testigo original. La cuenta en esa fibra es exactamente la de $D_l$, por las identificaciones de ese triángulo. Así cada arista está en un solo triángulo y cada pareja no adyacente de este tipo tiene al menos cinco vecinos comunes, incluso si las dos etiquetas coinciden. Para dos vértices de una misma fibra, cada fibra de un vecino original aporta al menos un vecino común por la misma propiedad de $D_l$, y hay al menos cinco de esas fibras.

Finalmente, para orígenes distintos no adyacentes de J escoger un vecino común z. Las dos aristas a z pertenecen a triángulos distintos. En la fibra de z se obtienen dos conjuntos independientes y uniformes de D vecinos. La probabilidad de que tengan a lo sumo cuatro elementos comunes es a lo sumo
$$
 \binom{D}{4}\left(1-\frac{D-4}{h}\right)^D
 \le D^4 \exp(-D(D-4)/h).
$$
Se obtiene fijando el primero, eligiendo cuatro de sus posiciones que pueden coincidir y obligando al segundo conjunto a evitar las demás. Puesto que $D^2/h\ge (\log n_0)^2$ y $h=(\log n_0)^{O(1)}$, la suma de estas probabilidades sobre todas las parejas tiende a cero. Fijar una elección que no falle.

Queda probado (1). El orden final es $n=n_0h$ y la cuenta de aristas se multiplicó por $hD$. La pérdida de densidad es sólo polilogarítmica y se absorbe en $\exp(-O(\sqrt{\log n}))$. ∎
