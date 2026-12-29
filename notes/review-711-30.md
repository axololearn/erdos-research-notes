# Revisión independiente 30 de Erdős 711

29 de diciembre de 2026 UTC. Examiné [la transferencia de multiplicidad](711/multiplicidad.md) en su versión con (1) a (4). No encontré fallo invalidante. Revisión matemática de IA. La estimación para cada familia concreta de pendientes es condicional al supuesto uniforme (1). Las mejoras que siguen a la revisión son propuestas para contraste.

## Transferencia finita

La cuantificación necesaria en (1) es para todas las familias finitas de pares enteros, con constante C independiente de la familia y con las mismas s formas fijas. No basta conocer (1) para familias de pasos primos o para un único orden. Es equivalente exigirla sólo cuando la salida sea inyectiva, pues elegir un representante por salida no aumenta ninguna proyección de entrada. El caso de una sola pendiente realmente no satisfaría (1), ya que se pueden tomar $a=-j_1u$ para tantos u como se quiera. Esto no invalida el condicional.

La extensión de (1) a vectores usa una forma lineal entera común que distinga las salidas de la familia finita, posible porque sólo hay finitos polinomios no nulos por evitar. Ninguna entrada aumenta. Cada proyección es inyectiva sobre una fibra de u fijo, por tanto $D\le N$. El primo P se puede fijar antes de formar las potencias. La inyectividad modular que se exige es suficiente y no hace falta recuperar u entero desde su reducción. El tamaño $Q=P^{\lceil m\log_P D\rceil}$ incluye $D=1$, con cero filas y una sola imagen. Para dos elementos distintos de una misma fibra de salida entera, sus vectores de primera coordenada difieren módulo P. Para cada entrada distinta de una dada en la correspondiente proyección también se tiene una diferencia modular no nula. El coste esperado de coincidencia en las filas es $1/Q$ en ambos casos, incluso para cero filas.

El descarte falla con probabilidad a lo sumo $(s+1)2/B=1/2$ para cada elemento. Promediar garantiza una matriz cuya cantidad total superviviente es al menos la mitad, sin necesidad de independencia entre eventos de descarte. En cada clase de imágenes de ambas coordenadas, cualquier representante superviviente acota el número de entradas enteras de cada forma por $B(N/D)^m$. Para las salidas se usa la segunda cota de cualquier representante que tenga esa salida entera y la misma imagen de la primera coordenada. Se cuentan, pues, $Q^2$ clases, cada una con multiplicidad de salida a lo sumo B. El factor que sale de $Q^2(N/D)^{m\alpha}$ es como máximo $P^2(N^\alpha D^{2-\alpha})^m$. P, B y C quedan fijos y la raíz m-ésima elimina esas constantes. No se ha supuesto que una desigualdad sobre enteros se transfiera a un cuerpo finito.

## Entropía y transición

Para la extensión de (2) se elige la codificación inyectiva en ambas listas de coordenadas, no sólo en la segunda. Entonces se preservan $|G|$ y D y no aumentan las proyecciones. En el conjunto de tipo exacto racional, para un vector de u prescrito compatible, el número de vectores de a es
$$
        \prod_u \frac{(m p_u)!}{\prod_a(m p_{a,u})!}.
$$
Esto no depende del arreglo del vector de u ni de que las posiciones de cada valor sean contiguas. Los tipos proyectados están prescritos y sólo se requiere una cota superior sobre su cantidad. Stirling y el límite por múltiplos comunes justifican (3), pues $2-\alpha\ge0$ y
$$
 H(A,U)-(2-\alpha)H(A\mid U)=H(U)+(\alpha-1)H(A\mid U).
$$
La continuidad con soporte finito basta y no introduce hipótesis de independencia entre A y U. Los dos extremos $\alpha=1,2$ no requieren dividir por $\alpha-1$ ni por $2-\alpha$.

La aplicación usa la [reducción a índices enteros](711/listas.md#dos-resultados-previos) del teorema de [Katz y Tao](https://arxiv.org/pdf/math/0102135), en la formulación de [pendientes racionales de Tao](https://arxiv.org/pdf/2511.15135#page=3). Para pasar de los índices $0,\ldots,s_0$ a $1,\ldots,s_0+1$ se sustituye a por $a+u$. Para el conjunto de transiciones la salida es p, y su multiplicidad es el número de q para ese p, acotado uniformemente. Los valores frecuentes se cuentan con frecuencia en el E inicial. Sobre la restricción simultánea a los pares frecuentes su cardinal por forma es a lo sumo $L^{5-(3-1/\alpha+\epsilon)+o(1)}$. La suma de potencias en (2) da $2\alpha+1-\alpha\epsilon+4-2\alpha=5-\alpha\epsilon$. La restricción vacía no exige definir N y D. El índice garantizado puede depender de la pareja.

## Dos variantes

La desigualdad (3) da también una forma ponderada. Existen pesos fijos $\lambda_i\ge0$ de suma uno, dependientes sólo de las formas y de $\alpha$, tales que para toda familia finita, escribiendo $m_u=\#\{a:(a,u)\in G\}$,
$$
         \sum_{u:m_u>0}m_u^{\alpha-1}\le
                      \prod_i |A_i(G)|^{\alpha\lambda_i}.             \tag{5}
$$
En efecto, tomar para cada ley de soporte finito el vector de coordenadas
$$
 v_i=\alpha H(A+j_iU)-H(U)-(\alpha-1)H(A\mid U).
$$
La envolvente convexa de todos estos vectores no contiene un vector de coordenadas estrictamente negativas. En caso contrario bastaría una combinación racional por apertura. Multiplicando por un denominador común se obtiene una suma entera que se realiza exactamente con copias independientes de las leyes correspondientes y codificación lineal entera que distinga además todos los valores de las proyecciones. Las entropías se suman y se contradice (3). La separación del ortante estrictamente negativo y la envolvente convexa da un funcional no nulo con coeficientes no negativos y valor al menos cero en dicha envolvente. Normalizar da los pesos, que son independientes de la ley. Tomar U con probabilidades proporcionales a $m_u^{\alpha-1}$ y A uniforme condicional en cada fibra produce el logaritmo del lado izquierdo de (5) como $H(U)+(\alpha-1)H(A\mid U)$. Las entropías de entrada están acotadas por los logaritmos de sus cardinales.

Una segunda consecuencia, independiente de (5), se obtiene para cualquier entero $b=b(L)\to\infty$. Para casi toda pareja de E, **casi todos** los índices $1\le j\le b$ satisfacen la cota (4), en el sentido de que la proporción de pares e índices que fallan tiende a cero. Cada progresión de s índices positivos $k+d,\ldots,k+sd$ permite la misma estimación del excepcional simultáneo $L^{5-\alpha\epsilon+o(1)}$ mediante $a\mapsto a+ku$ y $u\mapsto du$ con $d>0$. La transformación preserva la multiplicidad por salida y el término de error es uniforme en k y d. Si una pareja tuviera al menos $\delta b$ índices malos, el [recuento de progresiones de índices](711/listas.md#dos-resultados-previos) da $\gg_{\delta,s} b^2$ progresiones completamente malas para esa pareja. Sumar sobre las $O(b^2)$ progresiones prueba que son $o(|E|)$ las parejas con esa proporción de fallos. Hacer tender $\delta$ a cero concluye. No se obtiene que un índice prefijado sirva para casi todas las parejas.
