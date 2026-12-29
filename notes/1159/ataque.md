# Un plano que excluye simultáneamente muchos modelos aditivos

29 de diciembre de 2026 UTC. Obstrucción parcial para [Erdős 1159](fuentes.md). Se usa el [plano de André con clases de norma](normas.md). Los subespacios a los que se aplica la obstrucción pueden escogerse después de ver el plano. Se permite añadir puntos externos arbitrarios y borrar una parte del modelo.

## Enunciado

Fijar un primo p. Para cada primo $\ell$ suficientemente grande poner
$$
 d=\ell+\lceil 7\log_p\ell\rceil,\qquad r=p^d,\qquad q=r^\ell,\qquad
 E=\mathbf F_{p^\ell}\subset \mathbf F_q .
$$
Hay un plano de André no desarguesiano de orden q con esta propiedad. Sean $f,g:\mathbf F_q\to\mathbf F_q$ aplicaciones aditivas tales que $u\mapsto(f(u),g(u))$ es inyectiva. Suponer que existen dos automorfismos de E, no necesariamente iguales, con
$$
            f(zu)=z^{p^a} f(u),\qquad g(zu)=z^{p^b}g(u)\qquad(z\in E).
$$
Llamar W a la imagen de la pareja. Para cualquier conjunto S que corte cada recta en a lo sumo C puntos y cualquier vector v se cumple
$$
             |S\cap(v+W)|\le Cq/p^\ell.                               \tag{1}
$$
Esto incluye el caso de un grafo de Frobenius arbitrario y el de cualquier subespacio E-lineal de tamaño q. El ahorro en (1) frente a q para C fijo es de factor $p^{(1-o(1))\sqrt{\log_p q}}$.

## Prueba

Elegir independientemente para cada clase $t\in\mathbf F_r^*$ una torsión $i(t)$ uniforme módulo $\ell$. Fijar f y g del enunciado y escribir
$$
    T=\{N(g(u))/N(f(u)): f(u)g(u)\ne0\}.
$$
El objetivo es encontrar una dirección U con $|U\cap W|\ge p^\ell$. La familia W y el conjunto T están fijados antes de elegir las torsiones.

* Si $|T|\le r/(2p^\ell)$, todas las direcciones usadas por los $q-1$ vectores no nulos de W están entre los dos ejes y las $|T|(q-1)/(r-1)$ pendientes de dichas clases. Para $\ell$ grande el total es menor que $(q-1)/p^\ell$. Alguna dirección contiene al menos $p^\ell$ vectores de W, independientemente de las elecciones.
* Si $|T|>r/(2p^\ell)$, basta una clase $t\in T$ tal que $a+d i(t)\equiv b\pmod\ell$. En efecto, tomar un testigo u del cociente t y la dirección de pendiente $g(u)/f(u)^{r^{i(t)}}$. Contiene a todos los $(f(zu),g(zu))$ con $z\in E$, que son $p^\ell$ vectores distintos por inyectividad. Como $\ell<d<2\ell$, la congruencia pide exactamente una torsión. La probabilidad de no encontrarla en T es a lo sumo $\exp(-r/(2\ell p^\ell))\le\exp(-\ell^6/2)$.

Hay a lo sumo $p^{2(d\ell)^2}$ pares de aplicaciones aditivas, contando incluso las no admisibles como cota del número de pares. Para cada par válido se pueden fijar los exponentes de antemano. La suma de las probabilidades de fracaso es $o(1)$. También es $o(1)$ la probabilidad de una elección constante, igual a $\ell^{2-r}$. Por tanto existe una elección simultánea no constante. Su plano es no desarguesiano por la [prueba de cierre bajo suma](normas.md#plano).

Para cada W su dirección U ya encontrada descompone $v+W$ en a lo sumo $q/p^\ell$ partes contenidas en rectas paralelas a U. Cada parte es una traslación de $U\cap W$, pues ambas son subespacios aditivos. Se obtiene (1). $\square$

## Qué se excluye

Todo bloqueador proyectivo tiene al menos $q+1$ puntos por recuento de incidencias y, con tope C, a lo sumo C de ellos en el infinito. Por (1), si C es fijo, ni siquiera la unión de $o(p^\ell)$ de estas traslaciones y $o(q)$ puntos adicionales puede contenerlo. La conclusión sigue vigente si se desea un tamaño ligeramente mayor que q. No se ha probado que todos los bloqueadores puedan aproximarse por esas uniones, ni que un plano de esta secuencia excluya un tope absoluto para conjuntos arbitrarios.
