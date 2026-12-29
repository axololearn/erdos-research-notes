# Extracción cuando se permiten aristas sin triángulos y densidad de libros

29 de diciembre de 2026 UTC. Resultado auxiliar para [Erdős 600](https://erdosproblemaday.com/problem/600). Usamos la notación de [conectores](conectores.md). La variante $D_0$ permite aristas sin triángulo en el resultado. La pregunta original y la variante D exigen al menos uno.

Para un grafo simple H sobre $m\ge1$ vértices, sea $b(H)$ el máximo número de triángulos que comparten una misma arista, o cero si no hay aristas. Definir la función extremal de libros
$$
 B(c)=\sup\left\{\frac{2e(H)}{m^2}:b(H)\le cm,\quad m\ge1\right\},\qquad 0\le c\le1 .
$$
La normalización permite elegir dos vértices independientes con reemplazo. Una arista se conserva con la probabilidad dada por la densidad indicada.

**Proposición.** Para $r\ge2$ y $1\le j<r$, con $c=(r-j)/r$, se tiene uniformemente
$$
  1-B(c)-\frac{1}{r+1}\le D_0(r,j)
                 \le 1-B(c)+O\left(\sqrt{\frac{\log r}{r}}\right).
$$
Por tanto si $j/r\to a\in[0,1]$, entonces $D_0(r,j)\to1-B(1-a)$. Para $5/6\le a\le1$ este límite es $1/2$. La identificación con B deja por evaluar los valores de la función extremal de libros allí donde no se conocen.

**Prueba.** Todo grafo con más de $m^2/4$ aristas tiene $b(H)>m/6$ por el teorema de Edwards y de Khadžiivanov y Nikiforov, recogido en [Bollobás y Nikiforov, corolario 3](https://arxiv.org/pdf/math/0405080#page=5). Las bipartitas completas equilibradas muestran que $B(c)=1/2$ en $[0,1/6]$. Para $0<c'\le c$, añadir vértices aislados a un grafo admisible a c da
$$
                  (c'/c)^2 B(c)\le B(c')\le B(c).
$$
En detalle, sustituir primero cada vértice por h copias independientes con las adyacencias completas entre clases vecinas. El tamaño del mayor libro se multiplica por h. Ampliar el número de vértices a $\lceil hmc/c'\rceil$ con aislados y hacer tender h a infinito. Así B es continua, incluido en los extremos.

Para la cota inferior aplicar la definición de $D_0$ al grafo inicial $K_{r+2}$. Un subgrafo admisible, completado con aislados hasta tener $r+2$ vértices, cumple $b(H)\le r-j\le c(r+2)$. La fracción retenida es a lo sumo $B(c)(r+2)/(r+1)$.

Para la cota superior, si $c\le1/6$, conservar únicamente las aristas que cruzan un corte aleatorio retiene en media la mitad y no deja triángulos. Si $c>1/6$, fijar un grafo H admisible a c y poner $\delta=12\sqrt{\log(r)/r}$. Basta probar la afirmación para r suficientemente grande, así que $\delta<1$. Etiquetar independientemente los vértices del grafo inicial con una etiqueta nula de probabilidad $\delta$ o, con probabilidad $1-\delta$, un vértice uniforme de H. Conservar las aristas cuyas etiquetas son adyacentes en H.

Condicionadas a las etiquetas adyacentes de los dos extremos, las posibilidades de conservar cada uno de sus triángulos son independientes y de probabilidad a lo sumo $(1-\delta)c$. Los terceros vértices son todos distintos. Hay como máximo r. La probabilidad de superar $rc$ triángulos está acotada por la de que una binomial de r ensayos con parámetro de pérdida $1-(1-\delta)c$ pierda menos de j. La estimación exponencial de [conectores](conectores.md#cotas-superiores), con $\mu-j=rc\delta$ y $\mu\le r$, da a lo sumo $r^{-2}$. Borrar las aristas que excedan ese máximo. Esto no aumenta el número de triángulos en ninguna arista. Queda en esperanza una fracción al menos
$$
               (1-\delta)^2\frac{2e(H)}{m^2}-r^{-2}.
$$
Tomar el supremo sobre H prueba la cota uniforme y la continuidad demostrada da los límites. ∎

No se puede aplicar el argumento del corte para D. Una vez eliminados los triángulos, exigir un testigo por cada arista obliga a quitarlas todas. En el régimen de [conectores](conectores.md) las dos funciones ya difieren incluso en su término principal.

## Otros valores explícitos

Si $s\ge4$ es entero y $a=2/3+2/(3s)$, el límite es $a-1/3$. En efecto, para $c=1-a=(s-2)/(3s)$ se tiene $B(c)=c+1/3$. La cota superior es el [corolario 2 de Bollobás y Nikiforov](https://arxiv.org/pdf/math/0405080#page=4) si la densidad supera $1/2$, e inmediata en caso contrario. La igualdad la da la construcción de Erdős, Faudree y Rousseau de su ejemplo 4. En $[3]\times[s]$ dos vértices se unen cuando difieren en ambas coordenadas. Cada vértice tiene $2(s-1)$ vecinos y cada arista tiene $s-2$ vecinos comunes de sus extremos. Por ello $2e/(3s)^2=2(s-1)/(3s)=c+1/3$ y se satisface la condición de libro con igualdad.
