# Dos salidas cuando hay un separador de dos vértices

30 de diciembre de 2026 UTC. Ampliación de [cuatro](cuatro.md), con las [fuentes y límites](frontera-bloques.md) de ese argumento. Se eliminan la 3-conexión y la necesidad de expansión constante o logarítmica. Se permite que la expansión se debilite incluso en conjuntos chicos.

## 1. Enunciado

Sea G simple **2-conexo**, con n vértices, de grado mínimo al menos tres salvo a lo sumo dos excepciones. Sea $0<\epsilon\le1$ fijo. Para n suficientemente grande suponer
$$
   \Delta(G)\le n^{1-\epsilon},\qquad
   |N_G(S)|\ge\alpha|S|\quad (1\le |S|\le n/2),\qquad
              n^{-\epsilon/17}\le\alpha\le1.                         \tag{1}
$$
Entonces G tiene ciclos simples de todas las longitudes pares de
$$
        [C\alpha^{-2}\log_2^2(2n),\; n^{\epsilon/4}]                 \tag{2}
$$
con C absoluta suficientemente grande. En particular aparece una potencia de dos. Si $\alpha$ puede acercarse a cero, se entiende que se usa su valor efectivo en (2). Para expansión constante el extremo inferior es logarítmico al cuadrado.

## 2. Nuevos tamaños

Usar $L,\nu,H,M,D,P,t$ de cuatro con la nueva $\alpha$, y
$$
          B=\lceil PL^3/\alpha\rceil,\qquad
          m_0=\lceil P^2 L^2/\alpha\rceil.
$$
El argumento de [cuatro §2](cuatro.md) para (3) vale para toda la escala $|Z|\le m_0B$, pues
$$
      m_0B/\alpha^2=O(P^3 L^5/\alpha^4)=o(n)
$$
por $3/4+4/17=67/68<1$. La prueba sólo requiere $|Z|/\alpha=o(\alpha n)$, que cubre el exceso al pasar del medio en la poda y la última ronda de expansión. Se tiene $t^2/(\alpha(m_0-t+1))=o(1)$, $\nu B\gg PL^3$ y $D^3=o(P)$ por $3/17<1/4$. Por tanto sirven las reservas y los conectores allí demostrados.

Con $Z=X\cup\bigcup_iT_i$ y $R=E(Z)$, llamar contaminado a un vértice de R si es una de las excepciones de grado o si tiene vecino en $G-R$. La unión U de todos los conjuntos conexos de R, de orden a lo sumo M y frontera en R a lo sumo tres, que contienen algún contaminado, satisface
$$
 |U|=O\left(M^4(2+\Delta(G) P^2 L^3/\alpha^2)\right)=o(\nu n)
$$
por [cuatro §3](cuatro.md), ya que $1/2+7/17<1$. Fijar una componente de $R-U$ de orden mayor que M. Para todo conjunto conexo de R de orden a lo sumo M y frontera a lo sumo tres que toque la componente, esa frontera es también la de G, y ningún vértice en su interior tiene grado inferior a tres en G.

## 3. La alternativa de dos terminales

Si todo conjunto así tiene frontera de tamaño tres, aplicar sin cambios [cuatro §§3–5](cuatro.md), pues la 3-conexión sólo se usó para esa afirmación local. En otro caso hay un conjunto conexo S de R de tamaño a lo sumo M que toca la componente y con frontera de tamaño dos, digamos $\{x,y\}$. Aquí usamos la 2-conexión de G y que $M+3<n$. El subgrafo inducido por $S\cup\{x,y\}$, al añadir xy si falta, es 2-conexo. Borrado x o y, S sigue conectado y toca al otro. Borrado un punto de S, cada componente restante de S tiene vecino en $\{x,y\}$ por 2-conexión de G, y los dos terminales quedan unidos por xy.

