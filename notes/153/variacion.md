# Etiquetas de variación lineal en las marcas

29 de diciembre de 2026 UTC. Extensión de [cambios §2](cambios.md). La extracción de la primera sección es una prueba discreta mediante variación en escalas diádicas. No se ha comprobado prioridad respecto de resultados de descomposición de aplicaciones Lipschitz.

**Resultado.** Sean $a_0<\cdots<a_{n-1}$ enteros formando un Sidon A, con $a_0=0$, $a_{n-1}=D$. Asignar etiquetas enteras distintas $u_0,\ldots,u_{n-1}$ a las marcas, en cualquier orden. Escribir
$$
 V=\sum_{i=0}^{n-2}|u_{i+1}-u_i|.
$$
Al recorrer las sumas de A con los dobles en orden, contar los cambios T de la etiqueta $u_i+u_j$ de la suma $a_i+a_j$. Para cada $C\ge1$ fijo y coste Q acotado, si $V\le Cn$ entonces $T\gg n^2$ con constante que sólo depende de C y de la cota del coste. No hace falta que las etiquetas sean crecientes.

## 1. Extracción en una lista

Sea $u_0,\ldots,u_{r-1}$ una lista de enteros distintos, con $r\ge1$ y variación a lo sumo V. Sea U un conjunto de al menos $7r/8$ índices de la lista. Escribir
$$
 K=\max(1,8V/r),\qquad p=\lceil\log_2(256K)\rceil.
$$
Hay $X\subseteq U$ con
$$
 |X|\ge\tfrac r4\,3^{-640pV/r},\qquad
 |u_i-u_j|\ge |i-j|/16 \quad (i,j\in X).                      \tag{1}
$$

**Control en los extremos.** Para $i<j$ llamar $V[i,j]$ a la suma de variaciones consecutivas entre ellos. Descartar todo i para el que algún $j>i$ tenga $V[i,j]>K(j-i)$. Se descartan a lo sumo $V/K$ índices. En efecto, desde el primer i con ese defecto saltar a uno de sus j y continuar la búsqueda allí. Los intervalos $[i,j)$ cubren los índices defectuosos y no vuelven a cobrar una misma variación. Hacer lo mismo en la lista invertida. Queda un conjunto G de al menos $3r/4$ índices en los que vale la cota de variación hacia cualquier otro índice en ambas direcciones.

**Defecto en una malla.** Llamar mala a una pareja $i<j$ de G con $|u_i-u_j|<d/16$, siendo $d=j-i$. Tiene $d>16$ por integridad e inyectividad. Para $h=2^k\le d<2h$ considerar una malla de paso $H=4h$ con origen entero arbitrario. Incluir siempre los extremos de la lista entre los nodos. Si los dos índices están en una misma celda cerrada de la malla, al refinar p veces por mitades, o hasta paso uno si se alcanza antes, la suma de las variaciones entre nodos en esa celda aumenta en al menos $h/16$.

En efecto, si se llega a paso uno se ven todos los valores. En otro caso el paso final e cumple $e\le d/(64K)$. Sean l y b el primer y último nodo fino en $[i,j]$. Por el control en G, los valores en l y b difieren de los respectivos valores en i y j en a lo sumo $d/64$, también en el caso de paso uno. Ambos quedan a distancia a lo sumo $5d/64$ de $u_i$.

Hay algún nodo fino z entre l y b con $|u_z-u_i|\ge d/8$. Para verlo, al menos $d/2$ índices de $[i,j]$ tienen valores a distancia al menos $d/4$ de $u_i$, pues los valores son enteros distintos. Esto basta a paso uno. En otro caso, aun quitando los dos extremos $[i,l)$ y $(b,j]$ quedan al menos $d/4$ de esos índices en $[l,b]$. Si ningún nodo tuviera la separación buscada, todos esos índices estarían en el interior de intervalos de malla fina con extremos a distancia menor que $d/8$ de $u_i$. Habría al menos $d/(4e)\ge16K$ de tales intervalos, cada uno con variación al menos $d/8$. Contradice $V[i,j]\le Kd$.

El valor de z está entonces fuera del intervalo con extremos $u_l,u_b$, a distancia al menos $3d/64$. Pasar por él en vez de unir l directamente con b añade al menos $6d/64\ge h/16$ de variación. La desigualdad triangular asegura que este aumento también se ve al comparar los extremos originales de la celda gruesa con todo su refinamiento.

**Suma de escalas.** Sea $B_k$ el conjunto de índices de G que intervienen en alguna pareja mala de distancia en $[h,2h)$ para $h=2^k$. Para cada índice en $B_k$ elegir una de sus parejas. Tomar un mismo origen aleatorio uniforme módulo una potencia de dos mayor que $4r$ para todas las mallas. Así son anidadas. Para cada pareja elegida, la probabilidad de que no haya un nodo grueso estrictamente entre los dos índices es al menos $1/2$, pues $d< H/2$. Los extremos añadidos de la lista no alteran este hecho.

