# Restricciones sobre pares en la envolvente y obstrucciones ponderadas

29 de diciembre de 2026 UTC. Consecuencias de [las tres esquinas de peso dos](triangulo.md). [Antecedentes y alcance](frontera.md).

## 1. Umbral para tres parejas de soporte

En un conjunto sin tres colineales considerar tres parejas disjuntas A, B y C y otros m puntos llamados interiores. Se pide en ese subconjunto de $m+6$ puntos lo siguiente.

1. Las tres parejas son aristas de la envolvente.
2. Cada interior está dentro de los ocho triángulos que se obtienen eligiendo un miembro de cada pareja.
3. Ninguna recta por dos interiores separa a los miembros de alguna de las tres parejas.

**Corolario.** Si $m\ge15$ hay siete en posición convexa. Para $m=14$ existe una configuración que cumple las tres condiciones y carece de heptágonos.

Elegir un representante de cada pareja y darle peso dos, y peso uno a cada interior. La condición 2 y [el teorema del triángulo](triangulo.md) dan una selección convexa de peso al menos siete. En ella duplicar todos los representantes elegidos usando los otros miembros de sus parejas.

Para comprobar la convexidad basta revisar las cuaternas. En las que no repiten pareja, todos los signos relevantes se conservan. Para ternas con dos interiores vale por 3, con un interior y dos representantes vale por 2 y por el orden cíclico de las tres aristas disjuntas sobre la envolvente. También por ese orden los triángulos completos conservan su signo. Para una cuaterna que contiene una pareja completa, los otros dos puntos quedan al mismo lado de su recta por 1. Recíprocamente la pareja queda al mismo lado de la recta de los otros dos. En efecto, esto es 3 si los otros son interiores, es 1 si forman otra pareja y se sigue de 2 y del orden cíclico si son un representante y un interior. Por tanto la cuaterna tiene dos aristas opuestas de soporte y es convexa. Esto prueba el primer enunciado.

En la [ampliación del testigo a 32 puntos](triangulo.md) conservar sólo $t=0,1$ en cada esquina y los catorce interiores. El [mismo programa](../../experiments/107/treinta-dos-triangulo.py) comprueba las tres condiciones para estos 20 puntos. Al ser subconjunto del testigo de 32 no hay heptágonos.

## 2. Cantidad de puntos ordinarios

En el [modelo de obstrucciones mínimas de Davis y OpenAI Codex](https://itsdavis.com/solved-conjectures/results/erdos-szekeres-ordered-cluster-profiles/weighted-obstructions/) tomar $s=6$. Cada esquina de la envolvente es un ancla de peso h y masa $T(h)=\sum_{j<h}\binom5j$ con $j\ge0$. Los puntos ordinarios, de peso y masa uno, son interiores. La masa total es 33 y todo subconjunto convexo debe tener peso a lo sumo seis. Estas propiedades se obtienen allí en caso de fallo del problema 107 para siete vértices.

**Corolario.** Toda configuración con esas propiedades tiene a lo sumo dos anclas de peso dos, ninguna de peso superior y al menos diecinueve puntos ordinarios.

En efecto hay al menos tres anclas pues con menos de tres puntos y peso total a lo sumo seis se alcanza como máximo masa 32 por la simetría de la fila binomial. La suma de pesos de las anclas no excede seis. Por ello el peso mayor es a lo sumo cuatro.

Si es cuatro, las demás anclas son unitarias y, quitando la de peso cuatro y masa 26, quedan siete puntos. Proyectando desde esa esquina como en §1 de [triángulo](triangulo.md), los siete no tienen una copa de tres, ya que con la esquina daría peso siete. Luego forman un arco de siete, prohibido. Para la proyección se puede completar la esquina a un triángulo que contenga estrictamente a todos los demás puntos, tomando un ángulo ligeramente mayor que el de la envolvente.

Si el máximo es tres, sólo puede quedar como mucho una segunda ancla no unitaria, de peso dos. De existir, reemplazarla por seis puntos en un arco pequeño como en la construcción de [Davis y OpenAI Codex](https://itsdavis.com/solved-conjectures/results/erdos-szekeres-ordered-cluster-profiles/weighted-obstructions/). Más explícitamente, con tangente $u$ y normal exterior $v$ de una recta de soporte estricta en esa esquina P, tomar $P+\epsilon t u+\epsilon^3 t^2v$ para seis enteros $t=0,\ldots,5$. Para $\epsilon$ suficientemente pequeño, todas las rectas de parejas de esos puntos dejan a los demás puntos antiguos del lado interior, y las orientaciones de ternas con un nuevo punto coinciden con las de P. Un conjunto convexo que use algún punto antiguo no puede usar tres puntos nuevos, pues el intermedio queda en el triángulo de los otros dos y el antiguo. Esto se comprueba también con el producto de las cuatro orientaciones, ya que el antiguo cae bajo las tres rectas de las parejas en coordenadas u,v. Por ello no aparece ningún conjunto convexo de peso superior a seis.

Al quitar ahora la esquina de peso tres y masa 16 quedan 17 puntos unitarios. Proyectados desde ella, no tienen una copa de cuatro ni un heptágono. Esto contradice [Baek, teorema 1.6](https://arxiv.org/pdf/2206.04260#page=2), tras reflexión si procede.

Finalmente, si hay tres anclas de peso dos serían exactamente las tres esquinas y quedarían quince ordinarios, contradiciendo el teorema del triángulo. Con a lo sumo dos anclas dobles y suma de pesos a lo sumo seis, la masa de la envolvente es a lo sumo $2\cdot6+2=14$. Quedan al menos 19 puntos ordinarios. Para mejorar esta última cifra queda por tratar el caso de dos dobles y dos unitarias.
