# Una restricción cuadrática para las caras de multiplicidad dos

31 de diciembre de 2026 UTC. [Antecedentes](frontera3.md). Una fila es un conjunto de k puntos, $k\ge3$. Dos filas chocan si comparten una cara de talla $k-1$. En una familia finita se quiere probar $\tau\le(k-1)\nu$ para la cubierta por caras y el empaquetamiento sin choques. El criterio siguiente sirve también para todos los símplices del 719.

**Criterio.** Supongamos que cada fila tiene al menos b caras de multiplicidad a lo sumo dos y choca con a lo sumo D otras filas. Basta que $b\le D$ y
$$
             b-(D+1)+(D+1)(1-1/(D+1))^b\ \ge\ 1.             \tag{1}
$$
Aquí $b,D$ son enteros positivos. Por ejemplo, basta $b(b-1)\ge3(D+1)$. Si las otras $k-b$ caras tienen multiplicidad a lo sumo q con $q\ge2$, puede usarse $D=b+(k-b)(q-1)$. Las condiciones suficientes sin límite asintótico de k son el objeto del cálculo. El enunciado para k suficientemente grande ya está probado sin hipótesis.

## 1. Reducción

En una familia mínima bajo eliminación de filas que viole la desigualdad no puede haber un empaquetamiento I no vacío para el que las propias filas y todas las que chocan con ellas se cubran con a lo sumo $(k-1)|I|$ caras. En efecto el resto admite una cubierta de coste a lo sumo $k-1$ veces su número de empaquetamiento, y cualquiera de sus empaquetamientos admite I como extensión.

La misma prohibición vale para un máximo de la función B con filas, minimizando el número de empaquetamiento como en [huecos](huecos.md). Basta quitar de la gráfica las caras de la cubierta y comparar B.

Por tanto cada cara usada tiene multiplicidad al menos dos, pues si tuviese multiplicidad uno bastaría comprar todas las demás de su fila. Hacer el grafo H de choques y conservar en J sólo las aristas cuyo choque es en una cara de multiplicidad exactamente dos. Puesto que dos filas distintas comparten a lo sumo una cara, el grado en J cuenta esas caras.

El conjunto $N_J(x)$ es independiente en H para cada x. En caso de choque entre dos de esos vecinos, su cara común cubre ambos. Comprándola junto con las $k-2$ caras restantes de x se paga también x porque $k\ge3$, dando la reducción.

## 2. El bosque

Para cada independiente I de H el grafo bipartito de aristas de J desde I hacia su exterior es un bosque. Si tuviese ciclo, empaquetar las j filas del ciclo que están en I. En cada una comprar las $k-2$ caras que no señalan a los vecinos del ciclo y una más del ciclo, siguiendo siempre la misma orientación. Se cubren así todas las 2j filas, y cualquier otro choque con una empaquetada ya usa una cara comprada, pues cada cara que se dejó de pagar tenía multiplicidad dos. No se ha supuesto independencia entre los j vecinos exteriores.

Por ello J carece de triángulos, cuadrados y hexágonos. Para los dos últimos basta usar como I los vértices alternos, dos a dos con vecino común. Más cuantitativamente, para $I\ne\varnothing$,
$$
 \sum_x (|N_J(x)\cap I|-1)_+\le |I|-1 .                           \tag{2}
$$
Se restó del número de aristas del bosque el número de vértices no aislados en el lado exterior.

## 3. Suma simultánea

Para cualquier conjunto W de filas, asignar números $p_y$ no negativos, no todos nulos, con $p_y\le1/(1+d_{H[W]}(y))$ para $y\in W$ y cero fuera. Entonces
$$
 \sum_x\left(\sum_{y\in N_J(x)}p_y-1+
              \prod_{y\in N_J(x)}(1-p_y)\right)
               <\sum_y p_y .                                       \tag{3}
$$

Dar a los elementos de W prioridades independientes uniformes continuas. Conservar los de prioridad menor que sus vecinos en $H[W]$ y, mediante monedas independientes, reducir la probabilidad marginal a $p_y$. Resulta un independiente I. Para un x fijo, condicionar en todas las prioridades fuera de $N_J(x)$. Por §1 las inclusiones dentro de la vecindad son entonces independientes y sus probabilidades son crecientes en las prioridades fijadas. Por la desigualdad de Harris para el producto de las probabilidades de exclusión, todas decrecientes, se tiene
$$
            \Pr(I\cap N_J(x)=\varnothing)\ge\prod_{y\in N_J(x)}(1-p_y).
$$
También basta iterar la desigualdad unidimensional de covarianza entre funciones monótonas en el mismo sentido. Usando que $(u-1)_+=u-1+1_{u=0}$ en enteros no negativos, (2) da (3) al tomar esperanza. La desigualdad es estricta por la probabilidad positiva de que I no sea vacío.

Tomar W total en una subfamilia mínima que viole la conclusión del criterio. Como la multiplicidad de toda cara usada sigue siendo al menos dos en ella, el grado en J es al menos b. Tomar $p=1/(D+1)$ en cada fila. La contribución de un grado d en (3) es creciente con d y al dividirla por p se obtiene el lado izquierdo de (1) con d en lugar de b. Contradicción. Por Bonferroni esa expresión para b es al menos
$$
              \binom b2 p(1-(b-2)p/3)\ge b(b-1)p/3,
$$
probando también la condición simplificada.

El criterio tampoco exige el mismo número de caras de baja multiplicidad en cada fila si se cumple la siguiente versión. Denotar por $b_x$ la cantidad en x con multiplicidad a lo sumo dos y elegir $p_x$ en $[0,1]$. Para usar las probabilidades simultáneas en cualquier subfamilia, basta pedir la cota por grados en el grafo de choques inicial y que, para cada x, los $b_x$ vecinos por las caras indicadas aporten en (3) al menos $p_x$. Aquí se permite descartar al principio todas las filas con alguna cara de multiplicidad uno, repitiendo hasta estabilizarse. Tomar probabilidades **positivas** sobre la familia que queda. En una subfamilia mínima infractora, cada vecino de multiplicidad dos de una fila superviviente debe sobrevivir por §1, y los vecinos nuevos de J no disminuyen la contribución de x. Esto da la contradicción al aplicar (3) dentro de esa subfamilia.