Sea $W_m$ la variación medida sólo en los nodos de paso $2^m$ y los extremos. Entonces $W_m$ decrece débilmente con m y $W_0\le V$. En cada celda gruesa caben a lo sumo $4h+1\le5h$ índices, y si se contabiliza alguno con su pareja el aumento de variación es al menos $h/16$. Por tanto
$$
 |B_k|/2\le80\,\mathbb E[W_{\max(0,k+2-p)}-W_{k+2}],
 \qquad \sum_{k\ge0}|B_k|\le160pV.
$$
La última suma es telescópica, ya que cada diferencia $W_m-W_{m+1}$ interviene a lo sumo p veces.

**Selección.** Hay al menos $r/4$ índices en $G\cap U$ que pertenecen a lo sumo a $640pV/r$ conjuntos $B_k$. Para $V>0$ se quitan a lo sumo $r/4$ por la suma anterior y para $V=0$ no se quita ninguno. Elegir de manera independiente un residuo módulo tres en cada escala no vacía y conservar un índice i si $\lfloor i/2^k\rfloor$ tiene el residuo elegido en todas las escalas con $i\in B_k$. Cada uno se conserva con probabilidad al menos $3^{-640pV/r}$. Ninguna pareja mala se conserva entera porque los dos cocientes enteros de su escala difieren en uno o dos. Una elección que alcanza la esperanza demuestra (1).

## 2. Aplicación al Sidon

Ahora $V\le Cn$ para las n marcas. Extraer un conjunto Y de al menos $n/2$ índices en el que
$$
                  n|u_i-u_j|\le8C|a_i-a_j|.                      \tag{2}
$$
Desde i saltar a un j mayor si la pareja viola (2), omitiendo $[i,j)$. Si no hay salto posible, aceptar i y avanzar una posición. La longitud espacial conjunta de los tramos omitidos es a lo sumo $nV/(8C)\le n^2/8$. Si se omiten M índices, los M huecos de marcas correspondientes son enteros positivos distintos por Sidon. Así $M^2/2\le n^2/8$ y queda el tamaño anunciado.

Para $r=|A\cap[0,L)|$ basta tratar
$$
                            nr>2048 C L.                         \tag{3}
$$
De las r marcas iniciales descartar cada i que admita $i<j<r$ con $256C(a_j-a_i)>n(j-i)$. El mismo barrido que en el control de extremos descarta a lo sumo $256CL/n<r/8$ índices. Aplicar (1) con los restantes como U y con la cota de variación V de la lista entera. Se obtiene un conjunto X de la talla indicada allí y
$$
              16C|a_i-a_j|\le n |i-j|/16\le n|u_i-u_j|
                     \qquad(i,j\in X).
$$

Por (2), dos parejas distintas de $X\times Y$ con la misma suma de etiquetas producen sumas a distancia al menos $n/(16C)$, pues cada diferencia de etiquetas tiene módulo al menos uno y las dos tienen igual módulo. Esto excluye parejas invertidas. Si las etiquetas suman distinto, las sumas de marcas son distintas por Sidon. Contando en cada tramo de etiqueta constante como en [cambios](cambios.md), queda
$$
           \frac{nr}{8}\,3^{-640pV/r}\le |X||Y|
                         \le T+1+32CD/n .                        \tag{4}
$$

Para terminar, sea $Q\le Q_0$, con $Q_0$ fijo. Por las diferencias distintas y Cauchy se tiene $n^2/4\le D\le \sqrt{Q_0}\,n^2/2$ para $n\ge2$. Elegir un entero fijo $J>(4096C)^2 Q_0$. Para n suficientemente grande poner $L_0=\lfloor n^2/2^{J+2}\rfloor$. Si (3) falla para cada $L=2^{i+1}L_0$ con $0\le i<J$, en cada banda $[L/2,L]$ hay a lo sumo $r^2\le (4096C(L/2)/n)^2$ huecos con intersección de longitud positiva. Los extremos izquierdos de esos huecos son sumas menores que L. Cauchy y la suma de los costes recortados dan $Q\ge J/(4096C)^2$, imposible. En alguna de esas escalas vale (3). En ella $r/n$ está acotado por debajo por una constante positiva que sólo depende de C y de $Q_0$. Así $V/r$ y p están acotados, y (4) fuerza $T\gg n^2$.

## 3. Alcance

La demostración admite etiquetas no monótonas, incluidas permutaciones de los rangos con variación de orden n. En particular, una familia de modelos con $o(n^2)$ cambios para alguna asignación inyectiva no puede comprimirse a coste acotado conservando casi todas las adyacencias y variación lineal en el orden final de las marcas. Aún puede haber demasiados cambios para aplicar esta obstrucción. También queda abierto el caso de etiquetas de variación superlineal. La extracción y su aplicación están escritas, pendientes de formalización.
