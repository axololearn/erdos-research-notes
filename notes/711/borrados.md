# Proyecciones sucesivas y comparación con borrados independientes

29 de diciembre de 2026 UTC. Continuación de [etiquetas](etiquetas.md). La desigualdad de esta nota admite distintos cuerpos, incluso repetidos, y coeficientes inferiores elegidos en función de los parámetros ya observados. No necesita independencia entre las direcciones. La comparación es de entropía. No se afirma que se puedan recuperar coordenadas concretas con los porcentajes indicados.

## 1. Forma abstracta

Sea Q de ley arbitraria y soporte finito. Sean $V_i=V_i(Q)$ variables discretas para $1\le i\le s$. Tomar parámetros $Z_i$ finitos independientes entre sí y conjuntamente independientes de Q. Considerar salidas
$$
              Y_i=Y_i(Q,Z_1,\ldots,Z_i).
$$
Supongamos que, para cada prefijo fijo $z_{<i}$ y **cada** ley de Q independiente de $Z_i$ sobre el mismo alfabeto, se tiene
$$
              H(Y_i(Q,z_{<i},Z_i)\mid Z_i)\ge \alpha_i H(V_i),         \tag{1}
$$
con $0\le\alpha_i\le1$. Escribir $Y=(Y_1,\ldots,Y_s)$, $Z=(Z_1,\ldots,Z_s)$. Para un subconjunto R de índices denotar por $V_R$ la tupla de sus variables. Seleccionar R independientemente de todo lo anterior conservando cada i con probabilidad $\alpha_i$, con decisiones independientes. Entonces
$$
                       H(Y\mid Z)\ge\mathbb E_R H(V_R).                \tag{2}
$$
Se toma la entropía de la tupla vacía como cero.

**Prueba.** Por inducción, con el caso de cero variables trivial. Escribir $Y^-,Z^-$ para las primeras $s-1$ coordenadas. Por la regla de la cadena y aplicando (1) a la ley de Q condicionada a $Y^-,Z^-$, que sigue siendo independiente de $Z_s$,
$$
 \begin{aligned}
 H(Y\mid Z)
  &\ge H(Y^-\mid Z^-)+\alpha_s H(V_s\mid Y^-,Z^-)\\
  &=(1-\alpha_s)H(Y^-\mid Z^-)
       +\alpha_s\big(H(V_s)+H(Y^-\mid Z^-,V_s)\big).
 \end{aligned}
$$
La identidad usa que $V_s$ es independiente de $Z^-$. La primera entropía de las salidas anteriores se acota con la hipótesis de inducción. Para la segunda se aplica la misma hipótesis con la ley de Q condicionada a cada valor de $V_s$, que conserva la independencia de los parámetros. Al escribir $R^-=R\cap\{1,\ldots,s-1\}$ se obtiene la media de $H(V_{R^-})$ si s se borra y de $H(V_s)+H(V_{R^-}\mid V_s)$ si se conserva. Esto es (2).

Como en la última aplicación de (1) se conoce el prefijo de salidas y parámetros, se permite que la dirección empleada allí sea una recodificación inyectiva de $V_s$ dependiente de ese prefijo. Para evitar ambigüedad, si se usa esa variante en todas las etapas, basta exigir (1) para leyes de Q soportadas en una sola fibra de $Q\mapsto Y^-(Q,z^-)$ en la etapa correspondiente, usando siempre los $V_i$ fijos en el lado derecho. La inducción sólo aplica la hipótesis local dentro de tales fibras.

Para cualquier orden de los índices, (2) implica
$$
     H(Y\mid Z)\ \ge\ \sum_{i=1}^s
           \alpha_i H(V_i\mid \text{todas las direcciones anteriores en ese orden}),
$$
por la regla de la cadena en cada R y porque condicionar en las omitidas sólo podría disminuir la entropía. Esta cota puede ser más débil. Si $V_i$ son todos la misma variable V, la derecha de (2) es $(1-\prod_i(1-\alpha_i))H(V)$, en lugar de $\max_i\alpha_i H(V)$.

## 2. Cuerpos y parámetros binarios

Para $Z_i$ uniforme en $\mathbf F_{p_i}$ se puede tomar $Y_i$ una curva vectorial de grado $1\le d_i<p_i$ como cota superior, en la variable $Z_i$. El coeficiente de grado $d_i$ es $V_i(Q)$ y todos los coeficientes inferiores pueden depender de Q y de $Z_1,\ldots,Z_{i-1}$. La [desigualdad de etiquetas, (1)](etiquetas.md) da
$$
                     \alpha_i=1-\log_{p_i}(1+d_i-d_i/p_i).
