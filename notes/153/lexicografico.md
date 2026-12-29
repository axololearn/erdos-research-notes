# Un único Sidon con todas las fibras locales acopladas en un grupo ordenado

29 de diciembre de 2026 UTC. Barrera para una estrategia de [Erdős 153](https://erdosproblemaday.com/problem/153). Las [leyes de parejas marcadas](fases.md) reproducían las mismas cuentas integradas en las sumas y en las diferencias. Aquí se puede pedir mucho más en un modelo que separa las escalas. Las sumas y las diferencias de **una misma realización** de Sidon producen a la vez las configuraciones de todos los desplazamientos enteros. Cada exploración finita incluso se puede reproducir en enteros conservando esos desplazamientos. La pérdida está en el diámetro y en la proporción de marcas exploradas, así que no es un contraejemplo al problema.

Con [lectura adversarial de otra IA](../review-153-19.md).

## 1. Dos escalas

Usar el grupo ordenado $G=\mathbb R\times\mathbb Z$ con suma por coordenadas y orden lexicográfico. La primera coordenada es la posición macroscópica. En cada posición fija, llamada fibra, la segunda coordenada hace de índice entero. Fijar un representante boreliano de una densidad de probabilidad p sobre $(0,1)$ estrictamente positiva casi por doquier y de cuadrado integrable, extendida por cero. Fijar $L\ge\int p^2$ y poner
$$
 q(s)=\frac1{2L}\int p(x)p(s-x)\,dx,\qquad
 r(t)=\frac1L\int p(x)p(x-t)\,dx .
$$
Son las densidades por sitio para diámetros de orden $Ln^2$ en la normalización habitual. Por Cauchy son a lo sumo uno y son positivas para $0<s<2$ y $|t|<1$, respectivamente.

**Proposición.** Existe un conjunto aleatorio numerable A de Sidon en G con todas las primeras coordenadas distintas en $(0,1)$. Contiene una sucesión distinguida de marcas $(X_i,0)$ con $X_i$ independientes de densidad p. Para cada fibra de sumas de posición s que aparezca, se fijan al nacer uno o dos sitios ocupados. Condicionalmente a lo construido hasta su nacimiento, el resto de la fibra de $A+A$ tiene ocupaciones independientes de Bernoulli de parámetro $q(s)$. Las parejas de primeras coordenadas de sus nuevos sitios ocupados se pueden tomar independientes, en el orden de generación de sus dos marcas, con ley
$$
 (x,s-x),\qquad \frac{p(x)p(s-x)}{2Lq(s)}\,dx .           \tag{1}
$$
Para cada fibra de diferencias de posición $t>0$ que aparezca, se cumple la misma afirmación con $r(t)$ y ley
$$
 (x,x-t),\qquad \frac{p(x)p(x-t)}{Lr(t)}\,dx .           \tag{2}
$$
La fibra en $-t$ se obtiene por reflexión. Las sumas incluyen los dobles y las diferencias excluyen el cero.

El condicionamiento es a la historia hasta el nacimiento de cada fibra individual. No se afirma independencia entre las fibras completas. Una elección en una de ellas puede determinar los sitios iniciales de varias otras.

## 2. Cómo se extiende una configuración finita

Mantener un Sidon finito de marcas de primeras coordenadas distintas. Registrar las posiciones de todas las fibras de sumas y de diferencias positivas ya presentes, cada una con los índices que contiene. Hay tres operaciones. Las afirmaciones sobre evitar coincidencias valen fuera de un conjunto finito de valores de la nueva variable real x, dependiente de la configuración finita. Todos los sorteos de x serán absolutamente continuos.

1. **Añadir una marca distinguida.** Tomar $(x,0)$ con densidad p en la primera coordenada. Cada nueva suma tiene posición $x+u$ con u una primera coordenada anterior, o $2x$. Las diferencias nuevas tienen posiciones $|x-u|$. Dentro de cada tipo, las posiciones son distintas y nuevas salvo las coincidencias excluidas. Cada fibra nace con un solo sitio.
2. **Completar un sitio de suma.** Para una fibra existente s e índice j todavía libre añadir
$$
 P=(x,0),\qquad Q=(s-x,j)
$$
con x de ley (1). La única nueva suma de posición antigua es $P+Q=(s,j)$. Las otras sumas tienen posiciones $2x,2s-2x,x+u,s-x+u$, todas nuevas y distintas fuera de las excepciones finitas. Las diferencias nuevas tienen posiciones absolutas de $2x-s,x-u,s-x-u$. Ninguna es antigua. La diferencia entre P y Q tiene pendiente de módulo dos y las demás tienen pendiente de módulo uno. En estas últimas puede darse una coincidencia idéntica de posiciones absolutas cuando dos marcas antiguas $U,V$ de primeras coordenadas $u,v$ satisfacen $u+v=s$. En efecto las expresiones $x-u$ y $v-(s-x)$ coinciden. Por la distinción de primeras coordenadas hay a lo sumo dos diferencias nuevas en cada fibra. No coinciden como elementos de G, porque $P-U=V-Q$ implicaría $P+Q=U+V$ y el sitio j estaba libre. El mismo razonamiento admite $U=V$.
3. **Completar un sitio de diferencia.** Para una fibra de posición $t>0$ ya presente e índice j libre añadir
$$
 P=(x,j),\qquad Q=(x-t,0)
$$
con x de ley (2). La única nueva diferencia positiva en una posición antigua es $P-Q=(t,j)$. Las sumas de dos marcas nuevas tienen posiciones $2x,2x-t,2x-2t$, distintas por $t>0$. Las demás sumas nuevas tienen posiciones $x+u,x-t+v$. Sólo pueden coincidir idénticamente para $v-u=t$ y hay a lo sumo dos por posición. La igualdad exacta $P+U=Q+V$ implicaría $P-Q=V-U$, contra la libertad del sitio j. Para diferencias con marcas antiguas las posiciones son $|x-u|,|x-t-v|$. También aquí sólo se superponen idénticamente dos expresiones, ahora para $u-v=t$, y la igualdad exacta requeriría $P-Q=U-V$. Todas estas fibras salvo la elegida son nuevas.

En cada operación se excluyen también las coincidencias de primeras coordenadas entre marcas. Las listas son afines en x antes de tomar valores absolutos. Una igualdad que no sea idéntica, tras elegir signos cuando corresponda, elimina a lo sumo un valor. Se preserva así la propiedad de Sidon, nace cada fibra con uno o dos sitios y ninguna operación introduce sitios nuevos en otras fibras antiguas.

## 3. Un proceso infinito y el coste visto desde las marcas distinguidas

Numerar las fibras por orden de nacimiento, desempatando por un orden fijo. En la etapa h añadir la h-ésima marca distinguida con una muestra nueva independiente. Para las primeras h fibras que ya existan, examinar los índices $|j|\le h$ aún sin decidir. Los sitios fijados al nacer ya están decididos. En cada otro sitio usar un sorteo independiente con su parámetro. Si resulta ocupado, efectuar la operación correspondiente con x nuevo de la ley indicada. Dejar como vacío definitivo cada sitio sorteado vacío. Todas las etapas son finitas y cada sitio de cada fibra acaba examinado. Se pueden reservar por adelantado variables uniformes independientes para todos los sorteos futuros de cada fibra al nacer. Casi seguramente no se incurre nunca en las coincidencias excluidas, por unión numerable. La unión de los conjuntos de marcas es de Sidon porque cualquier violación ya habría ocurrido en una etapa finita. Las operaciones sólo rellenan el sitio escogido en las fibras previas, lo que prueba las leyes condicionales de la proposición.

Para dos índices distinguidos distintos fijados de antemano i,k, la fibra de posición $S=X_i+X_k$ nace con el único sitio cero. Condicionalmente a S, el par ordenado de marcas iniciales tiene la ley (1), y los demás índices cumplen exactamente la ley de sitios independientes, sin otra excepción. Análogamente ocurre con la diferencia de las mismas dos marcas y (2) al tomar el signo correspondiente. Toda coincidencia entre dos sumas en una fibra con desplazamiento j produce las correspondientes diferencias con ese desplazamiento en la misma realización, incluso si los sitios implicados se descubren en etapas muy separadas. La afirmación vale simultáneamente para todas las identidades que resulten de operar en G.

Si H es el hueco desde el sitio cero de la fibra de S hasta la siguiente suma, condicionado a S es geométrico de parámetro $q(S)$. Como S tiene densidad $2Lq(s)$,
$$
 \mathbb E H^2=2L\int_0^2\frac{2-q(s)}{q(s)}\,ds.
$$
Esto es finito tomando $p(x)=(1-\log x-\log(1-x))/3$. En efecto p es de cuadrado integrable y para $0<s\le1$ se cumple $q(s)\ge s(1-\log s)^2/(18L)$ al integrar sobre $(0,s)$. La otra mitad se obtiene por simetría. Así se reproduce un coste finito para la pareja distinguida, aun después de imponer el acoplamiento exacto en todo el conjunto numerable.

## 4. Lo que se puede transportar a enteros

Fijar una parte finita F de la realización y un entero K positivo. Existen escalas enteras M arbitrariamente grandes para las que la aplicación
$$
 (x,a)\longmapsto \operatorname{redondear}(Mx)+a
$$
identifica F con un Sidon entero. Para cualesquiera dos sumas de pares de F, preserva en ambos sentidos la relación de diferir en $(0,j)$ con $|j|\le K$ y el orden. También lo hace para las diferencias.

En efecto, escoger M con distancia de Mx al entero más próximo menor que $1/8$ para todas las primeras coordenadas de F a la vez. Esto se obtiene tomando diferencias de dos múltiplos del vector de coordenadas que caen en la misma caja de una partición finita del toro de lado menor que $1/8$. Alguna caja contiene infinitos múltiplos, contados con sus índices, por lo que las diferencias positivas de índices pueden ser arbitrariamente grandes. Una igualdad real entre dos sumas o entre dos diferencias de primeras coordenadas se mantiene tras el redondeo, pues el error resultante es entero de valor absoluto menor que $4/8$. Si no hay igualdad real, tomando M suficientemente grande sus imágenes enteras quedan separadas por más de K y en el orden debido, por finitud. La inyectividad sobre las marcas es también inmediata para M grande.

Así se puede reproducir cualquier exploración finita de sitios, incluyendo los vacíos observados en fibras de las que se conserve algún sitio de referencia. Basta conservar las marcas testigo de los ocupados y tomar K que cubra las distancias a las referencias. En la parte finita no se generan sitios que no estuvieran en el conjunto entero de G y el redondeo no crea nuevas coincidencias a las distancias consideradas.

## 5. Barrera precisa

Las marcas distinguidas no son una muestra uniforme entre todas las marcas generadas. Cada sitio ocupado que se exige a posteriori puede costar dos marcas nuevas. Ni la enumeración ni el transporte finito aseguran que una proporción positiva de todas las parejas sirva como pareja distinguida en un conjunto finito con diámetro comparable al cuadrado de su tamaño. Tampoco se construye una medida uniforme sobre las fibras de la realización, que son numerables. Una prueba que utilice la densidad global de parejas, o su reutilización al cubrir muchas fibras con las mismas pocas marcas, no queda descartada. Lo que falla es buscar una incompatibilidad sólo entre las identidades exactas en torno a una colección fijada de parejas y los entornos locales de Bernoulli de coste finito.
