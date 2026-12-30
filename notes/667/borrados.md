# Coste en aristas de evitar las configuraciones de Turán

30 diciembre UTC. [Antecedentes](frontera.md). Se refuerza el resultado de [banderas](banderas.md) para obtener una restricción al intentar refutar el 667 por borrados. Aquí $d\ge3$ y $h\ge2$ son enteros fijos. En esta nota se usa
$$
      Q^{a\pm o(1)}
$$
en el sentido logarítmico habitual, no para afirmar un equivalente con constante. Una afirmación uniforme para tamaños $\ge Q^{d-o(1)}$ significa que dada cualquier sucesión positiva $b_Q\to0$ se garantiza el resultado para todos los tamaños $\ge Q^{d-b_Q}$, con errores de exponente que pueden depender de la sucesión.

## 1. Resultado

En la misma muestra que en banderas, con probabilidad de fallo $O_{B,d,h}(Q^{-B})$ para cada B fijo y Q suficientemente grande, se cumple lo siguiente en cada orden y cada subconjunto retenido de tamaño $\ge Q^{d-o(1)}$.

Para eliminar todas las copias del completo d-partito de partes de tamaño h hacen falta al menos $Q^{2d-1-o(1)}$ borrados de aristas. El grafo tiene a lo sumo $Q^{2d-1+o(1)}$ aristas incluso antes de recortar el conjunto. La conclusión subsiste si la probabilidad de retención es a lo sumo $Q^{-(d-1)+o(1)}$.

Para la cota superior del número de aristas, por cada punto hay $O(Q^{d-1})$ hiperplanos que lo contienen y cada hiperplano y punto se usa a lo sumo $\log Q$ veces en la muestra inicial con la probabilidad indicada. Para la extensión de la tasa de retención, separar la muestra uniformemente entre $Q^{o(1)}$ grupos en número suficiente para que cada grupo tenga probabilidad marginal de retención a lo sumo $Q^{-(d-1)}$. Cada uno es por sí mismo una muestra independiente entre banderas. Aplicar la cota inferior en el grupo de mayor intersección con el conjunto dado y la superior mediante los grados globales de puntos e hiperplanos, ahora $Q^{o(1)}$. Las propiedades se heredan al tomar submuestras si participan todos los órdenes y todos los subconjuntos desde el tamaño indicado.

## 2. Número de elecciones

En [banderas §2](banderas.md) se puede exigir $Q^{2d-2-o(1)}$ haces si $|U|\ge Q^{d-o(1)}$. En efecto fijar
$$
 J=Q^{b_Q}\log^5 Q,\qquad
 \tau=Q^{-(d-1)}J^{-1},\qquad
 \epsilon=J^{-2h}.
$$
Los cocientes de codegrados son a lo sumo $O_h(Q^{2-d}J^{h-1})=o(\epsilon)$. La ocupación media por haz de un contenedor de tamaño $Q^{2d-1}/J$ o mayor sería al menos de orden $Q^{d-1}/J$, lo que obliga a una proporción de aristas de orden al menos $J^{-h}$. Por tanto todo contenedor tiene tamaño menor.

La familia tiene logaritmo de cardinal $O_{d,h}((Q^d/J)\log^2 Q)$ y la ocupación esperada en la muestra es $\le Q^d/J$, luego vale la misma unión de colas en $Q^{d-b_Q}$. El umbral de pocas aristas ahora se toma igual a $\epsilon\tau^h e(G)/\log Q=Q^{2d-2-o(1)}$. Dividir por $(\log Q)^h$ conserva el exponente.

En las elecciones que siguen los recortes por factores constantes o logarítmicos se incorporan al $o(1)$ en el tamaño de entrada. Se trata siempre de una cantidad fija de recortes, en función de d. Para uniformar las aplicaciones por inducción basta fijar para los bloques de una dimensión el límite inferior $Q^{d-b_Q}/5$, y para el siguiente cociente $Q^{d-2-b_Q}/\log^2 Q$, pues en §3 de banderas la cota para C procede directamente de la media por recta. Cada cociente entra en un número polinómico de aplicaciones y se conserva la probabilidad pedida como en §5 de banderas.

Contaremos certificados de las copias obtenidas allí. El certificado conserva los grupos elegidos en orden, las rectas o planos utilizados y recursivamente el certificado en el cociente. Para cada paso se puede fijar un solo representante por imagen antes de recurrir. No hace falta afirmar que las copias son distintas. Definir
$$
       T_3=4+2h,\qquad T_4=8+2h,\qquad
       T_d=2d-2+h+T_{d-2}\quad(d\ge5).
$$
Hay al menos $Q^{T_d-o(1)}$ certificados.

* En dimensión tres hay $Q^{4-o(1)}$ rectas posibles. Fijando un grupo B para cada una quedan $Q^{h-o(1)}$ elecciones de A y después otras tantas de C.
* En dimensión cuatro las dos familias de §4 de banderas tienen tamaños al menos $Q^{6-o(1)}$, luego dan al menos $Q^{8-o(1)}$ incidencias admisibles tras las exclusiones. Los dos extremos contribuyen de nuevo $Q^{2h-o(1)}$.
* Para $d\ge5$ se tienen $Q^{2d-2-o(1)}$ rectas, al menos $Q^{h-o(1)}$ elecciones de A y la cota inductiva para cada cociente correspondiente.

