# Coste de conocer el multiplicador y la etiqueta en una incidencia

29 de diciembre de 2026 UTC. [Revisión independiente de IA](../review-711-37.md) sin objeción invalidante. Consecuencia de [desfase](desfase.md) para [711](fuentes.md). Se elimina la restricción al número de multiplicadores de la [cota para listas](desfase.md#5-listas-de-índices) a cambio de cobrar individualmente su información. La lista puede depender del multiplicador exacto.

Sea $3\le m\le 33/10$, $M=L^{m+o(1)}$. Tomar M progresiones de inicios enteros, pendientes enteras p distintas y longitud L, todas en una ventana de diámetro $L^{O(1)}$, con unión U de tamaño a lo sumo M. Para cada p elegir un entero $s_p$ y un entero no nulo $h_p$, sin límites de tamaño. En una incidencia $(p,i)$ elegida uniformemente entre las ML, con $0\le i<L$, definir
$$
            X=a_p+ip,\qquad Q=h_p,\qquad B=s_p+i h_p
$$
para el inicio $a_p$ de la fila p. Escribir $I(Q)=-\log\Pr(Q=q)$ en el valor observado q, y análogamente $I(B\mid X,Q)$ para la probabilidad condicional del valor observado de B. Usar logaritmos naturales y $c=1-1/\alpha_0$ como en [desfase](desfase.md).

**Proposición.** Para todo $\epsilon>0$ fijo, con probabilidad $1-o(1)$ en la incidencia se tiene
$$
       (8+c) I(B\mid X,Q)+5 I(Q)
               \ge (12+c-(3+c)m-\epsilon)\log L .                     \tag{1}
$$
En particular, promediando y haciendo bajar $\epsilon$,
$$
       (8+c) H(B\mid X,Q)+5H(Q)
               \ge (12+c-(3+c)m-o(1))\log L .                          \tag{2}
$$
Para $m=3$ y a lo sumo $L^{\theta+o(1)}$ multiplicadores, incluso entregando a quien predice el valor de Q, las listas de $L^\lambda$ etiquetas por pareja $(x,q)$ sólo aciertan una fracción $o(1)$ si
$$
                   (8+c)\lambda+5\theta<3-2c.                          \tag{3}
$$
Así, para acertar una sola etiqueta con frecuencia acotada inferiormente por una constante positiva hay que permitir al menos $L^{0.43878731\ldots-o(1)}$ multiplicadores con la constante $(3-2c)/5$. No se afirma que ese número sea suficiente.

## Prueba

Poner $C_m=12+c-(3+c)m$. Si la probabilidad de fallo en (1) es positiva y acotada inferiormente sobre una subsucesión, en cada término se puede tomar un valor $Q=q$ con esa misma cota inferior condicional. Denotar por $M_q$ el número de filas con ese valor, y escribir $\theta_L=\log(M/M_q)/\log L$. Entonces $I(Q)=\theta_L\log L$ en esas filas y necesariamente $5\theta_L<C_m-\epsilon$, pues la otra información no es negativa. Pasar a una subsucesión con $\theta_L\to\theta$. Se cumple
$$
          M_q=L^{m-\theta+o(1)},\qquad
          0\le\theta\le(C_m-\epsilon)/5<0.44 .
$$
Para cada x, poner en la lista las etiquetas de probabilidad condicional dada esa x y q mayor que
$$
                    L^{-(C_m-\epsilon-5\theta_L)/(8+c)}.
$$
Para x de probabilidad condicional cero elegir la lista vacía. Las listas tienen a lo sumo $L^{\lambda+o(1)}$ elementos para $\lambda=(C_m-\epsilon-5\theta)/(8+c)$. Todos los fallos de (1) en la parte elegida son aciertos de las listas.

Una proporción fija de las $M_q$ filas tiene densidad de aciertos acotada inferiormente. Separarlas por $s_p$ módulo $|q|$ y por bloques del tiempo $(B-r)/q$ de longitud L, con r representante del residuo, como en [desfase, §5](desfase.md#5-listas-de-índices). Este tiempo avanza en uno aun con q negativo. Cada fila cabe en dos bloques consecutivos, y sólo se usa el de más aciertos. Los números V de casillas de todas las tablas suman a lo sumo $L^{m+\lambda+o(1)}$ porque cada pareja de posición y etiqueta se usa en un único residuo y bloque. Las J filas de esas tablas suman $L^{m-\theta+o(1)}$. En alguna tabla $V/(JL)\le L^{\theta+\lambda-1+o(1)}$. Extraer una subsucesión con $J=L^{a+o(1)}$ y $V=L^{1+a-d+o(1)}$. Entonces
$$
             a\le m-\theta,\qquad d\ge 1-\theta-\lambda>0 .
$$
La última positividad se deduce de $\theta<0.44$ y $\lambda\le C_3/(8+c)<0.27$.

Por [desfase, teorema (1)](desfase.md#1-tablas-de-pendientes-distintas), el exponente d es a lo sumo el máximo de dos funciones crecientes de a. Tomarlas en $m-\theta\in[2.56,3.3]$. En ese intervalo la segunda domina, pues $(1+2c)(m-\theta)>4-c$. Así
$$
          1-\theta-\lambda\le \frac{(3+c)(m-\theta)-4}{8+c}.
$$
Esto equivale a $(8+c)\lambda+5\theta\ge C_m$ y contradice la construcción de la lista. Se prueba (1).

La cota (2) se sigue porque las dos informaciones son no negativas, sin necesidad de acotarlas desde arriba al quitar las excepciones. En (3) elegir $\xi>0$ pequeño y excluir los q de probabilidad menor que $L^{-\theta-\xi}$, cuya masa es $o(1)$ por el número de multiplicadores. En el resto, (1) con $\epsilon$ pequeño y la desigualdad estricta implican salvo masa $o(1)$ que $I(B\mid X,Q)\ge(\lambda+\xi)\log L$, tomando $\xi$ suficientemente pequeño. En cada $(x,q)$ una lista de $L^\lambda$ valores con esa restricción captura masa condicional a lo sumo $L^{-\xi}$. Esto concluye (3).

El argumento sólo requiere una familia que viole la conclusión para seleccionar un q y una subsucesión, por lo que admite multiplicadores, orígenes y listas elegidos después de ver todas las filas. No excluye una obstrucción de Hall con elecciones más dispersas.

En la [revisión 37](../review-711-37.md) se explica el cambio que permite inicios reales con las mismas pendientes enteras y se propone una versión para la información conjunta del multiplicador y la etiqueta dada la posición.
