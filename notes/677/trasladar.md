# Rigidez del bloque mixto para k suficientemente grande

30 de diciembre de 2026 UTC. Usamos la notación de [reciprocidad](reciprocidad.md) y su prueba hasta la ecuación (5). Para todo k suficientemente grande, para todas las razones admisibles, se cumple la proposición de aquella nota. No se da el punto de enlace con su comprobación finita. Trabajamos sólo con las ecuaciones de símbolos.

## 1. Reflexiones en dos bordes

Sea B una solución de (5) y abreviemos $B(b_i,b_j)$ por $B(i,j)$. Puede suponerse que $r_p=0$ para todo primo entre $k/2$ y k, pues en otro caso ya se tiene generación por la involución del §3. Por $p=-1$ se tiene $B(i,j)=0$ en paridades iguales.

Llamar $L_a=b_a$ y $R_a=b_{k-a}$ para $1\le a<k/2$. Llamaremos distancia al índice a y lados a L,R. Para un primo $p>k/2$ con $p<k$, poner $c=k-p$. La matriz $T_p$ lleva un vector de distancia $a<c$ a su suma con el vector del lado contrario de distancia $c-a$, y anula los de distancia $a>c$ y el vector central si existe. Esto se obtiene directamente del emparejamiento de §3. Así, por (5),

* una entrada con distancias estrictamente a ambos lados de c es cero,
* para dos distancias menores que c se conserva la entrada al reflejar las dos y cambiar ambos lados.

En efecto se cancelan los dos términos identidad, y se aplica la igualdad resultante con uno de los índices ya reflejado. No se requiere simetría de B.

## 2. Traslado exacto

Supongamos que la menor de las dos distancias es $a\le .4k$, la mayor $a+d$. Para $d\ge .01k$ el teorema de los números primos proporciona c estrictamente entre ambas, incluso si el segundo vector es central, de modo que la entrada se anula. En lo sucesivo $0\le d<.01k$. Sin cambiar los lados ni la entrada podemos sustituir a por cualquier $a'\in [.23k,.26k]$ de igual paridad, manteniendo la diferencia de las distancias con su signo.

En efecto, escribir $h=a'-a$. Escoger el entero impar M más cercano a $3(1-z)k$, con $z=.35$ si $h\ge0$, $z=.46$ en otro caso. Aplicar [Vinogradov con sumandos casi iguales](https://arxiv.org/abs/1610.02017) a M y a $M-h$, impares de orden k. Usar los tres primos del primer grupo y los del segundo de modo alternado comenzando por el primero. Los seis valores de c son alternadamente $zk+o(k)$ y $zk+h/3+o(k)$, estrictamente entre cero y $k/2$. Tras cada pareja de pasos se suma $h/3+o(k)$ a ambas distancias, y tras las tres parejas el cambio es exactamente h.

Para comprobar que se permiten los pasos, antes de cada pareja la distancia mayor es a lo sumo $.27k+o(k)$ en la rama creciente y $.41k+o(k)$ en la decreciente. Queda por debajo del primer c. Tras la pareja la distancia menor prevista es al menos $.23k/3+o(k)$ si crece y $.23k+o(k)$ si decrece. Así el segundo c también es estrictamente mayor que las dos distancias intermedias.

Para $d\ge3$ podemos ahora elegir un c en $[.24k,.25k]$ y $a'=c-1$ o $c-2$ de la paridad correcta. Se obtiene la anulación por §1. Para $d=2$ lo mismo funciona si $a$ tiene paridad opuesta a c. Para B entre lados iguales, o k par, la paridad de los índices deja como único caso $d=1$. Entre lados distintos con k impar sólo quedan $d=0$ y $d=2$, este último con a par porque c es par.

## 3. Restricciones de los extremos

