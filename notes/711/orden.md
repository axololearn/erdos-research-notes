# No puede conservarse el orden en las transiciones entre fibras grandes

29 de diciembre de 2026 UTC. Consecuencia de [paseo](paseo.md) para [Erdős 711](fuentes.md). [Revisión adversarial de IA](../review-711-24.md) sin objeción invalidante. Admitimos inicios libres en la escala $M=L^{3+o(1)}$, $L\ge n^\epsilon$ y las demás hipótesis de aquella nota.

## Una relación escasa a dos transiciones

Empezar en el lado de los pasos y escribir $p,x,q,y,r$ para los cinco primeros vértices del paseo de incidencias. Sea C una relación simétrica en los M pasos. Escribir $C^2$ para las parejas de pasos que admiten un paso intermedio relacionado con ambos. Para cualquier $\eta>0$ fijo,
$$
              |C^2|\le M^2 L^{-\eta}
                   \quad\Longrightarrow\quad
             \Pr[(p,q)\in C]=o(1).                                    \tag{1}
$$
En efecto la ley de q es uniforme. Dado q los dos tramos son independientes e idénticamente distribuidos al invertir el primero por reversibilidad. Por Cauchy,
$$
      \Pr[(p,q)\in C]^2\le
      \Pr[(p,q),(q,r)\in C]\le\Pr[(p,r)\in C^2].
$$
El último término es $o(1)$ por la cota de mayor masa de [paseo](paseo.md#enunciado) para los instantes 0 y 4. El error es uniforme en C porque el mismo evento de alta probabilidad sirve para cualquier elección de las parejas.

## Aplicación a las fibras

Dividir el conjunto de los pasos en fibras arbitrarias, cada una con un orden total fijado antes de elegir el paseo. Para una fibra de tamaño m dar al paso que ocupa el lugar i, empezando por uno, el número $h=\min(i,m+1-i)$. Fijar $0\le\theta<\delta$. Considerar C formada por parejas de pasos de fibras de tamaño al menos $L^\delta$ cuyos números h difieran en a lo sumo $2L^\theta$. Entonces
$$
               |C^2|\le M\cdot(M/L^\delta)\cdot 2(8L^\theta+1),
$$
pues para cada primer paso hay a lo sumo $M/L^\delta$ fibras grandes y en cada una a lo sumo dos pasos por valor de h. Se aplica (1) con cualquier $0<\eta<\delta-\theta$.

En particular con probabilidad $1-o(1)$ no se dan a la vez las condiciones siguientes.

* Las fibras de p y q tienen tamaño al menos $L^\delta$.
* Se puede quitar a lo sumo $L^\theta$ elementos de cada una conservando p y q respectivamente, de modo que haya una biyección entre las listas restantes que conserve o invierta el orden y lleve p a q.

En efecto, cada supresión altera en a lo sumo uno el lugar desde cualquiera de los dos extremos de la lista. La biyección conservaría el mínimo de ambos lugares en las listas recortadas y daría una pareja de C.

## Lectura para un módulo común

Por ejemplo, fijar R y usar en ambos lados las fibras por residuos módulo R, con los pasos en orden numérico. Si en la fibra de x las incidencias emparejan sendas listas de pasos congruentes con p y q mediante sus posiciones comunes, la correspondencia inducida por ese emparejamiento lleva p a q. Si esta correspondencia preserva todas las razones de diferencias entre ternas de las listas, es la restricción de una aplicación afín real con pendiente no nula, pues dos imágenes fijan el resto. Conserva o invierte el orden. Por tanto las listas no pueden cubrir las dos fibras grandes salvo a lo sumo $L^\theta$ omisiones en cada una para una proporción positiva de las transiciones. El resultado vale uniformemente en R. No excluye emparejamientos con una proporción fija de huecos o con varias piezas monótonas.
