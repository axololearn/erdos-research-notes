# Un turno de una sola coordenada en el juego de grados

29 de diciembre de 2026 UTC. Reducciones de [Erdős 778(iii)](https://erdosproblemaday.com/problem/778). Sin formalización ni revisión humana. Usamos las puntuaciones por vértice y el pago $F(x)=\max_i x_i+\min_i x_i$ de [intervalos](intervalos.md). Una arista roja suma uno en cada extremo y una azul resta uno. En los tres juegos siguientes sobre $K_m$, $m\ge2$, empieza rojo. Cada turno toma un objeto libre y se termina al agotarlos. Escribimos el nombre del juego también para la proposición de que rojo garantiza $F>0$ al final.

* $A_m$ tiene puntuaciones iniciales cero y sólo se juegan las aristas de $K_m$. Es el problema original.
* En $T_m$ se distingue v, que comienza con uno. Hay además una ficha, jugable en cualquier momento como una arista, que sólo suma uno en v si la toma rojo o resta uno en v si la toma azul.
* En $P_m$ el vértice v comienza con dos y sólo se juegan las aristas. Los demás vértices en ambos juegos comienzan en cero.

En todos los casos las puntuaciones finales tienen la paridad de $m-1$, así que $F>0$ significa $F\ge2$.

## 1. Dos pasos al quitar cuatro vértices

Para $m\ge2$ y, en la tercera implicación, $m\ge4$,
$$
 A_{m+2}\ \Longrightarrow\ T_m,\qquad
 T_m\ \Longrightarrow\ P_m,\qquad
 T_m\ \Longrightarrow\ P_{m-2}.                                  \tag{1}
$$

El instrumento será apartar dos vértices con suma final no positiva y garantizar el empate en el resto. Si el máximo está en la pareja, el compañero basta para comparar. Si está fuera, usar el mínimo del resto. En cada pareja de aristas señalada a continuación, Bob toma la otra cuando Alice elige una. Al intercalarse con un juego más pequeño que empieza en rojo, esos dos turnos no cambian quién debe mover en él. Si ese juego acaba con una jugada roja, Bob puede ir tomando aristas adicionales en las parejas. Al final habrá a lo sumo una roja por pareja, lo que sólo disminuye las coordenadas respecto de alguna orientación con una de cada color. Si la pareja contiene una ficha se entiende lo mismo con su único extremo.

**Primera implicación.** Si Alice abre en $sv$, Bob toma $st$ con t nuevo. Apartar s y t. Las aristas $si,ti$ se emparejan para cada i restante salvo v. Jugar $tv$ como la ficha de $T_m$ sobre los restantes. La roja $sv$ ya puso uno en v. La pareja s,t tiene suma inicial menos uno y sólo $tv$ puede darle una unidad neta adicional. Por tanto una defensa de Bob en $T_m$ basta.

**Segunda implicación.** Si Bob puede empatar en $P_m$, simular esa defensa en el tablero de la ficha. Cuando Alice toma la ficha, Bob juega una arista azul extra si la hay. Si más tarde la defensa solicita una arista ya tomada por Bob, se toma otra libre. Toda roja real es libre en el tablero simulado y las rojas reales son un subconjunto de las rojas de una terminación simulada. Si se acaban primero las aristas reales, completar la simulación arbitrando las rojas pendientes y siguiendo la defensa azul. La puntuación inicial más el efecto de la ficha es como máximo dos en v, con lo que la comparación es válida.

**Tercera implicación.** Suponer que Bob puede empatar en $P_{m-2}$. También puede empatar en $A_{m-2}$ por monotonía. La siguiente respuesta de Bob deja fuera a v y un segundo vértice b y empareja todas las columnas $vi,bi$ ordinarias. En cada caso sólo se separan las aristas explícitamente mencionadas.

* Si Alice toma la ficha, Bob toma $vb$. La suma de la pareja queda en cero. Las aristas restantes del exterior se emparejan todas y queda $A_{m-2}$.
* Si Alice toma $va$, Bob toma $vb$ con b nuevo. La suma en v,b queda en cero. Emparejar ahora la ficha con $ba$. En a se recibirá a lo sumo dos por sus aristas a v,b. Es una partida dominada por $P_{m-2}$ con a distinguido.
* Si Alice toma $ba$ sin tocar v, Bob toma $vb$. De nuevo la suma en v,b es cero. Emparejar la ficha con $va$. Se obtiene la misma conclusión en a.

En los tres casos el juego menor tiene todas sus aristas libres y el turno es rojo. Esto prueba (1). En particular una victoria en orden $n\ge6$ exige la victoria con un exceso fijo de dos tanto en $n-2$ como en $n-4$.

## 2. Sentido inverso con una fila y orden par

Para $m\ge4$ par,
$$
                            T_m\ \Longrightarrow\ \neg A_{m+1}.       \tag{2}
$$

Después de la primera roja $su$ escoger $v\notin\{s,u\}$. En el núcleo sin s, Bob juega como primer jugador de $T_m$ con el color azul, usando $sv$ como ficha y distinguiendo v. Emparejar las $m-2$ aristas restantes de s arbitrariamente. Al hacer Bob la primera jugada del juego menor, atenderá luego las jugadas rojas en él y responderá a cada apertura de pareja con su compañera. Si el menor termina con una roja, el tratamiento de azules adicionales en las parejas es como antes.

Sea y el vector rojo menos azul del juego menor incluyendo la puntuación inicial menos uno y la ficha en v. Se cumple $F(y)\le-2$. En el tablero real cada vértice del núcleo recibe como máximo $y_i+1$, pues en v la ficha ya cuenta y se suprime el menos uno inicial. Así el pago dentro del núcleo es a lo sumo cero. Para comparar también s, su puntuación real es a lo sumo dos y, si $m\ge6$,
$$
                  \min y\le-3.
$$
En efecto las coordenadas de y son impares y si el mínimo fuera menos uno el máximo sería a lo sumo menos uno. Pero en el juego menor azul tiene a lo sumo un turno más, la puntuación inicial total es menos uno y la ficha pesa uno en vez de dos. La suma final es al menos menos cuatro, imposible para $m\ge6$. El mínimo real del núcleo es así a lo sumo menos dos y compensa también s.

Para $m=4$, si el mínimo de y fuese menos uno todas las entradas serían menos uno. La pareja exterior ordinaria contiene al menos una azul y su extremo del núcleo, distinto de u y v, alcanza puntuación real menos dos. Así también se compensa s en este caso. Es la extensión señalada en la [revisión 34](../review-778-34.md). No se puede incluir $m=2$ porque $T_2$ y $A_3$ son victorias de Alice.

Esta transferencia usa el mecanismo de [Malekshahian y Spiro, proposición 9](https://arxiv.org/pdf/2410.18304#page=7) con una condición estricta en un tablero distinto. Para m impar queda una arista de s sin pareja. La suma de fila tres que se permite entonces no queda cubierta por la sola desigualdad $\min y\le-2$. No se deduce de aquí (2) para m impar.

## 3. Comprobación y límite

[Programa](../../experiments/778/token.py) de minimax por negación de las puntuaciones y cambio de turno. Enumera cada arista y la ficha en v igual a cero, con los vértices numerados desde cero. El valor indicado es el pago, no su mitad.

    python3 -I -B experiments/778/token.py

| m | Valor de T | Aperturas óptimas |
| --- | --- | --- |
| 2 | 2 | La arista |
| 3 | 2 | Cualquier arista, salvo la ficha |
| 4 | 2 | Aristas de v |
| 5 | 0 | Todas, incluida la ficha |
| 6 | 0 | Todas, incluida la ficha |

El ensayo es finito. Para concluir a partir de (1) bastaría demostrar que Bob empata en $T_m$ para todo $m\ge5$, o en $P_m$ para órdenes suficientemente densos de modo que entre $n-2$ y $n-4$ siempre esté alguno cubierto, y decidir los casos omitidos. En el último paso de la tercera implicación el emparejamiento con la ficha sí permite a Alice elegir que a reciba dos. Tratarlo como una nueva ficha jugable en el núcleo regalaría a Bob un turno que ya gastó emparejando.

## 4. Comprobación de los dos pagos hasta ocho

La [segunda implementación](../../experiments/778/margenes.cpp) decide si el pago es positivo. Guarda por separado la máscara pendiente, el jugador al turno y la puntuación en base 17, manteniendo fijo el vértice cero. Los demás vértices se reordenan antes de construir la clave. No se exige que todas las posiciones isomorfas den la misma clave, sólo que la igualdad de claves obligue a isomorfismo. La máscara de hasta 29 bits incluye la ficha y para ocho vértices se tiene $17^8<2^{33}$, así que junto con los bits de turno y respuesta todo cabe en 64 bits. Dos claves distintas con la misma casilla de memoria sólo obligan a repetir cálculos. Una clave de una posición no terminal no es cero porque su máscara incluye algún objeto.

    clang++ -std=c++17 -Wall -Wextra -O3 experiments/778/margenes.cpp -o /tmp/margenes778
    for m in 2 3 4 5 6 7 8 ; do /tmp/margenes778 "$m" ; done

Se obtuvo victoria roja en P para 2, 3, 4 y 6, y en T para 2, 3 y 4. En ocho hubo 513882786 llamadas en P y 5486814 en T, con reutilización de la memoria. En particular, el sentido inverso de $T_m\Rightarrow P_m$ falla en seis. En (1) la condición necesaria sobre T vuelve a excluir la victoria ordinaria de Alice en siete a diez. Es sólo una comprobación independiente de órdenes ya considerados en los anuncios de [la bitácora](https://erdosproblemaday.com/problem/778).