## 3. Cuánto cuesta fijar un vértice o una arista

El número de certificados está también acotado superiormente por $Q^{T_d+o(1)}$. Con un vértice prescrito el exponente baja en d, con una arista en $2d-1$. En esta cuenta sólo se considera una arista usada en el multipartito, de modo que sus dos vértices están en grupos distintos. Las elecciones de los lugares de los vértices prescritos cuestan un factor constante. Se supone de aquí en adelante un error aditivo $o(1)$ en todos los exponentes.

En dimensión tres, la recta L aporta 4. Cada elección individual en A o C aporta 1 por las cotas de grados de punto e hiperplano de banderas §3. El grupo B del haz aporta 0. Fijar un vértice de A deja como máximo exponente 2 para las rectas que pasan por su punto, y se ahorra también la elección de ese vértice. Análogamente para C. Un vértice fijo de B deja exponente 1 para las rectas. Las restricciones para las aristas se computan así.

* En AB la recta queda determinada por los dos puntos, que son distintos por la condición de arista. En BC por la intersección de los dos planos distintos. En ambos casos se ahorran $4+1=5$.
* En AC la recta va por el punto de A en el plano de C, con exponente 1, y se ahorran $3+2=5$.

En dimensión cuatro, $L\subset M$ aporta 8 y los grupos exteriores aportan 1 por elección individual. Se puede invertir el orden y dualizar. Para un vértice de A, L aporta 3 y M aporta 2, lo que ahorra $3+1$. Para un vértice de B, L aporta 2 y M aporta 2, lo que ahorra 4. Para las aristas hay cuatro casos salvo dualidad.

* En AB, L está fijada, M aporta 2, ahorro $6+1$.
* En BC, M contiene los dos puntos distintos en el hiperplano de C, lo que deja exponente 1. Se tiene $L=M\cap H_b$ por las exclusiones de §4 de banderas. Ahorro 7.
* En AC, M aporta 1 por la misma razón, y L aporta 1 al pasar por el punto de A en M. Ahorro $6+1$.
* En AD, dentro del hiperplano de D hay que elegir una recta L por el punto de A y un plano M por esa recta. Cuestan $2+1$, ahorro $5+2$.

En las dimensiones superiores la recta aporta $2d-2$, el grupo A aporta 1 por plaza y B aporta 0. En C el exponente de las elecciones es $T_{d-2}$ por inducción. Esto da la cota superior sin prescripciones. Fijar un vértice de A deja $d-1$ para la recta y ahorra una elección en A, ahorro total d. En B deja $d-2$ para L. En C deja $2d-4$ para L dentro de su hiperplano, y se gana además $d-2$ en el cociente.

* En AB la recta queda determinada por los dos puntos distintos y se gana una plaza más en A.
* En AC, L pasa por el punto de A en el hiperplano de C, exponente $d-2$. Se ahorran $d+1+(d-2)=2d-1$.
* En BC, L pasa por el punto de B en la intersección de los dos hiperplanos distintos, exponente $d-3$. Se ahorran $(d+1)+(d-2)=2d-1$.
* Para una arista interna de C, L está dentro de la intersección de los dos hiperplanos, exponente $2d-6$. Se ahorran $4+2(d-2)-1=2d-1$.

En estos casos el vértice o la arista proyectados quedan prescritos una vez fijada L. Para cada elección anterior, fijar una sola representación de cada imagen hace que el conteo superior en el cociente valga también para los levantamientos. De este modo la cuenta no exige independencia de las elecciones anteriores.

Cada certificado se destruye sólo si se borra alguna arista suya. Dividir su total por la cota superior por arista prueba §1.

## 4. Aplicación al 667

Para todo entero p fijo, tomando $h\ge\max(2,p)$, queda en el grafo tras los borrados de coste $\le Q^{2d-1-c}$, con cualquier c positivo fijo, un p-conjunto que realiza exactamente el número de aristas de Turán $t_d(p)$ en d partes. Basta tomar las partes lo más equilibradas posible en un certificado intacto. La ausencia de $K_{d+1}$ da la cota opuesta. Así no se consigue pasar de $q=\binom p2-t_d(p)$ a una sola unidad más con este tipo de recorte.

Para precisar el alcance, en la [prueba del teorema 1.1 de Bradač](https://arxiv.org/pdf/2605.28793#page=13) se tiene $s=d+1$, $k\asymp Q\log^2 Q$ y su probabilidad de retención es $k/(e C Q^d)$, dentro del margen admitido. Elige un orden del ambiente con el número esperado de k-conjuntos independientes en la muestra a lo sumo uno. Para dicho orden, con probabilidad tendente a uno se pueden suprimir a lo sumo $\log Q$ vértices para matar todos esos conjuntos, por Markov. Quedan $Q^{d+o(1)}$ vértices e independencia $O(Q\log^2 Q)$ con la barrera de §1. Para $p=d+2$ se tiene $\binom p2-t_d(p)=2$. La igualdad $c(p,2)=1/d$ ya es conocida. Esta muestra no proporciona la igualdad buscada en $c(p,3)$ mediante recortes del tipo descrito.

No se prueba que toda muestra excepcional de tamaño comparable tenga la barrera, ni que los borrados de una fracción constante de aristas destruyan la cota de independencia. Tampoco se deduce una desigualdad estricta entre exponentes del 667.