$$
Ninguna dimensión de los espacios de salida entra en esta fórmula.

Si el parámetro es un bit uniforme se puede usar $\alpha_i=1/2$ bajo una hipótesis más general. Basta que los dos valores posibles de $Y_i$ a prefijo fijado, leídos en orden, permitan obtener $V_i$. En efecto, la suma de sus dos entropías es al menos la entropía de la pareja, que domina la de $V_i$. Esto incluye la resta de los dos valores en cualquier grupo abeliano, incluso sin ser de exponente dos. En el ejemplo de la misma V repetida en todos los bits, poner $Y_i=0$ cuando $Z_i=0$ y $Y_i=V$ cuando $Z_i=1$. Hay igualdad en (2), con una pérdida de factor $2^{-s}$ sobre la entropía de V.

La restricción triangular es sustantiva. Si se permitiera usar todos los parámetros ajenos en los coeficientes constantes, con tres bits uniformes y tres direcciones binarias independientes uniformes bastaría poner las tres salidas iguales a $\sum_{i=1}^3 V_i Z_i$ módulo dos. Cada una por separado tiene su pendiente correcta en su propio parámetro. Sin embargo la entropía de las tres salidas dados los parámetros es a lo sumo un bit, frente al bit y medio de (2).

## 3. Consecuencia para las incidencias

Tomar M filas de longitud L como en [etiquetas](etiquetas.md), con fila Q elegida uniformemente e índice independiente uniforme, y sea X la posición entera de la incidencia. Para $P=\prod_i p_i$ suponer $P\mid L$ y que todos los pasos son coprimos con P. Leer $X\bmod P$ mediante sus cifras en la factorización ordenada de P, o mediante cualquier biyección fija de los P residuos con el producto de los cuerpos. Así se obtienen parámetros Z independientes uniformes, independientes de Q, que X determina. La lectura por restos chinos también vale cuando los primos son distintos.

Para cada fila elegir simultáneamente las etiquetas de la sección 2 en estas coordenadas. Denotar por $\mathcal L_x$ el conjunto de las tuplas de etiquetas de las filas que inciden en x. Por (2),
$$
 \begin{aligned}
 H(Q\mid X,Y)&\le H(Q\mid Z,Y)
                  \le\mathbb E_R H(Q\mid V_R),\\
 \sum_{x\in U}|\mathcal L_x|&\ge
          ML\exp\big(-\mathbb E_R H(Q\mid V_R)\big).                  \tag{3}
 \end{aligned}
$$
La primera línea usa que Q y Z determinan Y y Q determina $V_R$ a R fijado. Para la segunda se usa que Q y X recuperan el índice de la incidencia, y por tanto $H(X,Y)=\log(ML)-H(Q\mid X,Y)$.

Por ejemplo, para P potencia de dos y cada V capaz de distinguir las M filas por sí sola, la primera línea da $H(Q\mid X,Y)\le (\log M)/P$. Si $P/\log M\to\infty$, entonces una proporción $1-o(1)$ de las incidencias queda identificada por su posición y sus etiquetas. En efecto, cada incidencia que comparte estos datos con otra contribuye al menos $\log 2$ a la media de los logaritmos de los tamaños de fibra. Si cada subfamilia de al menos h direcciones identifica Q, en general se puede reemplazar la pérdida en (3) por $\Pr(|R|<h)\log M$.

Para L arbitrario, el argumento de [la revisión de etiquetas, punto 5](../review-711-49.md) multiplica la pérdida en las dos líneas de (3) a lo sumo por $P\lceil L/P\rceil/L$. En efecto la ley de Q y Z está dominada punto a punto por ese factor veces la ley producto. En esta última ley $H(Q\mid Z,Y)$ es la media del logaritmo del número de filas que dan la etiqueta en el parámetro correspondiente. En la ley real la entropía se acota por esa misma función de tamaños de fibra promediada con la ley real, incluso si algunas filas ya no aparecen para ese parámetro.

La aplicación no supone separación de las filas como enteros por una cantidad determinada de parámetros. Para conseguir una cota superior en el problema 711 se necesitaría una elección de etiquetas cuyas listas por posición fueran pequeñas y cuyas direcciones resistieran los borrados.
