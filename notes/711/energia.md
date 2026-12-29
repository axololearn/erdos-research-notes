# Energía aditiva y razones cortas dentro de una misma clase de residuos

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 711](fuentes.md). [Revisión adversarial de IA](../review-711-23.md) sin objeción invalidante. Incorpora la mejora por niveles sugerida en la revisión. Sin revisión humana ni formalización. El [paseo de incidencias](paseo.md) trata proyecciones por módulos elegidos independientemente. Aquí se usa un único módulo para varias posiciones y no se necesita la escala crítica.

## Una expansión por diferencias

Tomar $M\ge1$ pasos primos distintos en $(n/2,n]$, con progresiones enteras de longitud L e inicios arbitrarios en un intervalo común de diámetro a lo sumo $nL$, con $1\le L<n/4$. Suponer que la unión U tiene a lo sumo M puntos. Para $1\le D\le L$ escribir
$$
 A=\{x\in U:\text{ al menos D progresiones contienen x}\}.
$$
Sea $E(A)=\#\{(a,b,c,d)\in A^4:a-b=c-d\}$.

**Teorema.** Uniformemente en los parámetros,
$$
             E(A)\ll M^3 D^{-1/4}.                                    \tag{1}
$$
Por tanto, para cualesquiera coeficientes enteros no nulos $a,b,c$ y cualquier entero d,
$$
             \#\{x,y,z\in A: ax+by+cz=d\}\ll M^2 D^{-1/8}.             \tag{2}
$$

La razón inicial es que para todo $X\subseteq A$,
$$
                         |X-X|\ge D|X|-M .                              \tag{3}
$$
En efecto, si una progresión de paso p contiene r puntos de X aporta al menos $r-1$ diferencias positivas distintas cuando $r\ge1$. Basta restar el menor. Las diferencias de progresiones distintas no coinciden, pues cada una es producto del primo correspondiente por un entero positivo menor que $n/2$. Sumar e incluir el término $-1$ aun en las filas vacías da (3).

## Recorrido de cuatro aristas

Damos los detalles de una reducción de tipo Balog–Szemerédi–Gowers para precisar la potencia y evitar condiciones sobre la cardinalidad exacta de A. Escribir $r(s)=\#\{(a,b)\in A^2:a-b=s\}$. En la primera versión se usaba un único umbral de popularidad, obteniendo $D^{-1/10}$ en (1). La revisión propuso separar por niveles para mejorar la pérdida. Para $\tau=2^{-j}$, $j\ge0$ entero, poner
$$
 S=\{s:\tau M\le r(s)<2\tau M\},\qquad
 \alpha=M^{-2}\sum_{s\in S}r(s).
$$
Se tiene $|S|\le \alpha M/\tau$ y $\alpha\le1$. Omitir niveles vacíos. El grafo entre dos copias de A uniendo a y b si $a-b\in S$ tiene $\alpha M^2$ aristas. Completar ambos lados hasta M vértices con aislados.

Para dos vértices del primer lado, llamar mala a la pareja ordenada si hay menos de $\alpha^2 M/1000$ vecinos comunes. Elegir un vértice uniforme del segundo lado, llamar Y a su vecindad y B al número de parejas malas dentro de Y, incluida la diagonal si corresponde. Entonces
$$
                 \mathbb E|Y|^2\ge\alpha^2 M^2,
                 \qquad \mathbb EB\le\alpha^2 M^2/1000.
$$
La primera cuenta usa la media del grado y la segunda suma las probabilidades de compartir el vecino elegido. Hay una elección con $|Y|^2-100B\ge0.9\alpha^2 M^2$. En particular Y consta de puntos de A y $B\le|Y|^2/100$. Suprimir en Y cada punto con más de $|Y|/4$ parejas malas salientes y llamar X al resto. Se tiene $|X|\gg\alpha M$ y para cada $x,x'\in X$ existen al menos $|Y|/2$ puntos $z\in Y$ con ambas parejas $(x,z),(x',z)$ buenas.

Se obtienen $\gg\alpha^5 M^3$ recorridos $x,v,z,w,x'$ de cuatro aristas con esos extremos, eligiendo v y w entre los vecinos comunes correspondientes. Cada uno da
$$
                 x-x'=(x-v)-(z-v)+(z-w)-(x'-w)
