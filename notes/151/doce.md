# La frontera completa de doce

> **Atribución corregida.** El [trabajo previo sobre 53](https://erdosproblemaday.com/submission/5jroao) y [la extensión hasta 66](https://erdosproblemaday.com/submission/jnk52w) ya cubrían este alcance. Esta nota conserva otra demostración para comparación. Véase la [rectificación](frontera.md).

Consecuencia de [la prueba con un núcleo de cobertura](nucleo.md). A los resultados previos de [Palomar](https://github.com/SanskarX10/palomar-erdos151) y [twinkevangelism](https://github.com/twinkevangelism/erdos-research/blob/main/problem151/order50/PROOF.md) corresponde la siguiente demostración alternativa de un resultado conocido.

**Proposición.** Para todo grafo G de orden $n\ge53$ con $\beta(G)\le11$ existe un subgrafo generador sin triángulos que contiene una arista de cada clique maximal no trivial de G.

**Prueba.** Supongamos que falta el subgrafo. Al pasar al grafo mínimo en aristas de §1 de la prueba del núcleo, sigue faltando, ya que cada clique maximal antigua contiene una clique maximal no trivial posterior. En efecto, el conjunto de sus vértices no puede volverse libre. Una cobertura posterior serviría por tanto para el grafo antiguo. Esta es toda la hipótesis de imposibilidad usada al elegir J. La existencia de un independiente de doce en todo grafo sin triángulos ya no hace falta.

En las operaciones de estrella y cuadrado y en el paso al núcleo de Ramsey en ausencia de una cuatro-clique en J, el único requisito de tamaño es que al retirar 25 vértices queden al menos 28. Se mantiene. El argumento de trazas contra una clique de cinco o más sólo mejora al crecer n. La condición de ocho vértices y la estrella ampliada se mantienen sin alteración.

Para la cuatro-clique en J sea $m=n-53$, $z_0=17+W+D$ y $r_i^0=z_0+8-d_i$. Se tiene $z=z_0+m$ y $r_i=r_i^0+m$. Todos los argumentos de coste mixto son sobre residuales de orden entre 31 y 35, sin usar en ellos el orden ambiente. Se mantienen $31\le r_i^0\le r_i\le r_i+k_i\le34$ y $W+D-\min d_i\le9$. Las cotas de inserciones de §3 cuentan todos los ceros, sin fijar de antemano su número. Las de pérdidas h y L sólo usan los defectos.

En (2) se puede cambiar z por $z_0$ y cada $r_i$ por $r_i^0$ a la vez. Por cada paso que se retrocede la izquierda baja al menos 36 en total, mientras que la derecha baja 14. Así se excluyen $z_0=26,27$ con la misma tabla. Lo mismo se hace en (3) **después** de pasar el término $-\sum_i f(r_i)$ al otro lado y cancelar las dos copias. Quedan los cuatro precios $f(r_i+k_i)$, que bajan al menos 36 por paso. Las restricciones de grado interno y tamaño de las ampliaciones que impone el programa para $r_i^0$ son más débiles o iguales. La clasificación de perfiles y los tres máximos de la prueba del núcleo dan la misma contradicción. Esto demuestra la proposición.

**Corolario.** La desigualdad del problema 151 vale en todos los órdenes con $H(n)\le12$. Para $n\ge53$ un contraejemplo tendría $\beta(G)<H(n)\le12$, luego la proposición daría una cobertura. Su independiente de tamaño $H(n)$ sería libre en G. En $n\le52$ usamos el [resultado previo](https://github.com/twinkevangelism/erdos-research/blob/main/problem151/order50/PROOF.md), que también se deduce de la reducción de trazas expuesta en §1 y de Palomar. En efecto, hasta 46 sirve [Porto](https://github.com/drporto-bit/erdos-problem-151). En los órdenes 47 a 52 se tiene $H(n)\le11$ por [los grafos de Ramsey](https://www.ramseygraphs.org/numbers). Un contraejemplo mínimo en aristas tendría $\beta\le10$, por lo que una clique máxima de tamaño cuatro daría $n\le4+U_7+3\cdot7-6=46$ y una mayor daría aún menos. Sin esas cliques se aplica Palomar.

Por $R(3,13)\ge61$ esto incluye, en particular, cada orden hasta 60. Ya había argumentos para muchos de ellos. Se conserva este argumento del paso en 53 y de cobertura uniforme, incluso si los valores exactos de $R(3,12)$ y $R(3,13)$ cambian dentro de los intervalos conocidos. Este argumento se limita a $H(n)\le12$.

Para la verificación de los umbrales hasta once con el censo de esta edición véase [umbrales pequeños](umbrales.md). En la prueba uniforme, para $m>0$ incluso se tiene $W+D-\min d_i\le9-m\le8$, así que alguna ancla está saturada y $z_0\le26-m\le25$. Las tablas de fibras grandes sólo son necesarias cuando $m=0$.

[Revisión del traslado](../review-151-doce.md), [núcleo y estrella](../review-151-nucleo.md), [precios](../review-151-precios.md), [censo](../review-151-soportes.md) y [cobertura formal](lean.md). Son lecturas adversariales de IA. No ha habido arbitraje humano en este proyecto.
