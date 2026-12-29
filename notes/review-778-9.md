# Revisión adversarial de la cota de la transversal azul

29 de diciembre de 2026 UTC. Lectura de IA de [transversal](778/transversal.md) y del mecanismo de reservas, potencial rojo y pagos de [cascada](778/cascada.md). Sin revisión humana ni formalización. El enunciado resiste el examen. Requiere mantener la convención auxiliar del último movimiento, que no era explícita al comenzar esta revisión.

## Lista y penalizaciones

Las uniones de dos cliques que comparten al menos dos aristas corresponden a intersecciones de al menos tres vértices. En la esperanza, una vez elegida la primera, cada otra clique tiene todavía probabilidad $T/A_k$ de selección. La cota relativa del término de parejas es $O(Tn^{-3+o(1)}+n^{-1+o(1)})=o(1)$ por el corte en $n^{5/2}$. En cada tupla de la segunda penalización los miembros son distintos y la única arista común a más de un miembro es e, con multiplicidad d. Por ello el cociente entre peso inicial de la unión y producto de pesos es $2^{d-1}$. La suma sobre tuplas ordenadas se acota por la potencia de la suma de las masas esperadas individuales, usando independencia **antes** de ampliar a todas las tuplas. Sustituir $Ta/N=L/4$ da exactamente $NL2^{-d}\le4Ta x^{-6}=o(T)$. No hay que pagar otro factor d factorial.

En una posición cualquiera las uniones pesan al menos el producto incluso con términos muertos. La probabilidad de una repetición en dos extracciones es a lo sumo $1/t$ y la de una intersección grande entre miembros distintos es menor que $1/t$ si la primera penalización es menor que t. Se usa así su coeficiente dos para contar ambos órdenes de extracción. Como $d=O(\log x)$ y $t\ge L\gg x^2$, la cota inferior de $1/2$ en la selección de una tupla es uniforme. Multiplicando por $t^d$ y el coeficiente $2/L^{d-1}$ se obtiene una penalización al menos t. En particular el saldo de una sublista con suma de pesos al menos L es no positivo. En las asignaciones a aristas para acotar P, dos sublistas distintas no comparten cliques, así que no se cobra dos veces un mismo término negativo. Con dos aristas libres se tiene $P_{uv}\le t-4(t^2-t/4)\le1/4$ como antes.

## Juego, constantes y última arista

Durante una pareja de turnos grandes u,v la variación de $P-\lambda R$ coincide con la diferencia de los valores elegibles antes de u, menos $P_{uv}$ más $\lambda R_{uv}$. Los turnos de reserva intercalados no cambian el cálculo grande. Las detenciones de los testigos después de v no cambian su valor. Cada nueva reserva tiene una entrada propia ya registrada y por tanto está pagada incluso en mitad de los trámites antes de comprobar una posible primera entrada mala. En particular $2LB\le\lambda R_{\rm todas}/n^2$ porque $16N/n^2>2$. Además $\lambda/T=64a=O(x^2)$ y $R_0\ll c/x^4+n^{-1+o(1)}$, con lo que $2\lambda R_0=o(T)$. El coste de ciclos es a lo sumo $N/8\le n^2/16$. Puesto que $T\ge(1/16+\varepsilon)n^2$ para n grande, el margen relativo $c'_\varepsilon$ propuesto es válido y el límite $P\le NL$ fuerza $R_{\rm malas}<1/16$. Basta que se mantenga esto en las entradas. Inmediatamente después de un movimiento azul grande R no aumenta.

En el caso de una última azul grande u sin roja grande posterior, el incremento **real** sería $P_u$, que puede ser muy negativo pues sólo se ha acotado superiormente. El gasto de L requiere la eliminación ficticia de u en el cálculo azul, como indica la sección 6 de cascada. Esa eliminación modifica P en $-P_u\ge-L$ y sólo deja vivas cliques realmente azules al final. Es válido también para S elegida después de conocer la coloración final. Otra opción es usar la cota del instante anterior a esa última azul, ya que todas las cliques con peso positivo en ese instante terminan azules. He solicitado explicitar esta convención al autor.

## Eliminación final y refuerzo

Anular los pesos cuyas aristas tienen intersección con una exclusión preserva todas las desigualdades locales. Cada exclusión baja P a lo sumo en L y al final una transversal anula todas las contribuciones positivas. Así $|S|\ge c'_\varepsilon T/L=c'_\varepsilon N/(4a)$.

También hay un empaquetamiento fraccional de esa masa. En la lista final con el eventual borrado ficticio ya efectuado, conservar las cliques vivas. Todas pesan uno. Mientras existan dos de ellas con al menos dos aristas comunes, quitarlas a ambas. La desaparición de su penalización compensa las dos unidades positivas perdidas y los otros términos desaparecidos son no positivos. Mientras una arista tenga al menos L cliques de la lista actual, suprimirlas todas. El saldo local no positivo probado arriba impide que baje P. Quedan al menos $c'_\varepsilon T$ cliques con a lo sumo L por arista y con intersección por parejas en a lo sumo una arista. El peso $1/L$ por clique da la afirmación fraccional sin afirmar la existencia de un empaquetamiento entero del mismo tamaño.

## Comprobación final

Releída la aclaración de la eliminación ficticia en transversal. Queda resuelta la objeción del último turno.
