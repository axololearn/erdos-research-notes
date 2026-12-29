# Treinta o más ternas en orden quince

29 de diciembre de 2026 UTC. [Enunciado y antecedentes](frontera.md).

**Teorema.** Todo espacio lineal sobre quince puntos en el que sólo hay parejas y ternas y hay al menos treinta ternas admite una coloración propia de las rectas con quince colores. No hay hipótesis sobre el número mínimo de ternas por punto.

Las dos pruebas anteriores sobre [ternas](ternas.md) y [parejas](pares.md) forman parte del argumento. Hay una enumeración adicional de grafos hasta quince aristas. En algunos casos se eligen los colores de ciertas ternas para agrandar listas concretas.

## 1. Reservas en las ternas

De la prueba de [ternas §2](ternas.md) se obtiene la siguiente tabla de colores suficientes para familias lineales de ternas en quince puntos, incluidas familias sin cobertura total. Se puede exigir además que cada color contenga a lo sumo tres ternas.

| Número de ternas como máximo | 24 | 27 | 30 | 32 |
|---|---|---|---|---|
| Colores | 12 | 13 | 14 | 15 |

En efecto retirar tríos disjuntos mientras haya más de 17. Para el resto tomar una coloración mínima entre las de tamaño de clase a lo sumo tres. Los dos intercambios de la prueba original mantienen ese requisito. Si quedan a lo sumo 15 ternas, con a solas y b clases dobles, bastan nueve colores. Para $a\le3$ se sigue de $2\chi\le15+a$. Para $4\le a\le5$, $3\chi\le15+2a+b\le28$. Para $6\le a\le7$ se obtiene $3\chi\le15+a+7\le29$. Si quedan 16 o 17 bastan diez colores por el mismo cálculo. Restar grupos de tres de los tamaños de la tabla da las cotas indicadas. Para menos ternas se puede verificar la misma cuenta con el primer múltiplo de tres que deja un resto a lo sumo 17. En estos cálculos χ denota la cantidad de clases de la coloración elegida.

## 2. El componente grande

Sean t las ternas y M las parejas, con $M=105-3t\le15$. Cada punto tiene grado par d en el grafo de parejas e incide en $7-d/2$ ternas. Si todos los grados son a lo sumo cuatro, la [proposición de listas](pares.md) concluye. En otro caso tomar un componente con un punto de grado D máximo, $D\ge6$. Tiene al menos $D+1$ vértices y al menos $3D/2$ aristas porque sus D vecinos tienen grado al menos dos. Por tanto $D\le10$ y sólo un componente puede tener grado máximo mayor que cuatro. Los demás se tratarán por la proposición de listas para cualquier coloración de las ternas que obtengamos.

Sea m el número de aristas del componente elegido. Entonces
$$
 m\in\{9,10,11,12,15\},
$$
pues no puede haber componentes no triviales de una o dos aristas. El componente tiene entre siete y quince vértices, por grado máximo y grado mínimo. Se tiene $t\le32$ para $m=9$, $t\le31$ para m entre diez y doce, y $t=30$ para quince.

## 3. Un solo punto de grado superior a dos, con D al menos ocho

Elegir la coloración de ternas de §1. En el punto central hay $8+D/2$ colores disponibles. Cada arista por él pierde a lo sumo seis por su vecino. Si falla Hall para s vecinos, al menos $c=9+D/2-s$ colores disponibles están en las ternas por cada uno de esos vecinos. Necesariamente $s\ge3+D/2$.

Una clase de a lo sumo tres ternas que cubre s puntos contiene al menos $2s-9$ parejas entre esos puntos porque cada terna que cubre j de ellos aporta $\binom j2\ge2j-3$. Si $s=10$ la cobertura es imposible. Para $s=7,8,9$ las únicas posibilidades con $D\in\{8,10\}$ dan $c(2s-9)>\binom s2$. Las parejas no se pueden repetir. Por Hall se colorea toda la estrella y después las demás aristas en cualquier orden, pues unen puntos de grado dos y tienen al menos tres opciones.

## 4. Aumentar listas concretas

Si una pareja xy une un punto x de grado seis u ocho y uno y de grado dos, una petición por xy significa obligar a una terna por x y otra por y a compartir color. Se gana una unidad en la cota de lista $1+(d(x)+d(y))/2$ por cada color así compartido.

Hasta tres peticiones, permitiendo repeticiones, se realizan sucesivamente con sendos colores exclusivos. En cada paso hay una terna por x todavía sin usar porque tiene al menos tres y en cada grupo previo se consumió a lo sumo una. No contiene y. Entre las seis ternas por y quedan al menos cuatro y a lo sumo tres de ellas cortan la terna elegida. Se obtiene una disjunta. Tras r peticiones quedan $t-2r$ ternas. Si $m=9$ admitimos a lo sumo una petición, si $10\le m\le12$ hasta dos y si $m=15$ hasta tres. Para $r=1,2,3$ quedan respectivamente a lo sumo 30, 27, 24 ternas, luego basta la tabla de §1 con los colores restantes.

En dos certificados de quince aristas hay cuatro peticiones agrupables en tres colores. Son xy, xy, xz y una cuarta petición, con y y z distintos de grado dos y con yz ausente del grafo de parejas. Cubrir primero xy y xz mediante la terna por yz y una disjunta por x. La primera no contiene x y a lo sumo una terna de x la corta, pues ni y ni z aparecen en ternas de x. Las otras dos peticiones se hacen como antes.

## 5. Certificados

El [verificador](../../experiments/19/dense.py) genera, para cada tamaño de siete a quince mediante geng de nauty 2.8.9, los grafos simples conexos de grado mínimo dos y máximo a lo sumo diez, con entre nueve y quince aristas. Filtra por las paridades y tamaños de §2. Para los cinco del §3 no necesita coeficientes. En todos los otros 478 exige el monomio indicado en [dense.json](../../experiments/19/dense.json). La clave es el grafo en graph6, los exponentes se dan en el orden lexicográfico de las parejas con extremo menor primero, y el último entero es el coeficiente con signo.

Como en [pares §3](pares.md) se multiplica el determinante de Vandermonde de las variables en cada punto. El verificador recorre las permutaciones de los rangos locales, en el orden de aristas indicado, sumando con signo entero. Una permutación debe respetar el exponente aún sin asignar de cada arista y agotarlo si se trata del segundo extremo. En el último vértice los rangos están impuestos y basta comprobar que son una permutación. Las peticiones son exactamente los excesos de cada exponente sobre la semisuma de grados. Se comprueban su número y sus hipótesis. Cada coeficiente es no nulo, así que el argumento de listas da la coloración de las parejas. La comprobación se reproduce con Python 3 y el ejecutable de nauty indicado en la prueba anterior.

```sh
python3 experiments/19/dense.py work/nauty2_8_9/geng
```

[Salida](../../experiments/19/dense.txt). Cada fila da aristas, peticiones o la marca star del §3 y número de componentes. El cálculo está fuera de Lean.
