# Dictamen 40 del 778 sobre el sesgo variable bajo la transición

29 de diciembre de 2026 UTC. Contraste adversarial de [variable](778/variable.md) y los pasos importados de [constante](778/constante.md), [ofertas](778/ofertas.md) y [regulares](778/regulares.md). No encuentro objeción invalidante. Entiendo uniformidad en el sentido de constantes absolutas y cualquier sucesión con $qh/d\to0$, para h logaritmo natural de n. Las estrategias actúan sobre grafos simples y con ofertas completas de Q, a excepción del resto final que se entrega al oferente.

## 1. Elector

Se tiene $h/2\le R\le h$ eventualmente y $q\lambda=\sqrt{2qR/d}=o(1)$. La tercera potencia absoluta tiene media $(q^3+q)/(q+1)\le q^2$. La expansión logarítmica usa además que $(q u^2)^2=O(q^2|u|^3)$ bajo la hipótesis. En los cambios de precios todos los términos antes acotados exponencialmente en q están ahora controlados por la exactitud de (4) de constante y $q\lambda=o(1)$. El aumento de un secundario inactivo, aun en una oferta en que se repite muchas veces, es a lo sumo $M(e^{q\lambda}-1)W_j=O(Mq\lambda W_j)$. La razón planteada sobre nM es $O(h^{-3/2})$ al sustituir los parámetros. Si T supera n sigue habiendo $O(h)$ copias porque $T\le n h^4$. La posible cota $2nM/T<1$ implica simplemente que no hay activos.

Para la recuperación, $qk=O(\sqrt{qd}/h^3)$ y $\ln(2MT)=R+O(\ln h)$. El error cúbico en $\psi$ implica $O(dq^2\lambda^2)=O(qh)$ en el saldo. Los términos principales $R/\lambda+qd\lambda/2$ dan $\sqrt{2qdR}$. En el caso no regular la identidad final usa $d_G(v)$ en cada vértice, y la cota superior sólo necesita $d_G(v)\le d$.

## 2. Candidatos y cargas

En la muestra auxiliar de tamaño l, la esperanza condicional de grado interno es exactamente $d(l-1)/(n-1)\le d/(2h)$. Por Markov queda en promedio al menos la mitad de la muestra con grado interno a lo sumo $d/h$. Hay suficientes candidatos y el recorte no aumenta ese grado. Las listas de aristas son disjuntas aunque los extremos exteriores puedan coincidir.

Para quien participa a veces, su cambio de carga al recibir una oferta es la indicadora de recibir arista adicional menos $(Q\bmod g)/g$. Es centrado bajo el sorteo del subconjunto y acotado por uno en módulo. El factor de cambio del sumando esperado es a lo sumo uno cuando $\theta$ es pequeño. El reparto optimizado se hace tras conocer el bloque y antes de la jugada, sin circularidad. El control $\theta E\le\ln b+\theta^2a\le 2h$ es válido después de cada oferta, sin necesidad de una unión de sucesos. Si $Q>g$, $g h^3/(Qd)\le h^3/d=o(1)$ porque $q\ge g\asymp h^2$ y $d/(qh)\to\infty$. Además $g h^2/(qQ)=O(1)$, necesario en la restitución final. Si $g=Q$ la carga es idénticamente cero.

## 3. Paseo y extremos de los parámetros

Los cambios virtuales son p y menos uno en cada bloque de g, independientemente del tamaño de las sublistas. El coste telescópico por saldo no exige que todos hayan participado el mismo número de veces. Para el final se cuenta exactamente el número de candidatos que llegaron a la barrera superior, incluidos los que saltaron sobre ella. Al pasar a la cola binomial se admite cualquier entero congruente con $-r$ módulo g, sin exigir que se acierte H exactamente.

Se tiene $r/(ph)\to\infty$ incluso cuando $d/(qh)$ diverge muy lentamente. El intervalo de la cola contiene $\gg\sqrt{r/(ph)}$ átomos y, para cada uno, $s/r=O(\sqrt{ph/r})=o(1)$. Se conserva la validez de Stirling para $g=2$ y para $g=\lceil h^2\rceil$. La cúbica es $O(|s|^3/(pr^2))=O(\sqrt{p/r}\,h^{3/2})$. Al restar $Aph$ el término lineal del exponente cuadrático es de orden $A\sqrt{p/r}\,h^{3/2}$ y el término cuadrático de la corrección es menor en razón $O(A\sqrt{ph/r})$. Basta un A absoluto fijo. El número de átomos multiplicado por el prefactor da $h^{-1/2}$, lo que convierte $10$ en $19/2$. La probabilidad de la excursión negativa se descuenta con $rp^2u^3=O(\sqrt{p/r}\,h^{3/2})=o(h)$, despreciable frente al límite positivo porque $R\le h$. El precio de los restos es a lo sumo $O(g^2\sqrt{d h/Q})$, coherente con la potencia $9/2$. El margen sobre ese coste es al menos de orden $h^4$.

## 4. Paso al tablero

En el instante de un éxito, el grado real puede recuperarse porque sólo se han ofrecido aristas de las listas y ninguna arista de otro candidato incide en el ganador. Su saldo parcial es exactamente $(Q/g)(gj-a)-E$. Tras agrupar de Q en Q todos sus restos, la pérdida máxima adicional es q, sin importar cómo se completan las últimas ofertas. La raíz principal se recupera con error relativo $O(\ln h/h)$, el esperado en (1). La suposición $qh=o(d)$ hace ambos errores pequeños frente al término de desviación. En el grafo completo sustituir d por $n-1$ da $2R=\ln(nq)+O(1/n)$.

Estos argumentos no transportan una estrategia de ofertas al juego alterno. El cálculo mantiene separados el grado real, la puntuación virtual y la carga de redondeo.
