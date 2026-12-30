# Los cuadrados de los cambios no pueden ser todos máximos ni localmente

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Supongamos que $4\mid k$, $k\ge4$, y que hay una partición de Erdős 835, con colores denotados por $c$. Para cada bloque B escribir
$$
          L_B(i,x)=c(B-i+x),\qquad i\in B,\quad x\notin B.
$$
Se trata de un cuadrado latino de orden k sobre los colores distintos de $c(B)$. En efecto, los vecinos en la misma fila son todos adyacentes entre sí y también a B. Lo mismo ocurre en la misma columna.

En dos filas distintas i,j la correspondencia de columnas por igualdad de símbolos es una permutación sin puntos fijos. Llamar defecto $d_B(i,j)$ al número de sus puntos en ciclos de longitud mayor que dos. Cada ciclo de longitud dos da exactamente un subcuadrado latino de orden dos o intercalado de esas filas, por lo que un defecto cero equivale a tener $k/2$ intercalados. La cota de $k^2(k-1)/4$ intercalados por cuadrado latino es clásica.

## 1. Restricción de tres bloques

Para cualquier X de $k+1$ puntos y cualesquiera tres u,v,w distintos de X,
$$
      d_{X-u}(v,w)+d_{X-v}(u,w)+d_{X-w}(u,v)\ge 6.               \tag{1}
$$
Esto exige a lo sumo dos bloques con el máximo clásico de intercalados dentro de X. En particular, a lo sumo dos pueden ser isótopos de la tabla de un grupo abeliano elemental de exponente dos.

Etiquetar los colores por X de modo que $c(X-u)=u$. Escribir Z para el exterior de X. Para cada pareja u,v en X hay una biyección
$$
          f_{uv}:Z\longrightarrow X\setminus\{u,v\},\qquad
          f_{uv}(x)=c(X-u-v+x).
$$
En efecto, las extensiones en un punto del conjunto de $k-1$ elementos dan todos los colores. Además $f_{uv}(x)\ne f_{uw}(x)$ para v,w distintos de u y entre sí, por adyacencia.

Si al menos dos defectos de (1) son positivos, cada uno cuesta al menos cuatro por paridad y se termina. Si no, suponer cero los dos primeros. Escribir $f=f_{uv},g=f_{uw},h=f_{vw}$. Las dos filas v,w del primer cuadrado se leen sobre $Z\cup\{u\}$ como f,g prolongadas por los valores v,w en u. La correspondencia es una involución. Por tanto el compañero de u en esa involución es el punto z que cumple $f(z)=w$, $g(z)=v$. En el segundo cuadrado con filas u,w, las funciones f,h se prolongan por los valores u,w en v. Su involución vuelve a emparejar v con z por $f(z)=w$, así que $h(z)=u$. En el tercer cuadrado las prolongaciones de g,h toman u,v en w, y por tanto w y z forman también un ciclo de longitud dos.

Restringidas a $Z'=Z\setminus\{z\}$, las tres funciones son biyecciones a $X\setminus\{u,v,w\}$. Las permutaciones
$$
                   A=f^{-1}g,\qquad B=f^{-1}h
$$
de $Z'$ son involuciones sin puntos fijos por lo anterior y $A(x)\ne B(x)$ por adyacencia. En el tercer cuadrado la correspondencia restringida es $g^{-1}h=AB$. La unión de los emparejamientos A y B consiste en ciclos alternados de longitud al menos cuatro. Como $|Z'|=k-2\equiv2\pmod4$, uno de los ciclos tiene longitud $2l$ con l impar de al menos tres. El producto AB forma en él dos ciclos de longitud l, dando al menos seis puntos de defecto en el tercer cuadrado. Esto prueba (1).

## 2. Consecuencias

Al sumar (1) sobre las ternas de X, la media del número de intercalados de los cuadrados $L_{X-u}$ es a lo sumo
$$
             \frac{k^2(k-1)}4-\frac{k(k-1)}2
                       =\frac{k(k-1)(k-2)}4.
