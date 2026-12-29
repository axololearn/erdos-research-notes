# Revisión de las inversiones en el doble exacto

29 de diciembre de 2026 UTC. Revisé la versión de seis anclas de [dobles](195/dobles.md) y la versión de dos de [reloj](195/reloj.md). Sin defecto invalidante. Durante la revisión surgió un refuerzo a cuatro anclas y después a tres, comunicado al responsable del 195, con coincidencia independiente del argumento de variación por parejas. El alcance analítico sigue siendo escrito.

## Comprobaciones

* En reloj la contracción desde x usa $y=(x+2e)/3$. Su imagen es $2y-e=(2x+e)/3$. En el caso bajo, al expandir se queda entre $4N-1$ y $6N-2$, donde se puede contraer con el residuo ajustado. En el caso alto especial, los dos resultados intermedios están entre $4N-2/3$ y $(16N+1)/3$. Una de las dos opciones permite nueva contracción y el resultado no supera $(32N+5)/9\le4N$ para $N\ge2$. En una enumeración sólo hay un número finito de tiempos anteriores a las dos anclas. El argumento sirve para cualquier paso entero no nulo, incluso negativo.
* El promedio de seis anclas cuenta tres contribuciones de peso $2/(6j)+O(N^{-2})$ a cada j del signo positivo y dos de peso $3/(6j)+O(N^{-2})$ en la parte reindexada del signo negativo. Los bordes de las franjas y la diferencia entre 6N y el último índice de los rangos son de coste $O(1/N)$. En la segunda comparación de variación, $3(y+2)-2(e+3)=3y-2e$ y $2(y+2)-(e+3)=2y-e+1$.
* La medida de rotación es $ds/s$. Pasar a $ds$ es legítimo por densidad acotada en ambas direcciones. La constante de un límite débil se anula usando la media en $ds$. Los intervalos y cortes tienen borde de medida nula por la cota uniforme de densidades. Para frecuencias grandes, las K rotaciones se eligen fijas después del recorte de J y antes de pasar al límite en N. Las diferencias de frecuencias tienden a infinito aun si los factores son muy cercanos entre sí. El error de recorte y de jacobiano es uniforme en la frecuencia, pues se cambia de frecuencia junto con el dominio. La aplicación de Plancherel usa las otras dos formas como coordenadas y sólo requiere norma dos de los dos factores restringidos a intervalos. Los redondeos en las etiquetas se controlan por (3), también para X condicionado a ser par, ya que cada átomo tiene probabilidad $O(1/N)$.
* En el rectángulo elegido las cinco formas tienen direcciones distintas y se mantienen dentro del intervalo de rangos, con margen. Las dos progresiones tienen pasos $U-X/2$ y $U-X$. En la primera basta la **cota superior** del rango inicial por $A+o(1)$ en probabilidad. La segunda usa la aproximación de $R(2U+X)$ por $R(U+X/2)$ y de $R(3U)$ por $R(2U)$. En ambos casos los abiertos con holgura fija tienen probabilidad límite cero. Condicionar la ley límite a $A<\epsilon$ sólo usa independencia triple para conservar cada par de las V. Tras dejar $\epsilon$ tender a cero, los empates siguen siendo nulos. Dos desigualdades consecutivas decrecientes tendrían probabilidad cero y cada una de ellas por separado tiene probabilidad $1/2$, luego se alternan los signos. El cálculo de la varianza usa exclusivamente independencia dos a dos.
* Las anclas de grupos distintos, al regresar desde sus coordenadas trasladadas, son distintas. La consecuencia de prefijo cuenta parejas, sin afirmar que los y de diferentes grupos sean disjuntos.

## Refuerzo a cuatro anclas

Sobre $0,1,2,3$ usar pesos $(1,2,2,1)/6$, que son uniformes tanto módulo dos como módulo tres. Todo el promedio inicial queda igual. Primero se controla la variación en $[4N,6N)$ como antes. Para $y\ge4N/3$ en el tramo inferior, las comparaciones $(y,0),(y,1),(y+1,1)$ de la segunda línea de (2) producen $2y,2y-1,2y+1$ todos comparables con argumentos que distan a lo sumo dos de $3y$. Éstos ya están en la zona de variación controlada salvo un número acotado de extremos. Así se baja el umbral hasta $8N/3$, y una nueva aplicación cubre el resto porque $3N>8N/3$.

## Transporte para tres anclas

