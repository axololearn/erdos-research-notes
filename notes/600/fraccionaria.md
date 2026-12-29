# Número cromático fraccionario de los emparejamientos sin testigo

29 de diciembre de 2026 UTC. Refuerzo de la condición cromática para el salto de $F_2$ a $F_3$. Sea G de orden n con un triángulo por arista, $g=F_3(n)-e(G)$ y X un independiente de tamaño $l\ge1$.

Las aristas de $G-X$ que pierden su testigo forman un conjunto U de tamaño $s=\sum_{x\in X}d_G(x)/2$. En efecto, cada triángulo que toca X tiene exactamente un vértice en X y los triángulos son disjuntos en aristas. Sobre U formamos un grafo de incompatibilidades J. Dos posiciones están unidas si sus aristas comparten extremo o una arista de $G-X$ une un extremo de cada una. Un independiente de J es exactamente un emparejamiento inducido en $G-X$ formado por aristas de U.

## Cota finita

Tomar una lista de q independientes de J, con repeticiones permitidas, que cubren cada posición al menos t veces, con $1\le t\le q$. Poner $p=t/q$. Se tiene
$$
 g\ \ge\ s\left(2-5(1-p)^l-2lp(1-p)^{l-1}\right).                 \tag{1}
$$
Si sobran ocurrencias de alguna posición, suprimirlas de sus respectivos independientes para que todas aparezcan exactamente t veces.

En cada centro de X elegir uniformemente uno de los q independientes, con elecciones independientes entre centros. Cada posición se asigna a los dos primeros centros que la eligieron, o a los que haya si hay menos de dos. Borrar todas las aristas incidentes en X y las de U no asignadas. Conectar cada centro a las puntas de las posiciones que recibe.

Cada centro ve un emparejamiento inducido, pues recibe una parte de su independiente. Las nuevas incidencias tienen un solo triángulo. Las aristas de U retenidas ven uno o dos centros, sin otros testigos. Las demás aristas de $G-X$ conservan su único triángulo, que estaba entero fuera de X y por tanto no contenía ninguna arista de U. No pueden ganar un testigo de X por la condición de emparejamiento inducido.

Cada posición antes aportaba tres aristas contando las incidencias al centro. Ahora aporta 0, 3 o 5 según la elijan cero, uno o al menos dos centros. Las probabilidades de los dos primeros casos son $(1-p)^l$ y $lp(1-p)^{l-1}$. La ganancia media da (1). No hace falta independencia entre posiciones.

## Consecuencia

Para $s>0$ el número cromático fraccionario $\chi_f(J)$ es el ínfimo de los cocientes $q/t$ anteriores. Equivalentemente, se dan pesos no negativos a independientes con peso de cobertura al menos uno en cada posición, minimizando el peso total. Una lista da pesos múltiplos de $1/t$. En el otro sentido, se pueden redondear los pesos por arriba a múltiplos de un mismo $1/t$ con error total arbitrariamente pequeño, pues J es finito. Por continuidad, (1) vale con $p=1/\chi_f(J)$.

Si $l\to\infty$ y $g=o(s)$, necesariamente
$$
     \chi_f(J)\ \ge\ (1/\lambda_0-o(1))l,\qquad
      2e^{\lambda_0}=5+2\lambda_0,\qquad
       1/\lambda_0\simeq0.742171895 .
$$
En efecto el segundo miembro de (1) crece con p por acoplamiento de los aciertos. Para cualquier $\lambda>\lambda_0$ fijo, en $p=\lambda/l$ la ganancia por posición tiende a $2-(5+2\lambda)e^{-\lambda}>0$. La raíz positiva es única porque $2e^\lambda-2$ es positivo para $\lambda>0$. Se concluye que eventualmente $\chi_f(J)>l/\lambda$ para cada una de esas constantes. La coloración por centros originales da $\chi_f(J)\le l$. Una cota inferior sobre el número cromático ordinario no habría bastado para obtener esta conclusión.

Los [módulos de Lean](lean.md) prueban la ganancia entera condicionada a la lista exacta. Para $k$ entero no negativo, si el segundo miembro de (1) es al menos k se obtiene $e(G)+k\le F_3(n)$. La prueba usa una elección sucesiva que alcanza la media. La expresión real de (1) se sigue también directamente de la esperanza sobre todas las listas de elecciones como arriba. La interpretación por pesos y el límite se justifican en papel. No se sabe excluir los grafos con número cromático fraccionario grande.
