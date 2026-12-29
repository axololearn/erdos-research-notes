# Coronas, segundo término y control finito

29 de diciembre de 2026 UTC. Examiné [coronas](810/coronas.md), en particular §§4–5 y [annuli.py](../experiments/810/annuli.py). No encuentro una objeción invalidante. El dictamen no establece prioridad.

## Paso al lema de eliminación

Escribiendo $C=2\sqrt{\log(4/3)}$ y $u=L+\tfrac12\log L-K$, se tiene $u>0$ para L grande y $\log N=u^2/C^2+o(1)$ tras redondear N hacia abajo. Por tanto
$$
 \frac{(\log N)^{1/4}e^{-C\sqrt{\log N}}}{\epsilon}
     =(1+o(1))\sqrt{u/C}\,e^{K-\frac12\log L}
       \to e^K/\sqrt C .
$$
La constante implícita de la cota inferior de aristas en la construcción de tres partes es absoluta e independiente de K. Se puede elegir K para que el límite, multiplicado por ella, supere estrictamente tres, y sólo después tomar $\epsilon$ pequeño. No se usa un límite superior para la densidad ni una inversa monótona de la cota asintótica.

En el grafo de tres partes cada triángulo tiene una arista entre las partes originales y un vértice de color. Si ese color no fuese el asignado a la arista, sus dos incidencias con los extremos provendrían de dos aristas distintas del mismo emparejamiento y la arista original sería una cruzada presente. Es imposible. Cada arista del grafo ampliado está, por tanto, en exactamente un triángulo. El número de triángulos excede $\epsilon N^2$ y es estrictamente menor que $N^2$. Destruirlos exige al menos una arista de cada uno, todas distintas.

En la ampliación por b copias independientes toda terna triangular se proyecta a un triángulo, porque no hay aristas dentro de una fibra. El número se multiplica por $b^3$ y cada arista pasa a estar en exactamente b triángulos. La cota de borrado es por tanto estrictamente mayor que $\epsilon (bN)^2$, mientras el número de triángulos sigue siendo menor que $(bN)^3/N$. Esto descarta ya $\delta=1/N$ y todos los valores mayores, incluso bajo el convenio de exigir órdenes arbitrariamente grandes. El supremo es a lo sumo $1/N$. Al expandir $u^2=C^2\log N+o(1)$, la parte principal es $L^2+L\log L$ y la resta $2KL$ se absorbe en $O(L)$. El coeficiente y el sentido de la desigualdad son correctos.

## Ensayo independiente

El programa genera una vez cada recta vectorial mediante el índice de la primera coordenada no nula y su normalización a uno. La función ind sustrae el múltiplo del generador que anula esa coordenada y borra la coordenada anulada, de modo que representa el cociente. Las condiciones de radio y anchura aseguran inyectividad de la corona y que ningún índice corto no nulo se reduzca al cero. No se pide que todos los vectores cortos sean distintos módulo p, pues la cuenta los suma con su multiplicidad. El color es la diferencia entera y su clase es la diferencia de las clases. El conjunto de esquinas incluye todas las aristas geométricas. Al verificar una pareja de clases concreta, las dos hipotéticas aristas cruzadas tienen esas mismas clases, por lo que es lícito comprobar su ausencia en el conjunto global.

Corrí el verificador con Python sin optimización y comprobé que con optimización se detiene. Hice otro recuento que no recorre cocientes. Agrupé las aristas posibles por diferencia entera, excluí las direcciones generadas por algún vector corto y para cada pareja del mismo color tomé la única recta generada por la diferencia de sus orígenes. En esa recta coinciden las clases de ambos orígenes y de ambos destinos, y en ninguna otra. En las direcciones no excluidas comprobé directamente que las dos diferencias cruzadas quedan fuera de la corona. Para hallar el tamaño máximo, a cada arista le sumé las de su color cuyas diferencias de origen generaban la misma dirección admisible. Las dos ejecuciones coincidieron en las cinco filas.

| p | Radio al cuadrado | Anchura | Puntos | Aristas posibles | Rectas excluidas | Incidencias | Pares | Máximo |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 11 | 19 | 2 | 108 | 840 | 37 | 80640 | 1536 | 2 |
| 13 | 28 | 2 | 104 | 96 | 37 | 14016 | 48 | 2 |
| 17 | 43 | 3 | 192 | 960 | 73 | 224640 | 1920 | 2 |
| 19 | 71 | 4 | 216 | 1296 | 109 | 352512 | 2112 | 2 |
| 23 | 91 | 6 | 504 | 7152 | 193 | 2574720 | 28128 | 3 |

La comprobación no impone la capacidad n ni estima el volumen asintótico, de acuerdo con lo declarado. La condición de rechazo de rectas basta para la prueba geométrica por $\|v\|^2>4w$ y $|2v\cdot z|\le2w$.
