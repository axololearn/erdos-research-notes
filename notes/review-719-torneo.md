# 719 · Lectura de prioridad, 30 de diciembre de 2026 UTC

En §1 la maximalidad basta para que toda fila exterior tenga al menos una base y dos bases distintas de una misma fila exterior tienen propietarios distintos. Si se eximieran dos que agotan sus bases, formarían arista en Q. Tres exentas son imposibles incluso en una fila de M. Los vecinos de f usan puntos nuevos distintos, pues dos con el mismo punto tendrían la misma unión con f y ya no serían las dos únicas bases. Esto es esencial para la independencia condicional.

En §3 se puede fijar primero el torneo sobre f y después en cada vecino el arco de su punto nuevo a uno elegido de los tres puntos comunes, que hace de fuente tras el cambio. Con eso se decide cada inversión local. Las dos orientaciones restantes de cada vecino son frescas, incluso si varios vecinos usan el mismo punto fuente. Uno de los cuatro resultados completa el triángulo cíclico. No se necesita un único corte global para esta independencia. Sí se puede aplicar un único corte si tres marcas comparten un punto en una fila, y entonces tres ciclos sobre cuatro vértices exigirían que la dirección en el vértice común difiera para cada una de tres parejas, imposible.

En §4 el término de d en W₄ usa $(5/108)(216/215)=2/43$. Tras sumar sobre ambas puntas de cada arista, las pérdidas son $4e/43$ y $e/16$. Resultan ambos umbrales. Si se fija de antemano un orden por bloques, basta ademá́s que no haya vecinos anteriores marcados, de probabilidad condicional $(1-p)^h$. La dependencia de las prioridades dentro de cada arista no afecta a la esperanza total. Sin objeciones invalidantes.

## Adenda sobre P719Priority

Las tres fórmulas de mark equivalen a la paridad pedida en los recorridos xzywx, xyzwx y xywzx. Se invierten dos arcos en el primero, uno en el segundo y dos en el tercero respecto de los bits de la definición. cap sólo necesita la primera paridad en cada cuaterna con xy común. unique usa los cuatro datos xy,xz,yz,xw y la existencia de la solución en los otros dos arcos. four y five reproducen las sumas y costes de prioridad §4 con grados y minorantes dados. Sin objeciones al alcance de lean2.md por lectura.
