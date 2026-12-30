# Seis omisiones con una pareja de opuestos

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Se usa la construcción para cuatro omisiones de [Tormo Costa](https://erdosproblemaday.com/submission/hx29xm) y se trata la obstrucción adicional que surge al borrar además una pareja.

**Alcance actualizado.** El [corolario 2 de Kapre](https://sarveshkapre.com/papers/prime-field-orderings/prime-field-orderings.pdf) cubre ya el enunciado por la cota de cuatro elementos sin opuesto. La prueba de abajo se conserva por su construcción de dos caminos. Véase [la comprobación independiente](../review-475-opuestos.md).

**Afirmación.** Para todo primo $p\ge7$, el complemento en $\mathbb F_p^*$ de seis elementos que suman cero e incluyen una pareja de opuestos tiene un orden con todos los prefijos no vacíos de sumas distintas. Se pide suma cero de las seis omisiones. La reducción de tamaño fijo no conserva en general la pareja.

Para p igual a siete el complemento es vacío. Para p igual a once quedan cuatro elementos distintos no nulos de suma cero. Si hay una pareja de opuestos las otras dos entradas también son opuestas y sirve $a,b,-a,-b$. Sin opuestos, ninguna suma de uno, dos o tres se anula. Suponer desde ahora $p=2m+1\ge13$.

## 1. Cuando se permiten las dos fusiones

Para un conjunto simétrico de etiquetas no nulas, tomar representantes enteros en $[-m,m]$. Sea d la magnitud máxima. Escribir P para las magnitudes restantes en orden decreciente, con signos alternados que empiezan en positivo. El camino P desde cero tiene posiciones distintas en $[0,d-1]$, porque cada nuevo desplazamiento cae estrictamente entre las dos posiciones anteriores después del primer desplazamiento. Así
$$
                    P,\quad d,\quad -\operatorname{rev}(P),\quad -d
$$
es un ciclo simple. La segunda copia recorre las mismas posiciones trasladadas en d y en orden inverso. Esto cubre por sí solo los casos simétricos. Dos magnitudes consecutivas presentes inferiores a d dan dos parejas adyacentes de signos opuestos, una en cada copia, que producen los dos posibles patrones de signos. Si una magnitud es d, se puede usar el cierre entre $-d$ y el comienzo de P o negar el ciclo entero para obtener el patrón opuesto.

Sean $\{u,-u\}$ los dos primeros omitidos y $B=\{a,b,c,e\}$ los cuatro restantes. Si B contiene dos opuestos es simétrico por suma cero, y ya hemos acabado. Si una partición en dos parejas de B da sumas $s,-s$ con $s\ne0$ y $\{\pm s\}$ disjunto de las seis omisiones, dividir todo por s. Usar el ciclo simétrico de todos los pasos salvo $\pm1$ y $\pm u/s$. Las dos parejas a fusionar tienen sumas respectivas uno y menos uno, como enteros con signo, pues la suma de dos representantes distintos tiene valor absoluto a lo sumo $2m-1=p-2$. Luego las dos magnitudes de cada pareja son consecutivas con signos opuestos. Los cuatro valores absolutos son distintos, de modo que a lo sumo una pareja toca el máximo d y se pueden realizar ambas adyacencias simultáneamente. Sustituir cada pareja por su suma elimina dos vértices sin repetir ninguno y produce exactamente el conjunto pedido en la escala elegida.

## 2. Cuando no queda ninguna partición admisible

Las tres sumas $a+b,a+c,a+e$ son no nulas y distintas incluso salvo signo, pues una coincidencia salvo signo entre dos de ellas implicaría por suma cero que dos elementos de B son iguales. A lo sumo una de las tres particiones se excluye por $\pm u$.

Si una partición falla por B, alguna de sus parejas $x,y$ contiene un elemento igual a $-(x+y)$, es decir que una de las dos etiquetas es menos dos veces la otra. En efecto si una suma de pareja es un elemento de B, éste no pertenece a esa misma pareja por ser las etiquetas no nulas, así que pertenece a la opuesta y es el negativo de su suma. Si aparece el signo contrario se intercambian los papeles.

Si ninguna partición sirve, hay dos relaciones $x\mapsto-2x$ provenientes de particiones distintas. Comparten un elemento, pues dos parejas disjuntas darían la misma partición. Por inyectividad de multiplicar por menos dos y unicidad de la imagen, forman una cadena $x,-2x,4x$. El restante es $-3x$. La partición que une x a $4x$ da sumas $\pm5x$, que para $p\ge13$ no coinciden salvo signo con las cuatro etiquetas. Por tanto los dos omitidos adicionales son $\pm5x$.

Dividir por x. Quedan las etiquetas $-1,2,3,-4$ y todas las de magnitudes de seis a m. Tomar P como la lista alternada de $m-1,m-2,\ldots,6$, comenzando con signo positivo. Sus posiciones ocupan sucesivamente extremos del intervalo entero $[0,m-1]$. Al llegar al último vértice de P queda un intervalo de seis enteros con ese vértice en un extremo y los otros cinco sin usar. Para $m=6$ P es vacía y se empieza en cero. Sea $\sigma=1$ si se está en el extremo inferior y $-1$ en el superior. Si $\sigma=1$ prolongar dos copias de P por $2,3$ y por $1,4$, respectivamente. Si $\sigma=-1$ prolongarlas por $-1,-4$ y por $-2,-3$. Los caminos X e Y así obtenidos terminan en el mismo extremo, son simples y permanecen en $[0,m-1]$. El ciclo
$$
                    X,\quad m,\quad -\operatorname{rev}(Y),\quad -m
$$
tiene las etiquetas correctas y es simple por la misma separación en dos intervalos. Esto prueba la afirmación.
