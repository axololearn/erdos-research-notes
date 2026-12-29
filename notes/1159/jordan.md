# Eliminar la restricción sobre los primos para las curvas de grado fijo

29 de diciembre de 2026 UTC. Extensión de [curvas](curvas.md) y [ramificación](ramificacion.md) en los mismos planos de André con torsiones biyectivas. La modificación es usar un exponente mayor de Frobenius en la pendiente, y demostrar directamente la transitividad de los grupos que quedan al fijar puntos. El argumento de uniones en §4 es el recurso clásico de los conjuntos de Jordan, véase [Kantor, introducción](https://pages.uoregon.edu/kantor/PAPERS/JordanGroups.pdf#page=1).

## Enunciado

Sea D fijo, $D\ge2$. En los planos de [curvas](curvas.md) de orden $q=p^{p-1}$, para **todo** primo p suficientemente grande según D y toda curva absolutamente irreducible de grado a lo sumo D en las coordenadas indicadas allí, se obtiene
$$
             |S\cap\mathcal C_{\mathrm{af}}|
                       \le (2(D-1)+o_D(1))\frac{Cq}{p}.                \tag{1}
$$
Aquí se cuentan todos los puntos afines racionales de la curva y C es el tope de S. En particular para toda sucesión de estos planos con $p\to\infty$, aun cambiando las dos potencias de Frobenius por separado para cada curva, con C fijo no basta la unión de $o(p)$ curvas de grado acotado y $o(q)$ puntos arbitrarios para contener un bloqueador.

Para las rectas y las hipérbolas trasladadas la prueba de [curvas](curvas.md) ya da el resultado sin condición de congruencia. En lo demás permutar las coordenadas si es preciso para tener $2\le m=\deg(x)\le D$ en el modelo liso X. Escribiremos x e y para esas coordenadas después de los cambios permitidos. Poner
$$
             s=\operatorname{ord}_{m}(p),\qquad R=p^s .
$$
Como $p>D$, se tiene $1\le s\le\varphi(m)\le D-1$. Probaremos (1) con $2s$ en vez de $2(D-1)$ para esa curva.

## 1. Pendientes y multiplicadores

En la clase cuya torsión es s las pendientes por P son los valores de
$$
          A=R_P=\frac{y-y(P)}{(x-x(P))^R}.
$$
No es preciso que s divida a $p-1$. Los argumentos locales se harán sobre $k=\overline{\mathbf F}_p$, que contiene $\mathbf F_R$ aunque $\mathbf F_q$ no lo contenga. Con las exclusiones iniciales de [ramificación, §1](ramificacion.md#1-los-polos-genéricos-y-la-condición-necesaria-sobre-los-primeros-coeficientes), la aplicación separable tiene grado
$$
                    N=mR-1+L,qquad 0\le L\le D,
$$
con P de orden de polo $R-1$, los otros $m-1$ puntos Q sobre su abscisa de orden R y los demás polos de órdenes que suman L.

Con las notaciones del [argumento de independencia](ramificacion.md#2-independencia-en-el-cuerpo-de-funciones), sustituir $\beta_j^{p-1}=y'_j$ por $\beta_j^{R-1}=y'_j$ y $c_j=(y_j-y_0)/\beta_j^R$. Se afirmará independencia sobre $\mathbf F_R$. Comprobamos los cambios.

* Los grados en el cuerpo de descomposición M siguen acotados según D. Una razón de derivadas no constante no es potencia de orden $R-1$. Una diferencia de derivada nula sigue siendo constante si su grado es menor que p, lo que se cumple finalmente. Estos dos argumentos usan respectivamente $R-1$ y p.
* El grupo de simetrías afines $Y\mapsto\nu Y+\gamma$ de las m raíces actúa libremente en ellas. Una transformación no identidad que fijara una raíz no constante tendría que tenerla por constante. Por tanto el orden del grupo divide m, y todos los multiplicadores están en $\mathbf F_R$ porque $m\mid R-1$. No hay dos transformaciones con el mismo multiplicador, por la exclusión de traslaciones de orden p.
* Los automorfismos sobre M del cuerpo obtenido adjuntando las raíces $\beta_j$ multiplican los $c_j$ por escalares de $\mathbf F_R$. Igual que allí, una relación de soporte mínimo sobre $\mathbf F_R$ sólo puede utilizar raíces relacionadas por simetrías afines. Dentro de ese soporte los escalares $w_j=\mu_j^{-R}$ con $\mu_j^{R-1}=\nu_j$ son independientes sobre $\mathbf F_R$, ahora por tener valores propios distintos $\nu_j^{-1}$ para $w\mapsto w^R$. La comparación con la raíz distinguida es la misma, pues todos los multiplicadores están en $\mathbf F_R$.
* Al especializar, la extensión por las raíces tiene grado a lo sumo $(R-1)^{m-1}$, y cada combinación no nula tiene grado a lo sumo una constante según D por ese número, usando $R/(R-1)\le2$. Por unión sobre menos de $R^{m-1}$ combinaciones se pierden a lo sumo $O_D(R^{2D})$ puntos P incluyendo las exclusiones iniciales.

Así para cada P restante, si $a_Q=y(Q)-y(P)$, $b_Q=(dy/dx)(Q)$ y $\beta_Q^{R-1}=b_Q$, los $c_Q=a_Q/\beta_Q^R$ son independientes sobre $\mathbf F_R$.

## 2. Un grupo de traslaciones con soporte de tamaño R

La conclusión local que usaremos consta de dos partes. En el grupo geométrico G de la aplicación $R_P$ sobre sus N ramas genéricas hay un subgrupo H que actúa por todas las traslaciones de $\mathbf F_R$ en un conjunto $\Delta$ de tamaño R y fija lo demás punto por punto. Hay además un elemento que preserva $\Delta$, normaliza H por multiplicación por un escalar que genera $\mathbf F_R$ como campo sobre $\mathbf F_p$, y fija los L puntos correspondientes a los polos de órdenes pequeños. Los elementos se describen usando la fibra geométrica local en el infinito.

En efecto, tras $t^{R-1}=1/A$, cada polo Q de orden R da una extensión de grado R sobre $k((t))$ por coprimalidad. Con $u=x-x(P)$ y $w=u/(\beta_Q t)$, se tiene
$$
                 w^R-w=c_Q/t+E,\qquad v(E)\ge1-2/R>0,
$$
por la misma sustitución de [ramificación, §4](ramificacion.md#4-separar-los-ciclos-de-orden-p), normalizando $v(t)=1$. Poner explícitamente $z_Q=w+\sum_{i\ge0}E^{R^i}$. La serie converge en la extensión y da $z_Q^R-z_Q=c_Q/t$.

El cuerpo conjunto de estos $z_Q$ sobre $k((t))$ es de Galois y su grupo se inyecta en las traslaciones por $\mathbf F_R^{m-1}$. Para ver que la imagen es todo el grupo aditivo, una imagen propia sería anulada por un funcional no nulo sobre $\mathbf F_p$ de la forma $\operatorname{Tr}_{R/p}(\sum_Q h_Q v_Q)$, por no degeneración de la traza. Aquí los $h_Q\in\mathbf F_R$ no son todos cero. Basta observar que la traza del uno es $s\ne0$ en $\mathbf F_p$ y que hay tantas formas como listas de coeficientes. En ese caso
$$
                     Z=\sum_{i=0}^{s-1}\left(\sum_Q h_Q z_Q\right)^{p^i}
$$
estaría en $k((t))$, pero $Z^p-Z=(\sum_Q h_Q c_Q)/t$ tiene un polo simple por independencia. Es imposible. Así cada extensión de una rama tiene ya grado R al adjuntar su $z_Q$, y la acción conjunta permite traslaciones independientes. Extraer las raíces moderadas para las demás ramas usa una extensión de grado primo con p, que conserva este grupo por coprimalidad. En particular se tiene H, con $\Delta$ las R ramas sobre un Q elegido.

Para el normalizador, tomar un automorfismo sobre $k((1/A))$ que prolongue $t\mapsto\zeta t$ con $\zeta$ generador de $\mathbf F_R^*$. Puede tomarse en una clausura separable y restringirse al cuerpo de descomposición local ampliado por t. Cada $z_Q$ pasa a $\zeta^{-1}z_Q$ más una constante en $\mathbf F_R$. En efecto es la ecuación transformada, y sus raíces difieren en esas constantes. Por ello se preserva cada órbita de traslaciones y por conjugación se actúa en ellas por el escalar $\zeta$ o su inverso, según la convención de acción. Los demás polos, de órdenes que suman L, dan órbitas moderadas de tamaños a lo sumo D. Elevando el automorfismo a $D!$ se fijan todos esos L puntos y el escalar conserva orden al menos $(R-1)/D!$. Para p grande según D ese orden supera $p^{s-1}-1$, de modo que el escalar no está en ningún subcampo propio. La restricción a las ramas proporciona los elementos afirmados en G. En particular, sobre $\Delta$ cualquier partición conservada por H y por ese normalizador es trivial. Las clases de una partición conservada por traslaciones son las clases laterales de un subgrupo aditivo, y la invariancia por el escalar lo hace un espacio sobre todo $\mathbf F_R$.

## 3. Primitividad inicial

G es transitivo porque X es irreducible. Si hubiese un sistema no trivial de bloques de tamaño b con $1<b<R$, un bloque que toque $\Delta$ y su exterior se conservaría por H al contener un punto fijo exterior. Por tanto contendría a toda $\Delta$, imposible. Así $\Delta$ se partiría en bloques de tamaño b, contradiciendo al normalizador de §2.

Si $b\ge R$, la factorización $R_P=\phi\circ\psi$ de [ramificación, §5](ramificacion.md#5-primitividad) tendría $\deg\psi=b$ y $1<\deg\phi=N/b\le m+D/R<p$. Un índice de $\phi$ mayor que uno no divide R, así que sobre el infinito la fibra superior de ese punto usaría al menos $2b$ unidades de grado con sólo $R-1+L<2R$ disponibles fuera de los polos de orden R. Sobre cualquier valor finito no nulo, la suma de índices en puntos ramificados de $R_P$ está acotada por la de los ramificados de y, $O_D(1)$, también menor que $2b$. Se usa nuevamente que el denominador es localmente constante hasta orden $R-1$ en esos puntos. Sólo queda posible ramificación moderada en cero, descartada por Riemann–Hurwitz para $\phi$. Esto prueba primitividad.

## 4. Transitividad al fijar puntos

Sea $G_*$ el subgrupo generado por todos los conjugados de H en G. Mostramos que es transitivo sobre las listas ordenadas de hasta $\lfloor p/2\rfloor$ puntos distintos. En particular esto seguirá siendo cierto al ampliar el cuerpo geométrico de base por una raíz de Kummer de grado $p-1$, pues el grupo después del cambio contiene al subgrupo generado por estos grupos de orden potencia de p. La intersección del cuerpo de descomposición con la extensión cíclica tiene grupo de orden primo con p.

Fijar una lista de j puntos distintos, $0\le j\le\lfloor p/2\rfloor$. En los $N-j$ puntos restantes considerar el estabilizador puntual $G_j$ en G y los soportes de los conjugados de H que evitan la lista. Sea $K_j$ el subgrupo que generan estos conjugados. Es normal en $G_j$ y está incluido en $G_*$. Por inducción probaremos que $K_j$ es transitivo y $G_j$ primitivo. Para j cero la primitividad se vio en §3 y las órbitas de $K_0$ dan una partición invariante que no es en puntos sueltos, luego $K_0$ es transitivo.

Dadas esas dos propiedades en j, se obtiene la transitividad de $K_{j+1}$ de la siguiente forma. Entre las uniones propias no vacías de los soportes que evitan la lista, formadas agregando en cada paso un soporte que corte a lo anterior, elegir una B de tamaño máximo. Existe, pues $R<N-j$. Una unión así tiene acción transitiva del grupo generado por sus correspondientes conjugados, que son transitivos en sus soportes. Los trasladados de B por $G_j$ son del mismo tipo. Si dos distintos se cortan, su unión debe ser todo el conjunto de $N-j$ puntos por maximalidad. En efecto las familias de soportes tienen grafo de intersección conexo, así que al juntarlas se pueden ordenar como pide la definición. Si B ocupa a lo sumo la mitad del conjunto, sus trasladados serían disjuntos o iguales, contradiciendo la primitividad porque $|B|\ge R>1$. Por tanto B ocupa más de la mitad. Sus complementos trasladados son disjuntos o iguales y por primitividad deben ser puntos sueltos. Trasladando B se deja fuera precisamente el nuevo punto fijado y la transitividad sobre B queda en $K_{j+1}$.

Ahora para $1\le j\le\lfloor p/2\rfloor$ se tiene la transitividad de $K_j$ y, por los pasos anteriores, G es transitivo sobre listas de j puntos distintos. Si el transitivo $G_j$ conservara bloques de tamaño b con $1<b<N-j$, se tendría $b<R$. De otro modo, para cada uno de los conjugados que generan $K_j$, todo bloque que corte su soporte y el exterior contendría el soporte entero por el argumento de §3. Si el bloque está dentro del soporte debe ser el soporte entero. En ambos casos el conjugado fija todos los bloques como conjuntos, contradiciendo la transitividad de $K_j$.

Como $b<R$, cada soporte es unión de bloques y $b\mid R$. En consecuencia $p\mid N-j$ y $j\equiv L-1\pmod p$. En este rango y con $0\le L\le D$ sólo es posible $j=L-1$. Podemos entonces reemplazar la lista por j de los L puntos de §2, usando transitividad sobre listas de j puntos. En ese estabilizador están H y su normalizador descrito allí. No admiten la partición de su soporte en bloques de tamaño b, contradicción. Esto completa la inducción. La transitividad de $G_*$ en listas se deduce moviendo una entrada cada vez y usando $K_j$ para conservar las anteriores.

## 5. Aplicación al conteo de secantes

En [curvas, §§2 y 3](curvas.md#2-pesar-los-puntos-por-sus-secantes) usar ahora
$$
               k=\left\lfloor\frac{p-1}{2s}-
                                  \frac p{\sqrt{\log p}}\right\rfloor,
               \qquad j=k-1.
$$
Para D fijo y p suficientemente grande $k\sim p/(2s)$ uniformemente en los valores posibles de s. La transitividad de §4 da exactamente la conexidad geométrica tras imponer $v^{p-1}=A/\alpha$ para la clase de norma prescrita. La estimación de género por Riemann–Roch queda igual, pues la abscisa de cada punto adjuntado determina la ordenada a partir de la pendiente y de P.

Ahora el número de valores retirados se acota por $O_D(R)$ usando Riemann–Hurwitz. El grado de la cubierta final cumple $M=(N)_j(p-1)\le p(DR+D)^j$, con
$$
           \log(M/\sqrt q)\le -s p\sqrt{\log p}+O_D(p).
$$
El coste relativo $O_D((R+j)M/\sqrt q)$ al usar Hasse–Weil y reponer fibras sigue tendiendo a cero. En las $O_D(R^{2D})$ excepciones de P, Bézout con una recta torcida da a lo sumo DR puntos, y $O_D(R^{2D})(DR)^j=o_D(q)$. Por tanto se mantiene el recuento de pesos de esa prueba y al sumar por rectas se obtiene $(1+o_D(1))Cq/k$, como se pedía. $\square$
