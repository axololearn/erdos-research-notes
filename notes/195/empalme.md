# Reducción a una familia de extensiones sobre dos semirrectas

29 de diciembre de 2026 UTC. Propuesta para [Erdős 195](https://erdosproblemaday.com/problem/195), a partir del [criterio de dos colas de Davis](https://github.com/1337isnot1337/solved-conjectures/blob/675654f67f240d08a3d9f348ec715cf3192c9b31/research/erdos-195-signed-monotone-progressions/SPLIT-TAILS.md) y la [recursión de Ho para los no negativos](https://arxiv.org/abs/2609.12780). Es una implicación suficiente. El [descenso posterior](descenso.md) demuestra que la hipótesis E para el prefijo (0) es falsa. Se conserva la reducción para documentar esta vía descartada.

## Hipótesis y conclusión

Una palabra P de enteros distintos es admisible si hay un orden binario T tal que, al poner después de P los no negativos libres en T y después los negativos libres en T inverso, se evitan todas las progresiones de cuatro términos en el orden dado. T compara por el primer bit diferente desde las unidades con preferencia independiente en cada nodo. Se admiten ambos signos del paso. La restricción a una paridad normalizada por $x\mapsto\lfloor x/2\rfloor$ es admisible.

Llamemos E(P) a la propiedad siguiente. Para cada entero $A\ge0$ existe un entero $H\ge A$ tal que para todo entero $B\ge0$ hay una palabra admisible

$$ Q=P\,U\,V $$

que cubre $[-B,A]$, con todos los términos de U en $[0,H]$ y todos los de V negativos. Puede cambiar el árbol de preferencias al pasar de P a Q. La cota H se elige antes de B y las palabras U y V pueden depender de B.

**Proposición.** Si E((0)) vale, entonces E(P) vale para toda P admisible. En consecuencia, bajo esa hipótesis existiría una biyección de los naturales sobre los enteros que evita las progresiones ordenadas de cuatro términos. Para la última afirmación basta aplicar E a intervalos crecientes y conservar siempre el prefijo anterior. Cada progresión quedaría decidida en uno de los prefijos finitos.

## Paso entre dos niveles

Fijar un árbol testigo para P. Llamar X a su primera paridad e Y a la otra. Escribir $M=\max(\{0\}\cup\{|x|:x\in P\})$. Si E vale para las dos restricciones normalizadas, podemos tomar en cada una una prolongación admisible con no negativos nuevos primero y negativos nuevos después. Denotar por $X_+, X_-,Y_+, Y_-$ las cuatro palabras nuevas en coordenadas originales. Usamos el orden

$$ Q=P\,X_+\,Y_+\,Y_-\,X_-. $$

Exigimos que Q contenga $[-B,\max(A,M)]$. Con $r=\max(\{0\}\cup Y_+)$ y $s=\max(\{0\}\cup\{|u|:u\in X_-\})$ pedimos además que Q contenga

* todos los X no negativos hasta $2r+M$,
* todos los Y negativos de magnitud a lo sumo $2s+r+M$.

Estas elecciones son compatibles con el orden de los cuantificadores de E.

1. En Y pedir los no negativos hasta $\max(A,M)$ y obtener una cota R para r sin fijar la demanda negativa.
2. En X pedir los no negativos hasta $\max(A,M,2R+M)$, obteniendo su cota independiente de B. Pedir los negativos de magnitud hasta B. Elegir las palabras para X y calcular s.
3. En Y completar la elección pidiendo los negativos de magnitud hasta $\max(B,2s+R+M)$. Las dos cotas obtenidas para los no negativos no dependen de B.

Las demandas en cada paridad se traducen por división entera, redondeando hacia arriba si hace falta para incluir el último término. Recombinar los dos nuevos árboles debajo de la raíz original. Toda progresión de paso par queda excluida por la admisibilidad en esa paridad.

## El único cambio de comparación posible en una progresión de paso impar

Tras P hay dos etapas. La nueva es el bloque de cuatro palabras indicado y la final consta de los no negativos restantes en el árbol recompuesto y después los negativos restantes en orden inverso. En cada etapa, para términos de paridad distinta, el orden de las clases es

$$ X_+,\quad Y_+,\quad Y_-,\quad X_-. $$

Supongamos que se da una progresión ordenada de paso impar. En el orden admisible anterior con prefijo P, al menos una comparación de términos consecutivos de esta progresión debía ser la contraria. Las comparaciones con términos de P no cambian. Tampoco pueden cambiar las de paridades distintas dentro de una misma etapa. Por tanto hay términos consecutivos u,v con u nuevo y v en la etapa final, para los que el orden anterior daba v antes de u.

**Los dos son no negativos.** Entonces u pertenece a $Y_+$ y v es X. Si $v<u$ se debía haber incluido v porque $v\le r$. Si $v>u$ y u inicia la progresión, los últimos tres términos caen en la misma semirrecta final, imposible por alternancia de paridad. En el otro caso el término previo w o estaba en P o es un no negativo nuevo. Así $v=2u-w\le2r+M$, también imposible.

**Los dos son negativos.** Entonces u pertenece a $X_-$ y v es Y. Si $v>u$, su magnitud es menor que s, ya cubierta. Si $v<u$ y u inicia la progresión, los últimos tres términos de nuevo serían de una misma semirrecta final. En otro caso el término previo w está en P o es nuevo. Si es nuevo y no negativo está en $Y_+$. En todos los casos $w\le M+r$ y $|v|=2|u|+w\le2s+M+r$. Este v debía estar cubierto.

**Cruce entre signos.** La única inversión posible es $u<0\le v$. Si u es el primero, siguen tres no negativos de la etapa final, imposible. Si algún término anterior está en P, el primero a de la progresión está en P y es negativo. Como $a<u<0$, el paso positivo es a lo sumo M y $v\le M$, ya cubierto. Si no hay término anterior en P, no pueden preceder a u dos negativos nuevos, pues tres negativos nuevos consecutivos en progresión tendrían que alternar paridad. Luego u es el segundo y el primero, negativo nuevo, está en $Y_-$. Así u es X, v es Y y el cuarto es X. Los dos últimos son no negativos finales, pero en esa semirrecta X precede a Y, contradicción. ∎

## Inducción y límite

La [revisión adversarial](../review-195-4.md) observó que basta la hipótesis E((0)). La palabra vacía se trata incorporando el primer 0 a U. Para comenzar por −1, aplicar E((0)) con demandas A+1 y B y restar uno a cada entrada. Todo valor libre no negativo antes de la traslación era al menos uno. Todos los negativos se vuelven menores que −1 y la posición −1 ya está ocupada. Las dos colas pasan exactamente a las dos colas requeridas. Trasladar el árbol significa transportar las dos ramas de cada clase residual al nodo trasladado, conservando su prioridad. Esta operación conserva las progresiones.

Si P no es vacía, usar la altura $\max_{x\in P}\max(x,-1-x)$. Para altura positiva la normalización de cada restricción no vacía reduce estrictamente la altura. En altura cero, además de las bases sólo hay palabras de soporte $\{-1,0\}$, y éstas se reducen a las dos bases de un término. Las tres palabras base son admisibles, pues una progresión que empiece en 0 o en −1 tiene los tres términos siguientes del mismo lado del corte. La palabra vacía es admisible por alternancia en una semirrecta y por preferencias opuestas al repartir en dos y dos.

La [prueba por descenso](descenso.md) descarta E((0)). En particular, poder escoger una solución finita para cada par A,B, sin una cota uniforme en B sobre las entradas nuevas no negativas, no justificaría el paso entre niveles. El [umbral de la primera semirrecta](umbral.md) también impide suponer que las bases con B igual a cero se puedan cubrir sin usar negativos adicionales.