$$
Cada defecto aparece una vez y cada par de puntos de defecto descuenta una unidad frente al máximo, contando las pérdidas globalmente. El mismo enunciado rige por columnas para los bloques que contienen un conjunto fijo de $k-1$ puntos, por el [complemento](triples.md), que transpone sus cuadrados. La densidad global de bloques que alcanzan el máximo es a lo sumo $2/(k+1)$, por promedio sobre X. Las restricciones admiten defectos y no excluyen una partición.

## 3. Una cota distinta con las dos direcciones a la vez

La media **global** de intercalados baja aún a
$$
                         \frac{k^2(k-1)(k-4)}{4(k+2)} .                        \tag{2}
$$
Fijar Y de $k+2$ puntos y etiquetar cada arista ab por $c(Y-a-b)$. Es una factorización del completo en $k+1$ emparejamientos perfectos, pues todas las aristas por un mismo vértice tienen distinto color. Para cada par de colores distintos, su unión tiene a lo sumo $(k-4)/4$ ciclos de longitud cuatro. En efecto, tiene que contener un ciclo alternado de longitud al menos seis, pues $k+2$ no es múltiplo de cuatro.

Cada ciclo de cuatro alternado de estos da dos intercalados. Elegir uno de sus dos pares de puntos opuestos x,y. Con $B=Y-x-y$ usar x,y como columnas y los otros dos puntos del ciclo como filas. Las cuatro celdas corresponden a las aristas del ciclo, con x e y intercambiados. Y todo intercalado determina un solo Y al añadir las dos columnas a B, y un ciclo específico de esos dos colores. Por consiguiente para **cada par de colores** la media de intercalados de ese par sobre todos los B es a lo sumo
$$
              \frac{\binom{2k}{k+2}}{\binom{2k}k}\,\frac{k-4}2
               =\frac{k(k-1)(k-4)}{2(k+2)(k+1)}.
$$
Al sumar se obtiene (2). No se ha obtenido esta segunda pérdida para cada X individual.

## 4. Un torneo de signos incluso sin hipótesis módulo cuatro

Ahora basta que k sea par. Medir el signo de las filas del cuadrado latino tras escoger un orden de columnas y un orden de colores. Si se cambian esas convenciones, todos los signos del cuadrado cambian por el mismo factor. Para cada X como antes, **a lo sumo dos** de los $k+1$ cuadrados tienen todas sus filas del mismo signo. En particular vale la cota para los cuadrados isótopos de una tabla de grupo cuyas traslaciones sean pares.

En efecto, a las biyecciones $f_{uv}$ de §1 se añaden dos posiciones iniciales que toman los valores u y v en ese orden. Son entonces biyecciones entre dos conjuntos ordenados de tamaño $k+1$, de signo $e_{uv}$. Se cumple $e_{uv}=-e_{vu}$ por permutar sólo dos posiciones. Para u fijo, al quitar la primera posición y su imagen u, el factor de signo es constante. Lo que queda es exactamente la fila v de $L_{X-u}$, ordenando las columnas con u primero. Por tanto orientar de u hacia v si $e_{uv}=1$ define un torneo cuyas filas de signos son las de los cuadrados, con posible cambio común de signo para cada cuadrado. Sólo puede haber una fuente y un sumidero. La parte de permutaciones se ha [comprobado en Lean](lean.md).

Si el torneo contiene t ternas cíclicas, el total de pares de filas con signo opuesto es exactamente $\binom{k+1}3+2t$ sobre los cuadrados de X. Cada terna transitiva tiene un vértice intermedio y cada terna cíclica tiene tres. En las hipótesis de §1 toda pareja con signos opuestos tiene defecto positivo porque $k/2$ transposiciones darían signo positivo. Por ello las ternas cíclicas aportan al menos doce en lugar de seis en (1).
