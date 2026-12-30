# Escalas y cobertura por ciclos de una misma longitud

**Atribución corregida el 30 de diciembre.** [Wang y Ma](wang.md) dan antecedentes directos del argumento de escala. La propuesta a evaluar aquí incluye la restricción simultánea a una potencia de dos de tamaño a lo sumo $C(\log N)^4$.

Giro 1, 29 de diciembre de 2026. Esta nota refina [intervalos](intervalos.md), con las mismas dependencias de [Fangtang](https://hexagonmath.org/pdf/2612.07229v1) indicadas allí y los mismos logaritmos en base dos. Los vértices y las aristas de un ciclo simple son distintos, sin exigir que sea inducido.

**Propuesta.** Existen constantes positivas absolutas $c,C$ y un entero $g_*$ tales que, en cualquier grafo simple no vacío de orden N, cintura al menos $g_*$ y
\[
                   \sum_v(3-d(v))_+\le 2^{-211} N,
\]
se pueden cubrir al menos $cN/\log^* N$ aristas con ciclos disjuntos por aristas, todos de **una misma longitud potencia de dos** a lo sumo $C(\log N)^4$. Aquí $\log^*N$ es la cantidad de iteraciones de logaritmo hasta llegar a un valor a lo sumo uno.

En grado máximo $\Delta$ también se pueden cubrir $cN/(\Delta\log^* N)$ vértices con ciclos disjuntos por vértices bajo las mismas restricciones de longitud. Para cúbicos el orden $N/\log^* N$ es óptimo salvo constantes, incluso en grafos conexos y aun si se permite elegir una longitud común arbitraria.

## 1. Extracción a dos escalas

Como en intervalos ponemos $\eta=2^{-210}$. Probaremos primero una afirmación para el déficit mayor $\eta N$. Denotar $P=\log N$. Elegir de nuevo un conjunto W de tamaño mínimo n sujeto a
\[
 b_G(W)\le n\left(\theta(n)+\frac1{100\log(2n)}\right),
 \qquad \theta(u)=\eta\left(1+\frac{\log(N/u)}P\right).
\]
Toma valores entre $\eta$ y $2\eta$. Para $J=G[W]$, $L=\lceil\log n\rceil$ se conserva $\delta(J)\ge2$, $n\ge g_*$ y la cota de expansión anterior, pues $f(u)=3-\theta(u)-1/(100\log(2u))$ sigue siendo creciente y cada diferencia $f(n)-f(x+y)$ ha aumentado. Si $x\le n/2$ e $y\le x/2$ como en [intervalos §1](intervalos.md), entonces
\[
   3y>x(f(n)-f(x+y))\ge x\eta\,\log(4/3)/P>x\eta/(3P).
\]
Podemos por tanto usar las escalas
\[
 \alpha=\max\left\{\frac1{1000(L+2)^2},\frac{\eta}{10P}\right\},
 \quad \nu=\alpha/4,\quad H=\left\lceil20(L+1)/\nu\right\rceil,
 \quad M=\lceil200/\nu\rceil,\quad D=100(H+1).
\]
En particular $M=O(L^2)$, $M=\Omega(L)$, $M\le H$ para n grande y
\[
                    D=O(\min\{L^3,LP\}).
\]

**Objetivo intermedio.** Definir $F=2^{\lfloor10^{-9}\sqrt L\rfloor}$. Probaremos que J contiene ciclos de todas las longitudes pares en
\[
                         [2000D^2,4F^{20}]. \tag{1}
\]
Se escoge $g_*$ tan grande que en todo el rango $F$ domine todas las potencias fijas de L que se utilizan, y el cociente de extremos exceda dos. No se pretende un umbral numérico útil.

## 2. Conjuntos pequeños al ampliar las reservas

La única sustancial modificación del presupuesto de [intervalos §§2–3](intervalos.md) se refiere a Q, que puede tener ahora hasta $F^{130}$ vértices. Usaremos $K=100$, los mismos conjuntos retirados de tamaño entre $2^{28}$ y M, con frontera a lo sumo K, y los mismos cargos $d_i$. Escribir
\[
  \mu=\log F,\qquad A=\lceil 10^{11}\mu\rceil,\qquad
  w(u)=
  \begin{cases}
     u/(1000\log(16u)),& u<A,\\
     u/(10^6\mu),&u\ge A .
  \end{cases}
\]
Para L suficientemente grande $2^{28}<A<M\le F^3$, $w(u)\ge14K$ y $w(u)\ge u/(10^6\mu)$ en todo el rango. La elección de A deja simultáneamente margen en $A/(10^6\mu)\ge10^5$ y en la cuenta combinatoria del párrafo siguiente.

Como $\theta(u)\ge\theta(n)$ para $u<n$, las dos contradicciones de [intervalos §2](intervalos.md) funcionan con $\theta(n)$ en lugar de $\eta$. En detalle, para tres excepciones pequeñas del mismo tamaño e idéntico conjunto de vecinos seleccionados en Q la unión sigue teniendo orden entre $3u$ y $7u$ y déficit inferior a $3\theta(n)u+3u/(100\log(16u))$. Para $F^{132}$ excepciones grandes, si t es la suma de tamaños, la unión con Q y las fronteras sigue teniendo tamaño entre t y $2F^{135}$, menor que n. Su déficit es menor que
\[
 \theta(n)t+\frac{t}{10^6\mu}+\frac{3Kt}{A}+\frac{3t}{F^2}
 < \theta(n)t+\frac{t}{14000\mu}.
\]
Aquí $3K/A\le3\cdot10^{-9}/\mu$ y $\log(4F^{135})\le140\mu$. Por ello sólo hay a lo sumo
\[
                      E=2A(F^{130}+1)^{3A}+F^{132}
\]
excepciones al cargo $d_i\ge\theta(n)s_i+w(s_i)$. Ahora basta $E\le n^{1/10}$. En efecto el logaritmo del primer sumando es a lo sumo $\log(2A)+3A(130\mu+1)$, con término principal $390\cdot10^{11}\mu^2\le 3.9\cdot10^{-5}L$. El segundo tiene logaritmo $o(L)$.

Al sumar, (2) de intervalos se conserva con $\theta(n)$ en vez de $\eta$ y $\mu$ en vez de $\lambda$. El error $O(EM)+O(F^{260})$ es $o(n/\mu)$, y también $n/\log(2n)=o(n/\mu)$. El mismo argumento da menos de $2^{-201}|R|$ retiradas en la primera ronda de umbrales, porque $2\eta<2^{-201}$. El término de marcas no especiales es a lo sumo $F^{260}$ y la prueba del lema 6.1 sólo necesita la cintura y el tamaño de Q. Se conservan así las 200 rondas y la proposición 6.4. El conjunto R sólo necesita expansión de frontera mayor que K entre $2^{28}$ y el nuevo M.

## 3. Presupuestos de enlace y ensamblado

Especificamos dónde cambian los parámetros de [Fangtang §§4, 7–9](https://hexagonmath.org/pdf/2612.07229v1#page=10). Se conservan $L=\lceil\log n\rceil$ para contar rondas y los valores de $\alpha,\nu,H,M,D$ de §1. Se usan $m_0=F^{50}$ candidatos a reservas, $t=F^{21}$ reservas de $B=F^{100}$ vértices, límite $F^{150}$ para la poda de §4 y $F^{40}$ para los vértices que deben evitarse fuera de las reservas. No se cambia L por F en las longitudes de búsqueda H.

* Cada término $F^a L^b$ con exponentes fijos es $n^{o(1)}$. En el lema 4.1 la poda tras retirar un conjunto P' de a lo sumo $F^{150}$ vértices pierde a lo sumo $2|P'|/\alpha$ vértices adicionales, por la misma prueba. El presupuesto de la parte (b) de su lema 2.1 se cumple, pues el error total tras dividir dos veces por $\alpha$ es $n^{o(1)}$, mientras $\nu n$ es de orden al menos $n/L^2$. En el lema 4.2 basta $H=\lceil20(L+1)/\nu\rceil$.
* Para el lema 7.1 se tienen $m_0 B=F^{150}$ y $4t(t-1)<\alpha(m_0-t+1)$. Para 7.2 se tiene $F^{40}+87<\nu B/4$. Todas valen porque F domina cualquier potencia fija de L.
* En §8 se tiene $(1+2/\alpha)(tB+F^{40})\le F^{130}$. Se aplica §2 para Q. El paso de crecimiento inicial continúa por a lo sumo M rondas en R, tras las primeras 48, y el crecimiento grande usa $\nu M/2\ge100>87$. La cota para cinco caminos al final de la proposición 8.2 es
\[
           5\big(2(48+M+H+1)+2(H+1)+2\big).
\]
Sumarle $6H+35$ da a lo sumo D porque $M\le H$ y H es grande. Así vale el lema 9.1 con las nuevas longitudes.
* En §9 se forman $F^{20}$ piezas y se extraen $600D$ de una misma longitud por $F^{20}\ge600D^2$. Hay suficientes reservas para los quintetos, dos terminales y tres grupos auxiliares de $2F^{20}$ cada uno, pues $11F^{20}+2\le t$. Cada ruta requiere a lo sumo $1+200D+2F^{20}+1\le3F^{20}$ conexiones. Se respeta el límite de exclusiones fuera de las reservas porque
\[
 F^{20}(3D+100)+10F^{20}(2(H+1)+2)\le F^{40}.
\]
Estas cuentas son independientes del par p elegido en (1).

Para precisar el cambio de extremos en la prueba de §9, tras los $100D$ pares de piezas, cada ruta tiene longitud de base a lo sumo $800D^2+2D<p/2-30D$. Cada paso auxiliar cuesta entre 1 y $2D$ y $p/2-30D\le2F^{20}-30D$. Por tanto se llega al umbral antes de agotar las reservas. El paso final da longitud de base en $[p/2-30D,p/2-26D]$. Las rutas tienen extremos en los mismos dos árboles, y cada ruta admite $100D$ cambios independientes de longitud $+2$. Al cerrar dos de las tres rutas en los árboles se elige una pareja de paridad total par, porque las tres sumas de cierre juntas suman un número par. Cada cierre en los dos árboles suma a lo sumo $2D$. Así la longitud base del ciclo elegido es par en $[p-60D,p-50D]$, al menos tres. Bastan entre $25D$ y $30D$ cambios para llegar a p. Se conserva el argumento de simplicidad por exclusión de interiores de los conectores. Esto prueba (1).

## 4. Una lista corta de potencias suficiente para todos los núcleos

De (1) se deduce que el extremo inferior I cumple $I\le C_0\min(L^6,P^4)$ para cierta constante absoluta, pues $L\le P+1$, y que el superior U cumple $\log U\ge c_0\sqrt L$ para otra constante positiva. Se tiene $U\ge2I$.

Construir una lista que dependa sólo de N. Empezar en la menor potencia de dos $p_0\ge C_0P^4$. Si una potencia actual $p_i$ está aún por encima de U para el núcleo considerado, entonces
\[
 I\le C_0 L^6\le C_0 c_0^{-12}(\log p_i)^{12}.
\]
Tomar por $p_{i+1}$ la menor potencia de dos al menos tan grande como el último miembro. Mientras $p_i$ supere una constante absoluta suficientemente grande, esto produce una sucesión decreciente y, si se aplican dos pasos, $p_{i+2}\le\log p_i$. En efecto $\log p_{i+1}\le O(1)+12\log\log p_i$ y $(\log\log p_i)^{12}=o(\log p_i)$. Al bajar del umbral se agregan todas las potencias de dos menores, hasta cuatro. Hay $O(\log^* N)$ entradas, todas a lo sumo $2C_0P^4$. La primera entrada que cae a lo sumo en U todavía es al menos I, por la desigualdad anterior o, en la cola, por $U\ge2I$. La lista funciona a la vez para todos los grafos admisibles sobre N vértices, aunque n cambie en cada extracción.

Aplicar la eliminación de aristas de [intervalos §5](intervalos.md) a los grafos restantes, eligiendo siempre una potencia de la lista en su intervalo. Hasta superar $\eta N/4$ aristas cubiertas el déficit queda a lo sumo en $\eta N$, por lo que se puede continuar. Al agrupar por longitud, una potencia cubre al menos una fracción $1/O(\log^* N)$ de esas aristas. Si se busca disjunción por vértices, eliminar en cada paso todas las aristas incidentes en los vértices de ese ciclo, hasta superar $\eta N/(4\Delta)$ vértices cubiertos y agrupar de nuevo por longitud. Esto prueba la propuesta. Los vértices aislados tras las eliminaciones siguen incluidos en N y su déficit se ha contabilizado.

## 5. Construcción conexa que limita la cobertura

Recordamos un argumento elemental para disponer de piezas cúbicas de cintura al menos g y orden a lo sumo $2^{2g+5}$, para $g\ge3$. Sobre ese número par de vértices tomar un grafo de grado máximo tres, cintura al menos g y con tantas aristas como sea posible. Si quedan grados por completar, su déficit es par y al menos dos. Todos los vértices deficientes se encuentran a distancia a lo sumo $g-2$ unos de otros, pues de otro modo se podría añadir una arista. Elegir dos incidencias libres en vértices x,y, permitiendo $x=y$ cuando se elijan en el mismo. Hay un vértice u a distancia al menos $2g$ de x, contando distancia infinita, porque la bola de radio $2g-1$ contiene a lo sumo $1+3(2^{2g-1}-1)$ vértices. Es cúbico y para un vecino v suyo ambos extremos de uv distan al menos g de x e y. Cambiar uv por ux e vy aumenta en uno las aristas sin exceder grado tres. Un ciclo nuevo que use sólo una arista nueva es largo por la distancia. Si usa las dos, o contiene un antiguo camino entre una de x,y y una de u,v, o usa un camino de u a v evitando uv, de longitud al menos $g-1$. Tampoco se crea un ciclo corto cuando $x=y$. Esto contradice la maximalidad. Se puede tomar cualquier componente del grafo cúbico obtenido.

Fijar $g_1\ge g_*$. Para cada i escoger una pieza cúbica conexa de orden $m_i\le2^{2g_i+5}$ y cintura al menos $g_i$, y poner $g_{i+1}=m_i+3$. Se tiene $m_i\ge g_i$. Para una construcción con k niveles tomar $\lfloor m_k/m_i\rfloor$ copias de cada pieza. Ordenar todas las copias en una cadena y unirlas mediante puentes entre consecutivas. Para cada extremo de puente subdividir una arista distinta de la copia correspondiente y usar el vértice nuevo. El resultado es simple, cúbico y conexo.

Todo ciclo queda dentro de una copia. Las longitudes que aporta un nivel i están en $[g_i,m_i+2]$, intervalos mutuamente disjuntos. Cada nivel tiene entre $m_k/2$ y $2m_k$ vértices, luego el total $N$ satisface $km_k/2\le N\le2km_k$. Una familia disjunta por aristas de longitud común se concentra en un nivel y cubre a lo sumo $3m_k$ aristas. Además $\log^*N=O(k)$, pues $m_{i+1}\le 2^{2m_i+11}$, y para tamaños suficientemente grandes dos logaritmos rebajan esta última cantidad a lo sumo a $m_i$. Asimismo $k\le m_k$ y dos logaritmos de $2km_k$ bastan para bajar a $m_k$ cuando k es grande. Esto da la cota superior $O(N/\log^*N)$ a lo largo de órdenes crecientes. En grado tres dos ciclos disjuntos por aristas tampoco pueden compartir un vértice. La misma limitación vale para la cobertura por vértices.
