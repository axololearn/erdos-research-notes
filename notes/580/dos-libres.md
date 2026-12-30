# Mover dos posiciones a una arista libre

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Usamos la cuenta de enlaces de [tres sitios](tres-sitios.md) y retenemos las incidencias duplicadas. Para un árbol de $k-\ell$ puntos con a lo sumo $\ell$ hojas se mejora la condición suficiente sobre k puntos a
\[
                        \delta(G)\ge 7k/10 .
\]
Como allí, esto incluye en el 580 todos los huéspedes en que k altos tienen ese mínimo interno.

## 1. Una obstrucción y sus huecos

Suponer fallo, con $D=k-\delta(G)\le3k/10$. Tomar como en tres sitios un subárbol imposible mínimo F, con $s\le\ell$ hojas. Las únicas condiciones sobre D usadas en §§2–3 de aquella nota, antes de la última estimación de §3, son $3D\le k$ y $k>4D-2\ell+s-t$, donde t es el menor número de hermanos terminales, incluido el propio, en ambos extremos de un diámetro. En particular el fallo obliga a
\[
                     k\le4D-2\ell+s-t\le4D-s-1 .                \tag{1}
\]
Borrar ahora sólo una hoja a de F, llamar p a su padre y situar $F-a$. Identificar los puntos con sus imágenes. Queda un conjunto Z de al menos $\ell+1$ plazas libres. Todos los b vecinos de p en G están ocupados, con $b\ge k-D$. Sea B el conjunto de sus ocupantes.

Para cualquier plaza libre z, escribir W para las posiciones ocupadas que no la ven en G. Todo $y\in B$ tiene al menos un vecino en el árbol recortado que está en W, o y podría moverse a z y la hoja a tomar su plaza. De aquí
\[
                   b\le\sum_{w\in W}d_{F-a}(w)\le2|W|+s-2.
\]
Si no hay arista en Z entonces $|W|\le D-\ell-1$, imposible por $3D\le k$. Fijar pues una arista $zz'$ en Z, con conjuntos de ausencias ocupadas $W,W'$ de tamaños a lo sumo $D-1$.

## 2. Un vecino bloqueador único

Contamos incidencias dirigidas del árbol recortado desde W. Reservar una por cada $y\in B$. Todas las demás, incluidas las que terminan fuera de B, son a lo sumo
\[
                   L=2D+s-4-b.
\]
Al menos $b-L$ puntos de B reciben una única incidencia desde W. Para $w\in W$ llamar j al número de estos últimos puntos y que son vecinos de w en el árbol recortado. Si $w\ne p$, cada uno de esos j puntos y obliga a que **otro** vecino de w pertenezca a $W'$. De lo contrario mover y a z y w a $z'$. El único contacto de y que podía fallar al ir a z era el de w, y el contacto entre ambos se conserva por la arista elegida. Las demás aristas de w se conservan por la hipótesis de que no hay otro vecino en $W'$. El padre p sigue fijo, por lo cual la antigua plaza de y sirve para a.

Así el número de incidencias de w hacia $W'$ es al menos
\[
                        j-(d_{F-a}(w)-2)_+
\]
salvo quizá para $w=p$. Si $j=0$ es inmediato. Si algún vecino de w no se cuenta en j, se necesita al menos una incidencia cuando $j>0$ y eso basta. Si todos se cuentan y $j>0$, hacen falta dos, pues una sola no serviría al vecino que la recibe. Para p se puede perder a lo sumo dos en esta cota.

Sumando, el número de incidencias de W hacia $W'$ es al menos $b-L-(s-2)-2=b-L-s$. Por otro lado, de las incidencias reservadas como máximo $|W'|$ tienen su extremo en $W'$, y hay a lo sumo L adicionales. Este cálculo permite solapamiento arbitrario entre W y $W'$. Por tanto
\[
             b\le D-1+2L+s,\qquad 3k\le 8D+3s-9.                \tag{2}
\]
Por (1) y (2) se obtiene $6k\le20D-12$, incompatible con el grado mínimo supuesto.
