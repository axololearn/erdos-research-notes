# El rango del segundo tensor no puede ser casi lineal

30 diciembre UTC. [Fuentes](frontera.md). Se desarrolla la obstrucción al final de [tensores](tensores.md). El argumento es de álgebra lineal real. Los puntos sólo necesitan una cota de volumen inferior, que en la aplicación viene de la red.

## 1. Enunciado y poda

Fijar $A\ge1$ y escribir $l=\log n$. Sean $N$ vectores $w_j\in\mathbb R^n$, con repeticiones permitidas, y
$$
 n^2/l^A\le N\le n^2 l^A,\qquad \|w_j\|\le n^3.
$$
Su primera coordenada es uno. Para cualquier selección de vectores linealmente independientes el volumen de su paralelepípedo en su espacio es al menos uno. Todo subespacio de dimensión a lo sumo $n/3$ contiene a lo sumo $nl^A$ vectores, con sus repeticiones.

**Lema.** Para n suficientemente grande en función de A, el rango de los vectores $w_j\otimes w_j$ excede $nl^A$.

En lo que sigue se supone por reducción al absurdo que el rango es a lo sumo $nl^A$. Se pueden quitar a lo sumo $nl^A$ etiquetas para que, en las restantes, todo subespacio de dimensión $r\le n/6$ contenga a lo sumo $6r l^A$ etiquetas. En efecto, mientras haya una violación borrar todas sus etiquetas. La suma de las dimensiones de los espacios borrados nunca llega a $n/6$. La primera vez que lo hiciera, la suma no excedería $n/3$ y en el espacio generado habría más de $nl^A$ etiquetas.

## 2. Un mismo soporte para todas las potencias

Sea V el espacio de las funciones dadas por las coordenadas de los vectores sobre las etiquetas que quedan. Entonces $n/3<\dim V\le n$ y $\dim V^2\le nl^A$. Los productos de espacios denotan el espacio generado por los productos punto a punto, y $1\in V$. Tomar $K=12l^A$ y minimizar
$$
                  \dim(UV)-K\dim U
$$
entre los subespacios U de V. Comparando con V se tiene $\dim V-\dim U\le n/12$. Las etiquetas donde toda U se anula corresponden a vectores de rango a lo sumo $n/12$, pues la evaluación total de V tiene rango $\dim V$. Se quitan a lo sumo $nl^A$ etiquetas adicionales.

Para todo espacio Z de funciones sobre el dominio antes de este último descarte,
$$
                \dim(UVZ)\le K\dim(UZ).                         \tag{1}
