# Cuántos bloques se deben retirar antes de absorber errores en las dos plantillas

29 de diciembre de 2026 UTC. Resultado restringido a las construcciones de [dos plantillas](dos-plantillas.md), [tolerancia fija](tolerancia.md) y sus [variantes de pendientes](pendientes.md). Lectura adversarial de IA documentada en REVIEW.md.

## Proposición

Para todo parámetro fijo de esas construcciones, en **cada** celda llena hay $\Omega(p^6)$ parejas dobles y otras tantas sin cubrir. Las constantes pueden depender del parámetro. En particular, aunque se admita una tercera familia de bloques arbitraria, para producir un diseño con multiplicidades de pareja iguales a uno es preciso retirar o modificar $\Omega(n)$ bloques iniciales. Esto alcanza la asignación de pendientes corregida y el intercambio de coordenadas. No excluye elegir los soportes de tres plantillas simultáneamente con otros márgenes.

## Recuento en una recta de parámetros

Sean p grupos distintos indexados por x en el cuerpo de p elementos, de característica impar, y sean $A_x,B_x$ dos subconjuntos de ese cuerpo. Para $x\ne y$ y t arbitrario contar
$$
 \mu(x,y,t)=\mathbf1_{A_x\cap A_y}(t)+
 \mathbf1_{B_x\cap B_y}(-t-(x+y)/2).
$$
Supongamos que cada t pertenece a lo sumo a $(1-c)p$ de los $A_x$ y lo mismo para los $B_x$, con c positivo fijo. Entonces hay $\Omega_c(p^3)$ ternas con $\mu\ne1$.

En efecto, si fallase la cota habría una sucesión con $o(p^3)$ errores. Poner $a_x=p-|A_x|$, $b_x=p-|B_x|$. Para x fijo cada elección de $t\notin A_x$ y $s\notin B_x$ determina un único $y=-2(s+t)-x$ que da $\mu=0$, salvo si $y=x$. Hay a lo sumo p excepciones por x y no se cuentan dos veces las mismas ternas. Así
$$
 \sum_x a_x b_x=o(p^3).
$$
Se sigue por Cauchy que $\sum_x\min(a_x,b_x)=o(p^2)$. Partir los grupos en $X=\{x:a_x\le b_x\}$ y su complemento Y. De $\sum_x a_x,\sum_x b_x\ge cp^2$ se deduce que ambas clases tienen al menos $(c-o(1))p$ elementos.

Para x e y distintos de X, al variar t hay al menos $|B_x\cap B_y|-a_x-a_y$ ternas con $\mu=2$, ya que el mapa de t a la segunda posición es biyectivo. Por suma, incluyendo los términos diagonales de orden total $O(p^2)$,
$$
 \sum_{x,y\in X}|B_x\cap B_y|=o(p^3).
$$
El miembro izquierdo es la suma de los cuadrados de los tamaños de columna de B restringidos a X. Por Cauchy se tiene $\sum_{x\in X}|B_x|=o(p^2)$. Intercambiando las dos opciones vale $\sum_{y\in Y}|A_y|=o(p^2)$. Para $x\in X,y\in Y$ el número de t cubiertos es a lo sumo $|A_y|+|B_x|$. Esto deja $p|X||Y|-o(p^3)$ ternas sin cubrir, contradicción.

## Aplicación y coste de reparar

Por el [cambio de coordenadas](pendientes.md) del revisor, dentro de una celda llena la condición anterior se verifica en cada una de p rectas de parámetros. Para la ecuación de coincidencia $h_1=h_0+w(x+y)/2$ en el plano, usar $h_0=h_*+wt$ y $h_1=h_*-ws$ si $w\ne0$. Los conjuntos de t y s activos de cada grupo son los de la proposición. La cota uniforme por columna es la de los valores T, separados de p por una fracción positiva en cada construcción a parámetro fijo. Si $w=0$, cada h de las $p^2$ posiciones tiene al menos cp grupos ausentes de la primera columna y otros tantos de la segunda. Hay al menos $c^2p^2-p$ elecciones distintas de x e y ausentes respectivamente que dan pareja sin cubrir.

En ambos casos son $\Omega(p^4)$ diferencias de etiquetas erróneas contadas con sus grupos ordenados. Para cada una hay $p^2$ traslaciones de la pareja. Cada pareja aparece a lo sumo dos veces y el total en la celda es exacto, por lo que el número de parejas dobles es la mitad de las erróneas. Pasar de parejas ordenadas a no ordenadas sólo divide entre dos. Para el argumento basta que las traslaciones cubran todas las posiciones en la celda y que se mantengan los recuentos internos, sin condiciones sobre las parejas entre celdas.

Hay $\Theta(p)$ celdas llenas, así que quedan $\Omega(p^7)$ parejas dobles internas. Ninguna de ellas corresponde a un bloque de grupo. Cada bloque transversal original contiene a lo sumo p puntos en cada una de $O(p)$ celdas, luego afecta a $O(p^3)$ de esas parejas. Por tanto se deben tocar $\Omega(p^4)=\Omega(n)$ bloques, pues en toda pareja doble al menos uno de los dos bloques debe perder la pareja. Asimismo hay que cambiar $\Omega(p^6)$ incidencias de los bloques iniciales con puntos, porque cada retirada de una incidencia sólo afecta a $O(p)$ parejas internas de ese bloque. Se cuentan también las incidencias eliminadas al retirar bloques enteros.