Se puede incluso usar $0,1,2$. Detallo la comprobación del transporte propuesto al responsable del 195. En la escala espacial $s=j/N$ considerar los pasos altos desde $[2,3)$ y los bajos desde $[3,6)$. Se trabaja salvo $O(1)$ índices en los extremos de cada partición fija en intervalos. El peso en un índice es $w_s(j)/j$ con w acotada por arriba y por debajo, periódica en j, de variación Lipschitz en cada tramo de s. Es suficiente transportar esta masa salvo errores de suma absoluta $O(1/N)$.

Tras un paso alto estamos en $[4,6)$ y queremos densidad de período dos $a=2-b$ en los pares y $b=Cs$ en los impares, con $C=1/10$. Desde allí hay una o dos bajas antes de la siguiente alta. La baja de j lleva a $i=\lceil 2j/3\rceil$ y se corresponde con $j=3y-2e$, $i=2y-e$, usando $e=j\bmod3$. La densidad a la salida, evaluada desde la escala anterior, es
$$
  w'(2l)=\frac23(w(3l)+w(3l-1)),\qquad
  w'(2l-1)=\frac23w(3l-2).
$$
Esto define sin ambigüedad las densidades restantes, ya que el mapa espacial es biyectivo por ramas. La aproximación de los factores de escala e índices espaciales cuesta $O(1/N^2)$ por término interior.

En la alta que sigue a k bajas se busca densidad impar $b'=2(2/3)^k b$ a la salida. Desde cada j enviar $b'/2$ en unidades de densidad hacia $2j-1$ y repartir el resto entre $2j-2$ y $2j$. Para comprobarlo, usar las sumas $P_j=\sum_{i=0}^{j-1}(w(i)-1)$ extendidas periódicamente y $c=1-b'/2$. Con $k=1$ las sumas en un período completo, incluido el extremo, son
$$
                  3P_j=(0,1,2b-2,2b-1,0).
$$
Con $k=2$ son
$$
                  9P_j=(0,7-4b,-2,5-4b,4-4b,3,2-4b,1,0).
$$
En ambos casos el rango máximo menos mínimo es exactamente c. Enviar hacia $2j$ la cantidad $P_{j+1}-\min P$ y hacia $2j-2$ la cantidad $c-P_j+\min P$. La suma es $c+w(j)-1$ y cada par recibe c antes de multiplicar por el jacobiano dos. Las cantidades positivas están uniformemente alejadas de cero en los tramos pertinentes. Por tanto el argumento de cancelación del promedio da error absoluto total $o(N)$ de rangos sobre todos los pasos de peso positivo.

### Variación

En alta, para la pareja $j,j+1$ siempre se puede elegir un paso positivo por miembro para que las imágenes coincidan o queden adyacentes. En efecto, los dos envíos hacia $2j$ suman c. Si ambos son positivos se juntan. Si uno falla, ese miembro puede ir hacia su salida impar, adyacente a $2j$. La regla sólo depende de la banda y del residuo de j módulo ocho. En baja cada pareja sobrevive como pareja adyacente salvo si $j\equiv2\bmod3$, caso en que se junta.

Iterar K veces con K fijo. El itinerario de bandas depende de $j/N$ en una partición finita y sólo se descartan $O_K(1)$ índices próximos a cortes. Dada una banda inicial de esta partición y fijado el residuo de j módulo ocho, después de l bajas y h altas cada rama sobreviviente está determinada por el residuo de j módulo $8\cdot3^l$ y la posición izquierda actual es afín de pendiente $2^{l+h}/3^l$. Las tres extensiones del residuo a módulo $8\cdot3^{l+1}$ dan las tres clases posibles de la posición actual módulo tres. En cada baja se pierde por ello un tercio de las clases aún vivas. Hay al menos $\lfloor K/2\rfloor$ bajas, pues no hay altas consecutivas. Quedan a lo sumo $4N(2/3)^{\lfloor K/2\rfloor}+O_K(1)$ parejas. Por multiplicidad acotada con K fijo y telescopaje, las diferencias de rango de las parejas que se juntan suman $o_K(N)$. Dejar crecer K prueba (3). Con ella se puede usar (2) en la variante $e=0$ aunque el transporte no le asigne masa en todos los índices, desplazando a lo sumo dos unidades desde algún paso de peso positivo.

Esta mejora tampoco produce por sí sola una progresión de cuatro términos en toda enumeración. La coincidencia del rango de las sumas parciales con c deja salidas nulas en algunas clases, de ahí la necesidad de seguir las parejas para deducir la variación.
