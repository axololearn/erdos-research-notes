# Lectura adversarial de los cambios de etiqueta del 153

29 de diciembre de 2026 UTC. Revisé las dos primeras secciones de [cambios](153/cambios.md), incluida la consecuencia asintótica para los rangos. No encuentro una objeción invalidante. Esta es una revisión matemática escrita.

## Casos delicados

* Con celdas semiabiertas, dos ventanas de traslado de longitud L que contienen un mismo cambio tienen sus orígenes en la celda del extremo izquierdo de ese cambio o en la anterior. Hay a lo sumo un origen elegido por celda. Que los r valores no aparezcan consecutivos en la ventana no perjudica, porque r etiquetas distintas exigen al menos r tramos en la lista completa recortada. El paso a filas permite $R\ge1$ y $m\ge0$. Los puntos de filas válidas siguen satisfaciendo la cota de Cauchy sobre parejas ordenadas dentro de celdas.
* Para Cauchy sobre $[L,2L)$ se cuentan huecos que intersectan con longitud positiva. Su extremo izquierdo pertenece a S y es menor que $2L$, aun si queda a la izquierda de L. En particular no hay que sumar un hueco a la cota ya disponible. La suma de los cuadrados de varios recortes disjuntos no supera el cuadrado del hueco original. Las bandas caben entre 0 y $2D$. Para hacer explícito que hay escalas, $D\ge n(n-1)/2$ por diferencias positivas distintas.
* El aumento en un récord se mide respecto del máximo de **todos** los índices anteriores. Éste domina el valor en el índice inmediatamente anterior, luego el aumento es a lo sumo n. Dos récords distintos dan la desigualdad de pendientes directamente de sus valores, sin interpolar índices. El primer índice siempre entra para $L>0$. En el segundo barrido, el salto de j a l consume precisamente los huecos de índices $j,\ldots,l-1$. No se cobra dos veces el de l, ni se exige que l acabe en Y. La suma sobre M huecos distintos de longitudes enteras positivas es al menos $M(M+1)/2$ aunque los tramos estén separados.
* Dos parejas de $X\times Y$ con la misma etiqueta y distintos índices producen distancia al menos $n|i-k|/8$ por desigualdad triangular inversa. Esto excluye la inversión de una pareja, incluso si $X\cap Y$ no se presupone vacío. En cada tramo se usa la distancia entre el primer y el último valor, que puede ser cero en un tramo unitario. Las longitudes espaciales suman a lo sumo $2D$. Los dobles no se pierden.
* La cota global usa $4D^2\le(t-1)tQ$. Con coste acotado y $T=o(n^2)$, el número de bandas desde $\lceil E\rceil$ tiende a infinito por la cota inferior de D. Si se quiere una constante explícita, con $Q\le C$ y $J=\lfloor289C\rfloor+1$ resulta $D<2^J\lceil E\rceil$ y por tanto $T>D/2^{J+1}-16D/n-3/2$.

## Refuerzo posible con peso logarítmico

Para $n\ge2$ y etiquetas de rango, la misma separación da la estimación escrita
$$
  Q\ge W-2\log(1+W)-23,\qquad
  W=\max\{0,\log(n^2/(n+T))\}.
$$
Se usan logaritmos naturales. El interés está en el coeficiente del término creciente.

Sean $A_0=n+T+D/n$, $Z=\max\{0,\log(D/A_0)\}$, $\epsilon=1/(1+Z)$, $b=2+2\epsilon$, $c=2+\epsilon$. Aplicar el barrido de récords con b en vez de 8 a las marcas a lo sumo x, para todo real $x\ge0$, y el barrido de saltos con c en vez de 4. Quedan al menos $(1-2/c)n$ índices en Y y la separación para una misma etiqueta es al menos $n(1/c-1/b)$. Así
$$
 F(x)=\#(A\cap[0,x])\le (bx+E')/n,\quad
 E'=\frac c{c-2}\left(T+1+\frac{2bc}{b-c}\frac Dn\right)
        \le L:=72A_0/\epsilon^2.
$$
El número de sumas a lo sumo x cumple
$$
 N(x)=\tfrac12\left(\sum_{a\le x} F(x-a)+F(x/2)\right)
 \le \frac{b^2x^2}{4n^2}+\frac{7 Lx}{n^2}\quad(x\ge L).
$$
En efecto $\sum_{a\le x}(x-a)=\int_0^x F(u)\,du$. Antes de simplificar, además del término cuadrático quedan $bLx/n^2+L^2/(2n^2)+(bx+L)/(2n)$ y se usa $n\le L\le x$, $b\le4$.

Si $D>L$, poner $H=\log(D/L)$. Integrar $1/x$ de L a D por huecos de S y mayorar en cada uno por $1/\max(L,s_i)$, con $s_i$ su extremo izquierdo. Cauchy da
$$
 H^2\le tQ\sum_{s_i\le D}\frac1{\max(L,s_i)^2}
 = tQ\left(\frac{N(D)}{D^2}+2\int_L^D\frac{N(x)}{x^3}\,dx\right)
 \le \frac{tQ}{n^2}\left(25+\frac{b^2 H}2\right).
$$
Aquí $b^2/4+7+14\le25$. Usando $t=n(n+1)/2$ y $u^2/(u+v)\ge u-v$ para $u,v>0$ queda
$$
 Q\ge \frac{4 H}{b^2(1+1/n)}-12.5
 \ge H-15.5.
$$
En la última desigualdad se usó $H\le Z\le\log n$ y $(1+\epsilon)^{-2}(1+1/n)^{-1}\ge1-2\epsilon-1/n$. Por la elección de L se obtiene $Q\ge Z-2\log(1+Z)-20$. Esta última desigualdad es trivial si $D\le L$, ya que entonces $Z\le\log72+2\log(1+Z)$.

Finalmente $D\ge n^2/4$ implica $D/A_0\ge n^2/(5(n+T))$, así que $Z\ge W-\log5$. Si $W\ge 1+\log5$, usar que $z-2\log(1+z)$ crece para $z\ge1$. Para W menor la cota anunciada es trivial. Esta ampliación tampoco excluye candidatos con $T$ de orden $n^2$.
