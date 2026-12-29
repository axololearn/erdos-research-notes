# Intercambio de incidencias con varios triángulos por arista

29 de diciembre de 2026 UTC. Extensión de [componentes](componentes.md) a todo $r\ge 2$. El caso especial de dos triángulos por arista de partida no requiere un límite adicional al número de testigos interiores cuando hay dos procedencias por arista.

## Transporte de vecindades

Sea G admisible para $F_r(n)$, así que cada arista tiene de uno a $r-1$ testigos. Fijar o y $U=N_G(o)$. Para cada $u\notin U$, elegir una involución $s_u$ de U que sea un automorfismo de $G[U]$, permitiendo la identidad y exigiéndola para $u=o$. Se pide la siguiente coherencia. Para $uv$ arista exterior y $x\in U$, si u ve a x o a $s_u(x)$, y v ve a x o a $s_v(x)$, entonces $s_u(x)=s_v(x)$. Sólo cambian las aristas de U al exterior. En el nuevo grafo H, se une u con x si antes se unía con $s_u(x)$.

**Lema.** Se preserva el número de aristas. Para todo $u\notin U$, la función $f_u$ que actúa por $s_u$ en U e identidad en el resto induce un isomorfismo
$$
              H[N_H(u)]\longrightarrow G[N_G(u)].
$$
Por tanto cada arista con una punta exterior conserva el número de testigos de la arista de la que procede. Cada arista interior sigue con al menos el testigo o.

*Prueba.* Cada lista de incidencias de u con U sólo se permuta, y $f_u$ lleva biyectivamente la vecindad a la original. Entre dos posiciones de U vale la propiedad de automorfismo, y entre dos exteriores no se cambiaron las aristas. Queda comprobar la comparación de $x\in N_H(u)\cap U$ con $v\in N_H(u)\setminus U$. Si hay arista xv en H, entonces en G se tienen $u s_u(x)$ y $v s_v(x)$. Por coherencia coinciden las imágenes de x, así que $s_u(x)v$ es arista en G. Recíprocamente, si en G se tiene $s_u(x)v$, la coherencia aplicada a $s_u(x)$ da $s_v(s_u(x))=s_u(s_u(x))=x$. Luego $s_v(x)=s_u(x)$ y hay arista xv en H. El número de testigos de una arista por u coincide con el grado de su otra punta dentro de la vecindad de u. ∎

## Inserción

Exigir que cada arista interior tenga a lo sumo r testigos en H. Tomar un emparejamiento D de no aristas de $G[U]$ a distancia mayor que dos dentro de $G[U]$ (se admiten componentes distintas), con a lo sumo r testigos en H por no arista elegida. Entonces
$$
                     F_{r+1}(n)\ge e(G)+|D|.
$$

En efecto, ninguna arista interior vieja recibe testigo al añadir D, porque dos aristas nuevas no coinciden en un triángulo y una nueva con dos antiguas interiores violaría la distancia. Cada arista que cruza de U al exterior recibe a lo sumo un testigo nuevo por la condición de emparejamiento. Las aristas de D conservan sus testigos de H, incluido o.

## Dos procedencias cuando $r=3$

Supongamos que, para cada arista interior $xy$, los pares ordenados $(s_u(x),s_u(y))$ toman a lo sumo dos valores al recorrer los exteriores u. Uno de ellos es $(x,y)$ por la condición en o. Todos los testigos nuevos de $xy$ en H son exteriores, distintos de o, y eran testigos del otro par en G. Ese otro par ya tenía el testigo o y a lo sumo dos en total. Se recibe pues a lo sumo un testigo y la cota de tres en H es automática.

Por ejemplo, en cada componente de $G[U]$ se puede fijar una involución que respete sus aristas. Cada exterior decide para cada componente si la usa, sujeto a la coherencia. Para $r=3$ las componentes son caminos y ciclos porque sus grados están entre uno y dos. Toda reflexión de un camino o ciclo sirve. Alternativamente, dos componentes isomorfas se pueden intercambiar mediante un isomorfismo y su inverso, con una decisión común para ambas. En todos los casos hay a lo sumo dos procedencias por arista.

Para $r>3$ la misma cuenta puede dar hasta $2r-3$ testigos sobre una arista interior. En general hay que comprobar la capacidad. No se ha probado que las opciones de cambio produzcan en todo óptimo una familia creciente de no aristas insertables.

Los tres enunciados centrales están [verificados en Lean](lean.md). La descripción de caminos y ciclos sólo ilustra el criterio.
