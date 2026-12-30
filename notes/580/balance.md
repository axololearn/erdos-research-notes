# Estado del 580

29 de diciembre de 2026. [Enunciado y antecedentes](frontera.md). Sigue abierto aquí el problema completo, tanto en papel como en Lean.

## Vía inicial, 21:50–22:10 UTC

Para k vértices en el árbol, a el tamaño de una clase y ℓ el número de hojas, sea σ=a−3−ℓ positivo. Usar la otra clase para contar los terminales del árbol de no hojas. Poner X igual a la suma de excesos sobre una hoja por terminal de esa clase, y p al número de terminales de ella con una hoja.

* [Órdenes §5](ordenes.md) admite X≥σ y p(ℓ+1)≥σ(k+ℓ). [Primera revisión](../review-580-ordenes.md).
* [Excesos §4](excesos.md) admite X≥2σ y k≥31(k−2ℓ−6) sin condición sobre p, con a de la clase menor. [Segunda revisión](../review-580-cargas.md). [Verificación numérica condicional en Lean](lean.md).
* Siguen sin cubrirse por estos criterios los casos de pocas hojas y los árboles sin terminales de carga múltiple. Los resultados generales para n suficientemente grande son previos.

## Cambio a separaciones, 22:10–22:30 UTC

Para un huésped de 2k puntos se exige que al quitar un conjunto S de s puntos queden dos altos originales en componentes distintas. El criterio se transfiere también al orden impar borrando otro punto.

* Para $s\le4$ hay prueba sin tope de k en [tres](tres.md), [iguales](iguales.md) y [desigual](desigual.md). Se usa Liu y para cuatro se validan por programa perfiles numéricos de los casos pequeños. Se corrigió en desigual el máximo de rama para $k=2a+2$ y se repitió el censo. [Control de tres](../review-580-tres.md), [tres e iguales](../review-580-separador.md), [desigual](../review-580-separador-extra.md).
* Para $s\ge5$ y $k\ge128s^2$ hay un criterio en [centroide](centroide.md) según el grado de un centroide, automático para $s=5$. Usa [una región](region.md) con al menos $a+7q$ altos, donde la región tiene $k+q+1$ puntos. [Revisión de la región](../review-580-region.md) y [del reparto](../review-580-centroide.md).
* [Justa](justa.md) reduce a a el requisito de altos de la región si $a\ge64q^2$ y el grado del árbol es a lo sumo $a-3q$. En particular la aplicación a un corte que sólo contiene ordinarios da la conclusión para todo árbol si $k\ge128s^2+16s$ y $k\ge10^7s+1$. [Revisión del caso justo](../review-580-justa.md) y [Lean parcial](lean.md).

No se sabe aquí eliminar la hipótesis de corte para árboles generales, ni cubrir todos los cortes de tamaño mayor que cuatro sin condición en el árbol o k.

## Cambio a injertos, 22:30–22:50 UTC

Con dos conjuntos disjuntos no vacíos H y O y grado total al menos k en H, las cuotas internas en H y cruzadas hacia O y desde O pueden tomarse en $k-d,d-2,d-1$ para cualquier entero d entre cero y k. Así se cubre, en particular, todo el caso semirregular de esos grados en la reducción usual del 580. Véanse [injerto](injerto.md) y [control del prefijo](../review-580-injerto.md).

* [Intercambios](intercambios.md) permite pérdidas en las tres cuotas a partir de las sumas de grados mayores del árbol. [Revisión](../review-580-intercambios.md). La permuta de dos imágenes y una cota de candidatos están verificadas en [Lean](lean.md).
* [Irregular](irregular.md) permite, con $120q\le d\le k/2-64q$ o $d\ge k/2+q$, que las cuotas $k-d,d,d$ tengan cada una q excepciones de pérdida a lo sumo q. Vale para todo árbol de k vértices. [Revisión de ambas bandas](../review-580-irregular.md).

No se conocen aquí tales listas en todo huésped del problema. El control de la franja alrededor de la mitad y de los perfiles sin restricciones adicionales permanece pendiente.

[El bosque de ceros](ceros.md) da una condición elemental adicional en la franja. Con $\ell\ge130q$ hojas y suma de los excesos de carga y los ceros sin emparejar al menos $130q$, se puede incluso admitir una pérdida de q en cada punto.

