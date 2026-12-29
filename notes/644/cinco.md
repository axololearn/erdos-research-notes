# Dos alternativas para las entradas de hasta 65/81

29 de diciembre de 2026 UTC. Extensión del [argumento de cuatro techos](cuatro.md) para el [problema 644](https://erdosproblemaday.com/problem/644). Se emplea una desigualdad de cinco variables con una [comprobación finita de vértices](../../experiments/644/five.py). La elección de los coeficientes fue asistida por búsquedas con Z3. Sólo se usa aritmética racional de la biblioteca estándar de Python para comprobarlos.

## Teorema

En una familia de perfiles completos de rango a lo sumo k con $P_7$, supongamos que cada bloque de tamaño n se usa en cada miembro en a lo sumo $H(n-1)$ puntos, con $H=65/81$. Omitir los bloques nunca usados. Denotar por m el tamaño máximo, por b el número de bloques y por l el tamaño mínimo. Si la familia no es vacía y no tiene el miembro vacío, entonces $l\ge2$ y
$$
             \tau\le \frac34 k + m + 2\min\left(b,\frac{81k}{16(l-1)}\right).                \tag{1}
$$
Esto incluye el coeficiente $3/4$ cuando $m=o(k)$ y, o bien $b=o(k)$, o bien $l\to\infty$. El requisito sobre el mayor bloque sigue siendo necesario para que el término de error de esta estimación sea sublineal. No se establece que sea necesario para la pregunta general.

Poner $z=1-H=16/81$, $B=(5H-4)/H=1/65$. Para cada bloque medir la cantidad elegida en unidades $N=n-1$ y escribir $\int x$ por la suma ponderada $\sum_i N_i x_i$. Cada perfil tiene $0\le x_i\le H$, $\int x\le k$. Imponer un techo $x_i\le1-p_i$ cuesta cero si $p_i\le z$. Si $z<p_i\le1$, excluir $n_i-\lfloor N_i(1-p_i)\rfloor\le N_ip_i+2$ puntos. El costo principal de un sistema de techos es la integral de los p en las posiciones pagadas. Si el costo total es menor que τ, existe un miembro que satisface los techos. Las exclusiones pueden cambiar de una elección a la siguiente.

Suponer que τ supera (1). Usaremos como costo principal máximo $3k/4+m$ por elección. Al final se comprueba el número de bloques pagados en cada elección, de forma que el excedente de 2 por cada uno quede cubierto en (1).

## Alternativa A. Una ganancia local en la recta elegida

Para $0\le x\le H$ poner
$$
 g(x)=
 \begin{cases}
 x & x<2z,\\
 \min(7x/4+2z-1,\ 4z-x)& x\ge2z .
 \end{cases}
 \qquad G(x)=g(x)+Bx .
$$
Se tiene $G\ge0$. En el segundo tramo el primer término del mínimo es positivo desde $x=2z$ y $4z-(1-B)H=0$.

Supongamos que un perfil d tiene $\int g(d)\ge Bk$. Tomarlo como primera fila de la recta de [cuatro techos](cuatro.md). Elegir la segunda demanda a, utilizada dos veces, bajo el techo $a\le1-3d/4$, de costo principal a lo sumo $3k/4$. Se tiene $d+2a\le2$. En las cuatro filas restantes usar los precios de aquella nota con techo común H, incluso donde las demandas máximas de la familia sean menores. Si P es su precio medio local, se cumple
$$
                8P-3(d+a)\le Ba-g(d).                           \tag{2}
$$

* Si $d\le2z$, cuando hay pago la izquierda no excede $a-d-4z\le Ba-d$. Sin pago vale la misma cota $Ba-d$. En la frontera $g(2z)\le 2z$.
* Si $d>2z$ y $a\ge d/2$ se tiene $8P-3(d+a)\le a-d-2z\le1-7d/4-2z$.
* Si $d>2z$ y $a<d/2$, la cota es $d-3a-4z$ cuando $a\le2z$, y $d-3a-2z$ en otro caso. Ambas son a lo sumo $d-4z$.

Integrar (2) da $\int P\le3k/4$. El equilibrio por parejas agrega a lo sumo m a la carga de cada fila. La construcción de Fano de la nota previa, incluido el redondeo de N a n, produce siete miembros sin transversal de dos puntos y contradice $P_7$.

## Alternativa B. Cinco elecciones y dos respuestas

Queda el caso en que para **todo** perfil x se cumple $\int G(x)<2Bk$. Tomar cinco miembros cuyos perfiles normalizados $x_1,\ldots,x_5$ satisfagan en cada bloque
$$
 x_j\le 1-\frac3{4(j-1)}\sum_{i<j}x_i\quad (2\le j\le5).           \tag{3}
$$
El primero es libre. En cada nueva elección el costo principal es a lo sumo $3k/4$. Los techos son no negativos porque $x_i\le H<1$.

Poner $s=\sum_{j=1}^5 x_j$. Las desigualdades (3) dan $s<3$ al iterar $s_j\le1+(1-3/(4(j-1)))s_{j-1}$ desde $s_1\le H$. Para que las dos filas finales lleven el total a lo sumo a tres basta usar los siguientes techos.

* Si $s<3-2H$, ambas filas son libres.
* Si $3-2H\le s<3-H$, dejar una libre y poner a la otra un techo $3-s-H$.
* Si $s\ge3-H$, imponer a ambas un techo $(3-s)/2$.

El precio medio es a lo sumo
$$
 P_2(s)=
 \begin{cases}
  0 & s<3-2H,\\
  (s+H-2)/2 & 3-2H\le s<3-H,\\
  (s-1)/2 & s\ge3-H .
 \end{cases}
$$
En los puntos de discontinuidad se usa la cota mayor. Intercambiando los dos techos de cada bloque para dar el más costoso a la fila menos cargada se garantiza una diferencia final a lo sumo m.

La desigualdad finita que necesitamos es
$$
 P_2(s)\le \frac{501}{2000}x_4+\frac{254}{1000}x_5+
      \sum_{j=1}^5 c_jG(x_j),\qquad
 (c_1,\ldots,c_5)=\frac{(1295,1295,2026,668,2677)}{1000}.       \tag{4}
$$
Al integrarla se obtiene
$$
 \int P_2(s)\le \left(\frac{501}{2000}+\frac{254}{1000}+2B\sum c_j\right) k
        =\frac{97429}{130000}k<\frac34 k.
$$
Por tanto las dos respuestas son posibles. En cada bloque la suma de las siete demandas enteras es a lo sumo $3N$. Distribuir esas demandas en una lista cíclica de los n puntos, continuando cada fila donde se acabó la anterior. Ninguna fila repite punto porque su demanda no supera n. Ningún punto se usa en más de tres filas. Al recomponer los perfiles de los siete miembros, dos puntos cubren como máximo seis filas. También aquí se contradice $P_7$.

## Número de bloques con gasto

En la elección de a y en cada elección de (3), para que se pague hace falta que un promedio de perfiles sea mayor que $4z/3$. En las cuatro respuestas de la alternativa A hace falta $d+a>2z$ según las fórmulas de precios. En las dos respuestas de B hace falta $s\ge3-2H>5z$. Las integrales de las correspondientes sumas son como máximo k por cada perfil sumado. Así en cada elección se paga en a lo sumo $k/[z(l-1)]$ bloques, y por supuesto en a lo sumo b. Esto justifica todos los redondeos de costo de (1).

## Comprobación de (4)

Tomar la región cerrada dada por (3) y $0\le x_i\le H$. Cortar por los hiperplanos
$$
 x_i=2z,\quad x_i=4(1+2z)/11,\quad s=3-2H,\quad s=3-H .
$$
Los dos primeros son el cambio de rama de g y el cruce de sus dos rectas finales. En cada celda la diferencia entre el lado izquierdo de (4) y el derecho es afín. En las discontinuidades el valor sobre la frontera es al menos el límite desde cualquier celda adyacente, por la elección de las ramas de $P_2$ y g y la positividad de los $c_i$. Basta, por tanto, comprobar cada vértice de la subdivisión. Se incluyen las celdas de menor dimensión.

En cada vértice hay cinco ecuaciones de pared linealmente independientes. Cada coordenada puede estar fijada a cero, $2z$, $4(1+2z)/11$ o H, o permanecer libre en esta primera selección de ecuaciones. Completar hasta cinco con ecuaciones de las cuatro restricciones adaptativas o de los dos cortes de s. Resolver todos esos sistemas y omitir los singulares y las soluciones no factibles. Este procedimiento contiene todos los vértices, aun en presencia de degeneraciones.

El [certificado ejecutable](../../experiments/644/five.py) usa fracciones exactas. Ejecutar con Python 3.10 o posterior, sin optimización, desde la raíz.

    python3 -I -B experiments/644/five.py

Se examinan 21810 sistemas, con 2328 soluciones factibles distintas. La suma máxima es $159205/55296$. En las 2184 soluciones con precio positivo la menor diferencia del lado derecho menos el izquierdo es $1613/14040000$. Con precio nulo la desigualdad se deduce de la no negatividad. Esto cierra la comprobación. ∎

El [dictamen de otra IA](../review-644-4.md) incluye una comprobación independiente en sumas prefijas. No hay validación humana ni formalización.
