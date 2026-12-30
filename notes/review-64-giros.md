# Revisión del teorema de los tres giros

30 de diciembre de 2026 UTC. Revisé [giros §§1–4](64/giros.md) sin las aplicaciones posteriores.

## Una corrección necesaria

En la primera versión, al sustituir (6) en (7), el término $+2z$ no sobrevive. En efecto
$$
          -3d-3z=-6b+6c+3z-3h-3z=-6b+6c-3h .
$$
Por ejemplo, F reducido a un aislado con $p_v=3$ tiene $b=d=0,c=z=1,h=3$ y esperanza nula. La expresión con $+2z$ daría dos como cota inferior para cuatro veces la esperanza. Hay que retirar también el $-2z$ en el último comentario de §3. No se necesita ese descuento para (2), para (3) ni para el saldo $-6c$ cuando B carece de ciclos levantables.

## Recuento y cuantificadores

* Para un ciclo de B, en cada pieza sólo se usa una pareja de incidencias, luego las elecciones de caminos son independientes. Al coincidir los dos puertos la longitud interior cero ocupa un solo vértice y no repite ningún punto de otra pieza. Se recuperan todos los enteros en la suma de intervalos. Sin potencia, la estricta desigualdad entre dos potencias consecutivas da $U-2I\le(2P-1)-2(P+1)=-3$. La peor combinación para la incidencia es $(2+2+1)/2$ o $(-1-1-2)/2$, de modo que cinco es un límite bilateral para el peso de una arista.
* Si todas las capas previas fueran demasiado grandes, en $D/2$ pasos se alcanzaría al menos $2n$ puntos. Cada arista cortada se cobra en su primera parte por su extremo en la siguiente capa. El coste total es $\varepsilon |J|/12$ como máximo. Para un ciclo largo la diferencia simétrica con el retorno es par, subcúbica y de talla a lo sumo $L+D$. Basta la no positividad incluso si el retorno comparte aristas. Cada arista del ciclo aparece L veces al promediar. De $\lvert C\rvert>L$ sale el término adicional $3|C|/L$ de (5).
* El bosque de puentes tiene $b+z$ vértices y c componentes, incluyendo cada componente aislada inicial, y al eliminar sus aristas el déficit pasa a $d+3z=h+2(b+z-c)$. Para los vértices que quedan de grado tres, dos giros distintos en el espacio de ciclos se fuerzan porque las tres aristas aparecen, y sus sumas dan el tercero. En grado dos se reparte entre usar y no usar. Las dos cotas en p controlan estos aportes sin exigir positividad de los s. En cada componente no trivial la probabilidad de alguna arista es al menos media. En cada realización los ciclos son disjuntos, luego las longitudes suman a lo sumo el orden. Tras corregir el álgebra, el sobrecoste en déficit multiplicado por tres es $6\varepsilon |J|/12$. El otro error relativo es a lo sumo $(20D+12)\varepsilon/(40(D+1))\le\varepsilon/2$. Se obtiene (8).
* Una familia maximal por inclusión basta porque el inducido residual no tiene ningún otro ciclo corto admisible. Cada punto borrado aporta como mucho una arista exterior. La cota superior de longitud usa el límite M una vez por vértice y la ausencia de ciclos de longitud menor de tres en la base simple da cuatro como mínimo entre las potencias. Al quitar el límite de longitud se usa (4) directamente en cada componente, sin el corte. El ejemplo con $p=1,-3$ sigue al sumar los pagos de los puntos cubiertos.

## Mejor saldo sin cortes

Para cada componente no trivial de rango cíclico r después de retirar puentes, la probabilidad de elegir algún ciclo es exactamente $1-2^{-r}$. La ganancia adicional sobre el saldo corregido es $6-12\cdot2^{-r}$, no negativa para $r\ge1$. En una componente cúbica original, cada aislado tras quitar puentes tiene grado tres en el árbol de puentes, por lo que una hoja corresponde a una componente no trivial. Si no hay puentes, tomar la propia componente. La pieza así elegida es cúbica salvo a lo sumo un vértice de grado dos. Por simplicidad tiene al menos cuatro vértices, y si tiene una sola excepción tiene por paridad al menos cinco. Su rango es al menos tres. Esto da una ganancia mínima de $9/2$ por componente original de B, es decir $\sum p_v\le-(21/2)c$ cuando no hay ciclos levantables.

**Adenda a §§3–5.** Releí la versión corregida a las 02:55 UTC. Se retiró el término en ambos lugares y la cuenta por rango cíclico recupera el refuerzo en B. No queda objeción invalidante.
