# Exclusión de la igualdad perfecta desde el grado 696

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Bajo los resultados de [perfectas](perfectas.md) y [gemelos](gemelos.md), se tiene
$$
                         f(d)\ge2d+1\qquad(d\ge696).
$$
Sólo queda excluir el tamaño exacto $2d$, y basta considerar $4\mid d$. La demostración combina [reflexiones](reflexiones.md) con una estimación finita para columnas ortogonales. Usa un cálculo entero para 850 valores.

## 1. Palabras en la matriz de Hadamard

Por [gemelos §5](gemelos.md) existe una matriz de Hadamard S de orden d con signos, suma de d permutaciones con signos $U_i$ de soportes disjuntos, con $S U_i^\top+U_i S^\top=2I$. Definir $R_i(B)=-U_i B^\top U_i$. Así $R_i(S)=S-2U_i$, exactamente un cambio por fila y columna.

Aplicar a S una palabra de longitud l en estas transformaciones. El resultado B admite una descripción
$$
                 B(x,y)=a_x b_y S_*(u(x),v(y)),
$$
con signos a,b, permutaciones u,v y $S_*$ igual a S o su traspuesta según la paridad de l. Por composición difiere de S en a lo sumo l posiciones por línea. Además se obtienen al menos $\binom dl$ matrices distintas para $l\le d$. En efecto si el prefijo compuesto P lleva S a B, las diferencias de $P(R_i(S))$ respecto de B recorren, al variar i, una partición de las posiciones en d permutaciones, porque P permuta las posiciones con signos y posibles trasposiciones. Por tanto en la primera fila se puede cambiar en el siguiente paso cualquier columna prescrita. Elegir l de ellas sin repetir.

## 2. Recuperación de una matriz

Fijar $0<l<d/4$. Tomar k índices de filas distintos por muestreo uniforme ordenado y registrar para cada resultado las k imágenes por u y sus signos a normalizados haciendo positivo el primero mediante cambio simultáneo de todos los signos a,b. Se fija previamente una representación por resultado. Hay a lo sumo
$$
                       D=2^{k-1}d!/(d-k)!
$$
registros para una muestra dada. En cada columna y elegir entre las 2d columnas con signo de $S_*$ la que, al tomar las k imágenes de filas y multiplicar por los signos de fila registrados, menos difiera de la columna y de S en la muestra. Desempatar uniformemente con monedas comunes. Llamar error a no elegir el par $v(y),b_y$ normalizado.

Si hay menos de $d/4-l$ columnas erróneas, cada fila de S permite recuperar $u(x),a_x$ por la menor distancia entre las 2d filas con signo, usando las predicciones de las columnas. En efecto con las columnas correctas todas estas filas están separadas al menos por $d/2$ y la buscada dista a lo sumo l. Cada error altera cada distancia en a lo sumo uno. Ahora se corrigen todas las columnas usando todas las filas recuperadas. Por Markov y promedio sobre muestras y monedas, si cada columna tiene probabilidad de error a lo sumo p se requiere
$$
               \binom dl\left(1-\frac{dp}{d/4-l}\right)\le D.           \tag{1}
$$
Basta una elección pública de muestras y monedas que funcione para esa cantidad de resultados.

## 3. Cálculo sin reemplazo

Tomar $l=58,k=27$. En una columna y fijar la palabra verdadera t de signos de longitud d, incluyendo los factores de fila, y el conjunto de discrepancias con S, de tamaño a lo sumo l. Se puede ampliar arbitrariamente ese conjunto a un conjunto E de talla l, cambiando los signos observados en las posiciones añadidas. Con ello cada rival sólo puede mejorar su distancia relativa a t. El error se acota por la suma de las probabilidades de que cada rival mejore estrictamente a t, más la mitad de las probabilidades de empate. Con j empates sin mejoras se pierde con probabilidad $j/(1+j)\le j/2$. La cota por rival sigue siendo válida con E ampliado.

Un rival de otra columna difiere de t en $d/2$ posiciones, r de ellas en E. Si se muestrean i diferencias fuera de E y j dentro, el rival mejora para $i<j$ y empata en igualdad. Su contribución es $Q(r)/(2\binom dk)$ con
$$
 Q(r)=\sum_{0\le i\le j,\ i+j\le k}
          (2-[i=j])\binom{d/2-r}i\binom rj\binom{d/2}{k-i-j}.
$$
La columna opuesta a t podría mejorar si se eligen al menos 14 posiciones de E. Para incluirla hay que añadir a p la probabilidad hipergeométrica correspondiente.

Para cada columna distinta de la verdadera, los dos signos dan r y $l-r$. Poner
$$
       V(r)=Q(r)+Q(l-r),\quad
       c=\max_{0\le r<l/2}\frac{V(r)-V(l/2)}{(l-2r)^2}.
$$
El número $l-2r$ es el producto escalar del rival con t restringido a E y extendido por ceros. Por ortogonalidad, sumando los cuadrados con una elección arbitraria de signo por columna distinta de la verdadera se obtiene $dl-l^2$, al retirar la contribución de t. Por tanto sirve
$$
      p=\frac{(d-1)V(l/2)+c(dl-l^2)}{2\binom dk}
             +\frac{\sum_{j=14}^{27}\binom lj\binom{d-l}{k-j}}{\binom dk}.
$$
El [cálculo](../../experiments/810/sondeo.py) usa fracciones exactas y contradice (1) en cada múltiplo de cuatro desde 696 hasta 4092. Ejecutar desde la raíz con `python3 -B experiments/810/sondeo.py`.

## 4. Cola

Para $d\ge4096$ tomar $l=\lfloor d/16\rfloor$ y $k=\lceil6\log(32d)\rceil$, ahora **con** reemplazo, permitiendo a lo sumo $(2d)^k$ registros. En una comparación con un rival de otra columna, una observación gana un punto en favor del rival con probabilidad $u\le1/16$ y lo pierde con probabilidad $1/2-u$. Para la opuesta se pierde con probabilidad aún mayor. La esperanza de elevar $\sqrt7$ al incremento es a lo sumo $1/2+\sqrt7/8<5/6$. Por Markov la probabilidad de empatar o superar es a lo sumo $(5/6)^k\le1/(32d)$, pues $\log(6/5)>1/6$.

Ahora $p\le 1/16$, por lo que se recupera al menos la mitad de las matrices y se exige $\binom dl\le2(2d)^k$. En cambio $\binom dl\ge (d/l)^l\ge16^{d/16-1}$ y
$$
       (d/16-1)\log 16>\log 2+(6\log(32d)+1)\log(2d).
$$
La desigualdad vale en 4096, usando $0.69<\log 2<0.70$, y la derivada del lado derecho es $(6\log(2d)+6\log(32d)+1)/d$, decreciente y ya menor que la del izquierdo.

Véanse las revisiones independientes [de Hadamard](../review-810-hadamard.md) y [del umbral](../review-810-umbral.md).
