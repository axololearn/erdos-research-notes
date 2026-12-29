# De una pérdida al proyectar incidencias a rectas en tres dimensiones

29 de diciembre de 2026 UTC. Arranque para el siguiente bloque de [Erdős 711](fuentes.md). Deducción condicional. [Revisión adversarial de IA](../review-711-25.md) sin objeción invalidante. No se ha demostrado que la pérdida de la hipótesis tenga que ocurrir.

## Reducción

Con las hipótesis de [paseo](paseo.md), tomar $0<\beta<1/32$, $0<\delta<\beta$ y un primo R elegido uniformemente entre $M/L^\beta$ y $2M/L^\beta$. Suponer que al menos una fracción fija positiva de las ML incidencias $(p,x)$ está en clases de
$$
                      (p\bmod R,x\bmod R)
$$
con al menos $L^\delta$ incidencias cada una. Para todo módulo salvo un conjunto de probabilidad $o(1)$, esta condición implica que un conjunto de a lo sumo $M L^{2\beta+o(1)}$ puntos de $\mathbb R^3$ contiene al menos una constante por $M L^{2\delta}$ rectas distintas con $\gg L$ puntos cada una. Aquí contener una recta rica significa contener los puntos indicados sobre ella.

En efecto, por el mismo recuento de divisores de diferencias de [energía](energia.md), la suma de los cuadrados de las ocupaciones de U módulo R tiene esperanza $\le M L^{\beta+o(1)}$. Por tanto para módulos típicos se pueden descartar clases de tamaño superior a $L^{\beta+o(1)}$ perdiendo $o(ML)$ incidencias. Para precisar los errores, primero usar Markov con factor $\log L$, después un umbral $L^{\beta+\eta}$ para $\eta>0$ fijo. Se pierden $O(M L^{-\eta+o(1)})$ puntos y por (3) de paseo y Cauchy sólo $o(ML)$ incidencias. Luego dejar $\eta$ bajar a cero por tramos suficientemente despacio. Llamar buenas a las posiciones conservadas. Se pueden descartar los pasos que contengan más de $L/100$ posiciones no buenas, perdiendo también $o(ML)$ incidencias.

De las clases de incidencias iniciales con al menos $L^\delta$ miembros se conserva todavía una masa de orden ML en aquellas que mantienen al menos la mitad de sus miembros. Separar los índices de cada clase por la mitad de la progresión en que se encuentran, usando la mitad más numerosa de cada clase. Se obtienen $\gg M L^{1+2\delta}$ ternas ordenadas de incidencias distintas en una misma clase y mitad. Sus pasos son distintos porque $R>L$ y las progresiones de cada paso p tienen residuos distintos al ser $p>R$ para n grande.

Una terna de posiciones y pasos $((x_i,p_i))_{i=1}^3$ da la recta
$$
                          (x_i+t p_i)_{i=1}^3 .
$$
Para al menos $\lfloor L/3\rfloor$ enteros consecutivos t en un sentido común, las posiciones siguen en sus progresiones, y siguen congruentes entre sí. Descartar hasta $3L/100$ valores de t deja $\gg L$ puntos con las tres posiciones buenas. El conjunto de todas las ternas buenas de posiciones congruentes tiene a lo sumo $M L^{2\beta+o(1)}$ elementos por el máximo de ocupación. Cada recta producida admite a lo sumo L ternas iniciales. Su dirección fija la terna de pasos por ser primos distintos, y la primera posición determina las otras. Esto prueba la reducción.

## Continuación

Buscar un límite para estas rectas ricas. Los planos con muchas direcciones de la forma $(p,p+Rh,p+Rk)$ son la dificultad inmediata. Con $M=n^{1+o(1)}$ se tiene $|h|,|k|\le L^{\beta+o(1)}$. Un plano que contenga la diagonal como dirección puede imponer
$$
                    k(x_2-x_1)-h(x_3-x_1)=R d .
$$
La [restricción de energía](energia.md) trata el caso $d=0$ al conservar sólo posiciones de grado al menos $L^{1-o(1)}$ y excluir sus clases malas, lo que cuesta $o(ML)$ incidencias. Los pasos distintos garantizan que las tres coordenadas sean distintas salvo a lo sumo tres valores de t. Se usa $\beta<\gamma<1/16-\beta$. En general el desplazamiento d se puede elegir mirando el módulo. El [límite de orden](orden.md) impide correspondencias monótonas casi completas de fibras ordenadas, pero aún no las parciales. Tampoco se ha probado el otro lado de la disyuntiva, donde la pareja de residuos identifica casi toda la incidencia.

**Actualización.** [Sincronía](sincronia.md) descarta la hipótesis de concentración cuando $M=n^{1+o(1)}$ en la escala crítica. Se usan dos coordenadas y proyecciones en secciones.
