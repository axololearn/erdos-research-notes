# Revisión de trasladados y energía de huecos

29 de diciembre de 2026 UTC. Lectura independiente por IA de [trasladados](153/trasladados.md), SHA-256 3a591c3ad87fa62f1e32a45a3fd2b04e819dd0ac6a7334a4d56100d00107a301, y [P153Short](../lean/Erdos/P153Short.lean), SHA-256 ec55796f3029e9110154f07031e563fc5a2e451d146413e7b09ec4da344cccca. No hallé una objeción invalidante.

## Intentos de refutación

* **Normalización.** A y H no son vacíos por los umbrales. Si sus mínimos son a y h, trabajar con $A-a,H-h$ y el soporte $T-a-h$. Una cubierta B con puntos extra se puede intersectar previamente con T para evitar negativos al trasladarla. Todas las sumas de dos marcas cambian en $-2a$, así que conservan orden, distancias y número. Sidon se conserva al cancelar esa misma traslación en ambos miembros de una igualdad de sumas. Lean parte de naturales con mínimo de A en cero. No presupone un mínimo concreto de H.
* **Cobertura y concentración.** Cada pareja $i\ne j$ de desplazamientos da a lo sumo una coincidencia. Si $x+i=y+j$ y $v+i=w+j$ entonces $x+w=y+v$, y Sidon obliga a $x=v,y=w$ porque $x\ne y$. En la diagonal se contaron nh coincidencias y se ha permitido sobrecontar h en la cota. El intervalo cerrado de radio D tiene $2D+1$ enteros, que sí caben en q intervalos semiabiertos de u enteros por la desigualdad **estricta** $2D<qu$. Cerca de cero se empieza en $\max(0,i-D)$. H puede tener huecos arbitrarios, y la concentración se deduce para algún comienzo s.
* **Peso local.** Bastan $b>2dn$ y $n^2\le2du$ para $bu\ge n^3$. La cubierta sigue sirviendo para el conjunto restringido de desplazamientos. Cada marca menor que L aporta todas sus b incidencias en J. La expansión del cuadrado aporta $3|J|b^2$ por el incremento del peso de 1 a 2. Al cancelar el término $2n^2b^2$ queda $2nr\le n^3/b+2u+3|J|\le9L$. Ninguna desigualdad exige igualdad de B con la suma.
* **Coste.** El conjunto de sumas incluye los dobles y tiene $t=n(n+1)/2$ elementos. Para marcas normalizadas, los $t-1$ huecos suman $2D$. La energía de Lean divide implícitamente por t al usar la desigualdad multiplicada $Kt\le\sum g^2$. Las unidades de $[s,s')$ pertenecen al hueco de extremo izquierdo s, incluidos los huecos que pasan por un corte. El máximo no aporta una unidad adicional. Los costes recortados se suman por abajo, pues dividir una longitud en partes no aumenta la suma de cuadrados. La última banda termina en o antes de $2D$ y no se fuerza a una suma de valor exactamente $2L$ a ser extremo izquierdo de un hueco con intersección positiva.
* **Cuantificadores.** Para cada K fijo d es constante, y el tamaño mínimo de H es una constante por n. Si existe una sucesión de elecciones de H para la que el cociente de tamaños diverge y el soporte satisface la cota asintótica, para cada K se alcanza (1) eventualmente. Se permite elegir H distinto según el tamaño. Para $r=o(n)$ intervalos que cubren A se tiene $r\ge1$ y $|H|/n\to\infty$, mientras $r|H|/n^2\le\sqrt{r/n}\to0$. Contar longitud geométrica en lugar de cantidad de enteros sólo añade a lo sumo r al volumen inicial. El criterio no establece la existencia de tales desplazamientos para todo Sidon.

## Correspondencia con Lean

Compilé Erdos.P153Short y un corolario con los umbrales escritos exactamente como $2d^2\le n$, $2n(1+8(K+1)d^2)<|H|$ y $2d|B|\le(2d+1)n^2$. La última forma concuerda con la resta truncada de naturales también cuando $|B|<n^2$. CoversShifts exige cada suma individual en B. El paso a H' restringe ese mismo predicado por pertenencia a H. Las dependencias axiomáticas de translated_cost, width_consecutive, width_max y sums_card son propext, Classical.choice y Quot.sound. La reducción desde enteros y la lectura de la consecuencia secuencial son argumentos escritos.

## Una extensión escrita a coberturas parciales

Para la consecuencia asintótica basta que una cubierta de tamaño $\le(1+o(1))n^2$ contenga las sumas de una fracción $1-o(1)$ de las **parejas** de $A\times H$. Esto no requiere que la suma completa sea pequeña.

Fijar K y d como en la nota. Tomar $\delta=1/(8d)$ y descartar desplazamientos con más de $\delta n$ fallos. Por la hipótesis se descarta una proporción que tiende a cero. Conservar la notación H y h para los restantes. En la concentración, Cauchy aplicado en B da ahora $(1-\delta)^2(nh)^2$ en la izquierda. La cota del segundo momento sigue sirviendo al restringir las coincidencias. Si no se concentrara H, resultaría $h\le2(n+qk)/(1-\delta)^2$, imposible para n suficientemente grande.

En el intervalo elegido, la masa en B es al menos $(1-\delta)nb$ y la de J al menos $(r-\delta n)b$, al redefinir $J=B\cap[s,s+L+u)$. Los dos errores en la estimación del peso dejan
$$
                  2nr\le 9L+4\delta n^2\le 10L
$$
por $n^2\le2du$ y $u\le L$. El resto de la prueba es idéntico. Esto es un refuerzo escrito de la condición suficiente. La formalización leída exige cobertura total.
