# Signos de los emparejamientos con un punto distinguido

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Sean $k\ge4$ par, $|V|=2k$ y A un sistema $S(k-1,k,2k)$. Por [complemento](triples.md), sus bloques se agrupan en $q=\binom{2k}k/(2(k+1))$ parejas. Etiquetarlas en cualquier orden con un conjunto común X de q elementos. Escribir $A(x,i)$ para el bloque de la pareja x que contiene i.

## 1. Signo de un sistema

La aplicación
$$
        h_A:X\times V\to\binom{V}{k-1},\qquad
        h_A(x,i)=A(x,i)\setminus\{i\}
$$
es biyectiva. Ordenar de cualquier manera ambos lados y escribir $\epsilon_A$ para su signo. Este signo no depende del etiquetado de las parejas, pues cada permutación de X actúa en $2k$ copias. Cambiar la convención de orden afecta a todos los signos por el mismo factor.

Para dos sistemas A,D en V, **admitiendo solapamiento**, definir $g_i^{AD}(x)=y$ cuando
$$
                        h_A(x,i)=h_D(y,j)
$$
para cierto j. Entonces cada $g_i^{AD}$ es biyectiva y
$$
                 \prod_{i\in V}\operatorname{sgn} g_i^{AD}
                         =\epsilon_A\epsilon_D .                 \tag{1}
$$

En efecto, si $j=i$, la pareja x coincide con y como pareja de bloques. Entonces $h_A(x,t)=h_D(y,t)$ para todo t. En el otro caso $A(x,i)=Z+i$ y $D(y,j)=Z+j$ con $i,j\notin Z$. Tomando los complementos y quitando j e i respectivamente se obtiene
$$
               h_A(x,j)=V\setminus(Z+i+j)=h_D(y,i).
$$
Así para cada x la función $r_x:i\mapsto j$ es una involución. Es la identidad o no tiene puntos fijos. En este último caso se compone de k transposiciones, de modo que siempre tiene signo positivo. Al componer $h_D^{-1}h_A$ por la derecha con $(x,i)\mapsto(x,r_x(i))$ queda exactamente $(x,i)\mapsto(g_i^{AD}(x),i)$. Esto prueba ambas afirmaciones. La aplicación inversa en la fibra de i es $g_i^{DA}$ por la misma simetría.

**Corolario.** Para un circuito de sistemas $A_0,A_1,\ldots,A_s=A_0$, el producto sobre i de los signos de las permutaciones
$$
                P_i=g_i^{A_{s-1}A_s}\cdots g_i^{A_0 A_1}
$$
es positivo. En particular, el número total de ciclos de longitud par entre todas las $P_i$ es par. Basta multiplicar (1). La afirmación se mantiene para circuitos con repeticiones e intersecciones.

## 2. Tres clases disjuntas

Ahora tomar tres sistemas disjuntos A,D,C y el circuito A,D,C,A. Dado i, hacer de $h_A(x,i)$, y análogamente de las otras dos familias, vértices del grafo de Kneser de los subconjuntos de tamaño $k-1$ de $V\setminus\{i\}$. Dos vértices son vecinos cuando son disjuntos. No hay aristas dentro de una clase. En efecto, dos bloques de una misma clase que compartan sólo i darían, al complementar uno de ellos, dos distintos con $k-1$ puntos comunes. Del argumento de (1), $h_A(x,i)$ y $h_D(g_i^{AD}(x),i)$ son disjuntos. Todo vecino de otra clase se obtiene así porque el complemento del bloque vecino debe extender al primer vértice. Las clases son disjuntas incluso como familias de vértices, por lo que el subgrafo inducido consiste en ciclos y recubre el triángulo de colores. Si se toman todas las clases de una partición se recubre análogamente el completo.

Un ciclo de longitud l de $P_i$ produce una componente de longitud $3l$. Si l es impar, $3l\ge 2k-1$. Cada arista deja fuera exactamente un punto y a lo largo de una vuelta impar cada punto debe quedar fuera al menos una vez, pues en caso contrario su indicador alternaría siempre. En particular si q es impar, cada elección de i exige al menos un ciclo impar de longitud $\ge(2k-1)/3$ en $P_i$. Esto sucede cuando k es potencia de dos por la valoración del binomial central.

## 3. El primer tipo de ciclo par

Existe una correspondencia entre los ciclos de longitud dos de $P_i$ y las particiones
$$
                V=R\sqcup S\sqcup T,\quad |R|=|S|=k-2,\quad
                |T|=4,\quad i\in T,                              \tag{2}
$$
con R y S sin ordenar y la condición siguiente. Los seis bloques $R+e$, con e una pareja de T, están en las tres familias y cada una recibe dos aristas opuestas de T. Por complemento, usar S en lugar de R da la misma condición y los mismos colores. Es una subfactorización de orden cuatro.

En efecto, en un ciclo de seis vértices del grafo de Kneser, anotar en cada arista el único punto omitido. Un punto omitido aparece un número par de veces, porque las demás aristas invierten su indicador. Entre dos apariciones consecutivas hay un número par de aristas, pues el indicador en los extremos de una omisión es cero. Tampoco puede repetirse inmediatamente la etiqueta, pues eso obligaría a volver al vértice anterior. Por tanto cada etiqueta presente aparece dos veces, en posiciones opuestas. Hay tres etiquetas distintas a,b,c. Los otros puntos alternan en dos grupos R y S. En el ciclo las tres etiquetas ocupan exactamente dos vértices cada una y estos son opuestos, porque las dos omisiones de esa etiqueta están enfrentadas. Así, tras renombrar, los vértices son
$$
                   R+a,\ S+b,\ R+c,\ S+a,\ R+b,\ S+c.
$$
Las parejas de vértices opuestos tienen el mismo color. Añadir i para volver a los bloques y complementar los de lado S da precisamente (2) con $T=\{i,a,b,c\}$. Recíprocamente estos seis vértices de (2) forman el hexágono indicado, que por unicidad del vecino de cada color es una componente entera. Se recuperan T y los dos lados sin elegir una orientación del hexágono.

**Consecuencia.** Al sumar sobre i, el número de ciclos de longitud dos en las $P_i$ es cuatro veces el número de particiones (2) sin la marca i. Así, en el corolario de §1 para tres clases disjuntas, el número total de ciclos pares de longitud al menos cuatro sigue siendo par. La cuenta es necesaria y no excluye todavía a las clases disjuntas.

## Control finito

[Programa](../../experiments/835/cover.py), ejecutado el 29 de diciembre de 2026 UTC. Se comparó un sistema A fijo con toda su órbita por reetiquetado de puntos. Para cada D se calculó el vector de signos de $g_i^{AD}$ y se comprobó (1). Para $k=4$ había 30 miembros y ocho disjuntos de A. Para $k=6$ había 5040 miembros y 144 disjuntos de A. En ninguno de los dos casos hubo dos de esos sistemas disjuntos entre sí y disjuntos de A. Por ello el código de control de subfactorizaciones no llegó a ejecutarse sobre ninguna terna disjunta. También se probaron 120 ternas aleatorias por orden sin exigir disjunción. La paridad total concordó con la fórmula.

Un control adicional de los signos individuales dio una coincidencia mayor. En los dos órdenes ensayados, para cada D el signo fue constante al variar i. No se ha deducido de los axiomas tal constancia individual en general. El [segundo resultado](pfaffiano.md) calcula el producto sobre todas las parejas de colores para cada i, suponiendo una partición completa.
