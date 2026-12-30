# Revisión de la simetría y cota efectiva

30 de diciembre de 2026 UTC. Revisé [rotación](982/rotacion.md). No vi fallo en la prueba inicial. La estricta convexidad descarta un vértice en el contacto del disco con un lado del h-gono inscrito, aunque ese lado no esté en el borde. Para el último caso la composición de dos reflexiones da el doble del ángulo entre los radios. El grupo completo de rotaciones es cíclico finito y todas las direcciones de vértices caen en dos órbitas angulares de ese grupo, cada una de radio constante. La atribución externa a Zhou para dos radios se mantiene como entrada separada. El recuento inicial por dieciséis coincidencias es suficiente, con dos valores posibles de la diferencia para cada una de cuatro orientaciones y dos cortes con la circunferencia por valor.

## Refinamiento a $h\ge5t+3$

Basta tratar tres o más radios, luego $t\ge3$ y $h\ge18$. Retener en cada sentido los objetivos con ángulo sin signo en $[\epsilon,\pi-3\epsilon]$. El argumento de la derivada funciona desde $\epsilon$ porque $r>c\ge R\cos\theta$ y $c\sin(2\epsilon)>\sin\epsilon$. Se pierden a lo sumo cuatro puntos **por órbita en el círculo entero**, uno en el arco abierto de anchura $2\epsilon$ alrededor de cero y tres en el arco abierto de anchura $6\epsilon$ alrededor del antípoda. La cuenta incluye a p entre las pérdidas. Los objetivos retenidos tienen multiplicidad a lo sumo dos y una coincidencia sólo puede ocurrir en sentidos opuestos.

Dos objetivos retenidos de igual distancia tienen ángulos sin signo que difieren estrictamente menos de $\epsilon$. En efecto, al pasar de $\theta$ a $\varphi\ge\theta+\epsilon$ dentro de la banda, la caída del coseno es al menos
\[
 \cos\epsilon-\cos(2\epsilon)=(1-c)(2c+1),
\]
por la fórmula de diferencia de cosenos y el margen adicional del extremo superior. Al fijar el radio esto aumenta la distancia cuadrada al menos en $2c^2(1-c)(2c+1)>4(1-c)$. Cambiar de radio cuesta a lo sumo $4(1-c)$, por la derivada en el radio objetivo acotada por cuatro en valor absoluto.

Tomar dos órbitas de radios $a>b$ y escribir $\theta,\varphi$ para los ángulos **con signo** de los puntos correspondientes, en $(-\pi,\pi]$. En cualquier coincidencia $\delta=-\varphi-\theta$ pertenece a $(-\epsilon,\epsilon)$, por la cercanía de los ángulos sin signo y la oposición de sentidos. Para el par de órbitas completo sólo hay un posible valor de $\delta$ porque su residuo módulo $2\epsilon$ está fijado. La igualdad exige
\[
 C=(a^2-b^2)/(2R)=A\cos\theta+B\sin\theta,\quad
 A=a-b\cos\delta,\quad B=b\sin\delta .
\]
Como $C>(a-b)c\ge(a-b)\cos\theta$, sale $\cos\theta>\cos\varphi$ y por tanto $\delta$ tiene el signo de $\theta$. En cada raíz de la igualdad la derivada del lado derecho respecto de $\theta$ es
\[
 (C\cos\theta-A)/\sin\theta.
\]
El numerador es estrictamente negativo por $C\cos\theta\le(a-b)c/R<a-b\le A$. Todas las raíces posibles están así en un mismo intervalo angular de un solo signo y con la misma dirección estricta de cruce. No hay dos, pues en todo el intervalo entre dos de ellas se cumple la misma estimación en cada cero intermedio. Se obtiene **una sola coincidencia** por par de órbitas de radios distintos entre los objetivos retenidos.

Para el radio de simetría fallida elegir la órbita U sin reflejo como en la nota. En el mismo radio no hay coincidencias. En el conjunto retenido quedan al menos $S=h-4-(t-1)=h-t-3$ objetivos de U con distancia única dentro de ese conjunto. No hace falta unicidad frente a lo retirado. Por tanto
\[
          2D_p\ge n-4t+S\ge n+h-5t-3\ge n.
\]
El resultado para menos de tres radios procede de la rama externa original.