$$
En efecto, agregar las funciones z de una base de Z una por una y llamar Y al espacio de las anteriores. Para $U'=\{u\in U:zu\in UY\}$, la dimensión nueva en UZ es $\dim U-\dim U'$, mientras que la nueva en UVZ es a lo sumo $\dim(UV)-\dim(U'V)$, pues $zU'V\subset UVY$. Por minimalidad la segunda ganancia es a lo sumo K veces la primera.

Hay una función en U que no se anula en ninguno de los sitios conservados, por unión finita de hiperplanos propios. Multiplicar por ésta y aplicar (1) repetidamente da sobre los sitios conservados
$$
     \dim V^k\le n K^k\le n^{1.1},\qquad
         k=\left\lfloor\frac{\log n}{20(A+1)\log\log n}\right\rfloor .
$$
Esta cota se preserva bajo cualquier restricción ulterior.

## 3. Normalización sin alterar las direcciones originales

Con J el conjunto de sitios en curso, usar
$$
       M=n^{-100}I+\sum_{j\in J} w_jw_j^\top,\qquad
       b_j=w_j^\top M^{-1} w_j .
$$
Quitar de uno en uno los sitios con $b_j>1000nl/N$, recalculando M cada vez. El determinante de M se multiplica por $1-b_j$ en cada retirada, por la fórmula de rango uno, y está entre $n^{-100n}$ y $n^{10n}$. Así se quitan a lo sumo $0.11N$ sitios. En particular $|J|\ge N/2$ al final.

Se tiene $\sum_{j\in J}b_j\ge n/10$. En efecto, quedan al menos $r=\lfloor n/3\rfloor$ filas independientes. Los r valores propios positivos de la suma de sus productos exteriores $w_jw_j^\top$ tienen producto al menos uno por el volumen, y cada uno es a lo sumo $n^{10}$. Al menos la mitad son mayores o iguales que $n^{-50}$. Lo mismo vale para los r mayores de la suma completa sin regularizar, por monotonía. Cada uno de esos valores aporta al menos $1/(1+n^{-50})$ a la traza que suma los $b_j$.

Escribir $a_{ij}=(N/n)w_i^\top M^{-1}w_j$ para $i,j\in J$. Se tiene
$$
          0<a_{ii}\le1000l,\qquad |a_{ij}|\le1000l,\qquad
          \sum_{j\in J}a_{ij}^2\le (N/n)a_{ii}.                 \tag{2}
$$
La última desigualdad usa la definición de M y la segunda usa Cauchy. Por la suma de los $b_j$, al menos $N/(20000l)$ centros i tienen $a_{ii}\ge1/20$.

## 4. Dos radios en una misma fila

Sea $P_s$ la proyección ortogonal en $\mathbb R^J$ al espacio $V^s$ restringido a J, y $p_{sj}$ su entrada diagonal j. Son no negativas y suman a lo sumo $nl^A$ si $s=2$, y $n^{1.1}$ si $s=k$. Definir
$$
   \sigma=l^{-B},\quad B=2000(A+1),\qquad
   \tau=l^{-(A+5)},\qquad
   E_i=\{j: |a_{ij}|\ge\sigma\},\quad
   F_i=\{j: |a_{ij}|\ge\tau\}.
$$
Se puede elegir un centro i con
$$
 a_{ii}\ge1/20,\quad p_{2i}\le n l^{A+3}/N,\quad
                        \sum_{j\in E_i} p_{kj}\le n^{0.2}.        \tag{3}
$$
En efecto la segunda prueba falla en a lo sumo $N/l^3$ sitios. Por (2) y simetría,
$$
  \sum_i \sum_{j\in E_i}p_{kj}
       \le 1000 l\,\sigma^{-2}(N/n)n^{1.1},
$$
luego la tercera sólo falla en $o(N/l)$ sitios.

La fila de cuadrados $(a_{ij}^2)_j$ pertenece a $V^2$. Cauchy aplicado a su coordenada i con $P_2 e_i$ da
$$
       20^{-4}\le a_{ii}^4\le p_{2i}\sum_j a_{ij}^4.
$$
Los términos fuera de $F_i$ aportan a la última suma a lo sumo $\tau^2(1000l)N/n=o(N/(nl^{A+3}))$. Cada término vale a lo sumo $(1000l)^4$. Luego $|F_i|\ge n^{0.9}$ para n grande.

## 5. Contradicción de volumen

Fijar el i de (3). Las columnas de la matriz con filas $a_{ij}^{k-1} w_j^\top$, indexadas por j, pertenecen a $V^k$. Fuera de $E_i$ su norma de Frobenius conjunta es a lo sumo $\sqrt N n^3\sigma^{k-1}$. El operador de restricción $V^k\to\mathbb R^{E_i}$ tiene suma de cuadrados de valores singulares $\sum_{j\in E_i}p_{kj}$. Descomponer cada columna en el subespacio singular derecho con valores mayores que $1/2$ y su complemento en $V^k$. La dimensión del primero es a lo sumo $4n^{0.2}$. En el segundo, la norma fuera de $E_i$ es al menos $\sqrt3/2$ de la total, y los dos subespacios son ortogonales también al restringir fuera de $E_i$ porque lo son en $E_i$ y en J. Descartar el segundo deja una matriz de rango a lo sumo $4n^{0.2}$ con error de Frobenius a lo sumo $2\sqrt N n^3\sigma^{k-1}$.

Restringiendo a $F_i$ y deshaciendo allí los factores escalares, la matriz de filas $w_j^\top$ en $F_i$ está aproximada por una de ese rango con error
$$
               2\sqrt N n^3(\sigma/\tau)^{k-1}\le n^{-30}
$$
para n grande por la elección de B y k. Por §1 hay entre esas filas $r'=\lfloor n^{0.7}\rfloor$ independientes, pues $6r'l^A<n^{0.9}$. Su matriz tiene norma de operador a lo sumo $n^4$ y todos los valores singulares tras los primeros $\lfloor4n^{0.2}\rfloor$ son a lo sumo $n^{-30}$ por la aproximación. El producto de los $r'$ valores es estrictamente menor que uno, contradicción. Queda probado el lema.

## 6. Margen de potencia fija

Las [lecturas independientes](../review-312-potencias.md) detectaron que se puede usar una potencia real de n en las pérdidas. Damos los parámetros de [esta revisión](../review-312-local.md). Reemplazar $l^A$ en las hipótesis de §1 por $n^{1/50}$, y también en la conclusión del lema. Conservar $l=\log n$ explícito en §3. En §1 se usa ahora el umbral de $6r n^{0.02}$ etiquetas y en §2 se toma $K=12n^{0.02}$ y $k=21$, con $\dim V^k\le 12^{21} n^{1.42}$.

En §4 tomar $\sigma=n^{-0.235}$ y $\tau=n^{-0.012}$. Pedir en (3) que $p_{2i}\le n^{1.02} l^3/N$ y suma sobre $E_i$ a lo sumo $n^{0.91}$. El promedio con divisor N de estas últimas sumas es $O(l n^{0.89})$ por (2), así que se mantiene la posibilidad de elección simultánea. La cola fuera de $F_i$ en el cuarto momento es $O(n^{-0.024} l N/n)=o(N/(n^{1.02} l^3))$, de modo que $|F_i|\gg n^{0.96}/l^7>n^{0.95}$.

En §5 usar rango a lo sumo $4n^{0.91}$, y tras retirar los factores el error es a lo sumo $2 n^{4.01-20(0.235-0.012)}\le n^{-0.4}$. Escoger $r'=\lfloor n^{0.925}\rfloor$ es posible pues $6r'n^{0.02}<n^{0.95}$. A lo sumo $4 n^{0.91}$ valores singulares cuestan $n^4$ y el resto a lo sumo $n^{-0.4}$. El producto sigue siendo menor que uno, como se requería.
