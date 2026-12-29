# Cambiar una vecindad sin copiar ninguna de las anteriores

29 de diciembre de 2026 UTC. Un criterio general para [Erdős 600](https://erdosproblemaday.com/problem/600). Las construcciones de [resistencia](resistencia.md), [regular](regular.md) y [esfera](esfera.md) no admiten una mejora por las dos operaciones allí indicadas, incluso para muchas posiciones. Aquí sí mejoran ampliamente al reconfigurar un solo vértice.

## Sustitución general

Usar la notación de [vecindades](vecindades.md). En G cada arista tiene entre uno y $t=r-1$ testigos. Sean $X$ los vértices a sustituir y $U_x\subseteq V\setminus X$ para $x\in X$. Se requiere que cada $G[U_x]$ tenga grados entre uno y $t+1$, y que sus conjuntos de aristas sean disjuntos dos a dos. Los vértices pueden repetirse entre distintos $U_x$. Denotar por O las aristas en $G-X$ sin testigo en ese grafo y por J la unión de los conjuntos de aristas de los $G[U_x]$.

Retener todas las aristas de $G-X$ salvo $O\setminus J$. Dar a cada vértice de X como nueva vecindad la correspondiente $U_x$, sin unir vértices de X entre sí. Las aristas antiguas que todavía tenían testigo no pierden ninguno de los que conservaban en $G-X$, pues lo que se quitó no estaba en triángulos de esa restricción. Cada arista de J tiene un testigo nuevo y ninguna recibe dos. Una arista de x a u tiene ahora exactamente tantos testigos como vecinos tenga u en $G[U_x]$. Por tanto
$$
  F_{r+1}(n)-e(G)\ \ge\
   \sum_{x\in X} (|U_x|-d_G(x))+e_G(X)-|O\setminus J|.                  \tag{1}
$$

En particular, si $s(x)$ cuenta las aristas de testigo único x, cada subconjunto U que evita x e induce grados entre uno y $t+1$ da
$$
  F_{r+1}(n)-e(G)\ge |U|-d_G(x)-s(x)
          +|\{e\in E(G[U]):W(e)=\{x\}\}|.
$$
Poner $a_*(G)$ igual al máximo tamaño de tal conjunto inducido sin la restricción de evitar x. Si contiene x, quitar x y los vecinos que por ello queden aislados reduce el tamaño en a lo sumo $t+2$. Por tanto en una sucesión de óptimos con diferencias acotadas, en **cada** vértice x se exige
$$
                        a_*(G)\le d_G(x)+s(x)+O_t(1),
$$
con el límite de las diferencias incluido en la constante. En el primer caso de Erdős, $t=1$, se requiere $a_*(G)\le3d_G(x)/2+O(1)$, incluso en el vértice de grado mínimo. Sirven en particular los extremos de todo emparejamiento inducido.

## Aplicación a las tres construcciones

En las clases de la sección 4 de resistencia hay q vértices de grados $(2+o(1))d$. Se encuentra un emparejamiento inducido de tamaño al menos $q/(100d)$, pues al elegir una arista se pueden retirar las incidentes en los dos extremos o en cualquiera de sus vecinos. Con grado máximo $3d$ se retiran a lo sumo $2(1+3d)3d$ y al principio hay $(1+o(1))qd$ aristas.

En cada par de clases del emparejamiento elegir dos hojas adyacentes en el grafo de hojas, y en la tercera hoja de su triple fijar un vértice ordinario ampliado. Sus vecinos en las dos hojas elegidas son $2D'$ posiciones, con $D'=Es^k$ en resistencia y regular o $D'=E|S|$ en esfera. Inducen un emparejamiento por la unicidad del triángulo en las aristas del vértice fijado. Al unir estos conjuntos entre las diferentes parejas de clases no se generan aristas adicionales. Se usa una sola hoja por clase elegida y entre parejas de clases distintas no hay aristas principales. Así se logra
$$
                a_*(G)\ge \frac{qD'}{50d},\qquad D=2dD'.
$$
La razón $a_*(G)/D$ tiende a infinito porque $q/d^2\to\infty$. Se puede sustituir cualquier vértice, incluso uno de los centros que no pertenece a ese conjunto, perdiendo a lo sumo $(3/2+o(1))D$ y recuperando al menos $qD'/(50d)-3$. El aumento es $n^{1-o(1)}$ y supera al grado máximo por un factor no acotado. Por tanto estos ejemplos no refutan la posibilidad de una mejora universal mediante (1). Queda abierto si un óptimo de G tiene que permitir tal mejora.
