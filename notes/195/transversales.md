# Una pérdida al levantar órdenes modulares

31 de diciembre de 2026 UTC. [Antecedentes](frontera3.md). Estudio de una construcción para la [pregunta 195](https://erdosproblemaday.com/problem/195). No excluye una solución que acepte progresiones en los cocientes.

## 1. Condición de dispersión

Dada una enumeración unilateral de los enteros, usar $P_m$ para el orden de primera aparición de los residuos módulo m. Definir

* $D_m$ como el número de clases omitidas entre los primeros m términos,
* $A_m$ como el tamaño máximo de una colección disjunta de progresiones aritméticas en orden en $P_m$, cada una de cuatro clases distintas y paso tomado módulo m.

Si $A_m=0$ para una sucesión no acotada de módulos se evita toda cuaterna en orden en los enteros. En efecto a partir de cierto módulo las etiquetas del prefijo hasta completar una cuaterna serían todas distintas en el cociente y quedarían como primeras apariciones.

Para todo entero positivo h se tiene
$$
              h\le 2D_{4h}+\tfrac32D_{16h}+A_{16h}+A_{32h}.    \tag{1}
$$

En particular si $A_m=o(m)$ en las potencias de dos,
$$
  \liminf_{n\to\infty}\frac1n\sum_{j=1}^n D_{2^j}/2^j\ge 1/32 .
$$
Se obtiene poniendo $h=2^i$ en (1), dividiendo por h y sumando. En cambio si $D_m=o(m)$ en esas potencias el mismo argumento da al menos $1/48$ para la media inferior de $A_m/m$.

## 2. Paso finito

**Lema.** Sea S una permutación de los 32 residuos. Extraer S' módulo 16 conservando sólo la primera aparición de cada residuo. Si S y S' evitan ambas las progresiones de cuatro residuos en orden en sus respectivos grupos, y los primeros cuatro términos de S son distintos módulo cuatro, entonces entre los primeros quince de S ya se repite alguna clase módulo 16. No se pueden sustituir quince por catorce.

Para la cota inferior, sirve
~~~
0 1 22 3 24 2 31 23 21 27 29 25 28 10 9 13 11 6 7 5 17 15 19 26 14 4 18 30 20 12 8 16
~~~

La prueba de la imposibilidad en quince usa el [recorrido finito](../../experiments/195/transversales.cpp) del §3. Restar el primer término y multiplicar por una unidad impar permite fijar las dos entradas iniciales en 0 y 1, o en 0 y 2. En efecto la diferencia no es múltiplo de cuatro y se puede invertir su parte impar módulo 32. Esto conserva todas las condiciones.

## 3. Recorrido y controles

~~~
c++ -std=c++17 -O3 experiments/195/transversales.cpp -o work/transversales
work/transversales
~~~

Se prueba primero el límite quince. Para cada palabra parcial W en uno de los dos módulos se mantiene para cada c una máscara de los d tales que existe una pareja a,b en ese orden en W con
$$
                 c=2b-a,\qquad d=3b-2a.
$$
Se puede colocar c si esa máscara no toca las etiquetas libres. En efecto, si toca una d libre, d es distinta de c y de las etiquetas ya puestas. Al completarse la permutación d será posterior y se produce una cuaterna. A la inversa, toda cuaterna se detecta al intentar colocar su penúltimo término. Pasos que produzcan repeticiones no pueden activar un rechazo, porque a y b ya se pusieron y c, d han de estar libres y son distintos por $b-a\ne0$.

Se exploran todas las etiquetas libres salvo la normalización, el test de las cuatro primeras y el de los primeros quince, o catorce en el control. La segunda palabra sólo cambia si llega un residuo nuevo módulo 16. En tal caso su longitud previa es 16 menos la cantidad de bits en avail. Al añadir b las entradas a producen c distintos dentro del mismo módulo y se guardan las máscaras antiguas antes de ampliarlas. Las etiquetas de ambos prefijos permanecen intactas bajo la llamada recursiva pues se escribe siempre al final. Así se recuperan las máscaras al retroceder. Los desplazamientos usan residuos no negativos menores que 32 y máscaras sin signo de 32 bits, con unsigned de al menos ese tamaño.

El primer recorrido imprime «15 0», seguido por las cuentas de prefijos desde la longitud 0 hasta la 32.
~~~
1 1 2 30 205 3214 36010 277528 1434352 4912116 11138238 17084293
18567880 14170558 7278136 2544972 4614598 6564995 6780951 5205659
3267022 1989255 1333186 832720 436869 281225 194652 90520 28443
15816 168 0 0
~~~
El segundo se detiene en la primera solución de catorce y muestra la palabra de §2.

## 4. Sumar las clases

En cada progresión r módulo h mirar la sublista con coordenadas $(x-r)/h$. Su orden de primeras apariciones módulo 32 es el de $P_{32h}$ restringido a la clase y transportado por estas coordenadas. Al conservar sólo las primeras apariciones módulo 16 se obtiene la misma restricción de $P_{16h}$. En particular se pierden a lo sumo $A_{32h}+A_{16h}$ clases por existencia de cuaternas ordenadas locales, pues al regresar por la aplicación afín se conservan las progresiones y las de distintas clases son disjuntas.

Según el lema, cada clase restante repite algún residuo módulo $4h$ entre sus primeras cuatro entradas o alguno módulo $16h$ entre sus primeras quince. En el primer caso, mirar las primeras $4h$ entradas globales. Si ya llegaron cuatro de la clase hay una repetición en ellas, si no falta al menos un residuo. Las repeticiones contadas con multiplicidad y las omisiones valen $D_{4h}$ cada una. En el segundo caso mirar las primeras $16h$ entradas globales. Si no hubo quince de la clase faltan **dos** residuos o más. El coste en clases es por tanto $D_{16h}+D_{16h}/2$. Esto demuestra (1).

## 5. Qué no se puede exigir a la repetición

Aunque se exija evitación en todos los cocientes diádicos hasta 32, una sola repetición en las primeras dieciséis entradas es posible con las primeras cuatro distintas módulo cuatro. Por ejemplo

~~~
0 13 15 6 3 5 9 19 17 27 14 7 18 20 10 28 8 30 24 12 26 22 16 2 4 11 23 31 1 25 21 29
~~~

La primera aparición de cada clase módulo ocho da $0,5,7,6,3,1,2,4$. Para verificar directamente ambas palabras de §§2 y 5 basta el siguiente código, que no usa las máscaras.

~~~python
from itertools import combinations
for index, s in enumerate((
    [0,1,22,3,24,2,31,23,21,27,29,25,28,10,9,13,11,6,7,5,17,15,19,26,14,4,18,30,20,12,8,16],
    [0,13,15,6,3,5,9,19,17,27,14,7,18,20,10,28,8,30,24,12,26,22,16,2,4,11,23,31,1,25,21,29])):
    for m in ((32,16) if index==0 else (32,16,8,4,2)):
        p = list(dict.fromkeys(x%m for x in s))
        print(m,len(p),sum((a+c-2*b)%m==(b+d-2*c)%m==0
                         for a,b,c,d in combinations(p,4)))
~~~

En todas las filas se obtiene m, m y cero. [Revisión](../review-195-dispersion.md).
