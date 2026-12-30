# Una separación de orden d dividido entre el cuadrado del logaritmo en la coloración perfecta

30 de diciembre de 2026 UTC. Se usa la [variante perfecta](perfectas.md) de Erdős 810. En ella cada orilla de un grafo bipartito d-regular tiene n vértices, se usan d colores en una coloración propia y cada ciclo de cuatro tiene sus cuatro colores distintos. Sea $f(d)$ el n mínimo.

**Proposición.** Si $n\le3d$ y $d\ge2$, poner $g=n+2-2d$. Se cumple
$$
       \left\lfloor\frac{d}{8g}\right\rfloor\log 3
          \le \log 2+\lceil 96\log n\rceil \log n.                   \tag{1}
$$
En particular,
$$
                       f(d)\ge 2d+\Omega(d/\log^2 d).
$$
El resultado usa esencialmente que cada color es perfecto. No resuelve el 810. Los logaritmos son naturales.

## 1. Operaciones sobre la matriz de signos

Tomar la matriz $S=2A-J$ del soporte, de orden n, con signos positivos en las aristas. Si $P_i$ es la matriz de la biyección del color i, considerar la transformación involutiva
$$
                        R_i(B)=-P_i B^\top P_i.
$$
Con $P_i(x,p_i(x))=1$, esto pone en $(x,y)$ el opuesto del valor de B en $(p_i^{-1}(y),p_i(x))$. En particular invierte el signo en cada una de las n posiciones del color i.

Entre dos filas distintas x,u, a lo sumo una de las posiciones $(x,p_i(u)),(u,p_i(x))$ está ocupada. Para x fijo, al recorrer los $n-1$ posibles u hay $d-1$ ocupadas del primer tipo y $d-1$ del segundo. Por tanto quedan $n+1-2d$ con ambas vacías. Exactamente allí, y sobre la entrada del propio color, $R_i(S)$ difiere de S en la fila x. Lo mismo se cumple en cada columna. Así $g\ge1$ y una palabra de longitud L aplicada a S cambia a lo sumo Lg entradas por fila y por columna, por inducción y desigualdad triangular. Las operaciones preservan ese límite simultáneo al aplicarlas a las dos matrices comparadas.

También dos filas distintas de S distan al menos d en número de coordenadas. En cada columna común de A a ambas, aparecen dos colores distintos, y ningún color puede repetirse en ese conjunto de columnas entre las dos filas. Hay a lo sumo $d/2$ columnas comunes. Lo mismo vale para las columnas de S.

## 2. Muchas matrices a partir de palabras cortas

Poner $L=\lfloor d/(8g)\rfloor$, $h=Lg\le d/8$ y suponer $L>0$. Si C se ha obtenido de S con menos de L operaciones, como máximo $2h$ colores tienen menos de $n/2$ signos positivos de C en sus n posiciones originales. En efecto esas posiciones eran positivas y las de los colores son disjuntas, con a lo sumo nh signos cambiados.

Construir palabras de derecha a izquierda, empezando por la vacía. Si la cola ya da C, se le puede anteponer cualquiera de al menos $d-2h$ colores i que conservan al menos $n/2$ positivos en sus posiciones. En $B=R_i(C)$ esos signos son negativos, en sus mismas posiciones, por la fórmula del §1. Así se producen al menos $(d-2h)^L$ palabras.

Para recuperar la primera letra de una de esas palabras desde su resultado B, sólo hay que considerar colores con al menos $n/2$ signos negativos de B en sus posiciones originales. Hay a lo sumo $2h$ de ellos, otra vez porque B se aparta de S en a lo sumo nh entradas. Por cada candidato i aplicar $R_i$ a B para recuperar la cola y repetir con el mismo límite, válido en cada rama que pueda dar una palabra de la construcción. La multiplicidad de cada resultado es a lo sumo $(2h)^L$. El número de matrices distintas es por tanto al menos
$$
                          ((d-2h)/(2h))^L\ge3^L.                       \tag{2}
$$

## 3. Pocas matrices por recuperación de las permutaciones

Cada resultado admite una representación
$$
                     B(x,y)=(-1)^L S_*(u(x),v(y))
$$
con $u,v$ permutaciones y $S_*$ igual a S o su traspuesta según la paridad. Para cada resultado fijar una sola representación. Muestrear $k=\lceil96\log n\rceil$ filas $x_j$ uniformes independientes con reemplazo.

Supuesto conocido el vector de k valores $u(x_j)$, para cada y comparar la columna y de S con todos los vectores $((-1)^L S_*(u(x),z))_x$. El verdadero $z=v(y)$ tiene a lo sumo h discrepancias. Cualquier otro tiene al menos $d-h$ por la separación de columnas del §1. En la muestra usar como umbral la fracción $d/(2n)$. Las probabilidades reales de discrepancia se separan del umbral en al menos $3d/(8n)\ge1/8$. Por la desigualdad unilateral de Hoeffding para cada comparación la probabilidad de errar es a lo sumo $\exp(-k/32)$. La probabilidad de algún error es a lo sumo $n^2\exp(-k/32)\le 1/n$.

Recuperada v, cada fila completa de S identifica su $u(x)$ por el mismo argumento de distancia, sin más muestreo. El procedimiento es determinista dada la muestra y la lista de imágenes, usando un símbolo de fallo si no hay candidato único. Por promedio hay una muestra fija que recupera al menos la mitad de las matrices distintas. Sólo hay $n^k$ listas de imágenes. Comparar con (2) prueba (1). Si $n>3d$ la separación asintótica indicada ya se cumple. En el caso restante se despeja $g\gg d/\log^2 d$ en (1) y se resta dos.
