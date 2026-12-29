# Dictamen 37 sobre Erdős 778

29 de diciembre de 2026 UTC. Revisión de [constante](778/constante.md) y del uso de [ofertas](778/ofertas.md). No detecto un fallo matemático bajo las reglas indicadas. El último apartado contiene una extensión propia que conviene revisar por separado.

## Enunciado y antecedente

Cotejé los pasajes del [texto de Krivelevich y Trumer](https://arxiv.org/pdf/1807.11109). La [definición del juego](https://arxiv.org/pdf/1807.11109#page=2) asigna las sobrantes al oferente. La [introducción, pp. 3 y 4](https://arxiv.org/pdf/1807.11109#page=3) plantea expresamente la posibilidad del término de la coloración aleatoria, con constante $1/\sqrt2$ ante $\sqrt{n\ln n}$ cuando $q=1$. Las [preguntas 5.1 y 5.2](https://arxiv.org/pdf/1807.11109#page=23) tratan de la constante para $q=1$ y del orden para sesgos fijos mayores que uno, respectivamente. El grado umbral entero al que el elector gana es $D_q+1$ y el cambio de $n-1$ a n cuesta una unidad en el numerador. Ambos errores son inferiores a los admitidos. La prueba responde a ambas preguntas de esa versión. No he establecido prioridad bibliográfica. La estrategia depende de la selección simultánea de aristas libres por el oferente y de la elección posterior del elector. No da automáticamente el resultado en el juego alternativo de Erdős.

## Copias, congelación y turnos

El cálculo del coste en la primera visita a un nivel sí incluye el salto de todas las copias que se detienen en él, incluso cuando una sola incidencia alcanza varios niveles. La copia de T basta para la primera desigualdad de (2) y la copia detenida en el nivel anterior a cada máximo truncado basta para la segunda. Esto también cubre un retorno por debajo del umbral y sucesivas reactivaciones.

En una oferta no cubierta, un precio de extremo en la arista elegida es a lo sumo $2MT$. Al recalcular el saldo final se suma exactamente $-(1+\beta)r_i+(q+1)$ en ese extremo. Por tanto $z_i$ termina a lo sumo en $\lambda^{-1}\ln(2MT)+q+1$, más fuerte que (5). La media del potencial se calcula sobre las copias vivas antes del turno y (4) usa únicamente $r_i$ entero no negativo. Se conserva al minimizar el precio.

En una oferta cubierta, un representante puede recibir la roja en calidad de secundario. Su contribución como secundario activo es a lo sumo $q-\beta-q\le0$ en esa arista y negativa en todas sus demás apariciones secundarias. La selección por (6) minimiza la cota que las omite, lo cual basta. Todos los representantes sólo tienen viva la copia permanente. Un inactivo puede recibir varias incidencias pero como máximo una roja, luego su aumento está acotado por (7) sumando incluso sobre las copias que se congelan en el paso.

En el argumento de primer exceso, todos los precios de secundarios inactivos están evaluados hasta $t-1$. Por cada representante activo i, los j cobrados son distintos por simplicidad del tablero. Que dos i distintos usen el mismo j sólo multiplica la cota por $K(t-1)$. El cociente frente al presupuesto $nM$ es de orden a lo sumo $\lambda n M^2/T=O_q((\ln n)^{-3/2})$. Tampoco el contador $d_i$ supera k aunque un vértice sea secundario varias veces en una oferta, pues cobra por parejas de A y no por turno.

## Inducción por subconjuntos

A queda fijo para el análisis de todo el historial. Basta verificar los conjuntos de saldos finales mayores que B y después añadir los restantes porque $f(j)-f(j-1)=B+C(2k-2j+1)\ge B$. Si todos en S terminan por encima de B, todos empezaron activos en la oferta cubierta pues el incremento individual no supera q. Si S aumenta, debe contener al representante de la roja y excluir algún otro representante. Si sólo hay un representante la suma no puede aumentar en ese caso. Para dos representantes pertinentes la comparación de precios da $z_i-z_h\le 2q$ antes del turno. Las cotas para los conjuntos de tamaños $j-1,j+1$ incluyen el vacío y sólo requieren $j<k$, garantizado por la exclusión de h. Al tomar su media se gana C, se pierde a lo sumo q por la diferencia de saldos y q por el incremento. Los restos sólo bajan saldos. La recuperación de x paga $\beta(n-1)+qk$ y el término singular restante es $\ln(2MT)/\lambda=(\ln n)/(2\lambda)+O_q(\lambda^{-1}\ln\ln n)$. El término $n\lambda^2$ y todos los de orden k quedan absorbidos en el error de (1).

## Barreras y extremo inferior

He verificado en el [dictamen 36](review-778-36.md) el coste telescópico por cada saldo interior, independiente de la elección de barreras enteras positivas. El intervalo de Stirling de §6 contiene $\gg_q\sqrt{n/\ln n}$ átomos de la retícula con paso $q+1$. La parte cúbica es $O_q((\ln n)^{3/2}/\sqrt n)$ y tanto el extremo superior de esa ventana como el cociente $n/r$ cambian el exponente principal en $O_q(1)$. El exponente logarítmico en (10) es $4-1/2=7/2$. La parada inferior cuesta a lo sumo $\exp(-L^2/(2qr)+O_q(r\theta^3))\le n^{-2+o(1)}$. Restarla sigue siendo válido aunque el paseo hubiera tocado antes la barrera superior. Multiplicar por b deja margen de orden $(\ln n)^2$ frente a $q(H+L-1)$. Una vez escogido un éxito, agrupar todas las aristas libres incidentes en bloques completos de $q+1$ da saldo cero adicional salvo las últimas a lo sumo q. No hace falta invocar la finalización simultánea, cuyo error es mayor. Al desarrollar H se pierde $O_q(\sqrt{n/\ln n}\ln\ln n)$ y queda (1).

## Extensión propuesta a sesgo subpolinómico

Sea ahora $1\le q=n^{o(1)}$ entero. La misma prueba da
$$
 (q+1)D_q(n)=n-1+\sqrt{qn\ln n}
        +O\left(\sqrt{\frac{qn}{\ln n}}(\ln q+\ln\ln n)\right).
$$
Los cambios siguientes hacen explícita la uniformidad. Usar $T=\sqrt{qn}(\ln n)^4$, con la misma $\lambda$. Para $|qu|\le1/2$, Taylor y $\mathbb E |Y|^3\le q^2$ dan $\psi(u)=qu^2/2+O(q^2|u|^3)$ con constante absoluta. En particular $0<\beta<1$ eventualmente. El coste (7) se acota por $O(M q\lambda W_j)$. El cociente del primer exceso es ahora $O(q\lambda n M^2/T)=O((\ln n)^{-3/2})$, con $M=O(\ln n)$. Resulta $k=O(\sqrt{n/q}/(\ln n)^3)$ y los términos de $O(qk)$ son menores que el error. La expansión de $\beta n$ cuesta $O(nq^2\lambda^2)=O(q\ln n)$, también admisible. La aparición de $\tfrac12\ln q$ en $\ln T$ explica el error superior adicional.

Por abajo usar
$$
 H=\left\lceil\sqrt{qn(\ln n-3\ln q-8\ln\ln n)}\right\rceil,
 \qquad L=\left\lceil2\sqrt{qn\ln n}\right\rceil
$$
sin cambiar b ni r. En la ventana $H\le s\le H+\sqrt{qn/\ln n}$ se tienen $\gg\sqrt{n/(q\ln n)}$ átomos. Con las notaciones de §6, $|u-p|/p=s/r=o(1)$ y el prefactor de Stirling es $\asymp\sqrt{q/n}$. El resto del exponente es $O(r|u-p|^3/p^2)=O(s^3/(qr^2))=o(1)$, ya que la tercera derivada de la divergencia binaria está acotada por $O(p^{-2})$ en ese segmento. La suma es al menos de orden
$$
 n^{-1/2}q^{3/2}(\ln n)^{7/2}.
$$
La parada inferior aún cuesta $n^{-2+o(1)}$ pues $rq^2\theta^3=o(1)$. Tras multiplicar por b se supera $q(H+L-1)=O(q^{3/2}\sqrt{n\ln n})$ por el mismo margen logarítmico. La unidad de error al redondear H y la pérdida final de a lo sumo q quedan absorbidos en el error indicado.
