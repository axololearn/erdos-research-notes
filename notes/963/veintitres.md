# Umbral exacto de siete puntos afínmente disociados

30 de diciembre UTC. [Antecedentes](retorno.md). Considero la variante intermedia del 963 en que se requieren sumas distintas sólo dentro de cada cardinalidad. En un conjunto de tamaño m basta pedirlo para talla $\lfloor m/2\rfloor$, por complementos y relleno.

**Propuesta.** De cualesquiera 23 reales distintos se pueden extraer siete con las 35 sumas de tres distintas. La progresión de longitud 22 no los tiene. Por la primera cifra binaria variable la cota resultante para tamaño de un conjunto sin $d+1$ afínmente disociados es $22\cdot2^{d-6}$ para todo $d\ge6$, donde la duplicación desde el umbral de 14 daba $26\cdot2^{d-6}$. Esto no basta para la disociación ordinaria.

## 1. Dos cortes

Como en [siete](siete.md) podemos proyectar a enteros conservando relaciones y distinción. Para el primer corte dividir según paridad, tras trasladar y dividir por el máximo común divisor de las diferencias. A un conjunto afínmente disociado en una parte se puede añadir un punto de la otra porque cualquier relación equilibrada con ese punto daría paridad imposible. Por tanto si no hay siete, ambas partes carecen de seis. Por los umbrales afines citados en siete, la mayor A tiene tamaño 12 o 13. Si es 13, es una progresión por el cálculo de siete §4. La menor B tiene $k=23-|A|$ puntos.

Cuando A tiene doce, hacer sólo en A el mismo corte de paridad, conservando como restricciones necesarias las siguientes.

* Las dos partes tienen a lo sumo siete puntos y ninguna contiene cinco afínmente disociados. Sus tamaños, poniendo primero la parte cuyo mínimo es menor, son $p,12-p$ con $5\le p\le7$.
* En cada reparto de seis puntos en que hay al menos dos de cada parte debe haber una igualdad de dos sumas disjuntas de pares o de ternas. Sólo se permiten igualdades con soporte par en cada parte.

[doce.cpp](../../experiments/963/doce.cpp) enumera los conos que satisfacen estas restricciones por el algoritmo de [siete §4](siete.md). Se traslada a cero el menor punto. Se usan las brechas sucesivas de cada parte y el mínimo de la segunda parte como coordenadas no negativas, todas estrictamente positivas en el punto buscado. Los rayos iniciales son sus vectores unitarios, escritos en las coordenadas originales. Para cada cinco en una parte las colisiones posibles se reducen a las de extremos con interiores de cuatro puntos. Los otros repartos se prueban con los dos tamaños de sumas canceladas y el filtro de paridad. Las cláusulas que no se comprueban no se necesitan. Los productos de dos coordenadas se hacen en 64 bits y se verifica el límite antes de reducir.

Se visitan respectivamente 26768, 215600 y 23602 nodos y se recogen 21906 hojas con repeticiones. Cada hoja tiene uno o dos rayos. Se suprimen coincidencias forzadas entre las partes. Una hoja de un rayo da directamente una lista fija, salvo escala. Una de dos da doce pares de enteros, las filas de esos rayos. Cada A que cubre se obtiene proyectando esos doce pares por una forma racional. En efecto los coeficientes para un punto entero se pueden tomar racionales resolviendo en los rayos independientes.

El [control posterior](../../experiments/963/veintitres.py) normaliza las figuras planas por transformaciones afines racionales invertibles. La operación norm considera ternas de origen y direcciones, aplica la adjunta de la matriz de las direcciones si son independientes, traslada y simplifica. Salen sólo dos figuras, en las cajas de dimensiones $1\times5$ y $3\times3$. Ambas son invariantes por cada reflexión axial y tienen diferencias $(1,0),(0,1)$. Por tanto, salvo traslación y escala, se usan formas $ui+vj$ con u,v positivos coprimos. Un coeficiente cero daría coincidencias. Se permiten incluso direcciones que no correspondían al cono original.

## 2. Dos reglas por cada pareja

En ambos casos escribimos A normalizada en enteros con mcd de diferencias uno y aplicamos la misma transformación a B. Cualquier diferencia de un punto de B y otro de A tiene valoración dos-ádica estrictamente negativa. En efecto la diferencia original era impar y el factor por el que se dividió es el mcd positivo de las diferencias originales de A, par, salvo signo. En particular si el doble de cualquier punto de B es entero, es impar.

