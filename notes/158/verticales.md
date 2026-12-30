# Cuatro parejas tras redondear, en cortes de coeficientes

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Aplicamos la [construcción de Pell](pell.md) a $P(n)=\alpha n^2+\beta n+\gamma$, $\alpha>0$. Se prueban estas dos afirmaciones.

* Fijar $\alpha>0$. Para casi todo $\beta$ sirven **todos** los $\gamma$.
* Fijar cualquier función $g:(0,\infty)\to\mathbb R$ dos veces continuamente diferenciable. Para casi todo $\alpha>0$ con $g(\alpha)/(2\alpha)$ irracional sirven $\beta=g(\alpha)$ y **todos** los $\gamma$. Esto incluye cada pendiente fija no nula y también cada centro irracional fijo $u$ con $g(\alpha)=2u\alpha$.

En ambos casos hay $\gg\log X$ sumas distintas con cuatro representaciones sin orden por $\lfloor P(n)\rfloor$ con índices hasta X. Las parejas que representan cada suma usan ocho índices distintos a distancia a lo sumo de orden la raíz del mayor. En cada caso la constante puede depender de los coeficientes. El resultado también vale para cualquier sucesión entera $a_n$ que coincida con $\lfloor P(n)\rfloor$ cuando la parte fraccionaria de P está entre $1/100$ y $99/100$ y n es suficientemente grande.

## 1. Un lema métrico para un catálogo numerable

Consideramos todos los datos enteros $Q,A$ y las progresiones de exponentes de [Pell §2](pell.md) que producen enteros
$$
              N=(156xy-A)/Q .
$$
Para cada sucesión así fijada escribimos $m_i=N+b_i+D_i$ y $n_i=N+b_i-D_i$ con las notaciones de aquella nota, $1\le i\le4$. Al avanzar en la progresión, N crece asintóticamente como una constante positiva por una potencia geométrica de razón mayor que uno. Las $D_i$ son asintóticas a constantes no nulas por $\sqrt N$.

Escribir $R_i=P(m_i)+P(n_i)$. Para cada sucesión del catálogo y cada i, se equidistribuye en el toro de dos dimensiones
$$
                              (R_1,P(m_i))                       \tag{1}
$$
para casi todo parámetro de cada una de las dos afirmaciones. Esta distribución vale simultáneamente en todo el catálogo por numerabilidad y uniformemente en el sentido de permitir cualquier constante $\gamma$, pues ésta sólo traslada el toro. Usamos el argumento métrico clásico de Weyl, cuyos detalles damos para admitir también los cortes curvos.

Fijados dos enteros $r,s$ no ambos cero, la fase del carácter correspondiente, salvo la constante, es
$$
        \alpha U+\beta V,\quad
 U=r(m_1^2+n_1^2)+s m_i^2,\qquad V=r(m_1+n_1)+s m_i .
$$
Si $2r+s\ne0$, entonces $U\sim (2r+s)N^2$ y $V\sim(2r+s)N$. En caso contrario $U\sim2sND_i$ y $V\sim sD_i$. En particular ambos tienen a partir de cierto punto módulo creciente con razón acotada por debajo por una constante mayor que uno, y $V=o(U)$.

Promediamos el exponencial del carácter en los primeros J pasos de la sucesión y calculamos el segundo momento sobre el parámetro en cualquier intervalo compacto de longitud positiva dentro de su dominio. En el primer caso, la integral cruzada de dos pasos $j>l$ suficientemente avanzados es $O(1/|V_j|)$ por integrar el exponencial de frecuencia $V_j-V_l$. En el segundo caso la diferencia de las fases tiene derivada de módulo $\gg |U_j|$ y derivada segunda $O(|V_j|)$ porque g tiene derivadas acotadas en el intervalo. Una integración por partes da $O(1/|U_j|)$.

Sumando y pagando diagonal y pasos iniciales de forma trivial, el segundo momento es $O(1/J)$. Se obtiene convergencia a cero casi segura a lo largo de los cuadrados por sumabilidad y se interpola entre cuadrados consecutivos por la cota uno. El criterio de Weyl y un recubrimiento numerable por intervalos dan (1).

## 2. Proporción común

Sea $u=\beta/(2\alpha)$ irracional. En el primer caso esta última condición sólo descarta un conjunto numerable de pendientes. Elegir después de fijar los coeficientes una sucesión del catálogo con
$$
                           |R_i-R_1|<1/100
$$
para todo i en todos sus pasos. Existe por [Pell §3](pell.md) pues $R_i-R_1$ es $\alpha$ veces la diferencia de los valores de $T_u$.

Pedir que $\{R_1\}\in(.94,.95)$ y todos los $\{P(m_i)\}$ en $(.02,.91)$. Esta condición conjunta se da con frecuencia inferior al menos
$$
                         .01(1-4\cdot.11)>0.
$$
Basta quitar de la primera franja los cuatro fallos uno por uno, usando (1) para cada uno. No se requiere independencia de las cuatro fases de los primeros sumandos.

Todos los $R_i$ tienen entonces la misma parte entera y sus partes fraccionarias quedan en $(.93,.96)$. Al restar $P(m_i)$ las partes fraccionarias de $P(n_i)$ quedan en $(.02,.94)$, sin préstamo. Se obtienen cuatro sumas iguales de partes enteras. Los ocho valores son distintos por crecimiento de P para índices grandes. Los objetivos tienden a infinito con razón asintótica mayor que uno, y hay del orden de $\log X$ pasos hasta el límite de índices X. Esto prueba ambas afirmaciones.

La excepción de medida cero puede depender de la recta o la función g fijada. En particular, intersectar el resultado para una familia no numerable de cortes no da una afirmación puntual para todos los coeficientes. Para un centro racional el problema de obtener muchos pares con corrección acotada en todos los índices ya se trata en [coronas §2](../749/coronas.md).
