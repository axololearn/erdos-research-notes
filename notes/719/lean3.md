# Certificado de la obstrucción local

[Fuente](../../lean/Erdos/P719Forest.lean) para [local §1](local.md). Cada fila es el conjunto de sus caras, representadas por etiquetas. En el espacio de nombres `Erdos.P719.Forest` se verifican dos implicaciones.

* `strict` toma originales M y exteriores E. Si cada subconjunto de j originales, $1\le j\le t$, admite menos de j exteriores con todos sus contactos en dicho subconjunto, cualquier empaquetamiento en la unión que retire de uno a t originales pierde tamaño.
* `cover` toma el conjunto R de etiquetas rojas. Si toda exterior usa alguna etiqueta roja y cada etiqueta restante es exclusiva de una exterior como máximo, una cubierta C de E cumple $|R|\le |C|+a$ bajo la hipótesis de que cada subconjunto rojo que evita contener la parte roja entera de cualquier exterior tiene talla a lo sumo a.

En la aplicación las dos hipótesis de tamaño provienen del bosque inducido y de la independencia de Q, respectivamente. La realización de las filas por símplices, la construcción aleatoria y la eliminación de testigos siguen en papel.

Compilado en Lean 4.37 con mathlib. Ambas consultas de axiomas devolvieron únicamente `propext`, `Classical.choice` y `Quot.sound`.

## Recuento de singulares y ausencias dobles

31 de diciembre UTC. [P719Holes](../../lean/Erdos/P719Holes.lean) para [huecos §5](huecos.md). En `Erdos.P719.Holes`, `swap` da la comparación entre los dos términos de una pareja y los dos alineados al poner $x=1/a$, $y=1/b$. `localCharge` usa esa desigualdad en la suma sobre las r ayudas de una singular, con $g(e)=1/s_e$ y la hipótesis (5) tras sumar $s_e-1$ en ambos lados. `globalCharge` toma como F las singulares y como E las ayudas usadas por alguna. Suma la desigualdad anterior y llega a
$$
          (r-1)(r|F|-|E|)\le\sum_{e\in E}t_e.
$$
Se asumen el doble conteo de incidencias con pesos arbitrarios y las hipótesis puntuales. La reposición de caras que da (5), el control $\sum_{e\in E} t_e\le 2rD$ y el resto del argumento son externos. Compilado y comprobados los axiomas de las tres declaraciones, sólo `propext`, `Classical.choice` y `Quot.sound`.

## Máximo de llegadas y extracción

31 de diciembre UTC. [P719Orbit](../../lean/Erdos/P719Orbit.lean) corresponde a [órbita §§3–4](orbita.md). En `Erdos.P719.Orbit`, `inverse` recibe b, la unión Z de las dos privadas de b, el conjunto V de índices v admisibles y el punto a omitido para cada índice. Si dos índices distintos comparten el punto omitido y, en su fila pública, la única presencia permitida entre las caras indexadas es la de esas dos, obtiene $|V|\le\min(2,|b|-1)$. Se asume también $V\subseteq b$ y $a(v)\in b-v$. La declaración `secant` prueba la comparación de §4 después de quitar denominadores positivos. Quedan en papel las premisas sobre la fila pública, la reconstrucción a partir del índice, la suma sobre los cambios de cubierta y el paso a esperanza. Compilado con Lean 4.37 y mathlib. Las dos consultas de axiomas sólo devolvieron `propext`, `Classical.choice` y `Quot.sound`.

En el mismo módulo, `conditional` verifica la eliminación algebraica de los patrones con una cara hacia el exterior en [órbita §7](orbita.md). X e Y son las cantidades de patrones del primer y segundo tipo en el condicionamiento, D la suma de dobles soportadas en Z, $m=2h+3$. Se asumen la identidad de cambios y el recuento de dobles. La conclusión es (6) tras multiplicar por el número de estados. Compilada, con los mismos tres axiomas.