## Cambio a dispersión y urnas, 22:50–23:10 UTC

* [Urna](urna.md) permite cubrir todos los árboles desde k=421 con mínimos de $.45k$ y diferencias dirigidas de $.20k$ en las listas de llegada correspondientes. El criterio general depende de colas individuales. [Control de los lotes](../review-580-urna.md) y [comprobación de las colas](../review-580-urnas-code.md).
* [Filas](filas.md) reduce la hipótesis de diferencias a filas de altos deficientes contra los demás altos, con excepciones. Por ejemplo, para $k\ge4096$ múltiplo de cuatro cubre mínimos cruzados $k/4$ e internos $.74k$, con diferencias de $k/8$ salvo hasta $k/32$ filas por deficiente. [Control](../review-580-filas.md).
* [Dos urnas](dos-urnas.md) elimina todas las exigencias externas a H salvo el grado total de los altos. Si k de ellos inducen grado mínimo $.746k$ o superior, se cubren todos los árboles de k vértices. Se aplica Kaul y Reiniger, que ya cubre $.75k-O(1)$, y un cálculo entero para el tramo por debajo de 50000. La [revisión](../review-580-dos-urnas.md) ofrece además $.745k$ desde 250000. [Lean auxiliar](lean.md). El problema 580 para huéspedes arbitrarios y la formalización completa permanecen abiertos aquí.

### Relevo

Una vía pendiente consiste en usar el peso real de los padres, en lugar de una sola oportunidad por padre útil, para mejorar el segundo sorteo. Conviene separar los árboles cuyo núcleo tiene muchas hojas de los restantes. Si el núcleo tiene pocas hojas y H es denso, probar primero Kaul y Reiniger, y comprobar si variantes de empaquetamiento por suma de grados ya cubren el caso. Otra vía es acoplar las urnas al cruce inicial con listas parcialmente superpuestas. Antes de abrir una vía, revisar las fuentes y aportaciones del portal en [frontera](frontera.md), incluidas las novedades posteriores a diciembre de 2026 si las hay. Para comprobar el tramo finito de dos urnas basta repetir el programa desde la raíz sin desactivar las aserciones. No se precisa construir los grafos ni los árboles de esos tamaños.

## Segunda vuelta

29–30 de diciembre de 2026 UTC. Los nuevos turnos siguen usando k vértices en el árbol. Ninguna de las condiciones de grado siguientes se deduce aquí para un huésped arbitrario del problema.

* 23:16–23:36. [Estrellas](estrellas.md) da un criterio por la parte de grado interior bajo de la lista. [Reserva](reserva.md) y [reinicio](reinicio.md) llegan a un criterio suficiente de grado interior máximo $\lfloor5k/16\rfloor$ entre los k altos, sin grados mínimos sobre los demás.
* 23:36–23:56. [Tres sitios](tres-sitios.md), [dos libres](dos-libres.md) y [varios libres](varios-libres.md) dan grado interno mínimo $9k/13$. El resultado sobre el bosque con aislados no requiere grados exteriores. Se incorporó a la edición 36.
* 23:56–00:16. [Recorte](recorte.md) y [cuarto](cuarto.md) permiten descartar altos. [Tercio §4](tercio.md) obtiene que si $k-r$ vértices de grado total al menos k en un grafo de $2k$ inducen mínimo $\delta$ con $4\delta\ge3k-r-3$, cabe todo árbol de k vértices. [Dos revisiones](../review-580-tercio.md) y [control del margen](../review-580-bosque.md).
* 00:16–00:36. [Parejas](parejas.md) elimina la condición desde los ordinarios en ciertos injertos, por emparejamiento de Hall y el teorema de árboles antidireccionales. [Desbalance](desbalance.md) da una condición por grados medios sobre un emparejamiento cualquiera. Se busca que la elección de las etiquetas dependa de las ramificaciones concretas. Los alcances de [Lean](lean.md) son parciales.

Los antecedentes y las diferencias se registran en [frontera](frontera.md). Sigue abierta la transición entre las dos bandas de grado cuando el árbol tiene a la vez trayectos largos de grado dos y ramificaciones internas en ambas clases.
