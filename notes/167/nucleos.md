# Censo restringido hasta diez vértices

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md) y [reducción](pares.md). Llamaremos admisible para esta búsqueda a un grafo simple conexo con alguna arista tal que

1. cada arista pertenece a por lo menos dos triángulos,
2. para cada par de aristas hay un empaquetamiento máximo de triángulos que evita ambas.

**Resultado computacional.** En órdenes de 4 a 10, todos los admisibles satisfacen $\tau\le2\nu-1$, salvo $K_5$ y dos copias de $K_5$ que comparten sólo un vértice. En los admisibles sin $K_5$ se cumple además $\tau\le2\nu-2$.

En particular, usando la desigualdad ya verificada [hasta doce vértices](https://erdosproblemaday.com/submission/b9d16o), todo caso de igualdad hasta diez vértices es descompuesto en el sentido de [pares](pares.md). En efecto, el mínimo subgrafo de igualdad no descompuesto tendría las dos propiedades enumeradas. Es conexo porque los dos parámetros son aditivos en componentes y cada componente tendría igualdad, permitiendo eliminar todas menos una sin perder el fallo de la descomposición. Se pueden omitir aislados, y la primera propiedad exige grado mínimo tres en los restantes. Los dos grafos excepcionales obtenidos están descompuestos. La caracterización hasta once se [anunció previamente](https://erdosproblemaday.com/submission/356dmt). El cálculo hasta nueve de la caracterización general ya consta en [la lectura de Fuentes](https://erdosproblemaday.com/submission/8wxadt).

## Reproducción

Usé [nucleos.cpp](../../experiments/167/nucleos.cpp) con nauty 2.8.9 y conservé [la salida](../../experiments/167/nucleos.txt). Para cada orden se ejecuta primero la prueba general con h igual a uno y después la versión sin $K_5$ con h igual a dos. Se puede cambiar la ruta de geng si ya está instalado.

~~~sh
mkdir -p work/167
c++ -std=c++17 -O3 experiments/167/nucleos.cpp -o work/167/cores
for n in 4 5 6 7 8 9 10
do
  work/nauty2_8_9/geng -qcd3 "$n" | work/167/cores 1 all
  work/nauty2_8_9/geng -qcd3 "$n" | work/167/cores 2
done
~~~

El generador externo da un representante graph6 por grafo conexo no etiquetado de grado mínimo tres. La arista ij con $i>j$ se codifica en el bit $i(i-1)/2+j$, de 0 a 44. Se rechazan aristas con menos de dos vecinos comunes y en la segunda prueba aquellas con un triángulo entre sus vecinos comunes, equivalente a tener un $K_5$.

Para comprobar $\tau+h\le2\nu$ se empieza con un empaquetamiento voraz y una cubierta de tamaño a lo sumo la mitad de las aristas redondeada hacia abajo, por un corte aleatorio. Si no basta se prueban todos los cortes fijando el último vértice en un lado. Sólo cuando estas pruebas no bastan se pregunta si se puede incrementar en uno el tamaño del empaquetamiento. En pack elegir una arista aún disponible con la menor cantidad de triángulos y probar todos los que la usan, retirando sus tres aristas, y también la posibilidad de no usarla. Con menos de tres aristas por triángulo pedido es imposible. Así se sigue hasta certificar la cota deseada o alcanzar el máximo k.

En este último caso se pregunta si bastan $2k-h$ aristas para la cubierta. En cover toda cubierta debe usar alguna de las tres aristas de un triángulo elegido, y se prueban las tres posibilidades. Si no quedan triángulos ya se cubrió. Se poda cuando ni siquiera se pueden pagar los triángulos disjuntos del empaquetamiento voraz. Si la respuesta es negativa se exige la segunda propiedad de admisibilidad comprobando con pack la existencia de k triángulos disjuntos después de todas las eliminaciones de pares.

En el orden diez hay 5 203 110 candidatos de entrada y 209 840 sobreviven al primer filtro general, 70 556 en el cálculo sin $K_5$. Los únicos códigos impresos en toda la serie son D~{ y HQhTQj~. El primero es la clique de cinco y el segundo tiene cliques de cinco en $\{0,2,4,6,8\}$ y $\{1,3,5,7,8\}$ sin otras aristas. Las dos permiten evitar cualquier pareja. Aun si son dos aristas opuestas ab y cd dentro de una misma clique, con el quinto vértice e bastan ace y bde.
