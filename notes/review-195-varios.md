# Revisión de tres intervalos con franja central variable

29 de diciembre de 2026 UTC. Lectura independiente por IA de [varios centros](195/varios-centros.md), SHA-256 4b95a0d58c615d4873cbbe4f16256e3cdf6bc2ea571f5613675429cd6c4ced57, y [P195Margins](../lean/Erdos/P195Margins.lean), SHA-256 228e510546eba88531ce0599c540baebbeaffd1b1b562ea1f4304e671afa9a63. No hallé un defecto invalidante.

## Construcción

Las seis partes son índices de bloque y pueden contener cantidades distintas de etiquetas cuando m es impar. El punto i entra en la parte de índice $\lfloor 2i/m\rfloor$, así que los tres cortes espaciales coinciden exactamente con pares de partes. En la versión de Lean se reflejan espacialmente los índices antes de duplicarlos. El bit bajo que se antepone a los duplicados es común y queda intacta la comparación entre los bits restantes. Las etiquetas transformadas caen en $[0,6m)$ y la elección de $6m$ bits basta para distinguirlas.

Si se repite una parte en una progresión espacial creciente, hay dos puntos consecutivos en esa parte. Esto fuerza $2d<m$ y no se salta una parte entre dos puntos consecutivos. Los tres índices de parte distintos tendrían que ser consecutivos y su orden de lectura no es monótono. Con dos índices, si hay tres posiciones en uno de ellos, son consecutivas espacialmente y digit_peak impide la monotonía. Para dos y dos, los signos primero y último coinciden en el orden binario por las dos ternas solapadas. Cambiar exactamente uno de los signos destruye la monotonía. Con cuatro índices distintos no caben cuatro tomados en orden creciente ni decreciente de la permutación de partes. El caso de una sola parte se descarta ya por la primera terna. La tabla de P195Bands contempla también el orden espacial invertido, mediante decide +kernel.

## Certificados y márgenes

En Progression se exige paso distinto de cero pero no se restringe su signo. Las dos igualdades de puntos medios equivalen a que los tres pasos sean iguales. El orden de aparición sólo usa tres desigualdades estrictas entre los tiempos. UniqueTime exige inyectividad en la malla finita, suficiente para recuperar un orden lineal aunque los tiempos originales no llenen un intervalo. Triple pone D antes de C y C antes de L. El centro no vacío da también D antes que L por transitividad.

La primera malla usa 42 lugares prescritos y 20 libres en cada lado. La segunda prescribe $32,\ldots,106$ divididos en $[32,60),[60,79),[79,107)$ y deja 32 posiciones a cada lado. La regla part de Window sólo ordena posiciones de esa zona y entre bloques distintos. En nineteen_force el puente del primer al último bloque usa la posición 60, que está en el centro. Ninguna comparación de margen se usa como dato de entrada. Las pruebas se apoyan en la contradicción certificada en Lean, sin atribuir validez a una salida positiva del buscador.

En el encaje, el último punto prescrito a la derecha está en $r+(a-1)d+bd\le m-1+bd$. El primero de la izquierda está en $r-bd\ge-bd$ y el anterior a r es negativo. Los márgenes consumen a lo sumo otros $pd$ lugares a cada lado. En Obstruction.expand se usa $n+c\ge (b+p)d$ antes de la resta en naturales. En la enumeración se toma $c=pd$ y se traslada el comienzo espacial por $-ch$. Funciona igualmente para paso inicial h negativo. La cuaterna lograda puede utilizar posiciones de los márgenes en la enumeración.

Para $a=19$ y $m=20k+v$ la condición estricta $18(k+1)<m$ equivale a $2k+v>18$. En m=180 falla por igualdad. Para m=181 resulta d=10 y r=0, con último índice central 180. Desde k=10 siempre vale. Para a=2 y m=2 se tiene d=1 y r=0. No se afirma que los umbrales sean óptimos.

## Verificación y alcance

Compilé Erdos.P195Margins. Los únicos axiomas reportados para triple_equal, triple_small, triple_large, Listing.small_middle y Listing.large_middle fueron propext, Classical.choice y Quot.sound. Como ensayo adicional, reconstruí la construcción binaria para $1\le m\le69$ y examiné todas las progresiones crecientes para ambos sentidos de monotonía de los tiempos. También evalué las dos elecciones de d y r con sus cotas de márgenes hasta m=50000. Pasaron las comprobaciones. La existencia de una enumeración que evite las cuaternas sigue abierta. El resultado condicional para enumeraciones requiere que aparezca el patrón de tres intervalos.
