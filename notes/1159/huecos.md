# Un producto de rectas que sólo sobrevive en los huecos

29 de diciembre de 2026 UTC. Refuerzo del caso con puntos no cubiertos en [las secantes intermedias](secantes.md). La idea es forzar concentración en una curva para un subconjunto concreto. No se presupone la [hipótesis de concentración para todos los conjuntos con tope](https://erdosproblems.ai/wiki/problems/set_systems/E1159).

## Proposición

En $\operatorname{PG}(2,p)$, con p primo suficientemente grande, fijar $C\ge4$ independiente de p. Sea S un conjunto de s puntos que encuentra a cada recta en al menos uno y a lo sumo C puntos. Tomar las t rectas con entre dos y $C-1$ puntos de S. Si dejan algún punto de S sin cubrir, entonces
$$
 t\ge 2p-\max\left\{\frac{s-1}{2(C-1)},\frac p3\right\}-O_C(\sqrt p).       \tag{1}
$$
En particular para $C=4$ y $s=2p+O(\sqrt p)$ se tiene $t\ge 5p/3-O(\sqrt p)$.

Llamar W al conjunto de todos los puntos del plano sin cubrir. En cualquier P la suma de los tamaños de las intersecciones con S de su haz es $s+p{\bf1}_{P\in S}$. Si $P\in W$, es congruente con $p+1$ módulo $C-1$ porque sólo hay intersecciones de tamaños uno y C. Al haber un punto de W en S y no ser p múltiplo de $C-1$, resulta $\varnothing\ne W\subseteq S$. Además $s\le1+(C-1)(p+1)$ contando las rectas por un punto de S.

## Separación de conjuntos finitos en el plano

Trabajamos sobre una clausura algebraica K de $\mathbb F_p$, fijando representantes de los puntos proyectivos. Un separador de un punto en un conjunto finito es una forma homogénea no nula en ese punto y nula en todos los demás del conjunto.

**Lema 1.** Dos formas homogéneas coprimas de grados positivos u,v tienen a lo sumo uv ceros proyectivos comunes. En cualquier conjunto de esos ceros hay separadores de grado $u+v-2$.

En efecto, sea $R=K[X,Y,Z]$ y sean f,g las formas. La dimensión de la parte de grado j del cociente $R/(f,g)$ es
$$
 D(j)-D(j-u)-D(j-v)+D(j-u-v),\qquad
 D(i)=\begin{cases}\binom{i+2}2&i\ge0,\\0&i<0.\end{cases}
$$
La intersección de los dos espacios de múltiplos está formada por los múltiplos de fg, por coprimalidad. La dimensión vale uv a partir de $j=u+v-2$. En todo subconjunto finito de los ceros comunes la evaluación desde el cociente tiene rango lleno para grados suficientemente grandes. Para cada punto basta multiplicar, por cada otro punto, una forma lineal que pase por el otro y no por el elegido. Se puede subir el grado con factores que no se anulen en el punto elegido. Esto limita el tamaño de cualquier subconjunto finito a uv.

Elegir una recta que evite todos los ceros comunes, posible sobre el cuerpo infinito K, y denominar Z a su ecuación en coordenadas adaptadas. La multiplicación por Z en el cociente es inyectiva. Si $ZH=Af+Bg$, al reducir módulo Z se tienen dos formas binarias $\bar f,\bar g$ coprimas, pues no tienen cero proyectivo común. Ambas son no nulas porque de anularse una la otra tendría alguna raíz por ser de grado positivo sobre K. Por tanto $\bar A=\bar T\bar g$, $\bar B=-\bar T\bar f$. Levantar T, reemplazar A por $A-Tg$ y B por $B+Tf$ y cancelar Z prueba que $H\in(f,g)$. En grados a partir de $u+v-2$ la multiplicación es biyectiva por igualdad de dimensiones. Como en los puntos de evaluación Z no vale cero, se pueden bajar los separadores de grado alto hasta el exigido. $\square$

**Lema 2.** Sea W un conjunto no vacío de $O_C(p)$ puntos que no admite separadores de ningún punto en grado $d\ge p/4$. Sea F una forma no nula de grado mínimo n que se anula en W. Entonces $n=O_C(1)$. Para cada componente irreducible de F de grado a, al menos
$$
                             ad-O_C(1)                                  \tag{2}
$$
puntos de W pertenecen a esa componente y a ninguna otra.

Primero $n=O_C(\sqrt p)$ por el número de coeficientes de una forma. Por minimalidad F no tiene factores repetidos. Poner $m=d-n+2$, que para p grande supera n. Toda forma G de grado m que se anule en W es múltiplo de F. En efecto, si no, sea J el máximo común divisor de F y G, de grado $j<n$. Fuera de la curva de J los puntos de W son ceros comunes de las formas coprimas $F/J,G/J$ y hay al menos uno por minimalidad. El lema 1 proporciona un separador de uno de esos puntos en el conjunto exterior. Multiplicado por J separa el punto en W y tiene grado $n+m-j-2\le d$. Subir a grado d si hace falta da una contradicción.

Por tanto $|W|\ge D(m)-D(m-n)=n(m+(3-n)/2)$ contando condiciones de evaluación en grado m. De aquí $n=O_C(1)$. Sea f un factor irreducible de grado a. Una forma de grado $m-n+a$ que se anule sobre los puntos de W exclusivos de f se convierte, al multiplicarla por $F/f$, en una forma de grado m nula en W. Ha de ser divisible por f antes de multiplicar. El número de puntos exclusivos es entonces al menos $D(m-n+a)-D(m-n)=ad-O_C(1)$. $\square$

## Aplicación al producto de rectas

Tomar H producto de las t ecuaciones lineales, de modo que W es exactamente el soporte de sus valores en el plano racional. Si $t>2p-2-p/4$, la conclusión (1) ya vale para p grande. En otro caso poner $d=2p-2-t\ge p/4$. Para toda forma G de grado d sobre K,
$$
                   \sum_{P\in W} H(P)G(P)=0.                            \tag{3}
$$
Elegir representantes racionales. El grado de HG es $2(p-1)$, así que el producto no cambia al multiplicar un representante por un escalar racional no nulo. La suma sobre todos los vectores de $\mathbb F_p^3$ es $p-1$ veces la suma proyectiva. Pero la suma vectorial es cero monomio a monomio, pues para una contribución no nula los tres exponentes deberían ser múltiplos positivos de $p-1$. Esto demuestra (3). Como H no se anula en W, no hay separadores en grado d.

Aplicar el lema 2 y tomar cualquier componente de grado a de la curva de grado mínimo. Se define sobre $\mathbb F_p$. De lo contrario al elevar los coeficientes a p se obtiene una forma irreducible no proporcional, y todos los puntos racionales comunes quedarían limitados por $a^2$ según el lema 1, en contradicción con (2). Aquí se normaliza un coeficiente no nulo a uno para detectar si la forma está definida sobre el cuerpo base.

* No puede ser recta, por el tope C y (2).
* Si es una cónica, tomar uno de sus puntos P en W. En cada recta que lo une a otro punto de W de la cónica se encuentran exactamente C puntos de S, pues P no está cubierto por las secantes intermedias. Ninguna de esas rectas contiene tres puntos de la cónica por el lema 1. Por tanto la cónica contiene a lo sumo $1+(s-1)/(C-1)$ puntos de W. Se deduce $d\le (s-1)/(2(C-1))+O_C(1)$.
* Si $a\ge3$, la [cota de Aubry y Perret, corolario 2.5](https://api.pageplace.de/preview/DT0400.9783110811056_A19979170/preview-9783110811056_A19979170.pdf#page=17) para una curva plana absolutamente irreducible, incluso singular, limita el número de puntos racionales a $p+1+(a-1)(a-2)\sqrt p$. Por (2), $d\le p/3+O_C(\sqrt p)$.

Esto prueba (1). $\square$

El producto aquí usado se anula fuera de W por la definición del conjunto de puntos no cubiertos. La misma justificación no da un producto de grado inferior a $2p$ con soporte en S cuando las rectas intermedias son más numerosas, ni asegura que W sea no vacío. La condición sobre los momentos no se impone al conjunto S entero.