Para todo vector de distancia entera $j\in[.23k,.26k]$, la suma de su columna en B sobre cada lado por separado es cero. En efecto, tomar $c=.35k+o(k)$ procedente de un primo como antes. En la posición especial c tenemos $T_p b_c=e_c+e_k=\sum_{t=c}^{k-1} b_t$ y en p tenemos $T_p b_p=e_1+e_{p+1}=\sum_{t=1}^p b_t$. Por (5), cada suma parcial de la columna es cero porque su otro miembro empareja una posición especial con distancias j y $c-j$, demasiado alejadas. Como la columna sólo tiene soporte a distancia entre $j-2$ y $j+2$ del borde correspondiente, son precisamente las sumas por separado. Lo mismo se aplica a la traspuesta.

En particular para k impar y lados distintos con j impar la única entrada potencial, a distancia j en el otro lado, se anula. Por traslado vale para cualquier distancia impar en el borde de anchura $.4k$.

Para eliminar también las distancias pares en este caso, por traslado basta considerar $B(L_i,R_j)$ con $i=.245k+O(1)$, $j=i+O(1)$, ambos pares, y permitir intercambiar los lados. Tomar un primo $p=.18k+o(k)$ y $a=i-p$. Los vectores $L_a,R_j$ tienen la misma paridad de índice, de modo que (5) iguala
$$
 B(T_pL_a,R_j)=B(L_a,T_p R_j).
$$
Al expandir T sólo cuentan coordenadas de paridad opuesta a la de entrada. Si p no divide la distancia de entrada ni su complemento a k, estas coordenadas son los desplazamientos por múltiplos impares de p que permanezcan en $[1,k-1]$, por la fórmula de §4 de reciprocidad y $p^2>k$. Se cumplen ambas exclusiones para a y j por los cocientes de las constantes indicadas.

En el primer miembro los índices que cuentan en $T_p L_a$ son asintóticamente $.245k,.605k,.965k$, de modo que sólo queda el término de índice i por la restricción de distancias. En el segundo, los índices medidos desde la derecha están cerca de $.065k,.425k,.785k$. Sólo el primero puede contribuir y da cero porque a es impar y se trata de lados distintos. Las mismas cuentas reflejadas dan la otra orientación, pues $K_p$ conmuta con la inversión para p primo.

## 4. Identificación y centro

Quedan las entradas a distancias consecutivas. Fijar los dos lados ordenados, iguales o distintos, admitiendo los distintos sólo si k es par. Para el primer índice a distancia $i=.245k+O(1)$, las dos entradas con segundo índice a distancia $j=i\pm1$ son iguales, por la suma por lados aplicada a la traspuesta. Por traslado sólo podrían depender de la paridad de i. Pero aplicando la comparación precedente con $a=i-p$ y el segundo índice en su lado a distancia $j=i+1$ se obtiene
$$
                  B(X_i,Y_{i+1})=B(X_a,Y_{a+1}),
$$
donde X e Y denotan los lados fijados. Los dos vectores iniciales de (5) son de la misma paridad, y las mismas tres posiciones por expansión dejan sólo el primer término por distancias en cada miembro. Como cambia la paridad, queda una constante por pareja de lados. Al reflejar simultáneamente los dos en §1 con $c=.35k+o(k)$, la constante no cambia.

Así, en toda entrada con alguna distancia a lo sumo $.4k$, B coincide con una combinación $B_0$ de las formas usual y reflejada de §4 de reciprocidad, esta última sólo si k es par. Esto incluye la orientación con el primer índice apenas fuera del borde y el segundo en él, por el traslado del menor de ambos. Estas formas satisfacen (5) para cada primo en parejas de igual paridad, independientemente de $r_p$.

Poniendo $D=B-B_0$, tomar índices interiores $.4k<u,v<.6k$ de paridad opuesta y un primo $p=.35k+o(k)$. Con $x=u-p$ el índice x está en el borde y es de la misma paridad que v. Además $0<x<p$ y $2p<k-x<3p$. Por tanto el único desplazamiento por múltiplo impar de p desde x es precisamente a u, sin contribuciones de los extremos. Se sigue
$$
         D(u,v)=D(T_p b_x,b_v)=D(b_x,T_p b_v)=0.
$$
Esto completa la identificación en toda la matriz. El caso de algún $r_p$ no nulo y el de razón cuadrada se concluyen como en [reciprocidad §§4–5](reciprocidad.md), sin el cálculo de rango finito.
