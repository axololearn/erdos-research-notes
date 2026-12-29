# Constantes de extracción con y sin obligación de conservar testigos

29 de diciembre de 2026 UTC. Continuación de la [nota de extracción](extraccion.md) para [Erdős 600](https://erdosproblemaday.com/problem/600). Este texto estudia subgrafos del grafo de partida. No concluye que dos extremos de la pregunta original se alcancen uno dentro del otro.

## Enunciado

Para $1\le j<r$ enteros, $D(r,j)$ es la peor fracción de aristas que es necesario quitar a un grafo simple finito G con $e(G)>0$ y cada arista en entre uno y r triángulos para que cada arista restante esté en entre uno y $r-j$ triángulos. Es el supremo, sobre los grafos iniciales, de la mínima fracción válida de borrados. Definir $D_0(r,j)$ del mismo modo permitiendo que al final una arista no esté en ningún triángulo. En ambos casos se puede borrar todo.

**Teorema.** Para $x=j/r$ se tiene
$$
 D_0(r,j)\ge\frac{j}{2(r+1)},\qquad D(r,j)\ge\frac{x(3-x)}2-\frac6r.      \tag{1}
$$
Al tender r a infinito con $\log r=o(j)$ y $j=o(r)$,
$$
             D_0(r,j)\sim\frac{j}{2r},\qquad
             D(r,j)\sim\frac{3j}{2r}.                                \tag{2}
$$
Si en cambio $x\to a=2/l$ para un entero fijo $l\ge3$, entonces
$$
           D_0(r,j)\to a/2,\qquad D(r,j)\to a(3-a)/2.                 \tag{3}
$$
Así, en estos regímenes cambia la constante según se exija o no conservar al menos un triángulo por arista.

## Cálculo en una clique

En un grafo sobre k vértices con e aristas, T triángulos y densidad $v=e/\binom k2$, la intersección de vecinos de los extremos de una arista tiene tamaño al menos la suma de sus grados menos k. Por Cauchy,
$$
             3T\ge\sum d_i^2-ke\ge e[2(k-1)v-k].                     \tag{4}
$$
Aplicado a un subgrafo de $K_{r+2}$ con máximo $r-j$ triángulos por arista da $2(r+1)v-(r+2)\le r-j$ si $e>0$. Se obtiene la primera cota de (1), válida también si se quitó todo.

## Un grafo de cliques y conectores

Para enteros $k\ge2$ y $d\ge1$ con
$$
                            k-2+2d=r
$$
tomar un grafo bipartito finito con partes de puntos y bloques, grados $2d$ y k respectivamente, sin ciclos de longitud a lo sumo doce. Existe por la construcción elemental siguiente. Partir de $K_{k,2d}$ y repetir la operación que eleva la cintura hasta superarla. En cada paso con conjunto de aristas E reemplazar cada vértice u por pares $(u,w)$ para todos los vectores binarios w indexados por E. Sobre cada arista h entre u y v unir $(u,w)$ a $(v,w+e_h)$ en aritmética binaria, donde $e_h$ tiene un uno sólo en h. Los grados se conservan. Un ciclo simple se proyecta en un recorrido cerrado sin retrocesos inmediatos, incluso en el empalme. Por ello tiene longitud al menos la cintura anterior. Si la igualara se proyectaría en un ciclo simple, pues una repetición interna daría un ciclo más corto. Pero entonces cambiaría una vez cada bit de ese ciclo y no cerraría. La cintura aumenta estrictamente en cada paso.

Construir un grafo G sobre los puntos. Cada bloque induce una clique completa de aristas que llamaremos **internas**. Para cada punto u, los $2d$ bloques que lo contienen dan grupos disjuntos de $k-1$ vecinos internos al omitir u. Separar arbitrariamente esos grupos en dos mitades de d grupos cada una. Por cada pareja de grupos de mitades opuestas colocar un emparejamiento perfecto entre ellos. Llamar **conectores** a estas aristas y centro suyo a u. Todas las elecciones son locales y arbitrarias. No hay repeticiones de aristas. Una arista interna representa un camino de longitud dos en el grafo de incidencia, y un conector uno de longitud cuatro. Dos caminos distintos de estas longitudes con los mismos extremos producirían un ciclo corto.

Todo triángulo de G está dentro de un bloque o consta de un conector y las dos aristas internas que lo unen con su centro. En efecto, la unión de los tres caminos en el grafo de incidencia tiene a lo sumo doce aristas y es un árbol. El subárbol que une los tres puntos tiene diámetro a lo sumo cuatro y tiene un centro a distancia a lo sumo dos de todos ellos, por ejemplo el medio de un camino diametral. Si el centro es un bloque, los tres puntos están en él. Si es un punto u, cada vértice del triángulo es u o pertenece a uno de sus grupos. Si u participa en el triángulo, se tiene una de las dos formas anunciadas. En caso contrario tres grupos distintos no sirven porque las uniones entre grupos son bipartitas. Dos puntos de un grupo y uno de otro exigirían dos aristas de un mismo emparejamiento con un extremo común. Sólo queda un único grupo.

Cada conector está pues en un triángulo único. Cada arista interna participa en $k-2$ triángulos de su bloque y en d con conectores por cada extremo, en total r. Si M es el número de aristas internas, hay $dM$ conectores, contando las $2dM$ incidencias de aristas internas con sus triángulos de conector por parejas. Por tanto $e(G)=(1+d)M$.

## Pérdida impuesta por la obligación de conservar testigos

En un subgrafo válido para D escribir $vM$ para el número de aristas internas conservadas, C para el número de conectores conservados, T para los triángulos intactos dentro de los bloques. Todo conector conservado exige su triángulo completo. Sumando los máximos sobre las aristas internas se obtiene
$$
                           3T+2C\le (r-j)vM .
$$
Aplicar (4) dentro de los bloques y promediar las densidades. Como todos tienen el mismo tamaño y la media de los cuadrados es al menos el cuadrado de la media,
$$
       3T\ge Mv[2(k-1)v-k],\qquad
       \frac{vM+C}{(1+d)M}\le
          v\,\frac{r-j+2+k-2(k-1)v}{r-k+4}.                          \tag{5}
$$

Supongamos $r\ge6$ y poner $\beta=(1-x)/(3-2x)$, de modo que $0\le\beta\le1/3$. Elegir $k-1$ entero positivo de paridad opuesta a r con $|k-1-\beta r|\le1$ si tal entero existe. Para evitar un posible problema cuando $\beta r<1$ y se exige paridad par, en ese caso se toma $k-1=2$. En todos los casos $|k-1-\beta r|\le2$ y $d=(r-k+2)/2\ge1$.

La fracción de (5) tiene denominador por lo menos $(1-\beta)r$ y numerador, antes de multiplicar por v, a lo sumo
$$
                 r(1-x+\beta-2\beta v)+3+(k-1-\beta r)(1-2v).
$$
Para mantener el error anunciado elegimos siempre la aproximación de distancia a lo sumo uno si se puede. En tal caso el error en el numerador es a lo sumo cuatro. En el caso excepcional $k-1=2$ con $\beta r<1$, si $v\ge1/2$ el error es a lo sumo tres y si $v<1/2$ el error multiplicado por v es a lo sumo $5/2$. Así (5) está acotada por
$$
      \frac{v(1-x+\beta-2\beta v)}{1-\beta}+\frac6r
          \le (1-x)(1-x/2)+\frac6r .
$$
La parábola tiene máximo en $v=1-x/2$ y allí toma el valor indicado. Para $r<6$ la cota inferior de (1) es trivial. Esto prueba (1).

## Cotas superiores

En la prueba de (2) y de (3) colorearemos los vértices independientemente y de modo uniforme con L colores. Borrar las aristas monocromáticas. Opcionalmente borrar también cada arista con probabilidad p independiente. Dada una arista conservada y los colores de sus extremos, los sucesos de pérdida de los triángulos que la contenían son independientes, pues cada uno usa un tercer vértice distinto y otras dos aristas propias. La probabilidad común de pérdida es
$$
                           q=1-(1-2/L)(1-p)^2.
$$
Si una arista tenía menos de r triángulos, añadir ensayos ficticios hasta r sólo incrementa la probabilidad de exceder el límite de supervivientes. En cualquier caso esa probabilidad está acotada por $\Pr(X<j)$ para $X$ binomial de parámetros $r,q$. Si $\mu=rq>j$,
$$
             \Pr(X<j)\le \exp[-(\mu-j)^2/(2\mu)] .
$$
En efecto $\mathbb E e^{-tX}\le\exp[\mu(e^{-t}-1)]$ y se usa $e^{-t}\le1-t+t^2/2$ con $t=(\mu-j)/\mu$.

Borrar las aristas que todavía excedan el límite. Para D, quitar finalmente las aristas que no estén en triángulos. En este último paso no se destruye ningún triángulo. Escribiendo P para la cota exponencial, se sigue
$$
 \begin{aligned}
 D_0(r,j)&\le 1-(1-1/L)(1-p)+P,\\
 D(r,j)&\le 1-(1-1/L)(1-2/L)(1-p)^3+3P .
 \end{aligned}
$$
Para la segunda desigualdad fijar de antemano un triángulo de cada arista original. Si sus tres vértices tienen colores distintos, sobreviven los tres borrados aleatorios de aristas y ninguna de sus tres aristas excede el máximo, sobrevive el triángulo completo. La unión de tres sucesos de exceso cuesta a lo sumo $3P$. En cada problema una elección alcanza la cota de la esperanza.

Para (2) tomar $p=0$,
$$
          L=\left\lfloor\frac{2r}{j+5\sqrt{j\log r}}\right\rfloor .
$$
Entonces $L\to\infty$, $\mu=2r/L\sim j$ y $\mu-j\ge5\sqrt{j\log r}$, de donde $P\le r^{-5}$ para r suficientemente grande. Al combinar con (1) se obtiene (2).

Para (3) usar $L=l$ y, para r suficientemente grande,
$$
                   p=\frac{|x-a|+r^{-1/3}}{1-a}=o(1).
$$
Entonces $q\ge a+(1-a)p\ge x+r^{-1/3}$ y $P\le e^{-r^{1/3}/2}$. Sustituir en ambas estimaciones y usar (1) prueba (3). ∎
