# Qué no se puede deducir de una muestra muy pequeña

29 de diciembre de 2026 UTC. Esta observación se refiere a la cota local de [recortes.md](recortes.md), que limita a $O(\delta k)$ el número de marcas en intervalos de longitud $\delta R$ cuando $R\asymp k^2$. No es una refutación de (R) ni una respuesta al 153.

## Una ampliación elemental

Sea X cualquier conjunto de Sidon de enteros, de diámetro a lo sumo R. Para $1\ll L\le R$ sea $b_X(L)$ el número de diferencias positivas de X a lo sumo L. Existe un conjunto de Sidon A que contiene a X, de diámetro $O(R)$ y con al menos

$$c\sqrt L-b_X(L)$$

marcas en una ventana extrema de longitud L, para una constante absoluta $c>0$.

En efecto, elíjase un primo impar p entre $\sqrt L/4$ y $\sqrt L/2$ para L grande, por el postulado de Bertrand. Las p marcas $2pi+[i^2]_p$ para $0\le i<p$, con residuo mínimo no negativo, caben en $[0,L]$ y tienen diferencias positivas distintas. Una diferencia determina la diferencia de índices porque las diferencias de residuos están en $[-p+1,p-1]$. Módulo p se recupera entonces la suma de los índices, y con ella el par. Por cada diferencia de este bloque que también aparezca en X se quita un extremo de la única pareja que la realiza. Se pierden a lo sumo $b_X(L)$ marcas y el resto P tiene diferencias positivas disjuntas de las de X.

Trasladar X al origen para la demostración y situar P a distancia $3\lceil R\rceil$ hacia la derecha. Las diferencias cruzadas son mayores que todas las internas y son distintas entre sí porque las diferencias no nulas de ambos conjuntos son disjuntas. El conjunto resultante es Sidon. Se deshace al final la traslación global.

## Consecuencias cuando $R\asymp k^2$

* Si $|X|=o(\sqrt k)$, se puede tomar $L=\delta R$ con $\delta\to0$ tan lentamente que $|X|^2=o(k\sqrt\delta)$. Así hay $\gg k\sqrt\delta$ marcas en la ventana, frente a una pretendida cota $O(\delta k)$. Vale para toda elección de X.
* Si H es un patrón de k marcas y diámetro $R\asymp k^2$ como en [cajas.md](cajas.md) y X es una muestra uniforme de $s\le C\sqrt k$ marcas de H, entonces la misma conclusión vale con probabilidad tendente a uno. En efecto, tomar una escala admisible $\delta\to0$ y $L=\delta R$. Hay $O(\delta k^2)$ pares de H a distancia a lo sumo L, por (3) de esa nota aplicado junto a cada marca. Cada par aparece con probabilidad $s(s-1)/(k(k-1))$. Por tanto $\mathbb E b_X(L)\ll\delta k=o(k\sqrt\delta)$, y la conclusión se sigue por Markov. Se pueden usar escalas del mismo rango que en la nota de recortes, por ejemplo $\delta$ diádica entre $E^{\varepsilon/(2d)}$ y el doble de ese número.

Lo que falla es un tope simultáneo en todas las ventanas de todas las extensiones, incluso si sólo se controla una escala elegida de antemano en el segundo caso. Tener muchas marcas en una ventana concreta no impide que los huecos de las sumas en otra región sean enormes. Las ampliaciones así obtenidas pueden tener tamaño $o(k)$ y dejan a propósito una zona vacía al separar los bloques. El umbral para la cota local aleatoria queda entre las potencias $1/2$ y $2/3$ de k, sin afirmar optimalidad de ninguno de los dos exponentes.
