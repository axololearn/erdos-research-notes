# Recuento independiente de las tres franjas

Programé [bandas_ind.py](../experiments/357/bandas_ind.py) tras leer cruces.md, sin consultar el código del autor. Para cada par de franjas se recorren las longitudes de la primera y se resuelve por división con resto la única posible longitud de la segunda. Las sumas se calculan de nuevo con rebanadas de las listas completas. Exigir un crédito estrictamente mayor que $25j/2$ equivale a negar el prefijo garantizado de longitud j. El control local previo conserva cada condición pues en las longitudes relacionadas la traslación añade la misma cantidad. Ejecuté con Python 3 y optimización -O, obteniendo sucesivamente 1, 80, 310, 992, 538, 574, 120, 29 y 0.

## Paso global

Las franjas son semiabiertas. En un prefijo acabado en S, cruzar por primera vez $12n$ usa al menos dos términos. En el segundo caso $V\ge16n$ usa al menos tres. Al quitar el primero quedan al menos otros dos mayores y una suma menor que $12n$, luego ese primero es menor que $6n$. Esto da $V<18n$ y garantiza tanto el término precedente como la cota estricta de $24n$ al añadirlo. En el primer caso el cruce posterior de $16n$ tiene antecesor menor que $16n$ y añade menos de $8n$. Los dos sufijos de cada tipo son distintos por longitud y sus últimas posiciones son anteriores a las de las parejas en L o B. Estas parejas son consecutivas en toda A por ordenación de las franjas.

La capacidad de M es $4n$ y la de W y U combinadas es $16n$. Al pasar a $3|A|$ queda añadir $2m+u+b+l+w$ salvo las pérdidas de frontera. Las parejas de L y los términos en W consumen valores distintos en $[16n,18n)$, por lo que $l+w\le 2n+1$. Esto da (1). Cada grupo aporta al menos $-1$ al coste incluso si B está vacío, pues sus parejas no pueden coincidir con seleccionados de U. Cada segmento contiguo del prefijo comprobado sigue siendo un segmento global en cada lista por el orden creciente. Al perder hasta siete grupos finales se paga como máximo $7(1+3/2)=35/2$. El resultado es $3|A|\le34.5n+O(\sqrt n)$ y por el redondeo se obtiene $23/48$ en la escala general. No encuentro defecto.

## Prolongación

Probé además el umbral $17/11$ hasta once grupos con el mismo algoritmo, cambiando la desigualdad del crédito a $11\cdot\text{crédito}>137j$. Con la orden original el programa ejecuta ahora ambas pruebas. La segunda dio 1, 80, 1224, 1977, 4151, 1869, 1897, 395, 195, 18, 4 y 0. Por el mismo paso global permite $(36-17/11)/72=379/792$.
