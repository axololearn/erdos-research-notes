# Dictamen 36 sobre Erdős 778

29 de diciembre de 2026 UTC. Lectura adversarial de [ofertas](778/ofertas.md). No encuentro objeción invalidante a la prueba bajo las reglas escritas y con q fijo. El cotejo bibliográfico y del enunciado externo se lleva por separado. Aquí se evalúan la estrategia, las constantes, la uniformidad y la transferencia al tablero con arista roja inicial.

## 1. Fase de candidatos

El conjunto de candidatos puede evitar ambas puntas de la arista previamente roja para n suficientemente grande. Los centros son externos a los candidatos, se usan una vez cada uno y no hay aristas previamente ofrecidas entre un centro nuevo y sus candidatos. Cada bloque es legal y disjunto de los anteriores. Una oferta completa da una hoja con incremento q y q hojas con incremento menos uno, sin favorecer por hipótesis a ninguna en particular. El centro de la estrella recibe exactamente cero.

Al detenerse un candidato su función de éxito se hace constantemente cero o uno. Los candidatos que quedan sin ofrecer al visitar un centro tampoco cambian de saldo y la pérdida de peso procede sólo de reducir el horizonte. Para un nivel interior x, la pérdida en cada horizonte t vale $r_{x,t}(p_t(x)-p_{t-1}(x))$ con $0\le r_{x,t}\le q$. Aunque $r_{x,t}$ dependa del historial y varíe con t, la diferencia es no negativa. Se puede sumar en t con ese tope constante y queda a lo sumo q por telescopaje, ya que $p_0(x)=0$. El número de niveles interiores es $H+L-1$. Al final la suma es exactamente el número de éxitos porque los activos interiores tienen peso cero. No hay una aproximación multinomial que requiera independencia de las decisiones del elector.

## 2. Probabilidad auxiliar

La varianza del incremento es q y su función generadora tiene todas las derivadas acotadas en un entorno fijo del origen para q fijo. La inclinación elegida existe para n grande porque $\mu\to0$ y $\psi''(0)=q$. El segundo momento de la suma centrada al tiempo T es a lo sumo $2qT$, y detenerla al primer exceso de $5\sqrt{qn}$ da probabilidad de fallo a lo sumo $2T/(25n)\le2/25$. El suceso complementario evita la barrera inferior, incluso si se mantiene el paseo sin detenerlo después de la primera visita a la superior. Se cambia la medida de los T incrementos completos. El máximo de $S_T$ usado para el cambio de medida es el extremo correcto porque la inclinación es positiva.

Escribiendo $u=\sqrt{qn}$, el exponente de la cota inferior queda
$$
  -\frac{(H+10u)(H+15u)}{qT}+\frac{(H+10u)^2}{2qT}
                      +O_q(T\mu^3)
  =-\frac{H^2}{2qT}-O_q(\sqrt{\ln n}).
$$
Aquí $T\mu^3=o(1)$. El techo en H cuesta $o(1)$ en el exponente y $n/T=1+O(1/\ln n)$ añade un error acotado. Por ello el margen $(\ln n)^{3/4}$ absorbe la raíz del logaritmo y todos los factores de logaritmo de $b p_T(0)/\sqrt{n\ln n}$. La inferior resulta estrictamente positiva para n grande. Se exige q fijo tanto aquí como en la comparación con $q(H+L-1)$.

## 3. Finalización simultánea

Para la primera parte del lema de §4, $q+1$ vecinos distintos de igual saldo x tienen incremento total de cuadrados
$$
               (x+q)^2+q(x-1)^2-(q+1)x^2=q(q+1).
$$
El centro no cambia aun si ya estaba marcado. Todo marcado conserva su puntuación hasta el final de esta parte. Así su número es a lo sumo $qN(N-1)/(2R^2)\le N/8$, y cada puntuación individual en módulo es a lo sumo $R+q$ por sobrepaso en un solo turno.

Al agotarse las ofertas por saldos iguales, **cada** vértice, marcado o no, tiene a lo sumo $q(2R-1)$ vecinos libres no marcados. No se presupone lo mismo para los vecinos marcados de un no marcado. Precisamente por eso los siguientes bloques entre las dos clases se ofrecen con centro no marcado. Para esos centros sólo cuestan el residuo de a lo sumo q aristas y sus aristas internas restantes, a lo sumo U. Para los marcados cuestan en total a lo sumo U incidencias al otro grupo, incluidas las ya ofrecidas en esos bloques. La carga externa adicional se controla por $q(U+q)$ por vértice.

En la llamada recursiva, cada turno usa exclusivamente aristas internas al grupo marcado y recibe la respuesta usual del elector. Puede pararse antes de procesar las últimas q o menos. El argumento inductivo protege cualquier coloración posterior de esas aristas, de modo que es legal usarlas más tarde en ofertas completas con otras de fuera de la llamada. Su coste se paga en el nivel recursivo. Con tamaño decreciendo al menos por factor ocho la suma de las cotas locales es $O_q(\sqrt N)$. No se necesita que las puntuaciones locales reiniciadas coincidan con los saldos reales de las fases previas.

La parte inicial dejó puntuaciones no menores que $-L$ y una al menos H. Al aplicar el lema quedan un máximo al menos $H-O_q(\sqrt n)$ y un mínimo al menos $-O_q(\sqrt n)$. Una arista roja ya fijada sólo aporta dos incrementos favorables de q. Para q uno, la diferencia de máximos rojo y azul es la mitad de la suma del mayor y el menor saldo. Se conserva por tanto la constante un medio en la escala indicada.

## 4. Cota del elector

Para d aristas incidentes de la oferta se suma $-d$ con probabilidad $1-d/(q+1)$ y $q+1-d$ con la probabilidad complementaria. El factor medio en el potencial coincide con la expresión de §5. Como $e^{\lambda+\psi(\lambda)}=1+(e^{(q+1)\lambda}-1)/(q+1)$, el binomio de grado d da la cota uno, también para d cero. La elección no necesita ser aleatoria. Las sobrantes azules disminuyen o conservan cada sumando y todos los vértices terminan con $n-1$ aristas procesadas. Con la elección de $\lambda$ los dos términos principales del límite superior son iguales salvo un factor $1+o(1)$. El error $O_q(n\lambda^2)=O_q(\ln n)$ es despreciable. Finalmente $d_R(i)=(n-1+x_i)/(q+1)$ da los denominadores declarados.

El oferente decide los bloques en cada turno y puede elegir sus aristas arbitrariamente entre las libres. Esta libertad es esencial para el argumento. El resultado por sí solo no afirma la existencia de la misma estrategia en el juego alternativo original de Erdős.
