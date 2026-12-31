# Proteger un intervalo entero y todas las progresiones de una banda multiplicativa

31 de diciembre UTC. [Antecedentes](frontera3.md). Usamos las comparaciones binarias y sus inversas como en [Montero, Two nested cuts](https://raw.githubusercontent.com/mocca95/erdos-195-inversions/main/nested.tex). Las únicas progresiones que contamos tienen paso no nulo, de cualquier signo, y se piden como subsucesiones.

## 1. Enunciado

Dados los enteros $M\ge0$ y $R\ge 10$ hay una biyección de los naturales a los enteros con las tres propiedades siguientes.

* No aparece ninguna progresión de cinco términos en orden.
* El intervalo $[-M,M]$ es un segmento inicial de la lista y **ninguna progresión de cuatro términos en orden tiene ni siquiera un punto en él**.
* En toda progresión de cuatro términos en orden el máximo de los módulos supera R veces el mínimo.

Además cada x tiene puesto $O_{M,R}((1+|x|)^{C(M,R)})$ para cierta constante finita. En particular pueden protegerse también todas las dilataciones enteras de cualquier familia finita prescrita de progresiones, tomando R suficientemente grande para las que no pasan por el cero. No es una solución de la pregunta, que exige una única enumeración sin cuaternas.

## 2. Construcción

Poner $m=2^j$ mínimo que supera a $2M$ y elegir en cada clase $s\bmod m$ un representante $a_s$ en $[-M,M]$ si existe. En otro caso usar el representante de módulo mínimo, el positivo en caso de empate. Los $a_s$ del segundo tipo podrían aparecer fuera del intervalo. Para evitar la valoración de cero, en **esas clases** tomaremos simplemente $v(x)=0$ para todo x. En las clases con representante interior, para $x\notin[-M,M]$ escribir
$$
                     v(x)=\nu_2(x-a_s)-j .
$$

Las clases tienen rangos $\pi(s)=0,\ldots,m-1$ ordenándolas por el primer bit distinto desde las unidades, con el cero primero. Llamamos **binario** a esa regla, válida también en los enteros (residuos sucesivos para los negativos). En cualquier progresión, el bit de índice $\nu_2(h)$ del paso h alterna, siendo constantes todos los inferiores en la progresión. Por ello las comparaciones de parejas consecutivas alternan en orden binario, y también en el inverso. Si $m\nmid h$ las comparaciones mediante $\pi$ cumplen esa misma regla.

Listar $[-M,M]$ en binario inverso. Ordenar el resto por la clave lexicográfica creciente
$$
        (D^{\pi(s)}(n(x)+v(x)),\ v(x),\ \text{desempate}),
        \qquad n(x)=1+\lfloor\log_R |x|\rfloor .
$$
Con $D>4(2+\log_2 R)$ entero. En empate de las dos primeras entradas romper primero por $\pi(s)$ y luego por el orden binario si n es par o por su inverso si n es impar. Entonces n es común dentro del último empate. El primer componente de la clave de x está entre $n(x)$ y $D^{m-1}(2+\log_2 R)n(x)$, pues $|x-a_s|\le2|x|$ cuando se usa la valoración. Esto prueba que tenemos una enumeración y la cota sobre los puestos.

Para exteriores x,y de módulos a razón a lo sumo R, los n difieren en a lo sumo uno. Por tanto la comparación de clases distintas siempre coincide con $\pi$. Dentro de la misma clase la comparación de valoraciones distintas respeta bajo esa misma condición de cercanía la menor primero, por la segunda entrada de la clave. Finalmente dentro de la misma clase y valoración manda n, con las dos orientaciones opuestas si se cruzan dos niveles.

## 3. Las exclusiones de cuatro términos

Para cuatro exteriores con razón máxima a lo sumo R, si el paso h no es múltiplo de m hay alternancia de comparaciones. Si van en una sola clase con representante interior y $\nu_2(h)\le\nu_2(x-a_s)$ para su primer término x, las valoraciones de las diferencias con el representante alternan entre $\nu_2(h)$ y valores mayores, así que tampoco hay orden. En el caso restante v es constante en las cuatro posiciones. Sus niveles n sólo pueden ser uno o dos consecutivos. Tres en un solo nivel no pueden estar en orden si son consecutivas en la progresión. Si hay dos en cada uno, la primera y la última pareja tienen la misma comparación binaria, pero nuestros dos niveles usan orientaciones opuestas. Esto prueba la tercera propiedad.

Si la progresión visita el segmento inicial, los puntos interiores han de ir antes de todos los exteriores. Tres interiores consecutivos son imposibles por el orden binario inverso. Desde el primer exterior y hasta el final los módulos crecen y el paso en valor absoluto es a lo sumo el doble del módulo de ese primer exterior. Los exteriores están por tanto a razón a lo sumo cinco entre sí.

Con dos interiores, $0<|h|\le2M<m$ y las comparaciones del primer y último par en el orden de la lista se oponen, por la regla de clases. Con un interior y tres exteriores, si $m\nmid h$ éstos alternan. Si $m\mid h$, el interior es precisamente el representante de la clase común. Las tres valoraciones de las diferencias de los exteriores con él son $\nu_2(h),\nu_2(h)+1,\nu_2(h)$ y no hay orden. Esto prueba la segunda propiedad.

## 4. Cinco términos

Finalmente, cinco términos en orden habrían de ser exteriores. Suprimir uno de módulo mínimo. Los otros cuatro satisfacen $|x|\ge|h|/2$, luego están a razón a lo sumo nueve. Si las posiciones alternan entre dos tipos L,H con todos los L conservados anteriores a todos los H conservados, la sucesión de cinco no puede aparecer en orden. En efecto ni LHLHL ni HLHLH se hacen crecientes con un borrado, por las dos inversiones disjuntas.

Para paso no múltiplo de m tomar los dos tipos según el primer bit en que se alterna. Para paso múltiplo y valoraciones no constantes, tomar los tipos de valoración del §3. Sólo queda el caso de clase y v constantes, donde los n son no decrecientes en una progresión en orden. Al eliminar aquel módulo mínimo se puede elegir el mínimo con índice más temprano, y los últimos cuatro n están entre dos niveles consecutivos. En efecto el máximo excede a lo sumo en uno a cualquiera de los cuatro n conservados, y hay al menos uno de ellos entre las dos primeras posiciones. El argumento de los dos niveles del §3 excluye entonces el orden de los últimos cuatro.

La progresión de cinco se excluye globalmente. La de cuatro todavía podría tener un término fuera de las bandas de los otros tres.

Lecturas independientes de [la prueba](../review-195-cinco.md) y [los radios](../review-195-radios.md).
