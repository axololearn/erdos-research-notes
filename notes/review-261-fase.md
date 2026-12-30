# Revisión de retornos, 30 de diciembre UTC

Lectura adversarial de [retornos](261/retornos.md) §§1–4. No detecté un fallo.

* Se conserva q al complementar porque la suma de la serie completa es dos. El cambio artificial a uno en U sólo se usa para construir (2). Después la prueba usa el verdadero estado en U y únicamente el hecho de que A sea múltiplo de q. La positividad del resto normalizado en K o U es forzosa pues queda otra bifurcación. Las dos elecciones en una visita se prolongan indefinidamente, ya que en cualquier estado admisible la cola llena un intervalo (cada término es menor que la suma de los posteriores).
* Para (4), la truncación común tiene longitud $l=d-r$ aun cuando W termine exactamente en el extremo izquierdo. En el único caso delicado, una fase diádica y desplazamiento negativo, el extremo pertenece a la celda contigua y se usa la expansión de unos. La desigualdad es estricta por la elección de r. Tras sustraer los pesos iguales a l, ambas colas tienen momentos en $[0,2^{r+1}]$. Por minimalidad de r, $2^r\le2Q(|G|+1)$.
* En (5), el término de W con coeficiente $-(D+iH)$ proviene de restar $A(U+id)W$. El primero da $W\le 2AB/(cB-2A)=O(A)$, y $d-\log W$ diverge pues $A^2d=o(B)$. Con $W=0$ no se pierde la positividad de $h_0-cW$. En los saltos siguientes la cota inferior para $|G|$ se obtiene primero para i=1 por $\alpha_1\ge 1/c$, y sólo después se emplea la dominación por $E_i$. Así el lado de la expansión es común antes de deducir unicidad. Cada fase siguiente está en una lista finita ya que c está entre 1 y $2q$ y $A,D,H,h_i,W$ son enteros. Sus únicos valores que podrían diferir en un entero son los extremos, uno excluido por el signo uniforme de $E_{i+1}$ y $H=o(|E_{i+1}|)$.
* Al final $2^t H^m/U\ll2^{d'-(m+1)L}L^m<2^{-C}$ si $t>0$. También $At=O_m(H)$ y el margen no crece al calcular la cota superior del estado en V. Si m=1 y la fase es cero necesariamente se resta una W positiva. Para m mayor domina el error del bloque anterior. La unicidad se refiere a la rama ya fijada en U, suficiente para contradecir V aunque existan otras visitas no consecutivas.

El paso con una lista de fases depende de m y q fijos. No puedo deducir de aquí una cota uniforme si uno de ellos crece.

## Adenda sobre §6

El cambio a m variable pasa. Si c es potencia de dos, al absorberla sólo cambia la longitud de los saltos posteriores, conservándose los enteros A y D. En el caso de fase nula no se presenta G negativo, ya que W es no negativa, y en la fase uno W es menor que B. Los momentos correspondientes son 0 y 2. En general la fórmula del momento tiene denominador divisor de $2^a(2^b-1)^2$ con preperiodo a y periodo b de longitud a lo sumo $Q_i$. Esto da la cota anunciada, incluso en la expansión por unos.

El límite superior $P_i/B=O_q(d^{-2})$ multiplicado por $Q_m$ sigue tendiendo a cero. El error de (4) después de escalar está dominado por $8Q_i/d$ veces $H|G|$ para $|G|\ge1$. El paso superior usa $2(i+3)\le1000m$ y el inferior $C_q>4c$. Los términos que amenazan la dominación del error inferior se maximizan asintóticamente en el primer paso respectivo por cociente geométrico. En el cierre, $m\le d$ permite reemplazar m dentro de la potencia por d. La torre de base dos con el índice desplazado que se indica domina efectivamente a $5Q_i+3$ y la pérdida al tomar parte entera es relativa o(1). Sin objeciones.

## Adenda de soluciones finitas

En §7 el salto mínimo h sale de comparar la cota $2^h$ a los h−1 pasos para la coordenada pequeña con el requisito $(n+h)/2$. También al omitir U hay continuación, pues el resto U queda en [0,U+2]. El complemento de la solución en n deja exactamente dos, incluso si n es impar y v=n. La aritmética de §1 usa $qR_K$ tras elegir el dígito y luego índices mayores, así que permite K=v. Toda otra solución propia difiere al omitir U y acaba con una visita mayor V, a la que se aplica el caso de c diádica de §6. No se concluye que haya tal solución adicional.

## Correspondencia con Lean

[P261Return](../lean/Erdos/P261Return.lean), cinco declaraciones por lectura, corresponde al alcance indicado. La variable p de los dos lemas de extremo debe sustituirse por la fase multiplicada por c, igual que en split. En unique los parámetros de ambas palabras, incluido F, son comunes y los intervalos tienen la misma orientación. En alternate la hipótesis usa desigualdad estricta y l no negativa, suficientes para la oposición de signos. No se deducen en el módulo la magnitud de G ni la existencia de un F común y quedan correctamente señaladas como pasos escritos.
