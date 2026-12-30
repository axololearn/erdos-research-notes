# Muchas rotaciones respecto del número de órbitas

29 de diciembre de 2026 UTC. [Problema 982](frontera.md). Se contrastó «rotational symmetry», «convex polygons», «orbits», «pinned distances», «cyclic», «Erdős 982», «concentric circles» y «Fishburn». El [artículo de Zhou](https://aixiv.online/pdf/2612.07812) se usa como resultado externo para dos radios. Los modelos de igualdad de la [propuesta asintótica](https://hexagonmath.org/pdf/2612.03846v3) incluyen la alternancia de dos radios. No se localizó la siguiente cota efectiva para un número sin tope de radios.

**Proposición.** Sea P un polígono estrictamente convexo con n vértices, invariante por rotación de orden h, con $n=ht$ y $h\ge24t$. Entonces algún vértice determina al menos $\lfloor n/2\rfloor$ distancias positivas. Si hay al menos tres radios desde el centro de rotación la prueba no requiere el resultado externo.

Normalizar el radio máximo a uno. El centro O es interior por una órbita regular, en cada dirección hay una sola intersección del borde con el rayo positivo y ninguna órbita de vértices tiene menos de h elementos. Poner $\epsilon=\pi/h$, $c=\cos\epsilon$. El polígono contiene el disco de radio c centrado en O por contener un h-gono regular de radio uno. Todos los vértices tienen radio **mayor** que c, ya que en el punto de contacto del disco con un lado del h-gono se está entre dos vértices del polígono. En cualquier punto interior a un lado la normal exterior forma con el radio un ángulo a lo sumo $\epsilon$ por la distancia de la recta a O.

## 1. Dos tramos monótonos

Fijar un vértice p de radio R en ángulo cero. Escribir $r=r(\theta)$ para el radio al borde, con $\theta$ el ángulo recorrido en uno u otro sentido hasta $\pi$. Se tiene $|r'|\le r\tan\epsilon$ en los tramos diferenciables por la cota sobre las normales. En $2\epsilon\le\theta\le\pi-3\epsilon$ la distancia desde p aumenta estrictamente en cada sentido. En efecto la mitad de la derivada del cuadrado vale
$$
 r'(r-R\cos\theta)+Rr\sin\theta
 \ \ge\ \frac r c \left(R\sin(\theta+\epsilon)-r\sin\epsilon\right)>0.
$$
Aquí $r-R\cos\theta>0$ y se usa $c\sin(2\epsilon)>\sin\epsilon$, pues $h\ge24$. Se concatenan los tramos por continuidad.

En cada órbita y cada sentido se excluyen a lo sumo un punto con $\theta<2\epsilon$ y dos con $\theta>\pi-3\epsilon$, pues el paso es $2\epsilon$. Por tanto entre todos los objetivos, a lo sumo $6t$ quedan fuera de ambos tramos. Retirados éstos, cada distancia se repite a lo sumo dos veces.

## 2. Una órbita sin reflejo

Supongamos que para la reflexión en Op hay una órbita U cuya imagen no figura en P. Ninguno de sus h objetivos tiene compañero a la misma distancia y con el mismo radio, por la ley de cosenos y la invariancia cíclica. En particular no pertenece a U el propio p.

Si dos objetivos tienen igual distancia desde p y ángulos sin signo $\theta,\varphi\in[0,\pi]$, se tiene $|\theta-\varphi|<2\epsilon$. En efecto, si $\varphi\ge\theta+2\epsilon$, el cuadrado a mayor ángulo es estrictamente mayor que $4c^2\sin^2(\varphi/2)$ por la fórmula
$$
 (r-R)^2+4rR\sin^2(\varphi/2).
$$
El cuadrado a ángulo menor alcanza su máximo sobre los dos radios en $[c,1]$ en alguna esquina del cuadrado de parámetros, por convexidad separada. Ese máximo es a lo sumo
$$
 \max\{4\sin^2(\theta/2),\, (1-c)^2+4c\sin^2(\theta/2)\}.
$$
El primer término no supera $4c^2\sin^2(\varphi/2)$, ya que $\sin(\theta/2)\le\sin(\varphi/2-\epsilon)\le c\sin(\varphi/2)$. Si el segundo lo supera al primero entonces $4\sin^2(\theta/2)<1-c$, de modo que el segundo es menor que $1-c<4c^2\sin^2\epsilon$. Imposible.

Comparar U con una órbita de radio distinto. Para cada elección de sentidos, los dos ángulos pertenecen a dos progresiones de paso $2\epsilon$. La diferencia $\varphi-\theta$ sólo puede tomar dos valores como máximo por la cota estricta. Fijando uno de ellos, la igualdad de distancias para radios $a\ne b$ toma la forma
$$
       a\cos\theta-b\cos(\theta+\delta)=(a^2-b^2)/(2R).
$$
Hay a lo sumo dos soluciones en el semicírculo por intersección con una recta. Contando las cuatro elecciones de sentidos hay a lo sumo dieciséis coincidencias por órbita distinta. Luego al menos $h-16(t-1)$ elementos de U dan distancias únicas en su fila.

## 3. Conclusión

Si hay S distancias únicas y se retiran M objetivos para dejar multiplicidad a lo sumo dos, entonces
$$
         2D_p\ge n-1+S-M .
$$
En efecto los excesos sobre multiplicidad dos suman a lo sumo M. Aquí $S-M\ge h-16(t-1)-6t>0$, suficiente.

Si no se encuentra tal p, toda reflexión en un radio de vértice preserva P. Las rotaciones que preservan P forman un grupo cíclico finito, digamos de orden H. Componiendo la reflexión en un radio fijo con cada una de las otras se ve que todos los ángulos con relación al fijo son múltiplos de $\pi/H$. Como las rotaciones de paso $2\pi/H$ son simetrías, hay a lo sumo dos radios de vértices. Se aplica Zhou, o la cuenta directa de las cuerdas si hay uno solo.

## 4. Mejora hasta $h\ge5t+3$

La [primera revisión](../review-982-rotacion.md) reduce la cuenta inicial y la [segunda](../review-982-simetria.md) obtiene la siguiente versión más fuerte. Para al menos tres radios se tiene $t\ge3$ y basta $h\ge5t+3$. En los demás casos se mantiene la referencia a Zhou.

Retener los ángulos sin signo entre $\epsilon$ y $\pi-3\epsilon$, incluidos ambos extremos. Sigue siendo válida la prueba de §1 porque $r>c\ge R\cos\theta$. Contando sobre la vuelta entera, cada órbita pierde a lo sumo un punto alrededor de cero y tres alrededor del antípoda. Se cuenta a p entre las pérdidas. Las dos pendientes estrictas obligan a que las coincidencias entre los objetivos retenidos ocurran en sentidos opuestos.

Para una coincidencia, los ángulos sin signo difieren en **menos de $\epsilon$**. De lo contrario, fijando el radio objetivo, se gana en distancia cuadrada al menos $2c^2(1-c)(2c+1)$ de un ángulo al otro. En efecto, en la banda retenida toda caída de coseno a paso $\epsilon$ es al menos $\cos\epsilon-\cos(2\epsilon)$ por la fórmula producto. Cambiar el radio cuesta a lo sumo $4(1-c)$ por la derivada respecto del radio, insuficiente puesto que $c\ge9/10$.

Para dos órbitas de radios $a>b$ escribir $\theta,\varphi$ para los ángulos **con signo**, respectivamente, entre $-\pi$ y $\pi$. El número $\delta=-\varphi-\theta$ está en $(-\epsilon,\epsilon)$ y su residuo módulo $2\epsilon$ está fijado. Por tanto es único. La ecuación pasa a ser
$$
 A\cos\theta+B\sin\theta=C,\qquad
 A=a-b\cos\delta,\quad B=b\sin\delta,\quad C=(a^2-b^2)/(2R).
$$
Como $C>(a-b)c\ge(a-b)\cos\theta$, se tiene $\cos\theta>\cos\varphi$, de modo que $\delta$ y $\theta$ tienen el mismo signo. Al cruzarse los dos lados, la derivada del primero vale $(C\cos\theta-A)/\sin\theta$. El numerador es negativo por $C\cos\theta\le (a-b)c/R<a-b\le A$. Dos soluciones válidas quedarían en el mismo intervalo de ángulos de un signo y todos los ceros entre ellas, incluidos los extremos, serían simples y con la misma dirección de cruce, lo cual es imposible.

Así entre las órbitas de radios distintos hay a lo sumo una coincidencia en la parte retenida, por cada pareja de órbitas. En la órbita U de §2 quedan por lo menos $h-4-(t-1)$ distancias únicas **entre los retenidos**, suficientes aunque alguna se repita fuera. Por tanto $2D_p\ge n-4t+h-t-3\ge n$.

## 5. Intersección en Lean

En [P982Rotation](../../lean/Erdos/P982Rotation.lean), single verifica algebraicamente que dos soluciones $(x,y)=(\cos\theta,\sin\theta)$ y $(u,v)$ de la misma ecuación y en el círculo unidad son iguales si $C x<A$, $Cu<A$ y $yv>0$. En efecto, $d=Bx-Ay$ tiene cuadrado $A^2+B^2-C^2$ y $yd=Cx-A<0$. Análogamente el otro valor de d tiene igual módulo e igual signo. Las dos ecuaciones lineales independientes recuperan entonces el punto. Esto evita razonar sobre los ceros intermedios en §4. El lema count verifica la cuenta final desde el número M de pérdidas, el de distancias únicas y la desigualdad de multiplicidad. La geometría que proporciona esas hipótesis, el paso de trigonometría y la cota de Zhou no están formalizados en el módulo.