$$
con las cuatro diferencias en S. Dados x y la cuádrupla de diferencias se recupera todo el recorrido. Eligiendo una pareja de extremos por cada diferencia en $X-X$ se deduce
$$
                 |X-X|\ll |S|^4/(\alpha^5 M^3)\ll M/(\alpha\tau^4) .
$$
Con (3) esto exige $D\alpha^2\tau^4\ll1$. La contribución del nivel a $E(A)/M^3$ es a lo sumo
$$
                  2\alpha\tau\ll\min(\tau,D^{-1/2}/\tau).
$$
Sumar por debajo y por encima de $\tau=D^{-1/4}$ da (1) mediante dos series geométricas.

Para (2), sea $r_{a,b}(s)$ el número de parejas con $ax+by=s$ en A. Por Cauchy aplicado al recuento de diferencias de $aA$ y $bA$,
$$
                   \sum_s r_{a,b}(s)^2\le\sqrt{E(aA)E(bA)}=E(A).
$$
Los valores $d-cz$ son distintos. Cauchy de nuevo y (1) dan (2). ∎

## Proyección simultánea de tres posiciones

Suponer ahora $L\ge n^\epsilon$ para $\epsilon>0$ fijo y $D=L^{1-o(1)}$. Fijar $\beta,\gamma>0$ con $\beta+\gamma<1/16$. Elegir un primo R uniforme entre $M/L^\beta$ y $2M/L^\beta$.

**Corolario.** Con probabilidad $1-o(1)$, salvo $o(M)$ puntos de A, la clase de cada uno de esos puntos no contiene tres posiciones distintas $x,y,z\in A$ con
$$
        a(y-x)=b(z-x),\qquad 1\le |a|,|b|\le L^\gamma,
        \qquad x\equiv y\equiv z\pmod R .                               \tag{4}
$$
Es decir, se descarta toda la clase en A si alguna terna de la clase es mala. La clase sólo se examina dentro de A.

Para cada par a,b hay a lo sumo $M^2 L^{-1/8+o(1)}$ ternas antes de la congruencia. Se puede excluir $a=b$ por la distinción de y,z, así que todos los coeficientes de las tres posiciones son no nulos. Como $M\ge L\ge n^\epsilon$, la diferencia no nula $y-x$ de módulo a lo sumo $nL$ tiene un número acotado de divisores primos en la banda de R. Por el teorema de los números primos, la probabilidad de la congruencia es a lo sumo $L^{\beta+o(1)}/M$. Por tanto la esperanza de la cantidad de clases malas es a lo sumo
$$
                        M L^{\beta+2\gamma-1/8+o(1)} .
$$
Por el mismo control de la probabilidad de coincidencia, si $m_R(c)$ es la ocupación en A de la clase c, entonces $\mathbb E_R\sum_c m_R(c)^2\le M L^{\beta+o(1)}$. Aplicar Cauchy en las clases y luego en R acota el número esperado de puntos en clases malas por
$$
                        M L^{\beta+\gamma-1/16+o(1)}=o(M).
$$
Concluir por Markov. ∎

La exclusión de razones también es significativa para el peso de incidencias en la escala $M=L^{3+o(1)}$. Allí [(3) de paseo](paseo.md#grados-y-extremos-separados-por-tres) acota la suma de cuadrados de grados por $M L^{2+o(1)}$, y la pérdida anterior es de una potencia fija de L. Por Cauchy, con probabilidad tendente a uno, los puntos de clases malas sostienen sólo $o(ML)$ incidencias. Esto no excluye ecuaciones afines con desplazamientos dependientes del módulo. La cota (2) es uniforme en un desplazamiento fijado antes de elegir R, pero en (4) no se puede introducir libremente uno escogido conociendo R.

**Actualización.** La prueba de [energía mixta](mixta.md) obtiene el exponente uno en D para la energía y para las ternas con coeficientes de tamaño polinómico en n y D creciente. Esta nota conserva el argumento anterior y el rango sin límite de coeficientes.