Para cada quíntupla afínmente disociada G de A sean $D_G$ las diferencias positivas de dos sumas de pares de G y $S_G$ las formas ternarias de suma de coeficientes dos en G. Las primeras incluyen las distancias entre dos puntos por relleno. Las segundas son sumas de dos o bien $\sum G-2a-b$ con a,b distintos en G. Para cualquier pareja $x<y$ de B se requiere
$$
                y-x\in D_G\qquad\text{o}\qquad x+y\in S_G .
$$
En efecto al reunir G con la pareja, la relación equilibrada debe usar a ambos por la paridad original. Los signos opuestos dan la primera regla y los iguales la segunda.

Sean $D=\bigcap D_G$, $S=\bigcap S_G$. Para los casos no cubiertos por una sola regla común construimos la tabla
$$
 T(z)=\{d\in(\bigcup D_G)\setminus D:
               z+d\in (\bigcap_{G:d\notin D_G}S_G)\setminus S\}.
$$
Así $y-x\in D$ o $x+y\in S$ o $y-x\in T(2x)$. Esta última posibilidad obliga a que $2x$ sea entero y por ello impar. Para el mínimo x de B debe haber al menos $k-1$ vecinos a su derecha, en particular
$$
                 k-1\le |D|+|S|+\max_{z\text{ impar}}|T(z)|.
$$

## 3. Direcciones genéricas

En una caja de anchos X,Y, considerar por separado las direcciones con $u\le8Y$ y $v\le8X$. En las restantes no se anula ninguna forma no idénticamente nula en u,v de coeficientes acotados en valor absoluto por $8X,8Y$ respectivamente, por coprimalidad.

Dentro de las restantes se divide por todos los cocientes con numerador de 1 a $2Y$ y denominador de 1 a $2X$. En cada intervalo abierto las formas que dan las diferencias positivas se identifican sin ambigüedad, pues la diferencia de dos sumas de dos tiene coeficientes de valor absoluto a lo sumo $2X,2Y$. Tampoco varía la lista de quíntuplas admisibles. Todo lo que falta para evaluar el lado derecho de la última desigualdad de §2 son igualdades y paridades. Las igualdades, incluidas las que agrupan las claves $z=s-d$ de la tabla, se comparan entre expresiones de a lo sumo ocho términos con signo en cada lado. Cada comparación está equilibrada. De ahí las cotas $8X,8Y$ para los coeficientes de la diferencia resultante. Las paridades sólo requieren las de u,v.

Para cada intervalo y cada una de las tres paridades no nulas se elige un representante, comprobando que aun tras simplificarlo cumple la exclusión inicial. El divisor común es impar, así que no altera las paridades. En los 120 ensayos el lado derecho es menor que diez. Quedan sólo las direcciones separadas al principio del apartado y las listas fijas.

## 4. Cierre en las listas fijas

Tras retirar repeticiones quedan 396 listas, incluida la de trece puntos. Si $|D|+|S|<k-1$ entonces el mínimo x de B debe cumplir $T(2x)\ne\varnothing$. En cada caso restante el control verifica
$$
            k=11,\quad D=\{1,2,\dots,8,10\},\qquad S=\{s\},\quad s\text{ impar}.
$$
Si el mínimo no utiliza la tabla debe realizar todas las diferencias de D para alcanzar diez vecinos. En particular $x+1,x+10$ pertenecen a B. Su diferencia nueve no está en D y su suma $2x+11$ no puede ser el entero impar s, pues ello haría $2x$ entero par. Por tanto $T(2x+2)$ no está vacío. Se han reducido las claves posibles $z=2x$ a la tabla y sus traslaciones en −2, filtradas por imparidad.

Ahora basta elegir $k-1$ distancias distintas y positivas en
$$
                  D\ \cup\ (S-z)\ \cup\ T(z).
$$
Se exige compatibilidad entre los restantes vecinos por las tres reglas de §2. Para cada una de las 183 elecciones que quedan, contando repeticiones entre listas, el control encuentra directamente un septeto con todas las sumas de tres distintas. Para ello prueba repartos entre dos y cinco puntos de A, trabajando al doble de escala en enteros. Finalmente comprueba la falta de tal septeto en los 22 enteros consecutivos.

Desde la carpeta del problema en experiments, con aserciones activas, se reproduce con

~~~sh
c++ -std=c++20 -O3 doce.cpp -o ./doce
./doce | python3 veintitres.py
~~~

La prueba es computacional. No se ha dado una comprobación por núcleo formal de los dos programas.
