# Duplicar el orden y bajar el límite de testigos

29 de diciembre de 2026 UTC. Para [Erdős 600](https://erdosproblemaday.com/problem/600) el índice de $F_{r+1}$ permite r testigos por arista. Retomamos los tres colores de [diagonales](diagonales.md) con nuevas elecciones para perder capacidad al duplicar el orden. Los dos resultados valen para **cualquier** grafo de partida admisible y todas las nuevas aristas están sobre antiguas.

1. Para $r\ge120$ y todo n,
$$
                   F_r(2n)\ \ge\ (7/3-17/r)F_{r+1}(n).
$$
2. Uniformemente en $4/5\le p\le1$, para $r\to\infty$ y todo n,
$$
          F_{\lfloor pr\rfloor+1}(2n)
           \ \ge\ \left(\frac{5p+2}3-o(1)\right)F_{r+1}(n).
$$
Para cada $p>4/5$ fijo se supera así el doble al reducir el máximo de testigos en una fracción $1-p$.

## Reglas de construcción

Llamamos privada a una arista de un solo testigo y múltiple a las demás. Un triángulo tiene tipo j si j de sus lados son privados. En cada vértice elegir dos colores distintos de entre tres, uniformemente e independientemente, y usar una posición por color elegido. En las múltiples poner todas las parejas de colores distintos. Cada triángulo observado se proyectará a uno antiguo. Los triángulos de tipo cero no requieren decisiones adicionales. Se usarán dos parámetros $2/3\le v\le1$ y $\rho=3v/2-1$.

* **Tipo tres.** Poner todas las aristas entre las tres fibras distintas, con dos testigos por arista y cuatro aristas por privada.
* **Tipo dos.** Sobre el lado múltiple hay un emparejamiento de tamaño dos con probabilidad $1/3$ y un camino de tres aristas con probabilidad $2/3$. Si hay dos aristas, elegir una o dos con esperanza $2v$. Si hay tres, elegir dos o tres con esperanza $3v$. Dentro de cada tamaño elegir un subconjunto uniforme, independientemente en cada triángulo dadas las fibras. Usar una estrella por arista elegida si hay hasta dos, y en el caso de tres dividir el camino en dos estrellas con centros en una misma parte. Por cada estrella unir una posición distinta del tercer vértice al centro y sus hojas. La estrella es inducida incluso en el grafo completo de parejas de colores distintos entre las dos primeras fibras. Por ello se añade exactamente un testigo a cada arista elegida y ninguno más. Cada enlace privado tiene uno o dos testigos. El número medio de enlaces por privada es
$$
                D(v)=\tfrac12\big((1/3)4v+(2/3)(3v+2)\big)=(5v+2)/3.
$$
* **Tipo uno.** Sobre la privada yz poner cada par de colores distintos que tenga el tercer color en el vértice común x de las múltiples. Añadir también cada par de colores iguales presente, con probabilidad $\rho$ por par, usando monedas independientes de todas las demás elecciones. Este par diagonal tiene al menos un color distinto en x y a lo sumo dos. Antes de las correcciones la media por privada es
$$
                 P(v)=6(2/3)^3+3\rho(2/3)^2=2v+4/9.
$$

Fijemos una arista múltiple xy de d testigos, con z, k y l triángulos de tipos cero, uno y dos, respectivamente. Condicionar a las dos fibras y considerar un par presente de colores distintos i y j. Cada uno de los d testigos originales aporta una cantidad aleatoria independiente. Para el tipo cero es Bernoulli de parámetro $2/3$. Para el tipo dos es Bernoulli de parámetro v. Para el tipo uno, si la privada es yw, la contribución es
$$
                  {\bf1}_{h\in W}+\beta{\bf1}_{j\in W},
$$
con h el tercer color, W los colores de w y $\beta$ la moneda de la diagonal. Si la privada es xw cambiar j por i. Su esperanza es v. La independencia usa que los terceros vértices son distintos.

La cantidad U de testigos del par tiene media a lo sumo $vd$, y la probabilidad de que sea cero no excede $3^{-d}$. Hay en media $8/3$ pares por múltiple. Descontando los pares sin testigos, la aportación inicial media por múltiple es al menos $64/27$. Los enlaces privados presentes siempre tienen testigo. Cualquier eliminación de aristas sin testigos preserva todos los triángulos.

## Bajar una fracción de la capacidad

Para $4/5\le p\le1$ tomar $v=p-r^{-1/8}$, que está en $[2/3,1]$ para r grande. Tanto $P(v)$ como $64/27$ y 4 dominan $D(v)$. Si $U>\lfloor pr\rfloor$, la diferencia con su media supera $r^{7/8}$. Para d variables independientes centradas de valor absoluto a lo sumo dos, el cuarto momento de la suma es a lo sumo
$$
             16d+96\binom d2 \le 48r^2,
$$
pues los términos con un índice de multiplicidad uno se anulan. La probabilidad del exceso es a lo sumo $48r^{-3/2}$. Suprimir cada par excedido y al final las aristas sin testigos. Eliminar un par cuesta a lo sumo $1+4r$ aristas, incluido el cargo de las que pierdan un testigo, ya que $U\le2r$. Por tanto la pérdida media por múltiple es $O(r^{-1/2})$. Para r grande el tope admite dos testigos y ninguna privada necesita corrección. Tomar una realización al menos tan buena como la media da la segunda afirmación.

## Un solo salto, sin término asintótico

Ahora $v=1$, $\rho=1/2$. La media inicial sobre las privadas de tipo uno es $22/9$ y en las de tipo dos es $7/3$. En las múltiples se mantiene la garantía $64/27$. Queremos el factor $c=7/3-17/r$. Para absorber correcciones asignar a cada múltiple el excedente suyo, la mitad del de cada privada de sus k triángulos de tipo uno y el de las dos privadas de cada uno de sus l triángulos de tipo dos. Son al menos
$$
             \frac1{27}+\frac{k}{18}+\frac{17}{r}(k/2+2l).                 \tag{1}
$$
No se gasta nada del excedente de los triángulos de tipo tres.

Llamar base del par a sus testigos sin las diagonales de tipo uno. Tiene a lo sumo r. Si $U>r-1$, seleccionar para supresión tantas diagonales que lo cubren como hagan falta para reducirlo a $r-1$, o todas si no alcanzan. Cada una contribuye una sola vez a ese par. Suprimir la unión de las elecciones. No se elimina así ningún testigo de base y las privadas supervivientes conservan sus testigos. El único posible exceso restante es una base de r.

Si algún par sobre xy tiene base r y $l\ge1$, suprimir los enlaces de las dos privadas de un único triángulo de tipo dos sobre xy. Éste cubría cada par sobre xy una vez, así que la medida sirve simultáneamente para todos. Cargar a xy hasta cinco enlaces y hasta tres pares sobre xy que pudieran quedar sin cobertura, en total ocho. Ninguna otra múltiple se ve afectada. Si $l=0$ suprimir los pares de base r directamente. Cada uno cuesta a lo sumo $1+2r$ contando las aristas que pudieran perder el último testigo. En ambos casos se limpian al final las aristas sin testigos.

Para un par dado y sus fibras fijadas, la probabilidad de base r es cero salvo si $d=r$, en cuyo caso es $(2/3)^{r-l}$. Para $l<r/2$ el coste esperado de estas operaciones posteriores por múltiple está acotado por
$$
 b_r=\frac83\left((1+2r)(2/3)^r+8(2/3)^{r/2}\right) <10^{-8}
 \qquad (r\ge120).
$$
Se usó la unión sobre pares para el caso de tipo dos. Para $l\ge r/2$ basta ocho.

Queda estimar las diagonales. Aportan un coste medio por múltiple de a lo sumo $(8/3)\mathbb E(U-r+1)_+$, usando una cota uniforme para cada par condicionado a sus fibras. Escribir $U=l+k+S+Z$, con Z el número de éxitos entre los z testigos de tipo cero y S suma de k variables independientes que valen $1,-1,0$ con probabilidades $1/6,1/6,2/3$. Se tiene
$$
 \frac83\mathbb E(U-r+1)_+
 \le \frac83\mathbb E(1+S)_+
 \le \frac43(1+\sqrt{1+k/3})\le k/18+25/6.
$$
Se ha usado $2x_+=x+|x|$, Cauchy y la tangente de la raíz en 16. Cuando $k+l\ge r/2$ la última parte de (1) es al menos $17/4$ y, si $l\ge r/2$, al menos 17. Esto cubre respectivamente $25/6+b_r$ y $25/6+8$.

Si $k+l<r/2$, la cota uniforme anterior es demasiado costosa para pocos k. Para entero x vale $(1+x)_+\le (4/3)(3/2)^x$, por verificación en 0, 1, 2 e inducción después. Usar la independencia para obtener
$$
 \frac83\mathbb E(U-r+1)_+
 \le \frac{32}{9}(37/36)^k (8/9)^z (2/3)^{r-d}
 \le \frac{32}{9}(74/81)^{r/2}<0.016.
$$
En la segunda cota se usó $z+r-d=r-k-l>r/2$ y $k<r/2$. Sumando $b_r$ queda menos de $1/27$, como permite (1). Esto termina la primera demostración.

## Alcance

Se preserva la proyección a G en toda la construcción. El coste de dos posiciones por vértice persiste y la cota no determina el salto entre dos índices al mismo orden.
