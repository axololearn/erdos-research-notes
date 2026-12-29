# Desviación del grado máximo con ofertas de tamaño fijo

29 de diciembre de 2026 UTC. Candidata de IA sin formalización ni revisión humana. El juego auxiliar procede de una barrera para demostrar [Erdős 778(iii)](https://erdosproblemaday.com/problem/778) mediante potenciales de discrepancia. La regla de elección es distinta del juego de Erdős.

## 1. Enunciado y antecedente

Fijar un entero $q\ge1$. En cada turno de Waiter–Client el oferente (Waiter) presenta $q+1$ aristas libres de $K_n$. El elector (Client) elige una, que se vuelve roja. Las otras q se vuelven azules. Cuando quedan menos de $q+1$, todas se vuelven azules. Es la convención de [Krivelevich y Trumer](https://arxiv.org/pdf/1807.11109#page=2), incluidas las sobrantes. El oferente procura maximizar el grado rojo máximo, el elector minimizarlo. Denotar el valor de ese máximo con juego óptimo por $D_q(n)$. El mínimo umbral entero contra el cual el elector gana en la convención del artículo es $D_q(n)+1$.

**Teorema.** Para todo q fijo, cuando $n\to\infty$,
$$
 \frac{n-1+(1-o(1))\sqrt{q n\ln n}}{q+1}
 \ \le D_q(n)\le\
 \frac{n-1+(1+o(1))\sqrt{2q n\ln n}}{q+1}.               \tag{1}
$$
Además se puede imponer la cota inferior a la vez que **todos** los grados rojos son al menos $(n-1)/(q+1)-O_q(\sqrt n)$.

La cota inferior con esa segunda condición sigue valiendo para un tablero con una arista cualquiera ya roja, jugando las restantes bajo las reglas anteriores. En el caso $q=1$ el oferente fuerza entonces que el grado rojo máximo supere al azul en al menos $(1/2-o(1))\sqrt{n\ln n}$, sea cual sea la elección del rival en cada pareja.

En el [artículo citado, §3.2 y lema 3.8](https://arxiv.org/pdf/1807.11109), para $q=1$ los autores ya agrupan candidatos con la misma puntuación y ofrecen sus aristas hacia un centro común. Adaptamos esa idea con dos barreras de parada y una función de la probabilidad de éxito. La monotonía temporal permite descontar los restos de todas las divisiones enteras por telescopado. Esto da la cota inferior de orden $\sqrt{n\ln n}$ solicitada para cada $q\ge2$ fijo en la [pregunta 5.2 de la versión de arXiv](https://arxiv.org/pdf/1807.11109#page=23). Allí ya se indica la cota superior en orden de magnitud por el método del teorema 1.5. Damos por completitud una prueba directa. Para $q=1$ los teoremas 1.1 y 1.2 dan las constantes $1/\sqrt2$ y $1/500$ en el grado, respectivamente. Aquí la segunda pasa a $1/2-o(1)$ y este argumento deja indeterminada la constante exacta de la pregunta 5.1. La [nota posterior](constante.md) obtiene esa constante usando también el conjunto de los vértices que alguna vez tuvieron peso alto. No se afirma prioridad bibliográfica.

## 2. Candidatos y barreras

Puntuar cada arista roja con q y cada azul con $-1$ en sus dos extremos. El saldo final en i es $x_i=(q+1)d_R(i)-(n-1)$. En la fase siguiente ponemos las puntuaciones de fase inicialmente en cero, incluso si hay una arista roja inicial.

Sea $b=\lfloor n/\ln n\rfloor$. Elegir b vértices candidatos, evitando ambos extremos de la arista ya roja si existe. Los $T=n-b$ demás son los centros. Están libres todas las aristas entre ambos grupos. Tomar barreras enteras
$$
 H=\left\lceil (1-(\ln n)^{-1/4})\sqrt{q n\ln n}\right\rceil,
 \qquad L=\lceil 6\sqrt{q n}\rceil .
$$
Recorrer los T centros en cualquier orden fijo. Al llegar a un centro, agrupar por su saldo actual x los candidatos activos, que son los que aún no alcanzaron $x\ge H$ ni $x\le -L$. Dentro de cada grupo dividir en bloques de $q+1$ y un resto de a lo sumo q. Por cada bloque completo ofrecer sus $q+1$ aristas a ese centro. El centro recibe cero neto y el multiconjunto del bloque cambia de $q+1$ copias de x a una de $x+q$ y q de $x-1$. Los del resto no cambian por ahora. Un candidato se detiene al alcanzar cualquiera de las barreras y deja de participar en la fase. Todo ello es legal, pues cada candidato se usa a lo sumo una vez por centro.

Sea Y una variable con $\Pr(Y=q)=1/(q+1)$ y $\Pr(Y=-1)=q/(q+1)$. Para el paseo de incrementos independientes de esta ley, sea $p_t(x)$ la probabilidad de alcanzar la barrera de arriba en a lo sumo t pasos y antes de la de abajo al comenzar en x. Fijar $p_t=1$ por encima o en H y $p_t=0$ por debajo o en $-L$. Para el interior,
$$
 (q+1)p_t(x)=p_{t-1}(x+q)+q p_{t-1}(x-1),\qquad t\ge1.
$$
Con t centros pendientes, sumar $p_t$ sobre los b candidatos, incluidos los detenidos. Al pasar al siguiente valor $t-1$, los bloques completos y los ya detenidos conservan la contribución. El resto de nivel x pierde a lo sumo $q(p_t(x)-p_{t-1}(x))$ por monotonía en t. Al sumar en t **para cada x**, el coste es a lo sumo q. Por tanto la cantidad de candidatos que alcanzan arriba en la fase está acotada inferiormente por
$$
                   b p_T(0)-q(H+L-1).                         \tag{2}
$$
No se presupone que los saldos de vértices distintos sean independientes, ni siquiera aleatorios. El paseo sólo define la función de recuento.

## 3. Positividad de (2)

Escribir $S_j=Y_1+\dots+Y_j$ y $\psi(\lambda)=\ln\mathbb E e^{\lambda Y}$. Aquí $\mathbb E Y=0$, $\mathbb E Y^2=q$. Para n grande elegir $\lambda>0$ con
$$
        \psi'(\lambda)=\mu=\frac{H+10\sqrt{qn}}{T}.
$$
Existe por continuidad y $\psi''(0)=q>0$. Tenemos $\lambda=\mu/q+O_q(\mu^2)$. Cambiar la ley de cada incremento por el factor $e^{\lambda Y-\psi(\lambda)}$, manteniendo independencia. En la ley nueva la media es $\mu$ y la varianza $\psi''(\lambda)\le 2q$ para n grande. Con probabilidad al menos $1-2/25$ se cumple
$$
                 \max_{j\le T}|S_j-j\mu|<5\sqrt{qn}.
$$
Es la desigualdad maximal de Kolmogórov. Para verlo basta parar la suma centrada cuando su módulo alcanza ese umbral. Su segundo momento en el tiempo final, a lo sumo $2qT$, domina el del instante de parada truncado en T porque los incrementos posteriores tienen media cero.

En ese suceso no se alcanza la barrera inferior, $S_T>H$ y $S_T\le H+15\sqrt{qn}$. Volver a la ley original da
$$
 \begin{aligned}
 p_T(0)&\ge (1-2/25)\exp\{-\lambda(H+15\sqrt{qn})+T\psi(\lambda)\},\\
 \ln p_T(0)&\ge -\frac{H^2}{2qT}-O_q(\sqrt{\ln n})\\
            &\ge -\tfrac12\ln n+(\ln n)^{3/4}-O_q(\sqrt{\ln n}).
 \end{aligned}
$$
La segunda línea usa $\psi(\lambda)=q\lambda^2/2+O_q(\lambda^3)$, con $T\lambda^3=o(1)$, y la tercera $n/T=1+O(1/\ln n)$. De aquí $bp_T(0)/\sqrt{n\ln n}\to\infty$. La expresión (2) es positiva para n suficientemente grande.

Para el objetivo únicamente del máximo hay ya una terminación sencilla. Escoger un candidato que alcanzó H y ofrecer todas las aristas libres incidentes en él en bloques completos de $q+1$, dejando menos de $q+1$ para integrarlas en lo que reste de partida. Cada bloque aporta cero en él. Pierde a lo sumo q más al final. Esto prueba la cota inferior de (1) incluso sin el lema siguiente.

## 4. Finalización simultánea de todos los grados

**Lema.** En cualquier grafo simple libre sobre N vértices el oferente puede conseguir que todas las puntuaciones debidas a ese grafo tengan módulo $O_q(\sqrt N)$.

**Prueba.** Comenzar con puntuaciones locales cero, y poner $R=\lceil 2\sqrt{qN}\rceil$. Marcar permanentemente los vértices que llegan a módulo al menos R. Siempre que se pueda, elegir un centro cualquiera con $q+1$ vecinos distintos no marcados, del mismo saldo local y unidos al centro por aristas libres. Ofrecer esas aristas. El centro no cambia, y la suma de cuadrados de todos los saldos sube en $q(q+1)$, pues $q^2+q$ es el incremento sobre las hojas. Un marcado ya sólo puede participar como centro y conserva su saldo. Esta etapa usa a lo sumo $\binom N2/(q+1)$ turnos. Al terminar hay a lo sumo $q\binom N2/R^2\le N/8$ marcados, y todas las puntuaciones tienen módulo a lo sumo $R+q$.

Cada vértice tiene a lo sumo $U=q(2R-1)$ vecinos no marcados pendientes, pues para cada saldo entero entre $-R+1$ y $R-1$ quedan a lo sumo q. Para las aristas entre los dos grupos, ofrecer en cada centro no marcado cuantos bloques completos de $q+1$ pueda formar con sus vecinos marcados. Dejar los restos de hasta q aristas por centro para después. Así cada no marcado suma cero por los bloques completos y tendrá a lo sumo $U+q$ incidencias más, contando las aristas dentro de su grupo. Cada marcado tiene a lo sumo U incidencias al otro grupo, incluyendo lo que se acaba de ofrecer.

Aplicar el lema recursivamente dentro del grupo marcado sólo con las aristas aún pendientes y saldos reiniciados para esa llamada. Dejar sin ofrecer su residuo de a lo sumo q aristas, que se incorpora a las aristas todavía libres fuera de la llamada. Terminar con ofertas arbitrarias completas y reservar de nuevo el residuo de tamaño a lo sumo q, cuyo destino no necesitamos conocer. Formalmente la garantía inductiva incluye cualquier asignación posterior de colores a las aristas de ese residuo. Así se justifica la llamada interior aun cuando su número de aristas no sea múltiplo de $q+1$. El coste absoluto aportado en el nivel actual por vértice es a lo sumo $R+q+q(U+q)=O_q(\sqrt N)$ fuera de la llamada, ya que cada incidencia cuesta a lo sumo q. Al descender, N se reduce a lo sumo a N/8, con lo que la suma es $O_q(\sqrt N)$. El grafo vacío es inmediato. $\square$

Aplicar el lema a todas las aristas pendientes después de la sección 2. La fase previa dejó saldo cero en los centros, al menos $-L$ en todo candidato y al menos H en uno de ellos. Una posible arista inicial roja sólo aumenta saldos. Esto prueba la conclusión simultánea del teorema.

## 5. Cota superior

El elector puede mantener sin aumento la suma de
$$
                \exp(\lambda x_i-c_i\psi(\lambda)),
$$
donde $c_i$ es el número de aristas procesadas en i y se empieza desde el tablero vacío. En efecto, si d aristas de la oferta tocan i, al elegir una de la oferta uniformemente el factor medio de cambio en ese sumando es
$$
 e^{-d(\lambda+\psi(\lambda))}
 \left(1+\frac{d}{q+1}(e^{(q+1)\lambda}-1)\right)\le1 .
$$
La desigualdad sale de $1+du\le(1+u)^d$ para $u\ge0$ y de la fórmula de $\psi$. Basta elegir determinísticamente una opción con suma a lo sumo la media. Las aristas azules sobrantes tampoco aumentan la suma. La suma inicial era n. Con $\lambda=\sqrt{2\ln n/(qn)}$, al final
$$
 \max_i x_i\le\frac{\ln n+(n-1)\psi(\lambda)}{\lambda}
             \le(1+o(1))\sqrt{2qn\ln n}.
$$
Esto da la cota superior de (1). La prueba fijó q antes de pasar al límite y no reclama uniformidad para todo q creciente.
