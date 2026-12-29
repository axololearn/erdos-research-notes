# Dos cotas para cada clase de posiciones, incluso tras retirar incidencias

29 de diciembre de 2026 UTC. Balance del cuarto cambio para [711](fuentes.md). Deducción de [pesos](pesos.md) y [paseo](paseo.md), con [lectura independiente](../review-711-33.md).

Sean M progresiones de pasos primos distintos en $(n/2,n]$, longitud L con $L<n/4$, inicios arbitrarios y todas sus posiciones en una ventana de diámetro $\le nL$. Suponer que su unión U tiene tamaño a lo sumo M. Tomar cualquier entero $1\le d\le L$ y cualquier clase r módulo d. Poner $K=\lfloor L/d\rfloor$. Cada progresión aporta K o $K+1$ incidencias en esa clase. Para $\delta>0$ fijo y $\alpha_0<\alpha<2$ con $\alpha_0$ como en [listas](listas.md#dos-resultados-previos), si un conjunto W de V puntos de U de esa clase recibe al menos $\delta MK$ incidencias y K es suficientemente grande en función de $\delta,\alpha$, entonces
$$
                    V\gg_{\delta,\alpha}
                    \max\{K M^{1/\alpha},\ K^{3/2}M^{1/2}\}.
$$
Se permite elegir W después de observar todas las progresiones y usar sólo una fracción positiva de las incidencias de la clase. No se requiere que d sea primo ni que K crezca como potencia de n.

Restar el representante r y dividir todas las posiciones de la clase por d. Se obtienen progresiones de los mismos pasos, ya que cada p es coprimo con d y los índices elegidos son consecutivos de d en d. Denotar aún por W el conjunto convertido. Conservar sólo los puntos que pertenecen a por lo menos $D=\delta MK/(2V)$ de esas progresiones. Quedan al menos $\delta MK/2$ incidencias y por tanto $\gg_\delta M$ pasos con al menos $\delta K/4$ puntos conservados.

Para el primer límite fijar el entero s de la [proyección de Katz y Tao](listas.md#dos-resultados-previos). En cada uno de esos pasos p, el recuento de Szemerédi del mismo enlace da $\gg_{\delta,s} K^2$ patrones $a+jtp$, $0\le j\le s$, con $1\le t\le K$, de puntos conservados. En la gráfica de las parejas $(a,u)$ con $u=tp$, las salidas distinguen p y t porque $K<n/2$. Cada salida tiene multiplicidad $m_u\le K+1$ y las entradas están en W. Así por [la potencia fraccionaria](pesos.md#1-potencia-fraccionaria-con-pesos-fijos)
$$
 V^\alpha\ \ge\ \sum_u m_u^{\alpha-1}
       \ \ge\ (K+1)^{\alpha-2}\sum_u m_u
       \ \gg_{\delta,\alpha}\ MK^\alpha .
$$

Para el segundo límite usar sólo las ternas $x,z,w$ de índices en progresión estrictamente creciente entre los puntos conservados. Hay $\gg_\delta MK^2$ por el mismo recuento. Cada terna se cuenta una vez, ya que $z-x$ tiene un único divisor primo mayor que $n/2$ entre los pasos, por el diámetro. Asignarle de todas las maneras posibles un paso p por x, al menos D opciones. Dados $p,z,w$ se conoce $x=2z-w$. Además $w\equiv2z-a_p\bmod p$ para $a_p$ el inicio de la progresión convertida. Por Cauchy, como en [paseo](paseo.md#grados-y-extremos-separados-por-tres), hay a lo sumo $MV+V^2$ registros al sumar los cuadrados de ocupación de W módulo p. El diámetro convertido sigue siendo menor que $(n/2)^2$. Por tanto
$$
              M^2 K^3/V\ll_\delta MV+V^2\le 2MV ,
$$
que prueba la segunda parte.

## Barrera al sumar las clases

La primera cota domina para $K\le M^{2/\alpha-1}$ y la segunda a partir de ese valor. Tomar W igual a la clase entera en U permite sumar sobre todos los residuos. El primer método da $|U|\gg L M^{1/\alpha}$ en cualquier escala permitida. El segundo da $|U|\gg L^{3/2}M^{1/2}/\sqrt d$ y es más fuerte con $d=1$. Para mejorar el exponente de Chen y Korsky por la primera desigualdad sola haría falta $\alpha<3/2$. No se gana el factor necesario variando d en esta suma.

El avance de [dos saltos](brazos.md) y [pesos](pesos.md#2-un-índice-para-todas-las-transiciones) evita sumar clases de ese modo, pero la cota de cobertura de masa positiva todavía dista del exponente seis en $6-5.43453\ldots$. No establece una cota puntual de multiplicidad para cada pareja de extremos. Si se vuelve a la cuestión, una coincidencia de extremos para j y t fijos impone $q'-q=j(p-p')$. Los pasos $p,p'$ se cortan en y y $q,q'$ en z, además de los dos encuentros que originaron los saltos. La distribución simultánea de esas cuatro incidencias y la diferencia prescrita sigue sin control suficiente. No se ha descartado una obstrucción con L polinómica.
