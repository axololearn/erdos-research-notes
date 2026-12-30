# Pegado de piezas por cuatro aristas cualesquiera

29 de diciembre de 2026 UTC. Se usa la [formulación por incrementos del empaquetamiento de Davis y Codex](https://itsdavis.com/solved-conjectures/results/tuza-conjecture/proof/). [Comparación](frontera.md). El grafo es simple y finito. Contar siempre disjunción por aristas. Escribo $\nu$ para el máximo número de triángulos disjuntos y $\tau$ para el mínimo número de aristas que cortan todos los triángulos.

## 1. Enunciado

Sean S a lo sumo cuatro aristas y $E_i$ una partición de las demás aristas en piezas, permitiendo partes vacías. Se exige que todo triángulo quede en una pieza $E_i\cup S$. Los vértices pueden compartirse sin restricciones. Para $T\subseteq S$ sea $G_i[T]$ el grafo con aristas $E_i\cup T$.

**Teorema.** Supongamos que en cada pieza se pueden colorear las aristas con tres colores de forma que cada triángulo use los tres. No se exige concordancia entre los colores de piezas distintas en S. Entonces $\tau(G)\le 2\nu(G)$. En particular basta que cada pieza admita una coloración propia de sus vértices con cuatro colores. Se toma en ese caso el color de una arista como la suma binaria de los dos colores de los vértices en el grupo de Klein, siempre no nula.

Más generalmente la siguiente es la única premisa local. En cada $G_i[T]$ vale Tuza y, si hay igualdad, contiene una familia de copias disjuntas por aristas de $K_4$ y $K_5$ tal que la cantidad de las primeras más dos veces la cantidad de las segundas es $\nu(G_i[T])$.

## 2. Igualdad local

En el caso de tres colores de aristas, las restricciones heredan los colores. El hipergrafo de triángulos, con vértices las aristas, es tripartito y 3-uniforme. Vale la desigualdad por Aharoni y en la igualdad el [teorema 1.1 de Haxell, Narins y Szabó](https://arxiv.org/pdf/1401.0171) da $\nu$ configuraciones disjuntas, cada una con tres hiperaristas que se cortan por parejas en vértices distintos. En efecto, en su partición, de cada plano truncado se toman tres de sus cuatro partes distintas de tamaño tres, y para cada terna R se usan sus tres compañeros dados por los emparejamientos de la definición 1.4, uno en cada clase. Los compañeros son externos a las ternas y planos y no se repiten. En el grafo, dos de los triángulos son abc y abd y el tercero debe compartir con ellos aristas distintas de ab. Éstas sólo pueden ser ac y ad, o bc y bd, y la tercera arista es cd. La copia de $K_4$ usa exactamente las seis aristas de esos tres triángulos. Esto prueba la premisa local incluso sin usar $K_5$.

**Consecuencia.** Si $T\subseteq V\subseteq S$ y $G_i[T]$ está en igualdad, cualquier triángulo nuevo en $G_i[V]$ obliga a aumentar $\nu$. En efecto, ese triángulo usa a lo sumo dos aristas antiguas que, de ser dos, son adyacentes. Dentro de cada $K_4$ de la familia se puede elegir un triángulo que evite ambas, omitiendo el vértice común. Dentro de un $K_5$ se pueden elegir dos. Si se deben evitar ab y ac con los otros dos vértices d y e, tomar ade y bcd. El argumento cubre también una sola arista o ninguna. Estos empaquetamientos juntos dan el máximo anterior y dejan sitio para el nuevo triángulo.

## 3. Reducción al incremento uno

Poner $b_i=\nu(G_i[\varnothing])$, $B=\sum b_i$, $f_i(T)=\nu(G_i[T])-b_i$ y $g=\nu(G)-B$. Para conjuntos $T_i$ disjuntos, $g\ge\sum f_i(T_i)$ por unión de empaquetamientos. A la vez, tomando primero $S\setminus T$ como parte de una cubierta y cubriendo por separado las piezas restantes sale
\[
        \tau(G)\le |S\setminus T|+2B+2\sum_i f_i(T).
\]
Si $g=0$ basta $T=S$ y si $g\ge2$ basta $T=\varnothing$. Suponer $g=1$ y que falla Tuza.

Si una arista e por sí sola produce incremento en la pieza i, ninguna otra pieza incrementa sobre $S\setminus\{e\}$. En i, la cubierta sobre $S\setminus\{e\}$ cuesta a lo sumo $2b_i+1$. En efecto, si aún tiene incremento uno no puede estar en igualdad, pues reincorporar e añade al menos un triángulo y obligaría a pasar al incremento dos por §2. Comprar e y unir las cubiertas contradice el supuesto. Este paso no tiene límite de tamaño para S.

Ya no hay incrementos en los conjuntos unitarios. Hasta tres aristas basta comprar todas menos una, o ninguna si S es vacío. Queda $|S|=4$. Cada par de aristas debe incrementar en alguna pieza, pues en caso contrario bastaría comprar su complemento. Además para todo e y toda i hay igualdad local en $G_i[\{e\}]$. En caso contrario comprar las otras tres aristas y aprovechar el ahorro de una en la pieza i sería suficiente.

## 4. Los tres emparejamientos

Cada par produce incremento en una pieza **única** y la misma que su par complementario, pues dos incrementos disjuntos en piezas distintas darían $g\ge2$.

Si existe en alguna pieza i un triángulo que usa una sola arista e de S, cada par que contenga e incrementa en i, por §2 aplicado al otro miembro del par. Sus complementos también y quedan los seis pares en i. Ninguna otra pieza puede tener triángulos que usen una o dos aristas de S, porque darían de la misma manera un par que incrementa allí. Los triángulos formados sólo por S están en i. Por tanto basta cubrir la pieza i completa y las restantes sin S, por un coste total a lo sumo $2B+2$.

Si no hay tal triángulo, el incremento de cada par sólo puede venir de un triángulo que usa sus dos aristas. Luego las cuatro aristas de S son incidentes dos a dos. Forman una estrella, pues tres sin extremo común serían un triángulo y una cuarta arista diferente no puede tocar a las tres. Los cuatro extremos exteriores forman una clique de seis aristas privadas. Cada triángulo de esta clique está entero en una pieza por hipótesis y los cuatro triángulos se tocan entre sí por aristas, luego las seis aristas están en la misma pieza. Esta pieza posee todos los triángulos que tocan S, de modo que se termina igual que antes. Queda probado el teorema.