Por [Gao, Huo, Liu y Ma, teorema 3.1](https://arxiv.org/pdf/1904.08126#page=5), en el inducido **antes de añadir xy** hay caminos de x a y cuyas longitudes difieren en uno o dos. Se aplican sus hipótesis para $k=2$ porque los vértices interiores tienen en ese inducido todo su grado de G. Los dos caminos tienen a lo sumo $M+1$ aristas.

Se puede unir x e y a dos reservas destino distintas, una por cada extremo, mediante caminos disjuntos con interiores fuera de $S\cup\{x,y\}$, de X y de todas las reservas. En la red de [cuatro §4](cuatro.md) quitar S, poner capacidad uno en ambos inicios x e y y emplear sólo dos puertas. Hay que revisar el crecimiento desde un inicio libre, pues x e y no necesariamente son adyacentes.

Contar como alcanzados en R **todo S de modo auxiliar** y el inicio libre. Sólo se pretende que los vértices contados fuera de S sean alcanzables en la red. Toda vecindad exterior ordinaria de este conjunto C tiene vecino en $C\setminus S$, pues S sólo sale hacia los dos inicios. Por ello se mantiene la inversión de caminos de la prueba original. Añadir también el segundo inicio si se alcanza al invertir el único camino que puede estar en uso. Así C se mantiene conexo en R. Cuando $|C|\le M$ su vecindad exterior en R tiene tamaño al menos dos, porque en caso contrario la ausencia de contaminación daría en G una separación por un solo vértice o menos. Si ambos inicios están en C se pierde a lo sumo un vecino ordinario. Si sólo hay uno, o se incorpora el otro o no hay pérdida de vecinos ordinarios, por inversión hasta el inicio del camino usado. En ambos casos se crece. Si ya se parte con más de M vértices, o una vez llegados a M, se continúa por expansión de R como antes, con a lo sumo dos pérdidas.

En sentido inverso desde la puerta libre descontar S además de X y los dos inicios. Se conserva $100P+M+3\le \nu B/4$. La intersección forzosa de los dos conjuntos de más de medio orden está fuera de S, pues S se excluyó del segundo. El resto del argumento residual da dos caminos de longitud total a lo sumo $2(2M+4H+2)$.

Al añadir en el centro cualquiera de los dos caminos entre terminales se tiene una travesía entre dos reservas libres, con los mismos contactos y un incremento de uno o dos. La unión de todos los puntos fuera de las reservas de estas dos posibilidades tiene tamaño inferior a D ya que se cobra el conjunto S una sola vez.

## 4. Unificar las elecciones

Se mantienen los $2000D^2$ grupos de cinco reservas definidos en cuatro. En cada ocasión aplicar la alternativa antes de elegir las salidas, pues R y U sólo dependen del conjunto X y del total de las reservas. Si se usa la segunda opción bastan dos de las cinco reservas. Cobrar en X todos los puntos exteriores empleados en cualquiera de las opciones de travesía.

Si hay al menos $1500D^2$ piezas de cuatro salidas, alguna clase de la diferencia $u-v$ tiene al menos $600D$ miembros para D grande y se aplica el mismo cierre. Si no, hay al menos $500D^2$ travesías de dos salidas y la mitad o más tiene igual incremento. Elegir $600D$ de estas últimas y emparejarlas. Con incremento uno se alargan ambas en la pareja. Con incremento dos se alarga sólo la primera. En ambos casos se mantienen los contactos y se gana exactamente dos. Con ello se recuperan las mismas tres rutas y el mismo cierre de paridad de [cuatro §6](cuatro.md). Esto demuestra (2).

En particular una [pieza mínima](pieza.md) grande con grado máximo acotado debe tener un conjunto de tamaño a lo sumo la mitad del orden y con frontera relativa menor que $n^{-\epsilon/17}$, para cualquier $\epsilon<1$ fijo. Esta consecuencia no supone que toda pieza de dos defectos provenga de un contraejemplo. Quedan el análisis de cortes de tamaño sublineal y los grados extremos.
