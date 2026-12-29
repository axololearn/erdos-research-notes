# El número de niveles de ponderación se puede reducir a orden raíz del lado

29 de diciembre de 2026 UTC. Complemento de [pesos](pesos.md). La [revisión independiente de IA](../review-734-17.md) no encontró errores y motivó la precisión del número de rectángulos. No se presupone que exista una ponderación favorable. La cota indica qué complejidad basta si alguna existe.

## Enunciado y aplicación

Para un rectángulo $I\times J$ con $a=|I|\le K q$, $r=|J|\le K q$, $q\ge2$, sea G **cualquier** matriz simétrica real en el rectángulo de diagonal nula y entradas de módulo a lo sumo uno. Mantener la convención
$$
 G(w)_{ij,kl}=G_{ij,kl} w_{il} w_{kj}.
$$
Para cualesquiera pesos $w_{ij}\in[1,K_0]$ y cualquier entero $s\ge1$, se pueden elegir pesos $w'_{ij}$ en la cuadrícula de $s+1$ valores equiespaciados de ese intervalo, con
$$
 \max |w_{ij}-w'_{ij}|\le(K_0-1)/s,
 \qquad \|G(w')-G(w)\|_{\rm op}\ll_{K,K_0}\frac{q^{3/2}}s.                      \tag{1}
$$
Para $K_0=1$ basta el único valor posible.

Con $s=\lceil\sqrt q\rceil$ el coste es $O(q)$. Si un diseño con $M=O(q)$ permite para al menos $\rho n^2$ pares ordenados de rectas distintas de tamaños $\ge\eta q$, con $\rho,\eta>0$ fijos, pesos uniformemente acotados en $[1,K_0]$ con menor autovalor al menos $-D q$, también lo permite, cambiando la constante D, con una cuadrícula común de $O(\sqrt q)$ niveles. La [cota inferior](pesos.md) exige $\Omega(\sqrt q)$ para ese mismo objetivo, aun permitiendo una lista distinta en cada rectángulo. Por tanto esta restricción concreta no se puede reforzar para excluir todos los números de niveles sin antes excluir las propias ponderaciones acotadas.

## Matriz de bloques independientes

Sean $B_{il}$ matrices deterministas de tamaño $r\times a$ con $\|B_{il}\|_{\rm op}\le b$. Si las variables reales $e_{il}$ son independientes, centradas y de módulo a lo sumo h, entonces la matriz por bloques
$$
 X=(e_{il} B_{il})_{i\in I,l\in J}
 \quad\text{satisface}\quad \mathbb E\|X\|_{\rm op}\ll_K b h\sqrt q.              \tag{2}
$$

Restar una copia independiente, por convexidad condicionada a la primera, sólo puede aumentar la esperanza. Las nuevas variables son simétricas de módulo a lo sumo $2h$. Sea S una matriz de $a\times r$ signos independientes uniformes. Para m entero positivo, al expandir la traza de la potencia m de $XX^*$ de la matriz simetrizada, sobreviven sólo los recorridos cerrados alternos en que cada par de índices de bloque aparece un número par de veces. Son exactamente los que aportan uno en la esperanza de $\operatorname{tr}((SS^*)^m)$. La traza de cada producto de $2m$ bloques sin los coeficientes tiene módulo a lo sumo $r b^{2m}$ por norma de operador y dimensión. El valor esperado de la norma antes de simetrizar, elevado a $2m$, es por tanto a lo sumo
$$
 r(2hb)^{2m}\mathbb E\operatorname{tr}((SS^*)^m)
 \le ar(2hb)^{2m}\mathbb E\|S\|_{\rm op}^{2m}.
$$

Para comprobar la última estimación necesaria, tomar redes de radio $1/4$ de ambas esferas reales con a lo sumo $9^a,9^r$ elementos. Se obtienen comparando volúmenes de bolas de radio $1/8$ centradas en una familia maximal separada. La norma es a lo sumo el doble del máximo bilineal absoluto en las redes. Cada valor bilineal fijo tiene cola $\le2\exp(-t^2/2)$ a partir de t por el producto de cosenos hiperbólicos y $\cosh x\le\exp(x^2/2)$. Por tanto, a partir de $u\ge C_K\sqrt q$,
$$
 \Pr(\|S\|_{\rm op}>u)\le2\cdot9^{a+r}\exp(-u^2/8)\le\exp(-u^2/16).
$$
Integrando resulta $\mathbb E\|S\|_{\rm op}^{2m}\le (C_K\sqrt q)^{2m}+16^m m!$. Para $m=\lceil\log(2q)\rceil$ la raíz de orden $2m$ es $O_K(\sqrt q)$ y $(ar)^{1/(2m)}$ es acotado. Esto prueba (2).

## Redondeo de las esquinas

Redondear cada casilla de forma independiente a uno de los dos extremos de su intervalo de cuadrícula con probabilidades que conserven la media. Sea $e=w'-w$, de módulo a lo sumo $h=(K_0-1)/s$. En el término lineal
$$
 U_{ij,kl}=G_{ij,kl}e_{il}w_{kj}
$$
reordenar las columnas con l primero. Cada bloque i,l usa una sola variable centrada y el bloque determinista tiene entradas acotadas por $K_0$, de modo que su norma es $O_{K,K_0}(q)$. Por (2) la norma esperada de U es $O_{K,K_0}(h q^{3/2})$. El otro término lineal es su transpuesta.

Para el término cuadrático $V_{ij,kl}=G_{ij,kl}e_{il}e_{kj}$, escoger aparte un subconjunto aleatorio R de casillas con decisiones independientes de probabilidad $1/2$. Mantener sólo las entradas con $il\in R$ y $kj\notin R$. La esperanza sobre R de esta nueva matriz es $V/4$, pues si las dos casillas coinciden se trata de una entrada diagonal nula. Fijados R y las variables fuera de R, volver a aplicar (2) a las variables de dentro con bloques deterministas de entradas acotadas por h. Por convexidad y promedio sobre todas las elecciones, $\mathbb E\|V\|_{\rm op}\ll_K h^2 q^{3/2}$. La desigualdad triangular y la existencia de una elección no peor que la media prueban (1).

## Por qué la escala aparece incluso sin diseños

Para ilustrar la pérdida en norma, tomar $a=r=q$ entero, G de unos fuera de la diagonal y cero en ella, y una matriz w con los $q^2$ valores equiespaciados de $[1,2]$. Para cualquier otra $w'$ con a lo sumo s valores en ese intervalo, $s\le q$, la diferencia de matrices ponderadas tiene norma $\gg q^{3/2}/s$ para q suficientemente grande. En efecto, al evaluar entre los vectores $u_i/\sqrt q$ y $v_l/\sqrt q$ de los dos ejes, sin restringir u ni v, el resultado para w es la forma bilineal de la matriz
$$
 (\sum w_{ij})w/q-(w_{ij}^2)_{ij}/q.
$$
El segundo sumando tiene norma de operador a lo sumo cuatro. El primero tiene $q^2$ entradas distintas equiespaciadas en un intervalo de longitud al menos q. El primer sumando correspondiente a $w'$ tiene a lo sumo s valores, luego al menos la mitad de las posiciones difieren en $\ge q/(10s)$ de sus valores para w, contando cuántos puntos de la progresión caben en s intervalos de esa anchura por cada lado. Por Frobenius y rango a lo sumo q, la diferencia de los primeros sumandos tiene norma de operador $\gg q^{3/2}/s$. Restar las dos correcciones acotadas mantiene el orden. El ejemplo sólo verifica la tasa general de (1).
