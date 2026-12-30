# Un ajuste de dos unidades con dos vértices excepcionales

30 de diciembre de 2026 UTC. [Fuentes](frontera-bloques.md). Lema local para el [argumento sin restricción de grado máximo](marcas.md). Trabajamos con grafos simples. La hipótesis de que añadir xy hace al grafo 2-conexo incluye el caso en que xy ya está presente.

## 1. Enunciado

Sean x,y distintos en F, con $F+xy$ 2-conexo y F sin cuadrados. Los vértices distintos de x e y tienen grado al menos tres, salvo a lo sumo dos de grado dos. En caso de dos, no están unidos por ningún camino de longitud dos. Entonces F es un camino entre x e y, o existen cuatro caminos simples entre x e y, permitiendo repeticiones, de longitudes $a,b,c,d$ con
$$
                             a+b-c-d=2.                           \tag{1}
$$
No se exige disjunción entre ellos. Los caminos se usarán de dos en dos en copias distintas con un mismo valor de $a-c$.

Orientar acíclicamente F con única fuente x y único sumidero y. Basta empezar con cualquier camino de x a y, que existe por 2-conexión al añadir xy. Si quedan puntos fuera, cada componente de los restantes tiene al menos dos vecinos entre los incorporados. Tomar un camino nuevo entre dos de éstos con interior no vacío en la componente. En un orden lineal compatible con las orientaciones, insertar el interior del camino entre ambos extremos, en orden. Al final orientar todas las aristas por el orden.

Suprimir los vértices internos de grado dos, que tienen una entrada y una salida. Conservar el peso de cada arco como la longitud original. Si hay arcos paralelos, dos de ellos tienen pesos diferentes. En efecto dos de peso uno contradicen simplicidad, dos de peso dos dan un cuadrado y dos de peso tres requieren cuatro excepciones. Una diferencia uno o dos ya da (1), prolongando ambos arcos por los mismos caminos dirigidos desde x y hacia y, y repitiendo la diferencia o sumando una diferencia cero. Si no queda vértice interno ni paralelismos, F era un camino.

## 2. Una inversión

Queda un grafo simple con vértices internos de grado al menos tres. Llamemos cubierta a un arco $u\to v$ sin otro camino dirigido de u a v. Si u tiene dos o más salidas y v dos o más entradas, siendo ambos internos, podemos invertir esa cubierta manteniendo la orientación acíclica, la fuente y el sumidero. Si tiene peso h obtenemos en (1) el lado derecho $2h$. En efecto, borrando el arco quedan caminos dirigidos $P_u,P_v$ desde x a cada extremo y $Q_u,Q_v$ desde cada extremo a y. Los cuatro recorridos
$$
            P_u\,uv\,Q_v,\quad P_v\,vu\,Q_u,\quad P_u Q_u,\quad P_v Q_v
$$
son simples porque cada uno es dirigido en alguna de las dos orientaciones. Al restaurar las cadenas suprimidas se conserva la simplicidad. Por tanto basta una cubierta invertible de peso uno en alguna orientación.

Existe al menos una cubierta invertible. Tomar un camino dirigido de x a y de máximo número de arcos. Todos sus arcos son cubiertas. El primer vértice interno sólo recibe el arco de x, pues cualquier otro predecesor daría una segunda ruta desde x. Análogamente el último tiene una sola salida. Son distintos porque tienen grado al menos tres y hay al menos un punto interior. Al llegar por primera vez a un vértice interno con dos entradas se viene de otro con dos salidas. El arco en cuestión sirve.

## 3. Dos subdivisiones no bloquean todas las inversiones

Suponer que no se ha obtenido (1). Fijar una cubierta invertible uv. Tiene peso dos o tres. Todo otro arco incidente a u o v tiene peso uno, pues de otro modo habría dos excepciones unidas por un camino de longitud dos. En el digrafo tras borrar uv, los conjuntos A de predecesores estrictos de u o v y B de sucesores estrictos de u o v son disjuntos, pues u y v son incomparables. Los dos son no vacíos y contienen x e y respectivamente. Al menos uno de ellos no contiene ningún arco de peso mayor que uno, pues fuera de uv queda a lo sumo una subdivisión. Por simetría de invertir toda la orientación e intercambiar x e y, sea A uno de ellos.

Todo máximo en el sentido de maximal del orden de alcanzabilidad en A tiene arco directo a u o v. Afirmo que un maximal p tiene ambos. Si sólo toca u, orientar la cubierta de v hacia u. El vértice p no es x porque v tiene predecesores en A y todos son alcanzables desde x sin usar uv. El arco $p\to u$ sigue siendo cubierta, porque otra ruta pasaría por un punto de A posterior a p, o directamente por v, imposible. El vértice u tiene al menos dos entradas contando la de v. Tomar una cadena de cubiertas de x hasta p y añadir $p\to u$. Todos esos arcos pesan uno y sus extremos anteriores a u están en A. Como en §2, el primer vértice tras x tiene una entrada y el último, u, tiene al menos dos. Hay una cubierta invertible de peso uno, contradicción. El mismo razonamiento intercambia u y v.

Si uv pesa dos, los dos arcos desde p y el camino de peso dos dan un cuadrado. Si pesa tres, B tampoco contiene subdivisiones y el razonamiento en sentido contrario da otro vecino común q en B. Los cuatro puntos p,u,q,v dan de nuevo un cuadrado. Se demuestra (1).
