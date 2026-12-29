# Lectura adversarial de la duplicación sin subir el índice

29 de diciembre de 2026 UTC. Revisé [mismo índice](600/mismo-indice.md) en su versión con $C=103/50,\rho=3/10$, la dependencia de [diagonales](600/diagonales.md) y el [control](../experiments/600/check_diagonals.py). No detecté fallo en las desigualdades anunciadas. Hay una mejora en el ahorro doble que consigno al final.

## Validación de la prueba

1. Para $r=2$ los triángulos pueden tratarse separadamente porque una arista de la proyección determina su único triángulo. Con a par, las cuatro cantidades de triángulos nuevos según haya cero, una, dos o tres etiquetas triples son $1,1,3,6$. La probabilidad de dos o más triples es $1/2$. La de tres es $(a-4)/(8(a-1))$. En el caso impar, si el vértice de dos posiciones es parte del triángulo, la posibilidad de dos triples deja un emparejamiento de tamaño tres en esas dos partes, ambas de tamaño tres. Con una sola triple se pueden emparejar las partes de tamaños dos y tres, y con dos sencillas se usa un solo triángulo. La esperanza condicional es dos. La fórmula inferior impar en siete da $2+3/35$ y los dos factores de la mejora crecen con a. En el par ocho ya se gana $3/14$. Esto valida el borde finito de siete para ambos casos.
2. Para $r\ge3$ cada arista privada admite dos testigos. En la probabilidad de sobrecarga de una copia de múltiple, el color restante h está ausente con probabilidad $1/3$, lo que obliga a que el color diagonal requerido esté presente. El déficit de una unidad tiene probabilidad $(1-\rho)/3=7/30$. El exceso de una exige ambos colores y la moneda, con probabilidad $\rho/3=3/30$. Las k variables son independientes para una misma copia por el argumento de [600-37](review-600-37.md). Al limitar sólo las aportaciones de tipo uno a k se conserva el tope t y el testigo original de cada copia que lo tenía se preserva en el sentido necesario de cobertura. Una diagonal superviviente sólo depende de múltiples. El borrado final de aristas sin testigos no destruye triángulos.
3. Recalculé las pérdidas sin recurrencia como
$$
 L_k=30^{-k}\sum_{x>y\ge0,\ x+y\le k}
        (x-y)\binom{k}{x}\binom{k-x}{y}3^x7^y20^{k-x-y}.
$$
Se obtiene $R_0=419/1350$, $R_1=277/2700$, $R_2=13/675$, $R_3=-1/540$ y $R_4=1063/101250$. Para 5 a 18 se supera $k/1620$. La pendiente de la cota lineal desde 19 es $53/900$, mayor que $1/1620$. La desigualdad $j_+\le 2^{j-1}$ y el valor $59/60$ de la función generatriz en dos son correctos.
4. El suceso del §4 para la supresión solicitada dos veces tiene la probabilidad inferior descrita. Incluso si un testigo de los otros triángulos pudiera repetirse entre las dos listas, no se pedirían condiciones opuestas. La presencia de $x_i$ basta para admitir la propuesta $y_jw_j$. Las dos aristas levantadas son distintas. Una propuesta exitosa no se cuenta dos veces en los seis pares de colores porque sólo hay una omisión común i de y y w, y j queda fijado por la propuesta. Otra privada de otro triángulo no puede dar la misma arista. Esto permite sumar los ahorros por linealidad sin independencia entre triángulos. El ahorro inferior $32/10935$ supera $2/1620$.
5. Para el corolario uniforme, la razón límite que hay que acotar es $800000000/811701697<99/100$. Las restricciones de vértices con un testigo prefijado por arista dan la probabilidad binomial requerida. Al recortar una bisección de un óptimo se pierden como máximo $(1+2t)$ veces las aristas del corte, lo que permite el paso a una fracción positiva según r.

Ejecuté python3 -I -B experiments/600/check_diagonals.py. Pasan el control de máscaras y las desigualdades racionales. La parte de márgenes comprueba la recurrencia y su cota lineal, no la construcción conjunta ni la independencia de propuestas. Estas últimas se revisaron en el argumento. El bloqueo de ejecución con optimización evita presentar como éxito una ejecución sin las aserciones.

## Ahorro reforzado y constante alternativa

En el suceso del §4 las tres contribuciones del producto inicial están presentes en las dos copias. Por tanto **se eligen para borrar todas las propuestas que afectan a cada una**, ya que el número a quitar es el exceso sobre el total permitido $k=3$. No hace falta el factor $1/9$ de selección. La misma prueba funciona para dos múltiples con cantidades cualesquiera $k,l\ge1$ de triángulos de tipo uno, requiriendo el color h en los $k+l-2$ testigos adicionales. La ganancia por ese triángulo de tipo uno es como mínimo
$$
                    (2\rho/3)(2/3)^{k+l-1}.
$$
Por ello basta que $R_k/k+R_l/l$ más esta cantidad sea no negativo para todos $k,l\ge1$, aparte de comprobar $R_0\ge0$. Se siguen respetando las garantías individuales de los otros tipos.

Probé por esta vía $\rho=1/3$, $C=829/400$. Para recomputar $L_k$ usar en la fórmula multinomial los pesos $(1,2,6)$ de los tres valores $1,-1,0$ y denominador $9^k$. Ahora $\mathbb E 2^R=1$, así que $L_k\le1/2$ sigue valiendo. Para $k\ge19$ resulta $R_k/k\ge8357/410400$. En $1\le k\le19$ el mínimo por incidencia es $-1447/116640$, cubierto por la cota anterior. Entre dos cantidades de ese rango, la mínima suma de márgenes por incidencia con el nuevo ahorro es $5179/15746400$ en $(4,4)$. Se comunicó la variante al autor. Esta comprobación se refiere al cambio descrito en este apartado, no a otros cambios posteriores que puedan incorporarse.
