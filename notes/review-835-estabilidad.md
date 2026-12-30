# Control de la estabilidad por intercalados

30 de diciembre de 2026 UTC. Leí [estabilidad](835/estabilidad.md) en la versión con los parámetros 10000, 584 y 216. No encontré defecto invalidante.

La media de las distancias del cuadrado a la identidad quita cuatro posiciones por intercalado al usar ambos órdenes de las filas, y la diagonal de pares aporta cero. Al pasar de $F_iF_j$ a $F_i^{-1}F_j$ y de $F_jF_i$ a $F_j^{-1}F_i$ se comparan permutaciones inversas, por lo que la pérdida media es la indicada. En la cadena con base aleatoria, l es uniforme condicionado a o y j, porque $F_i(F_j(o))$ es uniforme variando i. Se conserva también la independencia respecto del índice a. Para i y o fijos la asignación j a l es biyectiva y para i,j,o fijos la evaluación en $F_a(o)$ es el promedio de Hamming. Las tres pérdidas dan (2).

Los buenos se cuentan por dos aplicaciones de Markov con pérdidas $576\delta$ y $8\delta$. El índice b cumple ambas condiciones y su presencia garantiza que los buenos están en T. Para dos elementos de T se puede evaluar el coste de ambos sobre un mismo índice con suma a lo sumo 1/16. Las dos suertes de distancia se separan, y la aproximación de un producto admite algún par de buenos por inyectividad de la asignación de índices. Las dos asociaciones pueden formarse eligiendo los representantes iniciales para los tres factores y cualquier redondeo de los productos iniciales. Cada lado dista del producto real a lo sumo 1/4 y los resultados son equivalentes. Inversos e identidad se obtienen tomando los representantes exactos para esas operaciones.

Cada par de buenos utilizado para mejorar un representante incluye una sola vez ese par entre todas las clases. Su cociente está en la misma clase porque 1/8 es menor que la separación. La suma total de costes es a lo sumo 36δ n, por lo que el recuento con umbral 1/6 pierde a lo sumo 216δ n² parejas. Los elementos con cuadrado identidad constituyen más de tres cuartas partes aun en el peor extremo de la desigualdad. Su intersección con un traslado tiene más de la mitad de los elementos, de donde se obtiene que cada uno de ellos es central. No se usó el homomorfismo de elevar al cuadrado antes de tener conmutatividad.

## Ajuste de parámetros

La misma prueba admite $\delta\le1/1600$, $N\le n(1+90\delta)$ y aun $N\ge n(1-33\delta)$.

* Declarar buenos sólo por $d(F_i)\le 1/28$, perdiendo a lo sumo $252\delta n$ filas. Para T la distancia es a lo sumo 1/7 o al menos 6/7. Redondear cada producto con error $\kappa=21/100$. En la asignación se conserva al menos una fracción $1-100/147>504/1600$ de pares con esa precisión. Hay un par de buenos. Las distancias entre las elecciones están acotadas por $2\kappa+2/7<6/7$, y entre las dos asociaciones por $4\kappa<6/7$.
* En ambas rondas del recuento de representantes usar el umbral 2/5. La disjunción se conserva porque $4/5<6/7$. En la primera quedan al menos $1-5/28-504/1600>1/2$ de los pares con los dos índices buenos. La suma de costes sigue acotada por $36\delta n$. La segunda ronda pierde a lo sumo $90\delta n^2$ pares. Las filas buenas con $s_i\le\kappa$ siguen dando elementos de cuadrado identidad y son al menos $(1-257\delta)n$. Su cociente frente al máximo N supera 3/4.
* Para la cota inferior final tomar todas las filas con $d(F_i)\le (2/5)(1-504/1600)=0.274$. En la asignación de cada una hay al menos $(1-504/1600)n$ pares de buenos. Alguno tiene coste a lo sumo 2/5 por la cota de la media. Enviar i a la clase del cociente de esos dos buenos, que dista de $F_i$ a lo sumo 2/5. Dos filas distintas no comparten imagen porque $4/5+1/7<1$. Hay al menos $(1-9\delta/0.274)n\ge(1-33\delta)n$ filas en esa selección.

## Etiquetas de §4

La asignación de las tres clases es inyectiva por latinidad. Para una base fija o y cualquier j, la ley de l es uniforme al variar i. La base de baja media existe por la demostración de §1 antes de minimizar sobre las permutaciones. La comparación con el umbral de redondeo y la cota 799 pasan.

Se puede bajar el coste a 116. Para $d(F_i)/0.685\le0.42$ elegir un representante $g_i=F_vF_u^{-1}$ en T a distancia de $F_i$ a lo sumo $d(F_i)/0.685$. Existe al promediar en la asignación óptima sobre los pares de buenos, que son al menos $0.685n$. Dos clases iguales exigirían distancia entre filas a lo sumo $0.84+1/7<1$. Estas etiquetas retienen al menos $(1-33\delta)n$ índices. En la base elegida por §4, si
$$
          H(F_iF_j,F_l)+(d(F_i)+d(F_j)+d(F_l))/0.685\le0.42 ,
$$
las tres etiquetas existen, y el producto de $g_i,g_j$ dista a lo sumo 0.42 de $g_l$. Su redondeo, con error a lo sumo 0.21, dista por tanto a lo sumo 0.63 de $g_l$, inferior a 6/7, y representa la misma clase. La pérdida total es a lo sumo $(9+27/0.685)\delta/0.42<116\delta$ sin un descuento adicional por las etiquetas descartadas.
