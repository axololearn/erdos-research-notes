# Progresiones sincronizadas y recuperación simultánea de una incidencia

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 711](fuentes.md). [Revisión adversarial de IA](../review-711-26.md) sin objeción invalidante. La hipótesis de concentración del [arranque en dimensión tres](tres-dimensiones.md) queda descartada en la escala $n=L^{3+o(1)}$. Basta usar parejas y un segundo módulo aplicado a una sección de los puntos.

## Un lema de dos coordenadas

Sea $L\to\infty$. Sea $W\subseteq\mathbb Z^2$ un conjunto finito de V puntos $(x,b)$ con diámetro en la primera coordenada a lo sumo $L^C$ para C fijo. Sea h un entero no nulo y $L^\epsilon\le K\le L$ para $\epsilon>0$ fijo. Tomar una familia de J progresiones de K términos contenidas en W, con vectores $(p,h)$ para enteros p **distintos**. Los inicios y la segunda coordenada no están restringidos. Entonces
$$
               JK\le V(1+V/K^2)^{3/4}L^{o(1)}.                       \tag{1}
$$

Usaremos el [teorema 1.1, ecuación (6), de Katz y Tao](https://arxiv.org/pdf/math/9906097#page=1). En una familia de parejas de enteros $(a,c)$ tal que cada una de las cuatro proyecciones $a,c,a+c,a+2c$ tiene a lo sumo N valores, la cantidad de diferencias $a-c$ es a lo sumo $N^{7/4}$.

**Prueba.** Suprimir de W cada sección de segunda coordenada b que contenga más de $100V/K$ puntos. Hay a lo sumo $K/100$ secciones suprimidas, y como $h\ne0$ cada progresión pierde a lo sumo esa cantidad de puntos. Denotar por $W_b$ los x que quedan en la sección b.

Para un entero d entre $K/30$ y $K/20$, cada progresión permite $\gg K$ elecciones del primer índice i de una cuádrupla de índices $i,i+3d,i+4d,i+6d$ sin puntos suprimidos. Antes de las supresiones había al menos $K-6d$ elecciones y se pierden a lo sumo $4K/100$. Clasificar las cuádruplas por la segunda coordenada inicial b y el residuo r de la primera coordenada inicial módulo d.

Escribir $m_d(b,r)=|\{x\in W_b:x\equiv r\bmod d\}|$ y $N_d(b,r)=\sum_{j\in\{0,3,4,6\}}m_d(b+jdh,r)$. Para los extremos de primeras coordenadas $a,c$ en una clase $(b,r)$, las otras dos son $(a+c)/2$ y $(a+2c)/3$, y las cuatro son congruentes módulo d. Las cuatro proyecciones de Katz y Tao tienen por tanto a lo sumo $N_d(b,r)$ valores cada una. La diferencia $c-a=6dp$ determina la progresión y b determina i dentro de ella. Así
$$
           JK\ll \sum_{b,r} N_d(b,r)^{7/4}
                 \ll \sum_{b,r} m_d(b,r)^{7/4}.                        \tag{2}
$$
La segunda desigualdad usa que cada sumando de $N_d$ es una traslación de la misma tabla.

Elegir d uniforme en el intervalo indicado. Para dos x distintos en una sección, su diferencia no nula tiene $L^{o(1)}$ divisores por la cota clásica para la función divisor. De ahí
$$
 \mathbb E_d\sum_{b,r}m_d(b,r)^2
 \le V+\frac{L^{o(1)}}K\sum_b |W_b|^2
 \le V+L^{o(1)}V^2/K^2.
$$
Usar un d con suma de cuadrados a lo sumo su media. En (2), Hölder con $\sum m_d\le V$ da la potencia $1/4$ del primer momento por la potencia $3/4$ del segundo, demostrando (1). Los errores son uniformes en h y en las secciones. ∎

## Aplicación a un único módulo para el paso y la posición

Sean $n=L^{3+\eta+o(1)}$ con $0\le\eta<1/3$ fijo y M pasos primos distintos $p\in(n/2,n]$. Para cada p tomar una progresión de longitud entera L e inicio entero arbitrario $a_p$, todas en una ventana de diámetro a lo sumo $nL$. Supongamos que su unión U tiene tamaño a lo sumo M. Elegir $0<\beta<(1-3\eta)/11$ fijo y un primo R uniforme entre $n/L^\beta$ y $2n/L^\beta$.

**Teorema.** Con probabilidad $1-o(1)$ en R, entre las ML incidencias $(p,x)$ hay a lo sumo
$$
            ML^{1-\rho+o(1)},\qquad \rho=\frac{1-3\eta-11\beta}{10},   \tag{3}
$$
que comparten el par $(p\bmod R,x\bmod R)$ con otra incidencia distinta. Se permite que la otra incidencia sea cualquiera, incluso de índice extremo.

**Prueba.** Usar
$$
              W=\{(x,(y-x)/R):x,y\in U,\ y\equiv x\bmod R\}.
$$
Con probabilidad $1-o(1)$ se tiene $V=|W|\le M L^{\beta+o(1)}$. En efecto, cada diferencia no nula tiene un número acotado de divisores primos en la banda de R. Por el teorema de los números primos su probabilidad de divisibilidad es a lo sumo $L^{\beta+o(1)}/n$. Sumar sobre las parejas, incluir la diagonal y aplicar Markov con un factor $\log L$, usando $M\le n$. Trabajar en ese evento.

Se tiene $2L<R<n/2$ para L grande. Las posiciones de una misma progresión son distintas módulo R. Por tanto dos incidencias distintas con el mismo par de residuos tienen pasos $p,q=p+Rh$ con $h\ne0$ y $|h|\le n/R$. Para p,h fijos, si $x=a_p+ip,\ y=a_q+jq$ son congruentes se cumple
$$
                   (i-j)p\equiv a_q-a_p\pmod R.
$$
Queda fijada la diferencia entera $i-j$ porque p es invertible y $|i-j|\le L-1$. Todas las parejas de índices compatibles forman un tramo consecutivo de longitud $m=L-|i-j|$, avanzando simultáneamente en ambos índices. En W forman una progresión con vector $(p,h)$.

Para $m<K_0=\lceil L^{1-\rho}\rceil$, la primera incidencia debe tener índice entre los $K_0$ iniciales o finales de su progresión. Contarlas una sola vez, sin multiplicar por h, cuesta a lo sumo $2M K_0$. Para el resto agrupar por h y por tramos $K\le m<2K$ con $K=2^jK_0$, $j\ge0$. Cada grupo da una progresión por cada p que intervenga, y al acortarlas a K se aplica (1). Luego el número total de parejas ordenadas de incidencias en estos grupos es a lo sumo
$$
 \frac nR\,V(1+V/K_0^2)^{3/4}L^{o(1)}
 \le M L^{\,2\beta+3(1+\eta+\beta+2\rho)/4+o(1)}
 = M L^{1-\rho+o(1)}.
$$
Se absorbieron los factores constantes y el número logarítmico de tramos. Al agregar los extremos resulta (3). ∎

## Qué se excluye

Si $n=L^{3+o(1)}$ y $M=n^{1+o(1)}$, se puede tomar también R uniforme en la banda de $M/L^\beta$ a $2M/L^\beta$ para cualquier $0<\beta<1/11$, ya que $n/R=L^{\beta+o(1)}$. El mismo cálculo descarta la condición de [tres dimensiones](tres-dimensiones.md), incluso si se pide sólo un compañero. La conclusión fija la incertidumbre de la pareja paso y posición al reducir ambas por el mismo módulo. Las proyecciones por separado sí pueden tener fibras grandes. Falta probar que una obstrucción a Hall deba causar alguna pérdida al proyectar a la vez. En este rango hay más pares de residuos disponibles que incidencias, por lo que contar el espacio de llegada no obliga a esa pérdida.

La extensión a más proyecciones de la revisión se demuestra en [listas](listas.md).
