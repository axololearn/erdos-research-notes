# Déficit con terminales de un solo color y sin ciclos breves

29 de diciembre de 2026. Parte local de la [estimación para triángulos](terminales.md). Se separa de la parte global para precisar la limitación sobre ciclos breves.

## 1. Marco e hipótesis

Sea H un grafo simple subcúbico con $n>0$ vértices. Cada vértice v tiene $3-\deg(v)$ huecos. Marcamos algunos de estos huecos, los restantes son libres. Se imponen dos condiciones.

* Cada ciclo tiene longitud d al menos 17, **admisible** en el sentido de que para alguna potencia B de dos se tiene $B<d<4B/3$.
* Cada camino simple entre dos huecos marcados distintos tiene longitud m en aristas **legal**, es decir, $[2m+3,3m+4]$ carece de potencias de dos. Se considera también el camino de longitud cero si comparten vértice. Por tanto hay a lo sumo un hueco marcado en cada vértice.

**Conclusión.** Hay al menos $n^{1/2}/10$ huecos libres. El resultado admite un paso posterior a déficit lineal.

Antecedentes. Se adaptan los contactos en árbol de Álvaro Martínez [I](https://erdosproblemaday.com/submission/8ggnwf), [II](https://erdosproblemaday.com/submission/4hyu57) y sus [terminales de un color](https://erdosproblemaday.com/submission/hsw8rr). Sus textos están marcados como no verificados por el portal. Doy la demostración de las cuentas que uso, con una verificación independiente en [bandas.py](../../experiments/64/bandas.py). Aquí las distancias son ordinarias, los brazos de cada contacto difieren a lo sumo en uno. Esto permite usar una sola búsqueda exhaustiva en los cinco tamaños menores y un argumento de tres contactos en toda la cola. La exclusión de 5, 9 y 10 evita el análisis de piezas métricas de I.

## 2. Contactos de un par de ramas

Fijar raíz x y en su componente tomar un árbol BFS. Para cada vértice y y cada par de ramas hijas, considerar las aristas ajenas al árbol que cruzan de una rama a la otra. Se llaman contactos y cada uno forma un ciclo fundamental de longitud d. No hay aristas de este tipo entre antepasado y descendiente porque las profundidades difieren a lo sumo en uno. Los brazos del contacto desde y miden $\lfloor(d-1)/2\rfloor,\lfloor d/2\rfloor$ en algún orden. Sea $t=27/50$. Se probará la cota
\[
              \sum_{\text{contactos}} w(d)<.145,\qquad
              w(d)=t^{\lfloor(d-1)/2\rfloor}+t^{\lfloor d/2\rfloor}. \tag{1}
\]

Cada brazo se codifica por el camino en el árbol y una última elección de hueco para la arista del contacto. Después de la primera arista hay dos elecciones por paso a lo sumo, pues el padre ya usa una arista. Los códigos son libres de prefijos. Los largos de prefijo común para dos contactos distintos son precisamente los largos de árbol compartidos, incluso si los extremos coinciden.

Para dos contactos de longitudes m y n con solapamientos i y j, sus aristas y los dos caminos de unión producen un ciclo simple de longitud
\[
                         m+n-2(i+j).
\]
Un camino de unión puede ser trivial. Los dos no pueden serlo a la vez por simplicidad. Para tres contactos, en cada rama hay una única pareja con solapamiento estrictamente mayor que los otros dos, pues la codificación es binaria. Si estas parejas son distintas, unir en cada lado la pareja más próxima y llevar el tercer brazo a y. Las dos rutas de cada lado son disjuntas porque la pareja próxima se separa del tercer brazo antes de bifurcarse. Las tres aristas y estas rutas forman un ciclo simple de longitud
\[
             d_1+d_2+d_3-2(\max i+\max j).
\]
Aquí los máximos son sobre las tres parejas. Cada longitud de ciclo así obtenida debe ser admisible.

## 3. Una longitud

Para contactos de longitud d cuyos dos prefijos prescritos tengan longitudes positivas de suma h, sea $U(h)$ una cota de su número. Un prefijo que ya termina un brazo sólo admite un contacto. Si $h\ge d-1$ basta uno, pues la suma de solapamientos de dos contactos sería a lo sumo $d-1$, y la igualdad daría longitud dos. Un índice h es posible si $2(d-h)$ es admisible.

Si h es imposible no hay dos celdas opuestas ocupadas al separar por el siguiente bit a cada lado. Se puede fijar un bit común y tomar $U(h)=U(h+1)$. En otro caso se puede tomar $2U(h+1)$. Hay una segunda cota para este último caso. Considérense tres celdas, con A adyacente a B y C. Para contactos de A,B,C los solapamientos totales en AB, AC son $i,j>h$ posibles y el de BC es h. Las parejas próximas a izquierda y derecha son AB y AC en algún orden. El ciclo triple mide $3d-2(i+j-h)$.

Sea L el menor máximo de dos índices posibles $i,j>h$ para los que esta longitud sea admisible. Si no los hay, no se ocupan tres celdas y basta $2U(h+2)$. Si los hay llamemos delgada a una celda con prefijos comunes cuya suma sea al menos L. Cuando hay tres o más celdas ocupadas, a lo sumo una no es delgada. En efecto, si B y C no lo son, fijando un contacto en A se pueden elegir en B y C contactos con $i,j<L$. Si esto fallase en B, por ejemplo, todos sus contactos compartirían con el de A en la coordenada común un prefijo de largo al menos L menos el largo ya fijado en la coordenada de divergencia. Ello haría delgada a B. Si en cambio A y B no son delgadas, para cada contacto en A elegir en B un contacto con $i<L$. Entonces todo contacto de C fuerza $j\ge L$ para cada contacto de A y fijando uno en C resulta que A es delgada. Las simetrías dan todos los casos. Así también sirve
\[
               \max\{2U(h+2),\,U(h+2)+3U(L)\}.
\]
La función count toma el mínimo de las dos cotas retrocediendo hasta h igual a dos.

Para $d=B+s$ con $B\ge512$ se usa $U(2)\le 2^{3d/8+3}$. En efecto, para $h\ge s$ el número de índices posibles es a lo sumo $\sum_{A<B}A/3<B/3$, sumando potencias de dos, pues $d-h$ debe estar en una banda inferior. Basta duplicar por cada índice posible. Para $h<s$ el ciclo triple con $i,j\le h+5$ es imposible, pues
\[
        8B/3<3d-2h-20\le 3d-2(i+j-h)<4B.
\]
Por tanto la segunda cota vale con $U(h+6)$ en el término triplicado, empleando el mismo razonamiento de celdas delgadas con umbral $h+6$. El factor adicional desde h hasta s está acotado por $2^{(s-h)/2+3}$, por inducción descendente. Para $s-h\le6$ basta duplicar, y en el paso las dos ramas cuestan factores relativos $2/2$ y $1/2+3/8$. Esto da lo afirmado ya que $B/3+s/2\le3d/8$. Por $w(d)\le3t^{d/2}$ y $2^{3/8}\sqrt t<.954$, la contribución a partir de 513 no llega a $24(.954)^{513}/(1-.954)<10^{-6}$.

## 4. Mezclas y certificado finito

Las longitudes entre 33 y 341 se acotan de una en una con §3. Restan las de 17 a 21, un conjunto S. Si hay contactos de 33 a 42, elegir uno de longitud máxima en esa banda como pivote p. No se cuenta en S. Si no se dispone de pivote exterior, para cada subproblema se separan dos casos según se omita el mínimo p de S o se fije un contacto de esa longitud como pivote interior.

Fijadas longitudes de prefijos a izquierda y derecha, se clasifican los otros contactos de S por ternas $(m,i,j)$ de longitud y solapamientos con p. Se exige el ciclo doble, los prefijos fijados y $i,j\le\lfloor\min(m,p)/2\rfloor$. Para comparar con $(n,u,v)$, el solapamiento izquierdo común de esos contactos vale $\min(i,u)$ si $i\ne u$ y es mayor que i en caso contrario, por bifurcación binaria. Igual a derecha. Probar todos los valores hasta el límite dado por los brazos y exigir el ciclo doble. Para dos grupos distintos $(i,j)\ne(u,v)$, sólo si $(i-u)(j-v)>0$ coinciden las dos parejas próximas. En los demás casos se exige también el ciclo triple. Dentro de un grupo se deja cualquier pareja.

Todo conjunto de tipos presentes es por tanto una clique en esta compatibilidad. Para un mismo grupo, los contactos se separan del pivote tomando todos el mismo bit distinto al de éste, así que comparten prefijos de largos $i+1,j+1$. Se aplica recursión sobre ese grupo con dichos prefijos y las longitudes presentes, sin pivote exterior. La suma de prefijos crece estrictamente y los brazos son acotados. Se añade el coste del pivote si es interior. Es válido que una cota recursiva admita omitir alguna de las longitudes presentes.

La función mixture recorre todas las cliques, incluida la vacía, en orden decreciente de índices. Al añadir un tipo reemplaza en la suma el coste de su grupo por el recalculado. No se poda por peso y no hace falta que los incrementos sean positivos. Las operaciones son enteras con escala $50^{21}$. La salida para los límites superiores totales redondeados por exceso en millonésimas, con pivote exterior ausente o con los pivotes 33 a 42 en ese orden, es
\[
 142867,\ 93943,\ 96409,\ 93406,\ 88797,\ 94055,\
 99437,\ 107926,\ 115785,\ 127164,\ 136062 .
\]
Esto incluye las longitudes de 33 hasta p si existe, las dos bandas 65 a 85 y 129 a 170, la de 257 a 341 y la cola anterior. Da (1).

## 5. Descuento de los huecos marcados

Asociar a cada v el peso $z_v=t^{\mathrm{dist}(x,v)}$, cero fuera de la componente de x. Sean M y F las sumas de pesos de huecos marcados y libres, con multiplicidad. Sea Z la suma sobre vértices. Cada vértice salvo x tiene dos lugares disponibles tras el padre y x tiene tres. Las aristas a hijos consumen en total $(Z-1)/t$ y cada contacto consume el peso de sus extremos, $z_y w(d)$ si la bifurcación fue y. Hay como máximo un par de ramas en cada vértice salvo en x, donde hay a lo sumo tres. Por tanto (1) implica
\[
        M+F\ge 2Z+1-(Z-1)/t-.145(Z+2)
              \ge 1+1/t-.290.
\]

Si x tiene un hueco marcado calculamos M. Sólo hay dos ramas iniciales y las profundidades positivas d de los marcados son legales. A profundidad d hay a lo sumo
\[
       2^{a(d)},\qquad a(d)=\#\{1\le i\le d:\ 2i\text{ legal}\}
\]
marcados. El árbol de caminos hacia ellos sólo puede bifurcarse en los niveles $d-i$ indicados, por el camino simple entre dos marcados que se bifurcan allí. En cada banda con $2^k<4i+3\le6i+4<2^{k+1}$, escribir $P=2^{k-2}$. Las soluciones positivas son $P\le i<4P/3-2/3$, a lo sumo $\lfloor P/3\rfloor$. Para d entre P y $2P-1$, poniendo $u=d-P+1$, resulta $a(d)\le P/3+\min(u,P/3)\le(d+1)/2$. El control exacto de bandas.py da
\[
     \sum_{d>0\text{ legal}}t^d2^{a(d)}
     \le \sum_{1\le d\le64\text{ legal}}t^d2^{a(d)}
       +2(.77)^{65}/(1-.77)<.9
\]
por $\sqrt{2}t<.77$. En este caso $M<1.9$ y $F>.6$.

Si x no tiene hueco marcado, en toda profundidad positiva podemos ignorar la legalidad de d, pero cada bifurcación sigue exigiendo que $2i$ sea legal. A lo sumo se multiplica por $3/2$ si la raíz admite bifurcación, pues tiene tres ramas disponibles en vez de dos. La suma
\[
       M\le\tfrac32 \sum_{1\le d\le 64}2^{a(d)}t^d
                     +3(.77)^{65}/(1-.77)<2.3
\]
se verifica en el mismo programa. Así en ambos casos $F>1/5$.

Ahora sumar sobre todas las raíces. Un hueco libre fijo recibe por Cauchy a lo sumo
\[
      \sqrt{n\left(1+\sum_{d\ge1}3\cdot 2^{d-1}t^{2d}\right)}
      =\sqrt{n\left(1+\frac{3t^2}{1-2t^2}\right)}<2\sqrt n .
\]
Dividir $n/5$ por esta cota da la conclusión.
